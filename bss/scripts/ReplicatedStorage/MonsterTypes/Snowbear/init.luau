-- Decompiled with Potassium's decompiler.

local function lvlToHp(p1) -- Line: 2
    local v2 = { 500, 1500, 3000, 6000, 10000, 20000, 40000, 50000, 70000, 100000, 105000, 110000, 115000, 120000, 125000, 130000, 135000, 140000, 145000, 150000, 155000, 160000, 165000, 170000, 175000, 180000, 185000, 190000, 195000, 200000 };

    if #v2 < p1 then
        return v2[#v2] + (v2[#v2] - v2[#v2 - 1]) * (p1 - #v2);
    end;

    return v2[p1];
end;

return {
    Boss = true,
    NoAi = true,
    HideKillAlert = true,
    AttackAllPlayers = true,
    SkipGlobalRegisterKill = true,
    ForceGlobalLootIfNoTarget = true,
    ImmuneDuringRBC = true,
    BattlePoints = 25,
    LootHeightOffset = 0.5,
    LootHeightByFlowers = true,
    Timeout = 60,
    ShowTimer = true,
    AggroDist = 24,
    TimeoutMsg = "☃️ Too late! The Snow Bear melted... 😞",
    Stats = {
        WalkSpeed = 25,
        AttackPower = 35,
        AttackRadius = 13,
        AttackDelay = 2.75,
        AimingPeriod = 1.75,
        LungeBackDelay = 0.4,
        LungeAttackDuration = 0.8,
        LungePower = 55,
        TargetingDistance = 30,
        RespawnCooldown = 3600,
        Health = lvlToHp(1),
        LevelBonuses = {
            Health = lvlToHp
        }
    },

    Bond = function(p3) -- Line: 203, Name: Bond
        local v4 = (50 + 25 * p3 + math.pow(p3 - 1, 3) * 5) / 25 + 0.5;

        return math.floor(v4) * 25;
    end,

    OnTimeout = function(p5) -- Line: 217, Name: OnTimeout
    end
};