-- Decompiled with Potassium's decompiler.

local Value = script.Parent.AmuletType.Value;

return function(u1) -- Line: 4
    -- upvalues: Value (copy)
    local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(u1);

    if not Stats then
        return false;
    end;

    local v2 = require(game.ReplicatedStorage.StatTools).GetDiscoveredGiftedTypesCount(Stats) / 45;
    local math_min_ret = math.min(v2, 1);
    require(game.ServerStorage.AmuletManager).RewardWithOffer(u1, { require(game.ReplicatedStorage.Amulets).Generate(Value, math_min_ret, true) }, "You created a...");
    script.Parent.Star.Sound:Play();
    task.spawn(function() -- Line: 26
        -- upvalues: u1 (copy)
        task.wait(0.5);
        require(game.ServerStorage.GameEffectsServer).Run({
            Type = "StickerTokenEvent",
            Chance = 0.0001,
            Sticker = "Cyan Star",
            TokenPos = Vector3.new(147.753, 64.675, 317.461),
            Dur = 86400,
            Source = "Diamond Star Amulet Generator",
            AlwaysCollect = true,
            Msg = "Oh! The Generator spawned something weird.",
            Target = u1,
            Pos = script.Parent.Star.Position + Vector3.new(0, 8, 0)
        });
        require(game.ServerStorage.GameEffectsServer).Run({
            Type = "StickerTokenEvent",
            Chance = 1e-6,
            Sticker = "Star Cub Skin",
            TokenPos = Vector3.new(147.753, 64.675, 317.461),
            Dur = 86400,
            Source = "Diamond Star Amulet Generator",
            AlwaysCollect = true,
            Msg = "Oh! The Generator spawned something weird.",
            Target = u1,
            Pos = script.Parent.Star.Position + Vector3.new(0, 8, 0)
        });
    end);
end;