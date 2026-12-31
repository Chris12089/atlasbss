const Types = require("@s/types")
const State = require("@s/state")
const Context = State.Context
const StateConfig = require("@s/core/config").State

const Dodge = require("@s/features/dodge")
const Field = require("@s/movement/field")
const Move = require("@s/movement").Move
const GetPath = require("@s/movement/pathfinding").GetPath
const Materials = require("@s/features/materials").Run
const Farm = require("@s/tasks").Farm

const CheckRange = require("@s/tasks/farm/utils/check_range")
const Heartbeat = require("@s/services").RunService.Heartbeat

const EDGE_INSET = 10
const LOOT_RANGE = 40
const LOOT_TIME = 15

export type Options = {
	read Name: string,
	read Radius: number,
	read Range: number,
	read GetTargets: () -> { BasePart },
}

const function running(): boolean
	return not Context.Cancelled and State.Active and StateConfig.autofarm and State.Humanoid.Health > 0
end

const function get_nearest(targets: { BasePart }): BasePart?
	const start_pos = State.Root.Position
	local nearest: BasePart?
	local nearestd = math.huge

	for _, target in targets do
		const distance = (target.Position - start_pos).Magnitude
		if distance < nearestd then
			nearest, nearestd = target, distance
		end
	end

	return nearest
end

const function get_context(): Types.Context
	return {
		SkipMask = true,
		SkipMats = true,
		SkipConvert = true,
		SkipSprinklers = true,
		SkipAvoidMobs = true,
		SkipStatus = true,
	}
end

const function walk_to(name: string, pos: Vector3): boolean
	if not GetPath(State.Root.Position, pos, StateConfig.cannon, StateConfig.jump_shortcuts) then
		return false
	end
	return Move(pos, name)
end

const function Fight(options: Options): boolean
	const name, range = options.Name, options.Range

	while running() do
		const targets = options.GetTargets()
		const target = get_nearest(targets)
		if not target then
			State.Humanoid:Move(Vector3.zero, false)
			return true
		end

		const pos = target.Position
		const field = Field.Find(pos)
		const start_pos = State.Root.Position
		const in_range = CheckRange(start_pos, pos, range)

		if in_range then
			const stingers = StateConfig.stingers and StateConfig.stingers_wl[name]
			const star_saw = StateConfig.starsaw and StateConfig.starsaw_wl[name]

			if stingers or star_saw then
				Materials(Context, { Skip = true, Stingers = stingers, StarSaw = star_saw })
			end
		end

		if field and field ~= State.FieldName then
			Field.Set(field)
		end

		if in_range or field and Field.Find(start_pos) == field then
			const avoid: Dodge.Targets = {}
			for _, part in targets do
				avoid[part] = options.Radius
			end

			Dodge.Step(avoid, range, field ~= nil)
		else
			const edge = Vector3.new(start_pos.X, pos.Y, start_pos.Z)
			const goal = if field then Dodge.Clamp(edge, EDGE_INSET) else pos

			if not walk_to(name, goal) and running() then
				return false
			end
		end

		Heartbeat:Wait()
	end

	State.Humanoid:Move(Vector3.zero, false)
	return false
end

const function Loot(pos: Vector3)
	const end_time = os.clock() + LOOT_TIME

	while running() and os.clock() < end_time do
		const context = get_context()
		context.NoFarm = true
		context.LootTreats = true
		context.Origin = pos
		context.Range = LOOT_RANGE
		context.NoField = true
		context.SkipFlower = true
		context.IgnoreHeight = true
		context.IgnorePrio = true
		context.IgnoreTokenLink = true

		Farm(context)
		Heartbeat:Wait()
	end
end

return {
	Fight = Fight,
	Loot = Loot,
}
