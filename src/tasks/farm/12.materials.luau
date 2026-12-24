const Manager = require("@s/core/manager")
const Materials = require("@s/features/materials").Run

Manager.Add("materials", Materials, true, { "IgnoreMats" })
return nil
