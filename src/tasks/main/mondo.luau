const Combat = require("@s/features/combat")
const Config = require("@s/core/config").State
const Field = require("@s/movement/field")
const Items = require("@s/listeners/state").Items

const function selectMondo(): Model?
	const model = Items.Mondo
	if model and model.Parent and Field.FieldNames["Mountain Top Field"] and not Combat.Dead(model) then
		return model
	end
	return nil
end
Combat.FieldTask("mondo", "mondo", {
	Name = "Mondo Chick",
	Field = "Mountain Top Field",
	Limit = 900,
	Wake = function()
		return selectMondo() ~= nil
	end,
	Loot = function()
		return Config.mondo_loot
	end,
	Select = selectMondo,
})
return nil
