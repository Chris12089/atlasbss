-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 13, Name: Validate
        return p1.Type == "Tornado";
    end,

    Sound = function(p2) -- Line: 19, Name: Sound
        return nil;
    end,

    Effect = function(p3, p4) -- Line: 94, Name: Effect
        if not (p3.Bee and p3.Bee.File) then
            return;
        end;

        local Bee = p3.Bee;
        local Player = p4.Player;
        local Lvl = Bee.File.Lvl;
        local Sound = Instance.new("Sound");
        Sound.SoundId = "rbxassetid://3175779930";
        Sound.Volume = 2;
        require(game.ServerStorage.SoundTools).Play(Sound, p3.Pos, 4);
        local StatModManager = require(game.ServerStorage.StatModManager);
        local StacksBySource = StatModManager.GetStacksBySource(Player, "Haste");

        if StacksBySource then
            require(game.ReplicatedStorage.Buffs).RemoveByName("Haste", Player);
            StatModManager.UpdatePlayer(Player);
        else
            StacksBySource = 0;
        end;

        local v5 = math.pow((Lvl - 1) / 19, 2) * 0.1 + 1;
        local v6 = 10 + StacksBySource * 0.4 + math.pow(StacksBySource, 1.4) / 3.2;

        if StacksBySource > 0 then
            v6 = v6 + 2;
        end;

        local math_floor_ret = math.floor(v6 * v5 + 0.5);
        local math_floor_ret2 = math.floor(3 + Lvl / 3 + 0.5);
        local v7 = math.pow(Lvl, 1.5) + 10;
        local v8 = math.pow(Lvl, 1.5) * 1.75 + 20;
        local math_pow_ret = math.pow(StacksBySource / 10, 2);
        local math_floor_ret3 = math.floor(v7 + (v8 - v7) * math_pow_ret + 0.5);
        require(game.ReplicatedStorage.GameEffects).PlayerRun(Player, {
            Type = "Tornado",
            Power = math_floor_ret2,
            Dur = math_floor_ret,
            Pos = p3.Pos,
            Speed = 7 + 18 * (StacksBySource / 10),
            Multiplier = v5,
            Damage = math_floor_ret3,
            BeeFile = Bee.File,
            DupedAbility = p3.DupedAbility,
            Lobbed = p3.Lobbed
        });
    end,

    Description = function(p9) -- Line: 203, Name: Description
        return "";
    end,

    Visuals = function(p10) -- Line: 209, Name: Visuals
        local script_Icon = script.Icon;

        return Color3.fromRGB(159, 177, 197), script_Icon.Texture, Color3.fromRGB(255, 255, 255), false;
    end
};