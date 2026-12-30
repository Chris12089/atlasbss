const State = require("@s/state")
const StateConfig = require("@s/core/config").State

const Cache = require("@s/remotes").Cache
const Toys = require("@s/features/toys")
const GetPath = require("@s/movement/pathfinding").GetPath
const GummyLeave = require("@s/movement").GummyLeave

const RETRY_COOLDOWN = 60
const MAX_COOLDOWN = 300

const next_check: { [string]: number } = {}

const function Use(name: string): boolean?
	if os.clock() < (next_check[name] or 0) then
		return nil
	end

	next_check[name] = os.clock() + RETRY_COOLDOWN

	const toy = workspace.Toys:FindFirstChild(name)
	const platform = if toy then toy:FindFirstChild("Platform") else nil
	if not toy or not platform or not platform:IsA("BasePart") then
		return nil
	end

	const cooldown = Toys.GetCooldown(name, toy, Cache())
	if cooldown > 0 then
		next_check[name] = os.clock() + math.min(cooldown, MAX_COOLDOWN)
		return nil
	end

	if not GummyLeave() then
		return false
	end

	const pos = platform.Position
	if not GetPath(State.Root.Position, pos, StateConfig.cannon, StateConfig.jump_shortcuts) then
		assert(State.Console).Error(`No path to the {name}`)
		return nil
	end

	return Toys.DoToy(name, { Instance = toy, Position = pos })
end

const function Reset(name: string)
	next_check[name] = nil
end

return {
	Use = Use,
	Reset = Reset,
}
