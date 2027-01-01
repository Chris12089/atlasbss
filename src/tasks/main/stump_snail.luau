const Combat = require("@s/features/combat")
const Items = require("@s/listeners/state").Items

const Field = require("@s/movement/field")
const Remotes = require("@s/remotes")
local nextCheck = 0
local ready = false
const function available(): boolean
	if not Field.FieldNames["Stump Field"] then
		return false
	end
	if Items.StumpSnail then
		return true
	end
	if os.clock() >= nextCheck then
		nextCheck = os.clock() + 3
		const remaining = Remotes.GetMobCooldown("StumpSnail")
		ready = if remaining then remaining <= 0 else Combat.Stamp("StumpSnail") == 0
	end
	return ready
end

Combat.FieldTask("stump_snail", "snail", {
	Name = "Stump Snail",
	Spawner = "StumpSnail",
	Field = "Stump Field",
	Limit = 300,
	Wake = available,
	Select = function()
		return Items.StumpSnail
	end,
})
return nil
