-- Decompiled with Potassium's decompiler.

local u1 = {
    TREE_ENABLED = true,
    REMINDERS_ENABLED = true,
    FIRST_QUEST_FIRST_ENABLED = true
};
local u2 = {
    Say = { "Hmm..." }
};
local u3 = {
    ["Black Bear"] = true
};

local function hasMet(p4, p5) -- Line: 81
    if type(p4) ~= "table" then
        return true;
    end;

    local NPCTalks = p4.NPCTalks;

    if type(NPCTalks) == "table" and (type(NPCTalks.Met) == "table" and NPCTalks.Met[p5] == true) then
        return true;
    end;

    local v6;

    if type(p4.NPCs) == "table" then
        v6 = p4.NPCs[p5] ~= nil;
    else
        v6 = false;
    end;

    return v6;
end;

local u7 = nil;

local function getWorld(p8) -- Line: 92
    -- upvalues: u7 (ref)
    if p8 then
        return p8;
    end;

    if not u7 then
        u7 = {
            Quests = require(game.ReplicatedStorage.Quests),
            Check = require(game.ReplicatedStorage.StatTools).CheckReqs
        };
    end;

    return u7;
end;

local function questPhase(p9, p10, p11) -- Line: 105
    local Quests = p9.Quests;
    local v12 = Quests:Get(p10);

    if v12 and not (v12.Hidden or Quests:FlaggedComplete(p10, p11)) then
        return Quests:GetActiveData(p10, p11) ~= nil and (Quests:CanComplete(p10, p11) and "Finish" or "Ongoing") or (Quests:CheckRequirements(p10, p11) and "Start" or nil);
    end;

    return nil;
end;

local u13 = {
    Start = "Give",
    Ongoing = "UnderWay",
    Finish = "TurnIn"
};

local function overrideOffer(p14, p15, p16, p17) -- Line: 120
    -- upvalues: questPhase (copy), u13 (copy)
    if p14.Check(p17, p15.FinishReqs) then
        return nil;
    end;

    if p15.StartReqs ~= nil and not p14.Check(p17, p15.StartReqs) then
        return nil;
    end;

    local v18 = {
        Source = "Override",
        Index = p16,
        Event = p15
    };

    if p15.Type ~= "Single Quest" then
        v18.Phase = "Start";
        v18.Kind = p15.Type == "Options" and "Menu" or "Talk";
        v18.Block = p15.Start;
        v18.Options = p15.Options;
        v18.ActionTag = p15.Start and p15.Start.ActionTag or nil;

        return v18;
    end;

    local v19 = questPhase(p14, p15.Quest, p17);

    if not v19 then
        return nil;
    end;

    local v20 = u13[v19];
    local Quest = p15.Quest;
    v18.Phase = v19;
    v18.Kind = v20;
    v18.Quest = Quest;

    if v19 == "Start" then
        local v21 = {
            GiveQuest = p15.Quest
        };
        v18.Block = p15.Start;
        v18.OnComplete = v21;

        return v18;
    end;

    if v19 ~= "Finish" then
        v18.Block = p15.Ongoing;

        return v18;
    end;

    local v22 = {
        CompleteQuest = p15.Quest
    };
    v18.Block = p15.Finish;
    v18.OnComplete = v22;

    return v18;
end;

local function mainOffer(p23, p24, p25) -- Line: 149
    -- upvalues: u2 (copy)
    local v26 = p23.Events[p24];

    if not v26 then
        return nil;
    end;

    local v27 = {
        Source = "Main",
        Index = p24,
        Event = v26,
        Phase = p25
    };
    local Type = v26.Type;

    if Type == "Single Quest" then
        v27.Quest = v26.Quest;

        if p25 == "Unready" then
            local v28 = v26.Unready or u2;
            v27.Kind = "Waiting";
            v27.Block = v28;

            return v27;
        end;

        if p25 == "Start" then
            local Start = v26.Start;
            local v29 = {
                GiveQuest = v26.Quest
            };
            v27.Kind = "Give";
            v27.Block = Start;
            v27.OnComplete = v29;

            return v27;
        end;

        if p25 == "Ongoing" then
            local Ongoing = v26.Ongoing;
            v27.Kind = "UnderWay";
            v27.Block = Ongoing;

            return v27;
        end;

        if p25 ~= "Finish" then
            return nil;
        end;

        local Finish = v26.Finish;
        local v30 = {
            CompleteQuest = v26.Quest
        };
        v27.Kind = "TurnIn";
        v27.Block = Finish;
        v27.OnComplete = v30;

        return v27;
    end;

    if Type ~= "Repeat Quest" then
        if Type ~= "Options" then
            local Ongoing = v26.Ongoing;
            v27.Kind = "Talk";
            v27.Block = Ongoing;

            if v26.Ongoing then
                v27.ActionTag = v26.Ongoing.ActionTag;

                if v26.Ongoing.OnComplete then
                    v27.OnComplete = {
                        Action = v26.Ongoing.OnComplete
                    };
                end;
            end;

            return v27;
        end;

        if p25 == "Unready" then
            local Unready = v26.Unready;
            v27.Kind = "Waiting";
            v27.Block = Unready;

            return v27;
        end;

        if p25 ~= "Start" and (p25 ~= "Ongoing" and p25 ~= "Finish") then
            return nil;
        end;

        local v31 = v26[p25];
        local Options = v26.Options;
        v27.Kind = "Menu";
        v27.Block = v31;
        v27.Options = Options;

        return v27;
    end;

    v27.Pool = v26.QuestPool;

    if p25 == "Unready" then
        local Unready = v26.Unready;
        v27.Kind = "Waiting";
        v27.Block = Unready;

        return v27;
    end;

    if p25 == "Start" then
        local Start = v26.Start;
        local v32 = {
            GiveQuestFromPool = v26.QuestPool
        };
        v27.Kind = "Give";
        v27.Block = Start;
        v27.OnComplete = v32;

        return v27;
    end;

    if p25 == "Ongoing" then
        local Ongoing = v26.Ongoing;
        v27.Kind = "UnderWay";
        v27.Block = Ongoing;

        return v27;
    end;

    if p25 == "Cooldown" then
        local Cooldown = v26.Cooldown;
        v27.Kind = "Waiting";
        v27.Block = Cooldown;

        return v27;
    end;

    if p25 ~= "Finish" then
        return nil;
    end;

    local Finish = v26.Finish;
    local v33 = {
        CompleteQuestFromPool = v26.QuestPool
    };
    v27.Kind = "TurnIn";
    v27.Block = Finish;
    v27.OnComplete = v33;

    return v27;
end;

function u1.Offers(p34, p35, p36, p37, p38) -- Line: 227
    -- upvalues: getWorld (copy), mainOffer (copy), overrideOffer (copy)
    local v39 = getWorld(p38);
    local v40 = {
        Main = mainOffer(p34, p36, p37),
        Overrides = {}
    };

    for i, v in ipairs(p34.OverrideEvents) do
        local v41 = overrideOffer(v39, v, i, p35);

        if v41 then
            table.insert(v40.Overrides, v41);
        end;
    end;

    return v40;
end;

function u1.Pick(p42, p43, p44, p45, p46, p47) -- Line: 249
    -- upvalues: u1 (copy), u3 (copy)
    local v48 = u1.Offers(p42, p43, p44, p45, p47);
    local Main = v48.Main;
    local v49;

    if u1.FIRST_QUEST_FIRST_ENABLED == true and (u3[p42.Name] == true and (Main ~= nil and (Main.Index == 1 and (Main.Kind == "Give" and (Main.Block ~= nil and Main.Block.Say ~= nil))))) then
        local Name = p42.Name;
        local v50;

        if type(p43) == "table" then
            local NPCTalks = p43.NPCTalks;

            if type(NPCTalks) == "table" and (type(NPCTalks.Met) == "table" and NPCTalks.Met[Name] == true) then
                v50 = true;
            elseif type(p43.NPCs) == "table" then
                v50 = p43.NPCs[Name] ~= nil;
            else
                v50 = false;
            end;
        else
            v50 = true;
        end;

        v49 = not v50;
    else
        v49 = false;
    end;

    local v51 = {};
    local v52 = {};

    for _, v in ipairs(v48.Overrides) do
        if not (v49 or p46 and p46[v.Event]) then
            if v.Kind == "UnderWay" then
                table.insert(v52, v);
            else
                table.insert(v51, v);
            end;
        end;
    end;

    local v53 = v51[1];
    local v54 = nil;
    local v55 = nil;
    local v56 = nil;

    if v53 and v53.Event.Type == "Dialogue" then
        Main = v53;
        v55 = 1;
    elseif Main and Main.Kind == "TurnIn" then
        v55 = 2;
    else
        for _, v in ipairs(v51) do
            if v.Kind == "TurnIn" then
                v54 = v;
                v55 = 2;
                break;
            end;
        end;

        if v54 or not v53 then
            v53 = v54;
        else
            v55 = 3;
        end;

        if v53 or not Main then
            Main = v53;
        else
            v55 = 4;

            if u1.REMINDERS_ENABLED and Main.Event.Type == "Repeat Dialogue" then
                for _, v in ipairs(v52) do
                    if v.Block and v.Block.Say then
                        Main = v;
                        v56 = true;
                        break;
                    end;
                end;
            end;
        end;
    end;

    if not Main then
        return nil, "nothing to pick: the main line has no event " .. tostring(p44) .. " (phase " .. tostring(p45) .. ") and no override event is on";
    end;

    if not (Main.Block and Main.Block.Say) then
        return nil, "no lines are written for " .. Main.Source .. " event " .. tostring(Main.Index) .. ", phase " .. tostring(Main.Phase);
    end;

    local v57 = {
        Say = Main.Block.Say,
        OnComplete = Main.OnComplete,
        Options = Main.Options,
        ActionTag = Main.ActionTag
    };
    local v58;

    if Main.Source == "Override" then
        v58 = Main.Event or nil;
    else
        v58 = nil;
    end;

    v57.OverrideEvent = v58;
    v57.Offer = Main;
    v57.Rule = v49 and Main and 0 or v55;
    v57.Reminder = v56;

    return v57;
end;

function u1.Alert(p59, p60, p61, p62, p63) -- Line: 326
    -- upvalues: u1 (copy)
    local v64 = u1.Offers(p59, p60, p61, p62, p63);
    local Main = v64.Main;

    if Main and (Main.Kind == "TurnIn" or Main.Kind == "Give") then
        return true, "Exclamation";
    end;

    for _, v in ipairs(v64.Overrides) do
        if v.Kind == "TurnIn" or v.Kind == "Give" then
            return true, "Exclamation";
        end;
    end;

    if Main then
        return true, nil;
    end;

    return false, nil;
end;

function u1.Explain(p65, p66, p67, p68, p69, p70) -- Line: 344
    -- upvalues: u1 (copy)
    local function describe(p71) -- Line: 345
        local v72 = tostring(p71.Event.Type);

        if p71.Quest then
            v72 = v72 .. " \"" .. tostring(p71.Quest) .. "\"";
        end;

        if p71.Pool then
            v72 = v72 .. " from the pool \"" .. tostring(p71.Pool) .. "\"";
        end;

        return v72 .. ", " .. tostring(p71.Phase) .. " (" .. tostring(p71.Kind) .. ")";
    end;

    local v73 = { tostring(p65.Name) .. ":" };
    local v74 = u1.Offers(p65, p66, p67, p68, p70);

    if v74.Main then
        local v75 = "  main line, event " .. tostring(p67) .. " of " .. #p65.Events .. ": " .. describe(v74.Main);
        table.insert(v73, v75);
    else
        local v76 = "  main line: no event " .. tostring(p67) .. " (it has " .. #p65.Events .. ")";
        table.insert(v73, v76);
    end;

    for _, v in ipairs(v74.Overrides) do
        local v77 = p69 and p69[v.Event] and "   (stepped past)" or "";
        local v78 = "  override event " .. v.Index .. " of " .. #p65.OverrideEvents .. ": " .. describe(v) .. v77;
        table.insert(v73, v78);
    end;

    if #v74.Overrides == 0 then
        table.insert(v73, "  no override event is on (it has " .. #p65.OverrideEvents .. ")");
    end;

    local v79, v80 = u1.Pick(p65, p66, p67, p68, p69, p70);

    if v79 then
        local v81 = v79.Offer.Source == "Main" and "the main line" or "override event " .. v79.Offer.Index;
        local v82 = describe(v79.Offer);
        table.insert(v73, "  PICKED: " .. v81 .. ": " .. v82 .. ", by rule " .. v79.Rule .. (v79.Reminder and " (its Ongoing lines, in place of the end chatter)" or ""));
    else
        local v83 = "  PICKED: nothing (" .. tostring(v80) .. ")";
        table.insert(v73, v83);
    end;

    local v84, v85 = u1.Alert(p65, p66, p67, p68, p70);
    table.insert(v73, "  the \"!\": " .. (v84 and (v85 and "shown" or "not shown") or "cannot tell"));

    return table.concat(v73, "\n");
end;

return u1;