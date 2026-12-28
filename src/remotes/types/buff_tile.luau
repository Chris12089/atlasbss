export type BuffTile = {
	TimerStart: number,
	TimerDur: number,
	Combo: number,
	Obj: Frame & {
		BG: (Frame & {
			Bar: Frame?,
		})?,
	},
}
