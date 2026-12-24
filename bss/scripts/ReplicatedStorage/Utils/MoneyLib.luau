-- Decompiled with Potassium's decompiler.

local u1 = {
    Suffixes = { "k", "M", "B", "T", "qd", "Qn", "sx", "Sp", "O", "N", "de", "Ud", "DD", "tdD", "qdD", "QnD", "sxD", "SpD", "OcD", "NvD", "Vgn", "UVg", "DVg", "TVg", "qtV", "QnV", "SeV", "SPG", "OVG", "NVG", "TGN", "UTG", "DTG", "tsTG", "qtTG", "QnTG", "ssTG", "SpTG", "OcTG", "NoTG", "QdDR", "uQDR", "dQDR", "tQDR", "qdQDR", "QnQDR", "sxQDR", "SpQDR", "OQDDr", "NQDDr", "qQGNT", "uQGNT", "dQGNT", "tQGNT", "qdQGNT", "QnQGNT", "sxQGNT", "SpQGNT", "OQQGNT", "NQQGNT", "SXGNTL" },
    LongSuffixes = { "Thousand", "Million", "Billion", "Trillion", "Quadrillion", "Quintillion", "sx", "Sp", "O", "N", "de", "Ud", "DD", "tdD", "qdD", "QnD", "sxD", "SpD", "OcD", "NvD", "Vgn", "UVg", "DVg", "TVg", "qtV", "QnV", "SeV", "SPG", "OVG", "NVG", "TGN", "UTG", "DTG", "tsTG", "qtTG", "QnTG", "ssTG", "SpTG", "OcTG", "NoTG", "QdDR", "uQDR", "dQDR", "tQDR", "qdQDR", "QnQDR", "sxQDR", "SpQDR", "OQDDr", "NQDDr", "qQGNT", "uQGNT", "dQGNT", "tQGNT", "qdQGNT", "QnQGNT", "sxQGNT", "SpQGNT", "OQQGNT", "NQQGNT", "SXGNTL" },
    CachedShorts = {}
};

local function sqrtfac(p2) -- Line: 29
    return math.floor(p2 ^ 0.5714285714285714 * 38.48334897033503 / 1) * 0.00023999999999999998;
end;

function u1.RebornPrice(p3) -- Line: 34
    local v4 = p3 > 5000 and 5000 or p3;
    local _ = p3 - v4;
    local v5 = math.floor(v4 / 1) * 0.00023999999999999998;
    local v6 = p3 <= 5000 and 0 or math.floor(p3 ^ 0.5714285714285714 * 38.48334897033503 / 1) * 0.00023999999999999998 - 1.19976;
    local v7 = ((math.floor(p3 / 5) * 2 + 1) * (math.floor(p3 / 25) * 100 + 1) * (math.floor(p3 / 500) * 1000 + 1) * 2.5e19) ^ (v5 + 1 + v6);

    return v7 > 2.4999999999999998e181 and 2.4999999999999998e181 or v7;
end;

function u1.LifeSkips(p8, p9) -- Line: 61
    -- upvalues: u1 (copy)
    local v10 = u1.RebornPrice(p8);

    for i = 20, 1, -1 do
        if v10 * 10 ^ (i * 3) < p9 then
            return i;
        end;

        local _ = i;
    end;

    return 0;
end;

function u1.HandleLife(p11) -- Line: 74
    local v12 = tostring(p11);
    local v13 = tostring(p11);
    local string_len_ret = string.len(v13);
    local string_sub_ret = string.sub(v12, string_len_ret);
    local v14 = tonumber(string_sub_ret);

    return tostring(p11) .. (p11 <= 20 and p11 >= 10 and "th" or (v14 == 1 and "st" or (v14 == 2 and "nd" or (v14 == 3 and "rd" or "th"))));
end;

function u1.ShortToLong(p15) -- Line: 91
    -- upvalues: u1 (copy)
    if u1.CachedShorts[p15] ~= nil then
        return u1.CachedShorts[p15];
    end;

    local v16 = nil;
    local string_find_ret = string.find(p15, "e%+");

    if string_find_ret == nil then
        for i, v in pairs(u1.Suffixes) do
            if string.find(p15, v) ~= nil then
                local v17 = string.len(p15) - string.len(v) + 1;

                if string.sub(p15, v17) == v then
                    local v18 = string.len(p15) - string.len(v);
                    local string_sub_ret = string.sub(p15, 1, v18);
                    v16 = tonumber(string_sub_ret) * 10 ^ (3 * i);
                end;
            end;
        end;
    else
        local v19 = tostring(p15);
        local string_sub_ret = string.sub(v19, 1, 1);
        local v20 = tonumber(string_sub_ret);
        local v21 = tostring(p15);
        local string_sub_ret2 = string.sub(v21, string_find_ret + 2);
        v16 = v20 * 10 ^ tonumber(string_sub_ret2);
    end;

    u1.CachedShorts[p15] = v16;

    return v16;
end;

local function shorten(p22) -- Line: 120
    -- upvalues: u1 (copy)
    local math_abs_ret = math.abs(p22);
    local v23 = false;

    for i, _ in pairs(u1.Suffixes) do
        if 10 ^ (3 * i) > math_abs_ret then
            local v24 = math_abs_ret / 10 ^ (3 * (i - 1));
            local string_find_ret = string.find(tostring(v24), ".");

            if string_find_ret then
                local v25 = tostring(v24);
                string_find_ret = string.sub(v25, 4, 4) ~= ".";
            end;

            local v26 = tostring(v24);
            math_abs_ret = string.sub(v26, 1, string_find_ret and 4 or 3) .. (u1.Suffixes[i - 1] or "");
            v23 = true;
            break;
        end;
    end;

    if not v23 then
        local math_floor_ret = math.floor(math_abs_ret);
        math_abs_ret = tostring(math_floor_ret);
    end;

    if p22 < 0 then
        return "-" .. math_abs_ret;
    end;

    return math_abs_ret;
end;

local function shortenLeaderboard(p27, p28, p29) -- Line: 145
    -- upvalues: u1 (copy)
    local math_abs_ret = math.abs(p27);
    local v30 = p28 or 3;
    local v31 = false;

    for i, _ in pairs(u1.Suffixes) do
        if 10 ^ (3 * i) > math_abs_ret then
            local v32 = math_abs_ret / 10 ^ (3 * (i - 1));
            local string_find_ret = string.find(tostring(v32), ".");

            if string_find_ret then
                local v33 = tostring(v32);
                local _ = string.sub(v33, 4, 4) == ".";
            end;

            local v34;

            if p29 then
                v34 = u1.LongSuffixes;
            else
                v34 = u1.Suffixes;
            end;

            local v35 = tostring(v32);
            local v36;

            if string_find_ret then
                v36 = v30 + 1;
            else
                v36 = v30;
            end;

            local string_sub_ret = string.sub(v35, 1, v36);
            local v37;

            if v30 == 3 then
                v37 = i;
            else
                if string_find_ret then
                    v37 = i;

                    while string.len(string_sub_ret) < v36 do
                        string_sub_ret = string_sub_ret .. "0";
                    end;
                else
                    v37 = i;
                end;

                string_sub_ret = string_sub_ret .. " ";
            end;

            math_abs_ret = string_sub_ret .. (v34[v37 - 1] or "");
            v31 = true;
            break;
        end;
    end;

    if not v31 then
        local math_floor_ret = math.floor(math_abs_ret);
        math_abs_ret = tostring(math_floor_ret);
    end;

    if p27 < 0 then
        return "-" .. math_abs_ret;
    end;

    return math_abs_ret;
end;

function u1.HandleMoney(p38, p39) -- Line: 219
    -- upvalues: shorten (copy)
    if p38 < 0 then
        return "(-" .. shorten(math.abs(p38), p39) .. ")";
    end;

    return shorten(p38, p39);
end;

function u1.DealWithPoints(p40) -- Line: 229
    -- upvalues: shorten (copy)
    return shorten(p40);
end;

function u1.NumToString(p41, p42, p43) -- Line: 233
    -- upvalues: shorten (copy)
    return shorten(p41, p42, p43);
end;

function u1.ToString(p44, p45, p46) -- Line: 237
    -- upvalues: shorten (copy)
    return shorten(p44, p45, p46);
end;

function u1.ToStringLeaderboard(p47, p48, p49) -- Line: 243
    -- upvalues: shortenLeaderboard (copy)
    return shortenLeaderboard(p47, p48, p49);
end;

return u1;