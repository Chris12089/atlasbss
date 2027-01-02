const CreateToggle = require("@s/ui_modals/toggle")
const CreateSwitches = require("@s/ui_modals/switches")
const DupedTokens = require("@s/utils/constants/priority/duped")

return CreateToggle("Allowed Duped Tokens", function(modal)
	const box = modal.Box
	const add_switch = CreateSwitches(box.TextBox)

	for _, token in DupedTokens do
		add_switch(box, "duped_tokens_wl", token.Name)
	end
end)
