const function ShortcutCost(label: string, distance: number, walk_speed: number): number
	local seconds: number
	if label == "BluePortal" or label == "RedPortal" then
		seconds = 1.5
	elseif label == "BlueCannon" or label == "YellowCannon" or label == "Slingshot" then
		seconds = 2 + distance / 90
	else
		seconds = 0.6 + distance / 110
	end

	return seconds * walk_speed
end

return ShortcutCost
