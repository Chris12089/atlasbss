const Manager = require("@s/core/manager")
const State = require("@s/state")

const StateConfig = require("@s/core/config").State
const GetBuffInfo = require("@s/remotes").GetBuffInfo

const Items = require("@s/listeners/state").Items
const Collected = Items.PreciseCollected
const Group = Items.PreciseGroup
const Bucket = Items.Precise

const CheckRange = require("@s/tasks/farm/check_range")
const PreciseBuffs = require("@s/tasks/farm/red/precise_buffs")
const Hit = require("@s/utils/hit")

const Services = require("@s/services")
const CoreStats = Services.LocalPlayer.CoreStats
const Capacity = CoreStats.Capacity
const Pollen = CoreStats.Pollen

Manager.Add("preciseavoid", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.preciseavoid = nil
		Manager.EnabledTasks.precisemaintain = nil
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

	const now = os.clock()
	const server_time = workspace:GetServerTimeNow()
	const started, combo = GetBuffInfo("Precision")

	const need_focus, need_red = PreciseBuffs.GetUrgentBuffs(field, now, server_time)
	const preserve_red = need_red and not PreciseBuffs.IsPrecisionCritical(server_time)

	-- Collect all 3 targets during scorching
	local scorching_collect_all = if StateConfig.scorching then GetBuffInfo("Scorching Star Aura") else nil

	-- Collect mark if <3 during scorching
	if scorching_collect_all then
		local count = 0
		for _ in Items.PreciseMark do
			count += 1
		end

		if count < 3 then
			scorching_collect_all = false
		end
	end

	-- Collect mark if not scorching and combo 10 and <30s since precision started
	const collectmark = started
		and not scorching_collect_all
		and not need_focus
		and StateConfig.precise_mark
		and combo == 10
		and server_time - started < 30

	const speed = State.Humanoid.WalkSpeed
	const start_pos = State.Root.Position

	const group_total: { [number]: number } = {}
	const group_touched: { [number]: number } = {}
	const group_non_mark_touched: { [number]: boolean } = {}
	const group_nearest: { [number]: number } = {}
	const group_nearest_d: { [number]: number } = {}

	for i, instance in Bucket do
		if instance.Field ~= field then
			continue
		end

		const group = Group[i]
		if not group then
			continue
		end

		group_total[group] = (group_total[group] or 0) + 1

		if instance.Touched or Collected[i] then
			group_touched[group] = (group_touched[group] or 0) + 1
			if not instance.Mark then
				group_non_mark_touched[group] = true
			end
		else
			const pos = instance.Position
			const dx = pos.X - start_pos.X
			const dz = pos.Z - start_pos.Z
			const distance = dx * dx + dz * dz

			if
				instance.End - now - 0.5 >= math.sqrt(distance) / speed
				and (not context.XFlame or CheckRange(pos, context.Origin, context.Range))
			then
				const best_d = group_nearest_d[group]
				if not best_d or distance < best_d then
					group_nearest[group] = i
					group_nearest_d[group] = distance
				end
			end
		end
	end

	const actions: { [number]: string } = {}
	for i, instance in Bucket do
		if instance.Touched or instance.Field ~= field or Collected[i] then
			continue
		end

		const group = Group[i]
		const total = if group then (group_total[group] or 0) else 0
		const touched = if group then (group_touched[group] or 0) else 0
		const non_mark_touched = if group then group_non_mark_touched[group] else nil

		local action: string?
		if preserve_red then
			if collectmark and total == 3 and not non_mark_touched then
				if instance.Mark then
					action = "Purple"
				else
					const avoid = context.Avoid or {}
					context.Avoid = avoid

					avoid[instance.Position] = 8
				end
			elseif need_focus and touched == 0 and total >= 2 and group and group_nearest[group] == i then
				action = "Collect"
			else
				const avoid = context.Avoid or {}
				context.Avoid = avoid

				avoid[instance.Position] = 8
			end
		elseif collectmark and not non_mark_touched then
			if total == 3 and instance.Mark then
				action = "Purple"
			else
				const avoid = context.Avoid or {}
				context.Avoid = avoid

				avoid[instance.Position] = 8
			end
		else
			action = "Collect"
		end

		if action then
			actions[i] = action
		end
	end

	local id, nearest_action
	local nearest, nearestd

	for i, action in actions do
		const instance = Bucket[i]
		if not instance then
			continue
		end

		const pos = instance.Position
		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if instance.End - now - 0.5 < math.sqrt(distance) / speed then
			continue
		end

		if
			nearestd and distance >= nearestd
			or context.XFlame and not CheckRange(pos, context.Origin, context.Range)
			or action ~= "Purple" and context.Avoid and Hit(context.Avoid, start_pos, pos)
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
end, true, { "NoFarm" })
return nil
