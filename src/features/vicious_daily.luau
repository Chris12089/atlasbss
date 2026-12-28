const Services = require("@s/services")
const path = `atlas/_vicious_{Services.LocalPlayer.UserId}.txt`

-- Only kills observed on this device count toward the daily filter.
const function today(): number
	return math.floor(workspace:GetServerTimeNow() / 86400)
end

local lastDay: number? = nil
if isfile(path) then
	const ok, value = pcall(readfile, path)
	if ok then lastDay = tonumber(value) end
end

const function record()
	lastDay = today()
	const ok, err = pcall(writefile, path, tostring(lastDay))
	if not ok then warn(`Atlas could not save the Vicious Bee kill: {err}`) end
end

return {
	Record = record,
	Claimed = function(): boolean return lastDay == today() end,
}
