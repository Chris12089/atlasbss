-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 6, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "no amount specified for share jelly beans task";
    end,

    UnitName = function(p2) -- Line: 15, Name: UnitName
        return "Jelly Bean Tokens";
    end,

    Description = function(p3) -- Line: 21, Name: Description
        local Amount = p3.Amount;
        local v4 = Amount .. " Jelly Bean Token";

        if Amount > 1 then
            v4 = v4 .. "s";
        end;

        return "Share " .. v4 .. ".";
    end,

    GetStat = function(p5, p6) -- Line: 32, Name: GetStat
        return p6.Totals.SharedJellyBeans or 0;
    end,

    Fulfill = function(p7, p8) -- Line: 38, Name: Fulfill
        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p8);

        if not Stats then
            return;
        end;

        Stats.Totals.SharedJellyBeans = (Stats.Totals.SharedJellyBeans or 0) + p7.Amount;
    end
};