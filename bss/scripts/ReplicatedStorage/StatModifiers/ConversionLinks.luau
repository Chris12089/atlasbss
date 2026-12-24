-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 3, Name: Base
        return 0;
    end,

    Description = function(p2, p3) -- Line: 5, Name: Description
        local math_floor_ret = math.floor(p2.Value);
        local v4 = "";

        if p2.Op == "Add" then
            v4 = v4 .. "+" .. math_floor_ret;
        elseif p2.Op == "Mul" then
            v4 = v4 .. "x" .. math_floor_ret;
        end;

        if p3 and p3.Color then
            v4 = v4 .. " " .. p3.Color;
        end;

        return v4 .. " Conversion Links";
    end,

    Effect = function(p5, p6, p7, p8, p9) -- Line: 28, Name: Effect
    end
};