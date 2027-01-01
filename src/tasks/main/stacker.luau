const Types = require("@s/types")
const Manager = require("@s/core/manager")

const State = require("@s/state")
const Context = State.Context

const Config = require("@s/core/config")
const StateConfig = Config.State

const Remotes = require("@s/remotes")
const Move = require("@s/movement").Move
const GetPath = require("@s/movement/pathfinding").GetPath
const WaitWhile = require("@s/services").WaitWhile

const NAME = "Sticker Stack"
const CHECK_INTERVAL = 1
const RETRY_COOLDOWN = 60
const MIN_BOOST_TIME = 900

local next_check, next_use = 0, 0

const function get_offering(data: Types.ClientStatCache): ((Types.StickerFile | "Tickets")?, string?)
	const selected = StateConfig.stacker_stickers

	if next(selected) then
		for _, file in Remotes.GetStackStickers(data) do
			const sticker = Remotes.GetStickerType(file)

			if
				sticker
				and sticker.CosmeticType == "Sticker"
				and selected[sticker.Name]
				and not file:IsPlaced()
			then
				return file, sticker.Name
			end
		end
	end

	if StateConfig.stacker_tickets and (data.Eggs.Ticket or 0) >= Remotes.STACK_TICKET_COST then
		return "Tickets", `{Remotes.STACK_TICKET_COST} tickets`
	end

	return nil, nil
end

const function move_to_stack(): boolean
	const toy = workspace.Toys:FindFirstChild(NAME)
	const platform = if toy then toy:FindFirstChild("Platform") else nil

	if not platform or not platform:IsA("BasePart") then
		return false
	end

	const start, target = State.Root.Position, platform.Position
	if (start - target).Magnitude <= 9 then
		return true
	end

	const path = GetPath(start, target, StateConfig.cannon, StateConfig.jump_shortcuts)
	return path ~= nil and Move(target, NAME, path)
end

Manager.Add("stacker", function(context)
	const now = os.clock()
	if now < next_check or now < next_use then
		return true
	end

	next_check = now + CHECK_INTERVAL
	const data = Remotes.Cache()

	if not Remotes.IsStackReady(data) or not get_offering(data) then
		return true
	end

	const console = assert(State.Console)
	console.Status(nil, "Going to the", NAME)

	if not move_to_stack() then
		if not context.Cancelled then
			next_check = os.clock() + RETRY_COOLDOWN
			console.Warn("Failed to reach the", NAME)
		end
		return false
	end

	const current = Remotes.Cache()
	const offering, name = get_offering(current)

	if not offering or not Remotes.IsStackReady(current) then
		return true
	end

	next_use = os.clock() + MIN_BOOST_TIME
	Remotes.ListenToStack()
	Remotes.Event.StickerStackActivate(offering)
	console.Log("Used", name, "on the", NAME)

	const activated = WaitWhile(function()
		return not Context.Cancelled and Remotes.IsStackReady(Remotes.Cache())
	end, 10)

	if not activated then
		console.Warn(NAME, "boost did not start")
	end

	return not context.Cancelled
end, { "Passive" })

const function refresh()
	next_check = 0
	Manager.Cancel("stacker", StateConfig.stacker, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("stacker", refresh)
Config.OnChange("stacker_tickets", refresh)
Config.OnChange("stacker_stickers", refresh)
return nil
