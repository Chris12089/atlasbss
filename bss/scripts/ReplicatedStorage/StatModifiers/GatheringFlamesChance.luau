-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 7, Name: Base
        return 1;
    end,

    Description = function(p2, p3) -- Line: 9, Name: Description
        local Value = p2.Value;
        local v4 = "";

        if p2.Op == "Add" then
            v4 = v4 .. "+" .. require(game.ReplicatedStorage.NumberCommas)(Value);
        elseif p2.Op == "Mul" then
            v4 = v4 .. "x" .. Value;
        end;

        return require(game.ReplicatedStorage.Utils.StatStrUpgradeInt)(v4 .. " Gathering Flames Chance", p2);
    end,

    Effect = function(p5, p6, p7, p8, p9) -- Line: 31, Name: Effect
    end
};