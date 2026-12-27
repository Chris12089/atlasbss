const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const State = require("@s/state")
const Field = require("@s/movement/field")
const Movement = require("@s/movement")
const Farm = require("@s/tasks").Farm
const Puffs = require("@s/features/puffshrooms")
const Quests = require("@s/features/quests")
const Remotes = require("@s/remotes")

const observations: { [Model]: number? } = {}
const DURATION = 300
local next_scan = 0
local current: Model?

const function attribute(instance: Instance, name: string): unknown
	const value = instance:GetAttribute(name)
	if value ~= nil then
		return value
	end
	const child = instance:FindFirstChild(name)
	if child and child:IsA("ValueBase") then
		return (child :: any).Value
	end
	return nil
end

const function read(model: Model, now: number): Puffs.Puff?
	const stem = model:FindFirstChild("Puffball Stem")
	if not stem or not stem:IsA("BasePart") then
		return nil
	end
	const field = Field.Find(stem.Position)
	if not field then
		return nil
	end
	local level = Puffs.Number(attribute(model, "Level")) or Puffs.Number(attribute(model, "Lvl"))
	local rarity = Puffs.Rarity(model.Name)
	local remaining = Puffs.Number(attribute(model, "TimeLeft")) or Puffs.Number(attribute(model, "RemainingTime"))
	const end_time = Puffs.Number(attribute(model, "EndTime"))
		or Puffs.Number(attribute(model, "ExpireTime"))
		or Puffs.Number(attribute(model, "Expiration"))
	if end_time then
		remaining = end_time - workspace:GetServerTimeNow()
	end
	const spawn = Puffs.Number(attribute(model, "SpawnTime"))
	if not remaining and spawn then
		remaining = DURATION - (workspace:GetServerTimeNow() - spawn)
	end
	for _, descendant in model:GetDescendants() do
		if descendant:IsA("TextLabel") then
			const text = descendant.Text
			if not level then
				level = Puffs.Level(text)
			end
			if not rarity then
				rarity = Puffs.Rarity(text)
			end
			if
				not remaining
				and (
					descendant.Name:lower():find("time", 1, true)
					or descendant.Parent and descendant.Parent.Name:lower():find("time", 1, true)
					or text:lower():find("time", 1, true)
				)
			then
				remaining = Puffs.Time(text)
			end
		end
	end
	if not remaining then
		const observed = observations[model] or now
		observations[model] = observed
		remaining = DURATION - (now - observed)
	end
	return {
		Model = model,
		Field = field,
		Position = stem.Position,
		Rarity = rarity,
		Level = level,
		Remaining = remaining,
	}
end

const function blessing(): number
	const tile = Remotes.GetBuffTile("Puffshroom Blessing")
	if
		not tile
		or type(tile.TimerStart) ~= "number"
		or type(tile.TimerDur) ~= "number"
		or tile.TimerStart + tile.TimerDur <= workspace:GetServerTimeNow()
	then
		return 0
	end
	return if type(tile.Combo) == "number" then tile.Combo else 0
end

const function scan(): { Puffs.Puff }
	const result = {}
	const happenings = workspace:FindFirstChild("Happenings")
	const folder = if happenings then happenings:FindFirstChild("Puffshrooms") else nil
	if not folder then
		return result
	end
	const present: { [Model]: boolean? } = {}
	for _, model in folder:GetChildren() do
		if not model:IsA("Model") then
			continue
		end
		present[model] = true
		const puff = read(model, os.clock())
		if puff then
			table.insert(result, puff)
		end
	end
	for model in observations do
		if not present[model] then
			observations[model] = nil
		end
	end
	if current and not present[current] then
		current = nil
	end
	return result
end

Manager.Add("puffshrooms", function(context)
	const quests = if Config.State.quest_enabled and Config.State.quest_puffs then Quests.State.Puffshrooms else nil
	if not Config.State.puffs_enabled and not (quests and #quests > 0) then
		return true
	end
	if current and not current.Parent then
		current = nil
	end
	const now = os.clock()
	if
		current
		and now < next_scan
		and not (
			Config.State.puffs_enabled
			and Config.State.puffs_maintain
			and blessing() >= 100
			and not (quests and #quests > 0)
		)
	then
		const puff = read(current, now)
		if
			puff
			and (
				Config.State.puffs_enabled and Puffs.GlobalMatch(Config.State, puff)
				or quests and Puffs.QuestMatch(puff, quests)
			)
		then
			Field.Set(puff.Field, true)
			Farm({ Origin = puff.Position, Range = 25, IgnoreHeight = true })
			return false
		end
	end
	next_scan = now + 1
	const puff = Puffs.Select(Config.State, scan(), quests, State.Root.Position, blessing())
	if not puff or not puff.Model then
		current = nil
		return true
	end
	current = puff.Model
	Field.Set(puff.Field, true)
	if Field.Find(State.Root.Position) ~= puff.Field then
		if not Movement.Move(puff.Position, puff.Field) then
			return false
		end
	end
	const console = State.Console
	if console then
		console.Status(true, "Farming Puffshroom in", puff.Field)
	end
	Farm({ Origin = puff.Position, Range = 25, IgnoreHeight = true })
	return false
end)

const function refresh()
	next_scan = 0
	current = nil
	const enabled = Config.State.puffs_enabled or (Config.State.quest_enabled and Config.State.quest_puffs)
	Manager.Cancel("puffshrooms", enabled, State.Task1, "Cancelled", true)
end

refresh()
for _, key in
	{
		"puffs_enabled",
		"puffs_maintain",
		"puffs_min_lvl",
		"puffs_max_lvl",
		"puffs_min_time",
		"puffs_min_rarity",
		"puffs_fields_bl",
		"puffs_priority_fields",
		"quest_enabled",
		"quest_puffs",
	}
do
	Config.OnChange(key, refresh)
end
return nil
