-- Decompiled with Potassium's decompiler.

return {
    NoAi = true,
    HideKillAlert = true,
    ImmuneDuringRBC = true,
    BattlePoints = 0,
    Bond = 3,
    Stats = {
        Health = 600,
        WalkSpeed = 8,
        AttackPower = 60,
        AttackRadius = 12,
        AttackDelay = 4,
        AimingPeriod = 3,
        LungePower = 50,
        LungeBackDelay = 0.55,
        LungeAttackDuration = 1.1,
        TargetingDistance = 20,
        RespawnCooldown = 300,
        LevelBonuses = {
            Health = function(p1) -- Line: 2, Name: lvlToHp
                local math_pow_ret = math.pow(p1 - 1, 1.65);

                return 400 + math.floor(math_pow_ret) * 100;
            end
        }
    },
    Loot = {}
};