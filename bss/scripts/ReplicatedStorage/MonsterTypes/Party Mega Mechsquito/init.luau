-- Decompiled with Potassium's decompiler.

local u1 = { 500, 1000, 2000, 3000, 4000, 4500, 5000, 5500, 6000, 6250, 6500, 6750, 7000, 7250, 7500, 7750, 8000, 8500, 9000, 10000, 11000, 12000, 13000, 14000, 15000, 16000, 17000, 18000 };

local function lvlToHealth(p2) -- Line: 219
    -- upvalues: u1 (copy)
    return u1[math.min(p2, #u1)];
end;

return {
    NoAi = true,
    Solo = true,
    Timeout = 3600,
    ShowTimer = false,
    HideKillAlert = true,
    AggroDist = 36,
    BattlePoints = 0,
    Bond = 0,
    Stats = {
        AttackPower = 30,
        AttackRadius = 4.5,
        CritReduction = 0.5,
        Health = lvlToHealth,
        LevelBonuses = {
            Health = lvlToHealth,

            Defense = function(p3) -- Line: 232, Name: lvlToArmor
                return p3 < 10 and 3 or (p3 < 20 and 4 or 5);
            end
        }
    },
    Loot = {}
};