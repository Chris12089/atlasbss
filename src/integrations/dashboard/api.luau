const Types = require("@s/types")
const Title = require("@s/build_title")

const Integrations = require("@s/integrations")
const HttpRequest = Integrations.Req
const GetUrl = Integrations.GetUrl

const Services = require("@s/services")
const Player = Services.LocalPlayer
const HttpService = Services.HttpService
const UserInputService = Services.UserInputService

const PROBLEMS: { [number]: string? } = {
	[401] = "The API key is wrong. Copy it again from the dashboard.",
	[403] = "This account can't be added. Your dashboard may be full.",
}

const PLATFORMS: { [string]: string? } = {
	OSX = "Mac",
	IOS = "iOS",
	UWP = "Windows",
}

const function post(key: string, path: string, body: unknown, error_message: string): (string?, number?)
	return HttpRequest({
		Method = "POST",
		Url = GetUrl(path, "dashboard_api"),
		Headers = {
			["Content-Type"] = "application/json",
			["X-API-Key"] = key,
		},
		Body = HttpService:JSONEncode(body),
	}, error_message)
end

const function get_device(): Types.DashboardDevice
	const ok, platform = pcall(function()
		return (UserInputService :: any):GetPlatform().Name
	end)

	const touch = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
	const name = if ok then platform elseif touch then "Mobile" else "PC"

	return {
		name = PLATFORMS[name] or name,
		mobile = if ok then name == "Android" or name == "IOS" else touch,
	}
end

const function AddAccount(key: string): (boolean, string?)
	const account, status = post(key, "accounts", {
		roblox_account_id = tostring(Player.UserId),
		roblox_account_name = Player.Name,
	}, "Failed to add account to dashboard:")

	return account ~= nil, if not account and status then PROBLEMS[status] else nil
end

const function SendMenu(key: string, menu: Types.DashboardMenu): boolean
	menu.version = Title
	menu.device = get_device()

	const path = `client-settings?roblox_account_id={Player.UserId}`
	return post(key, path, menu, "Failed to send settings to dashboard:") ~= nil
end

return {
	AddAccount = AddAccount,
	SendMenu = SendMenu,
}
