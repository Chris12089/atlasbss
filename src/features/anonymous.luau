const Listeners = require("@s/core/listeners")
const Players = require("@s/services").Players

const HIDDEN = "Hidden"
const originals: { [TextLabel]: string? } = {}

const function name_pattern(name: string): string
	-- frontiers so that short names are not replaced inside of other words
	const start = if name:find("^[%w_]") then "%f[%w_]" else ""
	const finish = if name:find("[%w_]$") then "%f[^%w_]" else ""
	return start .. name:gsub("%p", "%%%0") .. finish
end

const function Hide(text: string): string
	const names: { string } = {}
	for _, player in Players:GetPlayers() do
		table.insert(names, player.Name)

		if player.DisplayName ~= player.Name then
			table.insert(names, player.DisplayName)
		end
	end

	table.sort(names, function(a, b)
		return #a > #b
	end)

	for _, name in names do
		if name ~= "" then
			text = text:gsub(name_pattern(name), HIDDEN)
		end
	end
	return text
end

const function update(label: TextLabel)
	const text = label.Text
	const hidden = Hide(text)

	if hidden ~= text then
		originals[label] = text
		label.Text = hidden
	elseif not text:find(HIDDEN, 1, true) then
		originals[label] = nil
	end
end

const function Toggle(enabled: boolean)
	for _, hive in workspace.Honeycombs:GetChildren() do
		const label = hive:FindFirstChild("OwnerName", true)
		if not label or not label:IsA("TextLabel") then
			continue
		end

		const id = `anonymous_{hive.Name}`
		if enabled then
			Listeners.Add(
				id,
				label:GetPropertyChangedSignal("Text"):Connect(function()
					update(label)
				end)
			)
			update(label)
		else
			Listeners.Disconnect(id)
			const original = originals[label]

			if original then
				label.Text = original
				originals[label] = nil
			end
		end
	end
end

return {
	Hide = Hide,
	Toggle = Toggle,
}
