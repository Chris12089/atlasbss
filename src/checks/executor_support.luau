const Remotes = require("@s/remotes")
const StarterGui = require("@s/services").StarterGui
const Dialog = require("@s/tasks/main/2.menus").Dialog

return function(): boolean
	if
		not Remotes.Cache()
		or type(debug.getupvalue(Remotes.LocalPlanters, 1)) ~= "table"
		or not getconnections(Dialog.ButtonOverlay.MouseButton1Click)[1].Function
	then
		StarterGui:SetCore("SendNotification", {
			Title = "Warning",
			Text = "Your executor is not supported.",
			Duration = 10,
		})
		return false
	end

	return true
end
