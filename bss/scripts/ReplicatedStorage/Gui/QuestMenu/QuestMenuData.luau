-- Decompiled with Potassium's decompiler.

local u1 = {};
local Quests = require(game.ReplicatedStorage.Quests);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local NPCs = require(game.ReplicatedStorage.NPCs);
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
local OsTime = require(game.ReplicatedStorage.OsTime);
u1.AlwaysPinEnabled = true;
u1.Themes = {
    EggHunt = {
        Prefix = "🐣",
        BackgroundColor = Color3.fromRGB(209, 200, 140),
        TitleBarColor = Color3.fromRGB(236, 227, 158)
    },
    EggHuntOld = {
        Prefix = "🐣",
        BackgroundColor = Color3.fromRGB(134, 206, 159),
        TitleBarColor = Color3.fromRGB(144, 239, 173)
    },
    Xmas = {
        TitleBarTransparency = 0,
        BackgroundColor = Color3.fromRGB(208, 47, 29),
        TitleBarColor = Color3.fromRGB(59, 176, 88),
        TextColor = Color3.fromRGB(238, 238, 238),
        TextStroke = Color3.fromRGB(58, 58, 58),
        IconRingColor = Color3.fromRGB(47, 141, 70)
    },
    TheGames = {
        TitleBarTransparency = 0,
        BackgroundColor = Color3.fromRGB(210, 212, 212),
        TitleBarColor = Color3.fromRGB(51, 164, 198),
        TextColor = Color3.fromRGB(238, 238, 238),
        TextStroke = Color3.fromRGB(37, 90, 113)
    }
};

function u1.GetTheme(p2) -- Line: 98
    -- upvalues: u1 (copy)
    if p2 and p2.Theme then
        return u1.Themes[p2.Theme];
    end;

    return nil;
end;

local u3 = {
    BBM = "Bubble Bee Man"
};

function u1.GetNpcKey(p4) -- Line: 117
    -- upvalues: u3 (copy)
    if type(p4) ~= "string" then
        return nil;
    end;

    local string_gsub_ret = string.gsub(p4, "%s+Old$", "");
    local string_gsub_ret2 = string.gsub(string_gsub_ret, "%s+%d+$", "");

    if string_gsub_ret2 == "" then
        return nil;
    end;

    return u3[string_gsub_ret2] or string_gsub_ret2;
end;

function u1.IsDisplayable(p5) -- Line: 132
    -- upvalues: OsTime (copy)
    if not p5 then
        return false;
    end;

    if p5.Hidden then
        return false;
    end;

    return (not p5.Expiration or OsTime() < p5.Expiration) and true or false;
end;

function u1.GetTitle(p6, p7, p8) -- Line: 149
    -- upvalues: u1 (copy)
    local v9 = p6.DisplayName or p7;

    if type(v9) == "function" then
        v9 = v9(p8);
    end;

    local Theme = u1.GetTheme(p6);

    if Theme and Theme.Prefix then
        v9 = Theme.Prefix .. " " .. v9 .. " " .. Theme.Prefix;
    end;

    return v9;
end;

function u1.GetTasks(p10, p11) -- Line: 169
    local Tasks = p10.Tasks;

    if type(Tasks) == "function" then
        Tasks = Tasks(p11);
    end;

    return Tasks;
end;

function u1.GetTaskDescription(p12, p13) -- Line: 183
    -- upvalues: Quests (copy)
    local Description = p12.Description;

    if Description == nil then
        Description = Quests.GetTaskDescription(p13, p12);
    end;

    if type(Description) == "function" then
        Description = Description(p13);
    end;

    return type(Description) ~= "string" and "error" or Description;
end;

function u1.IsComplete(p14) -- Line: 207
    for _, v in ipairs(p14) do
        if v[1] < 1 then
            return false;
        end;
    end;

    return true;
end;

function u1.GetCompleteMessage(p15, p16) -- Line: 222
    -- upvalues: NPCs (copy)
    if p16 then
        local v17 = p15.NPC and NPCs.Get(p15.NPC);

        if v17 then
            return "Complete! Talk to " .. (v17.DisplayName or v17.Name) .. ".";
        end;
    end;

    return "Complete!";
end;

function u1.GetTaskText(p18, p19, p20, p21) -- Line: 240
    -- upvalues: NumberCommas (copy), u1 (copy)
    local math_floor_ret = math.floor(p19[2]);
    local v22 = p19[3];
    local v23 = v22 <= math_floor_ret;

    if not v23 then
        if p18.ProgressDescription then
            p20 = p18.ProgressDescription(math_floor_ret, v22);
        else
            p20 = NumberCommas("" .. math_floor_ret) .. "/" .. NumberCommas("" .. v22);
        end;
    end;

    local TaskDescription = u1.GetTaskDescription(p18, p21);
    local v24;

    if string.len(TaskDescription) < 42 then
        v24 = TaskDescription .. "\n";
    else
        v24 = TaskDescription .. " ";
    end;

    return v24 .. p20, v23;
end;

local u25 = false;
local u26 = {};
local u27 = {};
local u28 = {};
local u29 = nil;
local u30 = false;

local function load(p31) -- Line: 294
    -- upvalues: u25 (ref), u26 (ref), u27 (copy), u28 (copy)
    if u25 then
        return;
    end;

    u25 = true;
    local v32 = p31.Settings and p31.Settings.QuestMenu;

    if type(v32) ~= "table" then
        return;
    end;

    if type(v32.Order) == "table" then
        local v33 = {};

        for _, v in ipairs(v32.Order) do
            if type(v) == "string" and not v33[v] then
                v33[v] = true;
                table.insert(u26, v);
            end;
        end;
    end;

    local function loadSet(p34, p35) -- Line: 315
        if type(p34) ~= "table" then
            return;
        end;

        for _, v in ipairs(p34) do
            if type(v) == "string" then
                p35[v] = true;
            end;
        end;
    end;

    local Min = v32.Min;
    local v36 = u27;

    if type(Min) == "table" then
        for _, v in ipairs(Min) do
            if type(v) == "string" then
                v36[v] = true;
            end;
        end;
    end;

    local Track = v32.Track;
    local v37 = u28;

    if type(Track) ~= "table" then
        return;
    end;

    for _, v in ipairs(Track) do
        if type(v) == "string" then
            v37[v] = true;
        end;
    end;
end;

local function save() -- Line: 330
    -- upvalues: u26 (ref), u27 (copy), u28 (copy), ClientStatCache (copy)
    local function toList(p38) -- Line: 332
        -- upvalues: u26 (ref)
        local v39 = {};

        for _, v in ipairs(u26) do
            if p38[v] and #v39 < 100 then
                table.insert(v39, v);
            end;
        end;

        return v39;
    end;

    local v40 = {
        Order = {},
        Min = toList(u27),
        Track = toList(u28)
    };

    for i = 1, math.min(#u26, 100) do
        v40.Order[i] = u26[i];
        local _ = i;
    end;

    local v41 = ClientStatCache:Get();

    if v41 then
        if not v41.Settings then
            v41.Settings = {};
        end;

        v41.Settings.QuestMenu = v40;
    end;

    if game.ReplicatedStorage.Events:FindFirstChild("PlayerQuestMenuEvent") then
        require(game.ReplicatedStorage.Events).ClientCall("PlayerQuestMenuEvent", v40);
    end;
end;

local function scheduleSave() -- Line: 370
    -- upvalues: u30 (ref), save (copy)
    if u30 then
        return;
    end;

    u30 = true;
    task.delay(1, function() -- Line: 375
        -- upvalues: u30 (ref), save (ref)
        u30 = false;
        save();
    end);
end;

function u1.FileSwitched() -- Line: 383
    -- upvalues: u25 (ref), u26 (ref), u27 (copy), u28 (copy), u29 (ref)
    u25 = false;
    table.clear(u26);
    table.clear(u27);
    table.clear(u28);
    u29 = nil;
end;

function u1.Sync(p42) -- Line: 399
    -- upvalues: ClientStatCache (copy), load (copy), u26 (ref), u1 (copy), Quests (copy), u27 (copy), u28 (copy), u29 (ref), u30 (ref), save (copy)
    local v43 = p42 or ClientStatCache:Get();

    if not v43 then
        return {};
    end;

    load(v43);
    local Active = v43.Quests.Active;
    local v44 = {};

    for _, v in ipairs(Active) do
        v44[v.Name] = true;
    end;

    local v45 = {};

    for _, v in ipairs(u26) do
        v45[v] = true;
    end;

    local u46 = {};
    local u47 = {};

    local function note(p48) -- Line: 436
        -- upvalues: u47 (copy), u46 (copy)
        if not u47[p48] then
            u47[p48] = true;
            table.insert(u46, p48);
        end;
    end;

    local v49 = {};
    local v50 = {};
    local v51 = false;

    for _, v in ipairs(u26) do
        if v44[v] then
            if not u1.IsDisplayable(Quests:Get(v)) then
                v49[v] = true;
            end;
        elseif not u47[v] then
            u47[v] = true;
            table.insert(u46, v);
        end;
    end;

    for i in pairs(u27) do
        if not (v44[i] or u47[i]) then
            u47[i] = true;
            table.insert(u46, i);
        end;
    end;

    for i in pairs(u28) do
        if not (v44[i] or u47[i]) then
            u47[i] = true;
            table.insert(u46, i);
        end;
    end;

    for _, v in ipairs(u46) do
        local v52 = Quests:Get(v);

        if v52 then
            v52 = u1.GetNpcKey(v52.NPC);
        end;

        local v53;

        if v52 then
            v53 = v50[v52];
        else
            v53 = v52;
        end;

        if v52 then
            if v53 then
                if u29 and (u29[v] and not u29[v53]) then
                    v49[v53] = true;
                    v50[v52] = v;
                else
                    v49[v] = true;
                end;
            else
                v50[v52] = v;
            end;
        else
            v49[v] = true;
        end;
    end;

    if next(v49) then
        local v54 = {};

        for _, v in ipairs(u26) do
            if not v49[v] then
                table.insert(v54, v);
            end;
        end;

        u26 = v54;

        for i in pairs(v49) do
            u27[i] = nil;
            u28[i] = nil;
            v45[i] = nil;
        end;

        v51 = true;
    end;

    local v55 = u1.IsAlwaysPin(v43);

    for _, v in ipairs(Active) do
        local Name = v.Name;

        if not v45[Name] then
            local v56 = Quests:Get(Name);

            if u1.IsDisplayable(v56) then
                local NpcKey = u1.GetNpcKey(v56.NPC);
                local v57;

                if NpcKey then
                    v57 = v50[NpcKey];
                else
                    v57 = NpcKey;
                end;

                local v58;

                if v57 then
                    v58 = table.find(u26, v57);
                else
                    v58 = v57;
                end;

                if v57 then
                    v50[NpcKey] = nil;

                    if u27[v57] then
                        u27[Name] = true;
                    end;

                    if u28[v57] then
                        u28[Name] = true;
                    end;

                    u27[v57] = nil;
                    u28[v57] = nil;
                end;

                if v55 then
                    u28[Name] = true;
                end;

                if v58 then
                    u26[v58] = Name;
                else
                    table.insert(u26, 1, Name);
                end;

                v45[Name] = true;
                v51 = true;
            end;
        end;
    end;

    u29 = v44;

    if v51 and not u30 then
        u30 = true;
        task.delay(1, function() -- Line: 375
            -- upvalues: u30 (ref), save (ref)
            u30 = false;
            save();
        end);
    end;

    local v59 = {};

    for _, v in ipairs(u26) do
        if v44[v] then
            table.insert(v59, v);
        end;
    end;

    return v59;
end;

function u1.SetShownOrder(p60) -- Line: 571
    -- upvalues: u26 (ref), u30 (ref), save (copy)
    local v61 = {};

    for _, v in ipairs(p60) do
        v61[v] = true;
    end;

    local v62 = nil;
    local v63 = {};

    for _, v in ipairs(u26) do
        if v61[v] then
            v62 = v;
        else
            table.insert(v63, {
                Name = v,
                Above = v62
            });
        end;
    end;

    local table_clone_ret = table.clone(p60);

    for i = #v63, 1, -1 do
        local v64 = v63[i];
        local v65 = v64.Above and table.find(table_clone_ret, v64.Above);
        table.insert(table_clone_ret, (v65 or 0) + 1, v64.Name);
        local _ = i;
    end;

    u26 = table_clone_ret;

    if u30 then
        return;
    end;

    u30 = true;
    task.delay(1, function() -- Line: 375
        -- upvalues: u30 (ref), save (ref)
        u30 = false;
        save();
    end);
end;

function u1.IsMinimized(p66) -- Line: 608
    -- upvalues: u27 (copy)
    return u27[p66] == true;
end;

function u1.SetMinimized(p67, p68) -- Line: 612
    -- upvalues: u27 (copy), u30 (ref), save (copy)
    local v69 = p68 == true and true or nil;

    if u27[p67] == v69 then
        return;
    end;

    u27[p67] = v69;

    if u30 then
        return;
    end;

    u30 = true;
    task.delay(1, function() -- Line: 375
        -- upvalues: u30 (ref), save (ref)
        u30 = false;
        save();
    end);
end;

function u1.IsTracked(p70) -- Line: 625
    -- upvalues: u28 (copy)
    return u28[p70] == true;
end;

function u1.SetTracked(p71, p72) -- Line: 629
    -- upvalues: u28 (copy), u30 (ref), save (copy)
    local v73 = p72 == true and true or nil;

    if u28[p71] == v73 then
        return;
    end;

    u28[p71] = v73;

    if u30 then
        return;
    end;

    u30 = true;
    task.delay(1, function() -- Line: 375
        -- upvalues: u30 (ref), save (ref)
        u30 = false;
        save();
    end);
end;

function u1.IsAlwaysPin(p74) -- Line: 642
    -- upvalues: u1 (copy), ClientStatCache (copy)
    if not u1.AlwaysPinEnabled then
        return false;
    end;

    local v75 = p74 or ClientStatCache:Get();

    if v75 then
        v75 = v75.Settings;
    end;

    local v76;

    if v75 == nil then
        v76 = false;
    else
        v76 = v75.QuestMenuAlwaysPin == true;
    end;

    return v76;
end;

function u1.SetAlwaysPin(p77) -- Line: 656
    -- upvalues: u1 (copy)
    if not u1.AlwaysPinEnabled then
        return;
    end;

    local v78 = p77 == true;

    if u1.IsAlwaysPin() == v78 then
        return;
    end;

    require(game.ReplicatedStorage.ClientStatTools).SetSetting("QuestMenuAlwaysPin", v78);
end;

return u1;