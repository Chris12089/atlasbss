const Types = require("@s/types")
const StateConfig = require("@s/core/config").State

const State = require("@s/state")
const Context = State.Context

const Remotes = require("@s/remotes")
const Toys = require("@s/features/toys")
const Equip = require("@s/features/equipment").Equip

const FindField = require("@s/movement/field").Find
const GummyLeave = require("@s/movement").GummyLeave

const Services = require("@s/services")
const Player = Services.LocalPlayer
const WaitWhile = Services.WaitWhile

const INSTANT_RETRY = 60
const instant_retry_at: { [string]: number? } = {}

const function GetBagPercentage(): number
	const stats = Player.CoreStats
	return stats.Pollen.Value / stats.Capacity.Value * 100
end

const function in_field(): boolean
	const field = State.FieldName
	return field ~= nil and FindField(State.Root.Position) == field
end

const function find_toy(name: string): Toys.Toy?
	const toy = workspace.Toys:FindFirstChild(name)
	const platform = if toy then toy:FindFirstChild("Platform") else nil

	if toy and platform and platform:IsA("BasePart") then
		return {
			Instance = toy,
			Position = platform.Position,
		}
	end

	return nil
end

const function is_ready(name: string, toy: Toys.Toy, cache: Types.ClientStatCache): boolean
	if os.clock() < (instant_retry_at[name] or 0) then
		return false
	end

	if StateConfig.convert_field and not in_field() and (State.Root.Position - toy.Position).Magnitude >= 20 then
		return false
	end

	return Toys.GetCooldown(name, toy.Instance, cache) <= 0
end

const function use_toy(name: string, toy: Toys.Toy)
	if
		name == "Honey Wreath"
		and StateConfig.convert_honey_mask_wreath
		and not State.Character:FindFirstChild("Honey Mask")
		and not Equip("Honey Mask")
	then
		return
	end

	-- collecting loot clears Task2
	const current = State.Task2
	const done = GummyLeave() and Toys.DoToy(name, toy)
	State.Task2 = current

	-- stylua: ignore
	const converted = done and WaitWhile(function()
		return not Context.Cancelled and GetBagPercentage() >= StateConfig.convert_honey_at
	end, 2)

	if not converted and not Context.Cancelled then
		instant_retry_at[name] = os.clock() + INSTANT_RETRY
	end
end

const function Run(cache: Types.ClientStatCache, now: number): ("used" | "restart")?
	const allowed = StateConfig.convert_allowed_instants
	const can_use_toys = not Context.Passive
	const eggs = cache.Eggs

	const wreath = find_toy("Honey Wreath")
	if allowed["Honey Wreath"] and can_use_toys and wreath and is_ready("Honey Wreath", wreath, cache) then
		use_toy("Honey Wreath", wreath)
		return "restart"
	end

	if allowed["Micro Converter"] and (eggs["Micro-Converter"] or 0) > 0 and in_field() then
		Remotes.Event.PlayerActivesCommand({ Name = "Micro-Converter" })
		cache.PlayerActiveTimes["Micro-Converter"] = now
		return "used"
	end

	if allowed["Ticket Converters"] and can_use_toys and (eggs.Ticket or 0) > 0 then
		local best_name, best_toy
		local best_distance = math.huge

		for _, name in { "Instant Converter", "Instant Converter B", "Instant Converter C" } do
			const toy = find_toy(name)
			const distance = if toy then (State.Root.Position - toy.Position).Magnitude else math.huge

			if toy and distance < best_distance and is_ready(name, toy, cache) then
				best_name, best_toy, best_distance = name, toy, distance
			end
		end

		if best_name and best_toy then
			use_toy(best_name, best_toy)
			return "restart"
		end
	end

	return nil
end

return {
	Run = Run,
	GetBagPercentage = GetBagPercentage,
}
