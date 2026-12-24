-- Decompiled with Potassium's decompiler.

local function lvlToHealth(p1) -- Line: 4
    local v2 = math.pow(p1, 2) * 50;
    local v3 = math.floor(v2) / 50;

    return math.floor(v3) * 250 + 250;
end;

return {
    NoAi = true,
    Boss = true,
    Timeout = 300,
    ShowTimer = true,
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
        },
        Immunities = {
            Tornado = true
        }
    },
    Loot = {}
};