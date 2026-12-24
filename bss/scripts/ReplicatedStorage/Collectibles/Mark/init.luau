-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 14, Name: Validate
        return p1.Type == "Mark";
    end,

    Sound = function(p2) -- Line: 20, Name: Sound
        return nil;
    end,

    Effect = function(u3, p4) -- Line: 31, Name: Effect
        local v5 = require(game.ServerStorage.FlowerTools):PosToZone(u3.Pos, 10);

        if not v5 then
            if p4 then
                v5 = require(game.ServerStorage.PlayerTools).RecentFlowerZone(p4);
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

        local v10 = v9 * (require(game.ServerStorage.StatModManager).Get(p4.Player, "MarkDurationMultiplier") or 1);
        local u11 = require(game.ServerStorage.StationsManager).CreateFlowerSign(v6, u3.MarkParams.Buff, v7, v8, { p4.Player }, v10);
        pcall(function() -- Line: 122
            -- upvalues: u11 (copy), u3 (copy)
            require(game.ServerStorage.HiveComboEffects).MarkMade(u11, u3);
        end);
    end,

    Description = function(p12) -- Line: 139, Name: Description
        return "";
    end,

    Visuals = function(p13) -- Line: 145, Name: Visuals
        local v14 = require(game.ReplicatedStorage.Buffs).Get(p13.MarkParams.Buff);

        return Color3.fromRGB(250, 250, 250), v14.Icon, Color3.fromRGB(255, 255, 255);
    end
};