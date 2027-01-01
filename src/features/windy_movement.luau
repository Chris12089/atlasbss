const State = require("@s/state")
const Items = require("@s/listeners/state").Items
const Field = require("@s/movement/field")
const Route = require("@s/movement/bee_route")
const Walk = require("@s/movement/walk")
const distance = Walk.HorizontalDistanceSquared
const Heartbeat = require("@s/services").RunService.Heartbeat

type Zone = { center: Vector3, radius: number, frame: CFrame?, half: Vector3? }
const function zones(player: Vector3, bee: Vector3?): { Zone }
	local result: { Zone } = {}
	if bee then
		table.insert(result, { center = bee, radius = 8 })
	end
	const particles = workspace:FindFirstChild("Particles")
	if not particles then
		return result
	end
	for _, effect in particles:GetChildren() do
		const name = string.lower(effect.Name)
		const tornado = string.find(name, "tornado", 1, true)
		const part = if effect:IsA("BasePart")
			then effect
			elseif tornado and effect:IsA("Model") then effect.PrimaryPart or effect:FindFirstChildWhichIsA(
				"BasePart",
				true
			)
			else nil
		if not part or math.abs(part.Position.Y - player.Y) > 45 or distance(player, part.Position) > 14400 then
			continue
		end
		const size = part.Size
		const color = part.Color
		if name == "warningdisk" then
			table.insert(result, { center = part.Position, radius = math.max(9, size.X * 0.5 + 3) })
		elseif tornado then
			table.insert(
				result,
				{ center = part.Position, radius = math.clamp(math.max(size.X, size.Z) * 0.5 + 7, 15, 28) }
			)
		elseif name == "gust" then
			table.insert(result, { center = part.Position, radius = 10 })
		elseif
			size.Y <= 4
			and math.max(size.X, size.Z) >= 10
			and part.Transparency < 1
			and color.R > 0.6
			and color.G < color.R * 0.65
			and color.B < color.R * 0.65
		then
			-- Keep the warning's rotation, including diagonal gust lanes.
			table.insert(result, { center = part.Position, radius = 3, frame = part.CFrame, half = size * 0.5 })
		end
	end
	return result
end

const function clearance(point: Vector3, hazards: { Zone }): number
	local margin = 20
	for _, zone in hazards do
		if zone.frame and zone.half then
			const p = zone.frame:PointToObjectSpace(point)
			margin = math.min(margin, math.max(math.abs(p.X) - zone.half.X, math.abs(p.Z) - zone.half.Z) - zone.radius)
		else
			margin = math.min(margin, math.sqrt(distance(point, zone.center)) - zone.radius)
		end
	end
	return margin
end

-- Re-evaluate the next short segment instead of committing to a long token walk.
const function step(field: string, goal: Vector3?, bee: Vector3?, vicious: boolean?)
	const player = State.Root.Position
	const hazards = zones(player, bee)
	if vicious then
		for obj, radius in Items.Avoid do
			const p = if typeof(obj) == "Vector3" then obj else obj.Position
			if radius and math.abs(p.Y - player.Y) < 12 then
				table.insert(hazards, { center = p, radius = radius + 2 })
			end
		end
	end
	const here = clearance(player, hazards)
	local target = goal
	local blocked = false
	if goal then
		const d = math.sqrt(distance(player, goal))
		if d <= (if bee then 15 else 3) and Route.Clear(player, goal) then
			target = nil
		else
			for _, length in { 4, 9, 14 } do
				if
					clearance(
						player + (goal - player) * math.min(1, math.min(length, if bee then d - 11 else d) / d),
						hazards
					) < 0
				then
					blocked = true
					break
				end
			end
		end
	end
	if here < 2 or blocked then
		local best = -math.huge
		target = nil
		for i = 0, 15 do
			const a = i * math.pi / 8
			const dir = Vector3.new(math.cos(a), 0, math.sin(a))
			for _, length in { 9, 18, 28 } do
				const candidate = player + dir * length
				if Field.Find(candidate) ~= field or not Route.Clear(player, candidate) then
					continue
				end
				const near = clearance(player + dir * 4, hazards)
				const mid = clearance(player + dir * (length * 0.65), hazards)
				const finish = clearance(candidate, hazards)
				if math.min(near, mid, finish) < math.min(0, here) - 0.1 then
					continue
				end
				const score = near * 3
					+ math.min(mid, 8)
					+ math.min(finish, 6)
					- (if goal then math.sqrt(distance(candidate, goal)) * 0.16 else 0)
				if score > best then
					best = score
					target = candidate
				end
			end
		end
	end
	if target then
		Route.Approach(target, 0.09, function(point)
			const length = math.sqrt(distance(player, point))
			local sample = player + (point - player) * math.min(1, 4 / math.max(length, 0.01))
			return clearance(sample, hazards) >= math.min(0, here) - 0.1
		end)
	else
		task.wait(0.06)
	end
end

const function collect(field: string, origin: Vector3, active: () -> boolean)
	const start = os.clock()
	local untilTime = start + 3
	assert(State.Console).Status(nil, "Collecting Windy Bee loot in", field)
	while
		active()
		and os.clock() < untilTime
		and os.clock() - start < 12
		and Field.Find(State.Root.Position) == field
	do
		local nearest: Vector3? = nil
		local best = math.huge
		for _, key in { field, "None" } do
			const bucket = Items.Field[key]
			if not bucket then
				continue
			end
			for _, tokens in { bucket.Sticker, bucket.ItemToken, bucket.TreatToken } do
				for _, p in tokens do
					if distance(origin, p) > 3600 or math.abs(p.Y - State.Root.Position.Y) > 10 then
						continue
					end
					const d = distance(State.Root.Position, p)
					if d > 16 and d < best then
						best = d
						nearest = p
					end
				end
			end
		end
		if nearest then
			untilTime = math.max(untilTime, os.clock() + 1.5)
		end
		step(field, nearest, nil)
		Heartbeat:Wait()
	end
end
return { Step = step, Collect = collect }
