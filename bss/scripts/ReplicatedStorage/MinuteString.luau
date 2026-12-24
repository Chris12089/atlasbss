-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 3, Name: digitalNotation
    local v2 = tonumber(p1);

    if v2 <= 0 then
        return "0";
    end;

    local math_floor_ret = math.floor(v2 / 86400);
    local math_floor_ret2 = math.floor(v2 / 3600 - math_floor_ret * 24);
    local math_floor_ret3 = math.floor(v2 / 60 - math_floor_ret * 1440 - math_floor_ret2 * 60);
    local v3;

    if math_floor_ret > 0 then
        local v4 = math_floor_ret .. ":";

        if math_floor_ret2 <= 9 then
            v4 = v4 .. "0";
        end;

        v3 = v4 .. math_floor_ret2 .. ":";
    else
        v3 = math_floor_ret2 .. ":";
    end;

    if math_floor_ret > 0 or math_floor_ret2 > 0 then
        if math_floor_ret3 <= 9 then
            v3 = v3 .. "0";
        end;

        return v3 .. math_floor_ret3;
    end;

    if math_floor_ret3 > 0 then
        v3 = math_floor_ret3 .. "m";
    end;

    return v3;
end;