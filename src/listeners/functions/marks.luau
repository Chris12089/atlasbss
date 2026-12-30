const Types = require("@s/types")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State
const Player = require("@s/services").LocalPlayer

const StateHooks = require("@s/listeners/state")
const Hooks = StateHooks.List

const Marks = StateHooks.Items.Mark
const PreciseMarks = StateHooks.Items.PreciseMark

const MARK_TEXTURES: { read [string]: Types.MarkType? } = {
	["2499514197"] = "Honey",
	["2499540966"] = "Pollen",
	["6077288982"] = "Festive",
	["8173559749"] = "Precise",
}
const Events = require("@s/remotes").Events

const func = getconnections(Events.StationEvent.OnClientEvent)[1].Function
local original: (...unknown) -> ...unknown

const function on_event(t: unknown, name: string, ...: unknown): ...unknown
	if name == "Spawn" then
		if not StateConfig.hide_marks then
			original(t, name, ...)
		end

		const data = t :: Types.MarkSpawnData
		const model = data.Model
		const id = data.Id

		if data.Targets then
			local mine = false
			for _, target in data.Targets do
				if target == Player then
					mine = true
					break
				end
			end

			if not mine then
				if StateConfig.hide_marks then
					model:Destroy()
				end
				return
			end
		end

		const base = model:WaitForChild("Base", 1)
		if not base or not base:IsA("Part") or not State.Active then
			if StateConfig.hide_marks then
				model:Destroy()
			end
			return
		end

		const entry: Types.MarkData = {
			Position = base.Position,
			Radius = data.Radius,
			Model = if StateConfig.hide_marks then nil else model,
		}
		Marks[id] = entry

		const sign = model:WaitForChild("Sign", 1)
		const decal = if sign then sign:WaitForChild("FrontDecal", 1) else nil

		if decal and decal:IsA("Decal") and State.Active then
			const asset_id = string.match(decal.Texture, "%d+")
			const mark_type = if asset_id then MARK_TEXTURES[asset_id] else nil

			if mark_type then
				entry.Type = mark_type
				if mark_type == "Precise" and Marks[id] == entry then
					PreciseMarks[id] = true
				end
			end
		end

		if StateConfig.hide_marks then
			model:Destroy()
		end
	else
		if name == "AnimDestroy" then
			const data = t :: Types.MarkCollectData
			const id = data.Id

			Marks[id] = nil
			PreciseMarks[id] = nil
		end

		if name == "AnimDestroy" or not StateConfig.hide_marks then
			return original(t, name, ...)
		end
	end
end

return function()
	if func then
		if StateConfig.hide_marks then
			for _, data in Marks do
				if data then
					const model = data.Model
					if model then
						model:Destroy()
						data.Model = nil
					end
				end
			end
		end

		const hooked = isfunctionhooked(func)

		if
			not StateConfig.marks
			and not StateConfig.hide_marks
			and not StateConfig.smiley_honey_marks
			and not StateConfig.smiley_pollen_marks
			and not StateConfig.smiley_precise_marks
			and not StateConfig.smiley_festive_mark
			and not StateConfig.scorching
		then
			if hooked then
				restorefunction(func)
				Hooks[func] = nil
			end

			table.clear(Marks)
			table.clear(PreciseMarks)
		elseif not hooked then
			original = hookfunction(func, newcclosure(on_event))
			Hooks[func] = true
		end
	end
end
