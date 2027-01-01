const Types = require("@s/types")
const State = require("@s/state")
const Context = State.Context

const Listeners = require("@s/core/listeners")
const Dodge = require("@s/features/anomalies/dodge")
const FarmParticle = require("@s/movement").FarmParticle
const Heartbeat = require("@s/services").RunService.Heartbeat

const function Track(task_name: string, fill: (zones: Types.AvoidMap, pos: Vector3) -> ()): Types.AvoidMap
	const id = `{task_name}_zones`
	const zones: Types.AvoidMap = {}

	const function update()
		const pos = State.Root.Position
		table.clear(zones)

		if not pcall(fill, zones, pos) then
			Listeners.Disconnect(id)
			return
		end

		if State.Status == "farm" and Context.Avoid == zones and Dodge.Inside(zones, pos) then
			Context.Cancelled2 = true
		end
	end

	fill(zones, State.Root.Position)
	Listeners.Add(id, Heartbeat:Connect(update))
	return zones
end

const function GetBounds(): Types.FieldBounds
	const size = assert(State.FieldSize)

	return {
		Center = assert(State.FieldPosition),
		HalfX = size.X / 2,
		HalfZ = size.Z / 2,
	}
end

const function Escape(zones: Types.AvoidMap, goal: Vector3?): boolean
	const pos = State.Root.Position
	if not Dodge.Inside(zones, pos) then
		return false
	end

	const spot = Dodge.Retreat(zones, pos, GetBounds(), goal)
	if not spot then
		return false
	end

	Context.AvoidLive = Dodge.Clear(zones, pos, spot)
	return FarmParticle(spot, 2)
end

const function Detour(zones: Types.AvoidMap, goal: Vector3): boolean
	const step = Dodge.Route(zones, State.Root.Position, goal)
	return step ~= nil and step ~= goal and FarmParticle(step, 1.5)
end

return {
	Track = Track,
	GetBounds = GetBounds,
	Escape = Escape,
	Detour = Detour,
}
