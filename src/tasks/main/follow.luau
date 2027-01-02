const State = require("@s/state")
const Manager = require("@s/core/manager")
const Field = require("@s/movement/field")

const Config = require("@s/core/config")
const StateConfig = Config.State

const Players = require("@s/services").Players
const StateFollow = require("@s/features/follow")
const Websocket = require("@s/integrations/websocket")

Manager.Add("follow", function(context)
	if not StateFollow.Field or not StateFollow.Following then
		const player = Players:FindFirstChild(StateConfig.follow)
		const character = if player and player:IsA("Player") then player.Character else nil
		const root = if character then character:FindFirstChild("HumanoidRootPart") else nil
		const field = if root and root:IsA("BasePart") then Field.Find(root.Position) else nil

		if not player or (field and StateConfig.follow_fields_bl[field]) then
			StateFollow.Field = nil
		elseif field and field ~= StateFollow.Field then
			StateFollow.Field = field
		end
	end

	const field = StateFollow.Field
	if field and not StateConfig.follow_fields_bl[field] then
		if not StateConfig.follow_sprinkler_only or State.SprinklersField ~= field then
			if field ~= State.FieldName then
				Field.Set(field, true)
			end

			const console = assert(State.Console)
			console.Status(true, "Following player in", field)

			return "farm"
		elseif StateConfig.follow_sprinkler_only then
			context.SkipSprinklers = true
		end
	end

	return true
end)

const function refresh()
	Manager.Cancel("follow", StateConfig.follow ~= "None", State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("follow", function()
	StateFollow.Field = nil
	StateFollow.Following = nil

	refresh()
	Websocket.FollowPlayer()
end)

return nil
