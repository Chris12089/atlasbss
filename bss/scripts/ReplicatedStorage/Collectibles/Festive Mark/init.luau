-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 6, Name: Validate
        return p1.Type == "Festive Mark";
    end,

    Sound = function(p2) -- Line: 12, Name: Sound
        return nil;
    end,

    Effect = function(p3, p4) -- Line: 23, Name: Effect
        local Bee = p3.Bee;
        local Player = p4.Player;
        require(game.ServerStorage.GameEffectsServer).Run({
            Type = "FestiveMark",
            Bee = Bee,
            Pos = p3.Pos,
            Player = Player
        });
    end,

    Description = function(p5) -- Line: 41, Name: Description
        return "";
    end,

    Visuals = function(p6) -- Line: 47, Name: Visuals
        local v7 = require(game.ReplicatedStorage.Beequips.BeequipTypes).Get("Festive Wreath");

        return Color3.fromRGB(232, 68, 71), v7.Icon, Color3.fromRGB(255, 255, 255), false;
    end
};