-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 6, Name: Validate
        return p1.Type == "Blue Balloon";
    end,

    Sound = function(p2) -- Line: 10, Name: Sound
        return nil;
    end,

    Effect = function(p3, p4) -- Line: 16, Name: Effect
        if not (p3.Bee and p3.Bee.File) then
            return;
        end;

        local Bee = p3.Bee;
        require(game.ReplicatedStorage.GameEffects).Run({
            Type = "SpawnBlueBalloon",
            Player = Bee.Owner,
            Bee = Bee,
            Pos = p3.Pos
        });
    end,

    Description = function(p5) -- Line: 41, Name: Description
        return "";
    end,

    Visuals = function(p6) -- Line: 47, Name: Visuals
        return Color3.fromRGB(250, 253, 56), script.Icon.Texture, Color3.fromRGB(35, 75, 255);
    end
};