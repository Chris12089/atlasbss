const Types = require("@s/types")
local folder: Folder?

const PATH_COLOR = Color3.fromRGB(170, 195, 235)
const WAYPOINT_COLOR = Color3.fromRGB(170, 195, 235)
const WAYPOINT_SIZE = Vector3.new(1.6, 1.6, 1.6)
const ENDPOINT_SIZE = Vector3.new(2.2, 2.2, 2.2)

const function Clear(route: Folder?)
	if route then
		folder = nil
		route:Destroy()
	end
end

const function Destroy()
	Clear(folder)
end

const function part(parent: Folder, name: string, frame: CFrame, size: Vector3, color: Color3): Part
	const part = Instance.new("Part")
	part.Name = name
	part.Anchored = true
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	part.CastShadow = false
	part.Material = Enum.Material.Neon
	part.CFrame = frame
	part.Size = size
	part.Color = color
	part.Parent = parent
	return part
end

const function label(parent: Folder, position: Vector3, text: string, color: Color3)
	const billboard = Instance.new("BillboardGui")
	billboard.Size = UDim2.fromOffset(100, 20)
	billboard.StudsOffsetWorldSpace = Vector3.new(0, 1.8, 0)
	billboard.MaxDistance = 90
	billboard.AlwaysOnTop = true
	billboard.Parent = part(parent, text, CFrame.new(position), ENDPOINT_SIZE, color)

	const label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.GothamBold
	label.TextColor3 = color
	label.TextStrokeTransparency = 0
	label.TextSize = 14
	label.Text = text
	label.Parent = billboard
end

const function Draw(start: Vector3, path: Types.Path): Folder?
	Clear(folder)
	const last = path[#path]

	if not last then
		return nil
	end

	const route = Instance.new("Folder")
	folder = route

	const goal = last.Position
	local from = start

	for _, point in path do
		const to = point.Position
		const old_from = from
		from = to

		if to ~= start and to ~= goal and to ~= old_from then
			const marker = part(route, "Waypoint", CFrame.new(to), WAYPOINT_SIZE, WAYPOINT_COLOR)
			marker.Shape = Enum.PartType.Ball
		end

		const delta = to - old_from
		const length = delta.Magnitude

		if length > 0 then
			const direction = delta / length
			const axis = if math.abs(direction.Y) > 0.95 then Vector3.zAxis else Vector3.yAxis

			const right = direction:Cross(axis).Unit
			const up = right:Cross(direction)

			const frame = CFrame.fromMatrix((old_from + to) / 2, right, up, -direction)
			part(route, "Segment", frame, Vector3.new(0.32, 0.32, length), PATH_COLOR)
		end
	end

	if start == goal then
		label(route, start, "Start / End", WAYPOINT_COLOR)
	else
		label(route, start, "Start", WAYPOINT_COLOR)
		label(route, goal, "End", WAYPOINT_COLOR)
	end

	route.Parent = workspace
	return route
end

return {
	Draw = Draw,
	Clear = Clear,
	Destroy = Destroy,
}
