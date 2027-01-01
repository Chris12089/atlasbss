const Types = require("@s/types")
const State = require("@s/state")
const HttpService = require("@s/services").HttpService

export type ConfigValue = boolean | number | string | { [string]: boolean? }
export type ActionCallback = (new: ConfigValue?, old: ConfigValue?, loaded: boolean?) -> ()

export type ConfigEvents = {
	Update: ((value: ConfigValue) -> ())?,
	Listeners: { (value: ConfigValue) -> ()? },
	DropdownClose: (() -> ())?,
	GetText: (() -> string)?, --for labels
}

const StateConfig: { [string]: ConfigValue? } = {}
const Defaults: { [string]: ConfigValue? } = {}
const Sliders: { [string]: Types.SchemaSlider? } = {}
const Actions: { [string]: ActionCallback? } = {}
const Events: { [string]: ConfigEvents? } = {}

const PRIVATE_FIELDS: { [string]: boolean? } = {
	private_server_link = true,
	webhook_url = true,
	webhook_graph_url = true,
	webhook_disconnect_id = true,
	dashboard_key = true,
	stacker_discard = true,
	discard_stickers = true,
}

const function IsPrivate(id: string): boolean
	return PRIVATE_FIELDS[id] == true
end

const function values_equal(a: ConfigValue?, b: ConfigValue?): boolean
	if a == b then
		return true
	end

	if type(a) ~= "table" or type(b) ~= "table" then
		return false
	end

	for key, value in a do
		if b[key] ~= value then
			return false
		end
	end

	for key in b do
		if a[key] == nil then
			return false
		end
	end
	return true
end

const function GetSliderValue(value: number, min: number, max: number, step: number?): number
	const clamped = math.clamp(value, min, max)
	const rounded = if step then math.floor(clamped / step + 0.5) * step else math.floor(clamped)
	return math.clamp(rounded, min, max)
end

const function GenerateDefaults(schema: Types.Schema)
	for _, tab in schema do
		const folders: { Types.SchemaFolder } = {}

		for _, child in tab.Children do
			if child.Kind == "navbar" then
				for _, folder in child.Children do
					table.insert(folders, folder)
				end
			else
				table.insert(folders, child)
			end
		end

		for _, folder in folders do
			if not folder.Children then
				continue
			end

			for _, item in folder.Children do
				local id: string
				local default: ConfigValue?

				if item.Kind == "slider" then
					id = item.ID
					Sliders[id] = item

					const val = item.Default or item.Min
					const step = if item.Options then item.Options.Step else nil
					default = GetSliderValue(val, item.Min, item.Max, step)
				elseif item.Kind == "dropdown" then
					id = item.ID
					default = item.Default

					if default == nil and item.Options and (item.Options.Multiple or item.Options.Blacklist) then
						default = {}
					end
				elseif item.Kind == "switch" or item.Kind == "textbox" or item.Kind == "colorpicker" then
					id = item.ID
					default = item.Default
				else
					continue
				end

				if default ~= nil then
					assert(Defaults[id] == nil, `Duplicate ID: {id}`)
					StateConfig[id] = default
					Defaults[id] = default
				end
			end
		end
	end
end

const function Export(include_private: boolean?): string
	const config = {}

	for id, default in Defaults do
		const current = StateConfig[id]

		if (include_private or not IsPrivate(id)) and not values_equal(current, default) then
			config[id] = current
		end
	end

	return HttpService:JSONEncode(config)
end

const function WriteConfig(name: string, contents: string?): (boolean, string?)
	const ok, err = pcall(function()
		-- stylua: ignore
		if not isfolder("atlas") then makefolder("atlas") end
		writefile(`atlas/{name}.json`, contents or Export(true))
	end)

	return ok, if ok then nil else tostring(err)
end

local pending_save: thread?
local changed = false

const function SaveConfig(now: boolean?, force: boolean?): (boolean, string?)
	if pending_save then
		task.cancel(pending_save)
		pending_save = nil
	end

	if now then
		-- stylua: ignore start
		changed = changed or force == true
		if not changed then return true, nil end

		const ok, err = WriteConfig(State.ActiveConfig)
		if not ok then return false, err end
		changed = false
	else
		changed = true
		pending_save = task.delay(1, function()
			pending_save = nil
			const ok, err = SaveConfig(true)

			if not ok and err then
				const notify = State.Notify
				if notify then
					notify("Failed to save config", err, { Type = "error" })
				else
					warn(`Failed to save config: {err}`)
				end
			end
		end)
	end

	return true, nil
end

const function run_action(id: string, value: ConfigValue?, old: ConfigValue?, loaded: boolean?)
	-- stylua: ignore start
	const action = Actions[id]
	if not action then return end
	-- stylua: ignore end

	const ok, err = pcall(action, value, old, loaded)

	if not ok then
		const notify = State.Notify
		if notify then
			notify(`Action Failed: {id}`, tostring(err), { Type = "error" })
		else
			warn(`Config action failed for {id}: {err}`)
		end
	end
end

const function RunAction(id: string, value: ConfigValue?, old: ConfigValue?)
	run_action(id, value, old)
end

--- For values that came from loading a config instead of changing in ui
const function RunLoadedAction(id: string, value: ConfigValue?, old: ConfigValue?)
	run_action(id, value, old, true)
end

local on_any_change: ((id: string) -> ())?

--- `silent = true` skips calling the action and automatic save but still updates the UI.
const function Set(id: string, value: ConfigValue, silent: boolean?): boolean
	const old = StateConfig[id]
	if values_equal(old, value) then
		return false
	end

	StateConfig[id] = value
	const events_map = Events[id]

	if events_map then
		-- stylua: ignore start
		const update = events_map.Update
		if update then update(value) end
		-- stylua: ignore end

		for _, listener in events_map.Listeners do
			listener(value)
		end
	end

	if on_any_change then
		on_any_change(id)
	end

	if not silent then
		RunAction(id, value, old)

		if Defaults[id] ~= nil then
			SaveConfig()
		end
	end
	return true
end

const function GetUpdateEvent(id: string): ((value: ConfigValue) -> ())?
	const events_map = Events[id]
	return events_map and events_map.Update
end

const function GetEvents(id: string): ConfigEvents
	local events_map = Events[id]
	if events_map then
		return events_map
	else
		const new: ConfigEvents = { Listeners = {} }
		Events[id] = new
		return new
	end
end

const function BindUpdate(instance: Instance, id: string, update: (ConfigValue) -> ())
	const events = GetEvents(id)
	events.Update = update

	instance.Destroying:Once(function()
		events.Update = nil
	end)
end

const function OnChange(id: string, fn: ActionCallback)
	Actions[id] = fn
end

const function HasAction(id: string): boolean
	return Actions[id] ~= nil
end

--- Calls `fn` with the ID of every setting that changes, including changes from loading a config.
const function OnAnyChange(fn: (id: string) -> ())
	on_any_change = fn
end

const function Subscribe(id: string, fn: (value: ConfigValue) -> ())
	const listeners = GetEvents(id).Listeners
	table.insert(listeners, fn)

	return function()
		const index = table.find(listeners, fn)
		if index then
			table.remove(listeners, index)
		end
	end
end

return {
	State = StateConfig :: Types.StateConfig,
	Values = StateConfig,
	Defaults = Defaults,
	Sliders = Sliders,
	Events = Events,

	IsPrivate = IsPrivate,
	GenerateDefaults = GenerateDefaults,
	GetSliderValue = GetSliderValue,
	SaveConfig = SaveConfig,
	WriteConfig = WriteConfig,
	Export = Export,

	RunAction = RunAction,
	RunLoadedAction = RunLoadedAction,
	Set = Set,

	GetUpdateEvent = GetUpdateEvent,
	GetEvents = GetEvents,
	BindUpdate = BindUpdate,
	OnChange = OnChange,
	HasAction = HasAction,
	OnAnyChange = OnAnyChange,
	Subscribe = Subscribe,
}
