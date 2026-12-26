const Types = require("@s/types")
const Manager = require("@s/core/manager")
const StateConfig = require("@s/core/config").State
const StateQuests = require("@s/features/quests").State
const Field = require("@s/movement/field")

const State = require("@s/state")
const Context = State.Context

const Services = require("@s/services")
const RunService = Services.RunService
const Player = Services.LocalPlayer

const MemoryMatch = require("@s/features/memory_match")
const MinigameLayer = Player.PlayerGui.ScreenGui.MinigameLayer

const Dialog = Player.PlayerGui.ScreenGui.NPC
const Options = Dialog.OptionFrame

const SecureCall = require("@s/remotes/secure_call")
const Mask = Player.PlayerGui.Camera.Controllers.NPC

const function DoDialog(): boolean
	--const start = os.clock()
	const rbc = false --todo rbc:  quests.rbc and os.clock() - quests.rbc < 0.1
	local cancel = not rbc
	local first = rbc

	--[[ if
		rbc
		and not string.find(Dialog.TextBox.Text, "BEEP", 1, true)
		and not string.find(Dialog.TextBox.Text, "Welcome User", 1, true)
	then
		window.ToggleSwitch(tabs.rbc.enabled, false)
		cancel = true
		first = nil
	end ]]

	while Dialog.Visible and RunService.Heartbeat:Wait() do
		if Context.Cancelled then
			return false
		end

		if Options.Visible then
			local option = Options.Option1
			local found_cancel = false

			if cancel then
				for _, v in Options:GetChildren() do
					if v:IsA("TextButton") and v.Visible and string.find(v.Text, "Cancel", 1, true) then
						found_cancel = true
						option = v
						break
					end
				end
			elseif first and string.find(option.Text, "Present", 1, true) and Options.Option2.Visible then
				option = Options.Option2
			end

			if not first and not found_cancel then
				const new_option = if Options.Option3.Visible
					then Options.Option3
					elseif Options.Option2.Visible then Options.Option2
					else nil

				if new_option then
					option = new_option
				end
			end

			const conns = getconnections(option.MouseButton1Click)
			for _, conn in conns do
				const fn = conn.Function
				if fn then
					SecureCall(fn, Mask)
				end
			end
		else
			const conns = getconnections(Dialog.ButtonOverlay.MouseButton1Click)
			for _, conn in conns do
				const fn = conn.Function
				if fn then
					SecureCall(fn, Mask)
				end
			end
		end
	end

	return true
end

Manager.Add("menus", function(context)
	--[[ const pos = State.Root.Position
	if
		min
		and max
		and pos.X >= min.X
		and pos.X <= max.X
		and pos.Y >= min.Y
		and pos.Y <= max.Y
		and pos.Z >= min.Z
		and pos.Z <= max.Z
		and antchallenge(context, min, max)
	then
		return true
	end ]]

	if Dialog.Visible then
		--todo StateQuests.Current = nil
		--StateQuests.LastCheck = 0

		const ok = DoDialog()
		task.wait(0.25)

		if not ok then
			return false
		end
	end

	if MinigameLayer.Visible then
		for _, match_game in MinigameLayer:GetChildren() do
			if not match_game:IsA("ImageLabel") then
				continue
			end

			const grids = match_game:FindFirstChild("GuiGrid")
			const chances = match_game:FindFirstChild("ChancesFrame")
			const chances_label = if chances then chances:FindFirstChild("CountLabel") else nil

			if
				grids
				and chances_label
				and match_game.Position.Y.Scale ~= 1
				and chances_label:IsA("TextLabel")
				and chances_label.Text ~= "0"
			then
				for _, grid in ipairs(grids:GetChildren()) do
					if grid:FindFirstChild("MemoryMatchGuiSlot") then
						MemoryMatch()

						--in case there are other menus after like quests
						return false
					end
				end
			end
		end
	end

	return true
end)
Manager.EnabledTasks.menus = true

return {
	Dialog = Dialog,
	DoDialog = DoDialog,
}
