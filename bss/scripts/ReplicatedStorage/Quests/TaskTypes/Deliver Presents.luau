-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.EggTypes);

return {
    Validate = function(p1) -- Line: 5, Name: Validate
        return true;
    end,

    UnitName = function(p2) -- Line: 12, Name: UnitName
        return "Presents";
    end,

    Description = function(p3, p4) -- Line: 18, Name: Description
        local v5 = "Deliver " .. p3.Amount .. " Present";

        if p3.Amount > 1 then
            v5 = v5 .. "s";
        end;

        return v5 .. ".";
    end,

    GetStat = function(p6, p7, p8) -- Line: 28, Name: GetStat
        return p8 and 0 or (p7.Totals.PresentsGiven or 0);
    end,

    Fulfill = function(p9, p10) -- Line: 40, Name: Fulfill
        require(game.ServerStorage.PlayerTools).SetFlag(p10, "BeelieveInBBM");
        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p10);

        if not Stats then
            return;
        end;

        Stats.Totals.PresentsGiven = math.max(Stats.Totals.PresentsGiven or 0, p9.Amount);
    end
};