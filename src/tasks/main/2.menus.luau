const Types = require("@s/types")
const Manager = require("@s/core/manager")
const StateConfig = require("@s/core/config").State
const Field = require("@s/movement/field")
const Quests = require("@s/features/quests")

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

const DIALOG_STALL_TIMEOUT = 10
const DIALOG_MAX_SECONDS = 90
const STALL_COOLDOWN = 15
const MAX_STALL_BACKOFF = 120

local next_dialog, next_match = 0, 0
local dialog_failures = 0

const function attempt_cancel()
	for _, v in Options:GetChildren() do
		if v:IsA("TextButton") and v.Visible and string.find(v.Text, "Cancel", 1, true) then
			const conns = getconnections(v.MouseButton1Click)
			for _, conn in conns do
				const fn = conn.Function
				if fn then
					SecureCall(fn, Mask)
				end
			end
			return true
		end
	end

	const conns = getconnections(Dialog.ButtonOverlay.MouseButton1Click)
	for _, conn in conns do
		const fn = conn.Function
		if fn then
			SecureCall(fn, Mask)
		end
	end
	return false
end

const function DoDialog(): boolean
	const rbc = false --todo rbc:  quests.rbc and os.clock() - quests.rbc < 0.1
	local cancel = not rbc
	local first = rbc

	local last_text = Dialog.TextBox.Text
	local last_options = Options.Visible
	local last_change = os.clock()
	local deadline = os.clock() + DIALOG_MAX_SECONDS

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

		if os.clock() >= deadline then
			const console = assert(State.Console)
			console.Warn("NPC dialog timed out, attempting to cancel")
			attempt_cancel()
			return false
		end

		const text = Dialog.TextBox.Text
		const options_visible = Options.Visible

		if text ~= last_text or options_visible ~= last_options then
			last_text = text
			last_options = options_visible
			last_change = os.clock()
		elseif os.clock() - last_change >= DIALOG_STALL_TIMEOUT then
			const console = assert(State.Console)
			console.Warn("NPC dialog stalled, attempting to cancel")
			attempt_cancel()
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
		if os.clock() >= next_dialog then
			Quests.Reset()
			const ok = DoDialog()

			if Context.Cancelled then
				return false
			end

			task.wait(0.25)
			if not ok then
				dialog_failures += 1
				next_dialog = os.clock()
					+ math.min(STALL_COOLDOWN * dialog_failures, MAX_STALL_BACKOFF)
			else
				dialog_failures = 0
			end
		end
	else
		next_dialog = 0
		dialog_failures = 0
	end

	if MinigameLayer.Visible then
		local has_match = false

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
				for _, grid in grids:GetChildren() do
					if grid:FindFirstChild("MemoryMatchGuiSlot") then
						has_match = true

						if os.clock() >= next_match then
							const ok = MemoryMatch()

							if not ok and not Context.Cancelled then
								next_match = os.clock() + STALL_COOLDOWN
								break
							end

							--in case there are other menus after like quests
							return false
						end
					end
				end
			end
		end

		if not has_match then
			next_match = 0
		end
	end

	return true
end)
Manager.EnabledTasks.menus = true

return {
	Dialog = Dialog,
	DoDialog = DoDialog,
}
