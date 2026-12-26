const State = require("@s/state")
const Remotes = require("@s/remotes")
const GetBuffTile = Remotes.GetBuffTile
const CountBees = Remotes.StatTools.CountBees

export type SpeedSegment = {
	read Start: number,
	read End: number,
	read Speed: number,
}

export type SpeedTimeline = {
	read TravelTime: (distance: number, start_offset: number?) -> number,
	read CanReachSq: (dist_sq: number, pickup_radius: number, remaining: number) -> boolean,
}

type ExpiryEvent = {
	read Time: number,
	read Mul: number?,
	read AddDelta: number?,
}

const CACHE_TTL = 0.1
const HASTY_CACHE_TTL = 10
const HORIZON = 20

const TIMED_MUL_BUFFS: { { read Name: string, read Factor: number } } = {
	{ Name = "Haste+", Factor = 2 },
	{ Name = "Super Smoothie", Factor = 1.25 },
	{ Name = "Oil", Factor = 1.2 },
	{ Name = "Market Megaboost", Factor = 1.25 },
	{ Name = "Test Realm Megaboost 2", Factor = 1.2 },
	{ Name = "Splinter Trap", Factor = 0.75 },
}

const TIMED_ADD_BUFFS: { { read Name: string, read Value: number } } = {
	{ Name = "Coconut Haste Surge", Value = 10 },
	{ Name = "New Golfer's Luck", Value = 2 },
}

const BEAR_MORPH_BUFFS = {
	"Brown Bear Morph",
	"Panda Bear Morph",
	"Polar Bear Morph",
	"Mother Bear Morph",
	"Black Bear Morph",
	"Science Bear Morph",
	"Gummy Bear Morph",
}

local cached_bees: number? = nil
local cached_hasty_at = -math.huge
local cached_static_mul = 1

local cached_timeline: SpeedTimeline? = nil
local cached_timeline_at = -math.huge
local cached_ws = -1

const function get_static_mul(now_clock: number): number
	const bees = State.Bees
	if bees ~= cached_bees or now_clock - cached_hasty_at >= HASTY_CACHE_TTL then
		cached_bees = bees
		cached_hasty_at = now_clock
		cached_static_mul = if CountBees(nil, { BeeType = "Hasty", Gifted = true }) > 0 then 1.15 else 1
	end

	return cached_static_mul
end

const function remaining_time(name: string, now_server: number): (number?, number?)
	const tile = GetBuffTile(name)
	if not tile or type(tile.TimerStart) ~= "number" or type(tile.TimerDur) ~= "number" then
		return nil, nil
	end

	const remaining = tile.TimerStart + tile.TimerDur - now_server
	if remaining <= 0 then
		return nil, nil
	end

	return remaining, tile.Combo
end

const function make_constant_timeline(speed: number): SpeedTimeline
	const function TravelTime(distance: number, _start_offset: number?): number
		if distance <= 0 then
			return 0
		end
		return if speed > 0 then distance / speed else math.huge
	end

	const function CanReachSq(dist_sq: number, pickup_radius: number, remaining: number): boolean
		if remaining <= 0 then
			return false
		end
		if speed <= 0 then
			return false
		end
		const max_dist = speed * remaining + pickup_radius
		return dist_sq < max_dist * max_dist
	end

	return {
		TravelTime = TravelTime,
		CanReachSq = CanReachSq,
	}
end

const function Build(): SpeedTimeline
	const now_clock = os.clock()
	const current_ws = State.Humanoid.WalkSpeed

	if cached_timeline and now_clock - cached_timeline_at < CACHE_TTL and current_ws == cached_ws then
		return cached_timeline
	end

	const now_server = workspace:GetServerTimeNow()
	const static_mul = get_static_mul(now_clock)
	const frozen_rem = remaining_time("Frozen", now_server)

	local timeline: SpeedTimeline

	if frozen_rem and current_ws <= 0 then
		const post_speed = 20 * static_mul
		const seg_end = frozen_rem

		const function TravelTime(distance: number, start_offset: number?): number
			if distance <= 0 then
				return 0
			end
			const start_t = start_offset or 0
			const wait_time = if start_t < seg_end then seg_end - start_t else 0
			return if post_speed > 0 then wait_time + distance / post_speed else math.huge
		end

		const function CanReachSq(dist_sq: number, pickup_radius: number, remaining: number): boolean
			if remaining <= seg_end then
				return dist_sq <= pickup_radius * pickup_radius and remaining > 0
			end
			if post_speed <= 0 then
				return false
			end
			const max_dist = post_speed * (remaining - seg_end) + pickup_radius
			return dist_sq < max_dist * max_dist
		end

		timeline = {
			TravelTime = TravelTime,
			CanReachSq = CanReachSq,
		}
	else
		const events: { ExpiryEvent } = {}
		local active_mul = 1
		local start_speed = current_ws

		const haste_rem, haste_combo = remaining_time("Haste", now_server)
		if haste_rem then
			const factor = 1 + 0.1 * math.max(1, haste_combo or 1)
			active_mul *= factor
			if haste_rem <= HORIZON then
				table.insert(events, { Time = haste_rem, Mul = factor })
			end
		end

		const smoothie_rem = remaining_time("Super Smoothie", now_server)
		for _, buff in TIMED_MUL_BUFFS do
			if buff.Name == "Oil" and smoothie_rem then
				continue
			end

			const rem = remaining_time(buff.Name, now_server)
			if rem then
				active_mul *= buff.Factor
				if rem <= HORIZON then
					table.insert(events, { Time = rem, Mul = buff.Factor })
				end
			end
		end

		for _, buff in TIMED_ADD_BUFFS do
			const rem = remaining_time(buff.Name, now_server)
			if rem and rem <= HORIZON then
				table.insert(events, { Time = rem, AddDelta = buff.Value })
			end
		end

		local latest_morph_rem: number? = nil
		for _, name in BEAR_MORPH_BUFFS do
			const rem = remaining_time(name, now_server)
			if rem and (not latest_morph_rem or rem > latest_morph_rem) then
				latest_morph_rem = rem
			end
		end

		if latest_morph_rem and latest_morph_rem <= HORIZON then
			-- Bear Morph sets base PlayerMovespeed to 24 instead of 20.
			table.insert(events, { Time = latest_morph_rem, AddDelta = 4 })
		end

		if #events == 0 and not frozen_rem then
			timeline = make_constant_timeline(current_ws)
		else
			const segments: { SpeedSegment } = {}
			local min_speed = math.huge
			local max_speed = 0

			if frozen_rem then
				table.insert(segments, { Start = 0, End = frozen_rem, Speed = 0 })
				min_speed = 0
			end

			table.sort(events, function(a: ExpiryEvent, b: ExpiryEvent)
				return a.Time < b.Time
			end)

			local cursor = frozen_rem or 0
			for _, ev in events do
				if ev.Time > cursor then
					table.insert(segments, { Start = cursor, End = ev.Time, Speed = start_speed })
					if start_speed < min_speed then
						min_speed = start_speed
					end
					if start_speed > max_speed then
						max_speed = start_speed
					end
					cursor = ev.Time
				end

				if ev.Mul then
					start_speed /= ev.Mul
					active_mul /= ev.Mul
				elseif ev.AddDelta then
					start_speed = math.max(1, start_speed - ev.AddDelta * static_mul * active_mul)
				end
			end

			const final_speed = start_speed
			if final_speed < min_speed then
				min_speed = final_speed
			end
			if final_speed > max_speed then
				max_speed = final_speed
			end

			const seg_count = #segments

			const function TravelTime(distance: number, start_offset: number?): number
				if distance <= 0 then
					return 0
				end

				const start_t = start_offset or 0
				local t = start_t
				local remaining_dist = distance

				for i = 1, seg_count do
					const seg = segments[i]
					if seg.End <= t then
						continue
					end

					if t < seg.Start then
						t = seg.Start
					end

					const dt = seg.End - t
					if seg.Speed > 0 then
						const coverable = seg.Speed * dt
						if remaining_dist <= coverable then
							return (t - start_t) + remaining_dist / seg.Speed
						end

						remaining_dist -= coverable
					end

					t = seg.End
				end

				if final_speed <= 0 then
					return math.huge
				end

				return (t - start_t) + remaining_dist / final_speed
			end

			const function CanReachSq(dist_sq: number, pickup_radius: number, remaining: number): boolean
				if remaining <= 0 then
					return false
				end

				if min_speed > 0 then
					const safe = min_speed * remaining + pickup_radius
					if dist_sq <= safe * safe then
						return true
					end
				end

				if max_speed <= 0 then
					return false
				end

				const upper = max_speed * remaining + pickup_radius
				if dist_sq > upper * upper then
					return false
				end

				const walk_dist = math.max(0, math.sqrt(dist_sq) - pickup_radius)
				return TravelTime(walk_dist, 0) < remaining
			end

			timeline = {
				TravelTime = TravelTime,
				CanReachSq = CanReachSq,
			}
		end
	end

	cached_timeline = timeline
	cached_timeline_at = now_clock
	cached_ws = current_ws
	return timeline
end

return {
	Build = Build,
}
