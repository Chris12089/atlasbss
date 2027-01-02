const Types = require("@s/types")
const Manager = require("@s/core/manager")

const Config = require("@s/core/config")
const StateConfig = Config.State

const State = require("@s/state")
const Context = State.Context

const Items = require("@s/listeners/state").Items
const CrabCoconuts = Items.CrabCoconut

const Services = require("@s/services")
const RunService = Services.RunService
const Player = Services.LocalPlayer

const Remotes = require("@s/remotes")
const IsMobReady = Remotes.IsMobReady

const Field = require("@s/movement/field")
const FindField = Field.Find
const SetField = Field.Set

const Movement = require("@s/movement")
const Pathfind = require("@s/movement/pathfinding").Pathfind
const Materials = require("@s/features/materials").Run
const AvoidContext = require("@s/tasks/farm/avoid/context")
const Farm = require("@s/tasks").Farm

const FIELD_NAME = "Coconut Field"
const COCONUT_AVOID_RADIUS = 26
const CRAB_BODY_RADIUS = 28
const CLAW_RADIUS = 24
const FIELD_EDGE_PAD = 5

-- Hard boundary line across Coconut Field: never cross to the crab's side while the crab is alive.
const LINE_A = Vector3.new(-315.66217041015625, 71.46947479248047, 466.4324645996094)
const LINE_B = Vector3.new(-199.46031188964844, 71.4480209350586, 475.8524475097656)
const LINE_AB_X = LINE_B.X - LINE_A.X
const LINE_AB_Z = LINE_B.Z - LINE_A.Z
const LINE_LEN = math.sqrt(LINE_AB_X * LINE_AB_X + LINE_AB_Z * LINE_AB_Z)
const LINE_NX = -LINE_AB_Z / LINE_LEN
const LINE_NZ = LINE_AB_X / LINE_LEN
const SAFE_LINE_OFFSET = 4

const function line_signed_dist(pos: Vector3): number
	return (pos.X - LINE_A.X) * LINE_NX + (pos.Z - LINE_A.Z) * LINE_NZ
end

const function safe_point_on_line(t: number, safe_sign: number, y: number): Vector3
	const clamped = math.clamp(t, 0.05, 0.95)
	const bx = LINE_A.X + LINE_AB_X * clamped
	const bz = LINE_A.Z + LINE_AB_Z * clamped
	return Vector3.new(bx + LINE_NX * safe_sign * SAFE_LINE_OFFSET, y, bz + LINE_NZ * safe_sign * SAFE_LINE_OFFSET)
end

const function log_dev(message: string)
	if _G.dev then
		warn(`[Crab] {message}`)
	end
end

const function get_crab_model(): (Model?, BasePart?)
	const tracked = Items.CocoCrab
	if tracked and tracked.Parent then
		const root = tracked:FindFirstChild("HumanoidRootPart")
		if root and root:IsA("BasePart") then
			return tracked, root
		end
	end

	const monsters = workspace:FindFirstChild("Monsters")
	if monsters then
		for _, mob in monsters:GetChildren() do
			if not mob:IsA("Model") or mob.Name ~= "Coconut Crab (Lvl 12)" then
				continue
			end

			const target = mob:FindFirstChild("Target")
			const valid_target = not target
				or (
					target:IsA("ObjectValue")
					and (target.Value == nil or target.Value.Name == Player.Name)
				)
				or (target:IsA("StringValue") and (target.Value == "" or target.Value == Player.Name))
				or (not target:IsA("ObjectValue") and not target:IsA("StringValue"))

			if valid_target then
				const root = mob:FindFirstChild("HumanoidRootPart")
				if root and root:IsA("BasePart") then
					Items.CocoCrab = mob
					return mob, root
				end
			end
		end
	end

	return nil, nil
end

const function fill_avoid(avoid: Types.AvoidMap, crab_root: BasePart)
	table.clear(avoid)
	for target, radius in Items.Avoid do
		avoid[target] = radius
	end

	avoid[crab_root] = CRAB_BODY_RADIUS

	-- Avoid both claws and their child claw parts from workspace.CrabModel.Claws
	const crab_model = workspace:FindFirstChild("CrabModel")
	const claws = if crab_model then crab_model:FindFirstChild("Claws") else nil
	if claws then
		for _, claw_name in { "LeftClaw", "RightClaw" } do
			const claw = claws:FindFirstChild(claw_name)
			if claw and claw:IsA("PVInstance") then
				avoid[claw:GetPivot().Position] = CLAW_RADIUS

				for _, sub_name in { "Claw1", "Claw2" } do
					const sub = claw:FindFirstChild(sub_name)
					if sub and sub:IsA("PVInstance") then
						avoid[sub:GetPivot().Position] = CLAW_RADIUS
					end
				end
			end
		end
	end

	-- Avoid falling red coconuts (radius 20 + margin)
	for coconut_pos in CrabCoconuts do
		avoid[coconut_pos] = COCONUT_AVOID_RADIUS
	end
end

const function is_safe_spot(pos: Vector3, avoid: Types.AvoidMap): boolean
	for target, radius in avoid do
		const target_pos = if typeof(target) == "Vector3"
			then target
			elseif typeof(target) == "Instance" and target:IsA("BasePart") then target.Position
			else nil

		if target_pos then
			const dx, dz = pos.X - target_pos.X, pos.Z - target_pos.Z
			if dx * dx + dz * dz < radius * radius then
				return false
			end
		end
	end

	return true
end

const function is_path_safe(from: Vector3, to: Vector3, avoid: Types.AvoidMap): boolean
	const dx, dz = to.X - from.X, to.Z - from.Z
	const len_sq = dx * dx + dz * dz

	for target, radius in avoid do
		const target_pos = if typeof(target) == "Vector3"
			then target
			elseif typeof(target) == "Instance" and target:IsA("BasePart") then target.Position
			else nil

		if not target_pos then
			continue
		end

		const radius_sq = radius * radius
		const ax, az = target_pos.X - from.X, target_pos.Z - from.Z

		-- End point inside avoid circle
		const ex, ez = ax - dx, az - dz
		if ex * ex + ez * ez < radius_sq then
			return false
		end

		-- Closest point along the 2D XZ segment inside avoid circle
		if len_sq > 0 then
			const dot = ax * dx + az * dz
			if dot > 0 and dot < len_sq then
				const t = dot / len_sq
				const px, pz = ax - dx * t, az - dz * t
				if px * px + pz * pz < radius_sq then
					return false
				end
			end
		end
	end

	return true
end

const function find_safe_token(player_pos: Vector3, safe_sign: number, avoid: Types.AvoidMap): Vector3?
	const bucket = Items.Field[FIELD_NAME]
	if not bucket then
		return nil
	end

	local best: Vector3?
	local best_dist_sq = math.huge

	const function check(pos: Vector3)
		if line_signed_dist(pos) * safe_sign < SAFE_LINE_OFFSET then
			return
		end

		if not is_path_safe(player_pos, pos, avoid) then
			return
		end

		const dx, dz = pos.X - player_pos.X, pos.Z - player_pos.Z
		const dist_sq = dx * dx + dz * dz
		if dist_sq < best_dist_sq then
			best = pos
			best_dist_sq = dist_sq
		end
	end

	for _, pos in bucket.PriorityToken do
		if pos then
			check(pos)
		end
	end
	for _, pos in bucket.TokenLink do
		if pos then
			check(pos)
		end
	end
	for _, data in bucket.BuffToken do
		if data then
			check(data.Pos)
		end
	end
	for _, pos in bucket.ItemToken do
		if pos then
			check(pos)
		end
	end
	for _, pos in bucket.Sticker do
		if pos then
			check(pos)
		end
	end
	for _, pos in bucket.TreatToken do
		if pos then
			check(pos)
		end
	end
	for _, pos in bucket.Token do
		if pos then
			check(pos)
		end
	end

	return best
end

const function collect_loot()
	const console = assert(State.Console)
	console.Status(true, "Collecting", "Coconut Crab loot")
	SetField(FIELD_NAME, true)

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
	const min_end = start + 10
	const max_end = start + 25
	local last_farmed: number?

	while not Context.Cancelled and StateConfig.autofarm and os.clock() < max_end and RunService.Heartbeat:Wait() do
		if State.Humanoid.Health == 0 then
			Context.Cancelled = nil
			Player.CharacterAdded:Wait()
			task.wait(1)
			continue
		end

		if FindField(State.Root.Position) ~= FIELD_NAME then
			if not Movement.GummyLeave() or not Pathfind(assert(State.FieldPosition), FIELD_NAME) then
				break
			end
		end

		if Farm(options) then
			last_farmed = os.clock()
		end

		if os.clock() >= min_end and (not last_farmed or os.clock() - last_farmed > 2) then
			break
		end
	end

	Context.Priority = old_prio
end

Manager.Add("crab", function()
	if not StateConfig.crab or (not IsMobReady("CoconutCrab") and not get_crab_model()) then
		Manager.EnabledTasks.crab = nil
		return true
	end

	const console = assert(State.Console)
	console.Status(true, "Fighting", "Coconut Crab")
	log_dev("start")
	SetField(FIELD_NAME, true)

	if FindField(State.Root.Position) ~= FIELD_NAME then
		if not Movement.GummyLeave() or not Pathfind(assert(State.FieldPosition) + Vector3.new(0, 0, -10), FIELD_NAME) then
			log_dev("pathfind failed")
			return false
		end
	end

	-- Wait for Coconut Crab to spawn after stepping onto the field (up to 15s if another player's crab is active).
	const spawn_deadline = os.clock() + 15
	local mob, crab_root = get_crab_model()
	while not mob and os.clock() < spawn_deadline and not Context.Cancelled and StateConfig.autofarm do
		RunService.Heartbeat:Wait()
		mob, crab_root = get_crab_model()
	end

	if not mob or not crab_root then
		if _G.dev then
			const monsters = workspace:FindFirstChild("Monsters")
			local found = false
			if monsters then
				for _, child in monsters:GetChildren() do
					if string.find(child.Name, "Crab", 1, true) then
						found = true
						const t = child:FindFirstChild("Target")
						const tv = if t and (t:IsA("ObjectValue") or t:IsA("StringValue")) then tostring(t.Value) else "n/a"
						log_dev(
							`seen "{child.Name}" class={child.ClassName} target_cls={if t then t.ClassName else "nil"} target_val={tv} hrp={child:FindFirstChild("HumanoidRootPart") ~= nil}`
						)
					end
				end
			end
			if not found then
				log_dev("crab did not spawn (no Crab in workspace.Monsters)")
			end
		end
		return not Context.Cancelled
	end

	const field_pos = assert(State.FieldPosition)
	const avoid: Types.AvoidMap = {}
	local strafe_dir = 1
	local last_log = 0

	log_dev(`fighting crab={mob.Name} claws={workspace:FindFirstChild("CrabModel") ~= nil} line_len={string.format("%.1f", LINE_LEN)}`)

	while mob.Parent and crab_root.Parent and not Context.Cancelled and StateConfig.autofarm and StateConfig.crab do
		const finished = mob:FindFirstChild("Finished")
		if finished and finished:IsA("BoolValue") and finished.Value then
			break
		end

		if State.Humanoid.Health == 0 then
			Context.Cancelled = nil
			Player.CharacterAdded:Wait()
			task.wait(1)
			if not Movement.GummyLeave() or not Pathfind(field_pos + Vector3.new(0, 0, -10), FIELD_NAME) then
				return false
			end
			continue
		end

		fill_avoid(avoid, crab_root)

		const fight_ctx: Types.Context = {
			Avoid = avoid,
		}
		AvoidContext(fight_ctx)

		if StateConfig.crab_oil or (StateConfig.stingers and StateConfig.stingers_wl["Coconut Crab"]) then
			Materials(fight_ctx, {
				Skip = true,
				Oil = StateConfig.crab_oil,
				Stingers = StateConfig.stingers and StateConfig.stingers_wl["Coconut Crab"],
			})
		end

		const humanoid, root = State.Humanoid, State.Root
		const player_pos = root.Position
		const crab_pos = crab_root.Position
		const now = os.clock()

		-- Safe side is opposite the crab relative to LINE_A -> LINE_B.
		const safe_sign = if line_signed_dist(crab_pos) >= 0 then -1 else 1
		const player_signed = line_signed_dist(player_pos) * safe_sign
		const proj_t = ((player_pos.X - LINE_A.X) * LINE_AB_X + (player_pos.Z - LINE_A.Z) * LINE_AB_Z) / (LINE_LEN * LINE_LEN)

		-- Pure safe-side strafing along LINE_A -> LINE_B (no Farm(), no Precise/Duped/Leaves distractions).
		if proj_t >= 0.90 then
			strafe_dir = -1
		elseif proj_t <= 0.10 then
			strafe_dir = 1
		end

		local chosen_target = safe_point_on_line(if strafe_dir > 0 then 0.92 else 0.08, safe_sign, player_pos.Y)
		const in_danger = player_signed < 0 or not is_safe_spot(player_pos, avoid)

		if player_signed < 0 then
			-- Crossed onto the crab's side: immediately retreat straight back across the line.
			chosen_target = safe_point_on_line(proj_t, safe_sign, player_pos.Y)
		elseif not is_safe_spot(player_pos, avoid) or not is_safe_spot(chosen_target, avoid) then
			const crab_t = ((crab_pos.X - LINE_A.X) * LINE_AB_X + (crab_pos.Z - LINE_A.Z) * LINE_AB_Z) / (LINE_LEN * LINE_LEN)
			if math.abs(crab_t - proj_t) < 0.2 then
				strafe_dir = if proj_t < crab_t then -1 else 1
			end

			const primary = safe_point_on_line(if strafe_dir > 0 then 0.92 else 0.08, safe_sign, player_pos.Y)
			const opposite = safe_point_on_line(if strafe_dir > 0 then 0.08 else 0.92, safe_sign, player_pos.Y)
			const mid = safe_point_on_line(0.5, safe_sign, player_pos.Y)

			if is_safe_spot(primary, avoid) then
				chosen_target = primary
			elseif is_safe_spot(opposite, avoid) then
				strafe_dir = -strafe_dir
				chosen_target = opposite
			elseif is_safe_spot(mid, avoid) then
				chosen_target = mid
			end
		else
			-- Grab any safe token strictly on our side of the line (never Precise/Duped/Leaves or anything across the line).
			const token_pos = find_safe_token(player_pos, safe_sign, avoid)
			if token_pos then
				chosen_target = token_pos
			end
		end

		const dx, dz = chosen_target.X - player_pos.X, chosen_target.Z - player_pos.Z
		if dx * dx + dz * dz > 1 then
			humanoid:Move(Vector3.new(dx, 0, dz).Unit, false)
		else
			strafe_dir = -strafe_dir
		end

		if _G.dev and now - last_log >= 1 then
			last_log = now
			local coco_count = 0
			for _ in CrabCoconuts do
				coco_count += 1
			end
			log_dev(
				`danger={in_danger} side={string.format("%.1f", player_signed)} t={string.format("%.2f", proj_t)} dir={strafe_dir} cocos={coco_count} `
					.. `dist={string.format("%.1f", (Vector3.new(player_pos.X, 0, player_pos.Z) - Vector3.new(crab_pos.X, 0, crab_pos.Z)).Magnitude)}`
			)
		end

		RunService.PreRender:Wait()
	end

	State.Humanoid:Move(Vector3.zero, false)

	if Context.Cancelled or not StateConfig.autofarm or not StateConfig.crab then
		log_dev("cancelled")
		return false
	end

	log_dev("finished, collecting loot")
	collect_loot()
	Manager.EnabledTasks.crab = nil
	return true
end)

const function refresh()
	const active = StateConfig.crab and (IsMobReady("CoconutCrab") or get_crab_model() ~= nil)
	if _G.dev then
		log_dev(`refresh active={active} cfg={StateConfig.crab} ready={IsMobReady("CoconutCrab")} mob={get_crab_model() ~= nil}`)
	end
	Manager.Cancel("crab", active, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("crab", refresh)
Config.Subscribe("autofarm", refresh)

return nil
