const Types = require("@s/types")
const Config = require("@s/core/config")
const EggTypes = require("@s/services").ReplicatedStorage.EggTypes

const Remotes = require("@s/remotes")
const GameTypes = Remotes.MemoryMatchGameTypes
const StickerTypes = Remotes.StickerTypes

const ShowIf = require("@s/library/show_if")
const Utils = require("@s/library/utils")
const CreateModal = require("@s/library/elements/modal")
const CreateFolder = require("@s/library/elements/folder")
const CreateLabel = require("@s/library/elements/label")
const CreateSlider = require("@s/library/elements/slider")
const CreateSwitch = require("@s/library/elements/switch")

const map = {
	Basic = "Memory Match",
	BadgeGuild = "Mega Memory Match",
	Night = "Night Memory Match",
	["35Zone"] = "Extreme Memory Match",
	Winter = "Winter Memory Match",
}

const order = {
	"Basic",
	"BadgeGuild",
	"Night",
	"35Zone",
	"Winter",
}

type ItemEntry = {
	Switch: GuiObject,
	Slider: GuiObject?,
	SearchName: string,
	Enabled: boolean,
}

const modal_instances: { [string]: Frame? } = {}

return function(library: Types.UI, mode: ("blacklist" | "rare")?)
	const active_mode = mode or "blacklist"
	const is_rare = active_mode == "rare"

	const existing = modal_instances[active_mode]
	if existing then
		existing:Destroy()
		modal_instances[active_mode] = nil
		return
	end

	const title = if is_rare then "Memory Match Rare Hunt" else "Memory Match Items Blacklist"
	const modal = CreateModal(library.Screen, library.Main, title)
	modal_instances[active_mode] = modal.Instance

	const box = modal.Box
	const search = box.TextBox
	search.LayoutOrder = -1

	if is_rare then
		const note = CreateLabel(box, "Higher priority is hunted first.")
		note.LayoutOrder = 0
	end

	const all_entries: { ItemEntry } = {}
	const unsubscribes: { () -> () } = {}
	local query = ""

	const function matches_query(entry: ItemEntry): boolean
		return string.find(entry.SearchName, query, 1, true) ~= nil
	end

	for name: string, data: typeof(GameTypes.Basic) in GameTypes do
		const display_name = map[name]
		if not display_name then
			continue
		end

		--idk how to format this 😭
		const folder = CreateFolder(
			nil,
			display_name,
			box,
			nil,
			if name == "Basic"
				then {
					Enabled = true,
				}
				else nil
		)

		const folder_box = folder.Box
		folder.Instance.BackgroundColor3 = Utils.ModalTabsBackColor
		folder.Instance.LayoutOrder = table.find(order, name) or 10

		const id = if is_rare then `memorymatch_rare_{name}` else `memorymatch_bl_{name}`
		const saved = Config.Values[id]
		const max_prio = math.max(#data.Pool, 1)

		const switch_updates: { [string]: ((Types.ConfigValue) -> ())? } = {}
		const slider_updates: { [string]: ((Types.ConfigValue) -> ())? } = {}
		const item_entries: { [string]: ItemEntry } = {}
		const item_prios: { [string]: number } = {}

		for _, pool in data.Pool do
			const item_name = pool.Name
			const item_id = `{id}_{item_name}`
			const saved_val = if type(saved) == "table" then saved[item_name] else nil
			const initial_prio = if is_rare and type(saved_val) == "number"
				then math.clamp(math.floor(saved_val), 1, max_prio)
				else 1
			const enabled = if is_rare then type(saved_val) == "number" else saved_val == true

			item_prios[item_name] = initial_prio

			const entry: ItemEntry = {
				Switch = nil :: any,
				Slider = nil,
				SearchName = string.lower(pool.Prize.Type) .. string.lower(name),
				Enabled = enabled,
			}

			const switch = CreateSwitch(folder_box, item_name, item_id, enabled, function(_id, value)
				const config = Config.Values[id]
				assert(type(config) == "table")

				const updated = table.clone(config)
				if is_rare then
					updated[item_name] = if value then item_prios[item_name] else nil
				else
					updated[item_name] = if value then true else nil
				end

				entry.Enabled = value == true
				Config.Set(id, updated)

				const slider = entry.Slider
				if slider then
					ShowIf.SetVisible(slider, entry.Enabled and matches_query(entry), true)
				end
			end)

			entry.Switch = switch

			const cat = pool.Prize.Category
			const sticker_type = if cat == "Sticker" then StickerTypes[pool.Prize.Type :: any] else nil
			const egg_decal = if cat == "Eggs" then EggTypes:FindFirstChild(pool.Prize.Type .. "Icon") else nil

			const image = if sticker_type
				then sticker_type.Image
				elseif egg_decal and egg_decal:IsA("Decal") then egg_decal.Texture
				else nil

			if image then
				const icon = Instance.new("ImageLabel")
				icon.BackgroundTransparency = 1
				icon.Image = image
				icon.Position = UDim2.fromOffset(25, 0)
				icon.Size = UDim2.fromOffset(20, 20)
				icon.Parent = switch

				const label = switch.TextButton.TextLabel
				label.Position = UDim2.fromOffset(50, 0)
			end

			if is_rare then
				const prio_id = `{item_id}_prio`
				const slider = CreateSlider(
					folder_box,
					"Priority",
					prio_id,
					1,
					max_prio,
					initial_prio,
					function(_, value)
						item_prios[item_name] = value

						if entry.Enabled then
							const config = Config.Values[id]
							assert(type(config) == "table")

							const updated = table.clone(config)
							updated[item_name] = value
							Config.Set(id, updated)
						end
					end,
					{ Indent = true, Scale = true }
				)

				ShowIf.SetVisible(slider, enabled, false)
				entry.Slider = slider
				slider_updates[item_name] = Config.GetUpdateEvent(prio_id)
			end

			item_entries[item_name] = entry
			table.insert(all_entries, entry)
			switch_updates[item_name] = Config.GetUpdateEvent(item_id)
		end

		const unsubscribe = Config.Subscribe(id, function(value)
			if type(value) ~= "table" then
				return
			end

			for item_name, entry in item_entries do
				const raw = value[item_name]
				const enabled = if is_rare then type(raw) == "number" else raw == true
				entry.Enabled = enabled

				const switch_update = switch_updates[item_name]
				if switch_update then
					switch_update(enabled)
				end

				if is_rare then
					if type(raw) == "number" then
						const prio = math.clamp(math.floor(raw), 1, max_prio)
						item_prios[item_name] = prio

						const slider_update = slider_updates[item_name]
						if slider_update then
							slider_update(prio)
						end
					end

					const slider = entry.Slider
					if slider then
						ShowIf.SetVisible(slider, enabled and matches_query(entry), false)
					end
				end
			end
		end)

		table.insert(unsubscribes, unsubscribe)
	end

	search:GetPropertyChangedSignal("Text"):Connect(function()
		query = string.lower(search.Text)

		for _, entry in all_entries do
			const visible = matches_query(entry)
			ShowIf.SetVisible(entry.Switch, visible, false)

			const slider = entry.Slider
			if slider then
				ShowIf.SetVisible(slider, visible and entry.Enabled, false)
			end
		end
	end)

	modal.Instance.Destroying:Once(function()
		modal_instances[active_mode] = nil
		for _, unsubscribe in unsubscribes do
			unsubscribe()
		end
	end)
end
