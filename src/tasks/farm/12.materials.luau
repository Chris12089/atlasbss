const Manager = require("@s/core/manager")
const State = require("@s/state")
const Config = require("@s/core/config")
const Materials = require("@s/features/materials").Run

Manager.Add("materials", Materials, true, { "IgnoreMats" })

const function refresh()
	Manager.Cancel("materials", Config.State.materials, State.Task2, "Cancelled2", true)
end

refresh()
Config.OnChange("materials", refresh)
return nil
