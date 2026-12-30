const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const StateConfig = Config.State

const State = require("@s/state")
const Services = require("@s/services")
const Player = Services.LocalPlayer

const Reach = require("@s/features/reach")
const Hive = require("@s/features/hive")
const Core = require("@s/features/hive_core")
const Select = require("@s/features/hive_select")

const CHECK_SECONDS = 10
const RETRY_SECONDS = 600
const VISIT_SECONDS = 90
const FEED_SECONDS = 0.25
const BERRIES = 10

type Work = {
	Setting: string,
	Spent: number,
	Limit: () -> number,
	--- The next slot that needs something.
	Next: () -> Core.Slot?,
	--- One step at the hive. Returns the items used, or nil when it failed.
	Step: (slot: Core.Slot) -> number?,
	--- Runs when the feature is switched.
	Reset: (() -> ())?,
	Begin: (() -> ())?,
	End: (() -> ())?,
}

--- Switches a feature off, so that a finished or stopped one never starts again by itself.
const function stop(work: Work, ...: any)
	assert(State.Console).Log(...)
	Config.Set(work.Setting, false)
end

const function add_task(name: string, work: Work)
	local next_check = 0

	Manager.Add(name, function(context)
		if os.clock() < next_check then
			return true
		end
		next_check = os.clock() + CHECK_SECONDS

		if not work.Next() then
			if StateConfig[work.Setting] then
				stop(work, "Hive: nothing left to do, used", work.Spent)
			end
			return true
		end

		const console = assert(State.Console)
		console.Status(true, "Changing the hive")
		if not Reach(Player.SpawnPos.Value.Position, "Hive") then
			next_check = os.clock() + if context.Cancelled then CHECK_SECONDS else RETRY_SECONDS
			return false
		end

		const end_time = os.clock() + VISIT_SECONDS
		if work.Begin then
			work.Begin()
		end

		const ok, err = pcall(function()
			while not context.Cancelled and StateConfig[work.Setting] and os.clock() < end_time do
				const slot = work.Next()
				if not slot then
					break
				end
				if work.Spent >= work.Limit() then
					stop(work, "Hive: limit reached, used", work.Spent)
					break
				end

				const used = work.Step(slot)
				if not used then
					console.Error("The server refused to change the hive - trying again in 10 minutes")
					next_check = os.clock() + RETRY_SECONDS
					break
				end
				work.Spent += used
				task.wait(FEED_SECONDS)
			end
		end)

		if work.End then
			work.End()
		end
		if not ok then
			console.Error("Changing the hive failed:", err)
			next_check = os.clock() + RETRY_SECONDS
		end
		return false
	end, nil, { "Passive" })

	const function refresh()
		next_check = 0
		work.Spent = 0
		if work.Reset then
			work.Reset()
		end
		Manager.Cancel(name, StateConfig[work.Setting], State.Task1, "Cancelled", true)
	end

	refresh()
	Config.OnChange(work.Setting, refresh)
end

const function text_of(bee: Core.Bee?): string
	return if not bee then "nothing" else (if Core.IsGifted(bee) then "gifted " else "") .. bee.Type
end

-- Royal Jelly

--- Slots where these rolls brought the bee that is there now, by the bee they started with.
const ours: { [string]: boolean? } = {}
const warned: { [string]: boolean? } = {}
local old_settings: { [string]: any } = {}

local jelly: Work
jelly = {
	Setting = "hive_rj",
	Spent = 0,
	Reset = function()
		table.clear(ours)
		table.clear(warned)
	end,
	Limit = function()
		return StateConfig.hive_rj_limit * 1000
	end,
	Next = function()
		const want = StateConfig.hive_rj_bee
		if not want or not Hive.Rarity(want) or Hive.Held("RoyalJelly") < 1 then
			return nil
		end

		for _, slot in Core.Slots(Select.Selected("jelly")) do
			const bee = Hive.Bee(slot)
			const key = `{slot.X},{slot.Y}`
			if not bee then
				continue
			end

			const action = Core.Jelly(
				bee,
				Hive.Rarity(bee.Type),
				want,
				StateConfig.hive_rj_gifted,
				StateConfig.hive_rj_mythic,
				StateConfig.hive_rj_replace_gifted,
				ours[key] == true
			)
			if action == "roll" then
				return slot
			elseif action == "keep" and not warned[key] then
				warned[key] = true
				assert(State.Console).Warn("Kept the", text_of(bee), "in slot", key)
			end
		end
		return nil
	end,
	Begin = function()
		old_settings = Hive.SetJelly({
			RollToBeeType = StateConfig.hive_rj_bee,
			RollToGifted = StateConfig.hive_rj_gifted,
			RollToBeeTypeStopRarity = "Legendary",
		})
	end,
	End = function()
		Hive.SetJelly(old_settings)
	end,
	Step = function(slot)
		const used = Hive.Feed(slot, "RoyalJelly")
		if used then
			ours[`{slot.X},{slot.Y}`] = true
			const bee = Hive.Bee(slot)
			assert(State.Console).Status(true, "Royal Jelly:", jelly.Spent + used, "used, now", text_of(bee))
			if bee and bee.Type == StateConfig.hive_rj_bee and (not StateConfig.hive_rj_gifted or Core.IsGifted(bee)) then
				assert(State.Console).Log("Rolled a", text_of(bee), "in slot", `{slot.X},{slot.Y}`)
			end
		end
		return used
	end,
}
add_task("hive_jelly", jelly)

-- Mutations

local mutations: Work
mutations = {
	Setting = "hive_mutations",
	Spent = 0,
	Limit = function()
		return StateConfig.hive_berry_limit
	end,
	Next = function()
		const wanted: any = StateConfig.hive_mutation_types
		if next(wanted) == nil or Hive.Held("Bitterberry") < BERRIES then
			return nil
		end

		for _, slot in Core.Slots(Select.Selected("mutations")) do
			const bee = Hive.Bee(slot)
			if bee and not Core.HasMutation(bee, wanted) then
				return slot
			end
		end
		return nil
	end,
	Step = function(slot)
		const bee = Hive.Bee(slot)
		--a radioactive bee mutates ten times as often
		if StateConfig.hive_neonberry and bee and (bee.Radiation or 0) <= 0 and Hive.Held("Neonberry") > 0 then
			if not Hive.Feed(slot, "Neonberry", 1) then
				return nil
			end
		end

		const used = Hive.Feed(slot, "Bitterberry", BERRIES)
		if used then
			assert(State.Console).Status(true, "Mutations:", mutations.Spent + used, "Bitterberries used")
			const now = Hive.Bee(slot)
			if now and Core.HasMutation(now, StateConfig.hive_mutation_types :: any) then
				assert(State.Console).Log("Mutated the", text_of(now), "in slot", `{slot.X},{slot.Y}`)
			end
		end
		return used
	end,
}
add_task("hive_mutations", mutations)

--what is selected now, under the button that opens the hive
for mode, id in Select.Settings do
	const function show()
		const update = Config.GetUpdateEvent(id .. "_text")
		const names = Select.Names(mode)
		if update then
			update(if #names == 0 then "Selected: none" else `Selected ({#names}): {Core.Count(names)}`)
		end
	end
	Config.Subscribe(id, show)
	show()
end

return nil
