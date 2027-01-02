const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")
const RunService = require("@s/services").RunService

const Bucket = require("@s/listeners/state").Items.PuppyBall
const FindField = require("@s/movement/field").Find
const CheckRange = require("@s/tasks/farm/utils/check_range")
const Hit = require("@s/tasks/farm/utils/hit")

const function can_chase(context: Types.Context, data: Types.PuppyBallData): boolean
	const pos = data.Ball.Position
	return data.Ready
		and FindField(pos) == State.FieldName
		and CheckRange(pos, context.Origin, context.Range)
		and not (context.Avoid and Hit(context.Avoid, State.Root.Position, pos))
end

Manager.Add("puppy_ball", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.puppy_ball = nil
		return true
	end

	const root = State.Root
	const humanoid = State.Humanoid

	local nearest: Types.PuppyBallData?
	local nearestd = math.huge

	for _, data in Bucket do
		const distance = (data.Ball.Position - root.Position).Magnitude

		if distance < nearestd and can_chase(context, data) then
			nearest = data
			nearestd = distance
		end
	end

	if not nearest then
		return true
	end

	while
		Bucket[nearest.Ball]
		and not context.Cancelled
		and not context.Cancelled2
		and humanoid.Health > 0
		and can_chase(context, nearest)
	do
		const offset = (nearest.Ball.Position - root.Position) * Vector3.new(1, 0, 1)
		humanoid:Move(if offset.Magnitude > 0.5 then offset.Unit else Vector3.zero, false)
		RunService.PreRender:Wait()
	end

	humanoid:Move(Vector3.zero, false)
	return false
end, { "NoFarm" })
return nil
