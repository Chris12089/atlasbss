-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 3, Name: digitalNotation
    local v3 = tonumber(p1);
    local math_floor_ret = math.floor(v3 / 86400);
    local math_floor_ret2 = math.floor(v3 / 3600 - math_floor_ret * 24);

    if math_floor_ret < 1 then
        if math_floor_ret2 < 1 then
            if not p2 then
                return "Newborn";
            end;

            local math_floor_ret3 = math.floor(v3 / 60 + 0.5);

            return math_floor_ret3 == 1 and "1 Minute" or math_floor_ret3 .. " Minutes";
        end;

        if math_floor_ret2 == 1 then
            if not p2 then
                return "1 Hour";
            end;

            local v4 = math.floor(v3 / 60 + 0.5) - 60;

            return v4 <= 0 and "1 Hour" or "1 Hour, " .. (v4 == 1 and "1 Minute" or v4 .. " Minutes");
        end;

        local v5 = math_floor_ret2 .. " Hours";

        if not p2 then
            return v5;
        end;

        local v6 = math.floor(v3 / 60 + 0.5) - math_floor_ret2 * 60;

        if v6 > 0 then
            return v5 .. ", " .. (v6 == 1 and "1 Minute" or v6 .. " Minutes");
        end;

        return v5;
    end;

    local math_floor_ret3 = math.floor(math_floor_ret / 7);

    if math_floor_ret3 < 1 then
        local v7 = math_floor_ret .. " Day";

        if math_floor_ret > 1 then
            v7 = v7 .. "s";
        end;

        if math_floor_ret2 > 0 then
            if math_floor_ret2 == 1 then
                return v7 .. ", 1 Hour";
            end;

            return v7 .. ", " .. math_floor_ret2 .. " Hours";
        end;
    end;

    local v8 = math_floor_ret3 .. " Week";

    if math_floor_ret3 > 1 then
        v8 = v8 .. "s";
    end;

    local math_floor_ret4 = math.floor(math_floor_ret3 / 4);

    if math_floor_ret4 < 1 then
        local v9 = math_floor_ret - math_floor_ret3 * 7;

        if v9 > 0 then
            if v9 == 1 then
                return v8 .. ", 1 Day";
            end;

            return v8 .. ", " .. v9 .. " Days";
        end;

        if math_floor_ret2 <= 0 then
            return v8;
        end;

        if math_floor_ret2 == 1 then
            return v8 .. ", 1 Hour";
        end;

        return v8 .. ", " .. math_floor_ret2 .. " Hours";
    end;

    local v10 = math_floor_ret4 .. " Month";

    if math_floor_ret4 > 1 then
        v10 = v10 .. "s";
    end;

    local math_floor_ret5 = math.floor(math_floor_ret4 / 12);

    if math_floor_ret5 < 1 then
        local v11 = math_floor_ret3 - math_floor_ret4 * 4;

        if v11 <= 0 then
            return v10;
        end;

        if v11 == 1 then
            return v10 .. ", 1 Week";
        end;

        return v10 .. ", " .. v11 .. " Weeks";
    end;

    local v12 = math_floor_ret4 - math_floor_ret5 * 12;
    local v13 = math_floor_ret5 .. " Year";

    if math_floor_ret5 > 1 then
        v13 = v13 .. "s";
    end;

    if v12 <= 0 then
        return v13;
    end;

    if v12 == 1 then
        return v13 .. ", 1 Month";
    end;

    return v13 .. ", " .. v12 .. " Months";
end;