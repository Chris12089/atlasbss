-- Decompiled with Potassium's decompiler.

local RepeatQuests = require(game.ReplicatedStorage.RepeatQuests);
require(game.ReplicatedStorage.StatReqs);

local function loadExt(p1) -- Line: 42
    local v2 = script:WaitForChild(p1);

    if v2 == nil then
        error("No quest extention named " .. p1);
    end;

    return require(v2);
end;

local TaskTypes = script:WaitForChild("TaskTypes");
local v3 = { "Description", "GetStat" };
local u4 = {};
local u5 = {};

for _, child in ipairs(TaskTypes:GetChildren()) do
    local v6 = require(child);
    v6.Name = child.Name;
    local v7 = child;

    for _, v in pairs(v3) do
        if not v6[v] then
            error("Task definition \"" .. v7.Name .. " does not have " .. v);
        end;
    end;

    u4[v7.Name] = v6;
end;

function u5.GetTaskTypes(p8) -- Line: 76
    -- upvalues: u4 (copy)
    return u4;
end;

local StatReqs = require(game.ReplicatedStorage.StatReqs);
StatReqs.GetTypes();
local u9 = {};
local u10 = {};
local u11 = {
    Description = "",
    Repeatable = false,
    Requirements = {},
    Tasks = {},
    Rewards = {}
};
local Quests = script:WaitForChild("Quests");

local function pushQuest(p12) -- Line: 137
    -- upvalues: u9 (copy), u11 (copy), u10 (copy), u4 (copy)
    if not (p12.Name and (p12.Rewards and p12.Tasks)) then
        error("invalid quest");
    end;

    if u9[p12.Name] then
        error("there is already a quest named " .. p12.Name);

        return;
    end;

    for i, v in pairs(u11) do
        if not p12[i] then
            p12[i] = v;
        end;
    end;

    p12.ID = #u10 + 1;
    table.insert(u10, p12);
    u9[p12.Name] = p12;

    if type(p12.Tasks) ~= "function" then
        for _, v in ipairs(p12.Tasks) do
            local u13 = u4[v.Type];

            if u13 == nil then
                error("No task definition with name " .. v.Type);
            end;

            local v14, v15 = u13.Validate(v);

            if not v14 then
                error(v15);
            end;

            local v16 = v.Amount and type(v.Amount) ~= "number" or v.Pack and v.Pack.Type and type(v.Pack.Type) ~= "string";
            local v17;

            if v16 then
                v17 = nil;
            else
                v17 = u13.Description(v);

                if type(v17) == "function" then
                    v16 = true;
                end;
            end;

            if v16 then
                function v.Description(p18) -- Line: 205
                    -- upvalues: u13 (copy), v (copy)
                    return u13.Description(v, p18);
                end;
            else
                if v17 == "function" then
                    warn("error task", v);
                    error("the prefetched desc is a function");
                end;

                v.Description = v17;
            end;

            if u13.ProgressDescription then
                v.ProgressDescription = u13.ProgressDescription;
            end;
        end;
    end;

    if type(p12.Rewards) == "table" then
        for _, v in ipairs(p12.Rewards) do
            if v.Category == "Honey" then
                v.Alert = true;
                v.Logged = true;
            end;
        end;
    end;
end;

for _, child in ipairs(Quests:GetChildren()) do
    local v19 = require(child);
    v19.Name = child.Name;
    pushQuest(v19);
end;

local Quests2 = RepeatQuests.GetQuests();

for _, v in ipairs(Quests2) do
    pushQuest(v);
end;

function u5.Create(p20, p21) -- Line: 293
    -- upvalues: pushQuest (copy)
    pushQuest(p21);
end;

function u5.GetAllQuests(p22) -- Line: 303
    -- upvalues: u10 (copy)
    return u10;
end;

function u5.Get(p23, p24) -- Line: 305
    -- upvalues: u9 (copy)
    return u9[p24];
end;

function u5.GetByID(p25, p26) -- Line: 307
    -- upvalues: u10 (copy)
    return u10[p26];
end;

function u5.NameToID(p27, p28) -- Line: 309
    -- upvalues: u9 (copy)
    local v29 = u9[p28];

    if v29 == nil then
        return nil;
    end;

    return v29.ID;
end;

function u5.IDToName(p30, p31) -- Line: 316
    -- upvalues: u10 (copy)
    local v32 = u10[p31];

    if v32 == nil then
        return nil;
    end;

    return v32.Name;
end;

function u5.ResolveTasks(p33, p34) -- Line: 324
    local Tasks = p33.Tasks;

    if type(Tasks) == "function" then
        Tasks = Tasks(p34);
    end;

    return Tasks;
end;

function u5.FlaggedComplete(p35, p36, p37) -- Line: 342
    -- upvalues: u5 (copy)
    if not p37 then
        return false;
    end;

    if u5:Get(p36) == nil then
        return false;
    end;

    for _, v in ipairs(p37.Quests.Completed) do
        if v == p36 then
            return true;
        end;
    end;

    return false;
end;

function u5.GetActiveData(p38, p39, p40) -- Line: 358
    -- upvalues: u5 (copy)
    if not p40 then
        return nil;
    end;

    if u5:Get(p39) == nil then
        return nil;
    end;

    for _, v in ipairs(p40.Quests.Active) do
        if v.Name == p39 then
            return v;
        end;
    end;

    return nil;
end;

function u5.ActivatedQuests(p41, p42, p43) -- Line: 380
    -- upvalues: u5 (copy)
    return u5:FlaggedComplete(p42, p43) or u5:GetActiveData(p42, p43) ~= nil;
end;

function u5.GetActiveRepeatable(p44, p45, p46) -- Line: 386
    -- upvalues: u5 (copy)
    for _, v in ipairs(p46.Quests.Active) do
        local v47 = u5:Get(v.Name);

        if v47 and v47.Pool == p45 then
            return v;
        end;
    end;

    return nil;
end;

function u5.GetProgression(p48, p49, p50, p51, p52) -- Line: 402
    -- upvalues: u4 (copy)
    local v53 = {};

    if type(p49) == "function" then
        p49 = p49(p50);
    end;

    for i, v in ipairs(p49) do
        local v54;

        if p51 then
            v54 = p51[i];
        else
            v54 = v.StartValue;
        end;

        if not v54 then
            if v.Type == "Catch Falling Beesmas Lights" then
                p51[i] = 0;
                v54 = 0;
            else
                v54 = u4[v.Type].GetStat(v, p50, true);
            end;
        end;

        if v.Type == "Get Score" then
            if p51 then
                p51[i] = 0;
                v54 = 0;
            else
                v54 = 0;
            end;
        end;

        local v55 = u4[v.Type];

        if not v55 then
            warn("No quest task type of name " .. tostring(v.Type));
        end;

        local v56 = v55.GetStat(v, p50) or 0;
        local v57 = v56 - v54;

        if v57 < 0 then
            if p51 then
                p51[i] = v56;
            end;

            v57 = 0;

            if game:GetService("RunService"):IsClient() and p52 then
                require(game.ReplicatedStorage.Events).ClientCall("CompleteQuest", p52);
            end;
        end;

        local Amount = v.Amount;

        if Amount then
            if type(Amount) ~= "number" then
                Amount = Amount(p50);
            end;
        else
            local v58 = u4[v.Type];
            Amount = not v58.GetGoal and 1 or v58.GetGoal(v, p50);
        end;

        local v59 = v57 / Amount;
        v53[i] = { v59 > 1 and 1 or v59, v57, Amount };
    end;

    return v53;
end;

function u5.Progress(p60, p61, p62) -- Line: 514
    -- upvalues: u5 (copy)
    local ActiveData = u5:GetActiveData(p61, p62);

    if ActiveData == nil then
        return nil;
    end;

    local v63 = u5:Get(p61);

    if v63 then
        return u5:GetProgression(v63.Tasks, p62, ActiveData.StartValues, p61);
    end;

    return nil;
end;

function u5.CanComplete(p64, p65, p66) -- Line: 533
    -- upvalues: u5 (copy)
    local v67 = u5:Get(p65);

    if not v67 then
        return false;
    end;

    if v67.Hidden then
        return false;
    end;

    if not v67.Repeatable and u5:FlaggedComplete(v67.Name, p66) then
        return false;
    end;

    local v68 = u5:Progress(v67.Name, p66);

    if v68 == nil then
        return false;
    end;

    for _, v in ipairs(v68) do
        if v[1] < 1 then
            return false;
        end;
    end;

    return true;
end;

function u5.CheckRequirements(p69, p70, p71) -- Line: 591
    -- upvalues: u5 (copy), StatReqs (copy)
    local v72 = u5:Get(p70);

    if v72 ~= nil then
        return StatReqs.Check(p71, v72.Requirements);
    end;

    warn("there is no quest ", p70, debug.traceback());

    return false;
end;

function u5.Activate(p73, p74, p75, p76) -- Line: 605
    -- upvalues: u5 (copy), u4 (copy)
    local v77 = u5:Get(p74);

    if not v77 then
        return false;
    end;

    if not v77.Repeatable and u5:FlaggedComplete(p74, p75) then
        return false;
    end;

    if u5:GetActiveData(p74, p75) then
        return false;
    end;

    if not (p76 or u5:CheckRequirements(p74, p75)) then
        return false;
    end;

    local v78 = u5.ResolveTasks(v77, p75);
    local v79 = {
        Name = p74,
        StartValues = {}
    };

    for i, v in ipairs(v78) do
        v79.StartValues[i] = u4[v.Type].GetStat(v, p75, true);
    end;

    table.insert(p75.Quests.Active, v79);

    if v77.Pool then
        if not p75.Quests.PoolTimers then
            p75.Quests.PoolTimers = {};
        end;

        p75.Quests.PoolTimers[v77.Pool] = require(game.ReplicatedStorage.OsTime)();
    end;

    return true;
end;

function u5.GetStartStatForTask(p80, p81) -- Line: 671
    -- upvalues: u4 (copy)
    return u4[p81.Type].GetStat(p81, p80, true);
end;

function u5.GetTaskDescription(p82, p83) -- Line: 678
    -- upvalues: u4 (copy)
    return u4[p83.Type].Description(p83, p82);
end;

function u5.GetPoolTimer(p84, p85, p86) -- Line: 685
    if not p86.Quests.PoolTimers then
        p86.Quests.PoolTimers = {};
    end;

    return p86.Quests.PoolTimers[p85] or 0;
end;

function u5.GetPoolState(p87, p88, p89) -- Line: 702
    -- upvalues: RepeatQuests (copy), u5 (copy)
    if not RepeatQuests.GetPool(p88) then
        print("no such pool: ", p88);

        return nil, "Unqualified";
    end;

    local ActiveRepeatable = u5:GetActiveRepeatable(p88, p89);

    if ActiveRepeatable then
        return ActiveRepeatable.Name, "Ongoing";
    end;

    local PoolCooldown = RepeatQuests.GetPoolCooldown(p88);

    if PoolCooldown > 0.01 then
        local PoolTimer = u5:GetPoolTimer(p88, p89);
        local v90 = require(game.ReplicatedStorage.OsTime)() - PoolTimer;

        if v90 < PoolCooldown then
            return nil, "Cooldown", PoolCooldown - v90;
        end;
    end;

    local Pool = RepeatQuests.GetPool(p88);

    if p88 == "Sticker-Seeker" then
        print("poolQuests", Pool);
    end;

    for _, v in ipairs(Pool) do
        if u5:CheckRequirements(v, p89) then
            if p88 == "Sticker-Seeker" then
                print("i qualify for quest ", v);
            end;

            return nil, "New";
        end;
    end;

    return nil, "Unqualified";
end;

function u5.GiveQuestFromPool(p91, p92, p93) -- Line: 773
    -- upvalues: u5 (copy), RepeatQuests (copy)
    local PoolState, v94, v95 = u5:GetPoolState(p92, p93);
    print("trying to give quest from pool ", p92);
    print("questName", PoolState, "msg", v94, "info", v95);

    if v94 ~= "New" then
        return false;
    end;

    local Pool = RepeatQuests.GetPool(p92);
    local v96 = {};

    for _, v in ipairs(Pool) do
        if u5:CheckRequirements(v, p93) then
            table.insert(v96, v);
        end;
    end;

    print("valid quests", v96);
    local v97 = #v96;
    local v98;

    if v97 == 1 then
        v98 = v96[1];
    else
        if not p93.Quests.PoolLastQuests then
            p93.Quests.PoolLastQuests = {};
        end;

        repeat
            v98 = v96[math.random(v97)];
        until v98 ~= (p93.Quests.PoolLastQuests[p92] or "none");
    end;

    return u5:Activate(v98, p93, true), u5:NameToID(v98), v98;
end;

function u5.FulfillTasks(p99, p100, p101) -- Line: 829
    -- upvalues: u5 (copy), u4 (copy)
    local v102 = nil;

    if type(p100) == "string" then
        v102 = u5:Get(p100);
    elseif type(p100) == "number" then
        v102 = u5:GetByID(p100);
    end;

    if not v102 then
        return;
    end;

    local Stats = require(game.ServerStorage.PlayerTools).GetStats(p101);

    if not Stats then
        return;
    end;

    local v103 = u5.ResolveTasks(v102, Stats);

    for _, v in ipairs(v103) do
        local v104 = u4[v.Type];

        if v104.Fulfill then
            v104.Fulfill(v, p101);
        end;
    end;
end;

function u5.FulfillQuests(p105, p106) -- Line: 857
    -- upvalues: u5 (copy)
    print("fulfill quests for player " .. p106.Name);
    local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p106);

    for _, v in ipairs(Stats.Quests.Active) do
        u5:FulfillTasks(v.Name, p106);
    end;

    require(game.ServerStorage.PlayerTools).CacheReset(p106, Stats);
end;

function u5.ConvertFileIDsToNames(p107, p108) -- Line: 880
    -- upvalues: u5 (copy)
    local Quests3 = p108.Quests;

    for _, v in ipairs(Quests3.Active) do
        v.Name = u5:IDToName(v.ID);
        v.ID = nil;
    end;

    local v109 = {};

    for _, v in ipairs(Quests3.Completed) do
        table.insert(v109, u5:IDToName(v));
    end;

    Quests3.Completed = v109;
end;

function u5.CleanStats(p110, p111) -- Line: 903
end;

return u5;