-- Decompiled with Potassium's decompiler.

return {
    Behavior = "ChickLoop",
    AttackAllPlayers = true,
    DefeatMessage = "🐣 Captured Spotted Chick! 🐣",
    DefeatMessageColor = "EggHunt",
    Timeout = 14400,
    TimeoutMsg = "🐣 The Spotted Chick got away! 🐣",
    EggTextureID = "rbxassetid://2871822219",
    GuiMaxDistance = 100,
    BattlePoints = 0,
    Bond = 0,
    LootGlobal = true,
    Stats = {
        WalkSpeed = 16,
        AttackPower = 0,
        AttackRadius = 4.5,
        AttackDelay = 4,
        AimingPeriod = 3,
        LungePower = 50,
        LungeBackDelay = 0.55,
        LungeAttackDuration = 1.1,
        TargetingDistance = 20,
        RespawnCooldown = 3,
        Health = math.floor(1.5 * 0.1 + 0.5) + 5,
        LevelBonuses = {
            WalkSpeed = 0.8,

            Health = function(p1) -- Line: 3, Name: lvlToHp
                local v2 = math.pow(p1, 3) * 5;
                local v3 = math.floor(v2) / 5;
                local v4 = math.floor(v3) * 1.5 * 0.1 + 0.5;

                return math.floor(v4) + 5;
            end
        }
    },

    OnTimeout = function(p5) -- Line: 70, Name: OnTimeout
        require(game.ServerStorage.Utils.ChickUtils).AnimateFlee(p5);
    end,

    OnDeath = function(p6, p7, p8) -- Line: 78, Name: OnDeath
        require(game.ServerStorage.Utils.ChickUtils).RegisterCapture(p6, p8);
    end
};