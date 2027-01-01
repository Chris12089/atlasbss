const Types = require("@s/types")
const Manager = require("@s/core/manager")
const Listeners = require("@s/core/listeners")

const State = require("@s/state")
const Config = require("@s/core/config")
const Items = require("@s/listeners/state").Items

const SetField = require("@s/movement/field").Set
const FindField = require("@s/movement/field").Find
const CanPlay = require("@s/features/anomalies/can_play")
const Guard = require("@s/utils/guard")

const Dodge = require("@s/features/anomalies/dodge")
const Thorns = require("@s/features/anomalies/thorns")
const Zones = require("@s/features/anomalies/zones")

const FIELD = "Rose Field"

const READ_INTERVAL = 0.2
local next_read = 0

local brambles: { Types.Bramble } = {}
local current: number?
local zones: Types.AvoidMap?

const function fill(map: Types.AvoidMap, pos: Vector3)
	const folder = Items.Anomaly.BrambleAnomaly
	if not folder then
		return
	end

	if os.clock() >= next_read then
		next_read = os.clock() + READ_INTERVAL
		brambles = Thorns.Read(folder)
	end

	const now = workspace:GetServerTimeNow()
	const pulse_at = folder:GetAttribute("PulseAt")

	Thorns.FillBrambles(
		map,
		brambles,
		if type(pulse_at) == "number" then pulse_at else nil,
		Items.BramblePulse,
		now,
		pos.Y
	)
	Thorns.FillWaves(map, Items.BrambleWave, brambles, now, pos.Y)
end

const function play(context: Types.Context): boolean | string
	if not Items.Anomaly.BrambleAnomaly or not CanPlay(FIELD) then
		return true
	end

	if not zones or not Listeners.Get("brambles_zones") then
		next_read = 0
		zones = Zones.Track("brambles", fill)
	end

	const console = assert(State.Console)
	console.Status(nil, "Playing Brambles")
	SetField(FIELD, true)

	const map = assert(zones)
	const pos = State.Root.Position
	const target = Thorns.Pick(brambles, pos, current)
	current = if target then target.ID else nil

	context.Avoid = map
	context.AvoidLive = true
	context.SkipAvoidMobs = true
	context.SkipSprinklers = true

	if FindField(pos) == FIELD then
		if Dodge.Inside(map, pos) then
			Zones.Escape(map, if target then target.Pos else nil)
			return false
		end

		const edge = if target then Thorns.GetEdge(target, pos) else nil
		if
			target
			and edge
			and (Vector3.new(target.Pos.X, pos.Y, target.Pos.Z) - pos).Magnitude > Thorns.StandRange(target)
			and not Dodge.Clear(map, pos, edge)
			and Zones.Detour(map, edge)
		then
			return false
		end
	end

	if target then
		context.Origin = Vector3.new(target.Pos.X, pos.Y, target.Pos.Z)
		context.Range = Thorns.StandRange(target)

		context.IgnorePrio = true
		context.IgnoreTokenLink = true
	end

	return "farm"
end

const function get_folder(): Instance?
	return Items.Anomaly.BrambleAnomaly
end

Manager.Add("brambles", Guard("Auto Brambles", get_folder, play))

const function refresh()
	const enabled = Config.State.brambles and Items.Anomaly.BrambleAnomaly ~= nil
	Manager.Cancel("brambles", enabled, State.Task1, "Cancelled", true)

	if not enabled then
		Listeners.Disconnect("brambles_zones")
	end
end

refresh()
Config.OnChange("brambles", refresh)
return nil
