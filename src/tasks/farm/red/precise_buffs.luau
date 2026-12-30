const StateConfig = require("@s/core/config").State
const GetBuffTile = require("@s/remotes").GetBuffTile

const Services = require("@s/services")
const BeamDur = Services.ReplicatedStorage.Config.TargetPracticeBeamDur.Value

const Items = require("@s/listeners/state").Items
const Fields = Items.Field
const TokensIdMap = Items.TokensIdMap

const BUFF_MARGIN = 3.5
const PRECISION_CRITICAL_MARGIN = 5
const FIELD_TOKEN_MIN_LIFE = 1.5

const function HasFieldToken(field: string, name: string, now: number): boolean
	const field_bucket = Fields[field]
	if not field_bucket then
		return false
	end

	for i, data in field_bucket.BuffToken do
		if data.Name == name then
			const token = TokensIdMap[i]
			if token and token.End - now > FIELD_TOKEN_MIN_LIFE then
				return true
			end
		end
	end

	return false
end

const function NeedsSpawn(field: string, name: string, now: number, server_time: number): boolean
	const tile = GetBuffTile(name)
	const time_left = if tile then tile.TimerDur - (server_time - tile.TimerStart) else 0
	const lead = if tile then math.min(tile.TimerDur * 0.6, BeamDur + BUFF_MARGIN) else BeamDur + BUFF_MARGIN

	return time_left <= lead and not HasFieldToken(field, name, now)
end

const function IsPrecisionCritical(server_time: number): boolean
	const tile = GetBuffTile("Precision")
	if not tile or tile.Combo == 0 then
		return true
	end

	return tile.TimerDur - (server_time - tile.TimerStart) <= BeamDur + PRECISION_CRITICAL_MARGIN
end

const function GetUrgentBuffs(field: string, now: number, server_time: number): (boolean, boolean)
	if not StateConfig.precise then
		return false, false
	end

	const need_focus = StateConfig.precise_focus and NeedsSpawn(field, "Focus", now, server_time)
	const need_red = StateConfig.precise_red_boost and NeedsSpawn(field, "Red Boost", now, server_time)

	return need_focus, need_red
end

return {
	BeamDur = BeamDur,
	HasFieldToken = HasFieldToken,
	NeedsSpawn = NeedsSpawn,
	IsPrecisionCritical = IsPrecisionCritical,
	GetUrgentBuffs = GetUrgentBuffs,
}
