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

const Beams = require("@s/features/anomalies/beams")
const Dodge = require("@s/features/anomalies/dodge")
const Zones = require("@s/features/anomalies/zones")

const FIELD = "Sunflower Field"
const WAIT_RANGE = 15
local zones: Types.AvoidMap?

const function fill(map: Types.AvoidMap, pos: Vector3)
	const folder = Items.Anomaly.SunflowerBeamsAnomaly
	if folder then
		const now = workspace:GetServerTimeNow()
		const _, others = Beams.Read(folder, now)
		Beams.FillZones(map, others, now, pos.Y)
	end
end

const function play(context: Types.Context): boolean | string
	const folder = Items.Anomaly.SunflowerBeamsAnomaly
	if not folder or not CanPlay(FIELD) then
		return true
	end

	if not zones or not Listeners.Get("sunflower_beams_zones") then
		zones = Zones.Track("sunflower_beams", fill)
	end

	const console = assert(State.Console)
	console.Status(nil, "Playing Sunflower Beams")
	SetField(FIELD, true)

	const good = Beams.Read(folder, workspace:GetServerTimeNow())
	const pos = State.Root.Position
	const map = assert(zones)

	const light = if good then Vector3.new(good.Pos.X, pos.Y, good.Pos.Z) else nil
	const range = if good then Beams.StandRange(good) else nil
	const spot = if light and range then Dodge.FindSafe(map, light, range, pos) else nil

	context.Avoid = map
	context.AvoidLive = true
	context.SkipAvoidMobs = true
	context.SkipSprinklers = true

	if FindField(pos) == FIELD then
		if Dodge.Inside(map, pos) then
			Zones.Escape(map, spot or light)
			return false
		end

		if spot and not Dodge.Clear(map, pos, spot) and Zones.Detour(map, spot) then
			return false
		end
	end

	if light and range then
		context.Origin = light
		context.Range = if spot then range else range + WAIT_RANGE

		context.IgnorePrio = true
		context.IgnoreTokenLink = true
	end

	return "farm"
end

const function get_folder(): Instance?
	return Items.Anomaly.SunflowerBeamsAnomaly
end

Manager.Add("sunflower_beams", Guard("Auto Sunflower Beams", get_folder, play))

const function refresh()
	const enabled = Config.State.sunflower_beams and Items.Anomaly.SunflowerBeamsAnomaly ~= nil
	Manager.Cancel("sunflower_beams", enabled, State.Task1, "Cancelled", true)

	if not enabled then
		Listeners.Disconnect("sunflower_beams_zones")
	end
end

refresh()
Config.OnChange("sunflower_beams", refresh)
return nil
