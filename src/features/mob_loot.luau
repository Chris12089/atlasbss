const Manager = require("@s/core/manager")
const StateConfig = require("@s/core/config").State

const Items = require("@s/listeners/state").Items
const TokensIdMap = Items.TokensIdMap

-- the loot lands in a ring around the mob
const RADIUS_SQ = 25 * 25
-- the loot and the death do not always arrive in the same order
const BEFORE = 1.5
const AFTER = 4

const deaths: { { read Pos: Vector3, read Time: number } } = {}

const function is_near(a: Vector3, b: Vector3): boolean
	const dx, dz = a.X - b.X, a.Z - b.Z
	return dx * dx + dz * dz <= RADIUS_SQ
end

--- Whether a token that spawned now was dropped by an aphid
const function IsLoot(pos: Vector3): boolean
	const now = os.clock()

	for i = #deaths, 1, -1 do
		const death = deaths[i]
		if now - death.Time > AFTER then
			table.remove(deaths, i)
		elseif is_near(pos, death.Pos) then
			return true
		end
	end

	return false
end

--- Collects everything that dropped around `pos` first, honey and treats too
const function Died(field: string, pos: Vector3)
	const bucket = Items.Field[field]
	if not bucket or not StateConfig.aphid_loot then
		return
	end

	const now = os.clock()
	table.insert(deaths, { Pos = pos, Time = now })

	for _, source in { bucket.Token, bucket.TreatToken } do
		for id, token_pos in source do
			const token = TokensIdMap[id]

			if token and now - token.Start <= BEFORE and is_near(token_pos, pos) then
				source[id] = nil
				bucket.PriorityToken[id] = token_pos

				TokensIdMap[id] = {
					Start = token.Start,
					End = token.End,
					Bucket1 = bucket.PriorityToken,
					Bucket2 = token.Bucket2,
				}
			end
		end
	end

	-- the way to the loot is free now
	Manager.CancelTask2("prio_token")
end

return {
	IsLoot = IsLoot,
	Died = Died,
}
