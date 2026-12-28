const UI = require("@s/ui_schema/builder")
const Tokens = require("@s/utils/constants/duped_tokens")

const names: { string } = {}
for _, token in Tokens do
	table.insert(names, token.Name)
end

return UI.Tab("Duped Tokens", "", {
	UI.Folder("Duped Tokens", {
		UI.Dropdown("Allowed Duped Tokens", "duped_tokens_wl", names, {
			Inspire = true,
			Scratch = true,
			["Festive Mark"] = true,
		}, {
			Multiple = true,
		}),
	}),
}, "duped_tokens_open")
