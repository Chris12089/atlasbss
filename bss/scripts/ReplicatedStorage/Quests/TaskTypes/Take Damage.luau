-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 5, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "No amount";
    end,

    UnitName = function(p2) -- Line: 11, Name: UnitName
        return "Damage";
    end,

    Description = function(p3, p4) -- Line: 17, Name: Description
        local Amount = p3.Amount;
        local v5;

        if type(Amount) == "number" then
            v5 = "" .. Amount;
        else
            v5 = "" .. Amount(p4);
        end;

        return "Take " .. require(game.ReplicatedStorage.NumberCommas)("" .. v5) .. " Damage.";
    end,

    GetStat = function(p6, p7) -- Line: 36, Name: GetStat
        return p7.Totals.DamageTaken or 0;
    end,

    Fulfill = function(p8, p9) -- Line: 48, Name: Fulfill
        local Amount = p8.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(require(game.ServerStorage.PlayerTools).GetStats(p9));
        end;

        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p9);
        Stats.Totals.DamageTaken = (Stats.Totals.DamageTaken or 0) + Amount;
    end
};