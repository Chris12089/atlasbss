-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 10, Name: Validate
        return p1.Type == "Triangulate";
    end,

    Sound = function(p2) -- Line: 15, Name: Sound
        return nil;
    end,

    Effect = function(p3, p4) -- Line: 21, Name: Effect
        if not (p3.Bee and p3.Bee.File) then
            return;
        end;

        local Bee = p3.Bee;
        require(game.ReplicatedStorage.GameEffects).Run({
            Type = "Triangulate",
            Bee = Bee,
            Pos = p3.Pos,
            DupedAbility = p3.DupedAbility,
            Lobbed = p3.Lobbed
        });
    end,

    Description = function(p5) -- Line: 39, Name: Description
        return "";
    end,

    Visuals = function(p6) -- Line: 45, Name: Visuals
        return Color3.fromRGB(183, 188, 200), script.Icon.Texture, Color3.fromRGB(255, 255, 255);
    end
};