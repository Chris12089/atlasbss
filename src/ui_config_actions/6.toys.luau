const Config = require("@s/core/config")
const Remotes = require("@s/remotes")
const Amulets = require("@s/features/amulets")
const Services = require("@s/services")

const function refresh_rolls()
	const data = Remotes.Cache()
	const honey = Amulets.Honey(data, Services.LocalPlayer)
	const gifted = Remotes.StatTools.GetDiscoveredGiftedTypesCount(data)
	const generators = Amulets.Generators(workspace.Toys)
	const double = Config.State.star_amulet_double
	const generator = Amulets.ChooseGenerator(generators, gifted, honey, double)
	const rolls = Amulets.Rolls(generator, honey, double)
	const update = Config.GetUpdateEvent("star_amulet_rolls")
	if update then
		update(`Available Rolls: {rolls}`)
	end
end

Config.OnChange("star_amulet_refresh", refresh_rolls)
Config.Subscribe("star_amulet_double", function()
	refresh_rolls()
end)

return true
