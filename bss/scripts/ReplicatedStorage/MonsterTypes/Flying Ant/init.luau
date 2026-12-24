-- Decompiled with Potassium's decompiler.

return {
    HideKillAlert = true,
    ImmuneDuringRBC = true,
    BattlePoints = 0,
    Bond = 1,
    Stats = {
        Health = 20,
        WalkSpeed = 16,
        AttackPower = 40,
        AttackRadius = 7,
        AttackDelay = 3.5,
        AimingPeriod = 2.8,
        LungePower = 45,
        LungeBackDelay = 0.8,
        LungeAttackDuration = 1.8,
        TargetingDistance = 20,
        RespawnCooldown = 300,
        LevelBonuses = {
            Health = function(p1) -- Line: 2, Name: lvlToHp
                local math_pow_ret = math.pow(p1 - 1, 1.5);

                return 20 + math.floor(math_pow_ret) * 5;
            end
        }
    },
    Loot = {}
};