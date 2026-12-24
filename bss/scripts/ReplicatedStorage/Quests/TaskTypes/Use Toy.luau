-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.MonsterTypes);

return {
    Validate = function(p1) -- Line: 7, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "no amount specified for use toy task";
    end,

    UnitName = function(p2) -- Line: 16, Name: UnitName
        return p2.Toy .. " Uses";
    end,

    Description = function(p3) -- Line: 24, Name: Description
        if p3.DescriptionOverride then
            return p3.DescriptionOverride;
        end;

        local Amount = p3.Amount;
        local v4 = "Use the " .. p3.Toy .. " " .. Amount .. " Time";

        if Amount > 1 then
            v4 = v4 .. "s";
        end;

        return v4 .. ".";
    end,

    GetStat = function(p5, p6) -- Line: 43, Name: GetStat
        return p6.Totals.ToyUses[p5.Toy] or 0;
    end,

    Fulfill = function(p7, p8) -- Line: 52, Name: Fulfill
        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p8);

        if not Stats then
            return;
        end;

        Stats.Totals.ToyUses[p7.Toy] = (Stats.Totals.ToyUses[p7.Toy] or 0) + p7.Amount;
    end
};