const Manager = require("@s/core/manager")
const State = require("@s/state")

const Items = require("@s/listeners/state").Items
const Bucket = Items.Precise

const StateConfig = require("@s/core/config").State
const Hit = require("@s/utils/hit")

const FarmParticle = require("@s/movement").FarmParticle
const GetBuffInfo = require("@s/remotes").GetBuffInfo
const WaitWhile = require("@s/services").WaitWhile

Manager.Add("xflamelineup", function(context)
	const field = State.FieldName
	const field_pos = State.FieldPosition

	if not field or not field_pos then
		return false
	end

	const xflame = Items.XFlame
	const scorching = Items.Scorching

	-- stylua: ignore
	if
		not xflame or xflame < 18
		or not GetBuffInfo("Scorching Star Aura") and (not scorching or scorching < StateConfig.xflame_tokens)
	then
		return true
	end

	const range = if xflame >= 22 then 30 else 40
	context.Range = range

	context.Origin = field_pos
	context.XFlame = true

	if not Manager.EnabledTasks.precise then
		return true
	end

	if not next(Bucket) then
		Manager.EnabledTasks.preciseavoid = nil
		Manager.EnabledTasks.precisemaintain = nil
		Manager.EnabledTasks.precise = nil
		return false
	end

	-- Farm nearest target crosshair to the center for token link
	const speed = State.Humanoid.WalkSpeed
	const start_pos = State.Root.Position

	local id
	local nearest, nearestd

	for i, instance in Bucket do
		if instance.Field ~= field then
			continue
		end

		const pos = instance.Position
		const dx = pos.X - field_pos.X
		const dz = pos.Z - field_pos.Z
		const distance = dx * dx + dz * dz

		const travel = Vector3.new(pos.X - start_pos.X, 0, pos.Z - start_pos.Z).Magnitude

		if instance.End - os.clock() - 0.5 < travel / speed then
			continue
		end

		if
			nearestd and distance >= nearestd
			or distance > range * range
			or context.Avoid and Hit(context.Avoid, start_pos, pos)
		then
			continue
		end

		id = i
		nearest = pos
		nearestd = distance
	end

	-- targets are only activated within 4.25 studs
	if not nearest or not id or not FarmParticle(nearest, 2, Bucket, id) then
		return true
	end
	Items.PreciseCollected[id] = true

	WaitWhile(function()
		return not context.Cancelled and not context.Cancelled2 and id ~= nil and Bucket[id] ~= nil
	end, 4)

	return true
end, true, { "Avoid", "Loot", "Range", "Origin" })
return nil
