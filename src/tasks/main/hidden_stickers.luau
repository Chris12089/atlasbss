const Types = require("@s/types")
const Manager = require("@s/core/manager")

const State = require("@s/state")
const Context = State.Context

const Config = require("@s/core/config")
const StateConfig = Config.State

const Services = require("@s/services")
const Mask = Services.ReplicatedStorage.Stickers.HiddenStickers
const WaitWhile = Services.WaitWhile

const Remotes = require("@s/remotes")
const SecureCall = Remotes.SecureCall

const Move = require("@s/movement").Move
const GetPath = require("@s/movement/pathfinding").GetPath
const FindNodes = require("@s/movement/pathfinding/find_nodes").Find
const Waypoints = require("@s/movement/pathfinding/mesh_data/waypoints")

const CLICK_RANGE = 40
const RETRY_COOLDOWN = 300
const retry_at: { [number]: number? } = {}

const function move_to_sticker(pos: Vector3): boolean
	const start = State.Root.Position
	if (start - pos).Magnitude <= CLICK_RANGE then
		return true
	end

	const _, id = FindNodes(start, pos, Waypoints)
	const spot = if id then Waypoints[id] else nil

	if not spot or (spot - pos).Magnitude > CLICK_RANGE then
		return false
	end

	const path = GetPath(start, spot, StateConfig.cannon, StateConfig.jump_shortcuts)
	return path ~= nil and Move(spot, "Hidden Sticker", path)
end

const function get_nearest(): Types.HiddenSticker?
	const pos = State.Root.Position
	local nearest_distance = math.huge
	local nearest

	for _, sticker in Remotes.HiddenStickers do
		const part = sticker.Part
		const distance = (part.Position - pos).Magnitude

		if
			distance < nearest_distance
			and part:IsDescendantOf(workspace)
			and part.ClickDetector.MaxActivationDistance > 0
			and os.clock() >= (retry_at[sticker.ID] or 0)
		then
			nearest = sticker
			nearest_distance = distance
		end
	end

	return nearest
end

const function can_click(part: index<Types.HiddenSticker, "Part">): boolean
	return part:IsDescendantOf(workspace)
		and (State.Root.Position - part.Position).Magnitude <= part.ClickDetector.MaxActivationDistance
end

const function collect(part: index<Types.HiddenSticker, "Part">): boolean
	if not move_to_sticker(part.Position) or not can_click(part) then
		return false
	end

	for _, conn in getconnections(part.ClickDetector.MouseClick) do
		const fn = conn.Function
		if fn then
			SecureCall(fn, Mask, Services.LocalPlayer)
		end
	end

	return WaitWhile(function()
		return not Context.Cancelled and part.Parent ~= nil
	end, 4) and not Context.Cancelled
end

Manager.Add("hidden_stickers", function(context)
	const sticker = get_nearest()
	if not sticker then
		return true
	end

	const console = assert(State.Console)
	console.Status(nil, `Collecting hidden sticker: {sticker.Type}`)

	if collect(sticker.Part) then
		retry_at[sticker.ID] = nil
		console.Log("Collected hidden sticker:", sticker.Type)
	elseif not context.Cancelled then
		retry_at[sticker.ID] = os.clock() + RETRY_COOLDOWN
		console.Warn("Failed to collect hidden sticker:", sticker.Type)
	end

	return false
end, { "Passive" })

const function refresh()
	table.clear(retry_at)
	Manager.Cancel("hidden_stickers", StateConfig.hidden_stickers, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("hidden_stickers", refresh)
return nil
