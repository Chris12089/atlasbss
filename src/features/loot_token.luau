--!strict
-- Items are worth a second walk: reaching a token doesn't mean that the game gave it to us.
-- It is only done when the game says "Collect", or after a few tries.

export type LootTries = {
	--- Every bucket this token is in
	read Bucket1: { [any]: any },
	read Bucket2: { [any]: any }?,
	read End: number,
	--- An item, and not only a token of a bee
	Item: boolean?,
	Tries: number?,
	RetryAt: number?,
}

const MAX_TRIES = 4
--the answer of the game takes a moment
const RETRY_SECONDS = 0.5
const RANGE = 4
--closer after a miss
const RETRY_RANGE = 2

--- We were at the token. True when it stays on the list, because it may still lie there.
const function Visited(token: LootTries?, id: any, now: number): boolean
	if not token or not token.Item then
		return false
	end

	const tries = (token.Tries or 0) + 1
	token.Tries = tries
	token.RetryAt = now + RETRY_SECONDS

	if tries < MAX_TRIES then
		return true
	end

	token.Bucket1[id] = nil
	if token.Bucket2 then
		token.Bucket2[id] = nil
	end
	return false
end

--- The token is still there when we arrive, and it wasn't visited just now.
const function CanReach(token: LootTries?, now: number, distance: number, speed: number): boolean
	if not token then
		return true
	elseif token.RetryAt and now < token.RetryAt then
		return false
	end
	return token.End - now - 0.5 >= distance / speed
end

const function Range(token: LootTries?): number
	return if token and token.Tries then RETRY_RANGE else RANGE
end

return {
	Visited = Visited,
	CanReach = CanReach,
	Range = Range,
}
