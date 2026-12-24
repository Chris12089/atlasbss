-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 8, Name: Validate
        return p1.Type == "Festive Gift";
    end,

    Sound = function(p2) -- Line: 14, Name: Sound
        return nil;
    end,

    Effect = function(p3, p4) -- Line: 25, Name: Effect
        if not (p3.Bee and p3.Bee.File) then
            return;
        end;

        local Bee = p3.Bee;
        local _ = p4.Player;
        local Lvl = Bee.File.Lvl;
        local GameEffects = require(game.ReplicatedStorage.GameEffects);
        local PlayerTools = require(game.ServerStorage.PlayerTools);
        local Players = PlayerTools.GetPlayers();
        local v5 = require(game.ReplicatedStorage.BeeStats).HasTrait(Bee.File, "Gifted");
        PlayerTools.AlertAll("🎁 Festive Gifts from " .. p4.Player.DisplayName .. "! 🎁", "Festive", true, false);

        for _, v in ipairs(Players) do
            GameEffects.PlayerRun(v, {
                Type = "FestiveGift",
                Level = Lvl,
                Gifted = v5,
                ForOwner = v == p4.Player
            });
        end;
    end,

    Description = function(p6) -- Line: 64, Name: Description
        return "";
    end,

    Visuals = function(p7) -- Line: 70, Name: Visuals
        local v8 = require(game.ReplicatedStorage.Buffs).Get("Festive Blessing");

        return Color3.fromRGB(100, 3, 1), v8.Icon, Color3.fromRGB(255, 255, 255), true;
    end
};