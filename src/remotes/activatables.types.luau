export type ButtonColor = "Red"

export type Activatable<T> = {
	Search: (player: Player) -> T?,
	ButtonText: (player: Player, target: T) -> (string?, ButtonColor?, boolean?),
	ButtonEffect: (player: Player, target: T) -> unknown,
}

export type ButtonFn =
	((kind: "Hives", text: true, player: Player, platform: Instance) -> (string, ButtonColor?, boolean?))
	& ((kind: "Hives", text: false?, player: Player, platform: Instance) -> string?)
	& ((kind: "NPCs", text: true?, player: Player, npc: Instance?) -> string?)
	& ((kind: "NPCs", text: false?, player: Player, npc: Instance?) -> string?)
	& ((kind: "Toys", text: true?, player: Player, toy: Instance) -> (string, ButtonColor?, boolean?, boolean?))
	& ((kind: "Toys", text: false?, player: Player, toy: Instance) -> ())
