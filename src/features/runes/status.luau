const FormatTime = require("@s/utils/format").FormatTime

export type RuneView = {
	Matched: boolean,
	CooldownLeft: number,
	Closed: boolean,
	Busy: boolean,
	Hidden: boolean,
	Ends: number?,
}

export type RuneStatus = "ready" | "no_match" | "cooldown" | "busy" | "expired"

const ALMOST_EMPTY = 10
const EMPTY_BAG_SECONDS = 150

const function Get(view: RuneView, now: number): RuneStatus
	if view.Ends and view.Ends <= now then
		return "expired"
	elseif view.CooldownLeft > 0 then
		return "cooldown"
	elseif view.Busy or view.Hidden or view.Closed then
		return "busy"
	end

	return if view.Matched then "ready" else "no_match"
end

const function Text(view: RuneView, now: number): string
	const status = Get(view, now)

	if status == "expired" then
		return "gone"
	elseif status == "busy" then
		return "in use"
	elseif status == "cooldown" then
		const suffix = if view.Matched then "" else " (no hive match)"
		return `sleeping, {FormatTime(view.CooldownLeft)}{suffix}`
	end

	const match = if view.Matched then "hive matches" else "no hive match"
	return if view.Ends then `{match}, {FormatTime(view.Ends - now)} left` else match
end

const function CooldownLeft(last: unknown, cooldown: unknown, default: number, now: number): number
	if type(last) ~= "number" then
		return 0
	end

	const seconds = if type(cooldown) == "number" and cooldown >= 0 then cooldown else default
	return math.max(0, last + seconds - now)
end

const function ShouldEmptyBag(view: RuneView, bag_percentage: number, now: number): boolean
	return bag_percentage > ALMOST_EMPTY and (not view.Ends or view.Ends - now > EMPTY_BAG_SECONDS)
end

const function Better(a: RuneView, b: RuneView, now: number): boolean
	const a_ready, b_ready = Get(a, now) == "ready", Get(b, now) == "ready"
	if a_ready ~= b_ready then
		return a_ready
	end

	return (a.Ends or math.huge) < (b.Ends or math.huge)
end

const function NearestField(pos: Vector3, fields: { [string]: Vector3 }): string?
	local nearest: string?
	local nearest_dist = math.huge

	for name, center in fields do
		const dx, dz = center.X - pos.X, center.Z - pos.Z
		const dist = dx * dx + dz * dz

		if dist < nearest_dist then
			nearest, nearest_dist = name, dist
		end
	end

	return nearest
end

return {
	Get = Get,
	Text = Text,
	CooldownLeft = CooldownLeft,
	ShouldEmptyBag = ShouldEmptyBag,
	Better = Better,
	NearestField = NearestField,
}
