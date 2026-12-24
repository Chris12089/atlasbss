-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 10, Name: Validate
        return p1.Type == "Target Practice";
    end,

    Sound = function(p2) -- Line: 14, Name: Sound
        return nil;
    end,

    Effect = function(p3, p4) -- Line: 20, Name: Effect
        if not (p3.Bee and p3.Bee.File) then
            return;
        end;

        local Bee = p3.Bee;
        require(game.ReplicatedStorage.GameEffects).Run({
            Type = "TargetPracticeBeeAbility",
            Bee = Bee,
            Pos = p3.Pos,
            Player = p4.Player,
            DupedAbility = p3.DupedAbility,
            Lobbed = p3.Lobbed
        });
    end,

    Description = function(p5) -- Line: 34, Name: Description
        return "";
    end,

    Visuals = function(p6) -- Line: 40, Name: Visuals
        return Color3.fromRGB(123, 61, 159), script.Icon.Texture, Color3.fromRGB(255, 255, 255);
    end
};