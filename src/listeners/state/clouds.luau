const Types = require("@s/types")

export type CloudData = {
	read Plane: Part,
	Field: string?,
}

export type CloudsState = {
	Cloud: { [Instance]: CloudData? },
}

return function(items: Types.ItemsState)
	items.Cloud = {}
end
