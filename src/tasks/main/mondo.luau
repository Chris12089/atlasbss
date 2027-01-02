const Manager = require("@s/core/manager")

const Config = require("@s/core/config")
const StateConfig = Config.State

const State = require("@s/state")
const Context = State.Context

const Items = require("@s/listeners/state").Items
const Field = require("@s/movement/field")
const Move = require("@s/movement").Move
const Farm = require("@s/tasks").Farm
const Loot = require("@s/features/loot")

const Services = require("@s/services")
const Heartbeat = Services.RunService.Heartbeat

const FIELD = "Mountain Top Field"
const MIN_BEES = 25
const MAX_DEATHS = 3
--Mondo spawns at minute 0 of every hour and times out after 15 minutes.
const DESPAWN_AFTER = 15 * 60

local seen: Model? = nil
local deaths = 0

const function life_elapsed(): number
	return workspace:GetServerTimeNow() % 3600
end

const function unlocked(): boolean
	return (State.Bees or 0) >= MIN_BEES and Field.FieldNames[FIELD] == true
end

Manager.Add("mondo", function()
	if StateConfig.mondo ~= true or not State.Active then
		return true
	end

	const console = assert(State.Console)
	const mondo = Items.Mondo

	--Prepare at Mountain Top shortly before the top-of-the-hour spawn.
	if not mondo or not mondo.Parent then
		if not StateConfig.mondo_prep or not unlocked() then
			return true
		end

		const prep_secs = if type(StateConfig.mondo_prep_time) == "number" then StateConfig.mondo_prep_time else 20
		local until_hour = 3600 - life_elapsed()
		--Near the hour wrap (just spawned) hand control back to the fight branch on the next tick.
		if until_hour > prep_secs or until_hour < 2 then
			return true
		end

		Field.Set(FIELD)
		const field_pos = State.FieldPosition
		if field_pos and State.Root and Field.Find(State.Root.Position) ~= FIELD then
			console.Status(nil, "Preparing for Mondo Chick")
			Move(field_pos, "Mondo Chick Prep")
		end
		return not Context.Cancelled
	end

	if not unlocked() then
		return true
	end

	if seen ~= mondo then
		seen = mondo
		deaths = 0
	end

	const remaining = math.max(0, DESPAWN_AFTER - life_elapsed())
	const engage_at = if type(StateConfig.mondo_time) == "number" then StateConfig.mondo_time else 15
	if remaining > engage_at * 60 or deaths >= MAX_DEATHS then
		return true
	end

	console.Status(nil, "Killing Mondo Chick")
	Field.Set(FIELD)

	local last_pos = State.Root.Position
	while mondo.Parent and Heartbeat:Wait() do
		local root = mondo:FindFirstChild("HumanoidRootPart")
		if root and root:IsA("BasePart") then
			last_pos = root.Position
		end

		if State.Humanoid.Health <= 0 then
			deaths += 1
			console.Warn("Died to Mondo Chick")

			local waited = 0
			while State.Humanoid.Health <= 0 and waited < 30 do
				task.wait(0.2)
				waited += 0.2
			end
			task.wait(1)
			Context.Cancelled = nil

			if deaths >= MAX_DEATHS or not StateConfig.mondo then
				return false
			end
			continue
		end

		if not StateConfig.mondo or Context.Cancelled then
			return false
		end

		--avoid_mondo keeps a 40-stud avoid circle on the boss and uses whitelisted stingers/star saw.
		Farm({
			SkipMask = true,
			SkipMats = true,
			SkipConvert = true,
			SkipSprinklers = true,
		})
	end

	--Disappearing well before the 15 minute timeout means it was killed, not despawned by time.
	if life_elapsed() < DESPAWN_AFTER - 5 then
		console.Log("Mondo Chick defeated")
		if StateConfig.mondo_loot and not Context.Cancelled then
			Loot(FIELD, 2, 30, { last_pos })
		end
	end

	return not Context.Cancelled
end)

const function refresh()
	Manager.Cancel("mondo", StateConfig.mondo, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("mondo", refresh)
return nil
