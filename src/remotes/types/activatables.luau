export type ButtonColor = "Red"

export type ButtonFn =
	((kind: "Hives", text: true?, player: Player, platform: Instance) -> (string, ButtonColor?, boolean?))
	& ((kind: "Hives", text: false?, player: Player, platform: Instance) -> string?)
	& ((kind: "NPCs", text: true?, player: Player, npc: Instance?) -> string?)
	& ((kind: "NPCs", text: false?, player: Player, npc: Instance?) -> string?)
	& ((kind: "Toys", text: true?, player: Player, toy: Instance) -> (string, ButtonColor?, boolean?, boolean?))
	& ((kind: "Toys", text: false?, player: Player, toy: Instance) -> ())
	& ((kind: "Runes", text: true, player: Player, rune: Instance) -> (string?, ButtonColor?, boolean?))
	& ((kind: "Runes", text: false?, player: Player, rune: Instance) -> ())
