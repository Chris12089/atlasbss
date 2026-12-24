-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        local v2 = "Give " .. tostring(p1.Amount) .. " Presents";

        if p1.Amount > 1 then
            v2 = v2 .. "s";
        end;

        return v2;
    end,

    Check = function(p3, p4) -- Line: 18, Name: Check
        local v5 = require(game.ReplicatedStorage.XmasTreeTools).CountStatsOrnaments(p4) or 0;
        print("presents given: " .. v5);

        return p3.Amount <= v5;
    end
};