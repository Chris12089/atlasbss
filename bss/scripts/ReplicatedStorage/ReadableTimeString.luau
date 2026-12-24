-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3) -- Line: 3, Name: digitalNotation
    local v4 = true;
    local v5 = tonumber(p1);

    if v5 <= 0 then
        return "";
    end;

    local math_floor_ret = math.floor(v5 / 86400);
    local math_floor_ret2 = math.floor(v5 / 3600 - math_floor_ret * 24);
    local math_floor_ret3 = math.floor(v5 / 60 - math_floor_ret * 1440 - math_floor_ret2 * 60);
    local math_floor_ret4 = math.floor(v5 - math_floor_ret * 86400 - math_floor_ret2 * 3600 - math_floor_ret3 * 60);
    local v6 = "";
    local v7, v8, v9, v10;

    if v4 then
        v7 = " Second";
        v8 = " Day";
        v9 = " Hour";
        v10 = " Min";
    else
        v7 = "";
        v8 = ":";
        v9 = ":";
        v10 = ":";
    end;

    if math_floor_ret > 0 then
        v6 = math_floor_ret .. v8;

        if v4 and math_floor_ret > 1 then
            v6 = v6 .. "s";
        end;

        if math_floor_ret2 > 0 then
            v6 = v6 .. " " .. math_floor_ret2 .. v9;

            if v4 and math_floor_ret2 > 1 then
                v6 = v6 .. "s";
            end;
        end;
    elseif math_floor_ret2 > 0 then
        v6 = math_floor_ret2 .. v9;

        if v4 and math_floor_ret2 > 1 then
            v6 = v6 .. "s";
        end;
    end;

    if math_floor_ret3 > 0 then
        if math_floor_ret > 0 or math_floor_ret2 > 0 then
            v6 = v6 .. " " .. math_floor_ret3 .. v10;
        elseif math_floor_ret3 > 0 then
            v6 = math_floor_ret3 .. v10;
        end;

        if v4 and math_floor_ret3 > 1 then
            v6 = v6 .. "s";
        end;
    end;

    if p3 then
        return v6;
    end;

    if math_floor_ret4 > 0 then
        if math_floor_ret > 0 or (math_floor_ret2 > 0 or math_floor_ret3 > 0) then
            v6 = v6 .. " " .. math_floor_ret4 .. v7;
        else
            v6 = math_floor_ret4 .. v7;
        end;

        if v4 and math_floor_ret4 > 1 then
            v6 = v6 .. "s";
        end;
    end;

    return v6;
end;