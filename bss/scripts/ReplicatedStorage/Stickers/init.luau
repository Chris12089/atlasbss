-- Decompiled with Potassium's decompiler.

local u1 = {
    ID_OFFSET_VOUCHER = 5500,
    ID_OFFSET_HIVE_SKINS = 6000,
    ID_OFFSET_CUB_SKINS = 7000,
    CANVAS_ID_PUBLIC = 3,
    CANVAS_ID_INVALID = 4
};
local u2 = {};

function u1.BookUpgradeToCost(p3) -- Line: 26
    -- upvalues: u2 (copy)
    if u2[p3] then
        return u2[p3];
    end;

    local v4 = 20;
    local v5 = 25;

    for i = 1, p3 - 1 do
        local v6 = v4 + v5;
        v5 = v5 + 10;
        v4 = (math.floor(v6 / 10) + 1) * 10;
        local _ = i;
    end;

    local math_min_ret = math.min(1000, v4);
    u2[p3] = math_min_ret;

    return math_min_ret;
end;

function u1.GetBookUpgradeCostForPlayer(p7) -- Line: 64
    -- upvalues: u1 (copy)
    local BookSize = u1.GetPlayerData(p7).BookSize;

    if u1.MAX_BOOK_SIZE <= BookSize then
        return nil;
    end;

    local v8 = math.floor((BookSize - u1.START_BOOK_SIZE) / u1.BOOK_EXPANSION_SIZE) + 1;

    return u1.BookUpgradeToCost(v8), v8;
end;

u1.BOOK_SIZE_X = 4;
u1.START_BOOK_SIZE = 16;
u1.BOOK_EXPANSION_SIZE = 8;
u1.MAX_BOOK_SIZE = 400;
u1.MAX_INBOX_SIZE = 200;
u1.INBOX_MAX_DUR = 172800;

function u1.NewPlayerData() -- Line: 98
    -- upvalues: u1 (copy)
    local v9 = {
        BookSize = 16,
        Book = {},
        Inbox = {}
    };
    u1.AssignSpreadID(v9);

    return v9;
end;

function u1.AssignSpreadID(p10) -- Line: 114
    local v11 = p10.SpreadEpoch or 0;
    local v12 = require(game.ReplicatedStorage.CentralTime).GetMonthSinceEpoch() / 6;
    local math_floor_ret = math.floor(v12);

    if v11 < math_floor_ret then
        p10.SpreadEpoch = math_floor_ret;
        p10.SpreadID = math.random(2000000000);
    end;

    return p10.SpreadID;
end;

function u1.GetPlayerSpreadID(p13) -- Line: 137
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p13);

    return PlayerData and (PlayerData.SpreadID or 0) or 0;
end;

function u1.GetPlayerStickerTypeSpread(p14, p15) -- Line: 147
    -- upvalues: u1 (copy)
    local v16 = require(game.ReplicatedStorage.Stickers.StickerTypes).Get(p15);

    if not (v16 and v16.PlayerSpread) then
        return 1;
    end;

    local PlayerSpreadID = u1.GetPlayerSpreadID(p14);
    local PlayerSpread = v16.PlayerSpread;
    local v17 = PlayerSpread[3];

    if v17 then
        PlayerSpreadID = math.floor(PlayerSpreadID / v17);
    end;

    return PlayerSpreadID % PlayerSpread[1] == PlayerSpread[2] and 2 or 0;
end;

function u1.NewTotalsData() -- Line: 185
    return {
        AnyCreated = 0,
        AnyReceived = 0,
        AnyTraded = 0,
        AddedToInbox = 0,
        HiddenFound = {},
        Received = {},
        Traded = {},
        Discarded = {},
        PutOnBoard = {}
    };
end;

function u1.GetPlayerData(p18) -- Line: 209
    -- upvalues: u1 (copy)
    if not p18 then
        warn("trying to get sticker data for nil pstats", debug.traceback());

        return nil;
    end;

    local Stickers = p18.Stickers;

    if Stickers == nil then
        warn("player file did not have Stickers initiated");
        Stickers = u1.NewPlayerData();
        p18.Stickers = Stickers;
    end;

    return Stickers;
end;

function u1.PlayerStatsToBookMap(p19) -- Line: 228
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p19);
    local StickerFile = require(game.ReplicatedStorage.Stickers.StickerFile);
    local v20 = {};

    for _, v in ipairs(PlayerData.Book) do
        v20[StickerFile.FromData(v).BookIndex] = v;
    end;

    return v20;
end;

function u1.GetStickerAtBookIndex(p21, p22) -- Line: 242
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p21);
    local StickerFile = require(game.ReplicatedStorage.Stickers.StickerFile);

    for _, v in ipairs(PlayerData.Book) do
        if StickerFile.FromData(v).BookIndex == p22 then
            return v;
        end;
    end;

    return nil;
end;

function u1.CountStickersOnHive(p23) -- Line: 256
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p23);
    local StickerFile = require(game.ReplicatedStorage.Stickers.StickerFile);
    local v24 = 0;

    for _, v in ipairs(PlayerData.Book) do
        local v25 = StickerFile.FromData(v);

        if v25:IsPlaced() and v25:GetCosmeticType() == "Sticker" then
            v24 = v24 + 1;
        end;
    end;

    return v24;
end;

function u1.PlayerStatsToFirstEmptyBookIndex(p26) -- Line: 273
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p26);

    if #PlayerData.Book >= PlayerData.BookSize then
        return nil;
    end;

    local v27 = u1.PlayerStatsToBookMap(p26);

    for i = 1, PlayerData.BookSize do
        if v27[i] == nil then
            return i;
        end;

        local _ = i;
    end;

    return nil;
end;

function u1.AddStickerToPlayerBook(p28, p29, p30) -- Line: 300
    -- upvalues: u1 (copy)
    if p30 then
        if u1.GetStickerAtBookIndex(p28, p30) then
            return false;
        end;
    else
        p30 = u1.PlayerStatsToFirstEmptyBookIndex(p28);

        if not p30 then
            return false;
        end;
    end;

    local Book = u1.GetPlayerData(p28).Book;
    table.insert(Book, p29);
    p29:RemoveInboxAddedTime();
    p29:ClearLocationData();
    p29.BookIndex = p30;

    return true;
end;

local function inboxCullIndex(u31) -- Line: 341
    local v32 = #u31;
    local success, result = pcall(function() -- Line: 345
        -- upvalues: u31 (copy)
        return require(game.ReplicatedStorage.InboxKeep).CullIndex(u31, "Sticker");
    end);

    if success and (type(result) == "number" and (result >= 1 and result <= v32)) then
        return result;
    end;

    return v32;
end;

function u1.AddStickerToPlayerInbox(p33, p34) -- Line: 358
    -- upvalues: u1 (copy)
    p33.Totals.Stickers.AddedToInbox = (p33.Totals.Stickers.AddedToInbox or 0) + 1;
    p34:SetInboxAddedTime();
    local Inbox = u1.GetPlayerData(p33).Inbox;
    table.insert(Inbox, 1, p34);

    while #Inbox > 200 do
        local table_remove = table.remove;
        local v35 = #Inbox;
        local success, result = pcall(function() -- Line: 345
            -- upvalues: Inbox (copy)
            return require(game.ReplicatedStorage.InboxKeep).CullIndex(Inbox, "Sticker");
        end);

        if success and (type(result) == "number" and (result >= 1 and result <= v35)) then
            v35 = result;
        end;

        table_remove(Inbox, v35);
    end;

    p34:ClearLocationData();

    return true;
end;

function u1.CheckPlayerHasStickerInBook(p36, p37) -- Line: 389
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p36);

    for i, v in ipairs(PlayerData.Book) do
        if p37:Equals(v) then
            return true, i;
        end;
    end;

    return false;
end;

function u1.SearchPlayerStatsForFile(p38, p39, p40) -- Line: 420
    -- upvalues: u1 (copy)
    local v41, v42 = u1.CheckPlayerHasStickerInBook(p38, p39);

    if v41 then
        return true, "Book", v42;
    end;

    local Inbox = u1.GetPlayerData(p38).Inbox;

    for i, v in ipairs(Inbox) do
        if p39:Equals(v) then
            return true, "Inbox", i;
        end;
    end;

    return false;
end;

function u1.CountStickersOfTypeInBook(p43, p44) -- Line: 451
    -- upvalues: u1 (copy)
    local v45 = require(script.StickerTypes).NameToID(p44);

    if not v45 then
        return 0;
    end;

    local PlayerData = u1.GetPlayerData(p43);
    local v46 = 0;

    for _, v in ipairs(PlayerData.Book) do
        if v.TypeID == v45 then
            v46 = v46 + 1;
        end;
    end;

    return v46;
end;

function u1.GetTypesInBookMap(p47) -- Line: 466
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p47);
    local v48 = {};
    local v49 = 0;
    local v50 = {};

    for _, v in ipairs(PlayerData.Book) do
        local TypeName = v:GetTypeName();

        if not v48[TypeName] then
            v48[TypeName] = 0;
            v49 = v49 + 1;
            local CosmeticType = v:GetCosmeticType();
            v50[CosmeticType] = (v50[CosmeticType] or 0) + 1;
        end;

        v48[TypeName] = v48[TypeName] + 1;
    end;

    return v48, v49, v50;
end;

function u1.GetStickersOnHive(p51) -- Line: 495
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p51);
    local v52 = {};

    for _, v in ipairs(PlayerData.Book) do
        if v:IsOnHive() then
            table.insert(v52, v);
        end;
    end;

    return v52;
end;

function u1.GetStickersArray(p53) -- Line: 506
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p53);
    local v54 = {};

    for _, v in ipairs({ PlayerData.Book, PlayerData.Inbox }) do
        for _, v2 in ipairs(v) do
            table.insert(v54, v2);
        end;
    end;

    return v54;
end;

function u1.PlayerHasInStack(p55, p56) -- Line: 530
    return require(game.ReplicatedStorage.StickerStack).StickerIsInStack(p55, p56);
end;

function u1.RepairInvalidStickersInBook(p57) -- Line: 540
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p57);

    if not PlayerData then
        return false;
    end;

    local BookSize = PlayerData.BookSize;
    local u58 = {};
    local u59 = {};

    local function inspectSF(p60) -- Line: 553
        -- upvalues: u58 (copy), u59 (copy), BookSize (copy)
        local BookIndex = p60.BookIndex;

        if u58[BookIndex] then
            warn("Stickers.RepairInvalidStickersInBook: there are multiple stickers in the same slot ", BookIndex);
            table.insert(u59, p60);

            return;
        end;

        if BookIndex > 0 and BookSize >= BookIndex then
            u58[BookIndex] = p60;

            return;
        end;

        warn("Stickers.RepairInvalidStickersInBook: a sticker has out of bounds book index");
        table.insert(u59, p60);
    end;

    for _, v in ipairs(PlayerData.Book) do
        local BookIndex = v.BookIndex;

        if u58[BookIndex] then
            warn("Stickers.RepairInvalidStickersInBook: there are multiple stickers in the same slot ", BookIndex);
            table.insert(u59, v);
        elseif BookIndex <= 0 or BookSize < BookIndex then
            warn("Stickers.RepairInvalidStickersInBook: a sticker has out of bounds book index");
            table.insert(u59, v);
        else
            u58[BookIndex] = v;
        end;
    end;

    if #u59 <= 0 then
        return false;
    end;

    while #u59 > 0 do
        local v61 = u59[1];
        local v62 = false;

        for i = 1, BookSize do
            if not u58[i] then
                v61.BookIndex = i;
                u58[i] = v61;
                v62 = true;
                break;
            end;

            local _ = i;
        end;

        if not v62 then
            break;
        end;

        table.remove(u59, 1);
    end;

    print("corrupted SFs: ", #u59);

    for _, v in ipairs(u59) do
        warn("Stickers.RepairInvalidStickersInBook: straggler corrupted SF");

        if u1.RemoveStickerFromPlayerStats(p57, v) then
            warn("Stickers.RepairInvalidStickersInBook: adding corrupted sticker to inbox");
            u1.AddStickerToPlayerInbox(p57, v);
        end;
    end;

    return true;
end;

function u1.GetFileFromPlayerStats(p63, p64) -- Line: 626
    -- upvalues: u1 (copy)
    local v65 = require(script.StickerFile).FromData(p64);

    if not v65 then
        return nil;
    end;

    local v66, v67, v68 = u1.SearchPlayerStatsForFile(p63, v65);

    if v66 then
        return u1.GetPlayerData(p63)[v67][v68], v67, v68;
    end;

    return nil;
end;

function u1._ResolveTypeID(p69) -- Line: 644
    local v70 = type(p69);

    if v70 == "number" then
        return p69;
    end;

    if v70 == "string" then
        return require(script.StickerTypes).NameToID(p69);
    end;

    if v70 == "table" then
        return p69.ID;
    end;

    error("error: Invalid sticker type", p69, debug.traceback());

    return nil;
end;

function u1.SearchPlayerStatsForType(p71, p72, p73, p74) -- Line: 663
    -- upvalues: u1 (copy)
    local v75 = u1._ResolveTypeID(p72);
    local PlayerData = u1.GetPlayerData(p71);
    local v76;

    if p73 then
        v76 = { PlayerData[p73] };
    else
        v76 = { PlayerData.Book, PlayerData.Inbox };
    end;

    for _, v in ipairs(v76) do
        local v77 = v;

        for i, v2 in ipairs(v) do
            if v2.TypeID == v75 and (not p74 or v2:IsOnHive()) then
                return true, v2, v77, i;
            end;
        end;
    end;

    return false;
end;

function u1.GetTakablesOfType(p78, p79, p80) -- Line: 693
    -- upvalues: u1 (copy)
    local v81 = u1._ResolveTypeID(p79);
    local PlayerData = u1.GetPlayerData(p78);
    local v82 = {};
    local v83 = 0;

    for _, v in ipairs(PlayerData.Book) do
        if v.TypeID == v81 then
            if v:IsPlaced() then
                table.insert(v82, v);
            else
                v83 = v83 + 1;
                table.insert(v82, v83, v);

                if p80 and p80 <= v83 then
                    break;
                end;
            end;
        end;
    end;

    if not p80 then
        return v82;
    end;

    if #v82 <= p80 then
        return v82;
    end;

    local table_create_ret = table.create(p80);
    table.move(v82, 1, p80, 1, table_create_ret);

    return table_create_ret;
end;

function u1.GetStickerFromBookByIDs(p84, p85) -- Line: 745
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p84);

    for i, v in ipairs(PlayerData.Book) do
        if v[1] == p85[1] and v[2] == p85[2] then
            return v, i;
        end;
    end;

    return nil;
end;

function u1.ChangeStickerBookIndex(p86, p87, p88) -- Line: 759
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p86);

    if p88 <= 0 or PlayerData.BookSize < p88 then
        warn("Trying to change Sticker\'s book index to invalid index ", p88);

        return false, "Invalid book index";
    end;

    local v89, v90 = u1.CheckPlayerHasStickerInBook(p86, p87);

    if not v89 then
        return false, "Not in book";
    end;

    if v90 == p88 then
        return false, "Already there";
    end;

    local v91 = nil;

    for _, v in ipairs(PlayerData.Book) do
        if v.BookIndex == p88 then
            v91 = v;
            break;
        end;
    end;

    if v91 then
        v91.BookIndex = v90;
    end;

    p87.BookIndex = p88;

    return true;
end;

function u1.GiveStickerToPlayerStats(p92, p93, p94, p95) -- Line: 801
    -- upvalues: u1 (copy)
    local v96 = require(script.StickerFile).FromData(p93);
    local v97, v98, v99 = u1.SearchPlayerStatsForFile(p92, v96);

    if v97 then
        return false, v98, v99;
    end;

    local v100;

    if p95 then
        v100 = false;
    else
        v100 = u1.AddStickerToPlayerBook(p92, v96);
    end;

    local v101 = nil;

    if v100 then
        v101 = "Book";
    else
        v100 = u1.AddStickerToPlayerInbox(p92, v96);

        if v100 then
            v101 = "Inbox";
        end;
    end;

    if not v100 then
        return false;
    end;

    local v102 = tostring(v96.TypeID);
    p92.Totals.Stickers.AnyReceived = (p92.Totals.Stickers.AnyReceived or 0) + 1;
    p92.Totals.Stickers.Received[v102] = (p92.Totals.Stickers.Received[v102] or 0) + 1;

    if p94 then
        local ReceivedBySource = p92.Totals.Stickers.ReceivedBySource;

        if not ReceivedBySource then
            ReceivedBySource = {};
            p92.Totals.Stickers.ReceivedBySource = ReceivedBySource;
        end;

        if type(p94) == "string" then
            ReceivedBySource[p94] = (ReceivedBySource[p94] or 0) + 1;
        else
            for _, v in ipairs(p94) do
                ReceivedBySource[v] = (ReceivedBySource[v] or 0) + 1;
            end;
        end;
    end;

    return true, v101;
end;

function u1.RemoveStickerFromPlayerStats(p103, p104) -- Line: 879
    -- upvalues: u1 (copy)
    local v105, v106, v107 = u1.SearchPlayerStatsForFile(p103, p104);

    if not v105 then
        return false;
    end;

    local v108 = u1.GetPlayerData(p103)[v106];
    table.remove(v108, v107);
    p104:ClearLocationData();

    return true, v106, v107;
end;

function u1.InitializePlayerStatClasses(p109) -- Line: 898
    -- upvalues: u1 (copy)
    local script_StickerFile = require(script.StickerFile);
    local PlayerData = u1.GetPlayerData(p109);

    if not PlayerData then
        warn("Cannot initialize player sticker classes, nil data", debug.traceback());

        return;
    end;

    for _, v in ipairs(PlayerData.Book) do
        script_StickerFile.FromData(v);
    end;

    for _, v in ipairs(PlayerData.Inbox) do
        script_StickerFile.FromData(v);
    end;
end;

function u1.MoveStickerFromInboxToBook(p110, p111, p112) -- Line: 921
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p110);
    local Inbox = PlayerData.Inbox;
    local v113 = 0;

    for i, v in ipairs(Inbox) do
        if p111:Equals(v) then
            v113 = i;
            break;
        end;
    end;

    if v113 == 0 then
        return false;
    end;

    if u1.GetStickerAtBookIndex(p110, p112) then
        return false;
    end;

    local v114 = PlayerData.Inbox[v113];
    table.remove(Inbox, v113);
    u1.AddStickerToPlayerBook(p110, v114, p112);

    return true;
end;

function u1.UpdateStickerOnClient(p115) -- Line: 960
    -- upvalues: u1 (copy)
    local script_StickerFile = require(script.StickerFile);
    script_StickerFile.FromData(p115);
    local v116 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v116 then
        return;
    end;

    local FileFromPlayerStats, v117, v118 = u1.GetFileFromPlayerStats(v116, p115);

    if not FileFromPlayerStats then
        return;
    end;

    local PlayerData = u1.GetPlayerData(v116);
    local v119 = script_StickerFile.FromData(p115);
    local BookIndex = v119.BookIndex;

    if FileFromPlayerStats.BookIndex ~= BookIndex then
        if v117 == "Inbox" then
            table.remove(PlayerData.Inbox, v118);
            u1.AddStickerToPlayerBook(v116, FileFromPlayerStats, BookIndex);
        else
            u1.ChangeStickerBookIndex(v116, FileFromPlayerStats, BookIndex);
        end;
    end;

    FileFromPlayerStats:SetLocationData(v119:GetLocationData());
    require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).UpdateSticker(FileFromPlayerStats);
end;

function u1.InitClientListeners() -- Line: 1023
    -- upvalues: u1 (copy)
    local Events = require(game.ReplicatedStorage.Events);
    Events.ClientListen("StickerPlacement", function(p120) -- Line: 1028
        -- upvalues: u1 (ref)
        u1.UpdateStickerOnClient(p120);
    end);
    Events.ClientListen("StickerPeel", function(p121) -- Line: 1041
        -- upvalues: u1 (ref)
        u1.UpdateStickerOnClient(p121);
    end);
    local PublicStickers = workspace:FindFirstChild("PublicStickers");

    local function addPublicStickerClickDetector(p122) -- Line: 1051
        -- upvalues: Events (copy)
        local u123 = require(script.StickerFile).FromPart(p122);

        if not u123 then
            warn("invalid part added to public sticker folder");

            return;
        end;

        local ClickDetector = Instance.new("ClickDetector");
        ClickDetector.Parent = p122;
        ClickDetector.MaxActivationDistance = 50;
        ClickDetector.MouseClick:Connect(function() -- Line: 1064
            -- upvalues: u123 (copy), Events (ref)
            print("calling StickerPublicClick for ", u123:ToString());
            Events.ClientCall("StickerPublicClick", u123);
        end);
    end;

    for _, child in ipairs(PublicStickers:GetChildren()) do
        addPublicStickerClickDetector(child);
    end;

    PublicStickers.ChildAdded:Connect(function(p124) -- Line: 1076
        -- upvalues: addPublicStickerClickDetector (copy)
        print("child added to public stickers");

        if not p124:IsA("BasePart") then
            return;
        end;

        addPublicStickerClickDetector(p124);
    end);
end;

function u1.SortBook(p125) -- Line: 1090
    -- upvalues: u1 (copy)
    local Book = u1.GetPlayerData(p125).Book;
    table.sort(Book, function(p126, p127) -- Line: 1097
        local SortID = p126:GetSortID();
        local SortID2 = p127:GetSortID();

        if SortID2 < SortID then
            return false;
        end;

        if SortID < SortID2 then
            return true;
        end;

        local v128 = p126:IsPlaced();

        if v128 ~= p127:IsPlaced() then
            return v128;
        end;

        if p126.CreationTime ~= p127.CreationTime then
            return p126.CreationTime < p127.CreationTime;
        end;

        if p126.CreatorID == p127.CreatorID then
            return p126.CreationID < p127.CreationID;
        end;

        return p126.CreatorID < p127.CreatorID;
    end);
    local v129 = false;

    for i, v in pairs(Book) do
        if v.BookIndex ~= i then
            v.BookIndex = i;
            v129 = true;
        end;
    end;

    return v129;
end;

return u1;