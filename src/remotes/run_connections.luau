const SecureCall = require("@s/remotes/secure_call")

--- Calls the functions that the game connected to the signal, `mask` is the game script that connected them
return function(signal: RBXScriptSignal, mask: Instance, ...: unknown)
	for _, conn in getconnections(signal) do
		const fn = conn.Function
		if fn then
			SecureCall(fn, mask, ...)
		end
	end
end
