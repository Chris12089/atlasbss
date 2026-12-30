const Types = require("@s/types")

const Config = require("@s/core/config")
const OnChange = Config.OnChange
const StateConfig = Config.State

const State = require("@s/state")
const Context = State.Context

const Manager = require("@s/core/manager")
const EnabledTasks = Manager.EnabledTasks

const FaceToggle = require("@s/features/face")
const AlertsToggle = require("@s/listeners/events/alerts")
const BalloonsToggle = require("@s/listeners/events/balloons")
const CloudsToggle = require("@s/listeners/events/clouds")
const FlowersToggle = require("@s/listeners/events/flowers")
const PassivesToggle = require("@s/listeners/events/passives")
const PuffshroomsToggle = require("@s/listeners/events/puffshrooms")
const SproutsToggle = require("@s/listeners/events/sprouts")

const BloomsToggle = require("@s/listeners/functions/blooms")
const DupedToggle = require("@s/listeners/functions/duped")
const MarksToggle = require("@s/listeners/functions/marks")

do -- Features
	OnChange("field", function(value: Types.ConfigValue?)
		const t1 = State.Task1

		if value and t1 and t1.Name == "set_field" then
			Context.Cancelled = true
		end
	end)

	do -- Face
		const function balloons(value: Types.ConfigValue?)
			BalloonsToggle()
			FaceToggle(value)
		end

		for _, name in { "face_balloons", "face_gballoons" } do
			OnChange(name, balloons)
		end

		for _, name in { "face_bubbles", "face_gbubbles", "face_center", "face_direction", "face_fires" } do
			OnChange(name, FaceToggle)
		end

		OnChange("face_blooms", function(value: Types.ConfigValue?)
			BloomsToggle()
			FaceToggle(value)
		end)
	end
end

do -- Tokens
	const simple_tasks = {
		"fuzzbombs",
		"combo",
		"coconuts",
		"showers",
	}

	for _, name in simple_tasks do
		OnChange(name, function(value: Types.ConfigValue?)
			if not value then
				EnabledTasks[name] = nil
			end
		end)
	end

	const function interrupt()
		EnabledTasks.interrupt = StateConfig.scorching or StateConfig.pop_star or StateConfig.gummy_star or nil
	end

	const function bubbles()
		if not StateConfig.bubbles and not StateConfig.pop_star then
			EnabledTasks.bubbles = nil
		end
	end

	OnChange("gummy_star", interrupt)
	OnChange("bubbles", bubbles)

	OnChange("pop_star", function()
		bubbles()
		interrupt()
	end)

	OnChange("clouds", CloudsToggle)
	OnChange("leaves", FlowersToggle)

	const function overlap()
		EnabledTasks.overlap = StateConfig.balloons or StateConfig.marks or nil
	end

	OnChange("balloons", function()
		BalloonsToggle()
		overlap()
	end)

	OnChange("marks", function()
		MarksToggle()
		overlap()
	end)

	for _, name in { "hide_marks", "smiley_marks" } do
		OnChange(name, MarksToggle)
	end

	OnChange("precise_mark_stand", function(value: Types.ConfigValue?)
		MarksToggle()
		EnabledTasks.precisemark = value == true or nil
	end)

	OnChange("scorching", function()
		PassivesToggle()
		MarksToggle()
		interrupt()
	end)

	OnChange("xflame", PassivesToggle)

	for _, name in { "smiley", "duped_tokens", "hide_duped_tokens" } do
		OnChange(name, DupedToggle)
	end

	OnChange("quest_duped_tokens", function()
		DupedToggle()
		AlertsToggle(StateConfig.quest_duped_tokens)
	end)

	OnChange("blooms", function(value: Types.ConfigValue?)
		BloomsToggle()
		if not value and not StateConfig.quest_near_blooms then
			EnabledTasks.blooms = nil
		end
	end)

	OnChange("hide_blooms", BloomsToggle)
end

OnChange("sprouts_enabled", SproutsToggle)
OnChange("sprouts_plant", SproutsToggle)

for _, name in
	{
		"puffs_enabled",
		"puffs_high_lvl_priority",
		"puffs_maintain",
		"puffs_min_lvl",
		"puffs_max_lvl",
		"puffs_min_time",
		"puffs_min_rarity",
		"puffs_fields_bl",
		"puffs_priority_fields",
	}
do
	OnChange(name, PuffshroomsToggle)
end

return true
