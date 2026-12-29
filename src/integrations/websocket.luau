const StateConfig = require("@s/core/config").State
const StateFollow = require("@s/features/follow")
const Tasks = require("@s/core/tasks")

const Field = require("@s/movement/field")
const FieldNames = Field.FieldNames

const Integrations = require("@s/integrations")
const HttpRequest = Integrations.Req
const GetUrl = Integrations.GetUrl

const State = require("@s/state")
const Context = State.Context

const Services = require("@s/services")
const Players = Services.Players
const Player = Services.LocalPlayer
const HttpService = Services.HttpService

local socket: typeof(WebSocket.connect(nil :: any))?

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

Field.OnFollow(function(name)
	Send({ type = "farm_field", field = name })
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
		elseif char == "g" then
			const json = HttpService:JSONEncode({
				username = "Atlas BSS",
				avatar_url = GetUrl("icon.png"),
				embeds = {
					{
						author = {
							name = `{if string.sub(message, 2, 2) == "t" then "Webhook Test" else "Atlas BSS"} - {identifyexecutor()}`,
							icon_url = GetUrl("icon.png"),
						},
						image = {
							url = "attachment://image.png",
						},
					},
				},
			})

			const formData = '--boundary\nContent-Disposition: form-data; name="payload_json"\n\n'
				.. json
				.. "\n"
				.. '--boundary\nContent-Disposition: form-data; name="file[0]"; filename="image.png"\n'
				.. "Content-Type: image/png\n\n"
				.. string.sub(message, 3)
				.. "\n--boundary--"

			HttpRequest({
				Method = "POST",
				Url = StateConfig.webhook_graph_url,
				Headers = { ["Content-Type"] = "multipart/form-data; boundary=boundary" },
				Body = formData,
			}, "Failed to send graph:")
		end
	end)

	socket.OnClose:Connect(function()
		-- stylua: ignore start
		if socket ~= r then return end
		socket = nil
		if not State.Active then return end
		console.Warn("Connection to websocket closed")
		-- stylua: ignore end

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
	Send = Send,
}
