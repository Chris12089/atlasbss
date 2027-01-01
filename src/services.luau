export type ClientPlayer = Player & {
	read SpawnPos: CFrameValue,
	read Honeycomb: ObjectValue & {
		read Value: typeof(workspace.Honeycombs.Hive1)?,
	},
	read CoreStats: Folder & {
		read Capacity: NumberValue,
		read Honey: NumberValue,
		read Pollen: NumberValue,
	},
}

export type ExperienceService = {
	LaunchExperience: (self: ExperienceService, params: { [string]: string | number }) -> (),
}

const function gs(s: string)
	const service = game:GetService(s)
	return if cloneref then cloneref(service) else service
end

const Players = gs("Players") :: Players
const RunService = gs("RunService") :: RunService

const function WaitWhile(predicate: () -> boolean, timeout: number?): boolean
	const limit = timeout or 2
	const end_time = os.clock() + limit

	while predicate() do
		-- stylua: ignore
		if os.clock() >= end_time then return false end
		RunService.Heartbeat:Wait()
	end

	return true
end

const function SetRendering(enabled: boolean)
	(RunService :: any):Set3dRenderingEnabled(enabled)
end

return {
	WaitWhile = WaitWhile,
	SetRendering = SetRendering,
	Players = Players,
	RunService = RunService,

	LocalPlayer = (Players.LocalPlayer :: any) :: ClientPlayer,
	ReplicatedStorage = gs("ReplicatedStorage") :: ReplicatedStorage,
	ReplicatedFirst = gs("ReplicatedFirst") :: ReplicatedFirst,

	CoreGui = gs("CoreGui") :: CoreGui,
	TweenService = gs("TweenService") :: TweenService,
	TextService = gs("TextService") :: TextService,

	StarterGui = gs("StarterGui") :: StarterGui,
	GuiService = gs("GuiService") :: GuiService,

	VirtualUser = gs("VirtualUser") :: VirtualUser,
	UserInputService = gs("UserInputService") :: UserInputService,
	HttpService = gs("HttpService") :: HttpService,
	Lighting = gs("Lighting") :: Lighting,

	TeleportService = gs("TeleportService") :: TeleportService,
	ExperienceService = gs("ExperienceService") :: ExperienceService,
}
