const Types = require("@s/types")

const Config = require("@s/core/config")
const OnChange = Config.OnChange
const StateConfig = Config.State

const State = require("@s/state")
const Context = State.Context

const Manager = require("@s/core/manager")
const EnabledTasks = Manager.EnabledTasks

const FaceToggle = require("@s/features/face")
const BalloonsToggle = require("@s/listeners/events/balloons")
const BloomsToggle = require("@s/listeners/functions/blooms")
const CloudsToggle = require("@s/listeners/events/clouds")
const FlowersToggle = require("@s/listeners/events/flowers")
const MarksToggle = require("@s/listeners/functions/marks")
const PassivesToggle = require("@s/listeners/events/passives")
const DupedToggle = require("@s/listeners/functions/duped")
const SproutsToggle = require("@s/listeners/events/sprouts")

do -- Features
	OnChange("field", function(value: Types.ConfigValue?)
		const t1 = State.Task1

		if value and t1 and t1.Name == "setfield" then
			Context.Cancelled = true
		end
	end)

	do -- Face
		const balloons = function(value: Types.ConfigValue?)
			BalloonsToggle(value)
			FaceToggle(value)
		end

		for _, name in { "face_balloons", "face_gballoons" } do
			OnChange(name, balloons)
		end

		for _, name in { "face_bubbles", "face_gbubbles", "face_center", "face_direction", "face_fires" } do
			OnChange(name, FaceToggle)
		end

		OnChange("face_blooms", function(value: Types.ConfigValue?)
			BloomsToggle(value)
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

	const bubbles = function(value: Types.ConfigValue?)
		if not StateConfig.bubbles and not StateConfig.pop_star then
			EnabledTasks.bubbles = nil
		end
	end

	OnChange("bubbles", bubbles)
	OnChange("pop_star", bubbles)

	OnChange("clouds", CloudsToggle)
	OnChange("leaves", FlowersToggle)

	const function overlap()
		EnabledTasks.overlap = StateConfig.balloons or StateConfig.marks or nil
	end

	OnChange("balloons", function(value: Types.ConfigValue?)
		BalloonsToggle(value)
		overlap()
	end)

	OnChange("marks", function()
		MarksToggle()
		overlap()
	end)

	for _, name in { "hide_marks", "smiley_marks" } do
		OnChange(name, MarksToggle)
	end

	OnChange("scorching", function()
		PassivesToggle()
		MarksToggle()
	end)
	OnChange("xflame", PassivesToggle)

	for _, name in { "smiley", "duped_tokens", "quest_duped_tokens", "hide_duped_tokens" } do
		OnChange(name, DupedToggle)
	end

	OnChange("blooms", function(value: Types.ConfigValue?)
		BloomsToggle(value)
		if not value and not StateConfig.quest_near_blooms then
			EnabledTasks.blooms = nil
		end
	end)
end

OnChange("sprouts_enabled", SproutsToggle)
OnChange("sprouts_plant", SproutsToggle)

return true
