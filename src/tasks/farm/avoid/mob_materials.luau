const Types = require("@s/types")
const StateConfig = require("@s/core/config").State
const Materials = require("@s/features/materials").Run

return function(context: Types.Context, mob: string)
	const Stingers = if StateConfig.stingers then StateConfig.stingers_wl[mob] else nil
	const StarSaw = if StateConfig.starsaw then StateConfig.starsaw_wl[mob] else nil

	if Stingers or StarSaw then
		Materials(context, {
			Skip = true,
			Stingers = Stingers,
			StarSaw = StarSaw,
		})
	end
end
