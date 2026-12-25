const Types = require("@s/types")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State

const Tasks = require("@s/core/tasks")
const RunService = require("@s/services").RunService

const ShiftLock = require("@s/movement/face").ShiftLock
const GetBuffInfo = require("@s/remotes").GetBuffInfo
const GetField = require("@s/tasks/farm/get_field")

const Items = require("@s/listeners/state").Items
const Bubbles = Items.Bubble
const Balloons = Items.Balloon
const Blooms = Items.Bloom
const Flames = Items.Flame

const DIRECTIONS = {
	North = Vector3.new(0, 0, -1),
	West = Vector3.new(-1, 0, 0),
	South = Vector3.new(0, 0, 1),
	East = Vector3.new(1, 0, 0),
}

const function face()
	while RunService.Heartbeat:Wait() do
		if State.Status == "farm" then
			const field = State.FieldName
			const field_pos = State.FieldPosition

			if not field or not field_pos then
				continue
			end

			const root = State.Root
			const start_pos = root.Position
			local nearest, nearestd

			const bubbles = StateConfig.face_bubbles
			const gbubbles = StateConfig.face_gbubbles

			if bubbles or gbubbles then
				for i, data in Bubbles do
					if not bubbles and not data.Gold then
						continue
					end

					const pos = data.Position

					if GetField(pos, data, Bubbles, i) ~= field then
						continue
					end

					const dx = pos.X - start_pos.X
					const dz = pos.Z - start_pos.Z
					const distance = dx * dx + dz * dz

					if distance > 36 and not (nearestd and distance <= nearestd) then
						nearest = pos
						nearestd = distance
					end
				end
			end

			const balloons = StateConfig.face_balloons
			const gballoons = StateConfig.face_gballoons

			if (balloons or gballoons) and GetBuffInfo("Tidal Surge") then
				for i, data in Balloons do
					if not balloons and data.Body.BrickColor.Name ~= "Gold" then
						continue
					end

					const pos = data.Body.Position

					if GetField(pos, data, Balloons, i) ~= field then
						continue
					end

					const dx = pos.X - start_pos.X
					const dz = pos.Z - start_pos.Z
					const distance = dx * dx + dz * dz

					if distance > 25 and not (nearestd and distance <= nearestd) then
						nearest = pos
						nearestd = distance
					end
				end
			end

			if StateConfig.face_blooms then
				for i, data in Blooms do
					const pos = data.Position

					if GetField(pos, data, Blooms, i) ~= field then
						continue
					end

					const dx = pos.X - start_pos.X
					const dz = pos.Z - start_pos.Z
					const distance = dx * dx + dz * dz

					if distance > 36 and not (nearestd and distance <= nearestd) then
						nearest = pos
						nearestd = distance
					end
				end
			end

			if StateConfig.face_fires then
				if StateConfig.face_refresh then
					local dont_refresh = false
					local flame

					for pos, data in Flames do
						if not data.Active or data.Dark or GetField(pos, data, Flames, pos) ~= field then
							continue
						end

						const timeleft = data.End - os.clock()
						const dx = pos.X - start_pos.X
						const dz = pos.Z - start_pos.Z
						const distance = dx * dx + dz * dz

						if timeleft > 3 and distance < 30 * 30 then
							dont_refresh = true
						end

						if distance > 25 then
							if
								timeleft < 3
								and distance < 30 * 30
								and (not nearestd or not flame or distance < nearestd)
							then
								flame = true
								nearest = pos
								nearestd = distance
							elseif not nearestd or not flame and distance < nearestd then
								flame = nil
								nearest = pos
								nearestd = distance
							end
						end
					end

					if nearest and flame then
						State.StopDig = nil
					else
						State.StopDig = dont_refresh
					end
				else
					for pos, data in Flames do
						if not data.Active or data.Dark or GetField(pos, data, Flames, pos) ~= field then
							continue
						end

						const dx = pos.X - start_pos.X
						const dz = pos.Z - start_pos.Z
						const distance = dx * dx + dz * dz

						if distance > 25 and not (nearestd and distance <= nearestd) then
							nearest = pos
							nearestd = distance
						end
					end
				end
			end

			if not nearest and StateConfig.face_center then
				const dx = field_pos.X - start_pos.X
				const dz = field_pos.Z - start_pos.Z
				const distance = dx * dx + dz * dz

				if distance > 36 then
					nearest = field_pos
				end
			end

			const use_gyro = StateConfig.farm_shiftlock or StateConfig.face_method == "BodyGyro"

			if use_gyro then
				local gyro = State.Gyro
				if not gyro or not gyro.Parent then
					gyro = Instance.new("BodyGyro")
					State.Gyro = gyro

					gyro.D = 0
					gyro.P = 5000
					gyro.Parent = root
				end
				assert(gyro)

				if StateConfig.farm_shiftlock then
					ShiftLock(true)
					const direction = DIRECTIONS[StateConfig.shiftlock_direction] or DIRECTIONS.North

					if StateConfig.face_method ~= "BodyGyro" then
						const camera = workspace.CurrentCamera
						const cam_pos = camera.CFrame.Position

						camera.CFrame = CFrame.lookAt(cam_pos, cam_pos + direction * 100 + Vector3.new(0, camera.CFrame.LookVector.Y * 100, 0))
					end

					gyro.MaxTorque = Vector3.new(0, math.huge, 0)
					gyro.CFrame = CFrame.lookAt(start_pos, start_pos + direction)

					if State.Humanoid then
						State.Humanoid.AutoRotate = false
					end
				elseif nearest then
					gyro.MaxTorque = Vector3.new(0, math.huge, 0)
					gyro.CFrame = CFrame.new(start_pos, nearest)
				else
					gyro.MaxTorque = Vector3.new(0, 0, 0)
				end
			else
				const gyro = State.Gyro
				if gyro then
					gyro.MaxTorque = Vector3.new(0, 0, 0)

					if State.Humanoid then
						State.Humanoid.AutoRotate = true
					end
				end

				if nearest then
					ShiftLock(true)
					const camera = workspace.CurrentCamera

					camera.CFrame = CFrame.lookAt(
						camera.CFrame.Position,
						Vector3.new(nearest.X, camera.CFrame.Position.Y - 30, nearest.Z)
					)
				end
			end
		else
			const gyro = State.Gyro

			if gyro then
				gyro:Destroy()
				State.Gyro = nil

				if State.Humanoid then
					State.Humanoid.AutoRotate = true
				end
			else
			end
		end
	end
end

return function(enabled: Types.ConfigValue?)
	if enabled and not Tasks.Get("face") then
		Tasks.Add("face", face)
	elseif
		not enabled
		and not StateConfig.face_balloons
		and not StateConfig.face_blooms
		and not StateConfig.face_bubbles
		and not StateConfig.face_center
		and not StateConfig.face_fires
		and not StateConfig.face_gballoons
		and not StateConfig.face_gbubbles
		and not StateConfig.farm_shiftlock
	then
		Tasks.Cancel("face")
		ShiftLock(false)

		State.StopDig = false
		const gyro = State.Gyro

		if gyro then
			gyro:Destroy()
			State.Gyro = nil
		end
	end
end
