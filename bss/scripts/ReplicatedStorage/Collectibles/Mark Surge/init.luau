-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 10, Name: Validate
        return p1.Type == "Mark Surge";
    end,

    Sound = function(p2) -- Line: 15, Name: Sound
        return script.SurgeSound:Clone();
    end,

    Effect = function(p3, p4) -- Line: 21, Name: Effect
        if not (p3.Bee and p3.Bee.File) then
            return;
        end;

        local Bee = p3.Bee;
        local _ = p4.Player;
        require(game.ServerStorage.GameEffectsServer);
        require(game.ReplicatedStorage.GameEffects).Run({
            Type = "MarkSurge",
            Bee = Bee,
            Player = p4.Player,
            DupedAbility = p3.DupedAbility,
            Lobbed = p3.Lobbed
        });
    end,

    Description = function(p5) -- Line: 45, Name: Description
        return "";
    end,

    Visuals = function(p6) -- Line: 51, Name: Visuals
        return Color3.fromRGB(145, 149, 159), script.Icon.Texture, Color3.fromRGB(255, 255, 255);
    end
};