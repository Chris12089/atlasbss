const Manager = require("@s/core/manager")
const State = require("@s/state")

const StateConfig = require("@s/core/config").State
const GetBuffInfo = require("@s/remotes").GetBuffInfo

const Items = require("@s/listeners/state").Items
const Collected = Items.PreciseCollected
const Group = Items.PreciseGroup
const Bucket = Items.Precise

const CheckRange = require("@s/tasks/farm/utils/check_range")
const Hit = require("@s/tasks/farm/utils/hit")

const Services = require("@s/services")
const CoreStats = Services.LocalPlayer.CoreStats
const Capacity = CoreStats.Capacity
const Pollen = CoreStats.Pollen

-- Scratch space for the non-yielding target scan.
const group_sizes: { [number]: number? } = {}
const touched_groups: { [number]: boolean? } = {}
const actions: { [number]: string } = {}

Manager.Add("precise_avoid", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.precise_avoid = nil
		Manager.EnabledTasks.precise_maintain = nil
		Manager.EnabledTasks.precise = nil
		return false
	end

	-- stylua: ignore start
	const field = State.FieldName
	if not field then return false end
	-- stylua: ignore end

	const convert = StateConfig.convert_precise_stand
		and Pollen.Value / Capacity.Value * 100 >= StateConfig.convert_precise_stand_at

	if not StateConfig.precise and not convert then
		return true
	end

	const started, combo = GetBuffInfo("Precision")

	-- Collect all 3 targets during scorching
	local scorching_collect_all = if StateConfig.scorching then GetBuffInfo("Scorching Star Aura") else nil

	-- Collect mark if <3 during scorching
	if scorching_collect_all then
		local count = 0
		for _ in Items.PreciseMark do
			count += 1
			if count == 3 then
				break
			end
		end

		if count < 3 then
			scorching_collect_all = false
		end
	end

	-- Collect mark if not scorching and combo 10 and <30s since precision started
	const collectmark = started
		and not scorching_collect_all
		and StateConfig.precise_mark
		and combo == 10
		and workspace:GetServerTimeNow() - started < 30

	const speed = State.Humanoid.WalkSpeed
	const start_pos = State.Root.Position

	table.clear(actions)
	if collectmark then
		table.clear(group_sizes)
		table.clear(touched_groups)
		for id, group in Group do
			group_sizes[group] = (group_sizes[group] or 0) + 1
			const target = Bucket[id]
			if target and not target.Mark and target.Touched then
				touched_groups[group] = true
			end
		end
	end

	for i, instance in Bucket do
		if instance.Touched or instance.Field ~= field or Collected[i] then
			continue
		end

		local action: string = "Collect"
		if collectmark then
			const group = Group[i]
			if not group or not touched_groups[group] then
				if group and group_sizes[group] == 3 and instance.Mark then
					action = "Purple"
				else
					const avoid = context.Avoid or {}
					context.Avoid = avoid
					avoid[instance.Position] = 8
					continue
				end
			end
		end

		actions[i] = action
	end

	local id, nearest_action
	local nearest, nearestd

	const now = os.clock()
	for i, action in actions do
		const instance = Bucket[i]
		if not instance then
			continue
		end

		const pos = instance.Position
		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		const hit_start = if action == "Purple" and not context.AvoidMobs then pos else start_pos

		if
			nearestd and distance >= nearestd
			or instance.End - now - 0.5 < math.sqrt(distance) / speed
			or context.XFlame and not CheckRange(pos, context.Origin, context.Range)
			or context.Avoid and Hit(context.Avoid, hit_start, pos)
		then
			continue
		end

		id = i
		nearest = pos
		nearestd = distance
		nearest_action = action
	end

	if id and nearest_action and nearest then
		context.Precise = {
			ID = id,
			Action = nearest_action,
			Pos = nearest,
		}
	end

	return true
end, { "NoFarm" })
return nil
