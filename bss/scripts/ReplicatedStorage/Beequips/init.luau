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

function u1.AddBeequipToPlayerStorage(p31, p32) -- Line: 351
    -- upvalues: u1 (copy)
    local TypeDef = p32:GetTypeDef();

    if not TypeDef then
        return false;
    end;

    local v33, v34;

    if TypeDef.Permanent then
        v33 = "Permanents";
        v34 = 1000000;
    else
        local Beequips = p31.Beequips;

        if #Beequips.Storage >= Beequips.StorageSize then
            v34 = u1.INBOX_CAPACITY;
            p32:SetInboxTime(require(game.ReplicatedStorage.OsTime)());
            v33 = "Inbox";
        else
            v34 = math.min(Beequips.StorageSize, u1.STORAGE_SIZE_MAX);
            v33 = "Storage";
        end;
    end;

    local v35 = p31.Beequips[v33];
    table.insert(v35, 1, p32);

    while v34 < #v35 do
        table.remove(v35, #v35);
    end;

    return true, v33;
end;

function u1.CullStorageArray(p36, p37) -- Line: 395
    -- upvalues: u1 (copy)
    if not p36.Beequips then
        return false;
    end;

    local v38;

    if p37 == "Permanent" then
        v38 = 1000000;
    elseif p37 == "Inbox" then
        v38 = u1.INBOX_CAPACITY;
    else
        v38 = math.min(p36.Beequips.StorageSize, u1.STORAGE_SIZE_MAX);
    end;

    local v39 = p36.Beequips[p37];

    if not v39 then
        return false;
    end;

    while v38 < #v39 do
        table.remove(v39, #v39);
    end;

    return true;
end;

function u1.MoveBeequipFromStorageToCase() -- Line: 430
end;

local function _initBeeEquips(p40) -- Line: 437
    if not p40.Equips then
        return;
    end;

    local script_BeequipFile = require(script.BeequipFile);

    for _, v in ipairs(p40.Equips) do
        script_BeequipFile.FromData(v);
    end;
end;

function u1.InitializePlayerStatClasses(p41) -- Line: 448
    -- upvalues: u1 (copy), _initBeeEquips (copy)
    if not p41 then
        warn("trying to initialize nil player stats", debug.traceback());

        return;
    end;

    local Beequips = p41.Beequips;

    if not p41.Beequips then
        Beequips = u1.CreatePlayerBeequipsFile();
        p41.Beequips = Beequips;
    end;

    local HoneycombFileTools = require(game.ReplicatedStorage.HoneycombFileTools);
    local script_BeequipFile = require(script.BeequipFile);
    HoneycombFileTools.ForEachBee(p41.Honeycomb, _initBeeEquips);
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

function u1.EquipToPlayerStatsBeeAt(p42, p43, p44, p45) -- Line: 490
end;

function u1.GetFilesForPlayerStats(p46, p47) -- Line: 497
    -- upvalues: u1 (copy)
    local u48 = {};
    local u49, v50;

    if p47 then
        u49 = {};

        v50 = function(p51, p52, p53) -- Line: 510
            -- upvalues: u48 (copy), u49 (ref)
            table.insert(u48, p51);
            u49[p51] = {
                Space = p52,
                Index = p53
            };
        end;
    else
        v50 = function(p54, p55, p56) -- Line: 516
            -- upvalues: u48 (copy)
            table.insert(u48, p54);
        end;

        u49 = nil;
    end;

    local BeequipCaseEntry = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);
    local Beequips = p46.Beequips;

    for i, v in ipairs(Beequips.Case) do
        local v57 = BeequipCaseEntry.FromData(v):FetchBeequip(p46);

        if v57 then
            v50(v57, "Case", i);
        end;
    end;

    for _, v in ipairs(u1.STORAGE_ARRAY_NAMES) do
        local v58 = v;

        for i, v2 in ipairs(Beequips[v]) do
            v50(v2, v58, i);
        end;
    end;

    return u48, u49;
end;

function u1.SearchPlayerStatsForFile(p59, p60, p61) -- Line: 544
    -- upvalues: u1 (copy)
    local Beequips = p59.Beequips;

    if not p61 then
        for _, v in ipairs(u1.STORAGE_ARRAY_NAMES) do
            local v62 = v;

            for i, v2 in ipairs(Beequips[v]) do
                if p60:Equals(v2) then
                    return true, v62, i, v2;
                end;
            end;
        end;
    end;

    for i, v in ipairs(p59.Beequips.Case) do
        local v63 = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry).FromData(v);

        if v63:BeequipEquals(p60) then
            return true, "Case", i, v63:FetchBeequip(p59);
        end;
    end;

    return false;
end;

function u1.SearchForCaseEntry(p64, p65) -- Line: 580
    for _, v in ipairs(p64.Beequips.Case) do
        local v66 = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry).FromData(v);

        if v66:BeequipEquals(p65) then
            return v66;
        end;
    end;

    return nil;
end;

function u1.ForEachBeequipFile(p67, p68, p69, p70) -- Line: 597
    -- upvalues: u1 (copy)
    local Beequips = p67.Beequips;

    if not Beequips then
        return;
    end;

    local BeequipFile = require(game.ReplicatedStorage.Beequips.BeequipFile);

    if not p70 then
        for _, v in ipairs(u1.STORAGE_ARRAY_NAMES) do
            for _, v2 in ipairs(Beequips[v]) do
                p68((BeequipFile.FromData(v2)));

                if p69 and p69.Break then
                    return;
                end;
            end;
        end;
    end;

    local Beequips2 = p67.Beequips;
    local BeequipCaseEntry = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);

    for _, v in ipairs(Beequips2.Case) do
        local v71 = BeequipCaseEntry.FromData(v):FetchBeequip(p67);

        if v71 then
            BeequipFile.FromData(v71);
            p68(v71);

            if p69 and p69.Break then
                return;
            end;
        end;
    end;
end;

function u1.PlayerHasBeequipOfType(p72, u73, p74) -- Line: 638
    -- upvalues: u1 (copy)
    if typeof(u73) ~= "string" then
        u73 = u73.Name;
    end;

    local u75 = false;
    local u76 = {
        Break = false
    };
    local BeequipFile = require(game.ReplicatedStorage.Beequips.BeequipFile);
    u1.ForEachBeequipFile(p72, function(p77) -- Line: 650
        -- upvalues: BeequipFile (copy), u73 (ref), u76 (copy), u75 (ref)
        if BeequipFile.FromData(p77):GetType() == u73 then
            u76.Break = true;
            u75 = true;
        end;
    end, u76, p74);

    return u75;
end;

function u1.PlayerUnequipAll(p78) -- Line: 668
    for _, v in ipairs(p78.Beequips.Case) do
        v:Unequip(p78);
    end;
end;

function u1.UnequipBee(p79, p80) -- Line: 678
    local BeequipCaseEntry = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);
    local v81 = nil;

    for _, v in ipairs(p79.Beequips.Case) do
        local v82 = BeequipCaseEntry.FromData(v);

        if v82:FetchBeeFile(p79) == p80 then
            v81 = v82;
            break;
        end;
    end;

    if not v81 then
        return false;
    end;

    local v83, _ = v81:Unequip(p79);

    return v83;
end;

function u1.CountEquipped(p84) -- Line: 713
    local BeequipCaseEntry = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);
    local v85 = 0;

    for _, v in ipairs(p84.Beequips.Case) do
        if BeequipCaseEntry.FromData(v):IsEquipped() then
            v85 = v85 + 1;
        end;
    end;

    return v85;
end;

function u1.CountEquippedByType(p86, p87) -- Line: 732
    local BeequipCaseEntry = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);
    local v88 = 0;

    for _, v in ipairs(p86.Beequips.Case) do
        local v89 = BeequipCaseEntry.FromData(v);

        if v89:IsEquipped() then
            local v90 = v89:FetchBeequip(p86);

            if v90 and v90:GetType() == p87 then
                v88 = v88 + 1;
            end;
        end;
    end;

    return v88;
end;

function u1.BeequipFileToBee(p91, p92) -- Line: 758
    local v93 = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(p92);
    local BeequipCaseEntry = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);

    for _, v in ipairs(p91.Beequips.Case) do
        local v94, v95 = BeequipCaseEntry.FromData(v):FetchBeequip(p91);

        if v94:Equals(v93) then
            return v95;
        end;
    end;

    return nil;
end;

return u1;