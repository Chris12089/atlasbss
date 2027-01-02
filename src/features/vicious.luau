const Types = require("@s/types")
const StateConfig = require("@s/core/config").State

const Cache = require("@s/remotes").Cache
const FieldAvailable = require("@s/features/field_available")

const function is_daily_ready(): boolean
	const last = Cache().SystemTimes.DailyVStingers
	return not last or workspace:GetServerTimeNow() - last > 24 * 3600
end

const function IsAllowed(data: Types.ViciousData): boolean
	if
		not StateConfig.vicious
		or data.Lvl < StateConfig.vicious_min
		or data.Lvl > StateConfig.vicious_max
		or StateConfig.vicious_gifted and not data.Gifted
		or not FieldAvailable(data.Field)
	then
		return false
	end

	return not StateConfig.vicious_daily or StateConfig.vicious_ignore and data.Gifted or is_daily_ready()
end

return {
	IsAllowed = IsAllowed,
}
