const Types = require("@s/types")
const Manager = require("@s/core/manager")

const StateConfig = require("@s/core/config").State

const State = require("@s/state")
const Context = State.Context

const Items = require("@s/listeners/state").Items
const Sprouts = Items.Sprout

const Services = require("@s/services")
const Lighting = Services.Lighting
const RunService = Services.RunService
const Player = Services.LocalPlayer
const WaitWhile = Services.WaitWhile

const Remotes = require("@s/remotes")
const IsMobReady = Remotes.IsMobReady
const Cache = Remotes.Cache

const Field = require("@s/movement/field")
const FindField = Field.Find
const SetField = Field.Set

const Movement = require("@s/movement")
const Pathfind = require("@s/movement/pathfinding").Pathfind

const Farm = require("@s/tasks").Farm
const Config = require("@s/core/config")

local plant_amount_left = 0
local current_sprout: Instance?
local current_data: Types.Sprout?

const function update_amount_label()
	const update = Config.GetUpdateEvent("sprouts_left")
	if update then
		update(`Amount Left: {plant_amount_left}`)
	end
end

Config.OnChange("sprouts_amount", function(value)
	if type(value) == "number" and value >= 0 and value % 1 == 0 then
		plant_amount_left = value
		update_amount_label()

		if value > 0 and StateConfig.sprouts_plant then
			Manager.EnabledTasks.sprouts = true
		end
	end
end)

const function get_sprout_amount()
	local amount = 0
	for _ in Sprouts do
		amount += 1
	end
	return amount
end

const function sprout_in_field(field: string): boolean
	for _, data in Sprouts do
		if data.Field == field then
			return true
		end
	end
	return false
end

const function farm_sprout(instance: Instance, data: Types.Sprout, planted_by_me: boolean?): boolean
	SetField(data.Field, true)

	while instance.Parent and RunService.Heartbeat:Wait() and not Context.Cancelled do
		Farm()
	end

	if Context.Cancelled then
		return false
	end

	Items.SproutLooting = true
	Context.Priority = 0

	local start = os.clock()
	local last_loot, planted

	const options: Types.Context = {
		Loot = true,
	}

	while not Context.Cancelled and os.clock() - start < 20 and RunService.Heartbeat:Wait() do
		if State.Humanoid.Health == 0 then
			Context.Cancelled = nil
			Player.CharacterAdded:Wait()
			task.wait(1)
			continue
		end

		if not planted_by_me or StateConfig.sprouts_collect then
			const bucket = Items.Field[data.Field]
			const looting = bucket ~= nil and next(bucket.ItemToken) ~= nil

			options.ItemsOnly = looting
			options.IgnoreFlower = looting

			-- Items keep appearing for a while after the sprout pops
			if looting then
				last_loot = os.clock()
			elseif last_loot and os.clock() - last_loot > 3 then
				break
			end

			Farm(options)
		end

		if planted then
			for i, data_new in Sprouts do
				if data_new.Field == data.Field then
					Items.SproutLooting = nil
					current_sprout = i
					current_data = data_new

					const console = assert(State.Console)
					console.Status(nil, "Farming", data_new.RarityName, "Sprout in", data_new.Field)
					return farm_sprout(i, data_new, true)
				end
			end
		end

		if
			StateConfig.sprouts_plant
			and StateConfig.field == data.Field
			and plant_amount_left > 0
			and (data.Field ~= "Stump Field" or not IsMobReady("StumpSnail"))
			and (data.Field ~= "Coconut Field" or not IsMobReady("CoconutCrab"))
			and (data.Field ~= "Mountain Top Field" or not Items.Mondo)
			and (not StateConfig.sprouts_plant_day and not StateConfig.sprouts_plant_night or StateConfig.sprouts_plant_night and (Lighting.ClockTime >= 19 or Lighting.ClockTime <= 5) or StateConfig.sprouts_plant_day and Lighting.ClockTime < 19 and Lighting.ClockTime > 5)
			and not sprout_in_field(data.Field)
		then
			const cache = Cache()
			const last = cache.PlayerActiveTimes["Magic Bean"]
			const amount = cache.Eggs.MagicBean

			if amount and amount > 0 and (not last or workspace:GetServerTimeNow() - last > 5) then
				plant_amount_left -= 1
				update_amount_label()
				--todo webhook.stats["Total Sprouts"] += 1

				Remotes.Event.PlayerActivesCommand({
					Name = "Magic Bean",
				})

				const console = assert(State.Console)
				console.Log("Planting sprout in", data.Field)

				start = os.clock()
				last_loot = nil
				planted = true
			end
		end
	end

	Items.SproutLooting = nil
	return true
end

const function plant_sprout(): boolean
	const data = Cache()
	const magic_beans = data.Eggs.MagicBean
	local amount = get_sprout_amount()

	if magic_beans and magic_beans > 0 then
		const console = assert(State.Console)
		console.Status(nil, "Planting sprout in", StateConfig.field)
		SetField(StateConfig.field)

		if FindField(State.Root.Position) ~= StateConfig.field then
			if not Movement.GummyLeave() then
				return false
			end

			if not Pathfind(assert(State.FieldPosition), StateConfig.field) then
				return false
			end
		end

		const last = data.PlayerActiveTimes["Magic Bean"]
		if last and workspace:GetServerTimeNow() - last < 5 then
			WaitWhile(function()
				return not Context.Cancelled and get_sprout_amount() <= amount
			end, 5)

			if Context.Cancelled then
				return false
			end

			if get_sprout_amount() > amount then
				return true
			end
		end

		plant_amount_left -= 1
		update_amount_label()

		Remotes.Event.PlayerActivesCommand({
			Name = "Magic Bean",
		})

		WaitWhile(function()
			return not Context.Cancelled and get_sprout_amount() <= amount
		end, 5)

		if Context.Cancelled then
			return false
		end

		if get_sprout_amount() > amount then
			return true
		end
	end

	return true
end

Manager.Add("sprouts", function(context)
	if not next(Sprouts) and not (StateConfig.sprouts_plant and plant_amount_left > 0) then
		Manager.EnabledTasks.sprouts = nil
		return true
	end

	if current_sprout and (not current_sprout.Parent or not Items.SproutCurrentRarity) then
		current_sprout = nil
		current_data = nil
		Items.SproutCurrentRarity = nil
	end

	const old = current_sprout ~= nil
	if not old then
		local id
		local nearest, nearestd
		const start_pos = State.Root.Position

		for i, data in Sprouts do
			const field = data.Field
			const rarity = data.Rarity

			if
				(
					field == StateConfig.field
					or StateConfig.sprouts_enabled and not StateConfig.sprouts_rarity_bl[data.RarityName]
				)
				and not (
					field ~= StateConfig.field and StateConfig.sprouts_fields_bl[field]
					or field == "Stump Field" and IsMobReady("StumpSnail")
					or field == "Coconut Field" and IsMobReady("CoconutCrab")
					or field == "Mountain Top Field" and Items.Mondo
				)
			then
				const pos = data.Pos
				const dx = pos.X - start_pos.X
				const dz = pos.Z - start_pos.Z
				const distance = dx * dx + dz * dz

				if
					not nearest
					or not nearestd
					or rarity > nearest.Rarity
					or rarity == nearest.Rarity and distance < nearestd
				then
					id = i
					nearest = data
					nearestd = distance
				end
			end
		end

		if id and nearest then
			current_sprout = id
			current_data = nearest
			Items.SproutCurrentRarity = nearest.Rarity
		end
	end

	const sprout = current_sprout
	const data = current_data

	if not sprout or not data then
		if
			StateConfig.sprouts_plant
			and plant_amount_left > 0
			and (StateConfig.field ~= "Stump Field" or not IsMobReady("StumpSnail"))
			and (StateConfig.field ~= "Coconut Field" or not IsMobReady("CoconutCrab"))
			and (StateConfig.field ~= "Mountain Top Field" or not Items.Mondo)
			and (
				not StateConfig.sprouts_plant_day and not StateConfig.sprouts_plant_night
				or StateConfig.sprouts_plant_night and (Lighting.ClockTime >= 19 or Lighting.ClockTime <= 5)
				or StateConfig.sprouts_plant_day and Lighting.ClockTime < 19 and Lighting.ClockTime > 5
			)
		then
			return plant_sprout()
		end

		return true
	end

	if not old then
		--todo webhook.stats["Total Sprouts"] += 1
		const console = assert(State.Console)
		console.Status(nil, "Farming", data.RarityName, "Sprout in", data.Field)
	end

	return farm_sprout(sprout, data)
end)
return nil
