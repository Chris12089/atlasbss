-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 12, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "No amount";
    end,

    UnitName = function(p2) -- Line: 18, Name: UnitName
        return "Pollen";
    end,

    Description = function(p3) -- Line: 22, Name: Description
        local Amount = p3.Amount;
        local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

        if p3.AtHive then
            return "Convert " .. NumberCommas(Amount) .. " Pollen at the Hive.";
        end;

        return "Convert " .. NumberCommas(Amount) .. " Pollen into Honey.";
    end,

    GetStat = function(p4, p5, p6) -- Line: 44, Name: GetStat
        return p4.AtHive and (p5.Totals.Pollen.ConvertedAtHive or 0) or (p5.Totals.Pollen.Converted or 0);
    end,

    Fulfill = function(p7, p8) -- Line: 64, Name: Fulfill
        local PlayerTools = require(game.ServerStorage.PlayerTools);
        local Stats = PlayerTools.GetStats(p8);
        local Pollen = Stats.Totals.Pollen;
        Pollen.Converted = Pollen.Converted + p7.Amount;

        if p7.AtHive then
            Stats.Totals.Pollen.ConvertedAtHive = (Stats.Totals.Pollen.ConvertedAtHive or 0) + p7.Amount;
            PlayerTools.CacheResetStat(p8, { "Totals", "Pollen", "ConvertedAtHive" });
        end;

        PlayerTools.CacheResetStat(p8, { "Totals", "Pollen", "Converted" });
    end
};