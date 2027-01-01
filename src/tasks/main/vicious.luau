const Combat = require("@s/features/combat")
const Items = require("@s/listeners/state").Items
const Config = require("@s/core/config").State

Combat.FieldTask("vicious", "vicious", {
	Name = "Vicious Bee",
	Range = 30,
	Select = function()
		const v = Items.Vicious
		if not v or v.Lvl < Config.vicious_min or v.Lvl > Config.vicious_max then
			return nil
		end
		if Config.vicious_gifted and not v.Gifted then
			return nil
		end
		if Config.vicious_daily and Combat.Kills("Vicious Bee") > 0 and not (Config.vicious_ignore and v.Gifted) then
			return nil
		end
		return v.Instance
	end,
})
return nil
