const Types = require("@s/types")
const Manager = require("@s/core/manager")
const RunService = require("@s/services").RunService

const State = require("@s/state")
const StateConfig = require("@s/core/config").State

const Bucket = require("@s/listeners/state").Items.PuppyBall
const FindField = require("@s/movement/field").Find

const GetBuffTile = require("@s/remotes").GetBuffTile
const CheckRange = require("@s/tasks/farm/utils/check_range")
const Hit = require("@s/tasks/farm/utils/hit")

const function has_guidance(): boolean
	const tile = GetBuffTile("Reindeer Guidance")
	if not tile or tile.Combo < 10 then
		return false
	end

	const elapsed = workspace:GetServerTimeNow() - tile.TimerStart
	return elapsed < tile.TimerDur / 2
end

const function can_chase(context: Types.Context, data: Types.PuppyBallData): boolean
	const pos = data.Ball.Position

	return os.clock() >= data.ReadyAt
		and FindField(pos) == State.FieldName
		and CheckRange(pos, context.Origin, context.Range)
		and not (context.Avoid and Hit(context.Avoid, State.Root.Position, pos))
end

Manager.Add("puppy_ball", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.puppy_ball = nil
		return true
	end

	if StateConfig.puppy_ball_guidance and has_guidance() then
		return true
	end

	local target: Types.PuppyBallData?
	for _, data in Bucket do
		if can_chase(context, data) then
			target = data
			break
		end
	end

	if not target then
		return true
	end

	const root = State.Root
	const humanoid = State.Humanoid
	const give_up = os.clock() + 3

	while Bucket[target.Ball] and not context.Cancelled and not context.Cancelled2 and can_chase(context, target) do
		const offset = (target.Ball.Position - root.Position) * Vector3.new(1, 0, 1)
		humanoid:Move(if offset.Magnitude > 0.5 then offset.Unit else Vector3.zero, false)
		RunService.PreRender:Wait()

		if os.clock() > give_up then
			target.ReadyAt = os.clock() + 1
		end
	end

	return false
end, { "NoFarm" })
return nil
