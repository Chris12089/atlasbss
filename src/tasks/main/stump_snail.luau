const Combat = require("@s/features/combat")
const Items = require("@s/listeners/state").Items

Combat.FieldTask("stump_snail", "snail", {
	Name = "Stump Snail",
	Spawner = "StumpSnail",
	Field = "Stump Field",
	Limit = 300,
	Select = function()
		return Items.StumpSnail
	end,
})
return nil
