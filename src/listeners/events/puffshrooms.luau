const State = require("@s/state")
const Context = State.Context

const StateConfig = require("@s/core/config").State
const Listeners = require("@s/core/listeners")
const FindField = require("@s/movement/field").Find

const Manager = require("@s/core/manager")
const EnabledTasks = Manager.EnabledTasks

const Items = require("@s/listeners/state").Items
const Puffshrooms = Items.Puffshroom

const RARITIES: { read [string]: number? } = {
	PuffballMushroomModelCommon = 1,
	PuffballMushroomModelRare = 2,
	PuffballMushroomModelEpic = 3,
	PuffballMushroomModelLegendary = 4,
	PuffballMushroomModelMythic = 5,
}

const RARITY_NAMES: { read string } = {
	"Common",
	"Rare",
	"Epic",
	"Legendary",
	"Mythic",
}

const HUNT_RARITIES: { read [string]: number? } = {
	Rare = 2,
	Epic = 3,
	Legendary = 4,
	Mythic = 5,
}

const function get_gui(instance: Instance): Instance?
	const top = instance:FindFirstChild("Puffball Top")
	const attach = if top then top:FindFirstChild("Attachment") else nil
	return if attach then attach:FindFirstChild("Gui") else nil
end

const function find_gui_info(instance: Instance): (number, TextLabel?)
	const root = get_gui(instance) or instance

	local level = 1
	local time_label: TextLabel?

	for _, child in root:GetDescendants() do
		if not child:IsA("TextLabel") then
			continue
		end

		const text = child.Text

		const lvl = string.match(text, "Lvl%s*(%d+)")
		if lvl then
			level = tonumber(lvl) or level
		end

		const is_time = string.match(text, "^%d+:%d+$")
			or string.match(text, "^%d+s$")
			or string.find(child.Name, "Time", 1, true)

		if not time_label and is_time then
			time_label = child
		end
	end

	return level, time_label
end

const function should_interrupt(rarity: number): boolean
	const t1 = State.Task1
	if not t1 then
		return false
	end

	const prio = Manager.Priorities.puffshrooms
	if t1.Name ~= "puffshrooms" then
		return prio ~= nil and prio < t1.Priority
	end

	const current_prio = Items.PuffshroomCurrentPrio
	const hunt_rarity = HUNT_RARITIES[StateConfig.puffs_hunt_rarity] or 3

	return current_prio ~= nil and rarity >= hunt_rarity and 4 + rarity > current_prio
end

const function added(instance: Instance)
	const rarity = RARITIES[instance.Name]
	if not rarity then
		return
	end

	const stem = instance:WaitForChild("Puffball Stem", 2)
	if not stem or not stem:IsA("BasePart") or not instance.Parent or not State.Active then
		return
	end

	const pos = stem.Position
	const field = FindField(pos)
	if not field then
		return
	end

	local level, time_label = find_gui_info(instance)
	if not time_label then
		task.wait()

		if not instance.Parent or not State.Active then
			return
		end

		level, time_label = find_gui_info(instance)
	end

	Puffshrooms[instance] = {
		Pos = pos,
		Field = field,

		Rarity = rarity,
		RarityName = RARITY_NAMES[rarity],
		Level = level,

		TimeLabel = time_label,
	}

	EnabledTasks.puffshrooms = true

	if should_interrupt(rarity) then
		Items.PuffshroomCurrentPrio = nil
		Context.Cancelled = true
	end
end

const function removed(instance: Instance)
	Puffshrooms[instance] = nil
end

return function()
	const enabled = StateConfig.puffs_enabled or StateConfig.quest_enabled and StateConfig.quest_puffs

	if enabled and not Listeners.Get("puffs1") then
		const happenings = workspace:FindFirstChild("Happenings")
		const puffs = if happenings then happenings:FindFirstChild("Puffshrooms") else nil

		if puffs then
			Listeners.Add("puffs1", puffs.ChildAdded:Connect(added))
			Listeners.Add("puffs2", puffs.ChildRemoved:Connect(removed))

			for _, instance in puffs:GetChildren() do
				task.spawn(added, instance)
			end
		end
	elseif not enabled then
		table.clear(Puffshrooms)
		EnabledTasks.puffshrooms = nil
		Items.PuffshroomCurrentPrio = nil

		Listeners.Disconnect("puffs1")
		Listeners.Disconnect("puffs2")
	end

	const t1 = State.Task1
	Manager.Cancel("puffshrooms", EnabledTasks.puffshrooms, t1, "Cancelled")

	if not enabled and t1 and t1.Name == "puffshrooms" then
		Context.Cancelled = true
	end
end
