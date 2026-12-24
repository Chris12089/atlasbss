-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new(p2) -- Line: 11
    -- upvalues: u1 (copy)
    local v3 = p2 or {};
    local v4 = {
        ModSortFunction = nil,
        IsTransient = v3.IsTransient or v3.Transient,
        Src = v3.Src or v3.Source,
        Dur = v3.Dur,
        BuffName = v3.BuffName,
        SortOnAdd = v3.SortOnAdd,
        Modifiers = {}
    };
    setmetatable(v4, u1);

    return v4;
end;

local function checkMatch(p5, p6) -- Line: 28
    if p5.Type ~= p6.Type then
        return false;
    end;

    if p5.Op ~= p6.Op then
        return false;
    end;

    local v7 = p5.Params ~= nil;
    local v8 = p6.Params ~= nil;

    if v7 ~= v8 then
        return false;
    end;

    if not (v7 or v8) then
        return true;
    end;

    local v9 = 0;

    for i, v in pairs(p5.Params) do
        v9 = v9 + 1;

        if p6.Params[i] ~= v then
            return false;
        end;
    end;

    local v10 = 0;

    for _, _ in pairs(p6.Params) do
        v10 = v10 + 1;
    end;

    return v10 == v9;
end;

function u1.GetExistingModifier(p11, p12) -- Line: 52
    -- upvalues: checkMatch (copy)
    for _, v in ipairs(p11.Modifiers) do
        if checkMatch(p12, v) then
            return v;
        end;
    end;

    return nil;
end;

function u1.Add(p13, p14, p15) -- Line: 61
    if p14.Type == nil then
        for _, v in pairs(p14) do
            p13:Add(v);
        end;

        return;
    end;

    local ExistingModifier = p13:GetExistingModifier(p14);

    if ExistingModifier then
        if ExistingModifier.Op == "Add" then
            ExistingModifier.Value = ExistingModifier.Value + p14.Value;

            return;
        end;

        if ExistingModifier.Op == "Mul" then
            ExistingModifier.Value = ExistingModifier.Value + (p14.Value - 1);
        end;

        return;
    end;

    local v16 = {
        Transient = p13.IsTransient,
        Src = p15 or p13.Src
    };

    for i, v in pairs(p14) do
        v16[i] = v;
    end;

    table.insert(p13.Modifiers, v16);
end;

function u1.CloneModifiers(p17) -- Line: 97
    local table_create_ret = table.create(#p17.Modifiers);
    local os_time_ret = os.time();

    for i, v in ipairs(p17.Modifiers) do
        local v18 = {};

        for i2, v2 in pairs(v) do
            v18[i2] = v2;
        end;

        v18.Start = os_time_ret;
        v18.Dur = p17.Dur;
        v18.Transient = p17.IsTransient;
        v18.Src = p17.Src;
        table_create_ret[i] = v18;
    end;

    return table_create_ret;
end;

function u1.RemoveFromPlayer(p19, p20) -- Line: 115
    if not require(game.ServerStorage.PlayerTools).GetStats(p20) then
        return false;
    end;

    if not p19.Src then
        return false;
    end;

    local StatModManager = require(game.ServerStorage.StatModManager);
    StatModManager.FlagForRemovalBySource(p20, p19.Src);
    StatModManager.UpdatePlayer(p20);

    return true;
end;

function u1.ApplyToPlayer(p21, p22) -- Line: 129
    if not require(game.ServerStorage.PlayerTools).GetStats(p22) then
        return;
    end;

    p21:RemoveFromPlayer(p22);
    local StatModManager = require(game.ServerStorage.StatModManager);
    local v23 = p21:CloneModifiers();

    for _, v in ipairs(v23) do
        StatModManager.Apply(p22, v);
    end;
end;

function u1.ApplyAsBuff(p24, p25, p26, p27) -- Line: 146
    print("apply as BUFF");

    if not require(game.ServerStorage.PlayerTools).GetStats(p25) then
        return;
    end;

    local v28 = p26 or p24.BuffName;
    local Buffs = require(game.ReplicatedStorage.Buffs);
    Buffs.RemoveByName(v28, p25, nil, true);
    print("remove buff by name", v28);
    p24:SortModifiers();
    local v29 = p24:CloneModifiers();
    Buffs.Get(v28);

    if p27 then
        v29[1].VisualCombo = p27;
    end;

    print("applying buff with mods[1]", v29[1]);
    Buffs.Apply(v28, p25, v29);
end;

function u1.SortModifiers(p30) -- Line: 182
    -- upvalues: u1 (copy)
    table.sort(p30.Modifiers, p30.ModSortFunction or u1.StandardModSort);
end;

function u1.GetDesc(p31) -- Line: 193
    -- upvalues: u1 (copy)
    local StatModifiers = require(game.ReplicatedStorage.StatModifiers);
    local v32 = {};
    local v33 = {};

    for _, v in pairs(p31.Modifiers) do
        local v34, v35 = StatModifiers.Description(v, nil, 10000);
        v32[v] = {
            Desc = v34,
            IsNegative = v35
        };
        table.insert(v33, v);
    end;

    if not p31.SortOnAdd then
        table.sort(v33, p31.ModSortFunction or u1.StandardModSort);
    end;

    local v36 = "";

    for i, v in ipairs(v33) do
        local v37 = v32[v];

        if v37 then
            if not v37.Desc or v37.Desc == "nil" then
                print("NO desc ", v);
            end;

            v36 = v36 .. v37.Desc;

            if i < #v33 then
                v36 = v36 .. "\n";
            end;
        end;
    end;

    return v36;
end;

local u38 = {
    ContainerSpace = 1,
    BaseProductionRate = 3,
    ConversionAtHive = 3.1,
    ContainerSpaceMultiplier = 4,
    PollenBonus = 6,
    PollenValue = 8.5,
    HoneyAtHive = 9,
    CriticalChance = 9.1,
    SuperCritChance = 9.2,
    CriticalPower = 9.3,
    SuperCritPower = 9.4,
    HoneyFromTokens = 15,
    AbilityTokenLifespan = 18,
    BeeAttackMultiplier = 24,
    BeeMovespeedMultiplier = 21,
    DodgeChance = 27
};
local u39 = {
    ["Bee Gather"] = 1,
    Tool = 1.01,
    ["Movement Collection"] = 1.05,
    Bomb = 1.06,
    ["Buzz Bomb"] = 1.07,
    ["Red Bomb"] = 1.08,
    ["Blue Bomb"] = 1.09,
    ["Bee Ability"] = 1.1,
    ["Duped Ability"] = 1.15,
    ["Event Bee Ability"] = 1.2,
    ["Colorless Bee Ability"] = 1.3,
    ["Red Bee Ability"] = 1.4,
    ["Blue Bee Ability"] = 1.5,
    ["Mark Ability"] = 1.6,
    Flame = 1.7,
    Bubble = 1.8,
    Scratch = 1.82,
    Tornado = 1.84,
    Fetch = 1.86
};

local function paramsToSubPriority(p40) -- Line: 275
    -- upvalues: u39 (copy)
    local Params = p40.Params;

    if not Params then
        return 0;
    end;

    if Params.Color then
        return ({
            White = 0.1,
            Red = 0.2,
            Blue = 0.3
        })[Params.Color] or 0.99;
    end;

    if Params.Tag then
        return 1 + (u39[Params.Tag] or 0.99);
    end;

    return not Params.Zone and 2 or nil;
end;

function u1.StandardModSort(p41, p42) -- Line: 301
    -- upvalues: u38 (copy), paramsToSubPriority (copy)
    local v43 = u38[p41.Type] or 1000;
    local v44 = u38[p42.Type] or 1000;

    if v43 ~= v44 then
        return v43 < v44;
    end;

    if p41.Type ~= "PollenBonus" and p41.Type ~= "ContainerSpaceMultiplier" then
        return tostring(p41) < tostring(p42);
    end;

    local v45 = paramsToSubPriority(p41);
    local v46 = paramsToSubPriority(p42);

    if v45 == nil and v46 == nil then
        return p41.Params.Zone < p42.Params.Zone;
    end;

    return (v45 or 1000) < (v46 or 1000);
end;

return u1;