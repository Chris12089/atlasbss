-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 6, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "no amount specified for match cards task";
    end,

    UnitName = function(p2) -- Line: 14, Name: UnitName
        return "Pairs";
    end,

    Description = function(p3) -- Line: 20, Name: Description
        local Amount = p3.Amount;
        local v4 = Amount .. " Pair";

        if Amount > 1 then
            v4 = v4 .. "s";
        end;

        return "Match " .. v4 .. " in Memory Match Games.";
    end,

    GetStat = function(p5, p6) -- Line: 31, Name: GetStat
        return p6.Totals.MemoryMatchPairs or 0;
    end,

    Fulfill = function(p7, p8) -- Line: 37, Name: Fulfill
        require(game.ServerStorage.PlayerTools).IncrementTotal(p8, "MemoryMatchPairs", p7.Amount, true);
    end
};