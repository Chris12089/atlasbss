const Types = require("@s/types")
const UI = require("@s/ui_schema/builder")
const Materials = require("@s/features/materials")

const passives = {
	{ Suffix = "pop", Name = "Pop Star" },
	{ Suffix = "scorch", Name = "Scorching Star" },
	{ Suffix = "gummy", Name = "Gummy Star" },
}

const folders: { Types.SchemaFolder } = {}

for _, material in Materials.List do
	const name = material.Name
	const prefix = Materials.ConfigPrefix(name)
	const unit = if material.Seconds then "secs" else "mins"

	const controls: { Types.SchemaItem? } = {
		UI.Switch(name, prefix, false),
		UI.Slider(`Interval ({unit})`, prefix .. "_interval", material.Seconds or 1, 60, material.DefaultInterval, {
			Scale = true,
		}),
		UI.Switch("Use After Interval", prefix .. "_after_interval", false),
	}

	if name == "Stinger" then
		-- stylua: ignore
		table.insert(controls, UI.Switch("Auto Star Saw", prefix .. "_star_saw", false, {
			Tooltip = "Uses stingers when you have Star Saw and another SSA passive active.",
		}))
	else
		for _, passive in passives do
			table.insert(controls, UI.Switch("Use When " .. passive.Name, `{prefix}_{passive.Suffix}`, false))
		end
	end

	table.insert(folders, UI.Folder(name, controls))
end

return UI.Tab("Materials", "", folders, "materials_open")
