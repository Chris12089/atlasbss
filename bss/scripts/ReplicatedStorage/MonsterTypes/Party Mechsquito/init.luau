-- Decompiled with Potassium's decompiler.

local u1 = { 60, 120, 200, 250, 400, 600, 900, 1100, 1300, 1500, 1800, 2000, 2200, 2500, 2800, 3000, 3200, 3400, 3700, 4000, 4200, 4400, 4600, 4800, 5000, 5200, 5400, 5600 };

local function lvlToHealth(p2) -- Line: 217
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
        AttackRadius = 4.5,
        Health = lvlToHealth,
        LevelBonuses = {
            Health = lvlToHealth,

            Defense = function(p3) -- Line: 244, Name: lvlToArmor
                return p3 < 10 and 0 or (p3 < 20 and 1 or 2);
            end
        }
    },
    Loot = {}
};