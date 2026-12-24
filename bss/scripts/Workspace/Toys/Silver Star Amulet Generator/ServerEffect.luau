-- Decompiled with Potassium's decompiler.

local Value = script.Parent.AmuletType.Value;

return function(p1) -- Line: 4
    -- upvalues: Value (copy)
    local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p1);

    if not Stats then
        return false;
    end;

    local v2 = require(game.ReplicatedStorage.StatTools).GetDiscoveredGiftedTypesCount(Stats) / 45;
    local math_min_ret = math.min(v2, 1);
    require(game.ServerStorage.AmuletManager).RewardWithOffer(p1, { require(game.ReplicatedStorage.Amulets).Generate(Value, math_min_ret, true) }, "You created a...");
    script.Parent.Star.Sound:Play();
end;