-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 23, Name: Validate
        return p1.Type == "Mark";
    end,

    Sound = function(p2) -- Line: 29, Name: Sound
        return nil;
    end,

    Effect = function(u3, u4) -- Line: 40, Name: Effect
        local v5 = require(game.ServerStorage.FlowerTools):PosToZone(u3.Pos, 10);

        if not v5 then
            if u4 then
                v5 = require(game.ServerStorage.PlayerTools).RecentFlowerZone(u4);
            end;

            if not v5 then
                return;
            end;
        end;

        local v6 = v5.RandomFlower(3, 3);
        local v7 = u3.MarkParams.Radius or 20;
        local v8 = u3.MarkParams.Count or 1;
        local v9 = u3.MarkParams.Dur or 8;

        if u3.MarkParams.DurPerLvl and (u3.Bee and u3.Bee.File) then
            v9 = (v9 + u3.MarkParams.DurPerLvl * (u3.Bee.File.Lvl - 1)) * require(game.ReplicatedStorage.BeeStats).GetMarkDurationMultiplier(u3.Bee.File);
        end;

        local StatModManager = require(game.ServerStorage.StatModManager);
        local u10 = v9 * (StatModManager.Get(u4.Player, "MarkDurationMultiplier") or 1);
        pcall(function() -- Line: 127
            -- upvalues: StatModManager (copy), u4 (copy), u3 (copy), u10 (ref)
            local v11 = StatModManager.Get(u4.Player, "BuffDuration", {
                Buff = u3.MarkParams.Buff
            });

            if type(v11) == "number" and (v11 > 0 and v11 ~= 1) then
                local math_min_ret = math.min(u10, 1);
                u10 = math.max(u10 * v11, math_min_ret);
            end;
        end);
        local u12 = require(game.ServerStorage.StationsManager).CreateFlowerSign(v6, u3.MarkParams.Buff, v7, v8, { u4.Player }, u10);
        pcall(function() -- Line: 143
            -- upvalues: u12 (copy), u3 (copy)
            require(game.ServerStorage.HiveComboEffects).MarkMade(u12, u3);
        end);
    end,

    Description = function(p13) -- Line: 160, Name: Description
        return "";
    end,

    Visuals = function(p14) -- Line: 166, Name: Visuals
        local v15 = require(game.ReplicatedStorage.Buffs).Get(p14.MarkParams.Buff);

        return Color3.fromRGB(250, 250, 250), v15.Icon, Color3.fromRGB(255, 255, 255);
    end
};