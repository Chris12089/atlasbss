const Types = require("@s/types")
const Context = require("@s/state").Context
const Items = require("@s/listeners/state").Items

const Heartbeat = require("@s/services").RunService.Heartbeat
const Field = require("@s/movement/field")

const CheckRange = require("@s/tasks/farm/utils/check_range")
const Farm = require("@s/tasks").Farm

const options: Types.Context = {
	NoFarm = true,
	LootOnly = true,
	LootTreats = true,
	IgnorePrioBuff = true,

	SkipFlower = true,
	SkipMask = true,
	SkipMats = true,
	SkipConvert = true,
	SkipStatus = true,
	SkipAvoidMobs = true,
}

const range_options = table.clone(options)
range_options.NoField = true
range_options.IgnorePrio = true
range_options.IgnoreTokenLink = true
range_options.IgnoreHeight = true

const LOOT_RANGE = 60
range_options.Range = LOOT_RANGE

const function has_loot(origin: Vector3): boolean
	for _, field_bucket in Items.Field do
		for _, bucket in { field_bucket.Sticker, field_bucket.ItemToken } do
			for _, pos in bucket do
				if CheckRange(pos, origin, LOOT_RANGE) then
					return true
				end
			end
		end
	end

	return false
end

return function(field: string, wait_time: number, time_limit: number?, origins: { Vector3 }?)
	Field.Set(field)
	const bucket = assert(Items.Field[field])

	const loot_options = if origins then range_options else options
	range_options.Origin = if origins then origins[1] else nil

	const start = os.clock()
	const max_time = start + (time_limit or math.huge)
	local end_time = start + wait_time

	while not Context.Cancelled and os.clock() < max_time do
		local found = false

		if origins then
			for _, origin in origins do
				if has_loot(origin) then
					range_options.Origin = origin
					found = true
					break
				end
			end
		else
			found = next(bucket.Sticker) ~= nil or next(bucket.ItemToken) ~= nil
		end

		if found then
			end_time = os.clock() + 2
		elseif os.clock() >= end_time then
			break
		end

		Farm(loot_options)
		Heartbeat:Wait()
	end
end
