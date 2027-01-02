export type DashboardResult = {
	status: "success" | "warning" | "error",
	message: string,
}

export type DashboardReply = {
	command_id: unknown,
	status: string,
	message: string,
}

--- `id` and `value` are for one setting or button, `values` is for many settings.
export type DashboardCommandData = {
	id: string,
	value: unknown,
	values: unknown,
}

export type DashboardCommand = (data: DashboardCommandData) -> DashboardResult

--- A tab, folder or setting of the schema, without functions.
export type DashboardNode = { [string]: unknown }

--- `unsaved_values`: Labels and settings that are not in configs.
export type DashboardChanges = {
	type: "settings_changed",
	values: { [string]: unknown },
	unsaved_values: { [string]: unknown },
	choices: { [string]: { string } },
}

export type DashboardDevice = {
	name: string,
	mobile: boolean,
}

export type DashboardMenu = {
	menu: { DashboardNode },
	windows: { [string]: DashboardNode? },
	credits: { read string },
	values: { [string]: unknown },
	unsaved_values: { [string]: unknown },
	version: string?,
	device: DashboardDevice?,
}
