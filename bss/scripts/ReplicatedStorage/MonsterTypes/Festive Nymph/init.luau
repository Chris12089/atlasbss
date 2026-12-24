-- Decompiled with Potassium's decompiler.

return {
    NoAi = true,
    AttackAllPlayers = true,
    HideKillAlert = true,
    ImmuneDuringRBC = true,
    BattlePoints = 0,
    Bond = 250,
    LootGlobal = true,
    LootExact = true,
    LootHeightOffet = -1,
    Stats = {
        Health = 50,
        WalkSpeed = 7,
        AttackPower = 10,
        AttackRadius = 4.5,
        AttackDelay = 4,
        AimingPeriod = 3,
        LungePower = 50,
        LungeBackDelay = 0.55,
        LungeAttackDuration = 1.1,
        TargetingDistance = 20,
        RespawnCooldown = 300,
        LevelBonuses = {
            WalkSpeed = 1,
            AttackPower = 2,

            Health = function(p1) -- Line: 4, Name: lvlToHp
                local math_pow_ret = math.pow(p1 - 1, 1.7);

                return 50 + math.floor(math_pow_ret) * 20;
            end
        }
    }
};