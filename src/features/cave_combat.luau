const Config = require("@s/core/config").State
const Combat = require("@s/features/combat")
const Items = require("@s/listeners/state").Items
const State = require("@s/state")
const Remotes = require("@s/remotes")
const Move = require("@s/movement").Move
const Points = require("@s/movement/pathfinding/mesh_data/waypoints")
const UseToy = require("@s/movement/pathfinding/paths/toys")
const Loot = require("@s/features/loot")
const Heartbeat = require("@s/services").RunService.Heartbeat

-- The tunnel mesh has a one-way drop. Its two floor nodes define the safe axis.
const start = Points[2993]
const finish = Points[2994]
const axis = (finish - start).Unit
const length = (finish - start).Magnitude
const beetleLoop = { Points[240], Points[264], Points[267], Points[243] }

const function leave(tunnel: boolean)
	if tunnel then
		const portal = workspace.Toys:FindFirstChild("Tunnel Portal")
		const platform = if portal then portal:FindFirstChild("Platform") else nil
		if platform and platform:IsA("BasePart") and (platform.Position - State.Root.Position).Magnitude < 160 then
			if not UseToy("Tunnel Portal") and Combat.Active() then
				assert(State.Console).Warn("Could not use Tunnel Portal")
			end
		end
	else
		-- The return route includes a jump outside the cave.
		Move(Points[358], "King Beetle exit")
	end
end

-- A higher-priority encounter can cancel the fight below the one-way drop.
-- Finish the portal exit before returning control to the main queue.
const function exitInterruptedTunnel()
	if not State.Context.Cancelled or not State.Active or not Config.autofarm or State.Humanoid.Health <= 0 then
		return
	end
	const p = State.Root.Position
	const along = math.clamp((p - start):Dot(axis), 0, length)
	if (p - (start + axis * along)).Magnitude > 15 then
		return
	end
	State.Context.Cancelled = nil
	local ok, err = pcall(leave, true)
	State.Context.Cancelled = true
	if not ok then
		warn(err)
	end
end

return function(id: "king_beetle" | "tunnel_bear")
	const tunnel = id == "tunnel_bear"
	const spawner = if tunnel then "TunnelBear" else "King Beetle Cave"
	const name = if tunnel then "Tunnel Bear" else "King Beetle"
	const function target()
		return if tunnel then Items.TunnelBear else Items.KingBeetle
	end

	Combat.Register(id, id, function(resuming: boolean): number?
		const owner, oldRoot = State.Humanoid, State.Root
		const function running(): boolean
			return Combat.Active() and State.Humanoid == owner and State.Root == oldRoot
		end
		if not resuming and not target() and not Remotes.IsMobReady(spawner) then
			return nil
		end
		const before = Combat.Stamp(spawner)
		const entrance = if tunnel then start else Points[256]
		assert(State.Console).Status(nil, "Fighting", name)
		const offset = State.Root.Position - entrance
		const inside = not resuming and target() and math.abs(offset.Y) < 12 and offset.Magnitude < 145
		if not inside and not Move(entrance, name) then
			if tunnel then
				exitInterruptedTunnel()
			end
			return if Combat.Active() then 120 else 0
		end
		const began = os.clock()
		local lastSeen = began
		local origin: Vector3? = nil
		local corner = 1
		local nextMove = 0
		while running() and Combat.Stamp(spawner) == before and os.clock() - began < 100 do
			const root = Combat.Body(target())
			const now = os.clock()
			if root then
				origin = root.Position
				lastSeen = now
			elseif now - lastSeen > (if resuming then 20 elseif origin then 3 else 12) then
				break
			end
			if now >= nextMove then
				nextMove = now + 0.25
				local goal: Vector3
				if tunnel then
					const progress = if root then (root.Position - start):Dot(axis) else 0
					goal = start + axis * math.clamp(progress + 29, 12, length - 3)
				else
					if (State.Root.Position - beetleLoop[corner]).Magnitude < 7 then
						corner = corner % #beetleLoop + 1
					end
					goal = beetleLoop[corner]
				end
				State.Humanoid:MoveTo(goal)
			end
			Heartbeat:Wait()
		end
		if owner ~= State.Humanoid or oldRoot ~= State.Root then
			return 0
		end
		State.Humanoid:Move(Vector3.zero, false)
		if not Combat.Active() then
			if tunnel then
				exitInterruptedTunnel()
			end
			return 0
		end
		const killed = Combat.Stamp(spawner) > before
		if killed then
			-- Supplying origins selects Loot's NoField mode for cave tokens.
			Loot("Blue Flower Field", 2, 12, { origin or State.Root.Position })
		end
		if running() then
			leave(tunnel)
		elseif tunnel then
			exitInterruptedTunnel()
		end
		return if killed then 5 elseif target() then 0 else 120
	end, function()
		return target() ~= nil or Remotes.IsMobReady(spawner)
	end, spawner)
end
