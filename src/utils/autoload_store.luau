local function Read(exists, read, decode, path)
	local ok, found = pcall(exists, path)
	if not ok then
		return nil, "Failed to check autoload file"
	end

	if not found then
		return {}, nil
	end

	local read_ok, raw = pcall(read, path)
	if not read_ok or type(raw) ~= "string" then
		return nil, "Failed to read autoload file"
	end

	if not raw:match("^%s*{") and not raw:match("^%s*%[%s*%]%s*$") then
		return nil, "Invalid autoload JSON"
	end

	local decoded, data = pcall(decode, raw)
	if not decoded or type(data) ~= "table" then
		return nil, "Invalid autoload JSON"
	end

	local map = {}
	for key, entry in pairs(data) do
		if type(key) == "string" and key ~= "" and type(entry) == "table" then
			local config, username = entry[1], entry[2]
			if type(config) == "string" and config ~= "" and type(username) == "string" and username ~= "" then
				map[key] = { config, username }
			end
		end
	end

	return map, nil
end

local function Update(read_map, write_map, edit)
	local map, err = read_map()
	if not map then
		return false, err, nil
	end

	edit(map)
	local ok, reason = write_map(map)
	if not ok then
		return false, reason, nil
	end

	return true, nil, map
end

return {
	Read = Read,
	Update = Update,
}
