-- Decompiled with Potassium's decompiler.

local u1 = { 50, 100, 150, 2000, 10000, 15000, 25000, 50000, 100000, 150000, 200000, 300000, 400000, 500000, 750000, 1000000, 2500000, 5000000, 7500000, 10000000 };
local v2 = {
    Behavior = "CommandoChickLoop",
    DefeatMessage = "🐣 Captured Commando Chick! 🐣",
    DefeatMessageColor = "EggHunt",
    ImmuneDuringRBC = true,
    Boss = true,
    SaveHP = true,
    TimeoutMsg = "🐣 Commando Chick got away! 🐣",
    BattlePoints = 0,
    Bond = 0
};
local v3 = {
    WalkSpeed = 30,
    AttackPower = 20,
    AttackRadius = 4.5,
    AttackDelay = 4,
    AimingPeriod = 3,
    LungePower = 50,
    LungeBackDelay = 0.55,
    LungeAttackDuration = 1.1,
    TargetingDistance = 20,
    RespawnCooldown = 1800
};
local v4 = 1;
v3.Health = u1[#u1 < v4 and #u1 or v4];
v3.LevelBonuses = {
    WalkSpeed = 0.5,

    Health = function(p5) -- Line: 26, Name: lvlToHp
        -- upvalues: u1 (copy)
        return u1[#u1 < p5 and #u1 or p5];
    end
};
v2.Stats = v3;

function v2.OnTimeout(p6) -- Line: 98
    require(game.ServerStorage.Utils.ChickUtils).AnimateFlee(p6);
end;

function v2.OnDeath(p7, p8, p9) -- Line: 106
    require(game.ServerStorage.Utils.ChickUtils).RegisterCapture(p7, p9);
end;

return v2;