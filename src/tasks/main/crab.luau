const Combat = require("@s/features/combat")
const Remotes = require("@s/remotes")
const Field = require("@s/movement/field")
const Items = require("@s/listeners/state").Items

Combat.FieldTask("crab", "crab", {
	Name = "Coconut Crab",
	Spawner = "CoconutCrab",
	Wake = function()
		return Field.FieldNames["Coconut Field"] == true
			and (Items.CocoCrab ~= nil or Remotes.IsMobReady("CoconutCrab"))
	end,
	Field = "Coconut Field",
	Select = function()
		return Items.CocoCrab
	end,
})
return nil
