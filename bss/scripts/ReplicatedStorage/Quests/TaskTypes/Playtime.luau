-- Decompiled with Potassium's decompiler.

local TimeString = require(game.ReplicatedStorage.TimeString);

return {
    Validate = function(p1) -- Line: 7, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "No amount";
    end,

    UnitName = function(p2) -- Line: 13, Name: UnitName
        return "Playtime";
    end,

    Description = function(p3) -- Line: 19, Name: Description
        -- upvalues: TimeString (copy)
        return "Play for " .. TimeString(p3.Amount) .. ".";
    end,

    GetStat = function(p4, p5) -- Line: 25, Name: GetStat
        local v6 = p5.LoadTime or 0;

        return (p5.PlaytimeAtLoad or 0) + ((require(game.ReplicatedStorage.OsTime)() or 0) - v6);
    end,

    Fulfill = function(p7, p8) -- Line: 41, Name: Fulfill
        local Stats = require(game.ServerStorage.PlayerTools).GetStats(p8);

        if not Stats then
            return;
        end;

        if Stats.PlayTime < p7.Amount then
            Stats.PlayTime = p7.Amount;
        end;
    end
};