-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        local v2 = "Discover " .. p1.Amount .. " Gifted Bee Type";

        if p1.Amount > 1 then
            v2 = v2 .. "s";
        end;

        return v2;
    end,

    Check = function(p3, p4) -- Line: 28, Name: Check
        return require(game.ReplicatedStorage.StatTools).GetDiscoveredGiftedTypesCount(p4) >= p3.Amount;
    end
};