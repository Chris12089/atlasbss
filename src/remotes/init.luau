const Types = require("@s/types")
const Services = require("@s/services")
const SecureCall = require("@s/remotes/secure_call")

const ReplicatedStorage = game:GetService("ReplicatedStorage")
const Activatables = ReplicatedStorage.Activatables
const LocalAnimation = ReplicatedStorage.LocalAnimation

const Events = ReplicatedStorage.Events
const ClientCall = require(Events).ClientCall

const ClientStatCache = require(ReplicatedStorage.ClientStatCache)
const StatTools2 = require(ReplicatedStorage.StatTools)

const BuffTile = require(ReplicatedStorage.Gui.TileDisplay.BuffTile)
const ClientMonsterTools = require(ReplicatedStorage.ClientMonsterTools)
const LocalPlanters = require(ReplicatedStorage.LocalPlanters).CheckForNearbyHarvestablePlanters
const PlanterTypes = require(ReplicatedStorage.PlanterTypes) :: {
	read Get: (string) -> Types.PlanterType?,
}
const IsBeesmas = Services.ReplicatedFirst.IsBeesmas.Value

const CameraTools = require(ReplicatedStorage.CameraTools)
const LocalFlyingEntity = require(ReplicatedStorage.LocalFlyingEntity).new

const Quests = require(ReplicatedStorage.Quests)
const NPCs = require(ReplicatedStorage.NPCs)
const MemoryMatchModule = require(ReplicatedStorage.MemoryMatchManager) :: {
	read InitListeners: () -> (),
	read SetActiveGame: (...any) -> ...any,
}
const GateReqs = {}

const activatables_fns = {
	Hives = require(Activatables.Hives),
	NPCs = require(Activatables.NPCs),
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

const function CloseRBCPrompt()
	pcall(function()
		const mask = ReplicatedStorage.Gui.RoboBearGui
		const gui = require(mask) :: { ClosePromptBox: () -> () }
		SecureCall(gui.ClosePromptBox, mask)
	end)
	pcall(function()
		const mask = ReplicatedStorage.MusicPlayer
		const player = require(mask) :: { SetClientOverrideSong: (string?) -> () }
		SecureCall(player.SetClientOverrideSong, mask, nil)
	end)
end

const function IsGateOpen(gate_name: string, data: Types.ClientStatCache): boolean
	local reqs = GateReqs[gate_name]
	if not reqs then
		const gate = workspace.Gates:FindFirstChild(gate_name)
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

const function GetPlanters(): { Types.PlanterData }
	const ok, data = pcall(debug.getupvalue, LocalPlanters, 1)
	return if ok and type(data) == "table" then data else {}
end

const function IsMobReady(mob: string): boolean
	const cooldown = SecureCall(
		ClientMonsterTools.GetSpawnerCooldown,
		ReplicatedStorage.ClientScripts.Listeners.MonsterListener,
		mob
	)

	if not cooldown then
		return false
	end

	const last = Cache().MonsterTimes[mob]
	const now = workspace:GetServerTimeNow()
	return type(last) ~= "number" or now - last > cooldown
end

const function NPCPhase(name: string, data: Types.ClientStatCache): (number?, string?)
	return SecureCall(NPCs.GetNextEventPhase, ReplicatedStorage.NPCs, name, data)
end

const function NPCOverride(name: string): (Types.NpcOverrideEvent?, string?)
	return SecureCall(NPCs.ResolveOverrideEvent, ReplicatedStorage.NPCs, name)
end

const function QuestProgress(
	tasks: index<Types.Quest, "Tasks"> | { Types.RBCQuestTask },
	data: Types.ClientStatCache,
	start_values: { number }?,
	name: string?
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

const Badges = require(ReplicatedStorage.Badges) :: {
	read GetOrderedSets: () -> { { Name: string, Count: number?, Task: { Type: string?, Zone: string? }? } },
	read GetSetData: (
		name: string,
		data: Types.ClientStatCache
	) -> {
		Collectible: boolean?,
		LastTier: number?,
		NextTier: number?,
		CurrentAmount: number?,
		GoalAmount: number?,
	}?,
}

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
	Badges = Badges,

	IsPlayerFrozen = IsPlayerFrozen,
	CloseRBCPrompt = CloseRBCPrompt,
	IsGateOpen = IsGateOpen,
	IsMobReady = IsMobReady,

	--for rbc
	BeeTypes = require(ReplicatedStorage.BeeTypes) :: {
		read Get: (self: any, name: string) -> { ColorType: string?, Tastes: { Treats: { Likes: { string }? }? }? }?,
	},
	AutoJellyTools = require(ReplicatedStorage.AutoJellyTools) :: {
		read GetSettings: (
			data: Types.ClientStatCache
		) -> { BeeType: string?, Gifted: boolean?, Legendary: boolean?, Mythic: boolean?, Mutation: boolean? },
		read IsOn: (settings: any) -> boolean,
	},
	RBCUpgrades = require(ReplicatedStorage.RBCUpgrades) :: {
		read GetUpgrades: (
		) -> {
			[string]: {
				MaxStacks: number?,
				BuffMods: { { Type: string, Op: string?, Value: number?, MinValue: number?, MaxValue: number? } }?,
			},
		},
	},
	--for rbc mobs
	LocalAnimation = LocalAnimation,
	CreateLocalFlyingEntity = CreateLocalFlyingEntity,
	FlyingEntitiesByID = debug.getupvalue(require(ReplicatedStorage.LocalFlyingEntity).new, 1),

	--for planters upvalue
	LocalPlanters = LocalPlanters,
	GetPlanters = GetPlanters,
	PlanterTypes = PlanterTypes,

	--for autodig
	ClickManager = ReplicatedStorage.ClickManager,
	LocalCollect = require(ReplicatedStorage.Collectors.LocalCollect),

	--for .PlayerFrozen and .DisablePlayerMovement()
	CameraTools = require(ReplicatedStorage.CameraTools),

	--for getting scene upvalue
	CameraCutScenes = require(ReplicatedStorage.CameraTools.CameraCutScenes).ZoomDisplay,

	--for getting game upvalue
	MemoryMatchModule = MemoryMatchModule,
	MemoryMatchManager = MemoryMatchModule.SetActiveGame,
	MemoryMatchGameTypes = require(ReplicatedStorage.MemoryMatchGameTypes),

	--for stickers
	StickerTypes = debug.getupvalue(require(ReplicatedStorage.Stickers.StickerTypes).GetTypes, 1) :: Types.Stickers,
	GetStickerTypeByID = require(ReplicatedStorage.Stickers.StickerTypes).GetByID :: (number | string) -> Types.Sticker?,
	StickerFile = require(ReplicatedStorage.Stickers.StickerFile) :: {
		read FromData: (raw: { number }) -> Types.StickerFile,
	},
	GetBeequipType = require(ReplicatedStorage.Beequips.BeequipTypes).Get :: (string) -> { DisplayName: string? }?,
	GetEggType = require(ReplicatedStorage.EggTypes).Get :: (
		string
	) -> {
		DisplayName: string?,
		Title: string?,
		TreatValue: number?,
		AlwaysUse1: boolean?,
		Usable: boolean?,
		UseCooldown: number?,
		DonatableToWindShrine: boolean?,
		ValidBees: { string }?,
	}?,
	BlenderRecipe = require(ReplicatedStorage.BlenderRecipes).Get :: (
		string
	) -> {
		Ingredients: { { Category: string, Type: string, Amount: number } },
		Requirements: { Types.StatReq }?,
		Time: number?,
	}?,
	HiveNear = require(ReplicatedStorage.HiveReach).IsNear :: (Player, number?) -> boolean,
	StickerStack = require(ReplicatedStorage.StickerStack) :: {
		read GetDonatableStickerFiles: (data: Types.ClientStatCache) -> { Types.StickerFile },
		read IsOffCooldown: (data: Types.ClientStatCache) -> boolean,
	},
	StickerStackMachine = require(ReplicatedStorage.StickerStack.StickerStackMachine) :: {
		read IsAnimating: () -> boolean,
		read InitListeners: () -> (),
	},

	--for IsAnimating upvalue
	StickerPrinterAnimator = require(ReplicatedStorage.Stickers.StickerPrinters.StickerPrinterAnimator),

	--for making types
	--StatReqs = debug.getupvalue(require(ReplicatedStorage.StatReqs).Get, 1) :: Types.StatReqs,

	--for amulets
	Amulets = require(ReplicatedStorage.Amulets) :: {
		read GetGroup: (name: string) -> string?,
		read ModsDescription: (amulet: Types.AmuletData) -> string,
	},
	RewardsPopUp = require(ReplicatedStorage.Gui.RewardsPopUp) :: {
		read Close: () -> (),
	},

	--for quests
	Collectors = debug.getupvalue(require(ReplicatedStorage.Collectors).SyncStats, 1) :: Types.Collectors,
	NPCData = debug.getupvalue(NPCs.Get, 1) :: Types.Npcs,
	NPCPhase = NPCPhase,
	NPCOverride = NPCOverride,
	QuestData = debug.getupvalue(Quests.Get, 1) :: Types.Quests,
	QuestProgress = QuestProgress,

	--for antilag
	LocalBees = (require(LocalAnimation.LocalBees) :: any).UpdateAppearance,
	UpdateFieldBoostParticles = require(ReplicatedStorage.LocalFlowerTools).UpdateFieldBoostParticles,
}
