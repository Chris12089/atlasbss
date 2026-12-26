const Manager = require("@s/core/manager")
const State = require("@s/state")

const Bucket = require("@s/listeners/state").Items.DupedTokens
const StateConfig = require("@s/core/config").State
const Tokens = require("@s/utils/constants/duped_tokens")

const GetField = require("@s/tasks/farm/get_field")
const CheckRange = require("@s/tasks/farm/check_range")
const Hit = require("@s/utils/hit")

const FarmParticle = require("@s/movement").FarmParticle
const WaitWhile = require("@s/services").WaitWhile

const id_to_name: { [string]: string? } = {}
for _, token in Tokens do
	id_to_name[token.Icon] = token.Name
end

Manager.Add("dupedtokens", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.dupedtokens = nil
		return true
	end

	-- stylua: ignore start
	const field = State.FieldName
	if not field then return false end
	-- stylua: ignore end

	const start_pos = State.Root.Position

	local id
	local nearest, nearestd

	for i, data in Bucket do
		const name = if data.IconId then id_to_name[data.IconId] else nil
		if not name or not StateConfig.duped_tokens_wl[name] then
			Bucket[i] = nil
			continue
		end

		const pos = data.Position
		if GetField(pos, data, Bucket, i) ~= field then
			continue
		end

		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if
			nearestd and distance >= nearestd
			or context.XFlame and not CheckRange(pos, context.Origin, context.Range)
			or context.Avoid and Hit(context.Avoid, start_pos, pos)
		then
			continue
		end

		id = i
		nearest = data
		nearestd = distance
	end

	if not nearest then
		return true
	end

	if FarmParticle(nearest.Position, 4, Bucket, id) then
		WaitWhile(function()
			return not context.Cancelled and not context.Cancelled2 and id ~= nil and Bucket[id] ~= nil
		end, 1.5)
	end

	return true
end, true, { "Loot" })
return nil
