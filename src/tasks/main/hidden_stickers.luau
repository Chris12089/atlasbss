const Manager = require("@s/core/manager")
const State = require("@s/state")
const Context = State.Context

const Config = require("@s/core/config")
const StateConfig = Config.State

const Services = require("@s/services")
const WaitWhile = Services.WaitWhile
const Mask = Services.ReplicatedStorage.Stickers.HiddenStickers

const SecureCall = require("@s/remotes/secure_call")
const Move = require("@s/movement").Move
const GetPath = require("@s/movement/pathfinding").GetPath
const Waypoints = require("@s/movement/pathfinding/mesh_data/waypoints")

const CLICK_RANGE = 40
const RETRY_COOLDOWN = 300
const retry_at: { [Instance]: number? } = {}

const function find_spot(pos: Vector3): Vector3?
	local nearest: Vector3?
	local nearest_distance = CLICK_RANGE

	for _, point in Waypoints do
		const distance = (point - pos).Magnitude
		if distance < nearest_distance then
			nearest = point
			nearest_distance = distance
		end
	end

	return nearest
end

const function move_to_sticker(pos: Vector3): boolean
	const start = State.Root.Position
	if (start - pos).Magnitude <= CLICK_RANGE then
		return true
	end

	const spot = find_spot(pos)
	const path = if spot then GetPath(start, spot, StateConfig.cannon, StateConfig.jump_shortcuts) else nil
	return spot ~= nil and path ~= nil and Move(spot, "Hidden Sticker", path)
end

const function collect(sticker: BasePart, detector: ClickDetector): boolean
	if not move_to_sticker(sticker.Position) then
		return false
	end

	for _, conn in getconnections(detector.MouseClick) do
		const fn = conn.Function
		if fn then
			SecureCall(fn, Mask, Services.LocalPlayer)
		end
	end

	return WaitWhile(function()
		return not Context.Cancelled and sticker.Parent ~= nil
	end, 4) and not Context.Cancelled
end

Manager.Add("hidden_stickers", function(context)
	const stickers = workspace:FindFirstChild("HiddenStickers")
	if not stickers then
		return true
	end

	for _, sticker in stickers:GetChildren() do
		const detector = sticker:FindFirstChildOfClass("ClickDetector")

		if
			not sticker:IsA("BasePart")
			or not detector
			or detector.MaxActivationDistance <= 0
			or os.clock() < (retry_at[sticker] or 0)
		then
			continue
		end

		const console = assert(State.Console)
		console.Status(nil, "Collecting hidden sticker")

		if collect(sticker, detector) then
			retry_at[sticker] = nil
			console.Log("Collected hidden sticker")
		elseif not context.Cancelled then
			retry_at[sticker] = os.clock() + RETRY_COOLDOWN
			console.Warn("Failed to collect hidden sticker")
		end

		return false
	end

	return true
end, { "Passive" })

const function refresh()
	table.clear(retry_at)
	Manager.Cancel("hidden_stickers", StateConfig.hidden_stickers, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("hidden_stickers", refresh)
return nil
