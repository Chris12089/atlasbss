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

local next_check = 0
const found_at: { [string]: number? } = {}
const retry_at: { [string]: number? } = {}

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

	local waiting = 0
	local tag: string?

	for id in deletable do
		if not found_at[id] then
			found_at[id] = now
			waiting += 1
		elseif now - assert(found_at[id]) >= UNDO_TIME and now >= (retry_at[id] or 0) then
			tag = id
		end
	end

	const console = assert(State.Console)
	if waiting > 0 then
		console.Warn("Deleting", waiting, "beequips in", UNDO_TIME, "seconds")
	end

	if not tag then
		return true
	end

	const file = deletable[tag]
	const name = `{Beequips.GetStars(file.Q or 0)} star {file.T}`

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
	table.clear(found_at)
	table.clear(retry_at)
	Manager.EnabledTasks.beequips = StateConfig.bq_del or nil
end

refresh()
Config.OnChange("bq_del", refresh)
return nil
