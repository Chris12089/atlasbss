-- Decompiled with Potassium's decompiler.

local function lvlToHp(p1) -- Line: 3
    local v2 = math.pow(p1, 3) * 5;
    local v3 = math.floor(v2) / 5;

    return (math.floor(v3) * 2 + 10) * 75 + 50000;
end;

return {
    Behavior = "MondoChickLoop",
    AttackAllPlayers = true,
    Boss = true,
    HealthDPS = 333,
    Timeout = 900,
    ShowTimer = true,
    ImmuneDuringRBC = true,
    TimeoutMsg = "🐣 The Mondo Chick got away! 🐣",
    LootDropType = "FieldScatter",
    LootGlobal = true,
    TrackTypeKillTime = true,
    AggroDist = 60,
    BattlePoints = 0,
    Bond = 0,
    Stats = {
        Health = 300000,
        WalkSpeed = 12,
        AttackPower = 75,
        AttackRadius = 16,
        Defense = 0,
        AttackDelay = 4,
        AimingPeriod = 3,
        LungePower = 50,
        LungeBackDelay = 0.55,
        LungeAttackDuration = 1.1,
        TargetingDistance = 20,
        RespawnCooldown = 3,
        LevelBonuses = {
            Health = 0,
            WalkSpeed = 1
        }
    },

    OnTimeout = function(p4) -- Line: 75, Name: OnTimeout
        require(game.ServerStorage.Utils.ChickUtils).AnimateFlee(p4);
    end,

    OnDeath = function(p5, p6, p7) -- Line: 83, Name: OnDeath
        require(game.ServerStorage.Utils.ChickUtils).RegisterCapture(p5, p7);
    end
};