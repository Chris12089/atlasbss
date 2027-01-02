const Types = require("@s/types")
const State = require("@s/state")

const Config = require("@s/core/config")
const StateConfig = Config.State

const Items = require("@s/integrations/dashboard/menu").Items
const CheckValue = require("@s/integrations/dashboard/check_value")
const CanEnable = require("@s/library/can_enable_switch")
const Import = require("@s/features/config/files").Import

const running: { [thread]: Types.DashboardResult? } = setmetatable({}, { __mode = "k" })
const notify = assert(State.Notify)

-- Notifications are also the result of a command
State.Notify = function(title: string, description: string, options: Types.NotificationOptions?)
	const result = running[coroutine.running()]
	if result then
		const kind = if options then options.Type else nil
		result.status = if kind == "warning" or kind == "error" then kind else "success"
		result.message = description
	end
	return notify(title, description, options)
end

const function fail(message: string): Types.DashboardResult
	return { status = "error", message = message }
end

const function run_action(action: () -> ()): Types.DashboardResult
	const thread = coroutine.running()
	const old_enabled, old_key = StateConfig.dashboard, StateConfig.dashboard_key

	const result = {
		status = "success",
		message = "",
	}

	running[thread] = result
	const ok, err = pcall(action)
	running[thread] = nil

	-- Loading a config could turn the dashboard off
	Config.Set("dashboard", old_enabled)
	Config.Set("dashboard_key", old_key)

	return if ok then result else fail(tostring(err))
end

const function set_setting(data: Types.DashboardCommandData): Types.DashboardResult
	const id = data.id
	const item = Items[id]

	if not item or item.Kind == "button" or item.Kind == "label" or item.Kind == "space" then
		return fail("This setting is not in the menu anymore")
	end

	const value = CheckValue(item, data.value)
	if value == nil then
		return fail(`This value does not work for {item.Title}`)
	end

	return run_action(function()
		if item.Kind == "switch" and value and not Config.Values[id] and not CanEnable(item.Title, item.Options) then
			return
		end

		if (item.Kind == "dropdown" or item.Kind == "textbox") and item.Options and item.Options.Clear then
			Config.RunAction(id, value)
		else
			Config.Set(id, value)
		end
	end)
end

const function set_settings(data: Types.DashboardCommandData): Types.DashboardResult
	const new_values = data.values
	if type(new_values) ~= "table" then
		return fail("There is nothing to load")
	end

	const config: { [string]: unknown } = table.clone(Config.Values) :: any
	local skipped = 0

	for id, new_value in new_values :: { [string]: unknown } do
		const item = Items[id]
		const value = if item then CheckValue(item, new_value) else nil

		if value ~= nil then
			config[id] = value
		else
			skipped += 1
		end
	end

	const result = run_action(function()
		const ok, err = Import(config)
		if not ok then
			error(err, 0)
		end
	end)

	if result.status == "success" and skipped > 0 then
		return { status = "warning", message = `Could not load {skipped} of the settings` }
	end

	return result
end

const function press_button(data: Types.DashboardCommandData): Types.DashboardResult
	const item = Items[data.id]
	if not item or item.Kind ~= "button" then
		return fail("This button is not in the menu anymore")
	end

	return run_action(function()
		Config.RunAction(data.id)
	end)
end

const Commands: { [string]: Types.DashboardCommand? } = {
	set_setting = set_setting,
	set_settings = set_settings,
	press_button = press_button,
}

return Commands
