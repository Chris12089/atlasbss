-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 6
    local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p1);

    if not Stats then
        return false;
    end;

    local v2 = Stats.Totals.ToyUses["Moon Amulet Generator"] or 0;
    local math_min_ret = math.min(1, v2 / 40);
    require(game.ServerStorage.PlayerTools).Alert(p1, v2 < 10 and "🌙 The moon seems to grow brighter... 🌙" or "🌙 The moon seems happy! 🌙", "Gold");
    require(game.ServerStorage.AmuletManager).RewardWithOffer(p1, { require(game.ReplicatedStorage.Amulets).Generate("Moon Amulet", math_min_ret, true) }, "You created a...");
    script.Parent.Moon.Sound:Play();
end;