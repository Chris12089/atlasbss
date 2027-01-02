const Types = require("@s/types")
const StateConfig = require("@s/core/config").State

const State = require("@s/state")
const Context = State.Context
const Anomaly = require("@s/listeners/state").Items.Anomaly

const Remotes = require("@s/remotes")
const Runes = Remotes.Runes
const RunesConfig = Remotes.RunesConfig
const HasCombo = Remotes.HasRuneCombo

const Movement = require("@s/movement")
const GetPath = require("@s/movement/pathfinding").GetPath

const CanPlay = require("@s/features/anomalies/can_play")
const FormatTime = require("@s/utils/format").FormatTime

const Services = require("@s/services")
const Player = Services.LocalPlayer
const WaitWhile = Services.WaitWhile

export type RuneAction = "Activate" | "Change"
export type RuneStatus = "ready" | "no_match" | "cooldown" | "busy" | "gone"

const STAND_DISTANCE = 4 --in front of the wall
const STAND_HEIGHT = 30
const PRESS_TIMEOUT = 5

const RETRY_TIME = 60
const MAX_RETRY_TIME = 1800

const failures: { [number]: number? } = {}
const retry_at: { [number]: number? } = {}

const params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude

const function get_cooldown(entry: Types.RuneEntry, now: number): number
	const last = entry.LastUsed
	return if last then math.max(last + (entry.Cooldown or RunesConfig.COOLDOWN) - now, 0) else 0
end

const function is_busy(rune: Types.Rune): boolean
	const entry = rune.Entry
	return not rune.Model or rune.Hold or rune.Sunk or entry.Busy or entry.Closed or false
end

const function matches_hive(rune: Types.Rune): boolean
	const model = rune.Model
	return model ~= nil and HasCombo(model)
end

const function get_status(rune: Types.Rune, now: number): RuneStatus
	const entry = rune.Entry
	if entry.Ends and entry.Ends <= now then
		return "gone"
	elseif get_cooldown(entry, now) > 0 then
		return "cooldown"
	elseif is_busy(rune) then
		return "busy"
	end
	return if matches_hive(rune) then "ready" else "no_match"
end

const function can_change_shape(entry: Types.RuneEntry, now: number): boolean
	const since = entry.SilentSince
	return StateConfig.runes_change_shape
		and RunesConfig.CHANGE_SHAPE_ENABLED
		and since ~= nil
		and now - since >= RunesConfig.CHANGE_SHAPE_SECONDS
end

const function GetInfo(rune: Types.Rune): (RuneStatus, string)
	const entry = rune.Entry
	const now = workspace:GetServerTimeNow()
	const status = get_status(rune, now)

	if status == "gone" then
		return status, "Gone"
	elseif status == "busy" then
		return status, "In use"
	elseif status == "cooldown" then
		const suffix = if matches_hive(rune) then "" else " (no hive match)"
		return status, `Sleeping, {FormatTime(get_cooldown(entry, now))}{suffix}`
	end

	const text = if status == "ready" then "Hive matches" else "No hive match"
	return status, if entry.Ends then `{text}, {FormatTime(entry.Ends - now)} left` else text
end

const function get_action(rune: Types.Rune): RuneAction?
	const entry = rune.Entry
	const now = workspace:GetServerTimeNow()
	const status = get_status(rune, now)

	if status == "ready" then
		const anomaly = RunesConfig.ANOMALIES[entry.Field or ""] :: Types.AnomalyName
		return if Anomaly[anomaly] then nil else "Activate"
	elseif status == "gone" or status == "busy" or not can_change_shape(entry, now) then
		return nil
	elseif status == "cooldown" and (is_busy(rune) or matches_hive(rune)) then
		return nil
	end

	return "Change"
end

const function Find(): (Types.Rune?, RuneAction?)
	const start_pos = State.Root.Position
	local best_ends, best_distance = math.huge, math.huge
	local best, best_action

	for id, rune in Runes do
		const entry = rune.Entry
		const field = entry.Field

		if
			not field
			or StateConfig.runes_fields_bl[field]
			or os.clock() < (retry_at[id] or 0)
			or not CanPlay(field)
		then
			continue
		end

		const action = get_action(rune)
		if not action then
			continue
		end

		const ends = entry.Ends or math.huge
		const distance = (entry.CFrame.Position - start_pos).Magnitude
		local better: boolean

		if action ~= best_action then
			better = not best_action or action == "Activate"
		elseif ends ~= best_ends then
			better = ends < best_ends
		else
			better = distance < best_distance
		end

		if better then
			best, best_action, best_ends, best_distance = rune, action, ends, distance
		end
	end

	return best, best_action
end

const function move_to_rune(rune: Types.Rune, model: Model): boolean
	if not Movement.GummyLeave() then
		return false
	end

	const cframe = rune.Entry.CFrame
	const front = cframe.Position + cframe.ZVector * STAND_DISTANCE

	params.FilterDescendantsInstances = { State.Character, model }
	const hit = workspace:Raycast(front, Vector3.new(0, -STAND_HEIGHT, 0), params)
	const pos = if hit then hit.Position + Vector3.yAxis else front

	const start_pos = State.Root.Position
	local path

	if (start_pos - pos).Magnitude > 9 then
		--Pathfind resets the character if there is no path
		path = GetPath(start_pos, pos, StateConfig.cannon, StateConfig.jump_shortcuts)

		if not path then
			return false
		end
	end

	return Movement.Move(pos, "Rune", path, true)
end

const function press(rune: Types.Rune, action: RuneAction): boolean
	const model = rune.Model
	if not model or not move_to_rune(rune, model) then
		return false
	end

	if rune.Model ~= model or get_action(rune) ~= action then
		return false
	end

	Remotes.Button("Runes", nil, Player, model)

	return WaitWhile(function()
		return not Context.Cancelled and get_action(rune) == action
	end, PRESS_TIMEOUT)
end

const function Use(rune: Types.Rune, action: RuneAction): boolean
	const id = rune.ID
	const used = press(rune, action)

	if used then
		failures[id] = nil
		retry_at[id] = nil
	elseif not Context.Cancelled then
		const times = failures[id] or 0
		failures[id] = times + 1
		retry_at[id] = os.clock() + math.min(RETRY_TIME * 2 ^ times, MAX_RETRY_TIME)
	end

	return used
end

return {
	GetInfo = GetInfo,
	Find = Find,
	Use = Use,
}
