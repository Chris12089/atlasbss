const Manager = require("@s/core/manager")
const State = require("@s/state")

const Bucket = require("@s/listeners/state").Items.Bloom
const StateConfig = require("@s/core/config").State

const GetBuffInfo = require("@s/remotes").GetBuffInfo
const GetField = require("@s/tasks/farm/get_field")
const Hit = require("@s/utils/hit")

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
	local nearest, nearestd

	for i, data in Bucket do
		const pos = data.Position

		if GetField(pos, data, Bucket, i) ~= field then
			continue
		end

		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if nearestd and distance >= nearestd or context.Avoid and Hit(context.Avoid, start_pos, pos) then
			continue
		end

		nearest = pos
		nearestd = distance
	end

	if nearest then
		context.Origin = nearest
		context.Range = 25
	end

	return true
end, true, { "Avoid", "Loot", "Range", "Origin" })
return nil
