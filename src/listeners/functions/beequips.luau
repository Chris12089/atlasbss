const StateConfig = require("@s/core/config").State
const Hooks = require("@s/listeners/state").List
const func = require("@s/remotes").SetBeequipFile

local original: (...any) -> ...unknown

const function on_set(inspector: any, file: any): ...unknown
	original(inspector, file)

	const quality = file:GetQuality()
	if quality then
		--the game rounds this to full stars
		inspector.GeneralInfoGuiBox.BoxQuality.TextLabel.Text = string.format("%.2f★", quality * 5)
	end
end

return function()
	const hooked = isfunctionhooked(func)

	if not StateConfig.bq_real_pot then
		if hooked then
			restorefunction(func)
			Hooks[func] = nil
		end
	elseif not hooked then
		original = hookfunction(func, newcclosure(on_set))
		Hooks[func] = true
	end
end
