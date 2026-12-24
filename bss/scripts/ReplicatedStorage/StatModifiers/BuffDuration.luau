-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 11, Name: Base
        return 1;
    end,

    Description = function(p2, p3) -- Line: 13, Name: Description
        local Value = p2.Value;
        local v4 = "";

        if p2.Op == "Add" then
            v4 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(Value);
        elseif p2.Op == "Mul" then
            v4 = v4 .. "x" .. tostring(Value);
        end;

        if p3 and p3.Buff then
            return v4 .. " " .. p3.Buff .. " Duration";
        end;

        return v4 .. " Buff Duration";
    end,

    Effect = function(p5, p6, p7, p8, p9) -- Line: 38, Name: Effect
    end
};