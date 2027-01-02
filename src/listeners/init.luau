require("@s/listeners/expire_items")
require("@s/listeners/events/anomalies")
require("@s/listeners/events/disconnect")
require("@s/listeners/events/monsters")
require("@s/listeners/events/particles")

const CloudsToggle = require("@s/listeners/events/clouds")
CloudsToggle()

const PuppyBallToggle = require("@s/listeners/events/puppy_ball")
PuppyBallToggle()

const PassivesToggle = require("@s/listeners/events/passives")
PassivesToggle()

require("@s/listeners/hooks/alerts")
require("@s/listeners/hooks/monsters")
require("@s/listeners/hooks/movement")
require("@s/listeners/hooks/particles")
require("@s/listeners/hooks/tokens")

const MarksToggle = require("@s/listeners/hooks/marks")
MarksToggle()

const DupedToggle = require("@s/listeners/hooks/duped")
DupedToggle()

const Websocket = require("@s/integrations/websocket")
Websocket.Connect()
return nil
