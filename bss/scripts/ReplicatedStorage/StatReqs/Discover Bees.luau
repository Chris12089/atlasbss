-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        local v2 = "Discover ";
        local v3;

        if p1.AmountAll then
            v3 = v2 .. "All ";
        else
            v3 = v2 .. p1.Amount .. " ";
        end;

        if p1.Color then
            v3 = v3 .. p1.Color .. " ";
        end;

        if p1.Rarity then
            v3 = v3 .. p1.Rarity .. " ";
        end;

        local v4 = v3 .. "Bee Type";

        if p1.Amount > 1 then
            v4 = v4 .. "s";
        end;

        return v4;
    end,

    Check = function(p5, p6) -- Line: 32, Name: Check
        return require(game.ReplicatedStorage.StatTools).DiscoveredBeeCount(p6, p5.Color, p5.Rarity) >= p5.Amount;
    end
};