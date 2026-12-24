-- Decompiled with Potassium's decompiler.

return {
    HideKillAlert = true,
    BattlePoints = 0,
    ImmuneDuringRBC = true,
    Bond = 1,
    Stats = {
        Health = 50,
        WalkSpeed = 9.5,
        Defense = 3,
        AttackPower = 40,
        AttackRadius = 7,
        AttackDelay = 1.8,
        AimingPeriod = 1.3,
        LungePower = 30,
        LungeBackDelay = 0.25,
        LungeAttackDuration = 0.5,
        TargetingDistance = 12,
        RespawnCooldown = 300,
        LevelBonuses = {
            Defense = 1,

            Health = function(p1) -- Line: 2, Name: lvlToHp
                local math_pow_ret = math.pow(p1 - 1, 1.55);

                return 50 + math.floor(math_pow_ret) * 10;
            end
        }
    },
    Loot = {}
};