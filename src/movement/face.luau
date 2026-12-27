const State = require("@s/state")
const Stopped = require("@s/movement/walk").Stopped

const Services = require("@s/services")
const UserInputService = Services.UserInputService
const Heartbeat = Services.RunService.Heartbeat
const Player = Services.LocalPlayer

const function is_enabled(): boolean
	return UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter
end

const function lock_button(): GuiButton?
	const gui = Player.PlayerGui
	const mobile_container = gui:FindFirstChild("ShiftLockButton")
	const mobile = mobile_container and mobile_container:FindFirstChild("MouseLockLabel")

	if mobile and mobile:IsA("GuiButton") and mobile.Visible then
		return mobile
	end

	const container = gui:FindFirstChild("ControlGui")
	const frame = container and container:FindFirstChild("BottomLeftControl")
	const button = frame and frame:FindFirstChild("MouseLockLabel")

	if button and button:IsA("GuiButton") then
		return button
	end

	return nil
end

const function ShiftLock(enabled: boolean): boolean
	if enabled == is_enabled() then
		return true
	end

	const humanoid = State.Humanoid
	local button = lock_button()

	if not button then
		UserSettings().GameSettings.ControlMode = Enum.ControlMode.MouseLockSwitch
		const end_time = os.clock() + 1

		while not button and os.clock() < end_time and Heartbeat:Wait() do
			if Stopped(humanoid) then
				return false
			end

			button = lock_button()
		end
	end

	if button then
		firesignal(button.MouseButton1Click)
		return true
	end

	return false
end

return {
	ShiftLock = ShiftLock,
}
