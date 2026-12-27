const Types = require("@s/types")

export type Driver = {
	read Position: () -> Vector3,
	read Move: (Vector3) -> (),
	read Wait: () -> number?,
	read Clock: () -> number,
	read Cancelled: () -> boolean,
	read Exists: () -> boolean,
	read Token: Types.Token?,
	read Jump: (() -> ())?,
}

const APPROACH = 1.5
const STOP = 0.5
const CONFIRM = 0.45
const RETRY = 0.75
const STUCK = 0.45
const LIMIT = 8
const COLLECTION_RADIUS = 5

const function horizontal(from: Vector3, to: Vector3): number
	const dx, dz = to.X - from.X, to.Z - from.Z
	return math.sqrt(dx * dx + dz * dz)
end

const function retry(token: Types.Token?, now: number)
	if not token or type(token.End) ~= "number" or token.End ~= token.End then
		return
	end
	const attempts = (token.Attempts or 0) + 1
	token.Attempts = attempts
	token.RetryAfter = if attempts >= 3 then token.End else math.min(now + RETRY * attempts, token.End)
end

const function Farm(target: Vector3, driver: Driver): boolean
	const start = driver.Clock()
	local last = driver.Position()
	const origin = last
	local last_moved = start
	local close_since: number?
	local nudge: Vector3?
	local nudge_start: number?
	local still_frames = 0
	local jumped = false
	local confirmed = false

	while true do
		if driver.Cancelled() then
			return false
		end
		if not driver.Exists() then
			return true
		end

		const now = driver.Clock()
		const token = driver.Token
		if token and (type(token.End) ~= "number" or token.End ~= token.End or token.End <= now) then
			return false
		end
		if now - start > LIMIT then
			retry(token, now)
			return false
		end

		const pos = driver.Position()
		const distance = horizontal(pos, target)
		const spatial = (target - pos).Magnitude
		if (pos - last).Magnitude >= 0.1 then
			last = pos
			last_moved = now
			still_frames = 0
		else
			still_frames += 1
		end

		if distance <= APPROACH then
			close_since = close_since or now
			if distance <= STOP then
				nudge = nil
				nudge_start = nil
				driver.Move(Vector3.zero)
			else
				const direction = Vector3.new(target.X - pos.X, 0, target.Z - pos.Z)
				driver.Move(direction / math.max(distance, 1))
			end
			if now - close_since >= CONFIRM and distance <= STOP and spatial < COLLECTION_RADIUS then
				confirmed = true
				break
			end
			if spatial >= COLLECTION_RADIUS and target.Y > pos.Y + 4 and not jumped and driver.Jump then
				jumped = true
				driver.Jump()
			end
		elseif close_since then
			close_since = nil
		end

		if not nudge and distance > STOP and distance <= 3 and now - last_moved >= 0.3 and still_frames >= 3 then
			const dx, dz = target.X - origin.X, target.Z - origin.Z
			local direction = Vector3.new(dx, 0, dz)
			if direction.Magnitude < 0.1 then
				direction = Vector3.new(target.X - pos.X, 0, target.Z - pos.Z)
			end
			if direction.Magnitude >= 0.1 then
				nudge = target + direction.Unit * 2
				nudge_start = now
			end
		end

		if nudge and nudge_start then
			if now - nudge_start >= 0.45 or horizontal(pos, nudge) <= 0.75 then
				if distance <= STOP and spatial < COLLECTION_RADIUS then
					confirmed = true
					break
				end
				retry(token, now)
				return false
			end
			const direction = Vector3.new(nudge.X - pos.X, 0, nudge.Z - pos.Z)
			if direction.Magnitude > 0.05 then
				driver.Move(direction.Unit)
			end
		elseif distance > APPROACH then
			if now - start >= 0.2 and now - last_moved >= STUCK and still_frames >= 3 then
				retry(token, now)
				return false
			end
			const direction = Vector3.new(target.X - pos.X, 0, target.Z - pos.Z)
			if direction.Magnitude > 0.05 then
				driver.Move(direction.Unit)
			end
		end

		driver.Wait()
	end

	if confirmed then
		retry(driver.Token, driver.Clock())
	end
	return true
end

return { Farm = Farm, Approach = APPROACH, Stop = STOP, Confirm = CONFIRM, CollectionRadius = COLLECTION_RADIUS }
