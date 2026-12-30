const Manager = require("@s/core/manager")
const State = require("@s/state")

const StateConfig = require("@s/core/config").State
const Items = require("@s/listeners/state").Items

const Materials = require("@s/features/materials").Run
const AvoidContext = require("@s/tasks/farm/avoid/settings")
const KeepAway = require("@s/features/keep_away")

const RADIUS = 40
--a hit lands at about 12 studs
const PASS_RANGE = 28

local mondo_body: BasePart?

Manager.Add("avoidmondo", function(context)
	if State.FieldName ~= "Mountain Top Field" then
		mondo_body = nil
		return true
	end

	const mondo = Items.Mondo
	if not mondo then
		Manager.EnabledTasks.avoidmondo = nil
		mondo_body = nil
		return true
	end

	if not mondo_body or not mondo_body.Parent then
		const body = mondo:FindFirstChild("HumanoidRootPart")
		mondo_body = if body and body:IsA("BasePart") then body else nil
	end

	if not mondo_body then
		return true
	end

	const Stingers = if StateConfig.stingers then StateConfig.stingers_wl["Mondo Chick"] else nil
	const StarSaw = if StateConfig.starsaw then StateConfig.starsaw_wl["Mondo Chick"] else nil

	if Stingers or StarSaw then
		Materials(context, {
			Skip = true,
			Stingers = Stingers,
			StarSaw = StarSaw,
		})
	end

	const avoid = AvoidContext(context)
	avoid[mondo_body] = RADIUS
	const mobs = { [mondo_body] = PASS_RANGE }
	context.AvoidMobs = mobs

	context.Range = nil
	return KeepAway(mobs, RADIUS)
end, true, { "IgnoreField" })
return nil
