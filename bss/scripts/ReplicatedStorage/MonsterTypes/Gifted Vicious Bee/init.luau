-- Decompiled with Potassium's decompiler.

local function lvlDec(p1) -- Line: 4
    local v2 = math.pow(p1, 1.7) * 100;
    local v3 = math.floor(v2) / 100;

    return math.floor(v3) * 1000 * 2;
end;

return {
    NoAi = true,
    NoTimeout = true,
    Boss = true,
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
        Health = lvlDec,
        LevelBonuses = {
            Health = lvlDec
        }
    },
    Loot = {}
};