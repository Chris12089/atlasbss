-- Decompiled with Potassium's decompiler.

return {
    AttackAllPlayers = true,
    BattlePoints = 1,
    Bond = 10,
    Behavior = "FieldHopper",
    Stats = {
        Health = 1000,
        WalkSpeed = 16,
        AttackPower = 20,
        AttackRadius = 15,
        AttackDelay = 4,
        AimingPeriod = 3,
        LungePower = 40,
        LungeBackDelay = 0.55,
        LungeAttackDuration = 1.1,
        TargetingDistance = 16,
        RespawnCooldown = 300,
        LevelBonuses = {
            Health = function(p1) -- Line: 4, Name: lvlToHp
                local math_pow_ret = math.pow(p1 - 1, 2);

                return 500 + math.floor(math_pow_ret) * 500;
            end
        }
    },
    Loot = {}
};