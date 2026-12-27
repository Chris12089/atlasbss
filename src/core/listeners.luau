const list: { [string]: RBXScriptConnection? } = {}

const function Add(name: string, listener: RBXScriptConnection)
	const old = list[name]
	if old == listener then
		return
	end

	list[name] = listener

	if old then
		pcall(old.Disconnect, old)
	end
end

const function Get(name: string): RBXScriptConnection?
	return list[name]
end

const function Disconnect(name: string): boolean
	const listener = list[name]
	if not listener then
		return false
	end

	list[name] = nil
	pcall(listener.Disconnect, listener)
	return true
end

const function DisconnectAll()
	const names = {}
	for name in list do
		table.insert(names, name)
	end

	for _, name in names do
		Disconnect(name)
	end
end

return {
	Add = Add,
	Get = Get,
	Disconnect = Disconnect,
	DisconnectAll = DisconnectAll,
}
