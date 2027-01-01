const Types = require("@s/types")

--- `id`: The action that opens the tab, if it is shown in a window of its own.
--- `options`: `Local` (keep it off the dashboard).
const function tab(
	title: string,
	icon: string,
	children: { read (Types.SchemaFolder | Types.SchemaNavBar)? },
	id: string?,
	options: Types.TabOptions?
): Types.SchemaTab
	return {
		Kind = "tab",
		ID = id,
		Title = title,
		Icon = icon,
		Children = children,
		Options = options,
	}
end

const function nav_bar(title: string, children: { read Types.SchemaFolder? }): Types.SchemaNavBar
	return {
		Kind = "navbar",
		Title = title,
		Children = children,
	}
end

--- `options`: `Right` (right column when available), `Enabled` (start open),
--- `Enabled_D` (start open on desktop only), `Local` (keep it off the dashboard),
--- `ShowIf` (when to show).
const function folder(
	title: string,
	children: { Types.SchemaItem? }?,
	options: Types.FolderOptions?
): Types.SchemaFolder
	return {
		Kind = "folder",
		Title = title,
		Children = children,
		Options = options,
	}
end

const function space(height: number?): Types.SchemaSpace
	return {
		Kind = "space",
		Height = height,
	}
end

--- `options`: `Indent`, `ShowIf` (when to show).
const function label(text: string, id: string?, options: Types.LabelOptions?): Types.SchemaLabel
	return {
		Kind = "label",
		Text = text,
		ID = id,
		Options = options,
	}
end

--- `options`: `Confirm` (`string | (() -> string)`, requires a second click within 4 seconds),
--- `Local` (keep it off the dashboard), `ShowIf` (when to show).
const function button(title: string, id: string?, options: Types.ButtonOptions?): Types.SchemaButton
	return {
		Kind = "button",
		Title = title,
		ID = id,
		Options = options,
	}
end

--- `options`: `Confirm` (`string | (() -> string)`), `ConfirmOn` (`"Enable"`, `"Disable"` or `"Both"` - default),
--- `Tooltip` (`string`), `Indent` (`boolean`), `Settings` (action ID for the right-side gear),
--- `Cannon`, `Bee`, and `Group` (checks when enabling), `Local` (keep it off the dashboard),
--- `ShowIf` (when to show).
const function switch(title: string, id: string, default: boolean?, options: Types.SwitchOptions?): Types.SchemaSwitch
	return {
		Kind = "switch",
		Title = title,
		ID = id,
		Default = default,
		Options = options,
	}
end

--- `options`: `Clear`, `Multiple`, `Blacklist` (store disabled as true),
--- `Start` (add a choice at the front), `Width` (pixels), `Full` (full folder width),
--- `Field`, `Planter`, `Drives` (show icons), `ShowIf`, `Values` (refresh choices on open).
const function dropdown(
	title: string,
	id: string,
	values: Types.DropdownValues?,
	default: (string | { [string]: boolean? })?,
	options: Types.DropdownOptions?
): Types.SchemaDropdown
	return {
		Kind = "dropdown",
		Title = title,
		ID = id,
		Values = values,
		Default = default,
		Options = options,
	}
end

--- `options`: `Scale` (full folder width),
--- `Release`, `NoTextBox`, `Step`, `ShowIf`, `Indent`.
const function slider(
	title: string,
	id: string,
	min: number,
	max: number,
	default: number?,
	options: Types.SliderOptions?
): Types.SchemaSlider
	return {
		Kind = "slider",
		Title = title,
		ID = id,
		Min = min,
		Max = max,
		Default = default,
		Options = options,
	}
end

--- `options`: `Number`, `Clear`, `Indent`, `Width` (pixels), `Local` (keep it off the dashboard),
--- `ShowIf` (when to show).
const function textbox(
	title: string,
	id: string,
	default: (string | number)?,
	options: Types.TextBoxOptions?
): Types.SchemaTextBox
	return {
		Kind = "textbox",
		Title = title,
		ID = id,
		Default = default,
		Options = options,
	}
end

--- `default`: Hex color string. `options`: `ShowIf` (when to show).
const function colorpicker(
	title: string,
	id: string,
	default: string?,
	options: Types.ColorPickerOptions?
): Types.SchemaColorPicker
	return {
		Kind = "colorpicker",
		Title = title,
		ID = id,
		Default = default,
		Options = options,
	}
end

return {
	Tab = tab,
	NavBar = nav_bar,
	Folder = folder,
	Space = space,
	Label = label,
	Button = button,
	Switch = switch,
	Dropdown = dropdown,
	Slider = slider,
	TextBox = textbox,
	ColorPicker = colorpicker,
}
