const Types = require("@s/types")
const State = require("@s/state")
const Cache = require("@s/remotes").Cache
const StateConfig = require("@s/core/config").State

const GROUP_ID = 3982592

--- Whether a switch can be turned on. If not, the player is told why.
return function(title: string, options: Types.SwitchOptions?): boolean
	if not options then
		return true
	end

	local message: string?

	if options.Cannon and not StateConfig.cannon then
		message = "You must enable the red cannon"
	elseif options.Bee then
		--todo hive features
		--[[ const bees = Config.State.hive_bee
		if type(bees) ~= "table" or not next(bees) then
			message = "No bee selected"
		end ]]
	elseif options.Group then
		local joined

		for _, group in Cache().Groups do
			if group == GROUP_ID then
				joined = true
				break
			end
		end

		if not joined then
			message = "You must join the bss group"
		end
	end

	if message then
		const notify = assert(State.Notify)
		notify(title, message, { Type = "warning" })
		return false
	end

	return true
end
