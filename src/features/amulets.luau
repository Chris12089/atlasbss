const ReplicatedStorage = require("@s/services").ReplicatedStorage
const Player = require("@s/services").LocalPlayer
const State = require("@s/state")
const Remotes = require("@s/remotes")
const SecureCall = require("@s/remotes/secure_call")
const Core = require("@s/features/amulets_core")

const Amulets = require(ReplicatedStorage.Amulets) :: any

const function find_incoming(data: any, group: string): Core.Amulet?
	for _, amulet in data.IncomingAmulets or {} do
		if type(amulet) == "table" and amulet.Type and Amulets.GetGroup(amulet.Type) == group then
			return amulet
		end
	end
	return nil
end

--- Answers the question about a new amulet, if there is one: takes it when it is better, or always keeps the old one.
return function(group: string, main_stat: string, keep_old: boolean)
	const data: any = Remotes.Cache()
	const new = find_incoming(data, group)
	if not new then
		return
	end

	const event: any = Remotes.Event
	const console = assert(State.Console)
	const old = if data.Amulets then data.Amulets[group] else nil

	if not keep_old and Core.Better(new, old, main_stat) then
		event.ClientAcceptAmulet(group, new.Type, SecureCall(Amulets.ModsDescription, ReplicatedStorage.Amulets, new))
		console.Log("Took the new", new.Type)
	else
		event.ClientRejectAmulet(group, new.Type)
		console.Log("Kept the old", new.Type)
	end

	const popup = Player.PlayerGui:FindFirstChild("RewardsPopUp", true)
	if popup and popup:IsA("GuiObject") then
		popup.Visible = false
	end
end
