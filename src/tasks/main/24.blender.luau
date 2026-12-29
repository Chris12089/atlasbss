const Manager = require("@s/core/manager")
const State = require("@s/state")

const Config = require("@s/core/config")
const StateConfig = Config.State

const Blender = require("@s/features/blender")
const Remotes = require("@s/remotes")
const Move = require("@s/movement").Move
const GetPath = require("@s/movement/pathfinding").GetPath

const NAME = "Blender"
const RETRY_COOLDOWN = 60

local next_check = 0
const refused: { [string]: boolean? } = {}

const function find_platform(): BasePart?
	const toy = workspace.Toys:FindFirstChild(NAME)
	const platform = if toy then toy:FindFirstChild("Platform") else nil
	return if platform and platform:IsA("BasePart") then platform else nil
end

const function move_to_blender(platform: BasePart): boolean
	const start, target = State.Root.Position, platform.Position
	if
		(start - target).Magnitude > 9
		and not GetPath(start, target, StateConfig.cannon, StateConfig.jump_shortcuts)
	then
		assert(State.Console).Error("No path to the blender")
		return false
	end
	return Move(target, NAME)
end

Manager.Add("blender", function(context): boolean
	if os.clock() < next_check then
		return true
	end

	local data = Remotes.Cache()
	const time_left = Blender.GetTimeLeft(data)

	if time_left and time_left > 0 then
		return true
	end

	next_check = os.clock() + RETRY_COOLDOWN

	const platform = find_platform()
	if not platform or not time_left and not Blender.GetNextOrder(data, refused) then
		return true
	end

	const console = assert(State.Console)
	console.Status(true, if time_left then "Collecting from the blender" else "Going to the blender")

	if not move_to_blender(platform) then
		return not context.Cancelled
	end

	Remotes.RefreshCache({ "BlenderState" })
	data = Remotes.Cache()

	const current_left = Blender.GetTimeLeft(data)
	if current_left then
		if current_left > 0 then
			return true
		end

		const finished = assert(data.BlenderState)
		Remotes.Event.BlenderCommand("StopOrder")

		Remotes.RefreshCache({ "BlenderState" })
		data = Remotes.Cache()

		if data.BlenderState then
			console.Error("Failed to collect from the blender")
			return true
		end
		console.Log("Collected", finished.Count, finished.Recipe, "from the blender")
	end

	Remotes.RefreshCache({ "Eggs" })
	data = Remotes.Cache()

	const order = Blender.GetNextOrder(data, refused)
	if context.Cancelled then
		return false
	elseif not order then
		return true
	end

	const placed = Remotes.Event.BlenderCommand("PlaceOrder", order)
	if placed then
		data.BlenderState = placed
		console.Log("Blending", order.Count, order.Recipe)
	else
		refused[order.Recipe] = true
		console.Error("The blender refused to make", order.Recipe)
	end

	next_check = 0
	return true
end, nil, { "Passive" })

const function refresh()
	next_check = 0
	table.clear(refused)
	Manager.Cancel("blender", StateConfig.blender, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("blender", refresh)
Config.OnChange("blender_items", refresh)
Config.OnChange("blender_ingredients", refresh)
Config.OnChange("blender_target", refresh)

return nil
