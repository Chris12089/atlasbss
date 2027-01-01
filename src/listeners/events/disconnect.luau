const Listeners = require("@s/core/listeners")
const Tasks = require("@s/core/tasks")

const Config = require("@s/core/config")
const StateConfig = Config.State
const OnChange = Config.OnChange

const State = require("@s/state")
const Context = State.Context

const GetUrl = require("@s/integrations").GetUrl
const Webhook = require("@s/integrations/webhook")

const Services = require("@s/services")
const GuiService = Services.GuiService :: any
const TeleportService = Services.TeleportService :: any
const ExperienceService = Services.ExperienceService :: any

const Player = Services.LocalPlayer
const WaitWhile = Services.WaitWhile

const SAME_SERVER_ATTEMPTS = 3
const PUBLIC_SERVER_ATTEMPTS = 5
const MAX_DELAY = 60

const TELEPORT_TIMEOUT = 15
const PRIVATE_SERVER_TIMEOUT = 30

local teleport_failed = false
local gave_up = false

const function get_fn(names: { string }): ((...any) -> ...any)?
	for _, name in ipairs(names) do
		local fn = getgenv()[name]

		if type(fn) == "function" then
			return fn
		end
	end

	return nil
end

const clear_queue = get_fn({
	"clear_teleport_queue",
	"clearteleportqueue",
	"clearqueueonteleport",
})

const queue = get_fn({
	"queue_on_teleport",
	"queueonteleport",
	"queueteleport",
})

const WATCHER = "__WATCHER_SOURCE__"
const LOADER = "const source = %q loadstring(source)(source, %q, %q, %d, %d, %q)"

const function get_link_code(link: string): string?
	return link:match("[?&]privateServerLinkCode=([%w_%-]+)")
		or link:match("[?&]linkCode=([%w_%-]+)")
		or link:match("^%s*(%d+)%s*$")
end

const function JoinPrivateServer(): boolean
	const code = get_link_code(StateConfig.private_server_link)

	if not code then
		return false
	end

	if StateConfig.auto_rejoin_public_fallback then
		if clear_queue then
			clear_queue()
		end

		if queue then
			const atlas = GetUrl("script.lua")
			queue(atlas)
			queue(LOADER:format(WATCHER, LOADER, atlas, PUBLIC_SERVER_ATTEMPTS, game.PlaceId, code))
		end
	end

	-- LaunchExperience is RobloxScriptSecurity, callable only at identity 8
	const identity = getthreadidentity()
	setthreadidentity(8)

	const ok, err = pcall(function()
		return ExperienceService.LaunchExperience(ExperienceService, {
			placeId = game.PlaceId,
			linkCode = code,
		})
	end)

	setthreadidentity(identity)

	-- Delta creates the join attempt but never runs it, so teleport to the target ourselves.
	if ok and typeof(err) == "string" then
		pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, err, Player)
		end)
	end

	if not ok then
		const notify = assert(State.Notify)
		notify("Private Server", `Failed to join private server: {err}`, { Type = "error" })
	end

	return ok
end

const function try_teleport(attempts: number, teleport: () -> ())
	local retry_delay = 5

	for _ = 1, attempts do
		task.wait(retry_delay)
		retry_delay = math.min(retry_delay * 2, MAX_DELAY)

		if not StateConfig.auto_rejoin then
			return
		end

		TeleportService:TeleportCancel()
		teleport_failed = false

		const ok, err = pcall(teleport)
		if ok then
			WaitWhile(function()
				return not teleport_failed
			end, TELEPORT_TIMEOUT)
		else
			warn("Rejoin failed:", err)
		end
	end
end

const function rejoin()
	teleport_failed = false
	const place_id = game.PlaceId
	const job_id = game.JobId

	if StateConfig.auto_rejoin and JoinPrivateServer() then
		WaitWhile(function()
			return not teleport_failed
		end, PRIVATE_SERVER_TIMEOUT)
	end

	try_teleport(SAME_SERVER_ATTEMPTS, function()
		TeleportService:TeleportToPlaceInstance(place_id, job_id, Player)
	end)

	if StateConfig.auto_rejoin and StateConfig.auto_rejoin_public_fallback then
		try_teleport(PUBLIC_SERVER_ATTEMPTS, function()
			TeleportService:Teleport(place_id, Player)
		end)
	end

	if StateConfig.auto_rejoin then
		gave_up = true
		TeleportService:TeleportCancel()
		Services.StarterGui:SetCore("DevConsoleVisible", true)
	end
end

const function on_changed(err: string?)
	if not err or err == "" then
		return
	end

	if gave_up or Tasks.Get("rejoin") then
		return
	end

	if
		err ~= "DisconnectClientRequest"
		and State.Active
		and (
			StateConfig.webhook and StateConfig.webhook_disconnect and StateConfig.webhook_url ~= ""
			or StateConfig.dashboard and StateConfig.dashboard_key ~= ""
		)
	then
		task.spawn(function()
			if StateConfig.webhook and StateConfig.webhook_disconnect and StateConfig.webhook_url ~= "" then
				const discord_id = StateConfig.webhook_disconnect_id
				const content = if discord_id ~= "" then `<@{discord_id}> {err}` else err
				Webhook.Post(nil, nil, content)
			end

			--todo dashboard
			--[[ if StateConfig.dashboard and StateConfig.dashboard_key ~= "" then
				HttpRequest({
					Headers = {
						["Content-Type"] = "application/json",
						["X-API-Key"] = StateConfig.dashboard_key,
					},
					Method = "POST",
					Url = GetUrl("logs/batch_new", "dashboard_api"),
					Body = HttpService:JSONEncode({
						roblox_account_id = tostring(Player.UserId),
						logs = { {
							log_level = "error",
							content = "Kick message: " .. err,
						} },
					}),
				})
			end ]]
		end)
	end

	State.Active = false
	Context.Cancelled = true

	if StateConfig.auto_rejoin then
		if clear_queue then
			clear_queue()
		end

		if queue then
			queue(GetUrl("script.lua"))
		end

		Tasks.Add("rejoin", rejoin)
	end
end

OnChange("private_server_link", function(value)
	if type(value) ~= "string" or value == "" then
		return
	end

	if get_link_code(value) then
		return
	end

	const message = if value:find("share") and value:find("code=")
		then "Open this link in a browser first and copy the address that has privateServerLinkCode in it"
		else "The link needs to have privateServerLinkCode in it"

	const notify = assert(State.Notify)
	notify("Private Server", message, { Type = "error" })
end)

OnChange("private_server_join", function()
	if StateConfig.private_server_link == "" then
		const notify = assert(State.Notify)
		notify("Private Server", "Add a private server link first", { Type = "error" })
		return
	end

	if not get_link_code(StateConfig.private_server_link) then
		const notify = assert(State.Notify)
		notify("Private Server", "The link needs to have privateServerLinkCode in it", { Type = "error" })
		return
	end

	JoinPrivateServer()
end)

-- stylua: ignore
Listeners.Add("teleport_failed", TeleportService.TeleportInitFailed:Connect(function(player)
	if player == Player then
		teleport_failed = true
	end
end))

Listeners.Add("disconnect", GuiService.ErrorMessageChanged:Connect(on_changed))
return nil
