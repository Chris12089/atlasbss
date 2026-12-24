-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        local v2 = "Make " .. tostring(p1.Amount) .. " Ornament";

        if p1.Amount > 1 then
            v2 = v2 .. "s";
        end;

        return v2;
    end,

    Check = function(p3, p4) -- Line: 18, Name: Check
        return require(game.ReplicatedStorage.XmasTreeTools).CountStatsOrnaments(p4) >= p3.Amount;
    end
};