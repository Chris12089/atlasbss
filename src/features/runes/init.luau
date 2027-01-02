const Types = require("@s/types")
const Items = require("@s/listeners/state").Items

const Services = require("@s/services")
const Player = Services.LocalPlayer
const ReplicatedStorage = Services.ReplicatedStorage

const Remotes = require("@s/remotes")
const SecureCall = Remotes.SecureCall

const Status = require("@s/features/runes/status")
const CanPlay = require("@s/features/anomalies/can_play")

export type Rune = {
	read ID: number,
	read Field: string,
	read Position: Vector3,
	read Model: Model?,
	read View: Types.RuneView,
}

type RuneEntry = {
	ID: number,
	CFrame: CFrame,
	Field: string?,
	LastUsed: number?,
	Cooldown: number?,
	Closed: boolean?,
	Busy: boolean?,
	Ends: number?,
}

type RuneRecord = {
	Entry: RuneEntry?,
	Model: Model?,
	Hold: boolean?,
	Sunk: boolean?,
}

const ANOMALIES: { read [string]: Types.AnomalyName? } = {
	["Sunflower Field"] = "SunflowerBeamsAnomaly",
	["Rose Field"] = "BrambleAnomaly",
	["Bamboo Field"] = "BambooMinigame",
}

local default_cooldown = 7200
const field_positions: { [string]: Vector3 } = {}

for name in ANOMALIES do
	const zone = workspace.FlowerZones:FindFirstChild(name)
	if zone and zone:IsA("BasePart") then
		field_positions[name] = zone.Position
	end
end

local module: any
local records: { [number]: RuneRecord }?
local loaded = false
const retry_at: { [number]: number? } = {}

const function load(): { [number]: RuneRecord }?
	if loaded then
		return records
	end
	loaded = true

	const script = ReplicatedStorage:FindFirstChild("LocalRunes")
	const runes_script = ReplicatedStorage:FindFirstChild("Runes")
	if not script or not script:IsA("ModuleScript") or not runes_script or not runes_script:IsA("ModuleScript") then
		return nil
	end

	const ok, local_runes, runes = pcall(function(): (any, any)
		return require(script) :: any, require(runes_script) :: any
	end)

	if not ok or type(local_runes) ~= "table" or type(runes) ~= "table" then
		return nil
	end

	if type(local_runes.FindRune) ~= "function" or type(local_runes.FindCombo) ~= "function" then
		return nil
	end

	for _, value in debug.getupvalues(local_runes.FindRune) do
		if type(value) == "table" and value ~= local_runes and value ~= runes and value ~= runes.Config then
			const config = runes.Config
			if type(config) == "table" and type(config.COOLDOWN) == "number" then
				default_cooldown = config.COOLDOWN
			end

			module = local_runes
			records = value
			return records
		end
	end

	return nil
end

const function has_match(model: Model?): boolean
	return model ~= nil and SecureCall(module.FindCombo, ReplicatedStorage.Activatables, Player, model) ~= nil
end

const function read(record: RuneRecord, now: number): Rune?
	const entry = record.Entry
	if type(entry) ~= "table" or type(entry.ID) ~= "number" or typeof(entry.CFrame) ~= "CFrame" then
		return nil
	end

	const pos = entry.CFrame.Position
	const field = if entry.Field and ANOMALIES[entry.Field]
		then entry.Field
		else Status.NearestField(pos, field_positions)

	if not field then
		return nil
	end

	const model = record.Model

	return {
		ID = entry.ID,
		Field = field,
		Position = pos,
		Model = model,

		View = {
			Matched = has_match(model),
			CooldownLeft = Status.CooldownLeft(entry.LastUsed, entry.Cooldown, default_cooldown, now),
			Closed = entry.Closed == true,
			Busy = entry.Busy == true or record.Hold == true,
			Hidden = record.Sunk == true or model == nil,
			Ends = if type(entry.Ends) == "number" then entry.Ends else nil,
		},
	}
end

const function List(): { Rune }?
	const list = load()
	if not list then
		return nil
	end

	const now = workspace:GetServerTimeNow()
	const runes: { Rune } = {}

	for _, record in list do
		const rune = read(record, now)
		if rune then
			table.insert(runes, rune)
		end
	end

	return runes
end

const function IsReady(rune: Rune): boolean
	return Status.Get(rune.View, workspace:GetServerTimeNow()) == "ready"
end

const function Next(list: { Rune }?): Rune?
	const now = workspace:GetServerTimeNow()
	local best: Rune?

	for _, rune in list or List() or {} do
		const anomaly = ANOMALIES[rune.Field]

		if
			IsReady(rune)
			and os.clock() >= (retry_at[rune.ID] or 0)
			and not (anomaly and Items.Anomaly[anomaly])
			and CanPlay(rune.Field)
			and (not best or Status.Better(rune.View, best.View, now))
		then
			best = rune
		end
	end

	return best
end

const function Find(id: number): Rune?
	for _, rune in List() or {} do
		if rune.ID == id then
			return rune
		end
	end

	return nil
end

const function Press(id: number): boolean
	const rune = Find(id)
	if not rune or not rune.Model or not IsReady(rune) then
		return false
	end

	SecureCall(module.Press, ReplicatedStorage.Activatables, Player, rune.Model)
	return true
end

const function Delay(id: number, seconds: number)
	retry_at[id] = os.clock() + seconds
end

return {
	List = List,
	Next = Next,
	Find = Find,
	IsReady = IsReady,
	Press = Press,
	Delay = Delay,
}
