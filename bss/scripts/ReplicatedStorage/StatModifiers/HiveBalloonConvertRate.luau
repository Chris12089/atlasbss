-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 11, Name: Base
        return 1;
    end,

    Description = function(p2, p3) -- Line: 13, Name: Description
        local Value = p2.Value;
        local v4;

        if p2.Op == "Add" then
            v4 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(Value);
        elseif p2.Op == "Mul" and type(Value) == "number" then
            local v5 = math.abs(Value - 1) * 10000 + 0.5;
            local v6 = math.floor(v5) / 100;
            v4 = (Value >= 1 and "+" or "-") .. v6 .. "%";
        else
            v4 = tostring(Value);
        end;

        return v4 .. " Hive Balloon Convert Rate";
    end,

    Effect = function(p7, p8, p9, p10, p11) -- Line: 35, Name: Effect
    end
};