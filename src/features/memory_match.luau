const Types = require("@s/types")
const StateConfig = require("@s/core/config").Values

const State = require("@s/state")
const Context = State.Context

const Services = require("@s/services")
const WaitWhile = Services.WaitWhile
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const Mask = ReplicatedStorage.Gui.MemoryMatchGui.MemoryMatchGuiTile

const Remotes = require("@s/remotes")
const SecureCall = require("@s/remotes/secure_call")

--connect the listeners at identity 2 before a match connects at 8
task.spawn(function()
	const MemoryMatchManager = require(ReplicatedStorage.MemoryMatchManager)
	setthreadidentity(2)
	MemoryMatchManager.InitListeners()
end)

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
const STUCK_TIMEOUT = 10

const function count(t: { [any]: any }): number
	local total = 0
	for _ in t do
		total += 1
	end
	return total
end

const function get_matches(active_game: MemoryMatchGame): { Types.MemoryMatchSlot }?
	const slots = active_game.Grid.SlotArray
	const matched = active_game.MatchedTiles
	const revealed = active_game.RevealedTiles
	const num_tiles = active_game.NumTiles

	const game_name = active_game.GameType.Name
	const blacklist = StateConfig[`memorymatch_bl_{game_name}`]
	assert(type(blacklist) == "table")

	const rare_hunt = StateConfig.memorymatch_rare_hunt == true
	const rare_table = if rare_hunt then StateConfig[`memorymatch_rare_{game_name}`] else nil

	const function get_prio(reward: string): number
		if type(rare_table) == "table" then
			const p = rare_table[reward]
			if type(p) == "number" then
				return p
			end
		end
		return 0
	end

	local has_unrevealed = false
	const by_reward: { [string]: { number } } = {}

	for i = 1, num_tiles do
		if matched[i] then
			continue
		end

		const reward = revealed[i]
		if not reward then
			has_unrevealed = true
			continue
		end

		if blacklist[reward] then
			continue
		end

		local indices = by_reward[reward]
		if not indices then
			indices = {}
			by_reward[reward] = indices
		end
		table.insert(indices, i)
	end

	local hunt_prio = 0
	if rare_hunt and has_unrevealed then
		for reward, indices in by_reward do
			if #indices == 1 then
				const prio = get_prio(reward)
				if prio > hunt_prio then
					hunt_prio = prio
				end
			end
		end
	end

	const flipped = active_game.LastSelectedIndex
	if flipped and not matched[flipped] then
		const reward = revealed[flipped]

		if reward and not blacklist[reward] then
			const indices = by_reward[reward]
			if indices then
				for _, i in indices do
					const slot = slots[i]
					if i ~= flipped and slot.Tile.Flipped then
						if
							not rare_hunt
							or hunt_prio == 0
							or active_game.Chances <= 1
							or get_prio(reward) >= hunt_prio
						then
							return { slot }
						end
						break
					end
				end
			end
		end

		return nil
	end

	local best_matches: { Types.MemoryMatchSlot }?
	local best_prio = -1

	for reward, indices in by_reward do
		if #indices < 2 then
			continue
		end

		const prio = get_prio(reward)
		if best_matches and prio <= best_prio then
			continue
		end

		const matches = table.create(2) :: { Types.MemoryMatchSlot }
		for _, idx in indices do
			const slot = slots[idx]
			if slot.Tile.Flipped then
				table.insert(matches, slot)
				if #matches == 2 then
					break
				end
			end
		end

		if #matches > 0 then
			best_matches = matches
			best_prio = prio
		end
	end

	if best_matches and (not rare_hunt or hunt_prio == 0 or best_prio >= hunt_prio) then
		return best_matches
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
	for _, conn in conns do
		const fn = conn.Function
		if fn then
			SecureCall(fn, Mask)
		end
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

	console.Status(true, `Doing {map[active_game.GameType.Name]}: {active_game.Chances} chances remaining`)

	const ready = WaitWhile(function()
		return not Context.Cancelled and not grid.InputActive and not active_game.Finished and grid.Alive
	end, 4)

	if Context.Cancelled or not ready or active_game.Finished or not grid.Alive then
		if not Context.Cancelled and not ready then
			console.Error("Memory match timed out waiting for input")
		end
		return false
	end

	const num_tiles = active_game.NumTiles
	const slots = grid.SlotArray
	local stalls = 0

	local last_chances = active_game.Chances
	local last_matched = count(active_game.MatchedTiles)
	local last_revealed = count(active_game.RevealedTiles)
	local last_change = os.clock()

	const function is_stuck(): boolean
		const chances = active_game.Chances
		const matched = count(active_game.MatchedTiles)
		const revealed = count(active_game.RevealedTiles)

		if chances ~= last_chances or matched ~= last_matched or revealed ~= last_revealed then
			last_chances, last_matched, last_revealed = chances, matched, revealed
			last_change = os.clock()
			return false
		end

		if os.clock() - last_change >= STUCK_TIMEOUT then
			console.Error("Memory match made no progress")
			return true
		end

		return false
	end

	while not Context.Cancelled and active_game.Chances > 0 and grid.Alive and not active_game.Finished do
		if is_stuck() then
			return false
		end

		console.Status(true, `Doing {map[active_game.GameType.Name]}: {active_game.Chances} chances remaining`)
		const matches = get_matches(active_game)

		if matches then
			for _, slot in matches do
				const result = click_slot(slot, active_game)

				if result == "cancelled" or result == "error" then
					return false
				end

				if is_stuck() then
					return false
				end

				if result == "stalled" then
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
			end

			if is_stuck() then
				return false
			end

			if result == "stalled" then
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
	const rewards_list = table.create(#active_game.MatchedTiles / 2)

	for i in active_game.MatchedTiles do
		const reward = active_game.RevealedTiles[i]
		rewards[reward] = true
	end

	for reward in rewards do
		table.insert(rewards_list, reward)
	end

	console.Status(true, `{map[active_game.GameType.Name]} Rewards: {table.concat(rewards_list, ", ")}`)
	return true
end
