const State = require("@s/state")
const StateConfig = require("@s/core/config").State
const HttpService = require("@s/services").HttpService

const Integrations = require("@s/integrations")
const HttpRequest = Integrations.Req
const GetUrl = Integrations.GetUrl

export type WebhookField = {
	name: string,
	value: string,
	inline: boolean,
}

export type WebhookEmbed = {
	author: { name: string, icon_url: string },
	description: string?,
	fields: { WebhookField }?,
	image: { url: string }?,
}

const function CanSend(): boolean
	return State.Active and StateConfig.webhook and StateConfig.webhook_url ~= ""
end

const function CreateEmbed(title: string, description: string?): WebhookEmbed
	return {
		author = { name = title, icon_url = GetUrl("icon.png") },
		description = description,
	}
end

const function Post(embeds: { WebhookEmbed }?, image: string?, content: string?): boolean
	const json = HttpService:JSONEncode({
		username = "Atlas BSS",
		avatar_url = GetUrl("icon.png"),
		content = content,
		embeds = embeds,
	})

	local content_type = "application/json"
	local body = json

	if image then
		content_type = "multipart/form-data; boundary=boundary"
		body = '--boundary\nContent-Disposition: form-data; name="payload_json"\n\n'
			.. json
			.. "\n"
			.. '--boundary\nContent-Disposition: form-data; name="file[0]"; filename="image.png"\n'
			.. "Content-Type: image/png\n\n"
			.. image
			.. "\n--boundary--"
	end

	return HttpRequest({
		Method = "POST",
		Url = StateConfig.webhook_url,
		Headers = { ["Content-Type"] = content_type },
		Body = body,
	}, "Failed to send webhook:") ~= nil
end

const function SendEmbed(title: string, description: string): boolean
	return Post({ CreateEmbed(title, description) })
end

return {
	CanSend = CanSend,
	CreateEmbed = CreateEmbed,
	Post = Post,
	SendEmbed = SendEmbed,
}
