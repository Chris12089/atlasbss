const Items = require("@s/listeners/state").Items
const Listeners = require("@s/core/listeners")

const Alerts = require("@s/services").LocalPlayer.PlayerGui.ScreenGui.Alerts
const FieldNames = require("@s/movement/field").FieldNames

local corrupted_end = 0

const function is_science_bear_corruption(text: string): boolean
	if not string.find(text, "Science Bear", 1, true) then
		return false
	end

	return string.find(text, "I've managed to corrupt", 1, true) ~= nil
		or string.find(text, "It seems I was able to corrupt", 1, true) ~= nil
		or string.find(text, "Ah ha! My device is glitching out", 1, true) ~= nil
end

const function added(instance: Instance)
	if not instance:IsA("TextLabel") then
		return
	end

	task.defer(function()
		if not instance.Parent or not Listeners.Get("alerts") then
			return
		end

		-- stylua: ignore start
		const text = instance.Text
		if not is_science_bear_corruption(text) then return end
		-- stylua: ignore end

		local field: string?
		for field_name in FieldNames do
			if string.find(text, field_name, 1, true) then
				field = field_name
				break
			end
		end

		if field then
			Items.CorruptedField = field
			const expires_at = os.clock() + 240
			corrupted_end = expires_at

			task.delay(240, function()
				if corrupted_end == expires_at and Items.CorruptedField == field then
					Items.CorruptedField = nil
				end
			end)
		end
	end)
end

return function(enabled: boolean)
	if enabled and not Listeners.Get("alerts") then
		Listeners.Add("alerts", Alerts.ChildAdded:Connect(added))
	elseif not enabled then
		Listeners.Disconnect("alerts")
		corrupted_end = 0
		Items.CorruptedField = nil
	end
end
