const Types = require("@s/types")

return function(context: Types.Context): Types.AvoidMap
	const avoid = context.Avoid or {}
	context.Avoid = avoid

	context.IgnoreMask = true
	context.IgnoreMats = true
	context.IgnoreConvert = true
	context.IgnoreSprinklers = true
	context.IgnoreAvoidMobs = true
	context.IgnoreStatus = true

	return avoid
end
