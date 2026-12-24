-- Decompiled with Potassium's decompiler.

local u1 = {
    WALK_ENABLED = true,
    FILE_VERSION = 36,
    RULE = 1,
    KEEP_PASSED_ENABLED = true,
    PASS_BEFORE_COMPLETED_ENABLED = false
};
local u2 = nil;

local function getWorld(p3) -- Line: 85
    -- upvalues: u2 (ref)
    if p3 then
        return p3;
    end;

    if not u2 then
        local Quests = require(game.ReplicatedStorage.Quests);
        local StatTools = require(game.ReplicatedStorage.StatTools);
        local u4 = nil;
        pcall(function() -- Line: 91
            -- upvalues: u4 (ref)
            u4 = require(game.ReplicatedStorage.NPCEventIds);
        end);
        u2 = {
            Quests = Quests,
            Check = StatTools.CheckReqs,
            Ids = u4
        };
    end;

    return u2;
end;

local function deepCopy(p5) -- Line: 97
    -- upvalues: deepCopy (copy)
    if type(p5) ~= "table" then
        return p5;
    end;

    local v6 = {};

    for i, v in pairs(p5) do
        v6[i] = deepCopy(v);
    end;

    return v6;
end;

local u7 = {
    ["Single Quest"] = "Q",
    ["Repeat Quest"] = "P",
    Dialogue = "T",
    Options = "O"
};

local function kindOf(p8) -- Line: 109
    -- upvalues: u7 (copy)
    return u7[p8.Type] or "R";
end;

local function nameOf(p9, p10) -- Line: 114
    if type(p9.Id) == "string" and p9.Id ~= "" then
        return "=" .. p9.Id;
    end;

    if p10 == "Q" then
        if type(p9.Quest) == "string" then
            return p9.Quest;
        end;

        return nil;
    end;

    if p10 == "P" then
        if type(p9.QuestPool) == "string" then
            return p9.QuestPool;
        end;

        return nil;
    end;

    if type(p9.Start) == "table" and type(p9.Start.ActionTag) == "string" then
        return p9.Start.ActionTag;
    end;

    if type(p9.Ongoing) == "table" and type(p9.Ongoing.ActionTag) == "string" then
        return p9.Ongoing.ActionTag;
    end;

    if type(p9.Options) == "table" then
        for _, v in ipairs(p9.Options) do
            if type(v) == "table" and type(v.ActionTag) == "string" then
                return v.ActionTag;
            end;
        end;
    end;

    return nil;
end;

local function firstLine(p11) -- Line: 134
    for _, v in ipairs({ "Ongoing", "Start" }) do
        local v12 = p11[v];

        if type(v12) == "table" and (type(v12.Say) == "table" and type(v12.Say[1]) == "string") then
            return v12.Say[1];
        end;
    end;

    return "";
end;

u1.FirstLine = firstLine;
local u13 = setmetatable({}, {
    __mode = "k"
});

local function bind(p14, p15) -- Line: 147
    -- upvalues: u13 (copy), u7 (copy), nameOf (copy), firstLine (copy)
    local v16 = u13[p14];

    if v16 and v16.Ids == p15.Ids then
        return v16;
    end;

    local v17 = {
        Ids = p15.Ids,
        ByEvent = {},
        ById = {},
        List = {},
        Doubles = {},
        Unregistered = {}
    };
    local v18 = type(p15.Ids) == "table" and type(p15.Ids.Numbers) == "table" and (p15.Ids.Numbers or {}) or {};

    for _, v in ipairs({
        { "M", p14.Events },
        { "O", p14.OverrideEvents }
    }) do
        local v19 = v;
        local v20 = {};
        local v21 = {};

        for i, v2 in ipairs(v[2] or {}) do
            local v22 = u7[v2.Type] or "R";
            local v23 = tostring(p14.Name) .. "|" .. v19[1] .. "|" .. v22;
            local v24 = nameOf(v2, v22);
            local v25 = false;
            local v26 = nil;
            local v27, v28, v29;

            if v24 then
                v27 = v2;
                v28 = i;
                v29 = nil;
            else
                v29 = firstLine(v2);
                local v30 = v18[v23];

                if type(v30) == "table" then
                    v20[v23] = v20[v23] or {};
                    v27 = v2;
                    v28 = i;

                    for i2, v3 in ipairs(v30) do
                        if type(v3) == "table" and (not v20[v23][i2] and v3.Text == v29) then
                            v26 = v3.N;
                            v20[v23][i2] = true;
                            break;
                        end;
                    end;
                else
                    v27 = v2;
                    v28 = i;
                end;

                if not v26 then
                    local v31 = type(v30) == "table" and (tonumber(v30.Last) or 0) or 0;
                    v21[v23] = (v21[v23] or 0) + 1;
                    v26 = v31 + v21[v23];
                    v25 = true;
                end;

                v24 = "#" .. tostring(v26);
            end;

            local v32 = v23 .. "|" .. v24;

            if v17.ById[v32] then
                table.insert(v17.Doubles, v32);
                local v33 = 2;

                while v17.ById[v32 .. "~" .. v33] do
                    v33 = v33 + 1;
                end;

                v32 = v32 .. "~" .. v33;
            end;

            local v34 = {
                Id = v32,
                Event = v27,
                List = v19[1],
                Index = v28,
                Kind = v22,
                Group = v23,
                Number = v26,
                Text = v29,
                Unregistered = v25
            };
            v17.ByEvent[v27] = v34;
            v17.ById[v32] = v34;
            table.insert(v17.List, v34);

            if v25 then
                table.insert(v17.Unregistered, v32);
            end;
        end;
    end;

    u13[p14] = v17;

    return v17;
end;

function u1.IdOf(p35, p36, p37) -- Line: 208
    -- upvalues: bind (copy), getWorld (copy)
    local v38 = bind(p35, (getWorld(p37))).ByEvent[p36];

    return v38 and v38.Id or nil;
end;

function u1.EventOf(p39, p40, p41) -- Line: 214
    -- upvalues: bind (copy), getWorld (copy)
    return bind(p39, (getWorld(p41))).ById[p40];
end;

function u1.Pool(p42, p43) -- Line: 225
    -- upvalues: getWorld (copy), bind (copy)
    local v44 = getWorld(p43);
    local v45 = {
        Count = 0,
        List = {},
        Ids = {},
        Overlaps = {},
        Doubles = {},
        Unregistered = {},
        Orphans = {}
    };
    local v46 = {};

    for _, v in ipairs(p42) do
        local v47 = bind(v, v44);

        for _, v2 in ipairs(v47.List) do
            v45.Count = v45.Count + 1;

            if v45.Ids[v2.Id] then
                table.insert(v45.Overlaps, v2.Id);
            end;

            v45.Ids[v2.Id] = v2;
            table.insert(v45.List, v2);
            v46[v2.Group] = true;
        end;

        for _, v2 in ipairs(v47.Doubles) do
            table.insert(v45.Doubles, v2);
        end;

        for _, v2 in ipairs(v47.Unregistered) do
            table.insert(v45.Unregistered, v2);
        end;
    end;

    local v48 = type(v44.Ids) == "table" and type(v44.Ids.Numbers) == "table" and (v44.Ids.Numbers or {}) or {};

    for i, v in pairs(v48) do
        if type(v) == "table" then
            local v49 = i;

            for _, v2 in ipairs(v) do
                local v50 = tostring(v49);
                local v51 = type(v2) == "table" and (v2.N or "?") or "?";
                local v52 = v50 .. "|#" .. tostring(v51);

                if not v45.Ids[v52] then
                    table.insert(v45.Orphans, v52);
                end;
            end;
        end;
    end;

    return v45;
end;

function u1.HasFacts(p53) -- Line: 257
    if type(p53) ~= "table" then
        return false;
    end;

    local NPCTalks = p53.NPCTalks;
    local v54;

    if type(NPCTalks) == "table" and type(NPCTalks.Met) == "table" then
        v54 = type(NPCTalks.Seen) == "table";
    else
        v54 = false;
    end;

    return v54;
end;

function u1.IsOn(p55) -- Line: 264
    -- upvalues: u1 (copy)
    local v56;

    if u1.WALK_ENABLED == true then
        v56 = u1.HasFacts(p55);
    else
        v56 = false;
    end;

    return v56;
end;

function u1.HasMet(p57, p58) -- Line: 270
    -- upvalues: u1 (copy)
    if u1.IsOn(p57) then
        return p57.NPCTalks.Met[p58] == true;
    end;

    return nil;
end;

function u1.Next(p59, p60, p61) -- Line: 284
    -- upvalues: getWorld (copy), u1 (copy), bind (copy)
    local v62 = getWorld(p61);
    local Quests = v62.Quests;
    local NPCTalks = p60.NPCTalks;
    local v63;

    if type(NPCTalks) == "table" and type(NPCTalks.Seen) == "table" then
        v63 = NPCTalks.Seen or nil;
    else
        v63 = nil;
    end;

    local v64;

    if u1.KEEP_PASSED_ENABLED == true and (type(NPCTalks) == "table" and type(NPCTalks.Passed) == "table") then
        v64 = NPCTalks.Passed or nil;
    else
        v64 = nil;
    end;

    local Events = p59.Events;
    local v65 = #Events;
    local v66 = nil;

    for i = 1, v65 do
        local v67 = Events[i];
        local Type = v67.Type;
        local v68;

        if Type == "Single Quest" then
            local Quest = v67.Quest;

            if Quests:FlaggedComplete(Quest, p60) then
                v68 = i;
            else
                local v69 = Quests:GetActiveData(Quest, p60) ~= nil;
                local v70;

                if v64 and not v69 then
                    v66 = v66 or bind(p59, v62);
                    local v71 = v66.ByEvent[v67];

                    if v71 == nil then
                        v70 = false;
                    else
                        v70 = v64[v71.Id] == true;
                    end;
                else
                    v70 = false;
                end;

                if not v70 then
                    if v69 then
                        if Quests:CanComplete(Quest, p60) then
                            return i, "Finish";
                        end;

                        return i, "Ongoing";
                    end;

                    if Quests:CheckRequirements(Quest, p60) then
                        return i, "Start";
                    end;

                    return i, "Unready";
                end;

                v68 = i;
            end;
        else
            if Type == "Repeat Quest" then
                local PoolState, v72 = Quests:GetPoolState(v67.QuestPool, p60);

                if v72 == "Unqualified" then
                    return i, "Unready";
                end;

                if v72 == "Cooldown" then
                    return i, "Cooldown";
                end;

                if v72 == "New" then
                    return i, "Start";
                end;

                if Quests:CanComplete(PoolState, p60) then
                    return i, "Finish";
                end;

                return i, "Ongoing";
            end;

            if Type == "Dialogue" then
                v66 = v66 or bind(p59, v62);
                local v73 = v66.ByEvent[v67];

                if not (v63 and (v73 and v63[v73.Id] == true)) then
                    return i, "Ongoing";
                end;

                v68 = i;
            else
                if Type ~= "Options" then
                    return i, "Ongoing";
                end;

                local v74;

                if v67.FinishReqs then
                    v74 = v62.Check(p60, v67.FinishReqs) == true;
                else
                    v74 = false;
                end;

                if not v74 then
                    if v67.StartReqs and not v62.Check(p60, v67.StartReqs) then
                        return i, "Unready";
                    end;

                    return i, "Start";
                end;

                v68 = i;
            end;
        end;
    end;

    if v65 == 0 then
        return nil, nil;
    end;

    return v65, "Unready", true;
end;

function u1.Place(p75, p76, p77) -- Line: 355
    -- upvalues: u1 (copy)
    local v78, v79, v80 = u1.Next(p75, p76, p77);

    return v78, v78 and (not v80 and p75.Events[v78].Type == "Dialogue") and "Start" or v79;
end;

function u1.Presentable(p81, p82, p83, p84, p85) -- Line: 367
    -- upvalues: getWorld (copy), bind (copy), u1 (copy)
    local v86 = getWorld(p85);
    local v87 = bind(p81, v86).ById[p83];

    if not v87 then
        return false, "this NPC has no event with the ID " .. tostring(p83);
    end;

    if v87.List == "M" then
        local v88, v89 = u1.Next(p81, p82, v86);

        if v88 ~= v87.Index then
            return false, "the main line is at event " .. tostring(v88) .. ", not at event " .. tostring(v87.Index);
        end;

        if p84 == v89 then
            return true;
        end;

        return false, "event " .. tostring(v88) .. " is at " .. tostring(v89) .. ", not at " .. tostring(p84);
    end;

    local Quests = v86.Quests;
    local Event = v87.Event;

    if v86.Check(p82, Event.FinishReqs) then
        return false, "that override event is over";
    end;

    if Event.StartReqs ~= nil and not v86.Check(p82, Event.StartReqs) then
        return false, "that override event has not started";
    end;

    if Event.Type == "Single Quest" then
        local v90 = Quests:Get(Event.Quest);

        if not v90 or (v90.Hidden or Quests:FlaggedComplete(Event.Quest, p82)) then
            return false, "that override quest is finished or gone";
        end;

        if Quests:GetActiveData(Event.Quest, p82) == nil and not Quests:CheckRequirements(Event.Quest, p82) then
            return false, "that override quest cannot be taken yet";
        end;
    end;

    return true;
end;

function u1.Finish(p91, p92, p93, p94, p95) -- Line: 408
    -- upvalues: getWorld (copy), u1 (copy), bind (copy)
    local v96 = getWorld(p95);

    if not u1.HasFacts(p92) then
        return false, "this file has no NPCTalks";
    end;

    local v97, v98 = u1.Presentable(p91, p92, p93, p94, v96);

    if not v97 then
        return false, v98;
    end;

    local NPCTalks = p92.NPCTalks;
    NPCTalks.Met[p91.Name] = true;
    local v99 = bind(p91, v96).ById[p93];

    if v99.List == "M" and v99.Kind == "T" then
        NPCTalks.Seen[p93] = true;
    end;

    if type(p92.NPCs) == "table" then
        local v100, v101 = u1.Place(p91, p92, v96);

        if v100 then
            p92.NPCs[p91.Name] = {
                Event = v100,
                Phase = v101
            };
        end;
    end;

    return true;
end;

function u1.PortFile(p102, p103, p104) -- Line: 440
    -- upvalues: getWorld (copy), u1 (copy), deepCopy (copy)
    local v105 = getWorld(p104);

    if type(p102) ~= "table" then
        return "left alone: there is no file";
    end;

    if (tonumber(p102.Version) or 0) < u1.FILE_VERSION then
        return "left alone: the file is below version " .. tostring(u1.FILE_VERSION);
    end;

    local v106;

    if type(p102.NPCs) == "table" then
        v106 = p102.NPCs or nil;
    else
        v106 = nil;
    end;

    local NPCTalks = p102.NPCTalks;
    local v107;

    if type(NPCTalks) == "table" then
        v107 = false;
    else
        NPCTalks = {
            Rule = u1.RULE,
            Met = {},
            Seen = {}
        };

        if v106 then
            if type(p102.ServerSide) == "table" and p102.ServerSide.LegacyNPCs == nil then
                p102.ServerSide.LegacyNPCs = deepCopy(v106);
            end;

            for i in pairs(v106) do
                if type(i) == "string" then
                    NPCTalks.Met[i] = true;
                end;
            end;
        end;

        p102.NPCTalks = NPCTalks;
        v107 = true;
    end;

    if type(NPCTalks.Met) ~= "table" then
        NPCTalks.Met = {};
    end;

    if type(NPCTalks.Seen) ~= "table" then
        NPCTalks.Seen = {};
    end;

    if NPCTalks.Rule == nil then
        NPCTalks.Rule = u1.RULE;
    end;

    if v106 and not v107 then
        for i in pairs(v106) do
            if type(i) == "string" and NPCTalks.Met[i] ~= true then
                NPCTalks.Met[i] = true;
            end;
        end;
    end;

    local v108 = 0;
    local v109 = 0;

    if u1.KEEP_PASSED_ENABLED == true and type(NPCTalks.Passed) ~= "table" then
        NPCTalks.Passed = {};
        local Quests = v105.Quests;
        local v110;

        if type(p102.ServerSide) == "table" and type(p102.ServerSide.LegacyNPCs) == "table" then
            v110 = p102.ServerSide.LegacyNPCs;
        else
            v110 = v106;
        end;

        local v111 = {};

        if type(v110) == "table" then
            for i in pairs(v110) do
                if type(i) == "string" then
                    v111[i] = true;
                end;
            end;
        end;

        if v106 then
            for i in pairs(v106) do
                if type(i) == "string" then
                    v111[i] = true;
                end;
            end;
        end;

        for i in pairs(v111) do
            local v112 = p103(i);

            if type(v112) == "table" and type(v112.Events) == "table" then
                local v113 = #v112.Events;
                local v114 = 0;
                local v115;

                if type(v110) == "table" then
                    v115 = v110[i] or nil;
                else
                    v115 = nil;
                end;

                if type(v115) == "table" and (type(v115.Event) == "number" and v115.Event <= v113) then
                    v114 = v115.Event - 1;
                end;

                local v116 = 0;

                if u1.PASS_BEFORE_COMPLETED_ENABLED == true then
                    for i2 = v113, 1, -1 do
                        local v117 = v112.Events[i2];

                        if type(v117) == "table" and (v117.Type == "Single Quest" and (type(v117.Quest) == "string" and Quests:FlaggedComplete(v117.Quest, p102))) then
                            v116 = i2;
                            break;
                        end;

                        local _ = i2;
                    end;

                    if v114 < v116 - 1 then
                        v114 = v116 - 1;
                    end;
                end;

                for i2 = 1, math.min(v114, v113) do
                    local v118 = v112.Events[i2];
                    local v119;

                    if type(v118) == "table" then
                        if v118.Type == "Single Quest" and type(v118.Quest) == "string" then
                            if Quests:FlaggedComplete(v118.Quest, p102) or Quests:GetActiveData(v118.Quest, p102) ~= nil then
                                v119 = i2;
                            else
                                local v120 = u1.IdOf(v112, v118, v105);

                                if v120 and NPCTalks.Passed[v120] ~= true then
                                    NPCTalks.Passed[v120] = true;
                                    v109 = v109 + 1;
                                    v119 = i2;
                                else
                                    v119 = i2;
                                end;
                            end;
                        elseif v118.Type == "Dialogue" and i2 < v116 then
                            local v121 = u1.IdOf(v112, v118, v105);

                            if v121 and NPCTalks.Seen[v121] ~= true then
                                NPCTalks.Seen[v121] = true;
                                v108 = v108 + 1;
                                v119 = i2;
                            else
                                v119 = i2;
                            end;
                        else
                            v119 = i2;
                        end;
                    else
                        v119 = i2;
                    end;
                end;
            end;
        end;
    end;

    local v122 = 0;
    local v123 = 0;

    if v106 then
        local v124 = {};

        for i in pairs(v106) do
            if type(i) == "string" then
                v124[i] = true;
            end;
        end;

        for i in pairs(NPCTalks.Met) do
            if type(i) == "string" then
                v124[i] = true;
            end;
        end;

        for i in pairs(v124) do
            local v125 = p103(i);

            if type(v125) == "table" and type(v125.Events) == "table" then
                local v126 = v106[i];
                local v127;

                if type(v126) == "table" and type(v126.Event) == "number" then
                    v127 = i;

                    for i2, v in ipairs(v125.Events) do
                        if v.Type == "Dialogue" and (i2 < v126.Event or v126.Event == i2 and v126.Phase == "Ongoing") then
                            local v128 = u1.IdOf(v125, v, v105);

                            if v128 and NPCTalks.Seen[v128] ~= true then
                                NPCTalks.Seen[v128] = true;
                                v108 = v108 + 1;
                            end;
                        end;
                    end;
                else
                    v127 = i;
                end;

                local v129, v130, v131 = pcall(u1.Place, v125, p102, v105);

                if v129 and v130 then
                    v106[v127] = {
                        Event = v130,
                        Phase = v131
                    };
                    v122 = v122 + 1;
                else
                    v123 = v123 + 1;
                end;
            end;
        end;
    end;

    return ("%s. %d talks marked seen from the old numbers, %d quests kept as passed, %d NPCs walked, %d could not be walked."):format(v107 and "NPCTalks was made" or "NPCTalks was already there", v108, v109, v122, v123);
end;

function u1.Explain(p132, p133, p134) -- Line: 616
    -- upvalues: getWorld (copy), u1 (copy), bind (copy)
    local v135 = getWorld(p134);
    local v136 = {};
    local v137, v138, v139 = u1.Next(p132, p133, v135);
    local v140 = tostring(p132.Name);
    local v141 = tostring(v137);
    local v142 = #p132.Events;
    local v143 = tostring(v138);
    table.insert(v136, ("%s: the walk stops at event %s of %d, phase %s%s."):format(v140, v141, v142, v143, v139 and " (the list has run out)" or ""));
    local v144 = bind(p132, v135);

    if v137 then
        local v145 = v144.ByEvent[p132.Events[v137]];
        local v146 = tostring(p132.Events[v137].Type);

        if v145 then
            v145 = v145.Id;
        end;

        local v147 = "  that event: " .. v146 .. "  ID " .. tostring(v145);
        table.insert(v136, v147);
    end;

    if u1.HasFacts(p133) then
        table.insert(v136, "  the file says the player has " .. (p133.NPCTalks.Met[p132.Name] == true and "" or "NOT ") .. "talked to this NPC.");

        for _, v in ipairs(v144.List) do
            if v.List == "M" and v.Kind == "T" then
                table.insert(v136, "  one-time talk " .. v.Id .. ": " .. (p133.NPCTalks.Seen[v.Id] == true and "seen" or "not seen"));
            end;
        end;

        local Passed = p133.NPCTalks.Passed;

        if type(Passed) == "table" then
            for _, v in ipairs(v144.List) do
                if v.List == "M" and (v.Kind == "Q" and Passed[v.Id] == true) then
                    table.insert(v136, "  quest " .. v.Id .. ": kept as PASSED (the player was already past it when the file was brought over; the file does not list it as completed)");
                end;
            end;
        end;
    else
        table.insert(v136, "  the file has no NPCTalks (it is below version 36, or the switch has never been on for it).");
    end;

    local v148;

    if type(p133.NPCs) == "table" then
        v148 = p133.NPCs[p132.Name] or nil;
    else
        v148 = nil;
    end;

    local v149 = type(v148) == "table" and (tostring(v148.Event) .. ", " .. tostring(v148.Phase) or "none") or "none";
    table.insert(v136, "  the old number in the file: " .. v149);

    return table.concat(v136, "\n");
end;

return u1;