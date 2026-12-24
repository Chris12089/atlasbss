-- Decompiled with Potassium's decompiler.

local u1 = { 800, 1000, 1200, 1600, 1800, 2300, 2800, 3300, 4300, 5700, 6800, 7800, 8800, 9800, 11000, 12200, 13200, 14200, 15500, 17000, 19000, 20000, 21000, 23000, 25000, 25500, 26000, 26500 };

local function lvlToHealth(p2) -- Line: 42
    -- upvalues: u1 (copy)
    return u1[math.min(p2, #u1)];
end;

local function lvlToArmor(p3) -- Line: 60
    return math.floor(3 + p3 * 0.2 + 0.5);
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
        AttackPower = 25,
        AttackRadius = 4.25,
        Health = lvlToHealth,
        Defense = lvlToArmor,
        LevelBonuses = {
            AttackPower = 5,
            Health = lvlToHealth,
            Defense = lvlToArmor
        }
    },
    Loot = {}
};