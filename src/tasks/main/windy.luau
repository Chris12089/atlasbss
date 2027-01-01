const Combat = require("@s/features/combat")
const Items = require("@s/listeners/state").Items
const Config = require("@s/core/config").State
const Field = require("@s/movement/field")
const State = require("@s/state")

local locked: Model?
const function eligible(model: Model): boolean
	if not Combat.MatchesBee(model, "windy") or Combat.Dead(model) then
		return false
	end
	const level = tonumber(string.match(model.Name, "%d+")) or 1
	return level >= Config.windy_min and level <= Config.windy_max
end

const function selectWindy(): Model?
	if Config.windy_degrade and Combat.Kills("Windy Bee") >= Config.windy_max_kills then
		locked = nil
		return nil
	end
	const previous = locked
	if previous and Items.WindyMob[previous] and previous.Parent and eligible(previous) then
		const root = Combat.Body(previous)
		if root then
			const field = Field.Find(root.Position)
			if field and Field.FieldNames[field] then
				return previous
			end
			if not field and State.Task1 and State.Task1.Name == "windy" then
				return previous
			end
		end
	end
	locked = nil
	local best = math.huge
	for instance in Items.WindyMob do
		if not instance:IsA("Model") or not eligible(instance) then
			continue
		end
		const root = Combat.Body(instance)
		if not root then
			continue
		end
		const field = Field.Find(root.Position)
		if not field or not Field.FieldNames[field] then
			continue
		end
		const distance = (root.Position - State.Root.Position).Magnitude
		if distance < best then
			locked = instance
			best = distance
		end
	end
	return locked
end

const Route = require("@s/movement/bee_route")
const Walk = require("@s/movement/walk")
const Move = require("@s/movement").Move
const Heartbeat = require("@s/services").RunService.Heartbeat
local retryCloud = 0

const function marker(): BasePart?
	if
		os.clock() < retryCloud
		or (Config.windy_degrade and Combat.Kills("Windy Bee") >= Config.windy_max_kills)
		or next(Items.WindyMob)
	then
		return nil
	end
	const bees = workspace:FindFirstChild("NPCBees")
	const bee = if bees then bees:FindFirstChild("Windy") or bees:FindFirstChild("Windy Bee") else nil
	if not bee then
		return nil
	end
	local part = if bee:IsA("BasePart") then bee elseif bee:IsA("Model") then Combat.Body(bee) else nil
	if not part then
		part = bee:FindFirstChildWhichIsA("BasePart", true)
	end
	if not part then
		return nil
	end
	const field = Field.Find(part.Position)
	if not field or not Field.FieldNames[field] then
		return nil
	end
	return part
end

-- Only approach clouds associated with the wild NPC, never ordinary rain clouds.
-- Prefer the moving cloud plane closest to the NPC in the same field.
const function cloudPosition(bee: BasePart, field: string): Vector3
	local best = bee.Position
	local limit = 20 * 20
	const folder = workspace:FindFirstChild("Clouds")
	if folder then
		for _, cloud in folder:GetChildren() do
			const plane = cloud:FindFirstChild("Plane")
			if plane and plane:IsA("BasePart") then
				const distance = Walk.HorizontalDistanceSquared(bee.Position, plane.Position)
				if distance < limit and Field.Find(plane.Position) == field then
					best = plane.Position
					limit = distance
				end
			end
		end
	end
	return best
end

const function activate(): boolean
	const bee = marker()
	if not bee then
		return false
	end
	const field = Field.Find(bee.Position)
	if not field then
		return false
	end
	Field.Set(field)
	assert(State.Console).Status(nil, "Waking Windy Bee in", field)
	if Field.Find(State.Root.Position) ~= field then
		Move(assert(State.FieldPosition), field)
		if not Combat.Active() then
			return true
		end
		if Field.Find(State.Root.Position) ~= field then
			retryCloud = os.clock() + 0.25
			return true
		end
	end
	const deadline = os.clock() + 15
	local jumpAt = 0
	while Combat.Active() and os.clock() < deadline do
		if selectWindy() then
			return true
		end
		if not bee.Parent or next(Items.WindyMob) then
			Heartbeat:Wait()
			continue
		end
		const p = cloudPosition(bee, field)
		if Field.Find(p) ~= field then
			return true
		end
		if Walk.HorizontalDistanceSquared(State.Root.Position, p) > 25 or not Route.Clear(State.Root.Position, p) then
			Route.Approach(p, 0.18)
		elseif os.clock() >= jumpAt then
			jumpAt = os.clock() + 1.1
			Walk.Jump()
		end
		Heartbeat:Wait()
	end
	if Combat.Active() then
		retryCloud = os.clock() + 20
	end
	return true
end

Combat.FieldTask("windy", "windy", {
	Name = "Windy Bee",
	Select = selectWindy,
	Range = 16,
	Prepare = activate,
	Wake = function()
		return selectWindy() ~= nil or marker() ~= nil
	end,
})
return nil
