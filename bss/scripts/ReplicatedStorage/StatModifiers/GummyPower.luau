-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 6, Name: Base
        return 0;
    end,

    Description = function(p2, p3) -- Line: 10, Name: Description
        local Value = p2.Value;
        local v4 = "";

        if p2.Op == "Add" then
            v4 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(Value);
        elseif p2.Op == "Mul" then
            v4 = v4 .. "x" .. Value;
        end;

        return ((v4 .. " Gummy Bee Speed") .. "\n" .. math.floor(Value * 5 * 100 + 0.5) .. "% Gummy Bee Gather Amount") .. "\n+" .. math.floor(Value / 2 * 300 + 0.5) .. " Gummy Bee Attack";
    end,

    Effect = function(p5, p6, p7, p8, p9) -- Line: 43, Name: Effect
    end
};