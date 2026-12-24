-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.MonsterTypes);
require(game.ReplicatedStorage.NumberCommas);

return {
    Validate = function(p1) -- Line: 8, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "no amount specified for Craft Ingredients task";
    end,

    UnitName = function(p2) -- Line: 17, Name: UnitName
        return "Ingredients Crafted";
    end,

    Description = function(p3, p4) -- Line: 23, Name: Description
        local Amount = p3.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(p4);
        end;

        return "Craft " .. Amount .. " Ingredients with the Blender.";
    end,

    GetStat = function(p5, p6) -- Line: 36, Name: GetStat
        return p6.Totals.CraftedIngredients or 0;
    end,

    Fulfill = function(p7, p8) -- Line: 47, Name: Fulfill
        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p8);

        if not Stats then
            return;
        end;

        Stats.Totals.CraftedIngredients = (Stats.Totals.CraftedIngredients or 0) + p7.Amount;
        require(game.ServerStorage.PlayerTools).CacheReset(p8);
    end
};