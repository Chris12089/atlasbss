const State = require("@s/state")
const Manager = require("@s/core/manager")
const StateConfig = require("@s/core/config").State
const Field = require("@s/movement/field")

const StateFollow: {
	Field: string?,
	Following: boolean?,
	Followed: boolean?,
} = {}

Manager.Add("follow", function(context)
	if not StateFollow.Field or not StateFollow.Following then
		const player = workspace:FindFirstChild(StateConfig.follow)
		const root = if player then player:FindFirstChild("HumanoidRootPart") else nil
		const field = if root and root:IsA("BasePart") then Field.Find(root.Position) else nil

		if field and field ~= StateFollow.Field and not StateConfig.follow_fields_bl[field] then
			StateFollow.Field = field
		end
	end

	const field = StateFollow.Field
	if field then
		if not StateConfig.follow_sprinkler_only or State.SprinklersField ~= field then
			if field ~= State.FieldName then
				Field.Set(field, true)
			end

			const console = assert(State.Console)
			console.Status(true, "Following player in", field)

			return "farm"
		elseif StateConfig.follow_sprinkler_only then
			context.IgnoreSprinklers = true
		end
	end

	return true
end)

return StateFollow
