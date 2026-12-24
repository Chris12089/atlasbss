-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 6, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "no amount specified for catch falling lights";
    end,

    UnitName = function(p2) -- Line: 15, Name: UnitName
        return "Lights";
    end,

    Description = function(p3, p4) -- Line: 21, Name: Description
        local Amount = p3.Amount;
        local v5;

        if type(Amount) == "number" then
            v5 = "" .. Amount;
        else
            v5 = "" .. Amount(p4);
        end;

        local v6 = v5 .. " of Science Bear\'s Falling Beesmas Light";

        if Amount > 1 then
            v6 = v6 .. "s";
        end;

        return "Catch " .. v6 .. ".";
    end,

    GetStat = function(p7, p8) -- Line: 39, Name: GetStat
        return p8.Totals.BeesmasLightsCaught or 0;
    end,

    Fulfill = function(p9, p10) -- Line: 45, Name: Fulfill
        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p10);

        if not Stats then
            return;
        end;

        Stats.Totals.BeesmasLightsCaught = (Stats.Totals.BeesmasLightsCaught or 0) + p9.Amount;
    end
};