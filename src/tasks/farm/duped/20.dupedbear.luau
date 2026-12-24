const Manager = require("@s/core/manager")
const State = require("@s/state")

const Bucket = require("@s/listeners/state").Items.DupedBear
const BearMorphIcons = require("@s/utils/constants/bear_morph")
const GetBuffInfo = require("@s/remotes").GetBuffInfo

const GetField = require("@s/tasks/farm/get_field")
const CheckRange = require("@s/tasks/farm/check_range")
const Hit = require("@s/utils/hit")

const Services = require("@s/services")
const RunService = Services.RunService

const id_to_buff = {}
for morph, id in BearMorphIcons do
	id_to_buff[id] = morph
end

Manager.Add("dupedbear", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.dupedbear = nil
		return false
	end

	-- stylua: ignore start
	const field = State.FieldName
	if not field then return false end
	-- stylua: ignore end

	const root, humanoid = State.Root, State.Humanoid
	const start_pos = root.Position

	local id
	local nearest, nearestd

	for i, data in Bucket do
		if not data.IconId or data.End - os.clock() > 6 and GetBuffInfo(id_to_buff[data.IconId]) then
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

	const start = os.clock()
	local last = start_pos
	local stuck = 0

	while true do
		if context.Cancelled or context.Cancelled2 or id and not Bucket[id] then
			return true
		end

		const dx = nearest.Position.X - start_pos.X
		const dz = nearest.Position.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if nearest.ChargeStart or distance < 16 then
			break
		end

		humanoid:Move(Vector3.new(dx, 0, dz).Unit, false)
		const dt = RunService.PreRender:Wait()

		if os.clock() - start > 0.2 and (root.Position - last).Magnitude < 0.1 then
			stuck += dt
			if stuck > 0.1 then
				return true
			end
		else
			last = root.Position
			stuck = 0
		end
	end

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
