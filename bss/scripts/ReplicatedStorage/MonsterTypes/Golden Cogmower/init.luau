-- Decompiled with Potassium's decompiler.

local LVL_TO_HP = require(script.Parent.Cogmower).LVL_TO_HP;

for i, v in pairs(LVL_TO_HP) do
    LVL_TO_HP[i] = v * 2;
end;

local function lvlToHealth(p1) -- Line: 10
    -- upvalues: LVL_TO_HP (copy)
    return LVL_TO_HP[math.min(p1, #LVL_TO_HP)];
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

            Defense = function(p2) -- Line: 16, Name: lvlToArmor
                return math.floor(1 + p2 * 0.15 + 0.5);
            end
        }
    },
    Loot = {}
};