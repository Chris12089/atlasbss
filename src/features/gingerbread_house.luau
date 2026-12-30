const Types = require("@s/types")
const State = require("@s/state")
const Remotes = require("@s/remotes")
const FormatTime = require("@s/utils/format").FormatTime

const NAME = "Gingerbread House"

return function()
	const data = Remotes.Cache()
	const playtime = Remotes.StatTools.GetTotalPlaytime(data, true)
	const notify = assert(State.Notify)

	const toy = workspace.Toys:FindFirstChild(NAME)
	const cooldown = if toy then toy:FindFirstChild("PlaytimeCooldown") else nil
	const reqs = if toy then toy:FindFirstChild("Requirements") else nil

	if not cooldown or not cooldown:IsA("NumberValue") or not reqs or not playtime then
		notify(NAME, "Could not be checked", { Type = "error" })
		return
	end

	if not Remotes.StatTools.CheckReqs(data, require(reqs) :: { Types.StatReq }) then
		notify(NAME, "It is not built yet")
		return
	end

	const elapsed = playtime - (if data.ToyPlaytimes then data.ToyPlaytimes[NAME] or 0 else 0)
	if elapsed < cooldown.Value then
		notify(NAME, `Ready in {FormatTime(cooldown.Value - elapsed)}`)
		return
	end

	const last = data.SystemTimes.GingerbreadPlaytime or playtime
	const bears = (playtime - last + 10) / cooldown.Value + (data.Totals.GBCRem or 0)

	--it always gives at least one
	const ready = math.max(bears // 1, 1)
	const next_bear = FormatTime((ready + 1 - bears) * cooldown.Value)
	notify(NAME, `Gingerbread Bears ready: {ready}\nNext one in {next_bear}`)
end
