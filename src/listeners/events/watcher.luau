const ExperienceService = game:GetService("ExperienceService") :: any
const GuiService = game:GetService("GuiService") :: any
const source, loader, atlas, retries, place_id, link = ...

const env = getgenv()
const queue = env.queue_on_teleport or env.queueonteleport or env.queueteleport

while not game:IsLoaded() do
	task.wait(1)
	const ok, code = pcall(function()
		return GuiService:GetErrorCode().Value
	end)

	if ok and code >= 512 and code < 768 then
		task.wait(5)
		queue(atlas)

		const params = {
			placeId = place_id,
		}

		--524 =	PlacelaunchUnauthorized
		if retries > 1 and code ~= 524 then
			params.linkCode = link
			queue(loader:format(source, loader, atlas, retries - 1, place_id, link))
		end

		ExperienceService:LaunchExperience(params)
		return
	end
end
