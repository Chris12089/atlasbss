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

        return require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v4 .. " Goo Conversion", p2);
    end,

    Effect = function(p5, p6, p7, p8, p9) -- Line: 36, Name: Effect
    end
};