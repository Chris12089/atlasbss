-- Decompiled with Potassium's decompiler.

return {
    NoAi = true,
    NoTimeout = true,
    Boss = true,
    AttackAllPlayers = true,
    ImmuneDuringRBC = true,
    HideKillAlert = true,
    AggroDist = 50,
    BattlePoints = 0,
    Bond = 0,
    Stats = {
        Health = 1250,
        WalkSpeed = 30,
        AttackPower = 20,
        AttackRadius = 15,
        AttackDelay = 4,
        AimingPeriod = 3,
        LungePower = 50,
        LungeBackDelay = 0.55,
        LungeAttackDuration = 1.1,
        TargetingDistance = 20,
        RespawnCooldown = 300,
        LevelBonuses = {
            AttackPower = 2,
            WalkSpeed = 4,

            Health = function(p1) -- Line: 4, Name: lvlToHp
                local v2 = math.pow(p1, 2.5) * 100;
                local v3 = math.floor(v2) / 100;

                return math.floor(v3) * 750 + 500;
            end
        }
    }
};