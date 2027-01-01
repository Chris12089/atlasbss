const Blender = require("@s/features/progression_blender")
const Config = require("@s/core/config")
const Settings = Config.State
const Manager = require("@s/core/manager")
const State = require("@s/state")
const Tasks = require("@s/core/tasks")
const Move = require("@s/movement").Move
const Remotes = require("@s/remotes")
const Planner = require("@s/features/progression")
const Route = require("@s/features/progression_route")
const Field = require("@s/movement/field")
const Format = require("@s/utils/format").FormatNum
local revision = 0
local nextCheck = 0
local retry = 0
local status = ""
local buying = false
local uncertain: typeof(Planner.Build())? = nil

const function label(id: string, text: string)
	local update = Config.GetUpdateEvent("prog_" .. id)
	if update then
		update(text)
	end
end
const function live(): boolean
	return Settings.prog and not Settings.prog_preview
end
const function show(plan: typeof(Planner.Build()))
	label(
		"status",
		if status ~= ""
			then status
			elseif not Settings.prog then "Off"
			elseif Settings.prog_preview then "Preview only"
			elseif not Settings.autofarm then "Waiting for Autofarm"
			elseif plan.craft then "Blender task ready"
			elseif plan.ready then "Ready to buy"
			else "Waiting"
	)
	label("next_item", "Next item: " .. plan.name)
	label("shop", "Shop: " .. plan.shop)
	label("cost", "Cost: " .. plan.cost)
	label("reqs", plan.reason)
	label("gate", plan.gate)
	label("blend", "Blender: " .. plan.blender)
	label(
		"next_slot",
		"Hive: "
			.. plan.bees
			.. "/"
			.. plan.slots
			.. " bees"
			.. (if plan.slots < 50 then " · Next slot " .. (plan.slots + 1) else " · Full")
	)
	for i = 1, 4 do
		label("future" .. i, if plan.future[i] then tostring(i) .. ". " .. plan.future[i] else "—")
	end
end
const function finish(plan: typeof(Planner.Build()))
	uncertain = nil
	status = ""
	label("last", "Last purchase: " .. plan.name .. " · " .. Format(plan.price) .. " honey")
	nextCheck = os.clock() + 4
end

const function refresh()
	revision += 1
	nextCheck = 0
	retry = 0
	status = ""
	Manager.Cancel("progression", live(), State.Task1, "Cancelled", true)
end

const function purchase(): boolean
	if not live() or os.clock() < nextCheck or os.clock() < retry or uncertain then
		return true
	end
	nextCheck = os.clock() + 3
	local plan = Planner.Build()
	local job = plan.craft
	local shop = if job then "Blender" else plan.shop
	local dest = if job then job.destination else plan.destination
	if (not job and not plan.ready) or not dest then
		return true
	end
	local token = revision
	local character = State.Character
	local function valid(): boolean
		return live()
			and token == revision
			and State.Active
			and Settings.autofarm
			and character == State.Character
			and State.Humanoid.Health > 0
			and not State.Context.Cancelled
	end
	if not valid() then
		return false
	end
	status = "Travelling to " .. shop
	if job then
		assert(State.Console).Status(nil, plan.blender, "at Blender")
	else
		assert(State.Console).Status(nil, "Buying", plan.name, "at", shop)
	end
	local reached = Move(dest, shop)
	status = ""
	if not valid() then
		return false
	end
	if not reached or (State.Root.Position - dest).Magnitude > 9 then
		status = "Shop unreachable · retry in 60s"
		retry = os.clock() + 60
		return false
	end
	local check = Planner.Build()
	if job then
		local fresh = check.craft
		if
			valid()
			and fresh
			and check.name == plan.name
			and check.signature == plan.signature
			and fresh.key == job.key
			and fresh.count == job.count
			and fresh.recipe == job.recipe
			and fresh.destination == dest
		then
			status = Blender.Execute(fresh)
			retry = os.clock() + 15
		end
		return false
	end
	local pack = check.pack
	if
		not valid()
		or check.craft ~= nil
		or not check.ready
		or not pack
		or check.signature ~= plan.signature
		or check.slots ~= plan.slots
		or check.name ~= plan.name
	then
		return false
	end
	-- Until the inventory changes, never repeat a purchase with an unknown outcome.
	uncertain = check
	status = "Confirming " .. plan.name
	if Remotes.Event.ItemPackageEvent("Purchase", pack) == false then
		status = "Shop declined · retry in 60s"
		retry = os.clock() + 60
		uncertain = nil
		return false
	end
	local deadline = os.clock() + 4
	while valid() and os.clock() < deadline and not Planner.Confirmed(check) do
		task.wait(0.15)
	end
	if Planner.Confirmed(check) then
		finish(check)
	else
		status = "Waiting for inventory confirmation"
	end
	return false
end

Manager.Add("progression", function()
	if buying then
		return true
	end
	buying = true
	local ok, result = pcall(purchase)
	buying = false
	if not ok then
		retry = os.clock() + 60
		status = if uncertain then "Purchase unconfirmed · paused" else "Shop data unavailable"
		warn("Auto Progression", result)
		return true
	end
	return result
end, { "Passive" })

for _, key in
	{ "prog", "prog_blender", "prog_preview", "prog_slots", "prog_max_slots", "prog_reserve", "prog_materials" }
do
	Config.OnChange(key, refresh)
end
Config.OnChange("prog_route", function(_, _, loaded)
	if not loaded then
		Config.Set("prog_preview", true)
	end
	refresh()
end)
Config.OnChange("prog_reset", function()
	Config.Set("prog_preview", true)
	Config.Set("prog_route", "")
end)
const function copy(items: { string })
	setclipboard(table.concat(items, ", "))
	assert(State.Notify)("Auto Progression", "Copied " .. #items .. " items")
end
Config.OnChange("prog_export", function()
	local entries, reason = Route.Parse(Settings.prog_route)
	if entries then
		copy(entries)
	else
		assert(State.Notify)("Invalid route", reason or "Check item names")
	end
end)
Config.OnChange("prog_catalog", function()
	copy(Route.All)
end)
refresh()

Tasks.Add("progression_status", function()
	local lastBees = -1
	while State.Active do
		local ok, err = pcall(function()
			if uncertain and not buying and Planner.Confirmed(uncertain) then
				finish(uncertain)
			end
			if retry > 0 and os.clock() >= retry and not uncertain then
				retry = 0
				status = ""
			end
			local plan = Planner.Build()
			if lastBees ~= plan.bees then
				lastBees = plan.bees
				if Settings.prog and State.Bees ~= plan.bees and plan.bees > 0 then
					Field.Load()
				end
			end
			show(plan)
			if
				live()
				and Settings.autofarm
				and (plan.ready or plan.craft)
				and not buying
				and not uncertain
				and os.clock() >= math.max(nextCheck, retry)
				and State.Task1
				and State.Task1.Name == "set_field"
			then
				Manager.Cancel("progression", true, State.Task1, "Cancelled", true)
			end
		end)
		if not ok then
			label("status", "Waiting for shop data")
			if lastBees == -1 then
				warn("Auto Progression", err)
				lastBees = -2
			end
		end
		task.wait(if Settings.prog then 2 else 8)
	end
end)
return nil
