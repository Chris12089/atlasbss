-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 5, Name: Validate
        return p1.Type == "Pollen Haze";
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
            Type = "PollenHaze",
            Bee = Bee,
            Pos = p3.Pos
        });
    end,

    Description = function(p5) -- Line: 29, Name: Description
        return "";
    end,

    Visuals = function(p6) -- Line: 35, Name: Visuals
        return script.Icon.Color3, script.Icon.Texture, Color3.fromRGB(255, 255, 255);
    end
};