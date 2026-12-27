const Listeners = require("@s/core/listeners")
const Remotes = require("@s/remotes")
const Services = require("@s/services")
const Field = require("@s/movement/field")
const Planters = require("@s/features/planters")
const Store = require("@s/features/planter_rewards_store")

const function load(id: number | string?, owner: Player?, position: Vector3?, kind: string?, growth: number?)
	if id == nil or owner == nil or owner ~= Services.LocalPlayer or not kind then
		return
	end
	Store.Observe(id, kind, if position then Field.Find(position) else nil, growth)
end

const function grow(id: number | string?, growth: number?)
	if id == nil or type(growth) ~= "number" then
		return
	end
	for _, planter in Remotes.GetPlanters() do
		if planter.ActorID == id and planter.IsMine ~= false then
			Store.Observe(id, planter.Type, Planters.Field(planter, Field.Find), growth)
			return
		end
	end
	if Store.Has(id) then
		Store.Observe(id, nil, nil, growth)
	end
end

const function finish(id: number | string?)
	if id == nil then
		return
	end
	for _, planter in Remotes.GetPlanters() do
		if planter.ActorID == id and planter.IsMine ~= false then
			Store.Observe(id, planter.Type, Planters.Field(planter, Field.Find), planter.GrowthPercent)
			break
		end
	end
	if Store.Has(id) then
		Store.Finish(id)
	end
end

const events = Remotes.Events
Listeners.Add("planter_rewards_load", events.PlanterModelLoad.OnClientEvent:Connect(load))
Listeners.Add("planter_rewards_grow", events.PlanterModelGrow.OnClientEvent:Connect(grow))
Listeners.Add("planter_rewards_finish", events.PlanterModelCollectFinish.OnClientEvent:Connect(finish))
Listeners.Add("planter_rewards_unload", events.PlanterModelUnload.OnClientEvent:Connect(Store.Unload))

return true
