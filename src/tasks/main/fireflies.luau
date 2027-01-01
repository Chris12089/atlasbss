const Types = require("@s/types")
const Manager = require("@s/core/manager")
const Config = require("@s/core/config")

const State = require("@s/state")
const Context = State.Context
const RunService = require("@s/services").RunService

const Field = require("@s/movement/field")
const FarmParticle = require("@s/movement").FarmParticle
const FieldAvailable = require("@s/features/field_available")

const Farm = require("@s/tasks").Farm
const Items = require("@s/listeners/state").Items

const LANDED_HEIGHT = 12
const CHASE_RANGE = 3
const STUCK_TIME = 3
const LOOT_TIME = 4
const FIELD_TIMEOUT = 60
const RETRY_COOLDOWN = 300

const flower_zones = workspace.FlowerZones :: any
const ignored: { [Instance]: boolean? } = setmetatable({}, { __mode = "k" }) :: any
local retry_at = 0

const function find_firefly(only_field: string?): (Instance?, Vector3?, string?)
	const folder = workspace:FindFirstChild("NPCBees")
	if not folder then
		return nil, nil, nil
	end

	const start_pos = State.Root.Position
	local nearest: Instance?
	local nearest_pos: Vector3?
	local nearest_field: string?
	local nearestd = math.huge

	for _, instance in folder:GetChildren() do
		if instance.Name ~= "Firefly" or ignored[instance] or not instance:IsA("PVInstance") then
			continue
		end

		const pos = instance:GetPivot().Position
		const field = Field.Find(pos)

		if
			not field
			or only_field and field ~= only_field
			or pos.Y - flower_zones[field].Position.Y > LANDED_HEIGHT
			or not FieldAvailable(field)
		then
			continue
		end

		const distance = (pos - start_pos).Magnitude
		if distance < nearestd then
			nearest, nearest_pos, nearest_field = instance, pos, field
			nearestd = distance
		end
	end

	return nearest, nearest_pos, nearest_field
end

const function has_loot(field: string): boolean
	const bucket = Items.Field[field]
	if bucket and (next(bucket.ItemToken) or next(bucket.Sticker)) then
		return true
	end

	for _, data in Items.Sparkles do
		if data.Field == field then
			return true
		end
	end

	return false
end

Manager.Add("fireflies", function()
	if os.clock() < retry_at then
		return true
	end

	const _, _, field = find_firefly()
	if not field then
		return true
	end

	const console = assert(State.Console)
	console.Status(true, `Chasing fireflies in {field}`)
	Field.Set(field, true, true)

	const options: Types.Context = {
		NoFarm = true,
		LootOnly = true,
		LootSparkles = true,

		SkipFlower = true,
		SkipConvert = true,
		SkipMats = true,

		IgnorePrioBuff = true,
		IgnoreTokenLink = true,
	}

	local last_active, last_reached = os.clock(), os.clock()
	local stuck_since = 0
	local stuck_pos: Vector3?

	while not Context.Cancelled and RunService.Heartbeat:Wait() do
		const ready = Farm(options)
		if Context.Cancelled then
			break
		end

		const now = os.clock()
		const firefly, pos = find_firefly(field)

		if firefly or has_loot(field) then
			last_active = now
		elseif now - last_active > LOOT_TIME then
			return false
		end

		if now - last_reached > FIELD_TIMEOUT then
			retry_at = now + RETRY_COOLDOWN
			return false
		end

		if not ready or not firefly or not pos or not FarmParticle(pos, CHASE_RANGE) then
			continue
		end

		last_reached = os.clock()

		if not stuck_pos or (pos - stuck_pos).Magnitude > 1 then
			stuck_pos = pos
			stuck_since = last_reached
		elseif last_reached - stuck_since > STUCK_TIME then
			ignored[firefly] = true
		end
	end

	return false
end)

const function refresh()
	retry_at = 0
	Manager.Cancel("fireflies", Config.State.fireflies, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("fireflies", refresh)
return nil
