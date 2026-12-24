-- Decompiled with Potassium's decompiler.

return {
    Min = 0,
    Max = 1,

    Base = function(p1) -- Line: 5, Name: Base
        return 0;
    end,

    Description = function(p2, p3) -- Line: 7, Name: Description
        local Value = p2.Value;
        local v4 = "";

        if p2.Op == "Add" then
            v4 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(Value);
        elseif p2.Op == "Mul" then
            v4 = v4 .. "x" .. Value;
        end;

        local v5;

        if p3 and p3.Color then
            v5 = v4 .. " Instant " .. p3.Color .. " Conversion";
        elseif p3 and p3.Zone then
            v5 = v4 .. " Instant " .. p3.Zone .. " Conversion";
        elseif p3 and p3.Tag then
            v5 = v4 .. " Instant " .. p3.Tag .. " Conversion";
        else
            v5 = v4 .. " Instant Conversion";
        end;

        return require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v5, p2);
    end,

    Effect = function(p6, p7, p8, p9, p10) -- Line: 46, Name: Effect
    end
};