-- Decompiled with Potassium's decompiler.

local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

return {
    Validate = function(p1) -- Line: 9, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "no amount specified for Catch Fuzz Bombs";
    end,

    UnitName = function(p2) -- Line: 18, Name: UnitName
        return "Fuzz Bombs";
    end,

    Description = function(p3, p4) -- Line: 24, Name: Description
        -- upvalues: NumberCommas (copy)
        local Amount = p3.Amount;
        local v5;

        if type(Amount) == "number" then
            v5 = "" .. Amount;
        else
            v5 = "" .. Amount(p4);
        end;

        local v6 = NumberCommas(v5) .. " Fuzz Bombs";

        if Amount > 1 then
            v6 = v6 .. "s";
        end;

        return "Catch " .. v6 .. ".";
    end,

    GetStat = function(p7, p8) -- Line: 47, Name: GetStat
        return p8.Totals.Happenings.PoppedDustBunnies or 0;
    end,

    Fulfill = function(p9, p10) -- Line: 53, Name: Fulfill
        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p10);

        if not Stats then
            return;
        end;

        Stats.Totals.Happenings.PoppedDustBunnies = (Stats.Totals.Happenings.PoppedDustBunnies or 0) + p9.Amount;
    end
};