-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        local v2 = "Have " .. p1.Amount .. " Gifted Bee";

        if p1.Amount > 1 then
            v2 = v2 .. "s";
        end;

        return v2;
    end,

    Check = function(p3, p4) -- Line: 16, Name: Check
        return require(game.ReplicatedStorage.HoneycombFileTools).CountUniqueGifteds(p4.Honeycomb, p3) >= p3.Amount;
    end
};