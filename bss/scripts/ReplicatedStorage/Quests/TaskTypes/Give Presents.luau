-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.EggTypes);
require(game.ReplicatedStorage.NumberCommas);

return {
    Validate = function(p1) -- Line: 25, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "no amount specified for give present";
    end,

    UnitName = function(p2) -- Line: 34, Name: UnitName
        return "Presents";
    end,

    Description = function(p3, p4) -- Line: 40, Name: Description
        local Amount = p3.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(p4);
        end;

        return Amount == 1 and "Deliver a Present." or "Deliver " .. tostring(Amount) .. " Presents.";
    end,

    GetStat = function(p5, p6, p7) -- Line: 58, Name: GetStat
        return p7 and 0 or (p6 and (require(game.ReplicatedStorage.XmasTreeTools).CountStatsOrnaments(p6) or 0) or 0);
    end,

    Fulfill = function(p8, p9) -- Line: 74, Name: Fulfill
        local PlayerTools = require(game.ServerStorage.PlayerTools);
        local Stats = PlayerTools.GetStats(p9);
        local _ = Stats.Return;
        Stats.Totals.PresentsGiven2020 = (Stats.Totals.PresentsGiven2020 or 0) + (p8.Amount or 1);
        PlayerTools.CacheReset(p9);
    end
};