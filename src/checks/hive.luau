const State = require("@s/state")
const Services = require("@s/services")

const RunService = Services.RunService
const Player = Services.LocalPlayer

const WaitWhile = Services.WaitWhile
const Button = require("@s/remotes").Button
const Move = require("@s/movement").Move

type Hive = typeof(workspace.Honeycombs.Hive1)?

const function claimhive(i: number): boolean
	const hive = workspace.Honeycombs:FindFirstChild(`Hive{i}`) :: Hive

	if hive and not hive.Owner.Value then
		for _ = 1, 4 do
			if Player:FindFirstChild("Honeycomb") then
				return true
			end
			if hive.Owner.Value then
				break
			end

			while State.Active and State.Humanoid.Health == 0 do
				task.wait(1)
			end

			if not State.Active then
				return false
			end

			table.clear(State.Context)
			const platform = hive.Platform.Value

			if platform and Move(hive.patharrow.Base.Position, `Hive{i}`) then
				const text, color = Button("Hives", true, Player, platform)

				if text == "Claim Hive" and color ~= "Red" then
					Button("Hives", nil, Player, platform)

					WaitWhile(function()
						return not Player:FindFirstChild("Honeycomb")
					end, 4)

					if Player:FindFirstChild("Honeycomb") then
						return true
					end
				end
			end
		end
	end
	return false
end

return function()
	if _G.disable_hive then
		return
	end

	const hive_num = _G.hive
	local start, finish, step = 6, 1, -1

	if hive_num then
		start, finish, step = 1, 6, 1
	end

	while State.Active and not Player:FindFirstChild("Honeycomb") and RunService.Heartbeat:Wait() do
		if hive_num and claimhive(hive_num) then
			break
		end

		for i = start, finish, step do
			if Player:FindFirstChild("Honeycomb") or claimhive(i) then
				break
			end
		end

		if Player:FindFirstChild("Honeycomb") then
			break
		end
	end

	WaitWhile(function()
		return Player.SpawnPos.Value.Position.Y < 0
	end, 4)
end
