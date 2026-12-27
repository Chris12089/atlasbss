const Types = require("@s/types")
const UI = require("@s/ui_schema/builder")
const Field = require("@s/movement/field")

const PLANTER_NAMES = {
	"Paper Planter",
	"Ticket Planter",
	"Sticker Planter",
	"Festive Planter",
	"Plastic Planter",
	"Candy Planter",
	"Red Clay Planter",
	"Blue Clay Planter",
	"Tacky Planter",
	"Pesticide Planter",
	"Petal Planter",
	"Heat-Treated Planter",
	"Hydroponic Planter",
	"The Planter Of Plenty",
}

const PLANTERS_WAX = {
	"Plastic Planter",
	"Candy Planter",
	"Red Clay Planter",
	"Blue Clay Planter",
	"Tacky Planter",
	"Pesticide Planter",
	"Heat-Treated Planter",
	"Hydroponic Planter",
	"Petal Planter",
}

--todo if no planters planted with more available show why it doesnt plant, like all motivating fields disabled
const PLANTERS_WITH_NONE = { "None" }
for _, name in PLANTER_NAMES do
	table.insert(PLANTERS_WITH_NONE, name)
end

const function field_dropdown(title: string, id: string, first: boolean)
	if first then
		return UI.Dropdown(title, id, nil, "Dandelion Field", { Field = true, Width = 250, Values = Field.List })
	end

	return UI.Dropdown(title, id, nil, "None", { Field = true, Start = "None", Width = 250, Values = Field.List })
end

const function manual_planter(index: number)
	local prefix = `planters_manual_planter{index}_`
	local children: { Types.SchemaItem? } = {
		UI.Switch("Auto Harvest", prefix .. "harvest", false),
		UI.Switch("Auto Plant", prefix .. "plant", false),
	}

	if index == 1 then
		table.insert(children, UI.Switch("Farm In Field", "planters_manual_farm_field", false))
	end

	table.insert(children, UI.Switch("Don't Harvest Smoking", prefix .. "ignore_smoking", false))
	table.insert(
		children,
		UI.Dropdown("Planter", prefix .. "planter", PLANTER_NAMES, "Plastic Planter", { Planter = true, Width = 250 })
	)

	for field_index = 1, 4 do
		table.insert(
			children,
			field_dropdown(`Field {field_index}`, prefix .. "field" .. field_index, field_index == 1)
		)
	end

	table.insert(children, UI.Switch("Harvest At Percentage", prefix .. "harvest_at_percentage", true))
	table.insert(children, UI.Slider("Harvest At", prefix .. "harvest_at", 1, 100, 100))
	table.insert(children, UI.Switch("Harvest After Time", prefix .. "harvest_after_time", false))
	table.insert(children, UI.Slider("Time To Harvest (hours)", prefix .. "time_to_harvest", 1, 16, 4))

	return UI.Folder(`Planter {index}`, children, {
		ShowIf = { Id = "planters_method", Value = "Manual" },
	})
end

const function cycle(index: number)
	local prefix = `planters_cycles_cycle{index}_`
	local children: { Types.SchemaItem? } = {
		UI.Switch("Harvest At Percentage", prefix .. "harvest_at_percentage", true),
		UI.Slider("Harvest At", prefix .. "harvest_at", 1, 100, 100),
		UI.Switch("Harvest After Time", prefix .. "harvest_after_time", false),
		UI.Slider("Time To Harvest (hours)", prefix .. "time_to_harvest", 1, 6, 2),
		UI.Switch("Don't Harvest Smoking", prefix .. "ignore_smoking", false),
	}

	for planter_index = 1, 3 do
		table.insert(children, UI.Space(5))
		table.insert(children, UI.Label(`Planter {planter_index}`))
		table.insert(
			children,
			UI.Dropdown("Planter", prefix .. "planter" .. planter_index, PLANTERS_WITH_NONE, "None", {
				Planter = true,
				Width = 250,
			})
		)
		table.insert(children, field_dropdown("Field", prefix .. "field" .. planter_index, true))
	end

	return UI.Folder(`Cycle {index}`, children, {
		ShowIf = { Id = "planters_method", Value = "Cycles" },
	})
end

const NECTARS = {
	"Comforting",
	"Motivating",
	"Satisfying",
	"Refreshing",
	"Invigorating",
}

return UI.Tab("Planters", "rbxassetid://10747362748", {
	UI.Folder("Planters", {
		UI.Switch("Auto Planters", "planters_enabled", false),
		UI.Dropdown("Method", "planters_method", { "Manual", "Nectar", "Cycles" }, "Manual", { Width = 250 }),
	}, { Enabled = true }),

	UI.Folder("Planter Timers", {
		UI.Label("Planter 1: None", "planter_timer1"),
		UI.Label("Planter 2: None", "planter_timer2"),
		UI.Label("Planter 3: None", "planter_timer3"),
	}, { Right = true, Enabled_D = true }),

	UI.Folder(
		"Nectar",
		(function()
			local children: { Types.SchemaItem? } = {
				UI.Switch("Farm In Field", "planters_nectar_farm_field", false),
				UI.Switch("Don't Harvest Smoking", "planters_nectar_ignore_smoking", false),
				UI.Switch("Ignore Field Degradation", "planters_nectar_ignore_field_degradation", true),
				UI.Dropdown("Preset", "planters_nectar_preset", { "Blue", "Red", "White", "Custom" }, "Red", {
					Width = 250,
				}),
				UI.Dropdown("Allowed Planters", "planters_nectar_allowed_planters", PLANTER_NAMES, nil, {
					Multiple = true,
					Width = 250,
				}),
				UI.Dropdown("Allowed Fields", "planters_nectar_fields_bl", Field.AllFields, nil, {
					Field = true,
					Multiple = true,
					Blacklist = true,
					Width = 250,
				}),
				UI.Switch("Harvest At Percentage", "planters_nectar_harvest_atpercentage", false),
				UI.Slider("Harvest At", "planters_nectar_harvest_at", 1, 100, 100),
				UI.Switch("Harvest After Time", "planters_nectar_harvest_after_time", true),
				UI.Slider("Time To Harvest (hours)", "planters_nectar_time_to_harvest", 1, 6, 2),
			}

			for index, name in NECTARS do
				local key = string.lower(name)
				table.insert(children, UI.Switch(`Farm {name} Nectar`, `planters_nectar_{key}`, false))
				table.insert(children, UI.Slider("Priority", `planters_nectar_{key}_p`, 1, 5, index))
				table.insert(children, UI.Slider("Minimum (hours)", `planters_nectar_{key}_min`, 1, 24, 16))
			end

			table.insert(children, UI.Label("Priority 1 is more important"))
			return children
		end)(),
		{
			ShowIf = { Id = "planters_method", Value = "Nectar" },
			Enabled_D = true,
		}
	),

	UI.Folder("Monthly Rewards", {
		UI.Label("Timers track full harvests; configure other rewards below."),
		UI.Switch("Auto Monthly Rewards", "planters_rewards_enabled", false),
		UI.Switch("Farm Swirled Wax", "planters_rewards_swirled", false),
		UI.Dropdown("Swirled Wax Planters", "planters_rewards_swirled_p", PLANTERS_WAX, nil, {
			Planter = true,
			Multiple = true,
		}),
		UI.Switch("Farm Caustic Wax", "planters_rewards_caustic", false),
		UI.Dropdown("Caustic Wax Planters", "planters_rewards_caustic_p", PLANTERS_WAX, nil, {
			Planter = true,
			Multiple = true,
		}),
		UI.Button("Configure Rewards", "planters_rewards_open"),
		UI.Button("Print Timers", "planters_rewards_print_timers"),
	}, { Right = true, Enabled_D = true }),

	manual_planter(1),
	manual_planter(2),
	manual_planter(3),
	cycle(1),
	cycle(2),
	cycle(3),
	cycle(4),
	cycle(5),
})
