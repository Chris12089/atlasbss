-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 5, Name: Base
        return 0;
    end,

    Description = function(p2, p3) -- Line: 7, Name: Description
        local Value = p2.Value;
        local v4 = "";

        if p2.Op == "Add" then
            if Value < 0 then
                v4 = v4 .. "-" .. math.abs(Value);
            else
                v4 = v4 .. "+" .. Value;
            end;
        elseif p2.Op == "Mul" then
            v4 = v4 .. "x" .. Value;
        end;

        if p3 then
            if p3.Color then
                v4 = v4 .. " " .. p3.Color;
            end;

            if p3.Rarity then
                v4 = v4 .. " " .. p3.Rarity;
            end;

            if p3.Type then
                v4 = v4 .. " " .. p3.Type;
            end;
        end;

        local v5 = v4 .. " Bee Attack";

        if p2.FromUpgrade and p2.FromUpgrade > 0 then
            local Value2 = p2.Value;
            local FromUpgrade = p2.FromUpgrade;

            if p2.Op == "Add" then
                if FromUpgrade < 0 then
                    return v5 .. " (" .. Value2 .. " - " .. math.abs(FromUpgrade) .. ")";
                end;

                return v5 .. " (" .. Value2 .. " + " .. FromUpgrade .. ")";
            end;

            if p2.Op == "Mul" then
                v5 = v5 .. " (" .. Value2 .. " + " .. FromUpgrade .. ")";
            end;
        end;

        return v5;
    end,

    Effect = function(p6, p7, p8, p9, p10) -- Line: 74, Name: Effect
    end
};