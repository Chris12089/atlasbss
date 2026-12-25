-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 10, Name: Validate
        return p1.Type == "Summon Frog";
    end,

    Sound = function(p2) -- Line: 15, Name: Sound
        return nil;
    end,

    Effect = function(p3, p4) -- Line: 21, Name: Effect
        if not (p3.Bee and p3.Bee.File) then
            return;
        end;

        local Bee = p3.Bee;
        local Lvl = Bee.File.Lvl;
        require(game.ReplicatedStorage.GameEffects).Run({
            Type = "Inferno",
            Player = Bee.Owner,
            Lvl = Lvl,
            Pos = p3.Pos,
            BeeFile = Bee.File,
            DupedAbility = p3.DupedAbility,
            Lobbed = p3.Lobbed,
            FireBeeCap = p3.FireBeeCap
        });
    end,

    Description = function(p5) -- Line: 42, Name: Description
        return "";
    end,

    Visuals = function(p6) -- Line: 48, Name: Visuals
        return Color3.fromRGB(183, 42, 24), script.Icon.Texture, script.Icon.Color3;
    end
};