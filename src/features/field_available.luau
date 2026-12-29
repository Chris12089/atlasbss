const FieldNames = require("@s/movement/field").FieldNames
const Items = require("@s/listeners/state").Items
const IsMobReady = require("@s/remotes").IsMobReady

--- Returns false if the field is locked or its boss is there
return function(field: string): boolean
	return FieldNames[field] == true
		and (field ~= "Stump Field" or not IsMobReady("StumpSnail"))
		and (field ~= "Coconut Field" or not IsMobReady("CoconutCrab"))
		and (field ~= "Mountain Top Field" or not Items.Mondo)
end
