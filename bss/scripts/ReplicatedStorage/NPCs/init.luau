-- Decompiled with Potassium's decompiler.

local u1 = {};
local Quests = require(game.ReplicatedStorage.Quests);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local Events = require(game.ReplicatedStorage.Events);
local u2 = nil;
pcall(function() -- Line: 11
    -- upvalues: u2 (ref)
    u2 = require(game.ReplicatedStorage.NPCTree);
end);
local u3 = nil;
pcall(function() -- Line: 18
    -- upvalues: u3 (ref)
    u3 = require(game.ReplicatedStorage.NPCWalk);
end);
local u4 = {};
local u5 = {};

function u1.Make(u6) -- Line: 27
    -- upvalues: u5 (copy), Quests (copy), u4 (copy)
    local u7 = {
        Model = nil,
        Alert = nil,
        Expiration = nil,
        Name = u6,
        Events = {},
        OverrideEvents = {}
    };
    local u8 = nil;

    function u7.AddEvent(p9, p10) -- Line: 40
        -- upvalues: u5 (ref), Quests (ref), u6 (copy), u7 (copy), u8 (ref)
        if not p10.Type then
            if p10.Quest then
                p10.Type = "Single Quest";
            elseif p10.QuestPool then
                p10.Type = "Repeat Quest";
            else
                p10.Type = "Repeat Dialogue";
            end;
        end;

        if p10.Type == "Options" then
            for _, v in ipairs(p10.Options) do
                if v.ActionTag then
                    u5[v.ActionTag] = {
                        Requirements = v.Requirements,
                        Action = v.Action
                    };
                end;
            end;
        elseif p10.Type == "Dialogue" then
            if p10.Start and p10.Start.ActionTag then
                u5[p10.Start.ActionTag] = {
                    Requirements = p10.Start.Requirements,
                    Action = p10.Start.Action
                };
            end;
        elseif p10.Type == "Repeat Dialogue" and (p10.Ongoing and p10.Ongoing.ActionTag) then
            u5[p10.Ongoing.ActionTag] = {
                Requirements = p10.Ongoing.Requirements,
                Action = p10.Ongoing.Action
            };
        end;

        if p10.Quest then
            if type(p10.Quest) == "string" then
                local v11 = Quests:Get(p10.Quest);

                if not v11 then
                    error("npc " .. u6 .. " references nil quest " .. p10.Quest);
                end;

                v11.NPC = u7.Name;
                u8 = p10.Quest;
            else
                local Quest = p10.Quest;

                if not Quest.Requirements then
                    if u8 then
                        Quest.Requirements = {
                            {
                                Type = "Completed Quests",
                                Quests = { u8 }
                            }
                        };
                    else
                        Quest.Requirements = {};
                    end;
                end;

                if p10.StartReqs then
                    for _, v in ipairs(p10.StartReqs) do
                        table.insert(Quest.Requirements, v);
                    end;
                end;

                Quest.NPC = u7.Name;
                Quests:Create(Quest);
                p10.Quest = Quest.Name;
                u8 = Quest.Name;
            end;
        end;

        table.insert(u7.Events, p10);
    end;

    function u7.AddOverrideEvent(p12, p13) -- Line: 168
        -- upvalues: u5 (ref), Quests (ref), u6 (copy), u7 (copy)
        if not p13.Type then
            if p13.Quest then
                p13.Type = "Single Quest";
            elseif p13.QuestPool then
                p13.Type = "Repeat Quest";
            else
                p13.Type = "Repeat Dialogue";
            end;
        end;

        if p13.Type == "Options" then
            for _, v in ipairs(p13.Options) do
                if v.ActionTag then
                    u5[v.ActionTag] = {
                        Requirements = v.Requirements,
                        Action = v.Action
                    };
                end;
            end;
        elseif p13.Type == "Dialogue" then
            if p13.Start and p13.Start.ActionTag then
                u5[p13.Start.ActionTag] = {
                    Requirements = p13.Start.Requirements,
                    Action = p13.Start.Action
                };
            end;
        elseif p13.Type == "Repeat Dialogue" and (p13.Ongoing and p13.Ongoing.ActionTag) then
            u5[p13.Ongoing.ActionTag] = {
                Requirements = p13.Ongoing.Requirements,
                Action = p13.Ongoing.Action
            };
        end;

        if p13.Quest then
            if type(p13.Quest) == "string" then
                if not Quests:Get(p13.Quest) then
                    error("npc " .. u6 .. " references nil quest " .. p13.Quest);
                end;
            else
                local Quest = p13.Quest;

                if not Quest.Requirements then
                    Quest.Requirements = {};
                end;

                if p13.StartReqs then
                    for _, v in ipairs(p13.StartReqs) do
                        table.insert(Quest.Requirements, v);
                    end;
                end;

                Quest.NPC = u7.Name;
                local _, _ = pcall(function() -- Line: 257
                    -- upvalues: Quests (ref), Quest (copy)
                    Quests:Create(Quest);
                end);
                p13.Quest = Quest.Name;
            end;
        end;

        table.insert(u7.OverrideEvents, p13);
    end;

    u4[u6] = u7;

    return u7;
end;

local v14 = u1.Make("Black Bear");
require(script.BlackBearInit)(v14);
local v15 = u1.Make("Panda Bear");
require(script.PandaBearInit)(v15);
require(script.BrownBearInit)(u1.Make("Brown Bear"));
require(script.BrownBearInitOld)(u1.Make("Brown Bear Old"));
require(script.PolarBearInit)(u1.Make("Polar Bear"));
local v16 = u1.Make("Science Bear");
require(script.ScienceBearInit)(v16);
local v17 = u1.Make("Mother Bear");
require(script.MotherBearInit)(v17);
local v18 = u1.Make("Spirit Bear");
require(script.SpiritBearInit)(v18);
local v19 = u1.Make("Onett");
require(script.Onett1Init)(v19);
require(script.DapperBearInit)(u1.Make("Dapper Bear"));
require(script.SunBearInit)(u1.Make("Sun Bear"));
require(script.GummyBearInit)(u1.Make("Gummy Bear"));
require(script.SunBear2Init)(u1.Make("Sun Bear 2"));
require(script.BeeBearInit)(u1.Make("Bee Bear"));
require(script.SunBear3Init)(u1.Make("Sun Bear 3"));
require(script.BeeBear2Init)(u1.Make("Bee Bear 2"));
require(script.SunBear4Init)(u1.Make("Sun Bear 4"));
require(script.BeeBear3Init)(u1.Make("Bee Bear 3"));
require(script.GummyBear2Init)(u1.Make("Gummy Bear 2"));
require(script.BeeBear4Init)(u1.Make("Bee Bear 4"));
require(script.BeeBear5Init)(u1.Make("Bee Bear 5"));
require(script.BeeBear6Init)(u1.Make("Bee Bear 6"));
require(script.SunBear5Init)(u1.Make("Sun Bear 5"));
require(script.BeeBear7Init)(u1.Make("Bee Bear 7"));
require(script.BeeBear2025Init)(u1.Make("Bee Bear 2025"));
require(script.BeeBear2026Init)(u1.Make("Bee Bear 2026"));
require(script.BubbleBeeMan6Init)(u1.Make("Bubble Bee Man 6"));
require(script.RileyBeeInit)(u1.Make("Riley Bee"));
require(script.BuckoBeeInit)(u1.Make("Bucko Bee"));
require(script.HoneyBeeInit)(u1.Make("Honey Bee"));
require(script.StickBugInit)(u1.Make("Stick Bug"));
require(script.RoboBearInit)(u1.Make("Robo Bear"));
local v20 = u1.Make("Ant Challenge Info");
require(script.AntChallengeSignInit)(v20);
local v21 = u1.Make("Egg Hunt Info");
require(script.EggHuntInfoInit)(v21);
require(script.WindShrineInit)(u1.Make("Wind Shrine"));

local function findNpcParts(p22) -- Line: 426
    local v23 = game:GetService("Workspace"):WaitForChild("NPCs"):FindFirstChild(p22.Name);

    if not v23 then
        p22.Model = nil;
        p22.Alert = nil;

        return;
    end;

    p22.Model = v23;

    if v23:FindFirstChild("Platform") then
        p22.Alert = v23.Platform.AlertPos.AlertGui.ImageLabel;

        return;
    end;

    p22.Alert = nil;
end;

local function findAllNpcParts() -- Line: 452
    -- upvalues: u4 (copy), findNpcParts (copy)
    for _, v in pairs(u4) do
        findNpcParts(v);
    end;
end;

function u1.Get(p24) -- Line: 465
    -- upvalues: u4 (copy)
    return u4[p24];
end;

function u1.GetEventPhase(p25, p26) -- Line: 470
    if p26 == nil then
        return nil, nil;
    end;

    local v27 = p26.NPCs[p25];
    local v28 = v27 == nil and {
        Event = 1,
        Phase = "Start"
    } or v27;

    return v28.Event, v28.Phase;
end;

function u1.ReresolveEventPhase(p29, p30) -- Line: 485
    -- upvalues: u1 (copy)
    local v31, v32 = u1.UpdateEventPhase(p29, p30, 1, "Start", true);

    return v31, v32;
end;

function u1.SetEventPhase(p33, p34, p35, p36) -- Line: 495
    p34.NPCs[p33] = {
        Event = p35,
        Phase = p36
    };
end;

function u1.UpdateEventPhase(p37, p38, p39, p40, p41) -- Line: 500
    -- upvalues: u1 (copy), Quests (copy)
    local v42 = u1.Get(p37).Events[p39];

    if not v42 then
        print("no eventData for npc " .. tostring(p37) .. " event " .. tostring(p39));

        return p39, "Unready";
    end;

    local Type = v42.Type;

    if Type == "Single Quest" then
        local Quest = v42.Quest;

        if Quests:FlaggedComplete(Quest, p38) then
            return u1.UpdateEventPhase(p37, p38, p39 + 1, "Start");
        end;

        if Quests:GetActiveData(Quest, p38) == nil then
            if Quests:CheckRequirements(Quest, p38) then
                return p39, "Start";
            end;

            return p39, "Unready";
        end;

        if Quests:CanComplete(Quest, p38) then
            return p39, "Finish";
        end;

        return p39, "Ongoing";
    end;

    if Type == "Repeat Quest" then
        local _ = v42.Cooldown;
        local PoolState, v43, _ = Quests:GetPoolState(v42.QuestPool, p38);

        if v43 == "Unqualified" then
            return p39, "Unready";
        end;

        if v43 == "Cooldown" then
            return p39, "Cooldown";
        end;

        if v43 == "New" then
            return p39, "Start";
        end;

        if Quests:CanComplete(PoolState, p38) then
            return p39, "Finish";
        end;

        return p39, "Ongoing";
    end;

    if Type == "Dialogue" then
        if p40 == "Start" and not p41 then
            return p39, "Ongoing";
        end;

        return p39 + 1, "Start";
    end;

    if Type == "Options" then
        local StatTools = require(game.ReplicatedStorage.StatTools);

        if v42.FinishReqs and StatTools.CheckReqs(p38, v42.FinishReqs) then
            return u1.UpdateEventPhase(p37, p38, p39 + 1, "Start");
        end;

        if v42.StartReqs and not StatTools.CheckReqs(p38, v42.StartReqs) then
            return p39, "Unready";
        end;

        return p39, "Start";
    end;

    if Type == "Repeat Dialogue" then
        return p39, "Ongoing";
    end;
end;

function u1.GetNextEventPhase(p44, p45) -- Line: 614
    -- upvalues: u3 (ref), u1 (copy)
    if u3 and u3.IsOn(p45) == true then
        local Next = u3.Next;
        local v46 = u1.Get(p44);
        local v47, v48, v49 = pcall(Next, v46, p45);

        if v47 and type(v48) == "number" then
            return v48, v49;
        end;
    end;

    local EventPhase, v50 = u1.GetEventPhase(p44, p45);

    return u1.UpdateEventPhase(p44, p45, EventPhase, v50);
end;

function u1.ResolveEventPhase(p51) -- Line: 626
    -- upvalues: ClientStatCache (copy), u3 (ref), u1 (copy), Events (copy)
    local v52 = ClientStatCache:Get();

    if u3 and u3.IsOn(v52) == true then
        local Next = u3.Next;
        local v53 = u1.Get(p51);
        local v54, v55, v56 = pcall(Next, v53, v52);

        if v54 and type(v55) == "number" then
            return v55, v56;
        end;
    end;

    local EventPhase, v57 = u1.GetEventPhase(p51, v52);
    local v58, v59 = u1.UpdateEventPhase(p51, v52, EventPhase, v57);

    if v58 ~= EventPhase or v59 ~= v57 then
        u1.SetEventPhase(p51, v52, v58, v59);
        Events.ClientCall("UpdatePlayerNPCState", p51, v58, v59);
    end;

    return v58, v59;
end;

function u1.ResolveOverrideEvent(p60, p61) -- Line: 660
    -- upvalues: u1 (copy), ClientStatCache (copy), Quests (copy)
    local v62 = u1.Get(p60);

    if #v62.OverrideEvents <= 0 then
        return nil;
    end;

    local v63 = ClientStatCache:Get();
    local StatTools = require(game.ReplicatedStorage.StatTools);

    for _, v in ipairs(v62.OverrideEvents) do
        if v ~= p61 and not StatTools.CheckReqs(v63, v.FinishReqs) and (v.StartReqs == nil or StatTools.CheckReqs(v63, v.StartReqs)) then
            if v.Type ~= "Single Quest" then
                return v, "Start";
            end;

            local Quest = v.Quest;
            local v64 = Quests:Get(Quest);

            if v64 and not v64.Hidden then
                if not Quests:FlaggedComplete(Quest, v63) then
                    if Quests:GetActiveData(Quest, v63) == nil then
                        if Quests:CheckRequirements(Quest, v63) then
                            return v, "Start";
                        end;
                    elseif Quests:CanComplete(Quest, v63) then
                        return v, "Finish";
                    end;
                end;
            end;
        end;
    end;

    return nil;
end;

function u1.GetAlertType(u65, u66) -- Line: 764
    -- upvalues: u2 (ref), u1 (copy)
    if u2 and u2.TREE_ENABLED then
        local v68, v69, v70 = pcall(function() -- Line: 771
            -- upvalues: u1 (ref), u65 (copy), u66 (copy), u2 (ref)
            local NextEventPhase, v67 = u1.GetNextEventPhase(u65, u66);

            return u2.Alert(u1.Get(u65), u66, NextEventPhase, v67);
        end);

        if v68 and v69 then
            return v70;
        end;
    end;

    local NextEventPhase, v71 = u1.GetNextEventPhase(u65, u66);
    local v72 = u1.Get(u65).Events[NextEventPhase];

    if v71 == "Finish" then
        return "Exclamation";
    end;

    local v73, v74 = u1.ResolveOverrideEvent(u65);

    if v73 and v73.Type == "Single Quest" then
        if v74 == "Start" or v74 == "Finish" then
            return "Exclamation";
        end;

        if v73.Ongoing then
            return nil;
        end;
    end;

    if v72 then
        if v72.Type == "Single Quest" then
            if v71 == "Start" or v71 == "Finish" then
                return "Exclamation";
            end;
        elseif v72.Type == "Repeat Quest" and (v71 == "Start" or v71 == "Finish") then
            return "Exclamation";
        end;

        return nil;
    end;

    print("there is no event for name " .. tostring(u65) .. " event " .. tostring(NextEventPhase), debug.traceback());

    return nil;
end;

function u1.GetOptionActionByTag(p75) -- Line: 826
    -- upvalues: u5 (copy)
    return u5[p75];
end;

function u1.UpdateAlerts(p76) -- Line: 838
    -- upvalues: u4 (copy), findNpcParts (copy), ClientStatCache (copy), u3 (ref), u1 (copy), Events (copy)
    for _, v in pairs(u4) do
        findNpcParts(v);
    end;

    if game:GetService("Players").LocalPlayer == nil then
        return;
    end;

    local v77 = ClientStatCache:Get();

    if p76 and (u3 and u3.IsOn(v77) == true) then
        p76 = false;
    end;

    for i, v in pairs(u4) do
        if p76 then
            local EventPhase, _ = u1.GetEventPhase(i, v77);
            local v78, v79 = u1.ReresolveEventPhase(i, v77);

            if type(v78) ~= "string" and (type(EventPhase) ~= "string" and (EventPhase ~= nil and (v78 ~= nil and v78 < EventPhase))) then
                u1.SetEventPhase(i, v77, v78, v79);
                Events.ClientCall("UpdatePlayerNPCState", i, v78, v79);
            end;
        end;

        if v.Alert ~= nil then
            if u1.GetAlertType(i, v77) == nil then
                v.Alert.ImageTransparency = 1;
            else
                v.Alert.ImageTransparency = 0;
            end;
        end;
    end;
end;

return u1;