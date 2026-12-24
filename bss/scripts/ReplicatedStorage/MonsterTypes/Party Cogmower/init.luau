-- Decompiled with Potassium's decompiler.

local u1 = { 750, 1100, 1400, 2000, 2300, 2700, 3200, 3700, 4200, 4700, 5500, 6000, 6700, 7500, 8500, 9500, 10000, 11500, 12000, 15000, 16000, 17000, 18000, 19000, 20000, 20500, 21000, 21500 };

local function lvlToHealth(p2) -- Line: 43
    -- upvalues: u1 (copy)
    return u1[math.min(p2, #u1)];
end;

return {
    NoAi = true,
    Solo = true,
    Timeout = 3600,
    ShowTimer = false,
    HideKillAlert = true,
    AggroDist = 28,
    BattlePoints = 0,
    Bond = 0,
    Stats = {
        AttackPower = 30,
        AttackRadius = 4.25,
        CritReduction = 0.5,
        Health = lvlToHealth,
        LevelBonuses = {
            AttackPower = 5,
            Health = lvlToHealth,

            Defense = function(p3) -- Line: 48, Name: lvlToArmor
                return p3 < 10 and 1 or (p3 < 20 and 2 or 3);
            end
        }
    },
    Loot = {},
    LVL_TO_HP = u1
};