const Types = require("@s/types")
const Constants = require("@s/utils/constants/lobs")

export type BombIconMap = { Normal: string?, Plus: string? }

const function finite(value: number?): boolean
	return type(value) == "number" and value == value and value > -math.huge and value < math.huge
end

const function AssetID(icon: string?): string?
	if type(icon) ~= "string" or icon == "" then
		return nil
	end
	return icon:match("(%d+)")
end

const function Key(name: string): string
	return name:gsub(" ", "_"):lower()
end

const function BombColor(color: Color3?): string?
	if not color or type(color.R) ~= "number" or type(color.G) ~= "number" or type(color.B) ~= "number" then
		return nil
	end
	const r, g, b = color.R, color.G, color.B
	if r > g + 0.15 and r > b + 0.15 then
		return "Red"
	end
	if b > r + 0.15 and b > g + 0.1 then
		return "Blue"
	end
	if r > 0.75 and g > 0.75 and b > 0.75 and math.max(r, g, b) - math.min(r, g, b) < 0.25 then
		return "Buzz"
	end
	return nil
end

const function BombIcons(storage: Instance?): BombIconMap
	local result: BombIconMap = {}
	if not storage then
		return result
	end
	const collectibles = storage:FindFirstChild("Collectibles")
	const bomb = if collectibles then collectibles:FindFirstChild("PollenBomb") else nil
	if not bomb then
		return result
	end
	const normal = bomb:FindFirstChild("Icon")
	const plus = bomb:FindFirstChild("IconPlus")
	if normal and normal:IsA("Decal") then
		result.Normal = normal.Texture
	end
	if plus and plus:IsA("Decal") then
		result.Plus = plus.Texture
	end
	return result
end

const function Name(icon: string?, color: Color3?, bomb_icons: BombIconMap?): string
	const id = AssetID(icon)
	if not id then
		return "Other Lobs"
	end
	const normal = if bomb_icons then AssetID(bomb_icons.Normal) else nil
	const plus = if bomb_icons then AssetID(bomb_icons.Plus) else nil
	const is_plus = plus ~= nil and id == plus and plus ~= normal
	const is_normal = normal ~= nil and id == normal
	if is_plus or is_normal or id == "1442725244" then
		const kind = BombColor(color) or "Buzz"
		return kind .. " Bomb" .. (if is_plus then "+" else "")
	end
	for _, lob in Constants do
		if not lob.Bomb and lob.Icon ~= "" and AssetID(lob.Icon) == id then
			return lob.Name
		end
	end
	return "Other Lobs"
end

const function Spawn(
	data: Types.LobEventData,
	server_now: number,
	clock_now: number,
	bomb_icons: BombIconMap?
): Types.LobData?
	if
		data.Caught ~= nil
		or data.Bounce ~= nil
		or type(data.ID) ~= "number"
		or data.ID ~= data.ID
		or data.ID == math.huge
		or not data.Start
		or not data.Goal
	then
		return nil
	end
	const flight = if type(data.FlightTime) == "number"
			and finite(data.FlightTime)
			and data.FlightTime > 0
		then data.FlightTime
		else 2
	const start = if type(data.StartTime) == "number" and finite(data.StartTime) then data.StartTime else server_now
	const remaining = start + flight - server_now
	const grace = if data.MayBounce or data.GroundBounces and data.GroundBounces > 0 then 1 else 0
	if remaining + grace <= 0 then
		return nil
	end
	const color = data.IconColor or data.Color
	return {
		End = clock_now + math.max(remaining, 0) + grace,
		Pos = data.Goal,
		Icon = data.Icon,
		Name = Name(data.Icon, color, bomb_icons),
		IconColor = color,
		FloorY = data.FloorY or data.Start.Y - 3,
	}
end

const function Bounce(
	bucket: { [number]: Types.LobData? },
	data: Types.LobEventData,
	server_now: number,
	clock_now: number
): boolean
	if type(data.Bounce) ~= "number" or data.Bounce ~= data.Bounce or data.Bounce == math.huge then
		return false
	end
	const id = data.Bounce
	const lob = bucket[id]
	if
		not lob
		or not data.Pos
		or not data.Velocity
		or type(data.Gravity) ~= "number"
		or not finite(data.Gravity)
		or data.Gravity <= 0
	then
		return false
	end
	const floor = data.FloorY or lob.FloorY or data.Pos.Y - 3
	const height = math.max(data.Pos.Y - floor, 0)
	const gravity = math.max(data.Gravity, 0.01)
	const vy = data.Velocity.Y
	const duration = math.max((vy + math.sqrt(vy * vy + 2 * gravity * height)) / gravity, 0.01)
	const start = if type(data.StartTime) == "number" and finite(data.StartTime) then data.StartTime else server_now
	const remaining = start + duration - server_now
	const grace = if data.MayBounce or data.GroundBounces and data.GroundBounces > 0 then 1 else 0
	if remaining + grace <= 0 then
		bucket[id] = nil
		return true
	end
	lob.Pos = Vector3.new(data.Pos.X + data.Velocity.X * duration, floor, data.Pos.Z + data.Velocity.Z * duration)
	lob.End = clock_now + math.max(remaining, 0) + grace
	lob.FloorY = floor
	lob.Field = nil
	return true
end

const function Caught(bucket: { [number]: Types.LobData? }, id: number?): boolean
	if type(id) ~= "number" or id ~= id or id == math.huge or not bucket[id] then
		return false
	end
	bucket[id] = nil
	return true
end

return {
	AssetID = AssetID,
	Key = Key,
	BombColor = BombColor,
	BombIcons = BombIcons,
	Name = Name,
	Spawn = Spawn,
	Bounce = Bounce,
	Caught = Caught,
}
