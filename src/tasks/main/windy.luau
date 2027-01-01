const Combat = require("@s/features/combat")
const Items = require("@s/listeners/state").Items
const Config = require("@s/core/config").State
const Field = require("@s/movement/field")
const State = require("@s/state")

local locked: Model?
const function eligible(model: Model): boolean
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

Combat.FieldTask("windy", "windy", {
	Name = "Windy Bee",
	Select = selectWindy,
	Range = 16,
})
return nil
