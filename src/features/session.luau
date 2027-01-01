const Activity = require("@s/features/activity_clock")
const Types = require("@s/types")
const Remotes = require("@s/remotes")

export type Session = {
	Start: number,
	Honey: number,
	Inventory: { [string]: number },
}

const Session: Session = {
	Start = os.clock(),
	Honey = 0,
	Inventory = {},
}

const function GetInventory(): { [string]: number }
	const inventory: { [string]: number } = {}

	for name, amount in Remotes.Cache().Eggs do
		const egg = Remotes.EggTypes[name :: Types.EggTypeName]

		if
			not egg.Hidden
			and not egg.System
			and not egg.HideRow
			and not egg.PlanterTypeDef
			and egg.DisplayName
			and amount > 0
		then
			inventory[egg.DisplayName] = amount
		end
	end

	return inventory
end

const function Reset()
	Session.Start = os.clock()
	Activity.Reset(Session.Start)
	Session.Honey = 0
	Session.Inventory = GetInventory()
end

return {
	State = Session,
	GetInventory = GetInventory,
	Reset = Reset,
}
