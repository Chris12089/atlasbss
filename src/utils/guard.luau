const Types = require("@s/types")
const State = require("@s/state")

type TaskFn = (Types.Context) -> boolean | string

return function(title: string, get_key: () -> unknown, fn: TaskFn): TaskFn
	local failed: unknown

	return function(context: Types.Context): boolean | string
		const key = get_key()
		if key ~= nil and key == failed then
			return true
		end

		const identity = getthreadidentity()
		const ok, result = xpcall(fn, function(message)
			return debug.traceback(tostring(message), 2)
		end, context)

		if ok then
			return result
		end

		setthreadidentity(identity)
		failed = key

		const notify = assert(State.Notify)
		notify(`{title} stopped`, tostring(result), { Type = "error", Persistent = true })
		return true
	end
end
