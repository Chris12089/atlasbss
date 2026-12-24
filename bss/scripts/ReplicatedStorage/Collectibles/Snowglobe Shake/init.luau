-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 5, Name: Validate
        return p1.Type == "Snowglobe Shake";
    end,

    Sound = function(p2) -- Line: 11, Name: Sound
        return nil;
    end,

    Effect = function(p3, p4) -- Line: 22, Name: Effect
        if not (p3.Bee and p3.Bee.File) then
            return;
        end;

        local Player = p4.Player;
        require(game.ReplicatedStorage.GameEffects).Run({
            Type = "SnowflakeBreeze",
            Snowglobe = true,
            Amount = 2,
            Player = Player,
            Pos = p3.Pos
        });
    end,

    Description = function(p5) -- Line: 43, Name: Description
        return "";
    end,

    Visuals = function(p6) -- Line: 49, Name: Visuals
        local v7 = require(game.ReplicatedStorage.Beequips.BeequipTypes).Get("Snowglobe");

        return Color3.fromRGB(248, 249, 249), v7.Icon, Color3.fromRGB(255, 255, 255), false;
    end
};