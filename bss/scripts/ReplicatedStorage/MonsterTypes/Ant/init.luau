-- Decompiled with Potassium's decompiler.

return {
    NoAi = true,
    HideKillAlert = true,
    BattlePoints = 0,
    ImmuneDuringRBC = true,
    Bond = 0,
    Stats = {
        Health = 25,
        WalkSpeed = 8,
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
            Health = function(p1) -- Line: 5, Name: lvlToHp
                local math_pow_ret = math.pow(p1 - 1, 1.5);

                return 25 + math.floor(math_pow_ret) * 10;
            end
        }
    },
    Loot = {}
};