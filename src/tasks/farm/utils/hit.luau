const Types = require("@s/types")
const Context = require("@s/state").Context

return function(items: Types.AvoidMap, start_position: Vector3, end_position: Vector3): boolean
	const start_x, start_y, start_z = start_position.X, start_position.Y, start_position.Z
	const dx = end_position.X - start_x
	const dy = end_position.Y - start_y
	const dz = end_position.Z - start_z
	const path_dist_sq = dx * dx + dy * dy + dz * dz

	for avoid, radius in items do
		const center = if typeof(avoid) == "Vector3" then avoid else avoid.Position
		const radius_sq = radius * radius

		-- Diff between start and avoid center
		const dx_avoid, dy_avoid, dz_avoid = center.X - start_x, center.Y - start_y, center.Z - start_z

		-- If endpos is inside avoidpos range
		const dx_end, dy_end, dz_end = dx_avoid - dx, dy_avoid - dy, dz_avoid - dz
		if dx_end * dx_end + dy_end * dy_end + dz_end * dz_end < radius_sq then
			return true
		end

		-- If startpos is inside avoidpos range allow it so player can escape
		local path_radius_sq = radius_sq
		const start_dist_sq = dx_avoid * dx_avoid + dy_avoid * dy_avoid + dz_avoid * dz_avoid

		if start_dist_sq <= radius_sq then
			-- but dont walk through a mob
			const reach = if Context.AvoidMobs and typeof(avoid) ~= "Vector3" then radius - 5 else 0
			path_radius_sq = reach * reach

			if start_dist_sq <= path_radius_sq then
				continue
			end
		end

		-- If closest point of path is inside range (dont check ends again)
		const dot_product = dx_avoid * dx + dy_avoid * dy + dz_avoid * dz

		if dot_product > 0 and dot_product < path_dist_sq then
			const path_scale = dot_product / path_dist_sq

			const dx_path = dx_avoid - dx * path_scale
			const dy_path = dy_avoid - dy * path_scale
			const dz_path = dz_avoid - dz * path_scale

			if dx_path * dx_path + dy_path * dy_path + dz_path * dz_path < path_radius_sq then
				return true
			end
		end
	end

	return false
end
