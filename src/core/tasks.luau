const State = require("@s/state")
const list: { [string]: thread? } = {}

const function Cancel(name: string): boolean
	const t = list[name]
	if not t then
		return false
	end

	list[name] = nil
	if t ~= coroutine.running() then
		pcall(task.cancel, t)
	end
	return true
end

const function Add<R...>(name: string, fn: () -> R...): thread
	Cancel(name)

	local t: thread
	t = coroutine.create(function()
		const ok, err = xpcall(function()
			fn()
			return nil
		end, function(message)
			return debug.traceback(tostring(message), 2)
		end)

		if list[name] == t then
			list[name] = nil
		end

		if not ok then
			const notify = State.Notify
			if notify then
				notify(`Task Failed`, `{name}: {err}`, { Type = "error", Persistent = true })
			else
				warn(`Task Failed: {name}: {err}`)
			end
		end
	end)

	list[name] = t
	const ok, err = pcall(task.spawn, t)
	if not ok then
		if list[name] == t then
			list[name] = nil
		end
		error(err, 2)
	end
	return t
end

const function Get(name: string): thread?
	return list[name]
end

const function CancelAll()
	const names = {}
	for name in list do
		table.insert(names, name)
	end

	for _, name in names do
		Cancel(name)
	end
end

return {
	Add = Add,
	Get = Get,
	Cancel = Cancel,
	CancelAll = CancelAll,
}
