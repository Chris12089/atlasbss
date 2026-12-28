const Manager = require("@s/core/manager")
const State = require("@s/state")

const QuestTasks = require("@s/features/quests").State.Tasks
const Bucket = require("@s/listeners/state").Items.DupedTokens
const Tokens = require("@s/utils/constants/duped_tokens")

const FarmParticle = require("@s/movement").FarmParticle
const StateConfig = require("@s/core/config").State

const GetField = require("@s/tasks/farm/get_field")
const CheckRange = require("@s/tasks/farm/check_range")
const Hit = require("@s/utils/hit")

const Services = require("@s/services")
const RunService = Services.RunService
const WaitWhile = Services.WaitWhile

const id_to_name: { [string]: string? } = {}
for _, token in Tokens do
	id_to_name[token.Icon] = token.Name
end

Manager.Add("dupedtokens", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.dupedtokens = nil
		return true
	end

	if not StateConfig.duped_tokens and not QuestTasks.DupedTokens then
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
		if not QuestTasks.DupedTokens then
			const name = if data.IconId then id_to_name[data.IconId] else nil
			if not name or not StateConfig.duped_tokens_wl[name] then
				Bucket[i] = nil
				continue
			end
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

	if not FarmParticle(nearest.Position, 4, Bucket, id) then
		return false
	end

	WaitWhile(function()
		return not context.Cancelled
			and not context.Cancelled2
			and nearest ~= nil
			and not nearest.ChargeStart
			and id ~= nil
			and Bucket[id] ~= nil
	end, 1.5)

	while
		not context.Cancelled
		and not context.Cancelled2
		and nearest.ChargeStart
		and os.clock() - nearest.ChargeStart < 1
	do
		RunService.Heartbeat:Wait()
	end

	return true
end, true, { "Loot" })
return nil
