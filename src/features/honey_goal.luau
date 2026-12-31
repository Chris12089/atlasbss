const Config = require("@s/core/config")
const Format = require("@s/utils/format")
const Session = require("@s/features/session").State

const scales: { [string]: number? } = {
	[""] = 1,
	k = 1e3,
	m = 1e6,
	b = 1e9,
	t = 1e12,
	qd = 1e15,
	qn = 1e18,
	sx = 1e21,
	sp = 1e24,
	o = 1e27,
	n = 1e30,
}

const function target(value: string): number?
	const digits, suffix = string.match(string.lower(value), "^%s*(%d+%.?%d*)%s*(%a*)%s*$")
	if not digits or not suffix then
		return nil
	end
	const amount = tonumber(digits)
	const scale = scales[suffix]
	if not amount or not scale then
		return nil
	end
	const goal = amount * scale
	return if goal >= 1 and goal < 1e33 then goal else nil
end

const function format_eta(seconds: number): string
	const days = seconds // 86400
	const hours = seconds // 3600 % 24
	const minutes = seconds // 60 % 60
	const remaining = seconds % 60
	if days > 0 then
		return `{days}d {hours}h {minutes}m {remaining}s`
	elseif hours > 0 then
		return `{hours}h {minutes}m {remaining}s`
	elseif minutes > 0 then
		return `{minutes}m {remaining}s`
	end
	return `{remaining}s`
end

return function(balance: number, elapsed: number)
	const status = Config.GetUpdateEvent("goal_status")
	const fill = Config.GetUpdateEvent("goal_fill")
	const eta = Config.GetUpdateEvent("goal_eta")
	if not status or not fill or not eta then
		return
	end

	const input = Config.Values.honey_target
	const goal = if type(input) == "string" then target(input) else nil
	if not goal then
		status(if input == "" then "Enter a target, e.g. 1.5T" else "Invalid target, try 1.5T")
		fill(0)
		eta("")
		return
	end

	const fraction = math.clamp(balance / goal, 0, 1)
	fill(fraction)
	status(`{Format.FormatNum(balance)} / {Format.FormatNum(goal)} ({math.floor(fraction * 100)}%)`)
	if balance >= goal then
		eta("Goal reached!")
	elseif Session.Honey <= 0 or elapsed < 1 then
		eta("ETA: waiting for earnings")
	else
		const seconds = math.ceil((goal - balance) / Session.Honey * elapsed)
		eta(if seconds > 31536000 then "ETA: over a year" else `ETA: {format_eta(seconds)}`)
	end
end
