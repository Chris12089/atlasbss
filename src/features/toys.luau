const Types = require("@s/types")
const Sprouts = require("@s/listeners/state").Items.Sprout

const State = require("@s/state")
const Context = State.Context
const StateConfig = require("@s/core/config").State

const Remotes = require("@s/remotes")
const WindShrine = require("@s/features/wind_shrine")

const Items = require("@s/listeners/state").Items
const Farm = require("@s/tasks").Farm

const Movement = require("@s/movement")
const Field = require("@s/movement/field")

const Services = require("@s/services")
const Player = Services.LocalPlayer
const Lighting = Services.Lighting
const Heartbeat = Services.RunService.Heartbeat
const WaitWhile = Services.WaitWhile

export type Toy = {
	Instance: Instance,
	Position: Vector3,
}

const toy_cooldowns: { [string]: number } = {}
const toy_playtime_cooldowns: { [string]: number } = {}

const bee_reqs: { [string]: number? } = {
	Samovar = 10,
	["Snow Machine"] = 10,
	["Treat Dispenser"] = 10,
	["Memory Match"] = 10,
	["Instant Converter B"] = 10,

	["Sprout Summoner"] = 15,
	["Mythic Meteor Shower"] = 15,
	["Mega Memory Match"] = 15,
	["Beesmas Feast"] = 15,
	["Strawberry Dispenser"] = 15,
	["Honeyday Candles"] = 15,

	["Glue Dispenser"] = 20,
	["Free Ant Pass Dispenser"] = 20,

	["Sticker Printer"] = 25,
	["Instant Converter C"] = 25,
	["Onett's Lid Art"] = 30,
	["Night Memory Match"] = 30,
	["Free Robo Pass Dispenser"] = 30,

	["Wind Shrine"] = 35,
	["Extreme Memory Match"] = 35,
	["Coconut Dispenser"] = 35,
}

const toy_loot: { [string]: boolean? } = {
	["Honey Wreath"] = true,
	["Beesmas Feast"] = true,
	["Honeyday Candles"] = true,
	Samovar = true,
	Stockings = true,
	["Onett's Lid Art"] = true,
}

const function checks(name: string, data: Types.ClientStatCache): boolean
	const bee_req = bee_reqs[name]
	if bee_req and State.Bees < bee_req then
		return false
	elseif name == "Coconut Dispenser" and Remotes.IsMobReady("CoconutCrab") then
		return false
	elseif
		name == "Night Memory Match"
		and (
			Lighting.ClockTime < 19 and Lighting.ClockTime > 5
			or State.Humanoid.WalkSpeed < 29
			or State.Humanoid.WalkSpeed > 50
		)
	then
		return false
	elseif
		(name == "Mythic Meteor Shower" or name == "Free Royal Jelly Dispenser" or name == "Gummy Beacon")
		and not StateConfig.cannon
	then
		return false
	end

	local gate_name: string?
	if name == "Strawberry Dispenser" or name == "Honeyday Candles" then
		gate_name = "Red HQ"
	elseif name == "Blueberry Dispenser" then
		gate_name = "Blue HQ"
	end
	if gate_name and not Remotes.IsGateOpen(gate_name, data) then
		return false
	end

	return true
end

const function get_printer_egg(data: Types.ClientStatCache): string?
	for egg in StateConfig.printer_eggs do
		const key = egg:gsub(" Egg", ""):gsub(" ", "") :: Types.EggTypeName
		const amount = data.Eggs[key] or 0

		if amount > 0 then
			return egg
		end
	end
	return nil
end

const function GetCooldown(name: string, toy: Instance, data: Types.ClientStatCache): number
	if not checks(name, data) or name == "Glue Dispenser" and (data.Eggs.Gumdrops or 0) <= 0 then
		return 30
	end

	if name == "Wind Shrine" then
		return WindShrine.GetCooldown(data)
	end

	const now = workspace:GetServerTimeNow()
	if name == "Sticker Printer" then
		const last = data.SystemTimes.StickerPrinter
		if last and now - last < 3600 then
			return 3600 - (now - last)
		end

		if not get_printer_egg(data) then
			return 30
		end
	else
		local cooldown = toy_cooldowns[name]
		local playtime_cooldown = if not cooldown then toy_playtime_cooldowns[name] else nil

		if not cooldown and not playtime_cooldown then
			const cooldown2 = toy:FindFirstChild("Cooldown")
			const playtime_cooldown2 = if not cooldown then toy:FindFirstChild("PlaytimeCooldown") else nil

			if cooldown2 and cooldown2:IsA("NumberValue") then
				const val = cooldown2.Value
				cooldown = val
				toy_cooldowns[name] = val
			elseif playtime_cooldown2 and playtime_cooldown2:IsA("NumberValue") then
				const val = playtime_cooldown2.Value
				playtime_cooldown = val
				toy_playtime_cooldowns[name] = val
			else
				return 300
			end
		end

		if not cooldown and not playtime_cooldown then
			return 300
		end

		const last = data.ToyTimes[name]
		if cooldown and last and math.floor(now) - last < cooldown then
			return cooldown - (math.floor(now) - last)
		end

		if playtime_cooldown then
			const playtime = Remotes.StatTools.GetTotalPlaytime(data, true)
			if not playtime then
				return 30
			end

			const playtimes = data.ToyPlaytimes
			const elapsed = playtime - (playtimes and playtimes[name] or 0)

			if elapsed < playtime_cooldown then
				return playtime_cooldown - elapsed
			end
		end
	end

	const text, color = Remotes.Button("Toys", true, Player, toy)
	return if text and color ~= "Red" then 0 else 30
end

const function collect_loot(name: string, platform_pos: Vector3): boolean
	-- stylua: ignore
	const field = if name == "Snow Machine" then "Blue Flower Field"
		elseif name == "Honeystorm" then "Clover Field"
		else nil

	if field then
		Field.Set(field)
	end

	const options: Types.Context = {
		NoFarm = true,
		LootOnly = name ~= "Wind Shrine",
		LootTreats = name ~= "Snow Machine" and name ~= "Honeystorm",

		SkipMask = true,
		SkipMats = true,
		SkipConvert = true,
		SkipSprinklers = true,
		SkipStatus = true,
	}

	if not field then
		options.SkipFlower = true
		options.Origin = platform_pos
		options.Range = if name == "Wind Shrine" then 50 else 25

		options.NoField = true
		options.IgnorePrio = true
		options.IgnoreTokenLink = true

		if name == "Onett's Lid Art" then
			options.IgnoreHeight = true
		end
	end

	const priority = if name == "Snow Machine" then "Snowflake" else nil
	if priority then
		Items.TaskPrioTokens[priority] = true
	end

	const old = table.clone(Context)
	const end_time = os.clock() + (if field then 35 else 8)

	const bucket = assert(Items.Field[field or "None"])
	local last_loot

	while not Context.Cancelled and os.clock() < end_time do
		if next(bucket.Sticker) or next(bucket.ItemToken) then
			last_loot = os.clock()
		elseif last_loot and os.clock() - last_loot > 2 then
			break
		end

		Farm(options)
		Heartbeat:Wait()
	end

	if priority then
		Items.TaskPrioTokens[priority] = nil
	end

	if Context.Cancelled then
		return false
	end

	table.clear(Context)

	for key, value in old do
		Context[key] = value
	end

	return true
end

const function wait_for_loot(name: string)
	if name == "Stockings" then
		return
	end

	const started = tick()
	local scene

	WaitWhile(function()
		const scenes = debug.getupvalue(Remotes.CameraCutScenes, 3)
		const active = if type(scenes) == "table" then scenes[1] else nil

		if active and not active.Completed and active.StartTick >= started - 1 then
			if name ~= "Beesmas Feast" or active.ShowDur == 0.41 then
				scene = active
				return false
			end
		end

		return not Context.Cancelled
	end, if name == "Beesmas Feast" then 10 else 5)

	if scene then
		WaitWhile(function()
			return not Context.Cancelled and not scene.Completed
		end, 5)
	end
end

const function collect_meteors(): boolean
	const options: Types.Context = {
		NoFarm = true,
		LootOnly = true,
		LootTreats = true,

		SkipMask = true,
		SkipMats = true,
		SkipConvert = true,
		SkipSprinklers = true,
		SkipStatus = true,
	}

	const old = table.clone(Context)
	const start = os.clock()
	const end_time = start + 50
	local last_meteor = start

	while not Context.Cancelled and State.Active and StateConfig.autofarm and os.clock() < end_time do
		local target_field: string?
		for pos in Items.Meteor do
			const field = Field.Find(pos)
			if
				field
				and (field ~= "Stump Field" or not Remotes.IsMobReady("StumpSnail"))
				and (field ~= "Coconut Field" or not Remotes.IsMobReady("CoconutCrab"))
				and (field ~= "Mountain Top Field" or not Items.Mondo)
			then
				target_field = field
				break
			end
		end

		if target_field then
			last_meteor = os.clock()
			if State.FieldName ~= target_field then
				Field.Set(target_field)
			end
		elseif os.clock() - last_meteor > 15 then
			break
		end

		if State.FieldName then
			Farm(options)
		end

		Heartbeat:Wait()
	end

	if Context.Cancelled then
		return false
	end

	table.clear(Context)

	for key, value in old do
		Context[key] = value
	end

	return true
end

const function DoToy(name: string, toy: Toy, waypoints: Types.Path?): boolean
	const console = assert(State.Console)
	console.Status(true, "Doing", name)

	if not Movement.Move(toy.Position, name, waypoints, true) then
		return false
	end

	const data = Remotes.Cache()
	const instance = toy.Instance

	if GetCooldown(name, instance, data) > 0 then
		return true
	end

	if name == "Wind Shrine" then
		return WindShrine.Donate() and collect_loot(name, toy.Position)
	elseif name == "Sticker Printer" then
		const egg = get_printer_egg(data)
		const animator = Remotes.StickerPrinterAnimator

		if egg and not animator.IsAnimating then
			console.Status(nil, "Doing", name, `({egg})`)
			Remotes.Event.StickerPrinterActivate(egg)

			WaitWhile(function()
				return not Context.Cancelled and not animator.IsAnimating
			end, 5)
		end

		return not Context.Cancelled
	end

	const sprouts = name == "Sprout Summoner" and StateConfig.sprouts_enabled
	const sprouts_before: { [Instance]: boolean } = {}

	if sprouts then
		for sprout in Sprouts do
			sprouts_before[sprout] = true
		end
	end

	console.Status(nil, "Doing", name)
	Remotes.Button("Toys", false, Player, instance)

	const activated = WaitWhile(function()
		if Context.Cancelled then
			return false
		end

		const _, color = Remotes.Button("Toys", true, Player, instance)
		return color ~= "Red"
	end, 5)

	if Context.Cancelled then
		return false
	end

	if not activated then
		return true
	end

	if toy_loot[name] then
		wait_for_loot(name)
		return not Context.Cancelled and collect_loot(name, toy.Position)
	elseif name == "Snow Machine" or name == "Honeystorm" then
		return collect_loot(name, toy.Position)
	elseif name == "Mythic Meteor Shower" then
		return collect_meteors()
	elseif name:find("Memory Match", 1, true) then
		WaitWhile(function()
			return not Context.Cancelled
		end, 4)

		-- menus task will handle it
		return false
	elseif sprouts then
		const activated2 = WaitWhile(function()
			if Context.Cancelled then
				return false
			end

			for sprout in Sprouts do
				if not sprouts_before[sprout] then
					return false
				end
			end

			return true
		end, 4)

		return activated2 and not Context.Cancelled
	end
	--[[ if name == "Free Robo Pass Dispenser" then
		configs.rbcstart()
	elseif name == "Free Ant Pass Dispenser" then
		configs.antchallenge()
	end ]]

	return true
end

return {
	DoToy = DoToy,
	GetCooldown = GetCooldown,
}
