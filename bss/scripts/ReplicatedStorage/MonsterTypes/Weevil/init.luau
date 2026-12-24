-- Decompiled with Potassium's decompiler.

return {
    Behavior = "WeevilLoop",
    AttackAllPlayers = true,
    NpcActorAiRoot = "WeevilRoot",
    HostageChickChance = 0.01,
    BattlePoints = 1,
    Bond = 5,

    NpcActorInit = function(p1) -- Line: 9, Name: NpcActorInit
    end,

    Stats = {
        Health = 1000,
        WalkSpeed = 16,
        AttackPower = 15,
        AttackRadius = 10,
        AttackDelay = 4,
        AimingPeriod = 3,
        LungePower = 40,
        LungeBackDelay = 0.55,
        LungeAttackDuration = 1.1,
        TargetingDistance = 16,
        RespawnCooldown = 300,
        LevelBonuses = {
            Health = 8
        }
    }
};