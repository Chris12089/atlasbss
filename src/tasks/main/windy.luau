const Types = require("@s/types")
const Manager = require("@s/core/manager")

const Config = require("@s/core/config")
const StateConfig = Config.State

const State = require("@s/state")
const Context = State.Context

const Items = require("@s/listeners/state").Items
const WindyMobs = Items.WindyMob

const Services = require("@s/services")
const Listeners = require("@s/core/listeners")
const RunService = Services.RunService
const Player = Services.LocalPlayer

const Remotes = require("@s/remotes")
const IsMobReady = Remotes.IsMobReady

const Field = require("@s/movement/field")
const FindField = Field.Find
const SetField = Field.Set

const Movement = require("@s/movement")
const Pathfind = require("@s/movement/pathfinding").Pathfind
const Walk = require("@s/movement/walk")
const Farm = require("@s/tasks").Farm

local daily_kills = 0
local kill_day = os.date("!*t").yday
local last_field: string?

const function log_dev(message: string)
	if _G.dev then
		warn(`[Windy] {message}`)
	end
end

const function check_reset_daily()
	const today = os.date("!*t").yday
	if today ~= kill_day then
		kill_day = today
		daily_kills = 0
	end
end

const function is_field_blocked(field: string): boolean
	return field == "Stump Field" and IsMobReady("StumpSnail")
		or field == "Coconut Field" and IsMobReady("CoconutCrab")
		or field == "Mountain Top Field" and Items.Mondo ~= nil
end

const function get_windy_mob(): (Model?, BasePart?, number?)
	for instance in WindyMobs do
		if not instance:IsA("Model") or not instance.Parent then
			continue
		end

		const lvl = tonumber(string.match(instance.Name, "%d+")) or 1
		if lvl < StateConfig.windy_min or lvl > StateConfig.windy_max then
			continue
		end

		const root = instance:FindFirstChild("HumanoidRootPart")
		if root and root:IsA("BasePart") then
			return instance, root, lvl
		end
	end

	-- Fallback scan in case the listener missed an already-spawned Windy Bee.
	const monsters = workspace:FindFirstChild("Monsters")
	if monsters then
		for _, instance in monsters:GetChildren() do
			if not instance:IsA("Model") or not string.find(instance.Name, "Windy Bee", 1, true) then
				continue
			end

			const lvl = tonumber(string.match(instance.Name, "%d+")) or 1
			if lvl < StateConfig.windy_min or lvl > StateConfig.windy_max then
				continue
			end

			const root = instance:FindFirstChild("HumanoidRootPart")
			if root and root:IsA("BasePart") then
				WindyMobs[instance] = true
				return instance, root, lvl
			end
		end
	end

	return nil, nil, nil
end

const function get_hidden_windy(): PVInstance?
	const npc_bees = workspace:FindFirstChild("NPCBees")
	const windy = if npc_bees then npc_bees:FindFirstChild("Windy") else nil
	return if windy and windy:IsA("PVInstance") then windy else nil
end

const function exists_anywhere(): boolean
	return get_windy_mob() ~= nil or get_hidden_windy() ~= nil
end

const function collect_loot(field: string)
	const console = assert(State.Console)
	console.Status(true, "Collecting", "Windy Bee loot in", field)
	log_dev(`collect_loot start field={field}`)
	SetField(field, true)

	const old_prio = Context.Priority
	Context.Priority = 0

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

	const start = os.clock()
	const min_end = start + 15
	const max_end = start + 25
	local last_farmed: number?
	local ticks = 0

	while not Context.Cancelled and StateConfig.autofarm and os.clock() < max_end and RunService.Heartbeat:Wait() do
		if State.Humanoid.Health == 0 then
			Context.Cancelled = nil
			Player.CharacterAdded:Wait()
			task.wait(1)
			continue
		end

		if FindField(State.Root.Position) ~= field then
			if not Movement.GummyLeave() or not Pathfind(assert(State.FieldPosition), field) then
				log_dev(`collect_loot pathfind failed field={field}`)
				break
			end
		end

		if Farm(options) then
			last_farmed = os.clock()
			ticks += 1
		end

		if os.clock() >= min_end and (not last_farmed or os.clock() - last_farmed > 2) then
			break
		end
	end

	log_dev(
		`collect_loot end field={field} elapsed={string.format("%.1f", os.clock() - start)}s ticks={ticks} cancelled={Context.Cancelled == true}`
	)
	Context.Priority = old_prio
end

Manager.Add("windy", function()
	check_reset_daily()

	if not StateConfig.windy or daily_kills >= StateConfig.windy_max_kills then
		Manager.EnabledTasks.windy = nil
		return true
	end

	if not exists_anywhere() then
		Manager.EnabledTasks.windy = nil
		return true
	end

	const console = assert(State.Console)
	local current_field = last_field or FindField(State.Root.Position)
	local pending_field: string?
	local pending_since = 0
	local missing_since: number?

	while not Context.Cancelled and StateConfig.autofarm and RunService.Heartbeat:Wait() do
		if not StateConfig.windy or daily_kills >= StateConfig.windy_max_kills then
			break
		end

		if State.Humanoid.Health == 0 then
			Context.Cancelled = nil
			Player.CharacterAdded:Wait()
			task.wait(1)
			continue
		end

		const mob, root, lvl = get_windy_mob()
		const hidden = if not mob then get_hidden_windy() else nil

		if not mob and not hidden then
			-- Wait briefly before concluding Windy Bee is fully gone (handles cloud <-> monster swap).
			if not missing_since then
				missing_since = os.clock()
				log_dev(`windy disappeared, waiting in field={current_field}`)
			elseif os.clock() - missing_since >= 2 then
				log_dev(`windy confirmed gone field={current_field}`)
				break
			end

			if current_field and not is_field_blocked(current_field) then
				SetField(current_field, true)
				Farm()
			end
			continue
		end

		missing_since = nil

		const target_pos = if root then root.Position else (hidden :: PVInstance):GetPivot().Position
		const detected_field = FindField(target_pos)

		if detected_field then
			if not current_field then
				current_field = detected_field
				last_field = detected_field
				pending_field = nil
				SetField(detected_field, true)
				console.Status(true, if mob then "Fighting" else "Spawning", `Windy Bee (Lvl {lvl or "?"}) in {detected_field}`)
				log_dev(`locked field={detected_field} mode={if mob then "mob" else "cloud"} lvl={lvl}`)
			elseif detected_field ~= current_field then
				-- Only switch after Windy Bee stays on the new field for 1s (ignores brief flyovers).
				if pending_field ~= detected_field then
					pending_field = detected_field
					pending_since = os.clock()
					log_dev(`pending move {current_field} -> {detected_field}`)
				elseif os.clock() - pending_since >= 1 then
					log_dev(`confirmed move {current_field} -> {detected_field}`)
					collect_loot(current_field)
					if Context.Cancelled then
						return false
					end

					if not is_field_blocked(detected_field) then
						current_field = detected_field
						last_field = detected_field
						SetField(detected_field, true)
						console.Status(nil, "Chasing", `Windy Bee to {detected_field}`)
					end
					pending_field = nil
				end
			else
				pending_field = nil
			end
		end

		-- Never leave current_field while Windy Bee exists anywhere in the world.
		if current_field and not is_field_blocked(current_field) then
			if State.FieldName ~= current_field then
				SetField(current_field, true)
			end

			if FindField(State.Root.Position) ~= current_field then
				if not Movement.GummyLeave() or not Pathfind(assert(State.FieldPosition), current_field) then
					log_dev(`pathfind failed field={current_field}`)
					continue
				end
			end

			if hidden then
				const humanoid, char_root = State.Humanoid, State.Root
				const dx, dz = target_pos.X - char_root.Position.X, target_pos.Z - char_root.Position.Z
				if dx * dx + dz * dz > 9 then
					Walk.WalkTo(humanoid, char_root, target_pos, 3, false)
				elseif not Walk.InAir(State.Character, humanoid) then
					Walk.Jump()
				end
			else
				Farm()
			end
		end
	end

	if Context.Cancelled or not StateConfig.autofarm then
		log_dev("task cancelled")
		return false
	end

	if current_field and not is_field_blocked(current_field) then
		collect_loot(current_field)
	end

	if not exists_anywhere() then
		daily_kills += 1
		last_field = nil
		log_dev(`kill counted daily_kills={daily_kills}`)
		Manager.EnabledTasks.windy = nil
	end

	return true
end)

const function refresh()
	check_reset_daily()
	const active = StateConfig.windy and daily_kills < StateConfig.windy_max_kills and exists_anywhere()
	if _G.dev and StateConfig.windy and exists_anywhere() then
		const mob, root, lvl = get_windy_mob()
		const hidden = get_hidden_windy()
		const field = if root then FindField(root.Position) elseif hidden then FindField(hidden:GetPivot().Position) else nil
		warn(
			`[Windy] refresh active={active} mob={mob ~= nil} lvl={lvl} hidden={hidden ~= nil} field={field} last_field={last_field} kills={daily_kills}/{StateConfig.windy_max_kills}`
		)
	end
	Manager.Cancel("windy", active, State.Task1, "Cancelled", true)
end

const npc_bees = workspace:FindFirstChild("NPCBees")
if npc_bees then
	Listeners.Add(
		"windy_npc1",
		npc_bees.ChildAdded:Connect(function(child)
			if child.Name == "Windy" then
				task.defer(refresh)
			end
		end)
	)
	Listeners.Add(
		"windy_npc2",
		npc_bees.ChildRemoved:Connect(function(child)
			if child.Name == "Windy" then
				task.defer(refresh)
			end
		end)
	)
end

refresh()
Config.OnChange("windy", refresh)
Config.OnChange("windy_min", refresh)
Config.OnChange("windy_max", refresh)
Config.OnChange("windy_max_kills", refresh)
Config.Subscribe("autofarm", refresh)

return nil
