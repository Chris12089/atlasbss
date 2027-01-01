const Types = require("@s/types")
const Items = require("@s/listeners/state").Items
const Flames = Items.Flame

const GetField = require("@s/listeners/get_item_field")

const Remotes = require("@s/remotes")
const StateConfig = require("@s/core/config").State

const STAR = "Scorching Star Aura"

-- seconds left on a flame from which it gets hit
const LAST_SECONDS = 3
-- studs within which the scythe could hit a flame
const REACH_SQ = 20 * 20
-- tokens towards the next star from which flames are kept for it
const MIN_TOKENS = 20

-- the scythe hits what is in front of the player
const FRONT = 0.6

--- When the star ends, nil without a star or without the Dark Scythe.
--- The flames are kept for a star that is about to start as well.
const function star_end(): number?
	if not StateConfig.scorching or not StateConfig.scorching_refresh then
		return nil
	end

	const tile = Remotes.GetBuffTile(STAR)
	const active = tile and Remotes.GetBuffInfo(STAR)
	const tokens = Items.Scorching

	if not active and (not tokens or tokens < MIN_TOKENS) then
		return nil
	end

	if Remotes.Cache().EquippedCollector ~= "Dark Scythe" then
		return nil
	end

	if not tile or not active then
		return math.huge
	end

	const left = tile.TimerStart + tile.TimerDur - workspace:GetServerTimeNow()
	return if left > 0 then os.clock() + left else nil
end

--- Whether a flame gets hit when `left` seconds are left: almost out, or it outlives the star anyway
const function is_due(flame: Types.FlameData, left: number, star: number): boolean
	return left <= LAST_SECONDS or flame.End >= star
end

--- The flame to face, and whether to stop swinging because a flame in reach can still burn for a while
const function Aim(field: string, start_pos: Vector3): (Vector3?, boolean)
	const star = star_end()
	if not star then
		return nil, false
	end

	const now = os.clock()
	local wait = false
	const due: { Vector3 } = {}

	for pos, flame in Flames do
		const left = flame.End - now
		if flame.Dark or left <= 0 or GetField(pos, flame, Flames, pos) ~= field then
			continue
		end

		const dx, dz = pos.X - start_pos.X, pos.Z - start_pos.Z
		if dx * dx + dz * dz > REACH_SQ then
			continue
		end

		if not is_due(flame, left, star) then
			wait = true
		else
			table.insert(due, pos)
		end
	end

	-- the direction that hits the most of them at once
	local best, best_count = nil, 0
	for _, pos in due do
		const direction = (pos - start_pos) * Vector3.new(1, 0, 1)
		local count = 0

		for _, other in due do
			const offset = (other - start_pos) * Vector3.new(1, 0, 1)
			if offset:Dot(direction) >= FRONT * offset.Magnitude * direction.Magnitude then
				count += 1
			end
		end

		if count > best_count then
			best, best_count = pos, count
		end
	end

	return best, wait and not best
end

return { Aim = Aim }
