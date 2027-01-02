export type Schema = { read SchemaTab? }
export type ShowIf = {
	read Id: string | boolean,
	read Value: (string | boolean)?,
}

export type SchemaItem =
	SchemaSpace
	| SchemaLabel
	| SchemaButton
	| SchemaSwitch
	| SchemaDropdown
	| SchemaSlider
	| SchemaTextBox
	| SchemaColorPicker

export type TabOptions = {
	read Local: boolean?,
}

export type SchemaTab = {
	read Kind: "tab",
	read Title: string,
	read Icon: string,
	read Children: { read (SchemaFolder | SchemaNavBar)? },
	read ID: string?,
	read Options: TabOptions?,
}

export type SchemaNavBar = {
	read Kind: "navbar",
	read Title: string,
	read Children: { read SchemaFolder? },
}

export type FolderOptions = {
	read Right: boolean?,
	read Enabled: boolean?,
	read Enabled_D: boolean?,
	read InstantResize: boolean?,
	read Local: boolean?,
	read ShowIf: ShowIf?,
}

export type SchemaFolder = {
	read Kind: "folder",
	read Title: string,
	read Children: { read SchemaItem? }?,
	read Options: FolderOptions?,
}

export type SchemaSpace = {
	read Kind: "space",
	read Height: number?,
}

export type LabelOptions = {
	read Indent: boolean?,
	read ShowIf: ShowIf?,
}

export type SchemaLabel = {
	read Kind: "label",
	read Text: string,
	read ID: string?,
	read Options: LabelOptions?,
}

export type Confirm = string | (() -> string)

export type ButtonOptions = {
	read Confirm: Confirm?,
	read Local: boolean?,
	read ShowIf: ShowIf?,
}

export type SchemaButton = {
	read Kind: "button",
	read Title: string,
	read ID: string?,
	read Options: ButtonOptions?,
}

export type SwitchOptions = {
	read Confirm: Confirm?,
	read ConfirmOn: ("Enable" | "Disable" | "Both")?,
	read Tooltip: string?,
	read Settings: string?,
	read Indent: boolean?,
	read Cannon: boolean?,
	read Bee: boolean?,
	read Group: boolean?,
	read ShowIf: ShowIf?,
}

export type SchemaSwitch = {
	read Kind: "switch",
	read Title: string,
	read ID: string,
	read Default: boolean?,
	read Options: SwitchOptions?,
}

export type DropdownValues = { read string } | { read [string]: unknown }

export type DropdownOptions = {
	read Multiple: boolean?,
	read Blacklist: boolean?,
	read Clear: boolean?,
	read Start: string?,
	read Width: number?,
	read Full: boolean?,
	read Field: boolean?,
	read Planter: boolean?,
	read Drives: boolean?,
	read Indent: boolean?,
	read ShowIf: ShowIf?,
	read Values: (() -> DropdownValues)?,
}

export type SchemaDropdown = {
	read Kind: "dropdown",
	read Title: string,
	read ID: string,
	read Values: DropdownValues?,
	read Default: (string | { [string]: boolean? })?,
	read Options: DropdownOptions?,
}

export type SliderOptions = {
	read NoTextBox: boolean?,
	read Release: boolean?,
	read Scale: boolean?,
	read Step: number?,
	read Indent: boolean?,
	read ShowIf: ShowIf?,
}

export type SchemaSlider = {
	read Kind: "slider",
	read Title: string,
	read ID: string,
	read Min: number,
	read Max: number,
	read Default: number?,
	read Options: SliderOptions?,
}

export type TextBoxOptions = {
	read Number: boolean?,
	read Clear: boolean?,
	read Local: boolean?,
	read Width: number?,
	read Indent: boolean?,
	read ShowIf: ShowIf?,
}

export type SchemaTextBox = {
	read Kind: "textbox",
	read Title: string,
	read ID: string,
	read Default: (string | number)?,
	read Options: TextBoxOptions?,
}

export type ColorPickerOptions = {
	read ShowIf: ShowIf?,
}

export type SchemaColorPicker = {
	read Kind: "colorpicker",
	read Title: string,
	read ID: string,
	read Default: string?,
	read Options: ColorPickerOptions?,
}
