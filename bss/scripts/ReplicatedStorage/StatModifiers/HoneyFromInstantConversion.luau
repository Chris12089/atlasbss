-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 5, Name: Base
        return 1;
    end,

    Description = function(p2, p3) -- Line: 7, Name: Description
        local Value = p2.Value;
        local v4 = nil;

        if p2.Op == "Add" then
            v4 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(Value);
        elseif p2.Op == "Mul" then
            v4 = "x" .. Value;
        end;

        local v5 = v4 .. " Honey From Instant";

        if p3 and p3.Color then
            v5 = v5 .. " " .. p3.Color;
        end;

        if p3 and p3.Tag then
            v5 = v5 .. " " .. p3.Tag;
        end;

        if p3 and p3.Zone then
            v5 = v5 .. " " .. p3.Zone;
        end;

        return require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v5 .. " Conversion", p2);
    end,

    Effect = function(p6, p7, p8, p9, p10) -- Line: 46, Name: Effect
    end
};