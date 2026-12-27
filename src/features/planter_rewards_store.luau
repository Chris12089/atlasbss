const Rewards = require("@s/features/planter_rewards")
const Services = require("@s/services")

type Snapshot = { Planter: string?, Field: string?, Growth: number?, Unloaded: boolean? }

const data = Rewards.New()
const snapshots: { [string]: Snapshot } = {}
const finished: { [string]: number? } = {}
local loaded: string?

const function path(): string?
	const player = Services.LocalPlayer
	if not player or player.UserId == nil then
		return nil
	end
	return `atlas/planter_rewards_{tostring(player.UserId)}.json`
end

const function Now(): number
	const ok, value = pcall(function()
		return workspace:GetServerTimeNow()
	end)
	if ok and type(value) == "number" and value == value and value >= 0 and value < math.huge then
		return value
	end
	return if type(os.time) == "function" then os.time() else 0
end

const function Load()
	const file = path()
	if not file or loaded == file then
		return
	end
	if loaded then
		data.Clear()
		table.clear(snapshots)
		table.clear(finished)
	end
	loaded = file
	pcall(function()
		if isfile(file) then
			data.Import(Services.HttpService:JSONDecode(readfile(file)))
		end
	end)
end

const function Save(): boolean
	const file = path()
	if not file then
		return false
	end
	const ok = pcall(function()
		if not isfolder("atlas") then
			makefolder("atlas")
		end
		writefile(file, Services.HttpService:JSONEncode(data.Export()))
	end)
	return ok
end

const function Timers(): { [string]: number? }
	Load()
	return data.Timers
end

const function History(planter: string?): { string }?
	Load()
	return data.History(planter)
end

const function Mark(id: string, now: number?): boolean
	Load()
	if not data.Mark(id, now or Now()) then
		return false
	end
	Save()
	return true
end

const function Reset(id: string): boolean
	Load()
	if not data.Reset(id) then
		return false
	end
	Save()
	return true
end

const function Observe(id: number | string?, planter: string?, field: string?, growth: number?)
	if id == nil then
		return
	end
	const key = tostring(id)
	local snapshot: Snapshot? = snapshots[key]
	if not snapshot and not planter and not field then
		return
	end
	if not snapshot then
		for old_id, old in snapshots do
			if old.Unloaded then
				snapshots[old_id] = nil
			end
		end
		snapshot = {} :: Snapshot
		snapshots[key] = snapshot
	elseif planter and snapshot.Planter and not Rewards.Matches(planter, snapshot.Planter) then
		finished[key] = nil
		snapshot.Growth = nil
	elseif snapshot.Unloaded and field and snapshot.Field ~= field then
		finished[key] = nil
		snapshot.Growth = nil
	end
	if not snapshot then
		return
	end
	if planter then
		snapshot.Planter = planter
	end
	if field then
		snapshot.Field = field
	end
	if type(growth) == "number" then
		snapshot.Growth = math.max(snapshot.Growth or 0, growth)
	end
	if planter or field then
		snapshot.Unloaded = nil
	end
end

const function Has(id: number | string?): boolean
	return id ~= nil and snapshots[tostring(id)] ~= nil
end

const function Finish(id: number | string?, now: number?): { string }
	if id == nil then
		return {}
	end
	const key = tostring(id)
	const snapshot = snapshots[key]
	if not snapshot or not snapshot.Planter or not snapshot.Field then
		return {}
	end
	const at = now or Now()
	const last = finished[key]
	if last and math.abs(at - last) < 60 then
		return {}
	end
	if not Rewards.Full(snapshot.Growth) then
		return {}
	end
	finished[key] = at
	Load()
	const marked = data.Harvest(snapshot.Planter, snapshot.Field, snapshot.Growth, at)
	Save()
	return marked
end

const function Unload(id: number | string?)
	if id ~= nil then
		const snapshot = snapshots[tostring(id)]
		if snapshot then
			snapshot.Unloaded = true
		end
	end
end

return {
	Now = Now,
	Timers = Timers,
	History = History,
	Mark = Mark,
	Reset = Reset,
	Observe = Observe,
	Has = Has,
	Finish = Finish,
	Unload = Unload,
}
