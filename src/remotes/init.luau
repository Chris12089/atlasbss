const Types = require("@s/types")
const Services = require("@s/services")
const SecureCall = require("@s/remotes/secure_call")

const ReplicatedStorage = game:GetService("ReplicatedStorage")
const IsBeesmas = Services.ReplicatedFirst.IsBeesmas.Value
const Activatables = ReplicatedStorage.Activatables
const Player = Services.LocalPlayer

const Events = ReplicatedStorage.Events
const ClientCall = require(Events).ClientCall

const ClientStatCache = require(ReplicatedStorage.ClientStatCache)
const StatTools2 = require(ReplicatedStorage.StatTools)
const StatModifiers = require(ReplicatedStorage.StatModifiers)

const BuffTile = require(ReplicatedStorage.Gui.TileDisplay.BuffTile)
const ClientMonsterTools = require(ReplicatedStorage.ClientMonsterTools)
const LocalPlanters = require(ReplicatedStorage.LocalPlanters).CheckForNearbyHarvestablePlanters
const StickerModule = require(ReplicatedStorage.Stickers.StickerTypes)

const CameraTools = require(ReplicatedStorage.CameraTools)
const LocalFlyingEntity = require(ReplicatedStorage.LocalFlyingEntity).new

const StickerStack = require(ReplicatedStorage.StickerStack)
const StickerStackMachine = require(ReplicatedStorage.StickerStack.StickerStackMachine)

const LocalAnimation = ReplicatedStorage.LocalAnimation
const LocalBees = require(LocalAnimation.LocalBees) :: any

const LocalRunes = require(ReplicatedStorage.LocalRunes)
const Quests = require(ReplicatedStorage.Quests)
const NPCs = require(ReplicatedStorage.NPCs)
const GateReqs = {}

const activatables_fns = {
	Hives = require(Activatables.Hives),
	NPCs = require(Activatables.NPCs),
	Runes = require(Activatables.Runes),
	Shops = require(Activatables.Shops),
	Toys = require(Activatables.Toys),
}

const Button: Types.ButtonFn = function(kind: string, text: boolean?, ...: unknown): ...unknown
	const action = if text then "ButtonText" else "ButtonEffect"
	return SecureCall(activatables_fns[kind][action], Activatables, ...)
end :: any

const function Cache(): Types.ClientStatCache
	return debug.getupvalue(ClientStatCache.Get, 1)
end

const StatTools: Types.StatTools = setmetatable({}, {
	__index = function(_, name: string)
		return function(data: Types.ClientStatCache?, ...: unknown): ...unknown
			const fn = (StatTools2 :: any)[name]
			return SecureCall(fn, ReplicatedStorage.ClientStatCache, data or Cache(), ...)
		end
	end,
}) :: any

const Event: Types.Events = setmetatable({}, {
	__index = function(_, name: string)
		return function(...: unknown): ...unknown
			return SecureCall(ClientCall, ReplicatedStorage.ClientStatTools, name, ...)
		end
	end,
}) :: any

const buffs = debug.getupvalue(BuffTile.GetBuffTile, 1).TilesByTag
const buffs_permanent = debug.getupvalue(BuffTile.GetBuffTile, 2).TilesByTag

const function GetBuffInfo(name: string, permanent: boolean?): (number?, number?)
	if permanent then
		const tile = buffs_permanent[name]
		if tile then
			return tile.TimerStart, tile.Combo
		end
	else
		const tile = buffs[name]
		if tile then
			return tile.TimerStart, tile.Combo
		end
	end
	return nil, nil
end

const function GetBuffTile(name: string): Types.BuffTile?
	return buffs[name]
end

const function IsPlayerFrozen(): boolean
	return CameraTools.PlayerFrozen
end

const function IsGateOpen(gate_name: string, data: Types.ClientStatCache): boolean
	local reqs = GateReqs[gate_name]
	if not reqs then
		const gate = workspace.Toys:FindFirstChild(gate_name)
		const module = if gate then gate:FindFirstChild("HideRequirements") else nil

		if module then
			const stat_reqs = require(module) :: { Types.StatReq }

			reqs = stat_reqs
			GateReqs[gate_name] = stat_reqs
		end
	end

	if reqs then
		return StatTools.CheckReqs(data, reqs)
	end
	return false
end

const function GetMobCooldown(mob: string): number?
	const cooldown = SecureCall(
		ClientMonsterTools.GetSpawnerCooldown,
		ReplicatedStorage.ClientScripts.Listeners.MonsterListener,
		mob
	)

	if not cooldown then
		return nil
	end

	const last = Cache().MonsterTimes[mob]
	if type(last) ~= "number" then
		return 0
	end

	const now = workspace:GetServerTimeNow()
	return math.max(0, cooldown - (now - last))
end

const function IsMobReady(mob: string): boolean
	const remaining = GetMobCooldown(mob)
	return remaining ~= nil and remaining <= 0
end

const function QuestProgress(
	tasks: index<Types.Quest, "Tasks">,
	data: Types.ClientStatCache,
	start_values: { number },
	name: string
): { [number]: { number } }
	return SecureCall(
		Quests.GetProgression,
		ReplicatedStorage.Quests,
		Quests.GetProgression,
		tasks,
		data,
		start_values,
		name
	)
end

const function GetNextEventPhase(name: string, data: Types.ClientStatCache): (number?, string?)
	return SecureCall(NPCs.GetNextEventPhase, ReplicatedStorage.NPCs, name, data)
end

const function ResolveOverrideEvent(name: string): (Types.NpcOverrideEvent?, string?)
	return SecureCall(NPCs.ResolveOverrideEvent, ReplicatedStorage.NPCs, name)
end

const function GetPlanters(): { Types.Planter }
	return debug.getupvalue(LocalPlanters, 1)
end

const function GetStackCooldown(data: Types.ClientStatCache): number
	const mods: { Types.StatModifier } =
		SecureCall(StatModifiers.GetModsBySource, ReplicatedStorage.StatModifiers, data, StickerStack.BUFF_NAME)

	const boost = mods[1]
	return if boost then math.max(0, boost.Dur - (workspace:GetServerTimeNow() - boost.Start)) else 0
end

const function GetStackStickers(data: Types.ClientStatCache): { Types.StickerFile }
	return SecureCall(StickerStack.GetDonatableStickerFiles, ReplicatedStorage.StickerStack, data)
end

const function GetStickerType(file: Types.StickerFile): Types.Sticker?
	return SecureCall(StickerModule.GetByID, ReplicatedStorage.Stickers.StickerTypes, file.TypeID)
end

const function ListenToStack()
	SecureCall(StickerStackMachine.InitListeners, ReplicatedStorage.StickerStack.StickerStackMachine)
end

const function HasRuneCombo(model: Model): boolean
	return SecureCall(LocalRunes.FindCombo, Activatables, Player, model) ~= nil
end

const function CreateLocalFlyingEntity(
	id: number,
	pos: Vector3?,
	facing: Vector3?,
	data: Types.EntityData
): Types.Entity
	return SecureCall(LocalFlyingEntity, ReplicatedStorage.LocalFlyingEntity, id, pos, facing, data)
end

return {
	SecureCall = SecureCall,
	IsBeesmas = IsBeesmas,
	Events = Events,

	Button = Button,
	Cache = Cache,
	StatTools = StatTools,
	Event = Event,

	GetBuffInfo = GetBuffInfo,
	GetBuffTile = GetBuffTile,

	IsPlayerFrozen = IsPlayerFrozen,
	IsGateOpen = IsGateOpen,

	GetMobCooldown = GetMobCooldown,
	IsMobReady = IsMobReady,

	--for rbc mobs
	LocalAnimation = LocalAnimation,
	CreateLocalFlyingEntity = CreateLocalFlyingEntity,
	FlyingEntitiesByID = debug.getupvalue(require(ReplicatedStorage.LocalFlyingEntity).new, 1),

	--for runes
	Runes = debug.getupvalue(LocalRunes.FindRune, 3) :: { [number]: Types.Rune },
	RunesConfig = require(ReplicatedStorage.Runes).Config :: Types.RunesConfig,
	HasRuneCombo = HasRuneCombo,

	--for planters
	GetPlanters = GetPlanters,
	PlanterTypes = debug.getupvalue(require(ReplicatedStorage.PlanterTypes).GetTypes, 1) :: Types.PlanterTypes,

	--for autodig
	LocalCollect = require(ReplicatedStorage.Collectors.LocalCollect),

	--for .PlayerFrozen and .DisablePlayerMovement()
	CameraTools = require(ReplicatedStorage.CameraTools),

	--for getting scene upvalue
	CameraCutScenes = require(ReplicatedStorage.CameraTools.CameraCutScenes).ZoomDisplay,

	--for getting game upvalue
	MemoryMatchManager = require(ReplicatedStorage.MemoryMatchManager).SetActiveGame,
	MemoryMatchGameTypes = require(ReplicatedStorage.MemoryMatchGameTypes),

	--for stickers
	StickerModule = StickerModule,
	StickerTypes = debug.getupvalue(StickerModule.GetTypes, 1) :: Types.Stickers,
	HiddenStickers = debug.getupvalue(require(ReplicatedStorage.Stickers.HiddenStickers).ClientInit, 1) :: { Types.HiddenSticker },

	STACK_TICKET_COST = StickerStack.BOOST_TICKET_COST :: number,
	GetStackCooldown = GetStackCooldown,
	GetStackStickers = GetStackStickers,
	GetStickerType = GetStickerType,
	ListenToStack = ListenToStack,

	--for IsAnimating upvalue
	StickerPrinterAnimator = require(ReplicatedStorage.Stickers.StickerPrinters.StickerPrinterAnimator),

	--for making types
	--StatReqs = debug.getupvalue(require(ReplicatedStorage.StatReqs).Get, 1) :: Types.StatReqs,

	EggTypes = debug.getupvalue(require(ReplicatedStorage.EggTypes).Get, 1) :: Types.EggTypes,

	--for webhook
	BeequipTypes = debug.getupvalue(require(ReplicatedStorage.Beequips.BeequipTypes).GetTypes, 1) :: Types.BeequipTypes,
	CyclingShop = debug.getupvalue(require(ReplicatedStorage.ShopTools.CyclingShopTools).GetCache, 1) :: Types.CyclingShops,

	--for quests
	Collectors = debug.getupvalue(require(ReplicatedStorage.Collectors).Get, 1) :: Types.Collectors,
	NPCData = debug.getupvalue(NPCs.Get, 1) :: Types.Npcs,
	QuestData = debug.getupvalue(Quests.Get, 1) :: Types.Quests,

	--for claiming quests
	StickersTaken = require(ReplicatedStorage.Gui.StickerGiveWarning).StickersTaken,
	QuestProgress = QuestProgress,

	ResolveOverrideEvent = ResolveOverrideEvent,
	GetNextEventPhase = GetNextEventPhase,

	--for antilag
	LocalBees = LocalBees,
	UpdateFieldBoostParticles = require(ReplicatedStorage.LocalFlowerTools).UpdateFieldBoostParticles,
}
