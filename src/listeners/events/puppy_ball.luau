const Manager = require("@s/core/manager")
const Listeners = require("@s/core/listeners")
const StateConfig = require("@s/core/config").State
const State = require("@s/state")
const RunService = require("@s/services").RunService
const CancelInField = require("@s/listeners/cancel_in_field")

const Items = require("@s/listeners/state").Items
const Balls = Items.PuppyBall

const BALL_NAMES: { [string]: boolean? } = {
	TennisBall = true,
	ReindeerBall = true,
}

const FLAT = Vector3.new(1, 0, 1)
const KICK_GAIN = 2
const ROLL_SLOWDOWN = 20

const function watch(ball: BasePart)
	const data = { Ball = ball, ReadyAt = 0 }
	Balls[ball] = data

	Manager.EnabledTasks.puppy_ball = true
	CancelInField("puppy_ball", ball.Position)

	local peak = 0
	local touched = 0
	local heading = Vector3.zero

	while State.Active and Balls[ball] == data do
		const dt = RunService.PreRender:Wait()
		const now = os.clock()

		const velocity = ball.AssemblyLinearVelocity * FLAT
		const speed = velocity.Magnitude
		const offset = (ball.Position - State.Root.Position) * FLAT

		if offset.Magnitude < 5 then
			touched = now
		end

		const near = now - touched < 0.2
		if not near then
			heading = velocity
		end

		-- only a kick adds speed, a wall bounce doesn't
		if speed > peak + KICK_GAIN or near and velocity:Dot(heading) < 0 then
			peak = speed
			heading = velocity

			if not near and velocity:Dot(offset) < 0 then
				data.ReadyAt = now
				CancelInField("puppy_ball", ball.Position)
			else
				-- go after it again if it never gets kicked back
				data.ReadyAt = now + 3
			end
		else
			peak = math.max(speed, peak - ROLL_SLOWDOWN * dt)
		end
	end
end

const function is_own(ball: BasePart): boolean
	const token = Items.FetchToken
	return token ~= nil and os.clock() - token.Time < 10 and ((ball.Position - token.Pos) * FLAT).Magnitude < 15
end

const function added(instance: Instance)
	if BALL_NAMES[instance.Name] and instance:IsA("BasePart") and is_own(instance) then
		task.spawn(watch, instance)
	end
end

const function removed(instance: Instance)
	Balls[instance] = nil
end

return function()
	const enabled = StateConfig.puppy_ball
	Items.TaskPrioTokens.Fetch = enabled or nil

	if enabled and not Listeners.Get("puppy_ball1") then
		Listeners.Add("puppy_ball1", workspace.ChildAdded:Connect(added))
		Listeners.Add("puppy_ball2", workspace.ChildRemoved:Connect(removed))

		for _, instance in workspace:GetChildren() do
			added(instance)
		end
	elseif not enabled then
		Listeners.Disconnect("puppy_ball1")
		Listeners.Disconnect("puppy_ball2")

		table.clear(Balls)
		Manager.EnabledTasks.puppy_ball = nil
	end
end
