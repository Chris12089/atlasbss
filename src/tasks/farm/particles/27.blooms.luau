const Manager = require("@s/core/manager")
const State = require("@s/state")

const Bucket = require("@s/listeners/state").Items.Bloom
const Config = require("@s/core/config")
const StateConfig = Config.State
const ConfigValues = Config.Values

const GetBuffInfo = require("@s/remotes").GetBuffInfo
const GetField = require("@s/tasks/farm/get_field")
const Hit = require("@s/utils/hit")

const function get_bloom_priority(petals: { string }?): number?
	if not petals or #petals == 0 then
		return 0
	end

	local best: number? = nil
	for _, petal in petals do
		const key = string.lower(petal)
		if ConfigValues[`blooms_type_{key}`] == false then
			continue
		end

		const raw_prio = ConfigValues[`blooms_prio_{key}`]
		const prio = if type(raw_prio) == "number" then raw_prio else 1
		if not best or prio > best then
			best = prio
		end
	end

	return best
end

Manager.Add("blooms", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.blooms = nil
		return true
	end

	-- stylua: ignore start
	const field = State.FieldName
	if not field then return false end
	-- stylua: ignore end

	if
		StateConfig.scorching and GetBuffInfo("Scorching Star Aura")
		or StateConfig.pop_star and GetBuffInfo("Pop Star Aura")
		or StateConfig.gummy_star and GetBuffInfo("Gummy Star Aura")
	then
		return true
	end

	const root = State.Root
	const start_pos = root.Position
	local nearest: Vector3?
	local best_prio = -1
	local nearestd = math.huge

	for i, data in Bucket do
		const pos = data.Position

		if GetField(pos, data, Bucket, i) ~= field then
			continue
		end

		const prio = get_bloom_priority(data.Petals)
		if not prio then
			continue
		end

		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if
			prio < best_prio
			or (prio == best_prio and distance >= nearestd)
			or context.Avoid and Hit(context.Avoid, start_pos, pos)
		then
			continue
		end

		nearest = pos
		best_prio = prio
		nearestd = distance
	end

	if nearest then
		context.Origin = nearest
		context.Range = 25
	end

	return true
end, true, { "Avoid", "Loot", "Range", "Origin" })
return nil
