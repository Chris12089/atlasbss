-- Decompiled with Potassium's decompiler.

return {
    NoAi = true,
    AttackAllPlayers = true,
    Timeout = 30,
    ShowTimer = true,
    BattlePoints = 20,
    LootGlobal = true,
    Stats = {
        WalkSpeed = 10,
        AttackPower = 30,
        AttackRadius = 4.5,
        Defense = 1,
        AttackDelay = 4,
        AimingPeriod = 3,
        LungePower = 50,
        LungeBackDelay = 0.55,
        LungeAttackDuration = 1.1,
        TargetingDistance = 20,
        RespawnCooldown = 300,
        Health = 500,
        LevelBonuses = {
            AttackPower = 2,

            Health = function(p1) -- Line: 4, Name: lvlToHp
                local v2 = math.pow(p1, 1.5) * 10;
                local v3 = math.floor(v2) / 10;

                return math.floor(v3) * 300 + 200;
            end
        }
    },

    Bond = function(p4) -- Line: 128, Name: Bond
        local v5 = (50 + 50 * p4 + math.pow(p4 - 1, 2.2) * 10) * 1.5 / 50 + 0.5;

        return math.floor(v5) * 50;
    end,

    Loot = {},
    IncrementTagsOnDefeat = { "AphidsDefeated" }
};