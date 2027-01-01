const StateConfig = require("@s/core/config").State
const IsMobReady = require("@s/remotes").IsMobReady

--- The chosen field, or the one to farm instead and why while its boss is alive.
return function(): (string, string?)
	const field = StateConfig.field

	if field == "Coconut Field" and IsMobReady("CoconutCrab") then
		return "Spider Field", "Coconut Crab is alive"
	elseif field == "Stump Field" and not StateConfig.snail and IsMobReady("StumpSnail") then
		return "Pine Tree Forest", "Stump Snail is alive"
	end

	return field, nil
end
