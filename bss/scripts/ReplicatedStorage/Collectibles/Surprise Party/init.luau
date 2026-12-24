-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 6, Name: Validate
        return p1.Type == "Surprise Party";
    end,

    Sound = function(p2, p3) -- Line: 10, Name: Sound
        return nil;
    end,

    Effect = function(p4, p5) -- Line: 16, Name: Effect
        if not (p4.Bee and p4.Bee.File) then
            return;
        end;

        local Bee = p4.Bee;
        require(game.ReplicatedStorage.GameEffects).Run({
            Type = "SurpriseParty",
            Player = Bee.Owner,
            Bee = Bee,
            Pos = p4.Pos
        });
    end,

    Description = function(p6) -- Line: 46, Name: Description
        return "";
    end,

    Visuals = function(p7) -- Line: 52, Name: Visuals
        return Color3.fromRGB(250, 253, 56), script.Icon.Texture, Color3.fromRGB(255, 255, 255);
    end
};