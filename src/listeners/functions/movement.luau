const Context = require("@s/state").Context
const Hooks = require("@s/listeners/state").List

const func = require("@s/remotes").CameraTools.DisablePlayerMovement
local original: (...unknown) -> ...unknown

const function on_event()
	Context.Cancelled = true
	return original()
end

if func then
	original = hookfunction(func, newcclosure(on_event))
	Hooks[func] = true
end
return true
