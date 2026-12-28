const Utils = require("@s/library/utils")

const function get_image(value: string): string
	const text = value:match("^%s*(.-)%s*$") or ""

	if text:find("^%d+$") then
		return `rbxassetid://{text}`
	elseif text:find("^rbx%w+://") then
		return text
	elseif text ~= "" then
		-- image in the workspace folder of the executor
		const ok, asset = pcall(function()
			return if isfile(text) then getcustomasset(text) else ""
		end)
		return if ok then asset else ""
	end
	return ""
end

return function(main: GuiObject): (string) -> ()
	const image = Instance.new("ImageLabel")
	image.BackgroundTransparency = 1
	image.ImageTransparency = 0.6
	image.ScaleType = Enum.ScaleType.Crop
	image.Size = UDim2.fromScale(1, 1)
	image.Visible = false
	Utils.AddCorner(image, 5)
	image.Parent = main

	return function(value: string)
		const id = get_image(value)
		image.Image = id
		image.Visible = id ~= ""
	end
end
