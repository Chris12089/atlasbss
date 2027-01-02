const Manager = require("@s/core/manager")
const Listeners = require("@s/core/listeners")
const StateConfig = require("@s/core/config").State
const State = require("@s/state")
const RunService = require("@s/services").RunService

const Items = require("@s/listeners/state").Items
const Balls = Items.PuppyBall

const FLAT = Vector3.new(1, 0, 1)
const TOUCH_RANGE = 5
const TOUCH_TIME = 0.2
const KICK_GAIN = 2
const HIT_CHANGE = 8
const TRAIL_RATE = 8
const ROLL_SLOWDOWN = 20
const FETCH_RANGE = 15
const FETCH_TIME = 10

const function watch(ball: Part)
	const data = { Ball = ball, Ready = true }
	Balls[ball] = data

	Manager.EnabledTasks.puppy_ball = true
	Manager.CancelTask2("puppy_ball")

	local peak = 0
	local touched = 0
	local trail = Vector3.zero

	while Balls[ball] == data do
		const dt = RunService.PreRender:Wait()
		const now = os.clock()
		const velocity = ball.AssemblyLinearVelocity * FLAT
		const speed = velocity.Magnitude
		const change = (velocity - trail).Magnitude

		trail = trail:Lerp(velocity, math.min(dt * TRAIL_RATE, 1))

		const offset = (ball.Position - State.Root.Position) * FLAT
		if offset.Magnitude < TOUCH_RANGE then
			touched = now
		end

		if speed > peak + KICK_GAIN or touched == now and change > HIT_CHANGE then
			peak = speed
			data.Ready = now - touched > TOUCH_TIME and velocity:Dot(offset) < 0

			if data.Ready then
				Manager.CancelTask2("puppy_ball")
			end
		else
			peak = math.max(speed, peak - ROLL_SLOWDOWN * dt)
		end
	end
end

const function is_own(ball: Part): boolean
	const token = Items.FetchToken
	return token ~= nil
		and os.clock() - token.Time < FETCH_TIME
		and ((ball.Position - token.Pos) * FLAT).Magnitude < FETCH_RANGE
end

const function added(instance: Instance)
	if instance.Name == "TennisBall" and instance:IsA("Part") and is_own(instance) then
		task.spawn(watch, instance)
	end
end

const function removed(instance: Instance)
	Balls[instance] = nil
end

return function()
	const enabled = StateConfig.puppy_ball
	Items.TaskPrioTokens.Fetch = enabled and true or nil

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
