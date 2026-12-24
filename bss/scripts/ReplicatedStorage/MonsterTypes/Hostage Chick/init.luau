-- Decompiled with Potassium's decompiler.

return {
    Behavior = "ChickLoop",
    AttackAllPlayers = true,
    DefeatMessage = "🐣 Captured Hostage Chick! 🐣",
    Timeout = 30,
    ShowTimer = true,
    TimeoutMsg = "🐣 The Hostage Chick got away! 🐣",
    BattlePoints = 0,
    Bond = 0,
    Stats = {
        WalkSpeed = 18,
        AttackPower = 0,
        AttackRadius = 4.5,
        AttackDelay = 4,
        AimingPeriod = 3,
        LungePower = 50,
        LungeBackDelay = 0.55,
        LungeAttackDuration = 1.1,
        TargetingDistance = 20,
        RespawnCooldown = 3,
        Health = 12,
        LevelBonuses = {
            WalkSpeed = 1,

            Health = function(p1) -- Line: 3, Name: lvlToHp
                local v2 = math.pow(p1, 3) * 5;
                local v3 = math.floor(v2) / 5;

                return math.floor(v3) * 2 + 10;
            end
        }
    },

    OnTimeout = function(p4) -- Line: 67, Name: OnTimeout
        require(game.ServerStorage.Utils.ChickUtils).AnimateFlee(p4);
    end,

    OnDeath = function(p5, p6, p7) -- Line: 75, Name: OnDeath
        require(game.ServerStorage.Utils.ChickUtils).RegisterCapture(p5, p7);
    end
};