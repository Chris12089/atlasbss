const list: { [string]: RBXScriptConnection? } = {}

const function Add(name: string, listener: RBXScriptConnection)
	const old = list[name]
	list[name] = listener

	if old then
		pcall(old.Disconnect, old)
	end
end

const function Get(name: string): RBXScriptConnection?
	return list[name]
end

const function Disconnect(name: string)
	const listener = list[name]
	if listener then
		pcall(listener.Disconnect, listener)
		list[name] = nil
	end
end

const function DisconnectAll()
	for name in list do
		Disconnect(name)
	end
end

return {
	Add = Add,
	Get = Get,
	Disconnect = Disconnect,
	DisconnectAll = DisconnectAll,
}
