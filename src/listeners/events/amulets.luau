const Types = require("@s/types")
const Config = require("@s/core/config")
const Listeners = require("@s/core/listeners")
const Remotes = require("@s/remotes")
const Amulets = require("@s/features/amulets")
const Services = require("@s/services")
const Question = Services.LocalPlayer.PlayerGui.ScreenGui.QuestionBox

local offer_id = 0
local last_key: string?
local last_time = 0

const function offer(rewards: { Types.AmuletData }, amulets: { [string]: Types.AmuletData? }?)
	offer_id += 1
	const id = offer_id
	const group, reward, decision = Amulets.Offer(rewards, amulets or Remotes.Cache().Amulets)
	if not group or not reward then
		return
	end
	if group.Key == "star" then
		Amulets.ClearRoll()
	end
	if decision == nil then
		return
	end
	const description = Remotes.Amulets.ModsDescription(reward)
	const key = group.Group .. ":" .. reward.Type .. ":" .. description
	const now = os.clock()
	if key == last_key and now - last_time < 2 then
		return
	end
	last_key, last_time = key, now
	if decision then
		Remotes.Event.ClientAcceptAmulet(group.Group, reward.Type, description)
		if group.Key == "star" then
			Config.Set("star_amulet", false)
		end
	else
		Remotes.Event.ClientRejectAmulet(group.Group, reward.Type)
	end
	if group.Key == "star" then
		Config.RunAction("star_amulet_refresh")
	end
	task.delay(0.1, function()
		if id == offer_id then
			Remotes.RewardsPopUp.Close()
		end
	end)
end

const function click(button: GuiButton)
	const connections = getconnections(button.MouseButton1Click)
	for _, connection in connections do
		const fn = connection.Function
		if fn then
			Remotes.SecureCall(fn, Services.ReplicatedStorage.Gui.QuestionBox)
		end
	end
end

const function prompt()
	if not Question.Visible or not Config.State.star_amulet or not Amulets.Pending(os.clock()) then
		return
	end
	const text = Question.Box.TextBox.Text
	if not text:find("500 billion honey", 1, true) or not text:find("2 passive abilities", 1, true) then
		return
	end
	task.delay(0.3, function()
		if not Question.Visible or not Config.State.star_amulet or not Amulets.Pending(os.clock()) then
			return
		end
		if Question.Box.TextBox.Text ~= text then
			return
		end
		click(if Config.State.star_amulet_double then Question.Box.YesButton else Question.Box.NoButton)
	end)
end

Listeners.Add("amulets_offer", Remotes.Events.ServerOfferReward.OnClientEvent:Connect(offer))
Listeners.Add("amulets_prompt", Question:GetPropertyChangedSignal("Visible"):Connect(prompt))

return nil
