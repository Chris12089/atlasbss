const StateConfig = require("@s/core/config").State
const StateFollow = require("@s/features/follow")
const Tasks = require("@s/core/tasks")

const Field = require("@s/movement/field")
const FieldNames = Field.FieldNames

const Integrations = require("@s/integrations")
const GetUrl = Integrations.GetUrl

const State = require("@s/state")
const Context = State.Context

const Services = require("@s/services")
const Players = Services.Players
const Player = Services.LocalPlayer
const HttpService = Services.HttpService
const WaitWhile = Services.WaitWhile

local socket: typeof(WebSocket.connect(nil :: any))?
const honey_images: { [number]: (string | false)? } = {}

const function Send(msg: { [string]: any })
	if not socket then
		return
	end

	task.spawn(function()
		const json = HttpService:JSONEncode(msg)
		if _G.dev then
			assert(State.Console).Log("Sending", json)
		end

		if socket then
			socket:Send(json)
		end
	end)
end

const function GetHoneyImage(data: { [string]: string | number }): string?
	if not socket then
		return nil
	end

	const id = math.random(1, 1000000)
	honey_images[id] = false

	Send({
		type = "honey_image",
		data = data,
		id = id,
	})

	WaitWhile(function()
		return socket ~= nil and honey_images[id] == false
	end, 5)

	const image = honey_images[id]
	honey_images[id] = nil

	if not image then
		const console = assert(State.Console)
		console.Error("Failed to get honey image")
		return nil
	end

	return image
end

const sync_alts = require("@s/integrations/alt_sync")
Field.OnFollow(function(name)
	if StateFollow.Followed then
		Send({ type = "farm_field", field = name })
	end
	sync_alts(name)
end)

const function FollowPlayer()
	if not socket then
		return
	end

	const saved = StateConfig.follow
	const player = if saved ~= "None" then Players:FindFirstChild(saved) else nil

	Send({
		type = "follow",
		data = if saved ~= "None" and player and player:IsA("Player") then player.UserId else nil,
	})
end

const function clear_follow()
	StateFollow.Field = nil
	StateFollow.Following = nil
	StateFollow.Followed = nil

	const t1 = State.Task1
	if t1 and t1.Name == "set_field" then
		Context.Cancelled = true
	end
end

const function connect()
	const start = os.clock()
	const s, r = pcall(WebSocket.connect, GetUrl(tostring(Player.UserId), "websocket"))

	if not State.Active then
		return false
	end

	const console = assert(State.Console)
	if s then
		console.Log("Connected to websocket in", math.floor((os.clock() - start) * 100) / 100, "seconds")
		socket = r
	else
		console.Error("Failed to connect to websocket:", r)
		task.wait(15)

		connect()
		return false
	end

	socket.OnMessage:Connect(function(message)
		-- stylua: ignore
		if not State.Active then return end
		const char = string.sub(message, 1, 1)

		if char == "{" then
			if _G.dev then
				console.Log("Received", message)
			end

			const ok, content = pcall(HttpService.JSONDecode, HttpService, message)
			if not ok or not content.type then
				return
			end

			if content.type == "farm_field" then
				StateFollow.Following = true

				const t1 = State.Task1
				if t1 and t1.Name == "set_field" then
					Context.Cancelled = true
				end

				if FieldNames[content.field] and not StateConfig.follow_fields_bl[content.field] then
					StateFollow.Field = content.field
				end
			elseif content.type == "follow_stop" then
				StateFollow.Following = nil
			elseif content.type == "followed" then
				StateFollow.Followed = content.value
			elseif content.type == "planter_times" then
				--todo plantersdata.timers = content.data
			end

			if socket then
				socket:Send(HttpService:JSONEncode({
					_id = content._id,
					type = "ack",
				}))
			end
		elseif char == "h" then
			const ok, id, start = pcall(string.unpack, ">I8", message, 2)
			if ok and type(id) == "number" and type(start) == "number" and honey_images[id] == false then
				honey_images[id] = string.sub(message, start)
			end
		end
	end)

	socket.OnClose:Connect(function()
		-- stylua: ignore
		if socket ~= r then return end
		socket = nil

		if not State.Active then
			return
		end

		console.Warn("Connection to websocket closed")
		clear_follow()

		Tasks.Add("websocket", function()
			task.wait(15)
			connect()
		end)
	end)

	FollowPlayer()
	return true
end

const function Close()
	const old = socket
	if old then
		socket = nil
		old:Close()
		clear_follow()
	end
end

const function Refresh()
	Tasks.Cancel("websocket")
	Close()

	if StateConfig.enable_websocket then
		Tasks.Add("websocket", connect)
	end
end

return {
	Close = Close,
	Connect = Refresh,
	FollowPlayer = FollowPlayer,
	GetHoneyImage = GetHoneyImage,
	Send = Send,
}
