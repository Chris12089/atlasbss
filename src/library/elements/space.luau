local space_instance: Frame

return function(parent: Instance, height: number?)
	if not space_instance then
		const space = Instance.new("Frame")
		space_instance = space

		space.BackgroundTransparency = 1
		space.Size = UDim2.new(1, 0, 0, 20)
	end

	const space = space_instance:Clone()
	if height then
		space.Size = UDim2.new(1, 0, 0, height)
	end

	space.Parent = parent
	return space
end
