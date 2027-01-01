const Types = require("@s/types")
const Items = require("@s/listeners/state").Items

const GetField = require("@s/listeners/get_item_field")
const StateConfig = require("@s/core/config").State
const GetBuffInfo = require("@s/remotes").GetBuffInfo

-- the game activates a target within 4.25 studs, walk a bit further to be sure
const TOUCH_RANGE = 2
const AVOID_RANGE = 6
const MAX_MARKS = 3

--- With 10 Precision, only the mark target is touched until there are 3 marks in the field, during the star as well.
--- After 30s all 3 targets are touched again to keep Precision.
const function IsMarking(field: string): boolean
	if not StateConfig.precise_mark then
		return false
	end

	const started, combo = GetBuffInfo("Precision")
	if not started or combo ~= 10 or workspace:GetServerTimeNow() - started >= 30 then
		return false
	end

	local marks = 0
	for id in Items.PreciseMark do
		const mark = Items.Mark[id]
		if mark and GetField(mark.Position, mark, Items.Mark, id) == field then
			marks += 1
		end
	end

	return marks < MAX_MARKS
end

--- `avoid` with the targets that must not be touched, for tasks that run before precise_avoid
const function WithTargets(avoid: Types.AvoidMap?, field: string): Types.AvoidMap?
	if not next(Items.Precise) or not IsMarking(field) then
		return avoid
	end

	const all: Types.AvoidMap = if avoid then table.clone(avoid) else {}
	for _, target in Items.Precise do
		if target.Field == field and not target.Touched then
			all[target.Position] = AVOID_RANGE
		end
	end
	return all
end

return {
	TOUCH_RANGE = TOUCH_RANGE,
	AVOID_RANGE = AVOID_RANGE,
	IsMarking = IsMarking,
	WithTargets = WithTargets,
}
