const State = require("@s/state")
const Player = require("@s/services").LocalPlayer

const Button = require("@s/remotes").Button
const WalkTo = require("@s/movement/walk").WalkTo

return function(name: string): boolean
	const humanoid = State.Humanoid
	const root = State.Root

	const toy = workspace.Toys:FindFirstChild(name)
	const platform = if toy then toy:FindFirstChild("Platform") else nil

	if not toy or not platform or not platform:IsA("BasePart") then
		return false
	end

	const target = platform.Position
	const delta = root.Position - target

	if delta:Dot(delta) > 12 * 12 and not WalkTo(humanoid, root, target, 8, true) then
		return false
	end

	const _text, color = Button("Toys", true, Player, toy)
	if color == "Red" then
		return false
	end

	Button("Toys", nil, Player, toy)
	task.wait(if name == "Red Cannon" then 0.1 else 1)
	return true
end
