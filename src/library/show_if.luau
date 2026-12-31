const Types = require("@s/types")
const Config = require("@s/core/config")
const TweenService = require("@s/services").TweenService
const Utils = require("@s/library/utils")

type Transition = {
	Visible: boolean,
	Size: UDim2,
	Clipped: boolean,
	Animation: { Tween: Tween, Visible: boolean }?,
}

type Handler = (GuiObject, boolean, boolean) -> ()
const HANDLERS: { [Instance]: Handler? } = setmetatable({}, { __mode = "k" })

const function SetVisible(instance: GuiObject, visible: boolean, animate: boolean)
	const parent = instance.Parent
	const handler = if parent then HANDLERS[parent] else nil

	if handler then
		handler(instance, visible, animate)
	else
		instance.Visible = visible
	end
end

const function Bind(instance: GuiObject, condition: Types.ShowIf?, set_visible: ((boolean) -> ())?)
	if not condition then
		return
	end

	const id = condition.Id
	const value = if condition.Value ~= nil then condition.Value else true

	const function update(visible: boolean, animate: boolean)
		if set_visible then
			set_visible(visible)
		else
			SetVisible(instance, visible, animate)
		end
	end

	if type(id) == "boolean" then
		update(id == value, false)
	elseif type(id) == "table" then
		const function is_visible(): boolean
			for _, dependency in id do
				if Config.Values[dependency] ~= value then
					return false
				end
			end
			return true
		end

		update(is_visible(), false)
		const disconnectors = {}
		for _, dependency in id do
			table.insert(disconnectors, Config.Subscribe(dependency, function()
				update(is_visible(), true)
			end))
		end
		instance.Destroying:Once(function()
			for _, disconnect in disconnectors do
				disconnect()
			end
		end)
	else
		update(Config.Values[id] == value, false)
		instance.Destroying:Once(Config.Subscribe(id, function(new_value)
			update(new_value == value, true)
		end))
	end
end

const function Track(box: GuiObject, refresh_folder: (Instance?) -> ())
	const transitions: { [GuiObject]: Transition? } = {}

	const function cancel_tween(transition: Transition)
		const animation = transition.Animation
		transition.Animation = nil

		if animation then
			animation.Tween:Cancel()
			animation.Tween:Destroy()
		end
	end

	const function FinishTransition(child: GuiObject)
		const transition = transitions[child]
		if not transition then
			return
		end

		transitions[child] = nil
		cancel_tween(transition)

		child.ClipsDescendants = transition.Clipped
		child.Size = transition.Size
		child.Visible = transition.Visible
	end

	HANDLERS[box] = function(child, visible, animate)
		const transition = transitions[child]

		if not animate then
			if transition then
				transition.Visible = visible
				FinishTransition(child)
			elseif child.Visible ~= visible then
				child.Visible = visible
			else
				return
			end
		elseif transition then
			if transition.Visible == visible then
				return
			end

			transition.Visible = visible
		elseif child.Visible ~= visible then
			transitions[child] = {
				Visible = visible,
				Size = child.Size,
				Clipped = child.ClipsDescendants,
			}
		else
			return
		end

		refresh_folder()
	end

	const function GetTargetHeight(child: GuiObject): number?
		const transition = transitions[child]

		return if transition
			then if transition.Visible then transition.Size.Y.Offset else nil
			else if child.Visible then child.Size.Y.Offset else nil
	end

	const function ApplyPending(animate: boolean)
		for child, transition in transitions do
			if not animate or child.Parent ~= box then
				FinishTransition(child)
				continue
			end

			const visible = transition.Visible
			const animation = transition.Animation
			const target = if animation then animation.Visible else child.Visible

			if target == visible then
				if not animation then
					FinishTransition(child)
				end
				continue
			end

			cancel_tween(transition)
			const collapsed = UDim2.new(transition.Size.X.Scale, transition.Size.X.Offset, 0, 0)
			child.ClipsDescendants = true

			if not child.Visible then
				child.Size = collapsed
				child.Visible = true
			end

			const tween = TweenService:Create(child, Utils.LayoutTween, {
				Size = if visible then transition.Size else collapsed,
			})

			tween.Completed:Once(function()
				const current = transition.Animation

				if current and current.Tween == tween and transition.Visible == visible then
					transition.Animation = nil
					tween:Destroy()
					FinishTransition(child)
				end
			end)

			transition.Animation = { Tween = tween, Visible = visible }
			tween:Play()
		end
	end

	box.ChildAdded:Connect(refresh_folder)
	box.ChildRemoved:Connect(function(child)
		if child:IsA("GuiObject") then
			FinishTransition(child)
		end

		refresh_folder()
	end)

	box.Destroying:Once(function()
		HANDLERS[box] = nil
		ApplyPending(false)
	end)

	return {
		GetTargetHeight = GetTargetHeight,
		ApplyPending = ApplyPending,
		FinishTransition = FinishTransition,
	}
end

return {
	Bind = Bind,
	Track = Track,
	SetVisible = SetVisible,
}
