const OnChange = require("@s/core/config").OnChange
const State = require("@s/state")

OnChange("discord_copy", function()
	const notify = assert(State.Notify)
	notify("Discord", "Copied the invite! (discord.gg/KevBAZ3SE9)")
	setclipboard("discord.gg/KevBAZ3SE9")
end)

return nil
