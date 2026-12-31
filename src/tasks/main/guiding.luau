const Config = require("@s/core/config")
const StateConfig = Config.State
const Manager = require("@s/core/manager")

const State = require("@s/state")
const Stars = require("@s/listeners/state").Items.Guiding

const Field = require("@s/movement/field")
const FieldAvailable = require("@s/features/field_available")

const function get_field(): string?
	const pos = State.Root.Position
	local best: string?
	local best_distance = math.huge

	for star in Stars do
		if not star:IsA("BasePart") then
			continue
		end

		const field = Field.Find(star.Position)
		if not field or StateConfig.guidingfieldsbl[field] or not FieldAvailable(field) then
			continue
		end

		if field == State.FieldName then
			return field
		end

		const distance = (star.Position - pos).Magnitude
		if distance < best_distance then
			best, best_distance = field, distance
		end
	end

	return best
end

Manager.Add("guiding", function()
	const field = get_field()
	if not field then
		return true
	end

	if field ~= State.FieldName then
		Field.Set(field, true, true)
	end

	const console = assert(State.Console)
	console.Status(true, `Farming {field} (guiding star)`)
	return "farm"
end)

const function refresh()
	Manager.Cancel("guiding", StateConfig.guiding, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("guiding", refresh)
return nil
