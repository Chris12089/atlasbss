return function(t: { [any]: any }): number
	local total = 0
	for _ in t do
		total += 1
	end
	return total
end
