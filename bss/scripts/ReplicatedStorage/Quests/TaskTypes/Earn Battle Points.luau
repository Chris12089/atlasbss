-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 6, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "No amount";
    end,

    UnitName = function(p2) -- Line: 12, Name: UnitName
        return "Battle Points";
    end,

    Description = function(p3) -- Line: 16, Name: Description
        local v4 = "" .. p3.Amount;

        return "Earn " .. require(game.ReplicatedStorage.NumberCommas)(v4) .. " Battle Points.";
    end,

    GetStat = function(p5, p6) -- Line: 28, Name: GetStat
        return require(game.ReplicatedStorage.MonsterTypes).CalculateBattlePoints(p6);
    end,

    Fulfill = function(p7, p8) -- Line: 36, Name: Fulfill
        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p8);

        if not Stats then
            return;
        end;

        Stats.Totals.Kills.Ladybug = (Stats.Totals.Kills.Ladybug or 0) + p7.Amount;
    end
};