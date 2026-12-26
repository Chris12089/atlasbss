const Types = require("@s/types")
const StateConfig = require("@s/core/config").Values

const State = require("@s/state")
const Context = State.Context

const Services = require("@s/services")
const WaitWhile = Services.WaitWhile

const Remotes = require("@s/remotes")
const SecureCall = require("@s/remotes/secure_call")
const Mask = Services.ReplicatedStorage.Gui.MemoryMatchGui.MemoryMatchGuiTile

const map = {
	Basic = "Memory Match",
	BadgeGuild = "Mega Memory Match",
	Night = "Night Memory Match",
	["35Zone"] = "Extreme Memory Match",
	Winter = "Winter Memory Match",
}

export type MemoryMatchGame = Types.MemoryMatch & {
	Finished: boolean?,
}

const function get_matches(active_game: MemoryMatchGame): { Types.MemoryMatchSlot }?
	const slots = active_game.Grid.SlotArray
	const matched = active_game.MatchedTiles
	const revealed = active_game.RevealedTiles

	for i, slot1 in slots do
		if matched[i] then
			continue
		end

		const reward1 = revealed[i]
		if not reward1 then
			continue
		end

		const config = StateConfig[`memorymatch_bl_{active_game.GameType.Name}`]
		assert(type(config) == "table")

		if config[reward1] then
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

return function(): boolean
	const console = assert(State.Console)
	const active_game = debug.getupvalue(Remotes.MemoryMatchManager, 2) :: MemoryMatchGame?
	const grid = if active_game then active_game.Grid else nil

	if not active_game or not grid then
		console.Error("No active memory match game found")
		return false
	end

	console.Status(true, `Doing {map[active_game.GameType.Name]}: {active_game.Chances} chances remaining`)

	WaitWhile(function()
		return not Context.Cancelled and not grid.InputActive
	end, 4)

	if Context.Cancelled then
		return false
	end

	const num_tiles = active_game.NumTiles
	const slots = grid.SlotArray

	while not Context.Cancelled and active_game.Chances > 0 and grid.Alive do
		console.Status(true, `Doing {map[active_game.GameType.Name]}: {active_game.Chances} chances remaining`)
		const matches = get_matches(active_game)

		if matches then
			for _, slot in matches do
				const button = slot.Tile.Button

				if not button:IsA("ImageButton") then
					console.Error("Invalid slot button")
					return false
				end

				const conns = getconnections(button.Activated)
				for _, conn in conns do
					const fn = conn.Function
					if fn then
						SecureCall(fn, Mask)
					end
				end

				WaitWhile(function()
					return not Context.Cancelled and not grid.InputActive and not active_game.Finished
				end, 4)

				if Context.Cancelled then
					return false
				end

				task.wait(0.15)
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

			const slot = slots[index]
			const button = slot.Tile.Button

			if not button:IsA("ImageButton") then
				console.Error("Invalid slot button")
				return false
			end

			const conns = getconnections(button.Activated)
			for _, conn in conns do
				const fn = conn.Function
				if fn then
					SecureCall(fn, Mask)
				end
			end

			WaitWhile(function()
				return not Context.Cancelled and not grid.InputActive and not active_game.Finished
			end, 4)

			if Context.Cancelled then
				return false
			end

			task.wait(0.15)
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
