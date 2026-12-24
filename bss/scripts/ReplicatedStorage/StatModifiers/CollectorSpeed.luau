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

        return require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v4 .. " Tool Swing Speed", p2);
    end,

    Effect = function(p5, p6, p7, p8, p9) -- Line: 30, Name: Effect
        if p9 ~= p8.Transient.CollectorSpeed then
            p8.Transient.CollectorSpeed = p9;
            require(game.ServerStorage.PlayerTools).CacheResetStat(p7, { "Transient", "CollectorSpeed" });
        end;
    end
};