const FieldAvailable = require("@s/features/field_available")
const StatTools = require("@s/remotes").StatTools

const CHECK_INTERVAL = 1
local next_check = 0
local in_round = false

return function(field: string): boolean
	const now = os.clock()
	if now >= next_check then
		next_check = now + CHECK_INTERVAL
		in_round = StatTools.CheckIfRoboBearChallengeRoundIsRunning() == true
	end

	return not in_round and FieldAvailable(field)
end
