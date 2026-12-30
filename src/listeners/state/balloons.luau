const Types = require("@s/types")

export type BalloonData = {
	read Body: BasePart,
	Field: string?,
}

export type BalloonsState = {
	Balloon: { [Instance]: BalloonData? },
	GetOccupiedHiveBalloonBlessing: () -> number?,
}

const BALLOON_ROOT_POSITIONS: { [number]: Vector3 } = {
	Vector3.new(-3.4619228839874268, 4.775025367736816, 316.08837890625),
	Vector3.new(-40.0892333984375, 4.7750244140625, 316.08612060546875),
	Vector3.new(-76.7165298461914, 4.7750244140625, 316.0838317871094),
	Vector3.new(-113.34384155273438, 4.7750244140625, 316.08154296875),
	Vector3.new(-149.97117614746094, 4.7750244140625, 316.0790100097656),
	Vector3.new(-186.59848022460938, 4.775025367736816, 316.0767822265625),
}

const function get_occupied_hive_index(): number?
	const honeycomb = require("@s/services").LocalPlayer.Honeycomb.Value
	if not honeycomb then
		return nil
	end

	const index = tonumber(honeycomb.Name:match("Hive(%d+)"))
	return if index and index >= 1 and index <= 6 then index else nil
end

const function get_balloon_blessing(hive_index: number): number?
	const balloons_folder = workspace:FindFirstChild("Balloons")
	const hive_balloons = if balloons_folder then balloons_folder:FindFirstChild("HiveBalloons") else nil
	if not hive_balloons then
		return nil
	end

	for _, instance in hive_balloons:GetChildren() do
		const root = instance:FindFirstChild("BalloonRoot", true)
			or instance:FindFirstChild("HiveBalloonRoot", true)

		if root and root:IsA("BasePart") and (root.Position - BALLOON_ROOT_POSITIONS[hive_index]).Magnitude <= 2 then
			const balloon_body = instance:FindFirstChild("BalloonBody", true)
			const gui_attach = if balloon_body then balloon_body:FindFirstChild("GuiAttach", true) else nil
			const gui = if gui_attach then gui_attach:FindFirstChild("Gui", true) else nil
			const blessing_bar = if gui then gui:FindFirstChild("BlessingBar", true) else nil
			const text_label = if blessing_bar then blessing_bar:FindFirstChild("TextLabel", true) else nil

			if text_label and text_label:IsA("TextLabel") then
				return tonumber(text_label.Text:match("%d+"))
			end

			return nil
		end
	end

	return nil
end

return function(items: Types.ItemsState)
	items.Balloon = {}
	items.GetOccupiedHiveBalloonBlessing = function(): number?
		const hive_index = get_occupied_hive_index()
		return if hive_index then get_balloon_blessing(hive_index) else nil
	end
end
