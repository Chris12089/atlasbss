const Manager = require("@s/core/manager")
const StateConfig = require("@s/core/config").State
const State = require("@s/state")

const Cache = require("@s/remotes").Cache
const Toys = require("@s/features/toys")
const Equip = require("@s/features/equipment").Equip
const GummyLeave = require("@s/movement").GummyLeave

const NAME = "Honey Wreath"
const RETRY_COOLDOWN = 60

local retry_at = 0

const function find_toy(): Toys.Toy?
	const toy = workspace.Toys:FindFirstChild(NAME)
	const platform = if toy then toy:FindFirstChild("Platform") else nil

	if toy and platform and platform:IsA("BasePart") then
		return { Instance = toy, Position = platform.Position }
	end
	return nil
end

const function Ready(): boolean
	if not StateConfig.convert_instant or not StateConfig.convert_allowed_instants[NAME] or os.clock() < retry_at then
		return false
	end

	const toy = find_toy()
	return toy ~= nil and Toys.GetCooldown(NAME, toy.Instance, Cache()) <= 0
end

--- The convert task enables this when the bag is full
Manager.Add("wreath", function(context)
	Manager.EnabledTasks.wreath = nil

	const toy = find_toy()
	if not toy or not Ready() then
		return true
	end

	if
		StateConfig.convert_honey_mask_wreath
		and not State.Character:FindFirstChild("Honey Mask")
		and not Equip("Honey Mask")
	then
		return false
	end

	const used = GummyLeave() and Toys.DoToy(NAME, toy)

	--convert at the hive if the wreath did not work
	if not context.Cancelled then
		retry_at = os.clock() + RETRY_COOLDOWN
	end

	return used
end, nil, { "Passive" })

return {
	Ready = Ready,
}
