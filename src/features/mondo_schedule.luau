const Config = require("@s/core/config").State

-- One deadline per hourly spawn. Model replacement and player respawns must
-- not grant another attempt at the same Mondo.
local hour: number? = nil
local started: number? = nil
local exhausted = false

const function expired(): boolean
	const cycle = math.floor(workspace:GetServerTimeNow() / 3600)
	if hour ~= cycle then
		hour = cycle
		started = nil
		exhausted = false
	end
	local first = started
	if first and os.clock() - first >= math.clamp(Config.mondo_time or 15, 1, 15) * 60 then
		exhausted = true
	end
	return exhausted
end

const function start()
	if not expired() and not started then
		started = os.clock()
	end
end

const function prepareAt(): number?
	if not Config.mondo_prep then
		return nil
	end
	const now = workspace:GetServerTimeNow()
	const remaining = 3600 - now % 3600
	if remaining <= math.clamp(Config.mondo_prep_time or 20, 1, 60) then
		return now + remaining
	end
	return nil
end
return { Expired = expired, Start = start, PrepareAt = prepareAt }
