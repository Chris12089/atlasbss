-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.NumberCommas);

return {
    Validate = function(p1) -- Line: 11, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "no lvl specified for task Defeat Snowbear";
    end,

    UnitName = function(p2) -- Line: 20, Name: UnitName
        return "Snowbear Level";
    end,

    Description = function(p3, p4) -- Line: 26, Name: Description
        local Amount = p3.Amount;
        local v5;

        if type(Amount) == "number" then
            v5 = "" .. Amount;
        else
            v5 = "" .. Amount(p4);
        end;

        return "Summon and Defeat a Level " .. v5 .. " Snowbear.";
    end,

    GetStat = function(p6, p7, p8) -- Line: 40, Name: GetStat
        return p8 and 0 or math.max(0, p7.Totals.Kills.Snowbear or 0);
    end,

    Fulfill = function(p9, p10) -- Line: 53, Name: Fulfill
        local Stats = require(game.ServerStorage.PlayerTools).GetStats(p10);
        local _ = Stats.Return;
        Stats.Totals.Kills.Snowbear = (Stats.Totals.Kills.Snowbear or 0) + 1;
    end
};