const Combat = require("@s/features/combat")
const Items = require("@s/listeners/state").Items

Combat.FieldTask("crab", "crab", {
	Name = "Coconut Crab",
	Spawner = "CoconutCrab",
	Field = "Coconut Field",
	Select = function()
		return Items.CocoCrab
	end,
})
return nil
