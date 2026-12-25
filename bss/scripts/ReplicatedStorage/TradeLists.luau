-- Decompiled with Potassium's decompiler.

local u1 = {
    TRADE_LISTS_ENABLED = true,
    TRADE_MENU_ENABLED = true,
    TRADE_MENU_TRADING_BUBBLE_ENABLED = false,
    STICKER_INDEX_ENABLED = true,
    OVER_HEAD_ENABLED = true,
    AT_HIVE_ENABLED = true,
    CHAT_POST_ENABLED = true,
    TRADING_NEEDS_OWNED_ENABLED = true,
    OVER_HEAD_EVERYWHERE_IN_PRIVATE_TEST_ENABLED = false,
    MAX_ENTRIES = 5,
    LIST_NAMES = { "LookingFor", "Trading" },
    TITLES = {
        LookingFor = "Looking For:",
        Trading = "Trading:"
    },
    SETTING_KEYS = {
        LookingFor = "TLookingFor",
        Trading = "TTrading"
    },
    HIDDEN_SETTING = "TListsHidden",
    FOLDER_NAME = "TradeLists",
    HIDDEN_VALUE_NAME = "Hidden",
    BEEQUIP_DATA_NAME = "BeequipData",
    EVENT_NAME = "TradeListsEvent",
    CHAT_POST_WAIT = 10,
    CHAT_POST_SHOW_SECONDS = 5,
    HIDDEN_BEEQUIP_TYPES = {
        ["Beekeeper\'s Medal"] = true,
        ["Heroic Helm"] = true,
        ["Pan Lid"] = true,
        ["Six-Point Shuriken"] = true
    },
    HIDDEN_STICKER_TYPES = {}
};
local u2 = {
    Case = true,
    Storage = true
};
local u3 = {
    ["Cub Skin"] = 1,
    ["Hive Skin"] = 2,
    Voucher = 3,
    Sticker = 4
};
local RunService = game:GetService("RunService");
local Players = game:GetService("Players");

local function getStickerTypes() -- Line: 181
    return require(game.ReplicatedStorage.Stickers.StickerTypes);
end;

local function getBeequipTypes() -- Line: 185
    return require(game.ReplicatedStorage.Beequips.BeequipTypes);
end;

local function wholeNumberText(p4) -- Line: 189
    if type(p4) == "number" and (p4 == p4 and (p4 >= 0 and p4 <= 9007199254740992)) then
        return string.format("%.0f", p4);
    end;

    return nil;
end;

local u5 = {};

function u1.KeyForSticker(p6) -- Line: 201
    return "S" .. tostring(p6.ID);
end;

function u1.KeyForBeequip(p7) -- Line: 206
    return "B" .. p7;
end;

function u1.KeyForBeequipFile(p8) -- Line: 210
    local v9 = p8 and p8.IDs;

    if v9 then
        local v10 = p8.IDs[3];

        if type(v10) == "number" and (v10 == v10 and (v10 >= 0 and v10 <= 9007199254740992)) then
            v9 = string.format("%.0f", v10);
        else
            v9 = nil;
        end;
    end;

    if v9 and type(p8.T) == "string" then
        return "B" .. p8.T .. "#" .. v9;
    end;

    return nil;
end;

function u1.GetInfo(p11) -- Line: 218
    -- upvalues: u5 (copy), u1 (copy), u3 (copy)
    if type(p11) ~= "string" then
        return nil;
    end;

    if #p11 < 2 or #p11 > 80 then
        return nil;
    end;

    local v12 = u5[p11];

    if v12 then
        return v12;
    end;

    local v13 = nil;
    local string_sub_ret = string.sub(p11, 1, 1);
    local string_sub_ret2 = string.sub(p11, 2);

    if string_sub_ret == "S" then
        local v14 = tonumber(string_sub_ret2);

        if v14 and tostring(v14) == string_sub_ret2 then
            local ByID = require(game.ReplicatedStorage.Stickers.StickerTypes).GetByID(v14);
            v13 = ByID and not (ByID.Test or (ByID.System or (ByID.HiddenFromIndex or u1.HIDDEN_STICKER_TYPES[ByID.Name]))) and {
                Kind = "Sticker",
                Key = p11,
                Name = ByID.Name,
                TypeName = ByID.Name,
                Image = ByID.Image,
                SortOrder = (u3[ByID.CosmeticType or "Sticker"] or 5) * 100000 + (ByID.SortID or 0)
            } or v13;
        end;
    elseif string_sub_ret == "B" then
        local string_match_ret, v15 = string.match(string_sub_ret2, "^(.-)#(%d+)$");

        if string_match_ret then
            string_sub_ret2 = string_match_ret;
        else
            v15 = nil;
        end;

        if not (v15 and #v15 > 17 or u1.HIDDEN_BEEQUIP_TYPES[string_sub_ret2]) then
            local v16 = require(game.ReplicatedStorage.Beequips.BeequipTypes).GetTypes()[string_sub_ret2];
            v13 = v16 and {
                Kind = "Beequip",
                SortOrder = 0,
                Key = p11,
                Name = v16.DisplayName or string_sub_ret2,
                TypeName = string_sub_ret2,
                Image = v16.Icon,
                TypeKey = "B" .. string_sub_ret2,
                BeequipID = v15
            } or v13;
        end;
    end;

    if v13 and not v13.BeequipID then
        u5[p11] = v13;
    end;

    return v13;
end;

local u17 = {};

function u1.GetAllInfos(p18) -- Line: 290
    -- upvalues: u17 (copy), u1 (copy)
    if u17[p18] then
        return u17[p18];
    end;

    local v19 = {};

    if p18 == "Sticker" then
        for _, v in pairs(require(game.ReplicatedStorage.Stickers.StickerTypes).GetTypes()) do
            local Info = u1.GetInfo(u1.KeyForSticker(v));

            if Info then
                table.insert(v19, Info);
            end;
        end;

        table.sort(v19, function(p20, p21) -- Line: 304
            if p20.SortOrder == p21.SortOrder then
                return p20.Name < p21.Name;
            end;

            return p20.SortOrder < p21.SortOrder;
        end);
    elseif p18 == "Beequip" then
        for i, _ in pairs(require(game.ReplicatedStorage.Beequips.BeequipTypes).GetTypes()) do
            local Info = u1.GetInfo(u1.KeyForBeequip(i));

            if Info then
                table.insert(v19, Info);
            end;
        end;

        table.sort(v19, function(p22, p23) -- Line: 313
            return p22.Name < p23.Name;
        end);
    end;

    u17[p18] = v19;

    return v19;
end;

function u1.PlayerHas(u24, u25) -- Line: 322
    -- upvalues: u1 (copy)
    local Info = u1.GetInfo(u25);

    if not (Info and u24) then
        return false;
    end;

    local success, result = pcall(function() -- Line: 330
        -- upvalues: Info (copy), u24 (copy), u1 (ref), u25 (copy)
        if Info.Kind == "Sticker" then
            return require(game.ReplicatedStorage.Stickers).CountStickersOfTypeInBook(u24, Info.TypeName) > 0;
        end;

        return u1.FindBeequip(u24, u25) ~= nil;
    end);

    if success then
        success = result == true;
    end;

    return success;
end;

function u1.FindBeequip(u26, p27) -- Line: 342
    -- upvalues: u1 (copy), u2 (copy)
    local Info = u1.GetInfo(p27);

    if not (Info and (Info.Kind == "Beequip" and u26)) then
        return nil;
    end;

    local success, result = pcall(function() -- Line: 352
        -- upvalues: u26 (copy), u2 (ref), Info (copy)
        local Beequips = require(game.ReplicatedStorage.Beequips);
        local BeequipFile = require(game.ReplicatedStorage.Beequips.BeequipFile);
        local FilesForPlayerStats, v28 = Beequips.GetFilesForPlayerStats(u26, true);

        for _, v in ipairs(FilesForPlayerStats) do
            local v29 = v28[v];

            if v29 and (u2[v29.Space] and v.T == Info.TypeName) then
                if not Info.BeequipID then
                    return BeequipFile.FromData(v);
                end;

                if v.IDs then
                    local v30 = v.IDs[3];
                    local v31;

                    if type(v30) == "number" and (v30 == v30 and (v30 >= 0 and v30 <= 9007199254740992)) then
                        v31 = string.format("%.0f", v30);
                    else
                        v31 = nil;
                    end;

                    if v31 == Info.BeequipID then
                        return BeequipFile.FromData(v);
                    end;
                end;
            end;
        end;

        return nil;
    end);

    if success then
        return result;
    end;

    return nil;
end;

function u1.GetOwnBeequipKeys(u32) -- Line: 371
    -- upvalues: u2 (copy), u1 (copy)
    local u33 = {};

    if not u32 then
        return u33;
    end;

    pcall(function() -- Line: 379
        -- upvalues: u32 (copy), u2 (ref), u1 (ref), u33 (copy)
        local Beequips = require(game.ReplicatedStorage.Beequips);
        local BeequipFile = require(game.ReplicatedStorage.Beequips.BeequipFile);
        local FilesForPlayerStats, v34 = Beequips.GetFilesForPlayerStats(u32, true);
        local v35 = {};

        for _, v in ipairs(FilesForPlayerStats) do
            local v36 = v34[v];

            if v36 and u2[v36.Space] then
                local v37 = u1.KeyForBeequipFile(v);

                if v37 and (not v35[v37] and u1.GetInfo(v37)) then
                    v35[v37] = true;
                    local v38 = {
                        Key = v37,
                        File = BeequipFile.FromData(v)
                    };
                    table.insert(u33, v38);
                end;
            end;
        end;
    end);

    return u33;
end;

function u1.Normalize(p39, p40, p41) -- Line: 399
    -- upvalues: u1 (copy)
    local v42 = {};
    local v43 = {};

    for _, v in ipairs(p40) do
        local Info = u1.GetInfo(v);
        local v44;

        if Info and Info.Kind == "Beequip" then
            if p39 == "LookingFor" then
                v44 = Info.TypeKey;
            elseif p39 == "Trading" and (not Info.BeequipID and p41) then
                local v45 = u1.FindBeequip(p41, v);
                v44 = v45 and u1.KeyForBeequipFile(v45) or nil;
            else
                v44 = v;
            end;
        else
            v44 = v;
        end;

        if v44 and not v42[v44] then
            v42[v44] = true;
            table.insert(v43, v44);
        end;
    end;

    return v43;
end;

function u1.PackBeequip(p46) -- Line: 429
    local v47 = {
        T = p46.T,
        Q = p46.Q
    };
    local S = p46.S;
    local v48;

    if type(S) == "number" and (S == S and (S >= 0 and S <= 9007199254740992)) then
        v48 = string.format("%.0f", S);
    else
        v48 = nil;
    end;

    v47.S = v48;
    local OS = p46.OS;
    local v49;

    if type(OS) == "number" and (OS == OS and (OS >= 0 and OS <= 9007199254740992)) then
        v49 = string.format("%.0f", OS);
    else
        v49 = nil;
    end;

    v47.OS = v49;
    v47.UC = p46.UC;
    v47.RC = p46.RC;
    v47.W = p46.W;

    return v47;
end;

function u1.UnpackBeequip(p50, p51) -- Line: 446
    -- upvalues: u1 (copy)
    local Info = u1.GetInfo(p51);

    if not (Info and Info.BeequipID) then
        return nil;
    end;

    if type(p50) ~= "table" or p50.T ~= Info.TypeName then
        return nil;
    end;

    if type(p50.Q) ~= "number" then
        return nil;
    end;

    local v52 = tonumber(p50.S);

    if not v52 then
        return nil;
    end;

    local FromData = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData;
    local v53 = {
        T = p50.T,
        Q = p50.Q,
        S = v52,
        OS = tonumber(p50.OS),
        UC = tonumber(p50.UC),
        RC = tonumber(p50.RC)
    };
    local v54;

    if type(p50.W) == "table" then
        v54 = p50.W or nil;
    else
        v54 = nil;
    end;

    v53.W = v54;
    v53.IDs = {
        0,
        0,
        tonumber(Info.BeequipID),
        0
    };

    return FromData(v53);
end;

function u1.Clean(p55) -- Line: 477
    -- upvalues: u1 (copy)
    local v56 = {};

    if type(p55) ~= "table" then
        return v56;
    end;

    local v57 = {};

    for i = 1, math.min(#p55, u1.MAX_ENTRIES * 4) do
        local v58 = p55[i];
        local v59;

        if type(v58) == "string" and (not v57[v58] and u1.GetInfo(v58)) then
            v57[v58] = true;
            table.insert(v56, v58);

            if #v56 >= u1.MAX_ENTRIES then
                break;
            end;

            v59 = i;
        else
            v59 = i;
        end;
    end;

    return v56;
end;

function u1.Encode(p60) -- Line: 498
    -- upvalues: u1 (copy)
    return table.concat(u1.Clean(p60), "|");
end;

function u1.Decode(p61) -- Line: 502
    -- upvalues: u1 (copy)
    return (type(p61) ~= "string" or p61 == "") and {} or (#p61 > 81 * u1.MAX_ENTRIES * 4 and {} or u1.Clean(string.split(p61, "|")));
end;

function u1.SameList(p62, p63) -- Line: 508
    if #p62 ~= #p63 then
        return false;
    end;

    for i, v in ipairs(p62) do
        if p63[i] ~= v then
            return false;
        end;
    end;

    return true;
end;

function u1.GetShown(p64, p65) -- Line: 520
    -- upvalues: u1 (copy)
    if p64 then
        p64 = p64:FindFirstChild(u1.FOLDER_NAME);
    end;

    if p64 then
        p64 = p64:FindFirstChild(p65);
    end;

    return not p64 and {} or u1.Decode(p64.Value);
end;

function u1.GetShownHidden(p66) -- Line: 527
    -- upvalues: u1 (copy)
    if p66 then
        p66 = p66:FindFirstChild(u1.FOLDER_NAME);
    end;

    if p66 then
        p66 = p66:FindFirstChild(u1.HIDDEN_VALUE_NAME);
    end;

    local v67;

    if p66 == nil then
        v67 = false;
    else
        v67 = p66.Value == true;
    end;

    return v67;
end;

function u1.ShowsOverHeadInThisPlace() -- Line: 533
    -- upvalues: u1 (copy)
    local success, result = pcall(function() -- Line: 537
        -- upvalues: u1 (ref)
        local PlaceInfo = require(game.ReplicatedFirst.PlaceInfo);

        return PlaceInfo.IsHiveHub and true or (u1.OVER_HEAD_EVERYWHERE_IN_PRIVATE_TEST_ENABLED and PlaceInfo.IsPrivateTest and true or false);
    end);

    if success then
        success = result == true;
    end;

    return success;
end;

local u68 = nil;
local u69 = {};
local u70 = 0;
local u71 = false;
local u72 = {};

local function getLocalStats() -- Line: 563
    local success, result = pcall(function() -- Line: 564
        return require(game.ReplicatedStorage.ClientStatCache):Get(nil, true);
    end);

    if success then
        return result;
    end;

    return nil;
end;

local function fireMineListeners() -- Line: 571
    -- upvalues: u69 (copy)
    for _, v in ipairs(table.clone(u69)) do
        task.spawn(v);
    end;
end;

local function takeServersWord() -- Line: 577
    -- upvalues: u68 (ref), Players (copy), u1 (copy), fireMineListeners (copy)
    if not u68 then
        return;
    end;

    local LocalPlayer = Players.LocalPlayer;

    if not LocalPlayer:FindFirstChild(u1.FOLDER_NAME) then
        return;
    end;

    local v73 = false;

    for _, v in ipairs(u1.LIST_NAMES) do
        local Shown = u1.GetShown(LocalPlayer, v);

        if not u1.SameList(Shown, u68[v]) then
            u68[v] = Shown;
            v73 = true;
        end;
    end;

    local ShownHidden = u1.GetShownHidden(LocalPlayer);

    if ShownHidden ~= u68.Hidden then
        u68.Hidden = ShownHidden;
        v73 = true;
    end;

    if v73 then
        fireMineListeners();
    end;
end;

local function settleSoon() -- Line: 605
    -- upvalues: u71 (ref), u70 (ref), takeServersWord (copy)
    if u71 then
        return;
    end;

    u71 = true;
    task.spawn(function() -- Line: 608
        -- upvalues: u70 (ref), u71 (ref), takeServersWord (ref)
        while os.clock() - u70 < 1.2 do
            task.wait(0.1);
        end;

        u71 = false;
        takeServersWord();
    end);
end;

local function getMine() -- Line: 617
    -- upvalues: u68 (ref), Players (copy), u1 (copy), settleSoon (copy), u71 (ref), u70 (ref), takeServersWord (copy)
    if u68 then
        return u68;
    end;

    local LocalPlayer = Players.LocalPlayer;
    u68 = {
        Hidden = false
    };
    local v74 = LocalPlayer:FindFirstChild(u1.FOLDER_NAME);
    local success, result = pcall(function() -- Line: 564
        return require(game.ReplicatedStorage.ClientStatCache):Get(nil, true);
    end);

    if not success then
        result = nil;
    end;

    if result then
        result = result.Settings;
    end;

    for _, v in ipairs(u1.LIST_NAMES) do
        if v74 and v74:FindFirstChild(v) then
            u68[v] = u1.GetShown(LocalPlayer, v);
        else
            local v75;

            if result then
                v75 = result[u1.SETTING_KEYS[v]];
            else
                v75 = result;
            end;

            u68[v] = u1.Decode(v75);
        end;
    end;

    if v74 then
        u68.Hidden = u1.GetShownHidden(LocalPlayer);
    else
        local v76;

        if result == nil then
            v76 = false;
        else
            v76 = result[u1.HIDDEN_SETTING] == true;
        end;

        u68.Hidden = v76;
    end;

    local function followFolder(p77) -- Line: 644
        -- upvalues: settleSoon (ref), u71 (ref), u70 (ref), takeServersWord (ref)
        local function followValue(p78) -- Line: 645
            -- upvalues: settleSoon (ref)
            if p78:IsA("ValueBase") then
                p78.Changed:Connect(settleSoon);
            end;
        end;

        for _, child in ipairs(p77:GetChildren()) do
            if child:IsA("ValueBase") then
                child.Changed:Connect(settleSoon);
            end;
        end;

        p77.ChildAdded:Connect(function(p79) -- Line: 651
            -- upvalues: settleSoon (ref), u71 (ref), u70 (ref), takeServersWord (ref)
            if p79:IsA("ValueBase") then
                p79.Changed:Connect(settleSoon);
            end;

            if u71 then
                return;
            end;

            u71 = true;
            task.spawn(function() -- Line: 608
                -- upvalues: u70 (ref), u71 (ref), takeServersWord (ref)
                while os.clock() - u70 < 1.2 do
                    task.wait(0.1);
                end;

                u71 = false;
                takeServersWord();
            end);
        end);

        if u71 then
            return;
        end;

        u71 = true;
        task.spawn(function() -- Line: 608
            -- upvalues: u70 (ref), u71 (ref), takeServersWord (ref)
            while os.clock() - u70 < 1.2 do
                task.wait(0.1);
            end;

            u71 = false;
            takeServersWord();
        end);
    end;

    if v74 then
        followFolder(v74);
    else
        local u80 = nil;
        u80 = LocalPlayer.ChildAdded:Connect(function(p81) -- Line: 662
            -- upvalues: u1 (ref), u80 (ref), followFolder (copy)
            if p81.Name == u1.FOLDER_NAME then
                u80:Disconnect();
                followFolder(p81);
            end;
        end);
    end;

    return u68;
end;

local function sendList(u82) -- Line: 673
    -- upvalues: u72 (copy), u1 (copy)
    local u83 = u72[u82];

    if u83.Sending then
        return;
    end;

    u83.Sending = true;
    task.spawn(function() -- Line: 681
        -- upvalues: u83 (copy), u1 (ref), u82 (copy)
        while u83.Queued do
            local v84 = 0.25 - (os.clock() - u83.LastSent);

            if v84 > 0 then
                task.wait(v84);
            end;

            local Queued = u83.Queued;
            u83.Queued = nil;
            u83.LastSent = os.clock();
            pcall(function() -- Line: 690
                -- upvalues: u1 (ref), u82 (ref), Queued (copy)
                require(game.ReplicatedStorage.Events).ClientCall(u1.EVENT_NAME, "Set", u82, Queued.Keys, Queued.Save);
            end);
        end;

        u83.Sending = false;
    end);
end;

function u1.Get(p85, p86) -- Line: 699
    -- upvalues: RunService (copy), Players (copy), getMine (copy), u1 (copy)
    return RunService:IsClient() and p85 == Players.LocalPlayer and (getMine()[p86] or {}) or u1.GetShown(p85, p86);
end;

function u1.IsHidden(p87) -- Line: 711
    -- upvalues: RunService (copy), Players (copy), getMine (copy), u1 (copy)
    if RunService:IsClient() and p87 == Players.LocalPlayer then
        return getMine().Hidden == true;
    end;

    return u1.GetShownHidden(p87);
end;

function u1.Set(u88, p89, p90) -- Line: 718
    -- upvalues: RunService (copy), u1 (copy), getMine (copy), u70 (ref), u72 (copy), fireMineListeners (copy), u71 (ref), takeServersWord (copy)
    if not RunService:IsClient() then
        return;
    end;

    if not u1.SETTING_KEYS[u88] then
        return;
    end;

    local v91 = getMine();
    local Normalize = u1.Normalize;
    local v92 = u1.Clean(p89);
    local success, result = pcall(function() -- Line: 564
        return require(game.ReplicatedStorage.ClientStatCache):Get(nil, true);
    end);

    if not success then
        result = nil;
    end;

    local v93 = Normalize(u88, v92, result);

    if u88 == "Trading" and u1.TRADING_NEEDS_OWNED_ENABLED then
        local success2, result2 = pcall(function() -- Line: 564
            return require(game.ReplicatedStorage.ClientStatCache):Get(nil, true);
        end);

        if not success2 then
            result2 = nil;
        end;

        if result2 then
            v93 = {};

            for _, v in ipairs(v93) do
                if u1.PlayerHas(result2, v) then
                    table.insert(v93, v);
                end;
            end;
        end;
    end;

    v91[u88] = v93;
    u70 = os.clock();

    if p90 then
        local success2, result2 = pcall(function() -- Line: 564
            return require(game.ReplicatedStorage.ClientStatCache):Get(nil, true);
        end);

        if not success2 then
            result2 = nil;
        end;

        if result2 and result2.Settings then
            local v94 = u1.Encode(v93);

            if v94 == "" or not v94 then
                v94 = nil;
            end;

            result2.Settings[u1.SETTING_KEYS[u88]] = v94;
        end;
    end;

    local v95 = u72[u88];

    if not v95 then
        v95 = {
            LastSent = 0
        };
        u72[u88] = v95;
    end;

    v95.Queued = {
        Keys = table.clone(v93),
        Save = p90 == true
    };
    local u96 = u72[u88];

    if not u96.Sending then
        u96.Sending = true;
        task.spawn(function() -- Line: 681
            -- upvalues: u96 (copy), u1 (ref), u88 (copy)
            while u96.Queued do
                local v97 = 0.25 - (os.clock() - u96.LastSent);

                if v97 > 0 then
                    task.wait(v97);
                end;

                local Queued = u96.Queued;
                u96.Queued = nil;
                u96.LastSent = os.clock();
                pcall(function() -- Line: 690
                    -- upvalues: u1 (ref), u88 (ref), Queued (copy)
                    require(game.ReplicatedStorage.Events).ClientCall(u1.EVENT_NAME, "Set", u88, Queued.Keys, Queued.Save);
                end);
            end;

            u96.Sending = false;
        end);
    end;

    fireMineListeners();

    if u71 then
        return;
    end;

    u71 = true;
    task.spawn(function() -- Line: 608
        -- upvalues: u70 (ref), u71 (ref), takeServersWord (ref)
        while os.clock() - u70 < 1.2 do
            task.wait(0.1);
        end;

        u71 = false;
        takeServersWord();
    end);
end;

function u1.CanAdd(p98, p99) -- Line: 766
    -- upvalues: u1 (copy), Players (copy)
    if not u1.GetInfo(p99) then
        return false, "Invalid";
    end;

    local v100 = u1.Get(Players.LocalPlayer, p98);

    if table.find(v100, p99) then
        return true;
    end;

    if #v100 >= u1.MAX_ENTRIES then
        return false, "Full";
    end;

    if p98 == "Trading" and u1.TRADING_NEEDS_OWNED_ENABLED then
        local PlayerHas = u1.PlayerHas;
        local success, result = pcall(function() -- Line: 564
            return require(game.ReplicatedStorage.ClientStatCache):Get(nil, true);
        end);

        if not success then
            result = nil;
        end;

        if not PlayerHas(result, p99) then
            return false, "NotOwned";
        end;
    end;

    return true;
end;

function u1.Toggle(p101, p102, p103) -- Line: 785
    -- upvalues: u1 (copy), Players (copy)
    local table_clone_ret = table.clone(u1.Get(Players.LocalPlayer, p101));
    local table_find_ret = table.find(table_clone_ret, p102);

    if table_find_ret then
        table.remove(table_clone_ret, table_find_ret);
    else
        local v104, v105 = u1.CanAdd(p101, p102);

        if not v104 then
            return false, v105;
        end;

        table.insert(table_clone_ret, p102);
    end;

    u1.Set(p101, table_clone_ret, p103);

    return true;
end;

function u1.SetHidden(p106) -- Line: 805
    -- upvalues: RunService (copy), getMine (copy), u70 (ref), u1 (copy), fireMineListeners (copy), u71 (ref), takeServersWord (copy)
    if not RunService:IsClient() then
        return;
    end;

    local u107 = getMine();
    u107.Hidden = p106 == true;
    u70 = os.clock();
    local success, result = pcall(function() -- Line: 564
        return require(game.ReplicatedStorage.ClientStatCache):Get(nil, true);
    end);

    if not success then
        result = nil;
    end;

    if result and result.Settings then
        result.Settings[u1.HIDDEN_SETTING] = u107.Hidden or nil;
    end;

    pcall(function() -- Line: 820
        -- upvalues: u1 (ref), u107 (copy)
        require(game.ReplicatedStorage.Events).ClientCall(u1.EVENT_NAME, "Hide", u107.Hidden);
    end);
    fireMineListeners();

    if u71 then
        return;
    end;

    u71 = true;
    task.spawn(function() -- Line: 608
        -- upvalues: u70 (ref), u71 (ref), takeServersWord (ref)
        while os.clock() - u70 < 1.2 do
            task.wait(0.1);
        end;

        u71 = false;
        takeServersWord();
    end);
end;

local u108 = setmetatable({}, {
    __mode = "k"
});

function u1.GetBeequipFile(u109, u110) -- Line: 831
    -- upvalues: u1 (copy), RunService (copy), Players (copy), u108 (copy)
    local Info = u1.GetInfo(u110);

    if not (Info and Info.BeequipID) then
        return nil;
    end;

    if RunService:IsClient() and u109 == Players.LocalPlayer then
        local FindBeequip = u1.FindBeequip;
        local success, result = pcall(function() -- Line: 564
            return require(game.ReplicatedStorage.ClientStatCache):Get(nil, true);
        end);

        if not success then
            result = nil;
        end;

        return FindBeequip(result, u110);
    end;

    if u109 then
        u109 = u109:FindFirstChild(u1.FOLDER_NAME);
    end;

    if u109 then
        u109 = u109:FindFirstChild(u1.BEEQUIP_DATA_NAME);
    end;

    if not u109 or u109.Value == "" then
        return nil;
    end;

    local success, result = pcall(function() -- Line: 848
        -- upvalues: u108 (ref), u109 (copy), u1 (ref), u110 (copy)
        local v111 = u108[u109];

        if not v111 or v111.Text ~= u109.Value then
            v111 = {
                Text = u109.Value,
                Map = game:GetService("HttpService"):JSONDecode(u109.Value)
            };
            u108[u109] = v111;
        end;

        if type(v111.Map) == "table" then
            return u1.UnpackBeequip(v111.Map[u110], u110);
        end;

        return nil;
    end);

    if success then
        return result;
    end;

    return nil;
end;

function u1.ChatLine(p112, p113, p114) -- Line: 862
    -- upvalues: u1 (copy)
    local v115 = {};

    for _, v in ipairs(p114) do
        local Info = u1.GetInfo(v);

        if Info then
            table.insert(v115, Info.Name);
        end;
    end;

    if #v115 == 0 then
        return nil;
    end;

    return tostring(p112) .. " is " .. u1.TITLES[p113] .. " " .. table.concat(v115, ", ");
end;

local u116 = nil;

function u1.ChatPostWaitLeft() -- Line: 879
    -- upvalues: u116 (ref), u1 (copy)
    if not u116 then
        return 0;
    end;

    local v117 = u1.CHAT_POST_WAIT - (os.clock() - u116);

    return math.max(0, v117);
end;

function u1.PostInChat() -- Line: 885
    -- upvalues: RunService (copy), u1 (copy), Players (copy), u116 (ref)
    if not RunService:IsClient() then
        return false, "Off";
    end;

    if not (u1.TRADE_LISTS_ENABLED and u1.CHAT_POST_ENABLED) then
        return false, "Off";
    end;

    local LocalPlayer = Players.LocalPlayer;

    if #u1.Get(LocalPlayer, "LookingFor") == 0 and #u1.Get(LocalPlayer, "Trading") == 0 then
        return false, "Empty";
    end;

    if u1.ChatPostWaitLeft() > 0 then
        return false, "Wait";
    end;

    u116 = os.clock();
    pcall(function() -- Line: 902
        -- upvalues: u1 (ref)
        require(game.ReplicatedStorage.Events).ClientCall(u1.EVENT_NAME, "Post");
    end);

    return true;
end;

function u1.Watch(p118, u119) -- Line: 910
    -- upvalues: RunService (copy), Players (copy), getMine (copy), u69 (copy), u1 (copy)
    if not RunService:IsClient() then
        return function() -- Line: 915
        end;
    end;

    if p118 == Players.LocalPlayer then
        getMine();
        table.insert(u69, u119);

        return function() -- Line: 920
            -- upvalues: u69 (ref), u119 (copy)
            local table_find_ret = table.find(u69, u119);

            if table_find_ret then
                table.remove(u69, table_find_ret);
            end;
        end;
    end;

    local u120 = {};
    local u121 = false;

    local function u125(p122) -- Line: 929
        -- upvalues: u120 (copy), u119 (copy)
        local function _(p123) -- Line: 930
            -- upvalues: u120 (ref), u119 (ref)
            if p123:IsA("ValueBase") then
                table.insert(u120, p123.Changed:Connect(function() -- Line: 932
                    -- upvalues: u119 (ref)
                    u119();
                end));
            end;
        end;

        for _, child in ipairs(p122:GetChildren()) do
            if child:IsA("ValueBase") then
                table.insert(u120, child.Changed:Connect(function() -- Line: 932
                    -- upvalues: u119 (ref)
                    u119();
                end));
            end;
        end;

        table.insert(u120, p122.ChildAdded:Connect(function(p124) -- Line: 936
            -- upvalues: u120 (ref), u119 (ref)
            if p124:IsA("ValueBase") then
                table.insert(u120, p124.Changed:Connect(function() -- Line: 932
                    -- upvalues: u119 (ref)
                    u119();
                end));
            end;

            u119();
        end));
    end;

    local v126 = p118:FindFirstChild(u1.FOLDER_NAME);

    if v126 then
        u125(v126);
    else
        table.insert(u120, p118.ChildAdded:Connect(function(p127) -- Line: 946
            -- upvalues: u121 (ref), u1 (ref), u125 (copy), u119 (copy)
            if u121 then
                return;
            end;

            if p127.Name == u1.FOLDER_NAME then
                u125(p127);
                u119();
            end;
        end));
    end;

    return function() -- Line: 955
        -- upvalues: u121 (ref), u120 (copy)
        u121 = true;

        for _, v in ipairs(u120) do
            v:Disconnect();
        end;

        table.clear(u120);
    end;
end;

return u1;