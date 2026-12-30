const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")

const Config = require("@s/core/config")
const StateConfig = Config.State

const Remotes = require("@s/remotes")
const Beequips = require("@s/features/beequips")
const WaitWhile = require("@s/services").WaitWhile

const CHECK_TIME = 2
--deleting is permanent, so there is time to undo a wrong setting
const UNDO_TIME = 15
const RETRY_TIME = 300
const MAX_NAMES = 6

local next_check = 0
const found_at: { [string]: number? } = {}
const retry_at: { [string]: number? } = {}
const warnings: { () -> () } = {}

const function get_name(file: Types.BeequipFile): string
	return `{Beequips.GetStars(file.Q or 0)} star {file.T}`
end

const function dismiss_warnings()
	for _, dismiss in warnings do
		dismiss()
	end
	table.clear(warnings)
end

--- For example "2x 1 star Thimble, 1x 0 star Beret"
const function describe(files: { Types.BeequipFile }): string
	const counts: { [string]: number } = {}
	const names: { string } = {}

	for _, file in files do
		const name = get_name(file)
		if not counts[name] then
			table.insert(names, name)
		end
		counts[name] = (counts[name] or 0) + 1
	end
	table.sort(names)

	const parts: { string } = {}
	local hidden = 0

	for i, name in names do
		if i <= MAX_NAMES then
			table.insert(parts, `{counts[name]}x {name}`)
		else
			hidden += counts[name]
		end
	end

	if hidden > 0 then
		table.insert(parts, `{hidden} more`)
	end
	return table.concat(parts, ", ")
end

const function warn_deleting(files: { Types.BeequipFile })
	const text = describe(files)
	const title = `Deleting {#files} beequip{if #files == 1 then "" else "s"}`

	const console = assert(State.Console)
	console.Warn(title, "in", UNDO_TIME, "seconds:", text)

	const notify = assert(State.Notify)
	const dismiss = notify(title, text, {
		Type = "warning",
		Duration = UNDO_TIME,
		Actions = {
			{
				Text = "Stop",
				Callback = function()
					Config.Set("bq_del", false)
				end,
			},
		},
	})
	table.insert(warnings, dismiss)
end

Manager.Add("beequips", function(context)
	const now = os.clock()
	if now < next_check then
		return true
	end
	next_check = now + CHECK_TIME

	const deletable = Beequips.GetDeletable(Remotes.Cache())
	for tag in found_at do
		if not deletable[tag] then
			found_at[tag] = nil
		end
	end

	const new: { Types.BeequipFile } = {}
	local tag: string?

	for id, file in deletable do
		if not found_at[id] then
			found_at[id] = now
			table.insert(new, file)
		elseif now - assert(found_at[id]) >= UNDO_TIME and now >= (retry_at[id] or 0) then
			tag = id
		end
	end

	if #new > 0 then
		warn_deleting(new)
	elseif not next(deletable) then
		dismiss_warnings()
	end

	if not tag then
		return true
	end

	const file = deletable[tag]
	const name = get_name(file)
	const console = assert(State.Console)

	Remotes.Event.BeequipEvent("Discard", { BeequipIDs = table.clone(assert(file.IDs)) })

	const deleted = WaitWhile(function()
		return not context.Cancelled and Beequips.GetDeletable(Remotes.Cache())[tag] ~= nil
	end, 5)

	if context.Cancelled then
		return false
	elseif deleted then
		console.Log("Deleted", name)
	else
		retry_at[tag] = os.clock() + RETRY_TIME
		console.Warn("Failed to delete", name)
	end
	return true
end, nil, { "Passive" })

const function refresh()
	dismiss_warnings()
	table.clear(found_at)
	table.clear(retry_at)
	Manager.EnabledTasks.beequips = StateConfig.bq_del or nil
end

refresh()
Config.OnChange("bq_del", refresh)
return nil
