const Types = require("@s/types")

--FX
export type ShowerEventData = {
	read Target: Player,
	read Pos: Vector3,
}

export type ShowerData = {
	read Start: number,
	read End: number,
	Field: string?,
}

export type PetalEventData = {
	read ZoneName: string,
	read GoalPos: Vector3,
	read Duration: number,
	read Color: string?,
}

export type LobEventData = {
	read Caught: number?,
	read Bounce: number?,
	read ID: number?,
	read Start: Vector3?,
	read Goal: Vector3?,
	read Pos: Vector3?,
	read Velocity: Vector3?,
	read Gravity: number?,
	read FloorY: number?,
	read TopY: number?,
	read FlightTime: number?,
	read StartTime: number?,
	read GroundBounces: number?,
	read WallBounces: number?,
	read MayBounce: boolean?,
	read Icon: string?,
	read IconColor: Color3?,
	read Color: Color3?,
}

export type LobData = {
	End: number,
	Pos: Vector3,
	read Icon: string?,
	read Name: string,
	read IconColor: Color3?,
	FloorY: number?,
	Field: string?,
}

export type BubbleEventData = {
	read Action: string?,
	read ID: number,
	read Pos: Vector3,
	read Gold: boolean?,
	read Dur: number?,
}

export type BubbleData = {
	Field: string?,
	read Position: Vector3,
	read End: number,
	Gold: boolean?,
}

export type CogSawEventData = {
	read Pos1: Vector3,
	read Pos2: Vector3,
	read EndTime: number,
}

export type CogSawData = {
	read Start: Vector3,
	read EndPos: Vector3,
	read End: number,
}

export type CoconutEventData = {
	read Target: Player?,
	read Friendly: boolean?,
	read Radius: number,
	read Pos: Vector3,
	read FallDuration: number,
	read Dur: number,

	read Combo: boolean?,
	read Points: number?,
}

export type CoconutData = {
	read Start: number,
	read End: number,
	Field: string?,
}

export type ComboCoconutData = {
	read End: number,
	read Points: number,
	Field: string?,
}

export type TargetEventData = {
	read Action: string,
	read Player: Player?,
	read Pos: Vector3,
	read ID: number,
	read FEID: number,
	read Mark: boolean?,
}

export type TargetData = {
	read Field: string,
	read Position: Vector3,
	read End: number,
	read Mark: boolean?,
	Touched: boolean?,
}

export type FlameEventData = {
	read A: string,
	read PID: number,
	read P: Vector3,
	read T: number,
	read D: boolean?,
}

export type FlameData = {
	read Position: Vector3,
	Active: boolean,
	Dark: boolean?,
	End: number,
	Field: string?,
}

--Events
export type GuidingStarData = {
	Field: string?,
	Position: Vector3?,
}

export type GuidingStarEventData = {
	read Action: string,
	read Type: string,
	read Zone: string,
	read BoundingBox: { read Min: Vector3, read Max: Vector3 }?,
}

export type FuzzbombData = {
	read Plane: BasePart,
	Field: string?,
}

export type ParticlesState = {
	Avoid: Types.AvoidMap,
	Shower: { [Vector3]: ShowerData? },
	Lob: { [number]: Types.LobData? },
	Bubble: { [number]: BubbleData? },
	CogSaw: { [CogSawData]: boolean? },
	Flame: { [Vector3]: FlameData? },

	CrabCoconut: { [Vector3]: CoconutData? },
	ComboCoconut: { [Vector3]: ComboCoconutData? },
	Coconut: { [Vector3]: CoconutData? },

	Precise: { [number]: TargetData? },
	PreciseGroup: { [number]: number? },
	PreciseCollected: { [number | Instance | Vector3]: boolean? },

	Guiding: { [Instance | string]: GuidingStarData? },
	Fuzzbomb: { [Instance]: FuzzbombData? },
}

return function(items: Types.ItemsState)
	items.Avoid = {}

	--FX
	items.Shower = {}
	items.Lob = {}
	items.Bubble = {}
	items.CogSaw = {}
	items.Flame = {}

	items.CrabCoconut = {}
	items.ComboCoconut = {}
	items.Coconut = {}

	items.Precise = {}
	items.PreciseGroup = {}
	items.PreciseCollected = {}

	--Events
	items.Guiding = {}
	items.Fuzzbomb = {}
end
