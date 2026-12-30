const State = require("@s/state")
const StateConfig = require("@s/core/config").State
const Context = State.Context

const Services = require("@s/services")
const RunService = Services.RunService
const Player = Services.LocalPlayer

const Items = require("@s/listeners/state").Items
const Field = require("@s/movement/field")
const Farm = require("@s/tasks").Farm

const function has_loot(field: string): boolean
	const bucket = (Items.Field :: any)[field]
	return bucket ~= nil and (next(bucket.Sticker) ~= nil or next(bucket.ItemToken) ~= nil)
end

--collects items and treats in a field until no items are left for `quiet` seconds; false when cancelled or dead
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
			NoFarm = true,
			LootOnly = true,
			LootTreats = true,
			IgnorePrioBuff = true,

			SkipFlower = true,
			SkipMask = true,
			SkipMats = true,
			SkipConvert = true,
			SkipSprinklers = true,
			SkipStatus = true,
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
