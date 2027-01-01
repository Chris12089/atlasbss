const Combat = require("@s/features/combat")
const Config = require("@s/core/config").State
const Field = require("@s/movement/field")
const Items = require("@s/listeners/state").Items
const State = require("@s/state")
const Move = require("@s/movement").Move
const Schedule = require("@s/features/mondo_schedule")
const Heartbeat = require("@s/services").RunService.Heartbeat
const mountain = "Mountain Top Field"

local waitingFor: number? = nil
-- Interrupt a long farming movement as soon as the active fight expires.
require("@s/core/listeners").Add(
	"mondo_deadline",
	Heartbeat:Connect(function()
		if State.Task1 and State.Task1.Name == "mondo" and State.Task2 and Items.Mondo and Schedule.Expired() then
			State.Context.Cancelled2 = true
		end
	end)
)

const function selectMondo(): Model?
	const model = Items.Mondo
	if not model or not model.Parent or not Field.FieldNames[mountain] or Combat.Dead(model) then
		return nil
	end
	waitingFor = nil
	if not Schedule.Expired() then
		return model
	end
	return nil
end

const function shouldPrepare(): boolean
	if not Config.mondo_prep or not Field.FieldNames[mountain] or Items.Mondo then
		waitingFor = nil
		return false
	end
	const now = workspace:GetServerTimeNow()
	const spawn = Schedule.PrepareAt()
	if spawn then
		waitingFor = spawn
	end
	local deadline = waitingFor
	if not deadline or now > deadline + 12 then
		waitingFor = nil
		return false
	end
	return true
end

const function prepare(): boolean
	if not shouldPrepare() then
		return false
	end
	const owner = State.Humanoid
	local retry = 0
	local last = -1
	while Combat.Active() and State.Humanoid == owner and Config.mondo and shouldPrepare() do
		local remaining = math.max(0, math.ceil(assert(waitingFor) - workspace:GetServerTimeNow()))
		if remaining ~= last then
			assert(State.Console).Status(nil, "Preparing for Mondo Chick in", mountain, remaining, "seconds")
			last = remaining
		end
		Field.Set(mountain)
		if Field.Find(State.Root.Position) ~= mountain and os.clock() >= retry then
			retry = os.clock() + 1
			Move(assert(State.FieldPosition), mountain)
		end
		Heartbeat:Wait()
	end
	return true
end

Combat.FieldTask("mondo", "mondo", {
	Name = "Mondo Chick",
	Field = mountain,
	Limit = 960,
	OnArrival = Schedule.Start,
	Expired = Schedule.Expired,
	Prepare = prepare,
	Wake = function()
		return selectMondo() ~= nil or shouldPrepare()
	end,
	Loot = function()
		return Config.mondo_loot
	end,
	Select = selectMondo,
})
return nil
