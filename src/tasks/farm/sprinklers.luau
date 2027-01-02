const Manager = require("@s/core/manager")
const WaitWhile = require("@s/services").WaitWhile
const State = require("@s/state")
const StateConfig = require("@s/core/config").State
const StateFollow = require("@s/features/follow")

const Walk = require("@s/movement/walk")
const FarmParticle = require("@s/movement").FarmParticle
const Hit = require("@s/tasks/farm/utils/hit")

const Remotes = require("@s/remotes")
const Event = Remotes.Event
const Cache = Remotes.Cache

const SPRINKLER_POSITIONS: { [string]: { Vector3 }? } = {
	["Silver Soakers"] = {
		Vector3.new(-12, 0, -12),
		Vector3.new(12, 0, 12),
	},
	["Golden Gushers"] = {
		Vector3.new(12, 0, -12),
		Vector3.new(-16, 0, -12),
		Vector3.new(0, 0, 12),
	},
	["Diamond Drenchers"] = {
		Vector3.new(-16, 0, 0),
		Vector3.new(16, 0, 0),
		Vector3.new(0, 0, 16),
		Vector3.new(0, 0, -16),
	},
}

const BUILDER = "Sprinkler Builder"
local next_use = 0
local retry_after = 0
local retry_field: string?
local retry_spot: Vector3?
local placed_type: string?

const function last_use(): number?
	const times = Cache().PlayerActiveTimes
	return times and times[BUILDER]
end

Manager.Add("sprinklers", function(context)
	const field = State.FieldName
	const field_pos = State.FieldPosition

	if not field or not field_pos then
		return true
	end

	const sprinkler = Cache().EquippedSprinkler
	if sprinkler ~= placed_type then
		State.SprinklersField = nil
		State.SprinklersSpot = nil
		placed_type = sprinkler
		retry_after = 0
	end

	const spot = context.OneSprinkler
	const placed = if spot then State.SprinklersSpot == spot else State.SprinklersField == field

	const follow_only = StateConfig.follow ~= "None" and StateConfig.follow_sprinkler_only
	if placed or follow_only and StateFollow.Field ~= field then
		return true
	end

	if retry_field == field and retry_spot == spot and os.clock() < retry_after then
		return true
	end

	local positions: { Vector3 }

	if spot then
		positions = { spot }
	elseif sprinkler == "The Supreme Saturator" or sprinkler == "Basic Sprinkler" then
		positions = { field_pos }
	else
		-- stylua: ignore start
		const offsets = if sprinkler then SPRINKLER_POSITIONS[sprinkler] else nil
		if not offsets then return true end
		-- stylua: ignore end

		positions = {}
		for i, offset in offsets do
			positions[i] = field_pos + offset
		end
	end

	if context.Avoid then
		for _, pos in positions do
			if Hit(context.Avoid, State.Root.Position, pos) then
				return true
			end
		end
	end

	local missing_history = false
	const count = #positions
	for i, pos in positions do
		if context.Cancelled or context.Cancelled2 or not FarmParticle(pos, 4) then
			return false
		end

		task.wait(0.1)
		if i > 1 then
			Walk.Jump()
			task.wait(0.2)
		end

		-- The Builder has a one-second cooldown, including across fields and puffshrooms.
		const last = last_use()
		local delay = next_use - os.clock()
		if last then
			delay = math.max(delay, 1.1 - (workspace:GetServerTimeNow() - last))
		end
		if delay > 0 then
			task.wait(math.min(delay, 1.1))
		end

		const landed = Walk.WaitUntilLanded(State.Character, State.Humanoid)
		if not landed or context.Cancelled or context.Cancelled2 then
			return false
		end

		if State.FieldName ~= field or Cache().EquippedSprinkler ~= sprinkler then
			return false
		end

		const before = last_use()
		next_use = os.clock() + 1.1
		State.SprinklersField = nil
		State.SprinklersSpot = nil
		Event.PlayerActivesCommand({ Name = BUILDER })

		-- Use only this player's Builder history. Nearby models can belong to another player.
		const function waiting(): boolean
			const stamp = last_use()
			return not context.Cancelled and not context.Cancelled2 and (not stamp or stamp <= (before or 0))
		end
		const confirmed = (missing_history and not before) or WaitWhile(waiting, 1.5)
		if context.Cancelled or context.Cancelled2 or State.FieldName ~= field then
			return false
		end
		if not confirmed then
			if before then
				retry_field, retry_spot = field, spot
				retry_after = os.clock() + 10
				return true
			end
			-- No history yet. Finish all positions even if this client never reports Builder uses.
			missing_history = true
		end

		if i < count then
			task.wait(0.8)
		end
	end

	if missing_history then
		retry_field, retry_spot = field, spot
		retry_after = os.clock() + 60
		return true
	end
	retry_after = 0
	State.SprinklersField = if spot then nil else field
	State.SprinklersSpot = spot
	return true
end, { "ComboField", "NoFarm", "SkipSprinklers" })
return nil
