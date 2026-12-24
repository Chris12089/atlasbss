-- Decompiled with Potassium's decompiler.

return {
    NoAi = true,
    NoTimeout = true,
    HideKillAlert = true,
    BattlePoints = 0,
    Bond = 0,
    Stats = {
        Health = 2000,
        WalkSpeed = 10,
        AttackPower = 40,
        AttackRadius = 4.5,
        AttackDelay = 4,
        AimingPeriod = 3,
        LungePower = 50,
        LungeBackDelay = 0.55,
        LungeAttackDuration = 1.1,
        TargetingDistance = 20,
        RespawnCooldown = 300,
        LevelBonuses = {
            Health = function(p1) -- Line: 4, Name: lvlDec
                local v2 = math.pow(p1, 1.6) * 100;
                local v3 = math.floor(v2) / 100;

                return math.floor(v3) * 500;
            end
        }
    },
    Loot = {}
};