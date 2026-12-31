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
const WaitWhile = Services.WaitWhile

const Remotes = require("@s/remotes")
const Cache = Remotes.Cache

const Field = require("@s/movement/field")
const FindField = Field.Find
const SetField = Field.Set

const Movement = require("@s/movement")
const Pathfind = require("@s/movement/pathfinding").Pathfind

const Farm = require("@s/tasks").Farm
const FieldAvailable = require("@s/features/field_available")
const Config = require("@s/core/config")

local plant_amount_left = 0
local amount_version = 0
local pending_until = 0
local planted_sprout: Instance?

const function update_amount_label()
	const update = Config.GetUpdateEvent("sprouts_left")
	if update then
		update(`Amount Left: {plant_amount_left}`)
	end
end

Config.OnChange("sprouts_amount", function(value)
	if type(value) == "number" and value >= 0 and value % 1 == 0 then
		amount_version += 1
		plant_amount_left = value
		update_amount_label()

		if value > 0 and StateConfig.sprouts_plant then
			Manager.EnabledTasks.sprouts = true
		end
	end
end)

const function find_sprout(field: string): (Instance?, Types.Sprout?)
	for instance, data in Sprouts do
		if data.Field == field then
			return instance, data
		end
	end
	return nil, nil
end

const function can_plant(): boolean
	if os.clock() < pending_until then
		return false
	end

	if not StateConfig.sprouts_plant or plant_amount_left <= 0 or not FieldAvailable(StateConfig.field) then
		return false
	end

	if (Cache().Eggs.MagicBean or 0) <= 0 then
		return false
	end

	const day_only = StateConfig.sprouts_plant_day
	const night_only = StateConfig.sprouts_plant_night
	const is_day = Lighting.ClockTime < 19 and Lighting.ClockTime > 5

	-- stylua: ignore
	return not day_only and not night_only
		or night_only and not is_day
		or day_only and is_day
end

const function request_bean(): boolean
	if not can_plant() or Context.Cancelled then
		return false
	end

	const before = Cache()
	const beans = before.Eggs.MagicBean or 0
	const last = before.PlayerActiveTimes["Magic Bean"] or 0
	const version = amount_version
	const deadline = os.clock() + 5
	pending_until = deadline
	Remotes.Event.PlayerActivesCommand({
		Name = "Magic Bean",
	})

	-- A sprout can belong to another player. Only count a change in our own stats.
	task.defer(function()
		while pending_until == deadline and os.clock() <= deadline do
			const stats = Cache()
			const used = stats.PlayerActiveTimes["Magic Bean"] or 0
			if used > last or (stats.Eggs.MagicBean or 0) < beans then
				pending_until = 0
				if version == amount_version then
					plant_amount_left -= 1
					update_amount_label()
				end
				return
			end
			RunService.Heartbeat:Wait()
		end
	end)

	return true
end

const function farm_sprout(instance: Instance, data: Types.Sprout): boolean
	SetField(data.Field, true)

	while instance.Parent and RunService.Heartbeat:Wait() and not Context.Cancelled do
		Farm()
	end

	if Context.Cancelled then
		return false
	end

	Items.SproutLooting = true
	Context.Priority = 0

	const bucket = assert(Items.Field[data.Field])
	const collect = instance ~= planted_sprout or StateConfig.sprouts_collect

	local start = os.clock()
	local last_loot, planted

	const options: Types.Context = {
		NoFarm = true,
	}

	while os.clock() - start < 20 and RunService.Heartbeat:Wait() do
		if State.Humanoid.Health == 0 then
			task.wait(1)
			Context.Cancelled = nil
			start = os.clock()
			continue
		end

		if Context.Cancelled then
			break
		end

		if collect then
			const looting = next(bucket.Sticker) ~= nil or next(bucket.ItemToken) ~= nil
			options.SkipFlower = looting

			options.LootOnly = looting
			options.IgnorePrioBuff = looting
			options.IgnoreTokenLink = looting

			if looting then
				last_loot = os.clock()
			elseif last_loot and os.clock() - last_loot > 2 then
				break
			end

			Farm(options)

			if Context.Cancelled then
				continue
			end
		end

		if planted then
			const new_sprout, data_new = find_sprout(data.Field)
			if new_sprout and data_new then
				Items.SproutLooting = nil
				Items.SproutCurrent = new_sprout
				planted_sprout = new_sprout

				const console = assert(State.Console)
				console.Status(nil, "Farming", data_new.RarityName, "Sprout in", data_new.Field)
				return farm_sprout(new_sprout, data_new)
			end
		elseif StateConfig.field ~= data.Field or find_sprout(data.Field) or not can_plant() then
			if not collect then
				break
			end
		else
			const last = Cache().PlayerActiveTimes["Magic Bean"]

			if (not last or workspace:GetServerTimeNow() - last > 5) and request_bean() then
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
				return not Context.Cancelled and not find_sprout(StateConfig.field)
			end, 5)

			planted_sprout = find_sprout(StateConfig.field)
			if planted_sprout or Context.Cancelled then
				return not Context.Cancelled
			end
		end

		if not request_bean() then
			return not Context.Cancelled
		end

		WaitWhile(function()
			return not Context.Cancelled and not find_sprout(StateConfig.field)
		end, 5)

		planted_sprout = find_sprout(StateConfig.field)
	end

	return not Context.Cancelled
end

const function get_best_sprout(): (Instance?, Types.Sprout?)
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
			and not (field ~= StateConfig.field and StateConfig.sprouts_fields_bl[field] or not FieldAvailable(field))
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

	return id, nearest
end

Manager.Add("sprouts", function(context)
	if not next(Sprouts) and not (StateConfig.sprouts_plant and plant_amount_left > 0) then
		Manager.EnabledTasks.sprouts = nil
		return true
	end

	local current = Items.SproutCurrent
	local data = if current then Sprouts[current] else nil
	const is_new = data == nil

	if not data then
		current, data = get_best_sprout()
		Items.SproutCurrent = current
	end

	if current and data then
		if is_new then
			--todo webhook.stats["Total Sprouts"] += 1
			const console = assert(State.Console)
			console.Status(nil, "Farming", data.RarityName, "Sprout in", data.Field)
		end

		return farm_sprout(current, data)
	end

	return if can_plant() then plant_sprout() else true
end)
return nil
