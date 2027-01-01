const SetupWindow = require("@s/library/elements/window")
const Prefabs = require("@s/library/features/console/prefabs")
const CreateOutput = require("@s/library/features/console/output")
const CreateBarButton = require("@s/library/elements/button_bar")

const Services = require("@s/services")
const GuiService = Services.GuiService
const GAP = 8

export type Console = {
	read Toggle: (InputObject?, number?) -> (),
	read Log: (...unknown) -> (),
	read Warn: (...unknown) -> (),
	read Error: (...unknown) -> (),
	read Table: (...unknown) -> (),
	read Status: (ignore: boolean?, ...unknown) -> (),
}

return function(parent: ScreenGui, main_window: GuiObject): Console
	const console = Prefabs.CreateConsole()
	const main = console.Main

	const size = Vector2.new(450, main_window.AbsoluteSize.Y)
	const window = SetupWindow(main, "Atlas Console", parent, size, Vector2.new(300, 180))

	const close_btn = CreateBarButton(window.Bar, "Close", UDim2.new(1, -90, 0, 3.5))
	close_btn.Activated:Connect(function()
		main.Visible = false
	end)

	const output = CreateOutput(console.Box, console.Layout)
	console.CopyButton.Activated:Connect(output.Copy)
	console.ClearButton.Activated:Connect(output.Clear)

	const function Toggle()
		if main.Visible then
			main.Visible = false
		else
			const size = window.SetSize(window.GetExpandedSize().X, main_window.AbsoluteSize.Y)
			const width = size.X

			-- clamp within viewport
			const viewport = parent.AbsoluteSize
			const right = main_window.AbsolutePosition.X + main_window.AbsoluteSize.X + GAP
			const x = math.clamp(right, GAP, math.max(GAP, viewport.X - width - GAP))

			main.Position = UDim2.fromOffset(x, main_window.AbsolutePosition.Y + GuiService:GetGuiInset().Y)
			main.Visible = true
		end
	end

	const Console: Console = {
		Toggle = Toggle,

		Log = output.Log,
		Warn = output.Warn,
		Error = output.Error,
		Table = output.Table,
		Status = output.Status,
	}

	main.Parent = parent
	return Console
end
