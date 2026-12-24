-- Decompiled with Potassium's decompiler.

local function lvlToHealth(p1) -- Line: 4
    return 5000;
end;

return {
    NoAi = true,
    Timeout = 3600,
    ShowTimer = false,
    HideKillAlert = true,
    BattlePoints = 0,
    Bond = 0,
    Stats = {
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
        Health = lvlToHealth,
        LevelBonuses = {
            Health = lvlToHealth
        }
    },
    Loot = {}
};