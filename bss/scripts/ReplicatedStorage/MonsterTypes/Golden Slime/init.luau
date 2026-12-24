-- Decompiled with Potassium's decompiler.

local u1 = { 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1250, 1500, 1750, 2000, 2500, 3000, 4000, 6000, 9000, 10000, 12000, 14000, 16000, 18000, 20000, 17500, 20000, 22500, 25000, 30000 };

local function lvlToHealth(p2) -- Line: 259
    -- upvalues: u1 (copy)
    return u1[math.min(p2, #u1)] * 2;
end;

return {
    NoAi = true,
    AttackAllPlayers = true,
    CollisionGroup = "ClassicSlime",
    Timeout = 3600,
    ImmuneDuringRBC = true,
    ShowTimer = false,
    HideKillAlert = true,
    BattlePoints = 0,
    Bond = 0,
    Stats = {
        AttackPower = 30,
        AttackRadius = 4.5,
        CritReduction = 0.3333,
        Health = lvlToHealth,
        LevelBonuses = {
            Health = lvlToHealth,

            Defense = function(p3) -- Line: 271, Name: lvlToArmor
                return 0;
            end
        }
    },

    AggroDist = function(p4) -- Line: 343, Name: AggroDist
        return math.clamp(p4 / 25, 0, 1) * 20 + 40;
    end,

    Loot = {}
};