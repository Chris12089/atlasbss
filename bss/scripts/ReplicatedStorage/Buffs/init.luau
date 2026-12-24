-- Decompiled with Potassium's decompiler.

local StatModifiers = require(game.ReplicatedStorage.StatModifiers);
local OsTime = require(game.ReplicatedStorage.OsTime);
local Children = script.Init:GetChildren();
local u1 = {};
local u2 = {};
local u3 = {
    Inspire = true
};

for _, v in ipairs(Children) do
    local v4 = require(v);

    for i, v2 in pairs(v4) do
        u1[i] = v2;
    end;
end;

local u5 = {};
local u6 = {};
local u7 = false;

function u2.ServerInit() -- Line: 87
    -- upvalues: u7 (ref), u5 (copy), u6 (copy)
    if u7 then
        return;
    end;

    u7 = true;
    local Events = require(game.ReplicatedStorage.Events);
    Events.ServerListen("ClientBuffsInit", 1, function(p8) -- Line: 101
        -- upvalues: u5 (ref), u6 (ref), Events (copy)
        u5[p8] = true;
        local v9 = u6[p8];

        if not v9 then
            return;
        end;

        for _, v in ipairs(v9) do
            Events.ServerCall("ServerBuffEvent", p8, v[1], v[2], v[3], v[4], v[5], v[6]);
        end;

        u6[p8] = nil;
    end);
end;

function u2.ServerInitPlayerBuffer(p10) -- Line: 129
    -- upvalues: u7 (ref), u2 (copy), u6 (copy)
    if not u7 then
        u2.ServerInit();
    end;

    if not u6[p10] then
        u6[p10] = {};
    end;
end;

function u2.ServerRemovePlayerBuffer(p11) -- Line: 143
    -- upvalues: u5 (copy), u6 (copy)
    u5[p11] = nil;
    u6[p11] = nil;
end;

function u2.ServerSendBuffsApply(p12, p13) -- Line: 151
    -- upvalues: u5 (copy), u2 (copy), u6 (copy)
    if u5[p12] then
        local Events = require(game.ReplicatedStorage.Events);

        for _, v in pairs(p13) do
            Events.ServerCall("ServerBuffEvent", p12, "Apply", v.Type, v.Start, v.Dur, v.Combo, v.Mods);
        end;

        return;
    end;

    u2.ServerInitPlayerBuffer(p12);
    local v14 = u6[p12];

    for _, v in pairs(p13) do
        if u2.Get(v.Type) then
            table.insert(v14, {
                "Apply",
                v.Type,
                v.Start,
                v.Dur,
                v.Combo,
                v.Mods
            });
        end;
    end;
end;

local function _initModToBuff(p15, p16) -- Line: 266
    p15.Src = p16.Name;

    if not p16.VariableDur then
        p15.Dur = p16.Dur;
    end;

    p15.Stack = p16.Stack;

    if p16.MaxDur then
        p15.MaxDur = p16.MaxDur;
    end;

    if p16.FillDur then
        p16.InvDurInc = 1 / p16.Dur;
        p15.MinDurInc = p16.MinDurInc;
        p15.DurInc = p16.Dur;
        p15.InvDurInc = 1 / p16.Dur;
        p15.Dur = p16.MaxDur;
        p15.FillDur = p16.FillDur;
    end;

    if p16.ScaleModsWithDur then
        p15.ScaleWithDur = true;
    end;

    p15.Transient = p16.Transient;
    p15.FixedDur = p16.FixedDur;

    if p15.ValuePerStack and not p15.MinValue then
        p15.MinValue = p15.Value;
    end;

    if p15.MinValue then
        p15.Value = p15.MinValue;
    end;

    if p15.MaxValue and (p16.MaxCombo and p16.Stack == "Combo") then
        p15.ValuePerStack = (p15.MaxValue - (p15.MinValue or p15.Value)) / (p16.MaxCombo - 1);
    end;

    if p16.OfflineLimit then
        p15.OfflineLimit = p16.OfflineLimit;
    end;

    p15.LostOnDeath = p16.LostOnDeath;
    p15.RBCDisable = p16.RBCDisable;

    if p16.Op then
        p15.Op = p16.Op;
    end;

    if p16.MaxCombo then
        p15.MaxCombo = p16.MaxCombo;
    end;
end;

function u2.AssertModToBuffType(p17, p18, p19) -- Line: 326
    -- upvalues: u2 (copy), _initModToBuff (copy), OsTime (copy), StatModifiers (copy)
    local v20 = u2.Get(p18);

    if not v20 then
        return;
    end;

    local Dur = p17.Dur;
    local MinValue = p17.MinValue;
    _initModToBuff(p17, v20);

    if v20.Stack == "Extend" and not (v20.FillDur or (v20.VariableDur or not Dur)) then
        p17.Dur = Dur;

        if p17.MaxDur and (p17.Start and p17.Dur > p17.MaxDur) then
            local v21 = p17.Dur - p17.MaxDur;
            local v22 = OsTime();
            p17.Start = math.min(v22, p17.Start + v21);
            p17.Dur = p17.MaxDur;
        end;
    end;

    if v20.Stack == "Combo" and (p17.ValuePerStack and (MinValue and p17.Combo)) then
        local Combo = p17.Combo;
        local MaxCombo = p17.MaxCombo;

        if MaxCombo and type(p19) == "number" then
            MaxCombo = MaxCombo + p19;
        end;

        if MaxCombo then
            if MaxCombo >= Combo then
                MaxCombo = Combo;
            end;
        else
            MaxCombo = Combo;
        end;

        StatModifiers.AdjustCombo(p17, MaxCombo);
    end;
end;

local function initType(p23, p24) -- Line: 376
    -- upvalues: _initModToBuff (copy), StatModifiers (copy)
    local v25 = p24 or p23.Name;

    if not v25 then
        error("buff type declaration without a name");
    end;

    p23.Name = v25;
    local v26;

    if p23.Description == nil then
        v26 = v25;
    else
        v26 = v25 .. "\n" .. p23.Description;
    end;

    for _, v in ipairs(p23.Mods) do
        _initModToBuff(v, p23);
        local v27 = StatModifiers.Description(v, nil, p23.ModifierDescriptionResolution);

        if v27 then
            v26 = v26 .. "\n" .. v27;
        end;
    end;

    p23.Desc = v26;

    if not p23.Icon then
        local v28 = script:FindFirstChild(v25 .. " Icon");

        if v28 then
            p23.Icon = v28.Texture;
            p23.Color = v28.Color3;

            return;
        end;

        p23.Icon = "http://www.roblox.com/asset/?id=65867881";
    end;
end;

local function initTypes() -- Line: 432
    -- upvalues: u1 (copy), initType (copy)
    for i, v in pairs(u1) do
        initType(v, i);
    end;
end;

local function makeDesc(p29, p30, p31, p32, p33) -- Line: 213
    -- upvalues: u1 (copy), StatModifiers (copy)
    local v34 = u1[p29];
    local v35 = p32 or v34.Mods;

    if p33 then
        local table_create_ret = table.create(#v35);

        for _, v in ipairs(v35) do
            local v36, v37 = StatModifiers.Description(v, p30, v34.ModifierDescriptionResolution);
            table.insert(table_create_ret, { v36, v37 });
        end;

        return table_create_ret;
    end;

    local v38 = p31 and "" or p29;

    if p30 then
        v38 = v38 .. " (x" .. p30 .. ")";
    end;

    for _, v in ipairs(v35) do
        local v39 = StatModifiers.Description(v, p30, v34.ModifierDescriptionResolution);

        if v39 then
            v38 = v38 .. "\n" .. v39;
        end;
    end;

    return v38;
end;

for i, v in pairs(u1) do
    initType(v, i);
end;

function u2.AddType(p40) -- Line: 447
    -- upvalues: u1 (copy), initType (copy)
    local Name = p40.Name;

    if not Name then
        error("cannot add buff type without name");
    end;

    if u1[Name] then
        error("a buff type named " .. Name .. " already exists");
    end;

    u1[Name] = p40;
    initType(p40, Name);
end;

function u2.Exists(p41) -- Line: 458
    -- upvalues: u1 (copy)
    return u1[p41] ~= nil;
end;

function u2.Get(p42) -- Line: 459
    -- upvalues: u1 (copy)
    return u1[p42];
end;

function u2.GetType(p43) -- Line: 460
    -- upvalues: u1 (copy)
    return u1[p43];
end;

function u2.GetStat(p44, p45) -- Line: 462
    -- upvalues: u2 (copy)
    local v46 = u2.Get(p44);

    if v46 == nil then
        return nil;
    end;

    return v46[p45];
end;

function u2.GetMods(p47) -- Line: 468
    -- upvalues: u2 (copy)
    local v48 = u2.Get(p47);

    if v48 == nil then
        return nil;
    end;

    local v49 = {};

    for _, v in ipairs(v48.Mods) do
        local v50 = {};

        for i, v2 in pairs(v) do
            v50[i] = v2;
        end;

        v50.Src = p47;
        table.insert(v49, v50);
    end;

    return v49;
end;

function u2.GetDesc(p51, p52, p53, p54, p55) -- Line: 485
    -- upvalues: u2 (copy), makeDesc (copy)
    local v56 = u2.Get(p51);

    if not v56 then
        return nil;
    end;

    if v56.ForcedDesc then
        return p55 and {
            { v56.ForcedDesc, false }
        } or v56.ForcedDesc;
    end;

    if not (p55 or p52 ~= nil and p52 ~= 1 or (p53 or p54)) then
        return v56.Desc;
    end;

    if p52 and v56.Stack ~= "Combo" then
        p52 = nil;
    end;

    return makeDesc(p51, p52, p53, p54, p55);
end;

function u2.GetModDescArray(p57, p58, p59) -- Line: 511
    -- upvalues: u2 (copy)
    return u2.GetDesc(p57, p58, nil, p59, true);
end;

function u2.Clone(p60) -- Line: 515
    -- upvalues: u2 (copy)
    local v61 = u2.Get(p60);

    if v61 == nil then
        return nil;
    end;

    local v62 = {};

    for i, v in pairs(v61) do
        v62[i] = v;
    end;

    v62.Mods = u2.GetMods(p60);

    return v62;
end;

function u2.Description(p63) -- Line: 534
    -- upvalues: u2 (copy)
    local v64 = u2.Get(p63);

    return v64 == nil and "nil" or v64.Description;
end;

function u2.ApplyVisuals(p65, p66) -- Line: 545
    -- upvalues: u2 (copy)
    local v67 = u2.Get(p65);

    if not v67 then
        return;
    end;

    if v67.NoSparkles then
        return;
    end;

    local Character = p66.Character;

    if not Character then
        return;
    end;

    local v68 = Character:FindFirstChild("UpperTorso") or Character:FindFirstChild("Torso") or Character:FindFirstChild("HumanoidRootPart");

    if not v68 then
        return;
    end;

    local v69 = v67.SparkleColor or Color3.new(1, 1, 1);
    local BeeSparkles = v67.BeeSparkles;
    local ParticleManager = require(game.ReplicatedStorage.ParticleManager);
    ParticleManager.CreateSparkles(v68, nil, 0.75);
    ParticleManager.CreateSparkles(v68, v69, 0.75);

    if BeeSparkles then
        require(game.ReplicatedStorage.Events).ServerCallToAll("BeeBuffSparkles", p66.UserId, v69, 0.75);
    end;
end;

function u2.PlayerCanApply(p70, p71) -- Line: 593
    -- upvalues: u2 (copy)
    local v72 = u2.Get(p71);

    if not v72 then
        return false, "Buff does not exist";
    end;

    if v72.OverriddenBy then
        local StatModManager = require(game.ServerStorage.StatModManager);

        for _, v in ipairs(v72.OverriddenBy) do
            if #StatModManager.GetModsBySource(p70, v) > 0 then
                return false, "Cannot use " .. p71 .. " while " .. v .. " is active";
            end;
        end;
    end;

    if v72.RBCOnly and not require(game.ServerStorage.PlayerTools).CheckIfRoboBearChallengeRoundIsRunning(p70) then
        return false, "Can only be used during Robo Bear Challenge";
    end;

    return true;
end;

local function setLengthenedDur(p73, p74, p75, p76, p77) -- Line: 622
    if p74.Stack ~= "Combo" and p74.Stack ~= "Refresh" then
        return;
    end;

    if p74.FillDur or (p74.VariableDur or p74.ScaleModsWithDur) then
        return;
    end;

    if type(p77.Dur) ~= "number" or type(p76.Dur) ~= "number" then
        return;
    end;

    local StatModManager = require(game.ServerStorage.StatModManager);
    local v78 = (StatModManager.Get(p73, "BuffDuration") or 1) * (StatModManager.Get(p73, "BuffDuration", {
        Buff = p75
    }) or 1);

    if v78 == 1 and not p77.DurBonus then
        return;
    end;

    local Dur = p76.Dur;
    local math_min_ret = math.min(Dur, 1);
    p77.Dur = math.max(Dur * v78, math_min_ret);

    if v78 == 1 then
        p77.DurBonus = nil;

        return;
    end;

    p77.DurBonus = v78;
end;

function u2.Apply(u79, u80, p81, p82) -- Line: 670
    -- upvalues: u2 (copy), StatModifiers (copy), setLengthenedDur (copy), OsTime (copy), u3 (copy), u5 (copy), u6 (copy)
    local u83 = p82 or 1;
    local v84 = u2.Clone(u79);

    if not v84 then
        return nil;
    end;

    if u80 == nil then
        return nil;
    end;

    local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(u80);

    if Stats == nil then
        return nil;
    end;

    if not u2.PlayerCanApply(u80, u79) then
        return nil;
    end;

    local v85 = Stats.Totals.BuffCount or 0;
    Stats.Totals.BuffCount = v85 + u83;

    if v84.StacksTracked then
        require(game.ServerStorage.PlayerTools).IncrementTotal(u80, u79 .. " BuffStacks", u83, true);
    end;

    if v84.FieldBoost then
        require(game.ServerStorage.PlayerTools).IncrementTotal(u80, "FieldBoostStacks", u83, true);
    end;

    local StatModManager = require(game.ServerStorage.StatModManager);
    local v86 = p81 or v84.Mods;
    local v87 = {};
    local v88 = nil;
    local v89 = nil;
    local v90 = nil;

    for _, v in ipairs(v86) do
        local v91 = StatModifiers.Clone(v);
        table.insert(v87, v91);
    end;

    for _, v in ipairs(v86) do
        v.BuffID = v85;
        local _, v92 = StatModManager.Apply(u80, v, u83);

        if v92 then
            if v92.Combo then
                v90 = v92.Combo;
            end;

            local success, result = pcall(setLengthenedDur, u80, v84, u79, v, v92);

            if not success then
                warn("Buffs.Apply: " .. tostring(u79) .. "\'s time could not be lengthened: " .. tostring(result));
            end;

            if v88 == nil then
                v88 = v92.Start;
                v89 = v92.Dur;

                if v89 ~= nil then
                    local _ = (OsTime() - v88) / v89;
                end;
            end;
        else
            print("m is nil in buff " .. u79);
            print("m is nil for mod " .. v.Type);
        end;
    end;

    if u3[u79] then
        pcall(function() -- Line: 799
            -- upvalues: u80 (copy), u79 (copy), u83 (ref)
            require(game.ServerStorage.HiveComboEffects).BuffApplied(u80, u79, u83);
        end);
    end;

    u2.ApplyVisuals(u79, u80);

    if v84.Overrides then
        for _, v in ipairs(v84.Overrides) do
            u2.RemoveByName(v, u80);
        end;
    end;

    if u5[u80] then
        require(game.ReplicatedStorage.Events).ServerCall("ServerBuffEvent", u80, "Apply", u79, v88, v89, v90, v87);
    else
        local v93 = u6[u80];

        if not v93 then
            v93 = {};
            u6[u80] = v93;
        end;

        table.insert(v93, {
            "Apply",
            u79,
            v88,
            v89,
            v90,
            v87
        });
    end;

    return v85;
end;

function u2.RemoveByName(p94, p95, p96, p97) -- Line: 869
    -- upvalues: u2 (copy), StatModifiers (copy)
    if not u2.Get(p94) then
        return false;
    end;

    if p95 == nil then
        return nil;
    end;

    local StatModManager = require(game.ServerStorage.StatModManager);
    local v98 = StatModManager.PlayerFetcher(p95);

    if not v98 then
        return false;
    end;

    local _, v99, v100 = StatModifiers.FlagForRemovalBySource(v98, p94, p96);
    local Events = require(game.ReplicatedStorage.Events);

    if v99 then
        Events.ServerCall("ServerBuffEvent", p95, "Remove", p94);
    else
        Events.ServerCall("ServerBuffEvent", p95, "ChangeCombo", p94, nil, nil, v100);
    end;

    if p97 then
        StatModManager.UpdatePlayer(p95);
    end;

    return v99;
end;

function u2.RemoveByNameMap(p101, p102, p103) -- Line: 911
    -- upvalues: StatModifiers (copy)
    if p101 == nil then
        return nil;
    end;

    local StatModManager = require(game.ServerStorage.StatModManager);
    local v104 = StatModManager.PlayerFetcher(p101);

    if not v104 then
        return false;
    end;

    local _, v105 = StatModifiers.FlagForRemovalBySources(v104, p102);
    local Events = require(game.ReplicatedStorage.Events);

    for i, _ in pairs(v105) do
        Events.ServerCall("ServerBuffEvent", p101, "Remove", i);
    end;

    if p103 then
        StatModManager.UpdatePlayer(p101);
    end;

    return v105;
end;

function u2.PlayerHas(p106, p107) -- Line: 946
    -- upvalues: StatModifiers (copy)
    if p106 == nil then
        return nil;
    end;

    local v108 = require(game.ServerStorage.StatModManager).PlayerFetcher(p106);

    if not v108 then
        return false;
    end;

    local StacksBySource = StatModifiers.GetStacksBySource(v108, p107);

    if StacksBySource and StacksBySource > 0 then
        return true, StacksBySource;
    end;

    return false;
end;

function u2.SyncStats(p109) -- Line: 963
    local Modifiers = p109.Modifiers;

    if Modifiers then
        local TabbyPower = Modifiers.TabbyPower;
        local v110 = TabbyPower and TabbyPower._;

        if v110 then
            local v111 = v110.Mods[1];

            if v111 and v111.MaxCombo ~= 1000 then
                v111.MaxCombo = 1000;
            end;
        end;
    end;
end;

function u2.PrintFromStats(p112) -- Line: 994
    -- upvalues: StatModifiers (copy)
    local Buffs = StatModifiers.GetBuffs(nil, p112);
    local v113 = game:GetService("HttpService"):JSONEncode(p112.Modifiers);
    print("json mods: " .. v113);
    local v114 = { "Type", "Progress", "Dur", "Combo" };
    local v115 = 0;

    for _, v in pairs(Buffs) do
        local v116 = v;
        local v117 = "";

        for _, v2 in ipairs(v114) do
            local v118 = v116[v2];
            v117 = v117 .. " " .. v2 .. ": " .. (v118 == nil and "nil" or v118);
        end;

        v115 = v115 + 1;
        print(v117);
    end;

    print("buffs: count: " .. v115);
end;

function u2.CountStacks(u119, u120) -- Line: 1022
    -- upvalues: StatModifiers (copy)
    local u121 = {
        Break = false
    };
    local u122 = 0;
    StatModifiers.ForEachMod(function() -- Line: 1024
        -- upvalues: u119 (copy)
        return u119, nil, nil;
    end, function(p123, p124) -- Line: 1035
        -- upvalues: u120 (copy), u122 (ref), u121 (copy)
        if p123.Src == u120 then
            if p123.Combo == nil or p123.Combo == 0 then
                u122 = 1;
            else
                u122 = p123.Combo;
            end;

            u121.Break = true;
        end;
    end, u121);

    return u122;
end;

function u2.GetStartTime(u125, u126) -- Line: 1057
    -- upvalues: StatModifiers (copy)
    local u127 = {
        Break = false
    };
    local u128 = 0;
    local u129 = nil;
    StatModifiers.ForEachMod(function() -- Line: 1059
        -- upvalues: u125 (copy)
        return u125, nil, nil;
    end, function(p130, p131) -- Line: 1071
        -- upvalues: u126 (copy), u129 (ref), u128 (ref), u127 (copy)
        if p130.Src == u126 then
            u129 = p130.Start;

            if p130.Combo == nil or p130.Combo == 0 then
                u128 = 1;
            else
                u128 = p130.Combo;
            end;

            u127.Break = true;
        end;
    end, u127);

    return u129, u128;
end;

function u2.SetBuffStartTime(p132, u133, u134, u135) -- Line: 1091
    -- upvalues: StatModifiers (copy)
    local u136 = false;
    StatModifiers.ForEachMod(function() -- Line: 1094
        -- upvalues: u133 (copy)
        return u133, nil, nil;
    end, function(p137, p138) -- Line: 1103
        -- upvalues: u134 (copy), u136 (ref), u135 (copy)
        if p137.Src == u134 then
            u136 = true;
            p137.Start = u135;
        end;
    end, {
        Break = false
    });

    if u136 then
        require(game.ReplicatedStorage.Events).ServerCall("ServerBuffEvent", p132, "ChangeStartTime", u134, u135);
    end;
end;

function u2.GetActiveDuration(p139, u140, u141) -- Line: 1122
    -- upvalues: u2 (copy), StatModifiers (copy)
    local function v142() -- Line: 1126
        -- upvalues: u140 (copy)
        return u140, nil, nil;
    end;

    local u143 = {
        Break = false
    };

    if not u2.Get(u141).FillDur then
        print("trying to get ActiveDuration of now FillDur buff");

        return 0;
    end;

    local u144 = false;
    local u145 = 0;
    StatModifiers.ForEachMod(v142, function(p146, p147) -- Line: 1144
        -- upvalues: u141 (copy), u145 (ref), u144 (ref), u143 (copy)
        if p146.Src == u141 then
            local v148 = os.time() - p146.Start;
            u145 = p146.Dur - v148;
            u144 = true;
            u143.Break = true;
        end;
    end, u143);

    return u145, u144;
end;

return u2;