const Combat = require("@s/features/combat")
const Config = require("@s/core/config").State
const Items = require("@s/listeners/state").Items

Combat.FieldTask("mondo", "mondo", {
	Name = "Mondo Chick",
	Field = "Mountain Top Field",
	Loot = function()
		return Config.mondo_loot
	end,
	Select = function()
		return Items.Mondo
	end,
})
return nil
