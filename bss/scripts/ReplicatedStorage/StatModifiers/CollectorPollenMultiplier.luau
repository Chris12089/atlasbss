-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 3, Name: Base
        return 1;
    end,

    Description = function(p2, p3) -- Line: 5, Name: Description
        local Value = p2.Value;
        local v4 = "";

        if p2.Op == "Add" then
            v4 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(Value);
        elseif p2.Op == "Mul" then
            v4 = v4 .. "x" .. Value;
        end;

        local v5;

        if p3 and p3.Color then
            v5 = v4 .. " " .. p3.Color .. " Pollen From Tools (Outdated)";
        else
            v5 = v4 .. " Pollen From Tools (Outdated)";
        end;

        return require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v5, p2);
    end,

    Effect = function(p6, p7, p8, p9, p10) -- Line: 32, Name: Effect
    end
};