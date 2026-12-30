const State = require("@s/state")
const Remotes = require("@s/remotes")

const flower_zones = workspace.FlowerZones :: any
const FieldNames: { [string]: boolean? } = {}
const FieldColors: { [string]: string? } = {}

const StateFollow = require("@s/features/follow")
local on_follow: ((name: string) -> ())?

const FieldSearch: {
	{
		read name: string,
		read min: Vector3,
		read max: Vector3,
	}
} = {}

const AllFields: { string } = {}
const BlueFields: { string } = {}
const RedFields: { string } = {}
const WhiteFields: { string } = {}

const DEFAULT_SIZE_OFFSET = Vector3.new(-5, 0, -5)
const SIZE_OFFSETS: { read [string]: Vector3? } = {
	["Ant Field"] = Vector3.new(1, 0, 9),
	["Bamboo Field"] = Vector3.new(-11, 0, -13),
	["Clover Field"] = Vector3.new(-10, 0, -10),
	["Coconut Field"] = Vector3.new(-10, 0, -10),
	["Dandelion Field"] = Vector3.new(-10, 0, -10),
	["Mountain Top Field"] = Vector3.new(-10, 0, -10),
	["Mushroom Field"] = Vector3.new(-10, 0, -10),
	["Pine Tree Forest"] = Vector3.new(-10, 0, -10),
	["Pineapple Patch"] = Vector3.new(-10, 0, -10),
	["Pumpkin Patch"] = Vector3.new(-10, 0, -10),
	["Rose Field"] = Vector3.new(-10, 0, -10),
	["Spider Field"] = Vector3.new(-10, 0, -10),
	["Strawberry Field"] = Vector3.new(-10, 0, -10),
	["Stump Field"] = Vector3.new(-25, 0, -25),
	["Sunflower Field"] = Vector3.new(-10, 0, -10),
}

const DEFAULT_HALF = Vector3.new(5, 100, 5)
const HALF: { read [string]: Vector3? } = {
	["Clover Field"] = Vector3.new(0, 100, 5),
	["Blue Flower Field"] = Vector3.new(5, 100, 0),
	["Stump Field"] = Vector3.new(-5, 100, -5),
	["Pepper Patch"] = Vector3.new(5, 100, 15),
}

const SKIP_COLOR_GROUP: { read [string]: boolean? } = {
	["Clover Field"] = true,
	["Cactus Field"] = true,
	["Mountain Top Field"] = true,
}

-- stylua: ignore
const BEE_ZONES = {
	{ req = 0, fields = { "Blue Flower Field", "Clover Field", "Dandelion Field", "Sunflower Field", "Mushroom Field" } },
	{ req = 5, fields = { "Bamboo Field", "Spider Field", "Strawberry Field" } },
	{ req = 10, fields = { "Pineapple Patch", "Stump Field" } },
	{ req = 15, fields = { "Pine Tree Forest", "Rose Field", "Cactus Field", "Pumpkin Patch" } },
	{ req = 25, fields = { "Mountain Top Field" } },
	{ req = 35, fields = { "Coconut Field", "Pepper Patch" } },
}

const function Set(name: string, farming: boolean?, follow: boolean?)
	const offset = SIZE_OFFSETS[name] or DEFAULT_SIZE_OFFSET
	const field = flower_zones[name]
	const size = field.Size

	State.Field = field
	State.FieldPosition = field.Position
	State.FieldName = name
	State.FieldSize = Vector3.new(size.X + offset.X, 0, size.Z + offset.Z)

	if farming then
		State.FarmingField = field
		State.FarmingFieldName = name
	end

	if follow and on_follow and StateFollow.Followed then
		on_follow(name)
	end
end

const function Find(pos: Vector3): string?
	const px, py, pz = pos.X, pos.Y, pos.Z
	for _, f in FieldSearch do
		const min, max = f.min, f.max
		if px >= min.X and px <= max.X and py >= min.Y and py <= max.Y and pz >= min.Z and pz <= max.Z then
			return f.name
		end
	end
	return nil
end

const function Load()
	const bees = Remotes.StatTools.CountBees() or 0
	State.Bees = bees

	table.clear(FieldSearch)
	table.clear(AllFields)

	table.clear(BlueFields)
	table.clear(RedFields)
	table.clear(WhiteFields)

	for _, zone in BEE_ZONES do
		table.move(zone.fields, 1, #zone.fields, #AllFields + 1, AllFields)
		const req = zone.req

		if bees < req then
			break
		end

		for _, name in zone.fields do
			FieldNames[name] = true

			if not SKIP_COLOR_GROUP[name] then
				const color: StringValue? = flower_zones[name]:FindFirstChild("ColorGroup")
				const group = if color then color.Value else "White"
				FieldColors[name] = group

				if group == "Blue" then
					table.insert(BlueFields, name)
				elseif group == "Red" then
					table.insert(RedFields, name)
				else
					table.insert(WhiteFields, name)
				end
			end
		end
	end

	for name in FieldNames do
		const field = flower_zones[name]
		const half = field.Size * 0.5 + (HALF[name] or DEFAULT_HALF)
		const pos = field.Position

		-- stylua: ignore
		table.insert(FieldSearch, {
			name = name,
			min = pos - half,
			max = pos + half,
		})
	end
end

return {
	FieldSearch = FieldSearch,
	FieldNames = FieldNames,
	FieldColors = FieldColors,
	AllFields = AllFields,

	Set = Set,
	Find = Find,
	Load = Load,

	-- stylua: ignore start
	List = function() return FieldNames end,
	ListBlue = function() return BlueFields end,
	ListRed = function() return RedFields end,
	ListWhite = function() return WhiteFields end,
	OnFollow = function(fn) on_follow = fn end,
}
