const Types = require("@s/types")
const WaitWhile = require("@s/services").WaitWhile
const Move = require("@s/movement").Move

const State = require("@s/state")
const Context = State.Context

const Remotes = require("@s/remotes")
const PlanterTypes = Remotes.PlanterTypes

const RetryAt = require("@s/features/planters").RetryAt
const Field = require("@s/movement/field")

const function CanPlant(): boolean
	return not Context.Cancelled and #Remotes.GetPlanters() < 3 and os.clock() >= (RetryAt.Plant or 0)
end

const function is_planted(planter_type: string): boolean
	for _, planter in Remotes.GetPlanters() do
		if planter.Type == planter_type then
			return true
		end
	end

	return false
end

const function Plant(planter_type: Types.PlanterTypeName, field: string, reason: string?): boolean
	const zone = workspace.FlowerZones:FindFirstChild(field) :: BasePart
	local pos = zone.Position

	if field == "Coconut Field" then
		pos += Vector3.new(0, 0, -10)
	end

	const console = assert(State.Console)
	const name = PlanterTypes[planter_type].DisplayName
	console.Status(nil, "Planting", name, "in", field, if reason then `({reason})` else "")
	Move(pos, field)

	if not Context.Cancelled and Field.Find(State.Root.Position) == field then
		Remotes.Event.PlayerActivesCommand({
			Name = name,
		})

		WaitWhile(function()
			return not Context.Cancelled and not is_planted(planter_type)
		end, 10)
	end

	if is_planted(planter_type) then
		return true
	elseif not Context.Cancelled then
		RetryAt.Plant = os.clock() + 60
		RetryAt[field] = os.clock() + 300
		console.Warn("Failed to plant", name, "in", field)
	end

	return false
end

return {
	CanPlant = CanPlant,
	Plant = Plant,
}
