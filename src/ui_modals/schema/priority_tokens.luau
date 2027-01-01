const UI = require("@s/ui_schema/builder")
const DupedTokens = require("@s/utils/constants/priority/duped")
const Tokens = require("@s/utils/constants/priority/tokens")

const names: { string } = {}
const default: { [string]: boolean? } = {}

for _, list in { DupedTokens, Tokens.Ability, Tokens.Loot, Tokens.Treats } do
	for _, token in list do
		table.insert(names, token.Name)

		if token.Default then
			default[token.Name] = true
		end
	end
end

return UI.Tab("Priority Tokens", "", {
	UI.Folder("Priority Tokens", {
		UI.Dropdown("Priority Tokens", "priority_tokens", names, default, {
			Multiple = true,
		}),
	}),
}, "priority_tokens_open")
