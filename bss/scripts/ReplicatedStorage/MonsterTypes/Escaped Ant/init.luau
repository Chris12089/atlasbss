-- Decompiled with Potassium's decompiler.

local function antLvlToHp(p1) -- Line: 38
    local math_pow_ret = math.pow(p1 - 1, 1.5);

    return 25 + math.floor(math_pow_ret) * 10;
end;

return {
    Behavior = "EscapedAntLoop",
    CountsAsKill = "Ant",
    BattlePoints = 0,
    Bond = 0,
    Stats = {
        Health = 100,
        WalkSpeed = 8,
        AttackPower = 40,
        AttackRadius = 4.5,
        AttackDelay = 4,
        AimingPeriod = 3,
        LungePower = 50,
        LungeBackDelay = 0.55,
        LungeAttackDuration = 1.1,
        TargetingDistance = 20,
        RespawnCooldown = 7200,
        LevelBonuses = {
            Health = function(p2) -- Line: 54, Name: lvlToHp
                local math_pow_ret = math.pow(p2 - 1, 1.5);

                return (25 + math.floor(math_pow_ret) * 10) * 4;
            end
        }
    }
};