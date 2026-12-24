-- Decompiled with Potassium's decompiler.

local u1 = { 80, 150, 200, 250, 300, 350, 400, 500, 600, 700, 900, 1000, 1100, 1300, 1500, 2000, 2500, 3000, 5000, 7000, 9000, 11000, 12000, 14000, 15000, 16000, 17000, 18000, 19000, 20000 };

return {
    NoAi = true,
    AttackAllPlayers = true,
    CollisionGroup = "ClassicZombie",
    HideKillAlert = true,
    ImmuneDuringRBC = true,
    BattlePoints = 0,
    Bond = 0,
    LootGlobal = true,
    LootExact = true,
    LootHeightOffet = -1,
    Stats = {
        Health = 80,
        WalkSpeed = 6,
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
            WalkSpeed = 0.5,
            AttackPower = 2,

            Health = function(p2) -- Line: 109, Name: lvlToHealth
                -- upvalues: u1 (copy)
                return u1[math.min(p2, #u1)];
            end
        }
    }
};