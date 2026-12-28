const State = require("@s/state")
const StateConfig = require("@s/core/config").State
const Context = State.Context

const Services = require("@s/services")
const RunService = Services.RunService
const Player = Services.LocalPlayer

const Items = require("@s/listeners/state").Items
const Field = require("@s/movement/field")
const Farm = require("@s/tasks").Farm

const LOOT_BUCKETS = { "Token", "BuffToken", "TreatToken", "PriorityToken", "PriorityTokenLoot", "TokenLink" }

const function has_loot(field: string): boolean
	const bucket = (Items.Field :: any)[field]
	if bucket then
		for _, name in LOOT_BUCKETS do
			if bucket[name] and next(bucket[name]) ~= nil then
				return true
			end
		end
	end
	return false
end

--collects tokens in a field until none are left for `quiet` seconds; false when cancelled or dead
return function(field: string, max_seconds: number, quiet: number): boolean
	Field.Set(field)

	const start = os.clock()
	local last_seen = start

	while os.clock() - start < max_seconds and RunService.Heartbeat:Wait() do
		--Farm clears the context, so a cancel that came during the wait has to be seen first
		if not State.Active or not StateConfig.autofarm or Context.Cancelled and State.Humanoid.Health > 0 then
			return false
		end

		if State.Humanoid.Health == 0 then
			Player.CharacterAdded:Wait()
			task.wait(1)
			return false
		end

		Farm({
			Loot = true,
			Loot2 = true,
			IgnorePrio = true,
			IgnoreFlower = true,
			IgnoreConvert = true,
			IgnoreSprinklers = true,
			IgnoreMats = true,
		})

		--dying cancels too; the top of the loop waits for the respawn
		if Context.Cancelled and State.Humanoid.Health > 0 then
			return false
		end

		if has_loot(field) then
			last_seen = os.clock()
		elseif os.clock() - last_seen > quiet then
			break
		end
	end
	return true
end
