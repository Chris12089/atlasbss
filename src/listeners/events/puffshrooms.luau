const State = require("@s/state")
const Context = State.Context

const StateConfig = require("@s/core/config").State
const Listeners = require("@s/core/listeners")
const FindField = require("@s/movement/field").Find

const Manager = require("@s/core/manager")
const EnabledTasks = Manager.EnabledTasks

const Puffshrooms = require("@s/features/puffshrooms")
const Rarities = Puffshrooms.Rarities

const Items = require("@s/listeners/state").Items
const Bucket = Items.Puffshroom

const function get_time_label(gui: Instance): TextLabel?
	for _, row in gui:GetChildren() do
		if row.Name ~= "BarRow" then
			continue
		end

		const bar = row:WaitForChild("Bar", 2)
		const fill = if bar then bar:WaitForChild("FillBar", 2) else nil
		const label = if bar then bar:WaitForChild("NumberLabel", 2) else nil

		if
			fill
			and label
			and fill:IsA("Frame")
			and label:IsA("TextLabel")
			and fill.BackgroundColor3 == Color3.fromRGB(157, 114, 73)
		then
			return label
		end
	end

	return nil
end

const function added(instance: Instance)
	const stem = instance:WaitForChild("Puffball Stem", 2)
	if not stem or not stem:IsA("BasePart") then
		return
	end

	const top = instance:WaitForChild("Puffball Top", 2)
	const attachment = if top then top:WaitForChild("Attachment", 2) else nil
	const gui = if attachment then attachment:WaitForChild("Gui", 2) else nil
	const name_row = if gui then gui:WaitForChild("NameRow", 2) else nil
	const name_label = if name_row then name_row:WaitForChild("TextLabel", 2) else nil

	if not gui or not name_label or not name_label:IsA("TextLabel") then
		return
	end

	const time_label = get_time_label(gui)
	if not time_label then
		return
	end

	const pos = stem.Position
	const field = FindField(pos)

	if not field or not instance.Parent or not Listeners.Get("puffshrooms1") then
		return
	end

	const rarity_name = string.match(instance.Name, "Model(%a+)") or "Common"
	const rarity = Rarities[rarity_name] or 1

	const data = {
		Rarity = rarity,
		RarityName = rarity_name,
		Level = tonumber(string.match(name_label.Text, "Lvl (%d+)")) or 1,
		TimeLabel = time_label,

		Pos = pos,
		Field = field,
	}

	Bucket[instance] = data
	EnabledTasks.puffshrooms = true

	const t1 = State.Task1
	if Items.PuffshroomLooting or not t1 then
		return
	end

	const current = Items.PuffshroomCurrent
	const current_data = if current then Bucket[current] else nil
	const prio = Manager.Priorities.puffshrooms

	if
		(
			t1.Name ~= "puffshrooms" and prio and prio < t1.Priority
			or t1.Name == "puffshrooms" and current_data and rarity > current_data.Rarity
		) and Puffshrooms.IsAllowed(data)
	then
		Items.PuffshroomCurrent = nil
		Context.Cancelled = true
	end
end

const function removed(instance: Instance)
	Bucket[instance] = nil
end

return function()
	const enabled = StateConfig.puffs_enabled or StateConfig.quest_enabled and StateConfig.quest_puffs

	if enabled and not Listeners.Get("puffshrooms1") then
		const happenings = workspace:FindFirstChild("Happenings")
		const puffs = if happenings then happenings:FindFirstChild("Puffshrooms") else nil

		if puffs then
			Listeners.Add("puffshrooms1", puffs.ChildAdded:Connect(added))
			Listeners.Add("puffshrooms2", puffs.ChildRemoved:Connect(removed))

			for _, instance in puffs:GetChildren() do
				task.spawn(added, instance)
			end
		end
	elseif not enabled then
		Listeners.Disconnect("puffshrooms1")
		Listeners.Disconnect("puffshrooms2")

		table.clear(Bucket)
		table.clear(Items.PuffshroomSpore)
	end

	Items.PuffshroomCurrent = nil
	Items.PuffshroomLooting = nil
	Manager.Cancel("puffshrooms", enabled, State.Task1, "Cancelled", true)
end
