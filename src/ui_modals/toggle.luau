const Types = require("@s/types")
const CreateModal = require("@s/library/elements/modal")

type Modal = typeof(CreateModal(nil :: any, nil, ""))

--- Returns a function that opens the modal, or closes it when it is already open.
return function(title: string, setup: (modal: Modal) -> (), min_size: Vector2?)
	local modal_instance: Frame?

	return function(library: Types.UI)
		if modal_instance then
			modal_instance:Destroy()
			modal_instance = nil
			return
		end

		const modal = CreateModal(library.Screen, library.Main, title, min_size)
		modal_instance = modal.Instance

		modal.Instance.Destroying:Once(function()
			modal_instance = nil
		end)

		setup(modal)
	end
end
