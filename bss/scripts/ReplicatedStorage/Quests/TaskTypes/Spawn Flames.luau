-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 6, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "no amount specified for spawn flames";
    end,

    UnitName = function(p2) -- Line: 15, Name: UnitName
        return "Flames";
    end,

    Description = function(p3, p4) -- Line: 21, Name: Description
        local Amount = p3.Amount;
        local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

        if type(Amount) ~= "number" then
            Amount = Amount(p4);
        end;

        local v5 = NumberCommas(Amount) .. " Flame";

        if Amount > 1 then
            v5 = v5 .. "s";
        end;

        return "Spawn " .. v5 .. ".";
    end,

    GetStat = function(p6, p7) -- Line: 39, Name: GetStat
        return p7.Totals.FlamesSpawned or 0;
    end,

    Fulfill = function(p8, p9) -- Line: 45, Name: Fulfill
        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p9);

        if not Stats then
            return;
        end;

        Stats.Totals.FlamesSpawned = (Stats.Totals.FlamesSpawned or 0) + p8.Amount;
    end
};