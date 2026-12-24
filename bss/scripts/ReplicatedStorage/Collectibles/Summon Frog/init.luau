-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 8, Name: Validate
        return p1.Type == "Summon Frog";
    end,

    Sound = function(p2) -- Line: 13, Name: Sound
        return nil;
    end,

    Effect = function(u3, p4) -- Line: 19, Name: Effect
        if not (u3.Bee and u3.Bee.File) then
            return;
        end;

        local Bee = u3.Bee;
        local v5 = 20 + 2 * (Bee.File.Lvl - 1);
        require(game.ReplicatedStorage.GameEffects).Run({
            Type = "SpawnFrog",
            Owner = Bee.Owner,
            Bee = Bee,
            Lifespan = v5,
            Pos = u3.Pos,
            Duped = u3.DupedAbility
        });
        task.spawn(function() -- Line: 41
            -- upvalues: u3 (copy)
            task.wait(0.15);
            require(game.ReplicatedStorage.SoundTools).Play(script.Sound:Clone(), u3.Pos);
        end);
    end,

    Description = function(p6) -- Line: 50, Name: Description
        return "";
    end,

    Visuals = function(p7) -- Line: 56, Name: Visuals
        return Color3.fromRGB(79, 217, 168), script.Icon.Texture, Color3.fromRGB(61, 110, 63);
    end
};