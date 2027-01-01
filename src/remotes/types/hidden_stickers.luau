export type HiddenSticker = {
	read Type: string,
	read ID: number,
	read Part: BasePart & {
		read ClickDetector: ClickDetector,
	},
}
