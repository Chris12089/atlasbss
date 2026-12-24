-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 4, Name: Base
        return 100;
    end,

    Description = function(p2, p3) -- Line: 11, Name: Description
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
        elseif p2.Op == "Set" then
            v4 = v4 .. Value;
        end;

        return require(game.ReplicatedStorage.Utils.StatStrUpgradeInt)(v4 .. " Player HP", p2);
    end,

    Effect = function(p5, p6, p7, p8, p9) -- Line: 41, Name: Effect
    end,

    ForceEffect = true
};