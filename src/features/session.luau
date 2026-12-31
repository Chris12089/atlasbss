const Types = require("@s/types")
const Remotes = require("@s/remotes")

export type Session = {
	Start: number,
	Honey: number,
	Inventory: { [string]: number },
	ReceivedCursor: { [Types.EggTypeName]: number? }?,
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
	Session.Honey = 0
	Session.Inventory = GetInventory()
	const received = Remotes.Cache().Totals.EggsReceived
	Session.ReceivedCursor = if received then table.clone(received) else nil
end

return {
	State = Session,
	GetInventory = GetInventory,
	Reset = Reset,
}
