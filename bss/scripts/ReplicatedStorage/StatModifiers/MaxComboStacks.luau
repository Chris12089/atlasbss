-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 8, Name: Base
        return 0;
    end,

    Description = function(p2, p3) -- Line: 10, Name: Description
        local Value = p2.Value;
        local v4 = "";

        if p2.Op == "Add" then
            v4 = v4 .. "+" .. Value;
        elseif p2.Op == "Mul" then
            v4 = v4 .. "x" .. Value;
        end;

        local v5 = v4 .. " Max";
        local v6;

        if p3 and p3.Buff then
            v6 = v5 .. " " .. p3.Buff;
        else
            v6 = v5 .. " Combo";
        end;

        return v6 .. " Stacks";
    end,

    Effect = function(p7, p8, p9, p10, p11) -- Line: 36, Name: Effect
    end
};