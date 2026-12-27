const Types = require("@s/types")
const StateConfig = require("@s/core/config").Values

const State = require("@s/state")
const Context = State.Context

const Services = require("@s/services")
const WaitWhile = Services.WaitWhile
const ReplicatedStorage = Services.ReplicatedStorage
const Mask = ReplicatedStorage.Gui.MemoryMatchGui.MemoryMatchGuiTile

const Remotes = require("@s/remotes")
const SecureCall = require("@s/remotes/secure_call")

-- The game connects this when starting, at identity 8. Run its callbacks at identity 2.
if Remotes.MemoryMatchModule then
	Remotes.MemoryMatchModule.InitListeners()
end
if Remotes.Events and Remotes.Events.MemoryMatchEvent then
	const event = Remotes.Events.MemoryMatchEvent.OnClientEvent
	for _, conn in getconnections(event) do
		const fn = conn.Function
		if fn then
			conn:Disconnect()
			event:Connect(function(data)
				setthreadidentity(2)
				fn(data)
			end)
		end
	end
end

const map = {
	Basic = "Memory Match",
	BadgeGuild = "Mega Memory Match",
	Night = "Night Memory Match",
	["35Zone"] = "Extreme Memory Match",
	Winter = "Winter Memory Match",
}

export type MemoryMatchGame = Types.MemoryMatch & {
	LastSelectedIndex: number?,
}

const MAX_STALLS = 3

const function get_matches(active_game: MemoryMatchGame): { Types.MemoryMatchSlot }?
	const slots = active_game.Grid.SlotArray
	const matched = active_game.MatchedTiles
	const revealed = active_game.RevealedTiles

	const configured = StateConfig[`memorymatch_bl_{active_game.GameType.Name}`]
	const blacklist = if type(configured) == "table" then configured else {}

	const flipped = active_game.LastSelectedIndex
	if flipped and not matched[flipped] then
		const reward = revealed[flipped]

		if reward and not blacklist[reward] then
			for i, slot in slots do
				if i ~= flipped and not matched[i] and revealed[i] == reward and slot.Tile.Flipped then
					return { slot }
				end
			end
		end
	end

	for i, slot1 in slots do
		if matched[i] then
			continue
		end

		const reward1 = revealed[i]
		if not reward1 or blacklist[reward1] then
			continue
		end

		for i2, slot2 in slots do
			if i == i2 or matched[i2] then
				continue
			end

			const reward2 = revealed[i2]
			if not reward2 then
				continue
			end

			if reward1 == reward2 then
				const matches = table.create(2) :: { Types.MemoryMatchSlot }

				if slot1.Tile.Flipped then
					table.insert(matches, slot1)
				end

				if slot2.Tile.Flipped then
					table.insert(matches, slot2)
				end

				if #matches > 0 then
					return matches
				end
			end
		end
	end

	return nil
end

const function click_slot(
	slot: Types.MemoryMatchSlot,
	active_game: MemoryMatchGame
): "ok" | "stalled" | "cancelled" | "error"
	const button = slot.Tile.Button
	if not button:IsA("ImageButton") then
		const console = assert(State.Console)
		console.Error("Invalid slot button")
		return "error"
	end

	const grid = active_game.Grid
	const chances = active_game.Chances
	const last_selected = active_game.LastSelectedIndex
	const revealed_before = active_game.RevealedTiles[slot.Index]

	const conns = getconnections(button.Activated)
	local called = false
	for _, conn in conns do
		const fn = conn.Function
		if fn then
			SecureCall(fn, Mask)
			called = true
		end
	end

	if not called then
		const console = assert(State.Console)
		console.Error("No slot button connection found")
		return "error"
	end

	const ready = WaitWhile(function()
		return not Context.Cancelled and not grid.InputActive and not active_game.Finished and grid.Alive
	end, 4)

	if Context.Cancelled then
		return "cancelled"
	end

	if
		not ready
		or active_game.Chances == chances
			and active_game.LastSelectedIndex == last_selected
			and active_game.RevealedTiles[slot.Index] == revealed_before
			and not active_game.Finished
			and grid.Alive
	then
		return "stalled"
	end

	task.wait(0.15)
	return "ok"
end

return function(): boolean
	const console = assert(State.Console)
	const active_game = debug.getupvalue(Remotes.MemoryMatchManager, 2) :: MemoryMatchGame?
	const grid = if active_game then active_game.Grid else nil

	if not active_game or not grid then
		console.Error("No active memory match game found")
		return false
	end

	const game_name = map[active_game.GameType.Name] or active_game.GameType.Name
	console.Status(true, `Doing {game_name}: {active_game.Chances} chances remaining`)

	const ready = WaitWhile(function()
		return not Context.Cancelled and not grid.InputActive and not active_game.Finished and grid.Alive
	end, 4)

	if Context.Cancelled or not ready then
		if not Context.Cancelled and not ready then
			console.Error("Memory match input timed out")
		end
		return false
	end
	if active_game.Finished or not grid.Alive then
		return true
	end

	const num_tiles = active_game.NumTiles
	const slots = grid.SlotArray
	local stalls = 0

	while not Context.Cancelled and active_game.Chances > 0 and grid.Alive and not active_game.Finished do
		console.Status(true, `Doing {game_name}: {active_game.Chances} chances remaining`)
		const matches = get_matches(active_game)

		if matches then
			for _, slot in matches do
				const result = click_slot(slot, active_game)

				if result == "cancelled" or result == "error" then
					return false
				elseif result == "stalled" then
					stalls += 1
					if stalls >= MAX_STALLS then
						console.Error("Memory match stalled")
						return false
					end
					break
				end

				stalls = 0
			end
		else
			const matched = active_game.MatchedTiles
			const revealed = active_game.RevealedTiles
			const available = table.create(num_tiles) :: { number }

			for i = 1, num_tiles do
				if not matched[i] and not revealed[i] then
					table.insert(available, i)
				end
			end

			if #available == 0 then
				for i = 1, num_tiles do
					if not matched[i] and slots[i].Tile.Flipped then
						table.insert(available, i)
					end
				end
			end

			if #available == 0 then
				break
			end

			const index = available[math.random(#available)]
			const result = click_slot(slots[index], active_game)

			if result == "cancelled" or result == "error" then
				return false
			elseif result == "stalled" then
				stalls += 1
				if stalls >= MAX_STALLS then
					console.Error("Memory match stalled")
					return false
				end
			else
				stalls = 0
			end
		end
	end

	if Context.Cancelled then
		return false
	end

	const rewards = {}
	const rewards_list = table.create(math.floor(num_tiles / 2))

	for i in active_game.MatchedTiles do
		const reward = active_game.RevealedTiles[i]
		if reward then
			rewards[reward] = true
		end
	end

	for reward in rewards do
		table.insert(rewards_list, reward)
	end

	console.Status(true, `{game_name} Rewards: {table.concat(rewards_list, ", ")}`)
	return true
end
