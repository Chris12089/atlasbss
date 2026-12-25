-- Decompiled with Potassium's decompiler.

local ReadableTimeString = require(game.ReplicatedStorage.ReadableTimeString);
local TimeString = require(game.ReplicatedStorage.TimeString);

return {
    Validate = function(p1) -- Line: 17, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "No amount";
    end,

    UnitName = function(p2) -- Line: 26, Name: UnitName
        return "Flame Heat";
    end,

    Description = function(p3, p4) -- Line: 31, Name: Description
        -- upvalues: ReadableTimeString (copy)
        local Amount = p3.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(p4);
        end;

        return "Collect " .. ReadableTimeString(Amount, true) .. " of Flame Heat.";
    end,

    ProgressDescription = function(p5, p6) -- Line: 43, Name: ProgressDescription
        -- upvalues: TimeString (copy)
        local v7 = math.clamp(p5 / p6, 0, 1) * 10000 / 100;
        local math_floor_ret = math.floor(v7);
        local v8 = TimeString(p5, true);

        return (v8 == "" and "0s" or v8) .. " (" .. math_floor_ret .. "%)";
    end,

    GetStat = function(p9, p10) -- Line: 59, Name: GetStat
        return p10.Totals.FlameHeatCollected or 0;
    end,

    Fulfill = function(p11, p12) -- Line: 65, Name: Fulfill
        require(game.ServerStorage.PlayerTools).IncrementTotal(p12, "FlameHeatCollected", p11.Amount, true);
    end
};