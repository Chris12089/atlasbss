const Types = require("@s/types")
const Player = require("@s/services").LocalPlayer
const Listeners = require("@s/core/listeners")

export type _G = {
	atlas: ScreenGui?,
	loading: boolean?,

	read dev: boolean?,
	read hive: number?,
	read disable_hive: boolean?,
}

export type RootPart = BasePart & {
	read RootAttachment: Attachment,
}

export type SelectedProfile = {
	UserId: string?,
	Username: string,
	Autoload: string,
}

export type AvoidMap = {
	[Vector3 | BasePart]: number?,
}

export type TaskSkipCondition =
	"NoFarm"
	| "NoField"
	| "IgnoreTokenLink"
	| "IgnorePrio"
	| "NoWait"
	| "SkipConvert"
	| "SkipSprinklers"
	| "SkipFlower"
	| "SkipMask"
	| "SkipMats"
	| "SkipAvoidMobs"
	| "SkipStatus"
	| "ComboField"
	| "Passive"
	| "Avoid"
	| "Origin"
	| "Range"

export type TaskCancelKey = "Cancelled" | "Cancelled2"

export type Context = {
	[TaskSkipCondition | TaskCancelKey]: boolean?,
	Avoid: AvoidMap?,
	--- Mobs that walk around, with a range: a walk that would come that close to one is given up.
	AvoidMobs: { [BasePart]: number }?,
	Origin: Vector3?,
	Range: number?,

	Priority: number?,
	XFlame: boolean?,

	--materials
	Gumdrops: boolean?,

	--puffs
	OneSprinkler: Vector3?,

	--tokens
	IgnorePrioBuff: boolean?,
	IgnoreHeight: boolean?,
	LootOnly: boolean?,
	LootTreats: boolean?,

	Precise: {
		ID: number,
		Action: string,
		Pos: Vector3,
	}?,

	X: number?,
	Y: number?,
	Z: number?,
	OriginX: number?,
	OriginZ: number?,

	RangeSquared: number?,
	DistSquared: number?,

	CheckOverlap: boolean?,
	Pos: Vector3?,

	Bucket: Types.TokenBucket?,
	ID: number?,
}

export type State = {
	read Context: Types.Context,
	Active: boolean,
	Bees: number,

	Character: Model,
	Humanoid: Humanoid,
	Root: RootPart,

	ActiveConfig: string,
	SelectedConfig: string,
	SelectedProfile: SelectedProfile,

	Desktop: boolean?,
	SelectedTab: { Name: string, Index: number }?,

	Task1: Types.Task?,
	Task2: Types.Task?,
	Status: string?,

	Field: BasePart?,
	FieldPosition: Vector3?,
	FieldName: string?,
	FieldSize: Vector3?,

	FarmingField: BasePart?,
	FarmingFieldName: string?,
	SprinklersField: string?,
	SprinklersSpot: Vector3?,

	StopDig: boolean?,
	Gyro: BodyGyro?,

	Console: Types.Console?,
	Notify: Types.Notify?,
}

const character = Player.Character or Player.CharacterAdded:Wait() :: Model
const humanoid = character:WaitForChild("Humanoid") :: Humanoid
const root = character:WaitForChild("HumanoidRootPart") :: RootPart

const State: State = {
	Context = {},
	Active = true,
	Bees = 0,

	Character = character,
	Humanoid = humanoid,
	Root = root,

	ActiveConfig = "default",
	SelectedConfig = "default",
	SelectedProfile = {
		UserId = tostring(Player.UserId),
		Username = Player.Name,
		Autoload = "default",
	},
}

const function died()
	State.SprinklersField = nil
	State.SprinklersSpot = nil
	State.Context.Cancelled = true
end

const function set_state(character: Model)
	const humanoid = character:WaitForChild("Humanoid") :: Humanoid
	const root = character:WaitForChild("HumanoidRootPart") :: RootPart
	Listeners.Add("died", humanoid.Died:Connect(died))

	State.Character = character
	State.Humanoid = humanoid
	State.Root = root
end

Listeners.Add("died", humanoid.Died:Connect(died))
Listeners.Add("character", Player.CharacterAdded:Connect(set_state))
return State
