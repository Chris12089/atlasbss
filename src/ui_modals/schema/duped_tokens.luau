const UI = require("@s/ui_schema/builder")
const DupedTokens = require("@s/utils/constants/priority/duped")

const names: { string } = {}
const default: { [string]: boolean? } = {}

for _, token in DupedTokens do
	table.insert(names, token.Name)

	if token.Default then
		default[token.Name] = true
	end
end

return UI.Tab("Duped Tokens", "", {
	UI.Folder("Duped Tokens", {
		UI.Dropdown("Allowed Duped Tokens", "duped_tokens_wl", names, default, {
			Multiple = true,
		}),
	}),
}, "duped_tokens_open")
