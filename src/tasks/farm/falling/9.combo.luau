const Manager = require("@s/core/manager")
const State = require("@s/state")

const StateConfig = require("@s/core/config").State
const Bucket = require("@s/listeners/state").Items.ComboCoconut

const GetField = require("@s/tasks/farm/get_field")
const Hit = require("@s/utils/hit")

const GetBuffInfo = require("@s/remotes").GetBuffInfo
const SpeedTimeline = require("@s/utils/speed_timeline")
const Farm = require("@s/tasks/farm/falling/farm")

Manager.Add("combo", function(context, background: boolean?)
	if not next(Bucket) then
		Manager.EnabledTasks.combo = nil
		return true
	end

	-- stylua: ignore start
	const field = State.FieldName
	if not field then return false end
	-- stylua: ignore end

	if StateConfig.combo_amount < 100 then
		const started, combo = GetBuffInfo("Coconut Combo")

		if started and combo and os.time() - started < 10 and combo >= StateConfig.combo_amount then
			return true
		end
	end

	const timeline = SpeedTimeline.Build()
	const start_pos = State.Root.Position
	const margin = if background then 1 else 0.55

	const now = os.clock()
	local nearest

	for pos, data in Bucket do
		if GetField(pos, data, Bucket, pos) ~= field then
			continue
		end

		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const walk_dist = math.max(0, math.sqrt(dx * dx + dz * dz) - 8 + 0.1)
		const arrival = if walk_dist == 0 then now else now + timeline.TravelTime(walk_dist, 0)

		if arrival >= data.End or data.End - arrival > margin then
			continue
		end

		if context.Avoid and Hit(context.Avoid, start_pos, pos) then
			continue
		end

		nearest = pos
		break
	end

	if not nearest then
		return true
	end

	return Farm(context, Bucket, nearest, 64, background)
end, true, { "Loot", "NoWait" })
return nil
