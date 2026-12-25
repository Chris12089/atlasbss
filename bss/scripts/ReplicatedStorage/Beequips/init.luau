-- Decompiled with Potassium's decompiler.

local u1 = {
    MAX_PER_BEE = 1,
    STORAGE_ARRAY_NAMES = { "Storage", "Inbox", "Permanents" },
    INBOX_MAX_DUR = 172800,
    INBOX_CAPACITY = 25,
    PERMANENT_CAPACITY = 1000,
    CASE_SIZE_START = 0,
    CASE_SIZE_MAX = 25,
    STORAGE_SIZE_START = 10,
    STORAGE_SIZE_MAX = 100
};

function u1.BeeFileHasSpace(p2) -- Line: 28
    -- upvalues: u1 (copy)
    return p2.Equips == nil and true or #p2.Equips < u1.MAX_PER_BEE;
end;

function u1.BeeFileCanEquip(p3, p4) -- Line: 32
    -- upvalues: u1 (copy)
    local v5 = u1.BeeFileHasSpace(p3) and p4:BeeFileMeetsReqs(p3);

    return v5;
end;

function u1.ResolveBeeFileStatMods(p6) -- Line: 43
    local v7 = {};
    local Equips = p6.Equips;
    local ComboMods = p6.ComboMods;

    if not (Equips or ComboMods) then
        p6.BeequipMods = v7;

        return v7;
    end;

    local BeeStatMods = require(game.ReplicatedStorage.BeeStats.BeeStatMods);
    BeeStatMods.GetTypes();

    for _, v in ipairs(Equips or {}) do
        local v8 = v:GenerateModifiers();

        if v8 then
            for _, v2 in ipairs(v8) do
                local Tags = BeeStatMods.GetTags(v2.Stat, v2.Params);

                if Tags then
                    local v9 = v2;

                    for _, v3 in ipairs(Tags) do
                        local v10 = BeeStatMods.TagToStatMod(v3);

                        if v10 then
                            local v11 = v7[v3] or v10.Base;
                            local Op = v10.Op;

                            if Op == "Add" then
                                v11 = v11 + v9.Value;
                            elseif Op == "Mul" then
                                v11 = v11 + (v9.Value - 1);
                            elseif Op == "Set" then
                                v11 = v9.Value;
                            end;

                            v7[v3] = v11;
                        end;
                    end;
                end;
            end;
        end;
    end;

    if ComboMods then
        for _, v in ipairs(ComboMods) do
            local Tags = BeeStatMods.GetTags(v.Stat, v.Params);

            if Tags then
                local v12 = v;

                for _, v2 in ipairs(Tags) do
                    local v13 = BeeStatMods.TagToStatMod(v2);

                    if v13 then
                        local v14 = v7[v2] or v13.Base;
                        local Op = v13.Op;

                        if Op == "Add" then
                            v14 = v14 + v12.Value;
                        elseif Op == "Mul" then
                            v14 = v14 + (v12.Value - 1);
                        elseif Op == "Set" then
                            v14 = v12.Value;
                        end;

                        v7[v2] = v14;
                    end;
                end;
            end;
        end;
    end;

    p6.BeequipMods = v7;

    return v7;
end;

function u1.CreatePlayerBeequipsFile() -- Line: 165
    -- upvalues: u1 (copy)
    return {
        CaseType = "Basic",
        Case = {},
        CaseSize = u1.CASE_SIZE_START,
        Storage = {},
        StorageSize = u1.STORAGE_SIZE_START,
        Inbox = {},
        Permanents = {}
    };
end;

function u1.PlayerStatsToMaxCaseSize(p15) -- Line: 208
    -- upvalues: u1 (copy)
    local _ = p15.Beequips;

    return math.min(p15.Beequips.CaseSize or 0, u1.CASE_SIZE_MAX);
end;

function u1.PlayerStatsCullEmptyCaseEntries(p16) -- Line: 232
    -- upvalues: u1 (copy)
    local Case = p16.Beequips.Case;

    if #Case <= 0 then
        return;
    end;

    local BeequipCaseEntry = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);
    local v17 = u1.PlayerStatsToMaxCaseSize(p16);
    local v18 = {};

    for i, v in ipairs(Case) do
        if v17 < i then
            break;
        end;

        if v ~= nil then
            local v19 = BeequipCaseEntry.FromData(v);

            if v19:FetchBeequip(p16) then
                table.insert(v18, v19);
            end;
        end;
    end;

    p16.Beequips.Case = v18;
end;

function u1.PlayerStatsToEmptyCaseEntry(p20) -- Line: 262
    -- upvalues: u1 (copy)
    u1.PlayerStatsCullEmptyCaseEntries(p20);
    local Case = p20.Beequips.Case;
    local v21 = #Case;

    if u1.PlayerStatsToMaxCaseSize(p20) <= v21 then
        return nil, nil;
    end;

    local v22 = require(script.BeequipCaseEntry).new();
    table.insert(Case, v22);

    return v22, v21 + 1;
end;

function u1.GiveBeequipToPlayerStats(p23, p24) -- Line: 304
    -- upvalues: u1 (copy)
    local v25, _, _ = p24:LocationInPlayerStats(p23);

    if v25 then
        return false, "You already have this Beequip";
    end;

    local TypeDef = p24:GetTypeDef();

    if TypeDef.Unique and u1.PlayerHasBeequipOfType(p23, TypeDef.Name) then
        return false, "You may only have 1 Beequip of this type at a time";
    end;

    if u1.AddBeequipToPlayerCase(p23, p24) then
        return true, "Case";
    end;

    local v26, v27 = u1.AddBeequipToPlayerStorage(p23, p24);

    return v26, v27;
end;

function u1.AddBeequipToPlayerCase(p28, p29) -- Line: 340
    -- upvalues: u1 (copy)
    local v30 = u1.PlayerStatsToEmptyCaseEntry(p28);

    if not v30 then
        return false;
    end;

    v30:SetBeequip(p29);

    return true;
end;

local function cullIndex(u31, p32) -- Line: 356
    local v33 = #u31;

    if p32 ~= "Inbox" then
        return v33;
    end;

    local success, result = pcall(function() -- Line: 362
        -- upvalues: u31 (copy)
        return require(game.ReplicatedStorage.InboxKeep).CullIndex(u31, "Beequip");
    end);

    if success and (type(result) == "number" and (result >= 1 and result <= v33)) then
        return result;
    end;

    return v33;
end;

function u1.AddBeequipToPlayerStorage(p34, p35) -- Line: 375
    -- upvalues: u1 (copy)
    local TypeDef = p35:GetTypeDef();

    if not TypeDef then
        return false;
    end;

    local v36, v37;

    if TypeDef.Permanent then
        v36 = "Permanents";
        v37 = 1000000;
    else
        local Beequips = p34.Beequips;

        if #Beequips.Storage >= Beequips.StorageSize then
            v37 = u1.INBOX_CAPACITY;
            p35:SetInboxTime(require(game.ReplicatedStorage.OsTime)());
            v36 = "Inbox";
        else
            v37 = math.min(Beequips.StorageSize, u1.STORAGE_SIZE_MAX);
            v36 = "Storage";
        end;
    end;

    local u38 = p34.Beequips[v36];
    table.insert(u38, 1, p35);

    while v37 < #u38 do
        local table_remove = table.remove;
        local v39 = #u38;

        if v36 == "Inbox" then
            local success, result = pcall(function() -- Line: 362
                -- upvalues: u38 (copy)
                return require(game.ReplicatedStorage.InboxKeep).CullIndex(u38, "Beequip");
            end);

            if success and (type(result) == "number" and (result >= 1 and result <= v39)) then
                v39 = result;
            end;
        end;

        table_remove(u38, v39);
    end;

    return true, v36;
end;

function u1.CullStorageArray(p40, p41) -- Line: 419
    -- upvalues: u1 (copy)
    if not p40.Beequips then
        return false;
    end;

    local v42;

    if p41 == "Permanent" then
        v42 = 1000000;
    elseif p41 == "Inbox" then
        v42 = u1.INBOX_CAPACITY;
    else
        v42 = math.min(p40.Beequips.StorageSize, u1.STORAGE_SIZE_MAX);
    end;

    local u43 = p40.Beequips[p41];

    if not u43 then
        return false;
    end;

    while v42 < #u43 do
        local table_remove = table.remove;
        local v44 = #u43;

        if p41 == "Inbox" then
            local success, result = pcall(function() -- Line: 362
                -- upvalues: u43 (copy)
                return require(game.ReplicatedStorage.InboxKeep).CullIndex(u43, "Beequip");
            end);

            if success and (type(result) == "number" and (result >= 1 and result <= v44)) then
                v44 = result;
            end;
        end;

        table_remove(u43, v44);
    end;

    return true;
end;

function u1.MoveBeequipFromStorageToCase() -- Line: 454
end;

local function _initBeeEquips(p45) -- Line: 461
    if not p45.Equips then
        return;
    end;

    local script_BeequipFile = require(script.BeequipFile);

    for _, v in ipairs(p45.Equips) do
        script_BeequipFile.FromData(v);
    end;
end;

function u1.InitializePlayerStatClasses(p46) -- Line: 472
    -- upvalues: u1 (copy), _initBeeEquips (copy)
    if not p46 then
        warn("trying to initialize nil player stats", debug.traceback());

        return;
    end;

    local Beequips = p46.Beequips;

    if not p46.Beequips then
        Beequips = u1.CreatePlayerBeequipsFile();
        p46.Beequips = Beequips;
    end;

    local HoneycombFileTools = require(game.ReplicatedStorage.HoneycombFileTools);
    local script_BeequipFile = require(script.BeequipFile);
    HoneycombFileTools.ForEachBee(p46.Honeycomb, _initBeeEquips);
    local script_BeequipCaseEntry = require(script.BeequipCaseEntry);

    for _, v in ipairs(Beequips.Case) do
        script_BeequipCaseEntry.FromData(v);
    end;

    for _, v in ipairs(u1.STORAGE_ARRAY_NAMES) do
        for _, v2 in ipairs(Beequips[v]) do
            script_BeequipFile.FromData(v2);
        end;
    end;
end;

function u1.EquipToPlayerStatsBeeAt(p47, p48, p49, p50) -- Line: 514
end;

function u1.GetFilesForPlayerStats(p51, p52) -- Line: 521
    -- upvalues: u1 (copy)
    local u53 = {};
    local u54, v55;

    if p52 then
        u54 = {};

        v55 = function(p56, p57, p58) -- Line: 534
            -- upvalues: u53 (copy), u54 (ref)
            table.insert(u53, p56);
            u54[p56] = {
                Space = p57,
                Index = p58
            };
        end;
    else
        v55 = function(p59, p60, p61) -- Line: 540
            -- upvalues: u53 (copy)
            table.insert(u53, p59);
        end;

        u54 = nil;
    end;

    local BeequipCaseEntry = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);
    local Beequips = p51.Beequips;

    for i, v in ipairs(Beequips.Case) do
        local v62 = BeequipCaseEntry.FromData(v):FetchBeequip(p51);

        if v62 then
            v55(v62, "Case", i);
        end;
    end;

    for _, v in ipairs(u1.STORAGE_ARRAY_NAMES) do
        local v63 = v;

        for i, v2 in ipairs(Beequips[v]) do
            v55(v2, v63, i);
        end;
    end;

    return u53, u54;
end;

function u1.SearchPlayerStatsForFile(p64, p65, p66) -- Line: 568
    -- upvalues: u1 (copy)
    local Beequips = p64.Beequips;

    if not p66 then
        for _, v in ipairs(u1.STORAGE_ARRAY_NAMES) do
            local v67 = v;

            for i, v2 in ipairs(Beequips[v]) do
                if p65:Equals(v2) then
                    return true, v67, i, v2;
                end;
            end;
        end;
    end;

    for i, v in ipairs(p64.Beequips.Case) do
        local v68 = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry).FromData(v);

        if v68:BeequipEquals(p65) then
            return true, "Case", i, v68:FetchBeequip(p64);
        end;
    end;

    return false;
end;

function u1.SearchForCaseEntry(p69, p70) -- Line: 604
    for _, v in ipairs(p69.Beequips.Case) do
        local v71 = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry).FromData(v);

        if v71:BeequipEquals(p70) then
            return v71;
        end;
    end;

    return nil;
end;

function u1.ForEachBeequipFile(p72, p73, p74, p75) -- Line: 621
    -- upvalues: u1 (copy)
    local Beequips = p72.Beequips;

    if not Beequips then
        return;
    end;

    local BeequipFile = require(game.ReplicatedStorage.Beequips.BeequipFile);

    if not p75 then
        for _, v in ipairs(u1.STORAGE_ARRAY_NAMES) do
            for _, v2 in ipairs(Beequips[v]) do
                p73((BeequipFile.FromData(v2)));

                if p74 and p74.Break then
                    return;
                end;
            end;
        end;
    end;

    local Beequips2 = p72.Beequips;
    local BeequipCaseEntry = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);

    for _, v in ipairs(Beequips2.Case) do
        local v76 = BeequipCaseEntry.FromData(v):FetchBeequip(p72);

        if v76 then
            BeequipFile.FromData(v76);
            p73(v76);

            if p74 and p74.Break then
                return;
            end;
        end;
    end;
end;

function u1.PlayerHasBeequipOfType(p77, u78, p79) -- Line: 662
    -- upvalues: u1 (copy)
    if typeof(u78) ~= "string" then
        u78 = u78.Name;
    end;

    local u80 = false;
    local u81 = {
        Break = false
    };
    local BeequipFile = require(game.ReplicatedStorage.Beequips.BeequipFile);
    u1.ForEachBeequipFile(p77, function(p82) -- Line: 674
        -- upvalues: BeequipFile (copy), u78 (ref), u81 (copy), u80 (ref)
        if BeequipFile.FromData(p82):GetType() == u78 then
            u81.Break = true;
            u80 = true;
        end;
    end, u81, p79);

    return u80;
end;

function u1.PlayerUnequipAll(p83) -- Line: 692
    for _, v in ipairs(p83.Beequips.Case) do
        v:Unequip(p83);
    end;
end;

function u1.UnequipBee(p84, p85) -- Line: 702
    local BeequipCaseEntry = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);
    local v86 = nil;

    for _, v in ipairs(p84.Beequips.Case) do
        local v87 = BeequipCaseEntry.FromData(v);

        if v87:FetchBeeFile(p84) == p85 then
            v86 = v87;
            break;
        end;
    end;

    if not v86 then
        return false;
    end;

    local v88, _ = v86:Unequip(p84);

    return v88;
end;

function u1.CountEquipped(p89) -- Line: 737
    local BeequipCaseEntry = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);
    local v90 = 0;

    for _, v in ipairs(p89.Beequips.Case) do
        if BeequipCaseEntry.FromData(v):IsEquipped() then
            v90 = v90 + 1;
        end;
    end;

    return v90;
end;

function u1.CountEquippedByType(p91, p92) -- Line: 756
    local BeequipCaseEntry = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);
    local v93 = 0;

    for _, v in ipairs(p91.Beequips.Case) do
        local v94 = BeequipCaseEntry.FromData(v);

        if v94:IsEquipped() then
            local v95 = v94:FetchBeequip(p91);

            if v95 and v95:GetType() == p92 then
                v93 = v93 + 1;
            end;
        end;
    end;

    return v93;
end;

function u1.BeequipFileToBee(p96, p97) -- Line: 782
    local v98 = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(p97);
    local BeequipCaseEntry = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);

    for _, v in ipairs(p96.Beequips.Case) do
        local v99, v100 = BeequipCaseEntry.FromData(v):FetchBeequip(p96);

        if v99:Equals(v98) then
            return v100;
        end;
    end;

    return nil;
end;

return u1;