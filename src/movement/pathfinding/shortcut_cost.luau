--- Travel time of cannons, portals and the slingshot in walked studs, so a route compares real time.
--- Red Cannon to Pine: 5.4 s for 525 studs, measured in game. The other cannons add the 1 s wait after launch.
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
