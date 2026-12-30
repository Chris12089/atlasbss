const Manager = require("@s/core/manager")
const State = require("@s/state")

const StateConfig = require("@s/core/config").State
const FarmParticle = require("@s/movement").FarmParticle
const CheckRange = require("@s/tasks/farm/check_range")
const Hit = require("@s/utils/hit")

const Items = require("@s/listeners/state").Items
const Bucket = Items.Precise
const Collected = Items.PreciseCollected

const GetMesh = require("@s/movement/pathfinding/mesh_cache")
const GetPath = require("@s/movement/pathfinding").GetPath
const GetBuffInfo = require("@s/remotes").GetBuffInfo

const Services = require("@s/services")
const RunService = Services.RunService
const WaitWhile = Services.WaitWhile

const CoreStats = Services.LocalPlayer.CoreStats
const Capacity = CoreStats.Capacity
const Pollen = CoreStats.Pollen

const function should_convert(scorching: boolean): boolean
	if scorching then
		return StateConfig.convert_precise_scorching
			and Pollen.Value / Capacity.Value * 100 >= StateConfig.convert_precise_scorching_at
	end

	return StateConfig.convert_precise_stand
		and Pollen.Value / Capacity.Value * 100 >= StateConfig.convert_precise_stand_at
end

Manager.Add("precise", function(context)
	const data = context.Precise
	if not data then
		return true
	end

	context.Precise = nil

	local id = data.ID
	local nearest = data.Pos
	if not Bucket[id] or Collected[id] then
		return true
	end

	context.Priority = Manager.Priorities.preciseavoid

	if data.Action == "Purple" then
		const field_pos = State.FieldPosition
		const field_size = State.FieldSize

		if not field_pos or not field_size then
			return true
		end

		const mesh = GetMesh(field_pos, field_size, context.Avoid)
		const waypoints = GetPath(State.Root.Position, nearest, nil, nil, mesh.Waypoints, mesh.Connections)

		if context.Cancelled or context.Cancelled2 then
			return false
		elseif not waypoints then
			const console = assert(State.Console)
			console.Warn("No path to precise found")

			Collected[id] = true
			return false
		else
			for _, point in waypoints do
				if not FarmParticle(point.Position, 4, Bucket, id) then
					return false
				end
			end

			const scorching = GetBuffInfo("Scorching Star Aura") ~= nil
			Collected[id] = true

			if if scorching then should_convert(true) else StateConfig.convert_precise_stand then
				context.Priority = Manager.Priorities.preciseavoid
				const end_time = os.clock() + 4

				while not context.Cancelled and not context.Cancelled2 and Bucket[id] and os.clock() < end_time do
					RunService.Heartbeat:Wait()
				end
			end

			return true
		end
	else
		-- stylua: ignore start
		const field = State.FieldName
		if not field then return false end
		-- stylua: ignore end

		const root = State.Root
		const speed = State.Humanoid.WalkSpeed
		const end_time = os.clock() + 4

		while nearest and os.clock() < end_time do
			if not FarmParticle(nearest, 6, Bucket, id, nil, true) then
				return false
			end

			local valid, amount = 0, 0
			local id2, nearest2, nearestd2

			for i, instance in Bucket do
				amount += 1

				if
					not instance.Touched
					and instance.Field == field
					and not Collected[i]
					and CheckRange(instance.Position, context.Origin, context.Range)
					and not (
						context.Avoid
						and (context.Avoid[instance.Position] or Hit(context.Avoid, root.Position, instance.Position))
					)
				then
					const dx = instance.Position.X - root.Position.X
					const dz = instance.Position.Z - root.Position.Z
					const distance = dx * dx + dz * dz

					if instance.End - os.clock() - 0.5 < math.sqrt(distance) / speed then
						continue
					end

					valid += 1
					if not nearestd2 or distance < nearestd2 then
						nearest2 = instance.Position
						nearestd2 = distance
						id2 = i
					end
				end
			end

			if amount > 2 and valid == 0 then
				if should_convert(GetBuffInfo("Scorching Star Aura") ~= nil) then
					WaitWhile(function()
						return not context.Cancelled and not context.Cancelled2 and id ~= nil and Bucket[id] ~= nil
					end, 4)
				end

				return true
			else
				nearest = nearest2
				id = id2
			end
		end
	end

	return true
end, true, { "NoFarm" })
return nil
