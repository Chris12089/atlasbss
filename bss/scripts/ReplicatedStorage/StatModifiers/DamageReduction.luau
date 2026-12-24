-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 5, Name: Base
        return 0;
    end,

    Description = function(p2, p3) -- Line: 10, Name: Description
        local Value = p2.Value;
        local v4 = "";

        if p2.Op == "Add" then
            v4 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(Value);
        elseif p2.Op == "Mul" then
            v4 = v4 .. "x" .. Value;
        elseif p2.Op == "Set" then
            v4 = v4 .. Value;
        end;

        return require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v4 .. " Defense", p2);
    end,

    Effect = function(p5, p6, p7, p8, p9) -- Line: 35, Name: Effect
    end
};