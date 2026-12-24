-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 22, Name: Validate
        return p1.Type == "Token Link";
    end,

    Sound = function(p2) -- Line: 27, Name: Sound
        local Sound = Instance.new("Sound");
        Sound.SoundId = script.Sound.SoundId;
        Sound.Volume = 1;
        Sound.PlaybackSpeed = 1.5;

        return Sound;
    end,

    Effect = function(u3, u4) -- Line: 42, Name: Effect
        u3.Collected = true;
        local success, result = pcall(function() -- Line: 51
            -- upvalues: u4 (copy), u3 (copy)
            return require(game.ServerStorage.HiveComboEffects).TokenLinkUsed(u4.Player, u3);
        end);

        if success and result then
            return;
        end;

        local Collectibles = require(game.ReplicatedStorage.Collectibles);
        local v5 = Collectibles.FetchForTarget(u4.Player);
        local ParticleTools = require(game.ReplicatedStorage.ParticleTools);
        local Pos = u3.Pos;
        local v6 = 0;

        for _, v in ipairs(v5) do
            if not (v.Unlinkable or (v.Collected or v.Type and (v.Type == "Token Link" or v.Type == "Smile Token"))) then
                ParticleTools:MakeBeam(v.Pos, Pos, Color3.fromRGB(255, 255, 255), 0.5);
                Collectibles.Collect(v, u4.Player);
                v6 = v6 + 1;
            end;
        end;

        if v6 > 0 then
            local v7 = 25;

            if u3.Bee and u3.Bee.File then
                v7 = v7 + 10 * (u3.Bee.File.Lvl - 1);
            end;

            local v8 = {
                Category = "Honey",
                Alert = true,
                Logged = false,
                Source = "Token Link",
                Amount = v7 * v6
            };
            require(game.ReplicatedStorage.ItemPackages).Give(v8, u4.Stats, u4.Player);
        end;
    end,

    Description = function(p9) -- Line: 109, Name: Description
        return "";
    end,

    Visuals = function(p10) -- Line: 115, Name: Visuals
        local script_Icon = script.Icon;

        return Color3.fromRGB(255, 255, 255), script_Icon.Texture, script_Icon.Color3;
    end
};