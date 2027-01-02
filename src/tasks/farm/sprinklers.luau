const Manager = require("@s/core/manager")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State
const StateFollow = require("@s/features/follow")

const Walk = require("@s/movement/walk")
const FarmParticle = require("@s/movement").FarmParticle
const Hit = require("@s/tasks/farm/utils/hit")

const SprinklerCheck = require("@s/features/sprinkler_check")
const WaitWhile = require("@s/services").WaitWhile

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

const RETRY_SECONDS = 10
local retry_at = 0

Manager.Add("sprinklers", function(context)
	const field = State.FieldName
	const field_pos = State.FieldPosition

	if not field or not field_pos then
		return true
	end

	const spot = context.OneSprinkler
	const placed = if spot then State.SprinklersSpot == spot else State.SprinklersField == field

	const follow_only = StateConfig.follow ~= "None" and StateConfig.follow_sprinkler_only
	if follow_only and StateFollow.Field ~= field then
		return true
	end

	const sprinkler = Cache().EquippedSprinkler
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

	if placed and (os.clock() < retry_at or not SprinklerCheck.Missing(sprinkler, positions)) then
		return true
	end

	if context.Avoid then
		for _, pos in positions do
			if Hit(context.Avoid, State.Root.Position, pos) then
				return true
			end
		end
	end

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

		const landed = Walk.WaitUntilLanded(State.Character, State.Humanoid)
		if not landed or context.Cancelled or context.Cancelled2 then
			return false
		end

		Event.PlayerActivesCommand({
			Name = "Sprinkler Builder",
		})

		if i < count then
			task.wait(0.8)
		end
	end

	-- it takes a moment to appear; without it the next try waits, so that farming goes on
	const appeared = WaitWhile(function()
		return not context.Cancelled and not context.Cancelled2 and not SprinklerCheck.Find(sprinkler, positions)
	end, 1.5)
	retry_at = if appeared then 0 else os.clock() + RETRY_SECONDS

	SprinklerCheck.Placed(if spot then nil else field, spot)
	return true
end, { "ComboField", "NoFarm", "SkipSprinklers" })
return nil
