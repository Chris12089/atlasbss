-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 3, Name: digitalNotation
    local v3 = tonumber(p1);

    if v3 <= 0 then
        return "";
    end;

    local math_floor_ret = math.floor(v3 / 86400);
    local math_floor_ret2 = math.floor(v3 / 3600 - math_floor_ret * 24);
    local math_floor_ret3 = math.floor(v3 / 60 - math_floor_ret * 1440 - math_floor_ret2 * 60);
    local math_floor_ret4 = math.floor(v3 - math_floor_ret * 86400 - math_floor_ret2 * 3600 - math_floor_ret3 * 60);
    local v4, v5, v6, v7;

    if p2 then
        v4 = "d";
        v5 = "h";
        v6 = "m";
        v7 = "s";
    else
        v4 = ":";
        v5 = ":";
        v6 = ":";
        v7 = "";
    end;

    local v8;

    if math_floor_ret > 0 then
        local v9 = math_floor_ret .. v4;

        if math_floor_ret2 <= 9 then
            v9 = v9 .. "0";
        end;

        v8 = v9 .. math_floor_ret2 .. v5;
    else
        v8 = math_floor_ret2 .. v5;
    end;

    if math_floor_ret > 0 or math_floor_ret2 > 0 then
        if math_floor_ret3 <= 9 then
            v8 = v8 .. "0";
        end;

        v8 = v8 .. math_floor_ret3 .. v6;
    elseif math_floor_ret3 > 0 then
        v8 = math_floor_ret3 .. v6;
    end;

    if math_floor_ret <= 0 and (math_floor_ret2 <= 0 and math_floor_ret3 <= 0) then
        return math_floor_ret4 .. "s";
    end;

    if math_floor_ret4 <= 9 then
        v8 = v8 .. "0";
    end;

    return v8 .. math_floor_ret4 .. v7;
end;