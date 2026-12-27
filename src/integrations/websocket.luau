const StateConfig = require("@s/core/config").State
const StateFollow = require("@s/features/follow")

const Tasks = require("@s/core/tasks")
const FieldNames = require("@s/movement/field").FieldNames

const Integrations = require("@s/integrations")
const HttpRequest = Integrations.Req
const GetUrl = Integrations.GetUrl
const Webhook = require("@s/integrations/webhook")

const State = require("@s/state")
const Context = State.Context

const Services = require("@s/services")
const Players = Services.Players
const Player = Services.LocalPlayer
const HttpService = Services.HttpService

local socket: typeof(WebSocket.connect(nil :: any))?
local last_disconnect: number?

const function disconnect()
	const now = os.clock()
	if not last_disconnect or now - last_disconnect >= 300 then
		last_disconnect = now
		Webhook.Disconnect()
	end
end

const function clear_follow()
	StateFollow.Field = nil
	StateFollow.Following = nil
	StateFollow.Followed = nil

	const t1 = State.Task1
	if t1 and t1.Name == "setfield" then
		Context.Cancelled = true
	end
end

const function connect()
	const console = assert(State.Console)

	while State.Active and StateConfig.enable_websocket do
		const start = os.clock()
		const ok, connection = pcall(WebSocket.connect, GetUrl(tostring(Player.UserId), "websocket"))

		if not State.Active or not StateConfig.enable_websocket then
			if ok and connection then
				pcall(connection.Close, connection)
			end
			return
		end

		if not ok or not connection then
			console.Error("Failed to connect to websocket:", connection)
			disconnect()
			task.wait(15)
			continue
		end

		console.Log("Connected to websocket in", math.floor((os.clock() - start) * 100) / 100, "seconds")
		last_disconnect = nil
		socket = connection
		local closed = false

		const function disconnected()
			if socket ~= connection then
				return
			end

			socket = nil
			closed = true
			clear_follow()

			if State.Active and StateConfig.enable_websocket then
				console.Warn("Connection to websocket closed")
				disconnect()
			end
		end

		connection.OnMessage:Connect(function(message)
		-- stylua: ignore
		if socket ~= connection or not State.Active then return end
			const char = string.sub(message, 1, 1)

			if char == "{" then
				if _G.dev then
					console.Log("Received", message)
				end

				const ok, content = pcall(HttpService.JSONDecode, HttpService, message)
				if not ok or type(content) ~= "table" or type(content.type) ~= "string" then
					return
				end

				if content.type == "farm_field" then
					StateFollow.Following = true

					const t1 = State.Task1
					if t1 and t1.Name == "setfield" then
						Context.Cancelled = true
					end

					if
						type(content.field) == "string"
						and FieldNames[content.field]
						and not StateConfig.follow_fields_bl[content.field]
					then
						StateFollow.Field = content.field
					end
				elseif content.type == "follow_stop" then
					StateFollow.Following = nil
				elseif content.type == "followed" then
					StateFollow.Followed = content.value
				elseif content.type == "planter_times" then
					--todo plantersdata.timers = content.data
				end

				pcall(
					connection.Send,
					connection,
					HttpService:JSONEncode({
						_id = content._id,
						type = "ack",
					})
				)
			elseif
				char == "g"
				and type(StateConfig.webhook_graph_url) == "string"
				and StateConfig.webhook_graph_url ~= ""
			then
				const json = HttpService:JSONEncode({
					username = "Atlas BSS",
					avatar_url = GetUrl("icon.png"),
					embeds = {
						{
							author = {
								name = `{if string.sub(message, 2, 2) == "t" then "Webhook Test" else "Atlas BSS"} - {if identifyexecutor
									then identifyexecutor()
									else "Unknown"}`,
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
					Url = (StateConfig.webhook_graph_url:match("^%s*(.-)%s*$") or ""),
					Headers = { ["Content-Type"] = "multipart/form-data; boundary=boundary" },
					Body = formData,
				}, "Failed to send graph:")
			end
		end)

		connection.OnClose:Connect(disconnected)

		const saved = StateConfig.follow
		const player = if saved ~= "None" then Players:FindFirstChild(saved) else nil
		const msg = HttpService:JSONEncode({
			type = "follow",
			data = if saved ~= "None" and player and player:IsA("Player") then player.UserId else nil,
		})

		if _G.dev then
			console.Log("Sending", msg)
		end

		const sent, err = pcall(connection.Send, connection, msg)
		if not sent then
			console.Error("Failed to send websocket message:", err)
			disconnected()
			pcall(connection.Close, connection)
		end

		while not closed and socket == connection and State.Active and StateConfig.enable_websocket do
			task.wait(1)
		end

		if socket == connection then
			socket = nil
			pcall(connection.Close, connection)
		end

		if State.Active and StateConfig.enable_websocket then
			task.wait(15)
		end
	end
end

const function Close()
	const connection = socket
	socket = nil
	clear_follow()
	if connection then
		pcall(connection.Close, connection)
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
}
