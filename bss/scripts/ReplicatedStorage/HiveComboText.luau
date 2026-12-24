-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {
    Hive = { Color3.fromRGB(255, 236, 137), Color3.fromRGB(126, 116, 69) },
    Bee = { Color3.fromRGB(197, 255, 202), Color3.fromRGB(45, 80, 59) },
    Neighbor = { Color3.fromRGB(197, 255, 202), Color3.fromRGB(45, 80, 59) },
    Level = { Color3.fromRGB(255, 255, 255), Color3.fromRGB(70, 80, 90) },
    Negative = { Color3.fromRGB(255, 211, 211), Color3.fromRGB(80, 19, 19) }
};
local u3 = { "Lob Speed" };
local u4 = { "no longer" };

local function addBeeLines(p5, p6, p7, p8) -- Line: 72
    local BeeStatMods = require(game.ReplicatedStorage.BeeStats.BeeStatMods);

    for _, v in ipairs(p8 or {}) do
        local Type = BeeStatMods.GetType(v.Stat);

        if Type and Type.Desc then
            local v9, v10 = Type.Desc(v);
            local v11 = {
                Kind = p6,
                Text = p7 .. tostring(v9),
                Negative = v10 == false
            };
            table.insert(p5, v11);
        end;
    end;
end;

local function isDownside(p12) -- Line: 87
    -- upvalues: u3 (copy), u4 (copy)
    if type(p12) ~= "string" then
        return false;
    end;

    local string_gsub_ret = string.gsub(p12, "^%s+", "");

    if string.sub(string_gsub_ret, 1, 3) == "•" then
        string_gsub_ret = string.gsub(string.sub(string_gsub_ret, 4), "^%s+", "");
    end;

    if string.match(string_gsub_ret, "^%-%d") then
        local string_lower_ret = string.lower(string_gsub_ret);

        for _, v in ipairs(u3) do
            if string.find(string_lower_ret, string.lower(v), 1, true) then
                return false;
            end;
        end;

        return true;
    end;

    local string_match_ret = string.match(string_gsub_ret, "^[xX]([%d%.]+)");

    if string_match_ret then
        string_match_ret = tonumber(string_match_ret);
    end;

    if string_match_ret and string_match_ret < 1 then
        return true;
    end;

    local string_lower_ret = string.lower(string_gsub_ret);

    for _, v in ipairs(u4) do
        if string.find(string_lower_ret, string.lower(v), 1, true) then
            return true;
        end;
    end;

    if string.sub(string_gsub_ret, 1, 1) == "+" then
        local string_lower_ret2 = string.lower(string_gsub_ret);

        for _, v in ipairs(u3) do
            if string.find(string_lower_ret2, string.lower(v), 1, true) then
                return true;
            end;
        end;
    end;

    return false;
end;

function v1.GetLines(p13, p14) -- Line: 136
    -- upvalues: isDownside (copy), addBeeLines (copy)
    local v15 = {};
    local v16 = p13.Level or 1;

    if p14 then
        local v17 = {
            Kind = "Locked",
            Negative = true,
            Text = string.format("Locked: Requires Lvl %d", v16)
        };
        table.insert(v15, v17);
    elseif v16 > 1 then
        local v18 = {
            Kind = "Level",
            Negative = false,
            Text = string.format("Requires Lvl %d", v16)
        };
        table.insert(v15, v18);
    end;

    if type(p13.Display) == "string" and p13.Display ~= "" then
        local v19 = {};

        for _, v in ipairs(string.split(p13.Display, "\n")) do
            local string_gsub_ret = string.gsub(string.gsub(v, "^%s+", ""), "%s+$", "");

            if string.sub(string_gsub_ret, 1, 3) == "•" then
                string_gsub_ret = string.gsub(string.sub(string_gsub_ret, 4), "^%s+", "");
            end;

            if string_gsub_ret ~= "" then
                table.insert(v19, string_gsub_ret);
            end;
        end;

        if #v19 <= 0 then
            table.insert(v15, {
                Kind = "Hive",
                Negative = false,
                Text = "[Hive Bonus] " .. p13.Display
            });

            return v15;
        end;

        for _, v in ipairs(v19) do
            local v20 = {
                Kind = "Hive",
                Text = "[Hive Bonus] " .. v,
                Negative = isDownside(v)
            };
            table.insert(v15, v20);
        end;

        return v15;
    end;

    local StatModifiers = require(game.ReplicatedStorage.StatModifiers);

    for _, v in ipairs(p13.HiveBonus or {}) do
        local v21, v22 = StatModifiers.Description(v);
        local v23 = {
            Kind = "Hive",
            Text = "[Hive Bonus] " .. tostring(v21),
            Negative = v22 == true
        };
        table.insert(v15, v23);
    end;

    addBeeLines(v15, "Bee", "[Bee Bonus] ", p13.BeeBonus);
    addBeeLines(v15, "Neighbor", "[Neighbor Bonus] ", p13.NeighborBonus);

    return v15;
end;

function v1.GetLineColors(p24) -- Line: 208
    -- upvalues: u2 (copy)
    local v25 = u2[p24.Kind] or u2.Level;

    if p24.Negative then
        v25 = u2.Negative;
    end;

    return v25[1], v25[2];
end;

return v1;