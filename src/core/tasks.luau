const State = require("@s/state")
const list: { [string]: thread? } = {}

const function Cancel(name: string)
	const t = list[name]
	if t then
		pcall(task.cancel, t)
		list[name] = nil
	end
end

const function Add<R...>(name: string, fn: () -> R...)
	Cancel(name)

	const t = coroutine.create(function()
		const identity = getthreadidentity()

		const ok, err = xpcall(function()
			fn()
			return nil
		end, function(message)
			return debug.traceback(tostring(message), 2)
		end)

		setthreadidentity(identity)

		if list[name] == coroutine.running() then
			list[name] = nil
		end

		if not ok then
			const notify = assert(State.Notify)
			notify(`Task Failed`, `{name}: {err}`, { Type = "error", Persistent = true })
		end
	end)

	list[name] = t
	task.spawn(t)
end

const function Get(name: string): thread?
	return list[name]
end

const function CancelAll()
	for name in list do
		Cancel(name)
	end
end

return {
	Add = Add,
	Get = Get,
	Cancel = Cancel,
	CancelAll = CancelAll,
}
