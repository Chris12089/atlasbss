-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {
    ConvRateMul = {
        DisplayName = "Convert Amount",
        Group = "Convert Rate",
        BaseChance = 1,
        StatName = "ConversionRateMultiplier",
        Op = "Mul",
        Interval = 0.01,
        Color = script.ColorConversion.Value,
        MinValue = { 1.1, 1.1 },
        MaxValue = { 1.15, 1.3 }
    },
    ConvRateAdd = {
        DisplayName = "Convert Amount",
        Group = "Convert Rate",
        BaseChance = 0.5,
        StatName = "BaseConversionRate",
        Op = "Add",
        Interval = 1,
        Color = script.ColorConversion.Value,
        MinValue = { 20, 20 },
        MaxValue = { 40, 80 }
    },
    AttackMul = {
        DisplayName = "Attack",
        Group = "Attack",
        BaseChance = 1,
        StatName = "AttackPowerMul",
        Op = "Mul",
        Interval = 0.01,
        Color = script.ColorAttack.Value,
        MinValue = { 1.05, 1.05 },
        MaxValue = { 1.1, 1.2 }
    },
    AttackAdd = {
        DisplayName = "Attack",
        Group = "Attack",
        BaseChance = 0.25,
        StatName = "AttackPowerAdd",
        Op = "Add",
        Interval = 1,
        Color = script.ColorAttack.Value,
        MinValue = { 1, 1 },
        MaxValue = { 1, 2 }
    },
    GatherMul = {
        DisplayName = "Gather Amount",
        Group = "Gather Amount",
        BaseChance = 1,
        StatName = "GatherAmountMul",
        Op = "Mul",
        Interval = 0.01,
        Color = script.ColorGather.Value,
        MinValue = { 1.1, 1.1 },
        MaxValue = { 1.2, 1.3 }
    },
    GatherAdd = {
        DisplayName = "Gather Amount",
        Group = "Gather Amount",
        BaseChance = 0.5,
        StatName = "GatherAmountAdd",
        Op = "Add",
        Interval = 1,
        Color = script.ColorGather.Value,
        MinValue = { 2, 2 },
        MaxValue = { 6, 10 }
    },
    Energy = {
        DisplayName = "Energy",
        Group = "Energy",
        BaseChance = 1,
        StatName = "MaxEnergy",
        Op = "Mul",
        Interval = 0.01,
        Color = script.ColorEnergy.Value,
        MinValue = { 1.1, 1.1 },
        MaxValue = { 1.3, 1.4 }
    },
    InstantConversion = {
        DisplayName = "Instant Conversion",
        Group = "Instant Conversion",
        BaseChance = 0.25,
        StatName = "InstantConversion",
        Op = "Add",
        Interval = 0.01,
        Color = script.ColorInstantConversion.Value,
        MinValue = { 0.08, 0.08 },
        MaxValue = { 0.14, 0.2 }
    },
    Movespeed = {
        DisplayName = "Movespeed",
        Group = "Movespeed",
        BaseChance = 0.1,
        StatName = "Movespeed",
        Op = "Add",
        Interval = 1,
        Color = script.ColorMovespeed.Value,
        MinValue = { 2, 2 },
        MaxValue = { 4, 6 }
    },
    CriticalChance = {
        DisplayName = "Critical Chance",
        Group = "Critical Chance",
        BaseChance = 0.1,
        StatName = "CriticalChance",
        Op = "Add",
        Interval = 0.01,
        Color = script.ColorCriticalChance.Value,
        MinValue = { 0.01, 0.01 },
        MaxValue = { 0.01, 0.03 }
    },
    AbilityRate = {
        DisplayName = "Ability Rate",
        Group = "Ability Rate",
        BaseChance = 0.1,
        StatName = "AbilityRate",
        Op = "Mul",
        Interval = 0.01,
        Color = script.ColorAbilityRate.Value,
        MinValue = { 1.01, 1.01 },
        MaxValue = { 1.02, 1.05 }
    }
};

function u1.GetMutationDef(p3) -- Line: 163
    -- upvalues: u2 (copy)
    return u2[p3];
end;

function u1.GetMutationTypes() -- Line: 169
    -- upvalues: u2 (copy)
    return u2;
end;

local u4 = {};

for i, v in pairs(u2) do
    v.Name = i;

    if v.StatName then
        local v5 = u4[v.StatName];

        if not v5 then
            v5 = {};
            u4[v.StatName] = v5;
        end;

        table.insert(v5, v);
    end;
end;

function u1.GetType(p6) -- Line: 204
    -- upvalues: u2 (copy)
    return u2[p6];
end;

function u1.HasMutation(p7) -- Line: 214
    if not p7.Mutas then
        return false;
    end;

    local v8, v9, v10;
    v8, v9, v10 = pairs(p7.Mutas);
    local v11, v12, v13;

    if type(v8) == "function" then
        v11, v12 = v8(v9, v13);
    else
        v11, v12 = next(v8, v13);
    end;

    v13 = v11;

    return true;
end;

function u1.GetMutations(p14) -- Line: 227
    return p14.Mutas;
end;

function u1.Get(p15, p16) -- Line: 236
    if p15.Mutas then
        return p15.Mutas[p16];
    end;

    return nil;
end;

function u1.Set(p17, p18, p19) -- Line: 245
    if not p17.Mutas then
        p17.Mutas = {};
    end;

    p17.Mutas[p18] = p19;
end;

function u1.CalculateStat(p20, p21, p22) -- Line: 256
    -- upvalues: u1 (copy), u4 (copy)
    local Mutations = u1.GetMutations(p20);

    if not Mutations then
        return p21;
    end;

    local v23 = u4[p22];

    if not v23 then
        return p21;
    end;

    local v24 = p21 or 0;

    for _, v in ipairs(v23) do
        local v25 = Mutations[v.Name];

        if v25 then
            local Op = v.Op;

            if Op == "Add" then
                v24 = v24 + v25;
            elseif Op == "Mul" then
                v24 = v24 * v25;
            else
                error("invalid bee mutation operator " .. Op .. " for stat " .. p22 .. " in mutaType " .. v.Name);
            end;
        end;
    end;

    return v24;
end;

function u1.Description(p26, p27) -- Line: 319
    -- upvalues: u2 (copy)
    local v28 = u2[p26];

    if not v28 then
        return nil;
    end;

    if v28.Description then
        return v28.Description(p27);
    end;

    local v29;

    if v28.Op == "Mul" then
        v29 = "+" .. math.floor((p27 - 1) * 100 + 0.5) .. "%";
    elseif v28.Op == "Add" then
        if v28.Interval < 0.1 then
            v29 = "+" .. math.floor(p27 * 100 + 0.5) .. "%";
        else
            v29 = "+" .. p27;
        end;
    else
        v29 = "error ";
    end;

    return v29 .. " " .. v28.DisplayName;
end;

function u1.PretestMutation(p30) -- Line: 358
    return (p30 or 0) >= math.random();
end;

function u1.AttemptMutation(p31, p32) -- Line: 375
    -- upvalues: u2 (copy), u1 (copy)
    if (p32 or 0) < math.random() then
        return false;
    end;

    local v33 = 0;

    for _, v in pairs(u2) do
        v33 = v33 + (v.BaseChance or 1);
    end;

    if v33 <= 0 then
        return false;
    end;

    local v34 = math.random() * v33;
    local v35 = nil;

    for _, v in pairs(u2) do
        v34 = v34 - (v.BaseChance or 1);

        if v34 <= 0 then
            v35 = v;
            break;
        end;
    end;

    if not v35 then
        return false;
    end;

    local MaxLevel = require(game.ReplicatedStorage.BeeStats).MaxLevel;
    local v36 = ((p31.Lvl or 1) - 1) / (MaxLevel - 1);
    local v37 = v35.MinValue[1] + (v35.MinValue[2] - v35.MinValue[1]) * v36;
    local v38 = v35.MaxValue[1] + (v35.MaxValue[2] - v35.MaxValue[1]) * v36;
    local v39 = require(game.ReplicatedStorage.RandomBias)(v37, v38, v37, 0.5) / v35.Interval + 0.5;
    local v40 = math.floor(v39) * v35.Interval;
    p31.Mutas = {};
    u1.Set(p31, v35.Name, v40);

    return true, u1.Description(v35.Name, v40);
end;

return u1;