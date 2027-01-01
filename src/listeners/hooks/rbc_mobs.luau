const Types = require("@s/types")
const StateConfig = require("@s/core/config").State

const State = require("@s/state")
const Context = State.Context

const Remotes = require("@s/remotes")
const LocalAnimation = Remotes.LocalAnimation
const Events = Remotes.Events

const StateHooks = require("@s/listeners/state")
const Hooks = StateHooks.List
const Items = StateHooks.Items

const func_move = getconnections(Events.FlyingEntityMove.OnClientEvent)[1].Function
const func_move_to_part = getconnections(Events.FlyingEntityMoveToPart.OnClientEvent)[1].Function
const func_create = getconnections(Events.FlyingEntityCreate.OnClientEvent)[1].Function
const func_destroy = getconnections(Events.FlyingEntityDestroy.OnClientEvent)[1].Function

const RbcMobsIdToBucket = Items.RbcMobsIdToBucket
const GoldCog = Items.GoldCog

const Cog = Items.Cog
const CogTurret = Items.CogTurret
const Mech = Items.Mech
const MegaMech = Items.MegaMech
const PartyCog = Items.PartyCog
const PartyCogTurret = Items.PartyCogTurret
const PartyMech = Items.PartyMech
const PartyMegaMech = Items.PartyMegaMech

const function on_move(id: number, ...: unknown)
	local entity = Remotes.FlyingEntitiesByID[id] :: Types.Entity?
	if entity then
		const type_name = entity.TypeName
		if type_name ~= "Bee" or not StateConfig.hide_bees then
			--original function
			(entity :: any):MoveTo(...)
		end

		if (type_name == "Cogmower" or type_name == "Cogturret") and State.Status == "farm" then
			const task1 = State.Task1
			if task1 and task1.Name == "rbc" then
				Context.Cancelled2 = true
			end
		end
	end
end

const function on_move_to_part(
	id: number,
	part: unknown,
	offset: unknown,
	distance: unknown,
	match_ground: unknown,
	...: unknown
)
	local entity = Remotes.FlyingEntitiesByID[id] :: Types.Entity?
	if entity then
		const type_name = entity.TypeName
		if type_name ~= "Bee" or not StateConfig.hide_bees then
			--original function, it swaps these two as well
			(entity :: any):MoveToPart(part, offset, match_ground, distance, ...)
		end

		if (type_name == "Cogmower" or type_name == "Cogturret") and State.Status == "farm" then
			const task1 = State.Task1
			if task1 and task1.Name == "rbc" then
				Context.Cancelled2 = true
			end
		end
	end
end

const function on_create(id: number, pos: Vector3?, facing: Vector3?, data: Types.EntityData)
	--original function
	const instance = Remotes.CreateLocalFlyingEntity(id, pos, facing, data)
	local type_name = data.TypeName

	if type_name ~= "Bee" then
		local params = data.ClientParams
		-- stylua: ignore
		local bucket = (
			type_name == "Cogmower" and (params and (params.Gold and GoldCog or (params.Party and PartyCog)) or Cog)
			or type_name == "Cogturret" and (params and (params.Party and PartyCogTurret) or CogTurret)
			or type_name == "Mechsquito" and (params and (params.Party and PartyMech or Mech) or Mech)
			or type_name == "Mega Mechsquito" and (params and (params.Party and PartyMegaMech or MegaMech) or MegaMech)
		)

		if bucket then
			bucket[id] = instance
			RbcMobsIdToBucket[id] = bucket
		end
	end
end

const function on_destroy(id: number): ...unknown
	local entity = Remotes.FlyingEntitiesByID[id] :: Types.Entity?
	if entity then
		if entity.TypeName ~= "Bee" then
			local bucket = RbcMobsIdToBucket[id]
			if bucket then
				bucket[id] = nil
				RbcMobsIdToBucket[id] = nil
			end
		end

		--original function
		(entity :: any):Destroy()
	end
end

-- stylua: ignore
const instances_map, modules = {}, {
	"LocalCogmowers",
	"LocalCogturrets",
	"LocalMechsquitos",
	"LocalMegaMechsquitos",
}

for _, module in modules do
	const m = (require :: any)((LocalAnimation :: any)[module])
	instances_map[module] = debug.getupvalue(m.Init, 1)
end

const TYPE_BUCKETS = {
	Cogmower = Cog,
	Cogturret = CogTurret,
	Mechsquito = Mech,
	["Mega Mechsquito"] = MegaMech,
}

--- The lists above can be empty, so the entities that already exist are read from the game's own table
const function get_existing_entities()
	const gold_model = workspace:FindFirstChild("Gold Cogmower")
	const gold_part = if gold_model and gold_model:IsA("Model") then gold_model.PrimaryPart else nil

	for id, entity in Remotes.FlyingEntitiesByID :: { [number]: Types.Entity } do
		const bucket = TYPE_BUCKETS[entity.TypeName]
		if not bucket or RbcMobsIdToBucket[id] then
			continue
		end

		const part = entity.Part
		const is_gold = gold_part ~= nil and part ~= nil and (part.Position - gold_part.Position).Magnitude < 4
		const target: Types.RbcMobsBucket = if is_gold and bucket == Cog then GoldCog else bucket

		target[id] = entity
		RbcMobsIdToBucket[id] = target
	end
end

const function get_existing()
	get_existing_entities()

	for _, map in instances_map do
		for _, instance in map do
			const name = instance.Model.Name
			const party = string.find(name, "Party")
			const gold = string.find(name, "Gold")

			const bucket = (
				string.find(name, "Cogmower") and (gold and GoldCog or (party and PartyCog) or Cog)
				or string.find(name, "Cogturret") and (party and PartyCogTurret or CogTurret)
				or string.find(name, "Mechsquito") and (party and PartyMech or Mech)
				or string.find(name, "Mega Mechsquito") and (party and PartyMegaMech or MegaMech)
			)

			if bucket then
				const id = instance.Entity.ID
				--the same value on_create stores
				bucket[id] = instance.Entity
				RbcMobsIdToBucket[id] = bucket
			end
		end
	end
end

return function(enabled: Types.ConfigValue?)
	if func_move and func_move_to_part and func_create and func_destroy then
		const hooked = isfunctionhooked(func_move)

		if not enabled then
			if hooked then
				for _, func in { func_move, func_move_to_part, func_create, func_destroy } do
					restorefunction(func)
					Hooks[func] = nil
				end
			end

			table.clear(RbcMobsIdToBucket)
			table.clear(GoldCog)

			table.clear(Cog)
			table.clear(CogTurret)
			table.clear(Mech)
			table.clear(MegaMech)

			table.clear(PartyCog)
			table.clear(PartyCogTurret)
			table.clear(PartyMech)
			table.clear(PartyMegaMech)
		elseif not hooked then
			get_existing()

			hookfunction(func_move, newcclosure(on_move))
			Hooks[func_move] = true

			hookfunction(func_move_to_part, newcclosure(on_move_to_part))
			Hooks[func_move_to_part] = true

			hookfunction(func_create, newcclosure(on_create))
			Hooks[func_create] = true

			hookfunction(func_destroy, newcclosure(on_destroy))
			Hooks[func_destroy] = true
		end
	end
end
