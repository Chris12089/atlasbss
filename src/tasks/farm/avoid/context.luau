const Types = require("@s/types")

return function(context: Types.Context): Types.AvoidMap
	const avoid = context.Avoid or {}
	context.Avoid = avoid

	context.SkipMask = true
	context.SkipMats = true
	context.SkipConvert = true
	context.SkipSprinklers = true
	context.SkipAvoidMobs = true
	context.SkipStatus = true

	return avoid
end
