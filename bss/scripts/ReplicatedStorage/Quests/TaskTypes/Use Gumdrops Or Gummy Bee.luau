-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 5, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "No amount";
    end,

    UnitName = function(p2) -- Line: 11, Name: UnitName
        return "Gumdrops";
    end,

    Description = function(p3, p4) -- Line: 17, Name: Description
        return p3.Amount == 1 and "Use 1 Gumdrop" or "Use " .. p3.Amount .. " Gumdrops";
    end,

    GetStat = function(p5, p6) -- Line: 26, Name: GetStat
        return (require(script.Parent["Use Gumdrops"]).GetStat(p5, p6) or 0) + (require(script.Parent["Collect Tokens"]).GetStat({
            Tag = "Gummy Ability"
        }, p6) or 0) * 3;
    end,

    Fulfill = function(p7, p8) -- Line: 35, Name: Fulfill
        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p8);
        Stats.Totals.EggUses.Gumdrops = (Stats.Totals.EggUses.Gumdrops or 0) + p7.Amount * 2;
    end
};