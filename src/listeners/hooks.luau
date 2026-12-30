const Items = require("@s/listeners/state").Items
const Listeners = require("@s/core/listeners")
const Tasks = require("@s/core/tasks")

const State = require("@s/state")
const StatTools = require("@s/remotes").StatTools
const LoadFields = require("@s/movement/field").Load

const Services = require("@s/services")
const Player = Services.LocalPlayer

const expire_buckets = {
	Items.Shower,
	Items.Bubble,
	Items.CrabCoconut,
	Items.ComboCoconut,
	Items.Coconut,
	Items.Lob,
	Items.PuffshroomSpore,
}

-- stylua: ignore
Listeners.Add("antiafk", Player.Idled:Connect(function()
	Services.VirtualUser:ClickButton2(Vector2.new())
end))

Tasks.Add("bees", function()
	while task.wait(30) do
		if (StatTools.CountBees() or 0) > State.Bees then
			LoadFields()
		end
	end
end)

Tasks.Add("items", function()
	const clock = os.clock
	const wait = task.wait
	const min = math.min
	const clamp = math.clamp

	const duped_id_map = Items.DupedIdMap
	const tokens_id_map = Items.TokensIdMap
	const fields = Items.Field

	const precise = Items.Precise
	const precise_group = Items.PreciseGroup
	const precise_collected = Items.PreciseCollected

	const flames = Items.Flame
	const cog_saws = Items.CogSaw

	while true do
		const now = clock()
		local nextwake = 1

		for pos, flame in flames do
			const remaining = flame.End - now

			if remaining <= 0 then
				flames[pos] = nil
			elseif remaining <= 1 then
				flame.Active = false
				nextwake = min(nextwake, remaining)
			else
				nextwake = min(nextwake, remaining - 1)
			end
		end

		for id, data in tokens_id_map do
			const remaining = data.End - now

			if remaining <= 0 then
				tokens_id_map[id] = nil
				data.Bucket1[id] = nil

				const bucket2 = data.Bucket2
				if bucket2 then
					bucket2[id] = nil
				end
			else
				nextwake = min(nextwake, remaining)
			end
		end

		for id, data in precise do
			const remaining = data.End - now

			if remaining <= 0 then
				precise[id] = nil
				precise_group[id] = nil
				precise_collected[id] = nil
			else
				nextwake = min(nextwake, remaining)
			end
		end

		for id, token in duped_id_map do
			const remaining = token.End - now

			if remaining <= 0 then
				duped_id_map[id] = nil
				token.Bucket[id] = nil
			else
				nextwake = min(nextwake, remaining)
			end
		end

		for _, bucket in expire_buckets do
			for pos, data in bucket do
				const remaining = data.End - now

				if remaining <= 0 then
					bucket[pos] = nil
				else
					nextwake = min(nextwake, remaining)
				end
			end
		end

		for data in cog_saws do
			const remaining = data.End - now

			if remaining <= 0 then
				cog_saws[data] = nil
			else
				nextwake = min(nextwake, remaining)
			end
		end

		for _, data in fields do
			const petals = data.Petal
			for pos, petal in petals do
				const remaining = petal.End - now

				if remaining <= 0 then
					petals[pos] = nil
				else
					nextwake = min(nextwake, remaining)
				end
			end
		end

		wait(clamp(nextwake, 0.05, 1))
	end
end)

require("@s/listeners/events/disconnect")
require("@s/listeners/events/monsters")
require("@s/listeners/events/particles")

require("@s/listeners/functions/alerts")
require("@s/listeners/functions/monsters")
require("@s/listeners/functions/movement")
require("@s/listeners/functions/particles")
require("@s/listeners/functions/tokens")

const CloudsToggle = require("@s/listeners/events/clouds")
CloudsToggle()

const MarksToggle = require("@s/listeners/functions/marks")
MarksToggle()

const PassivesToggle = require("@s/listeners/events/passives")
PassivesToggle()

const DupedToggle = require("@s/listeners/functions/duped")
DupedToggle()

const Websocket = require("@s/integrations/websocket")
Websocket.Connect()
return true
