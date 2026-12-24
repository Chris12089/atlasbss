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

function u1.AddStickerToPlayerInbox(p31, p32) -- Line: 336
    -- upvalues: u1 (copy)
    p31.Totals.Stickers.AddedToInbox = (p31.Totals.Stickers.AddedToInbox or 0) + 1;
    p32:SetInboxAddedTime();
    local Inbox = u1.GetPlayerData(p31).Inbox;
    table.insert(Inbox, 1, p32);

    while #Inbox > 200 do
        table.remove(Inbox, #Inbox);
    end;

    p32:ClearLocationData();

    return true;
end;

function u1.CheckPlayerHasStickerInBook(p33, p34) -- Line: 367
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p33);

    for i, v in ipairs(PlayerData.Book) do
        if p34:Equals(v) then
            return true, i;
        end;
    end;

    return false;
end;

function u1.SearchPlayerStatsForFile(p35, p36, p37) -- Line: 398
    -- upvalues: u1 (copy)
    local v38, v39 = u1.CheckPlayerHasStickerInBook(p35, p36);

    if v38 then
        return true, "Book", v39;
    end;

    local Inbox = u1.GetPlayerData(p35).Inbox;

    for i, v in ipairs(Inbox) do
        if p36:Equals(v) then
            return true, "Inbox", i;
        end;
    end;

    return false;
end;

function u1.CountStickersOfTypeInBook(p40, p41) -- Line: 429
    -- upvalues: u1 (copy)
    local v42 = require(script.StickerTypes).NameToID(p41);

    if not v42 then
        return 0;
    end;

    local PlayerData = u1.GetPlayerData(p40);
    local v43 = 0;

    for _, v in ipairs(PlayerData.Book) do
        if v.TypeID == v42 then
            v43 = v43 + 1;
        end;
    end;

    return v43;
end;

function u1.GetTypesInBookMap(p44) -- Line: 444
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p44);
    local v45 = {};
    local v46 = 0;
    local v47 = {};

    for _, v in ipairs(PlayerData.Book) do
        local TypeName = v:GetTypeName();

        if not v45[TypeName] then
            v45[TypeName] = 0;
            v46 = v46 + 1;
            local CosmeticType = v:GetCosmeticType();
            v47[CosmeticType] = (v47[CosmeticType] or 0) + 1;
        end;

        v45[TypeName] = v45[TypeName] + 1;
    end;

    return v45, v46, v47;
end;

function u1.GetStickersOnHive(p48) -- Line: 473
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p48);
    local v49 = {};

    for _, v in ipairs(PlayerData.Book) do
        if v:IsOnHive() then
            table.insert(v49, v);
        end;
    end;

    return v49;
end;

function u1.GetStickersArray(p50) -- Line: 484
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p50);
    local v51 = {};

    for _, v in ipairs({ PlayerData.Book, PlayerData.Inbox }) do
        for _, v2 in ipairs(v) do
            table.insert(v51, v2);
        end;
    end;

    return v51;
end;

function u1.PlayerHasInStack(p52, p53) -- Line: 508
    return require(game.ReplicatedStorage.StickerStack).StickerIsInStack(p52, p53);
end;

function u1.RepairInvalidStickersInBook(p54) -- Line: 518
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p54);

    if not PlayerData then
        return false;
    end;

    local BookSize = PlayerData.BookSize;
    local u55 = {};
    local u56 = {};

    local function inspectSF(p57) -- Line: 531
        -- upvalues: u55 (copy), u56 (copy), BookSize (copy)
        local BookIndex = p57.BookIndex;

        if u55[BookIndex] then
            warn("Stickers.RepairInvalidStickersInBook: there are multiple stickers in the same slot ", BookIndex);
            table.insert(u56, p57);

            return;
        end;

        if BookIndex > 0 and BookSize >= BookIndex then
            u55[BookIndex] = p57;

            return;
        end;

        warn("Stickers.RepairInvalidStickersInBook: a sticker has out of bounds book index");
        table.insert(u56, p57);
    end;

    for _, v in ipairs(PlayerData.Book) do
        local BookIndex = v.BookIndex;

        if u55[BookIndex] then
            warn("Stickers.RepairInvalidStickersInBook: there are multiple stickers in the same slot ", BookIndex);
            table.insert(u56, v);
        elseif BookIndex <= 0 or BookSize < BookIndex then
            warn("Stickers.RepairInvalidStickersInBook: a sticker has out of bounds book index");
            table.insert(u56, v);
        else
            u55[BookIndex] = v;
        end;
    end;

    if #u56 <= 0 then
        return false;
    end;

    while #u56 > 0 do
        local v58 = u56[1];
        local v59 = false;

        for i = 1, BookSize do
            if not u55[i] then
                v58.BookIndex = i;
                u55[i] = v58;
                v59 = true;
                break;
            end;

            local _ = i;
        end;

        if not v59 then
            break;
        end;

        table.remove(u56, 1);
    end;

    print("corrupted SFs: ", #u56);

    for _, v in ipairs(u56) do
        warn("Stickers.RepairInvalidStickersInBook: straggler corrupted SF");

        if u1.RemoveStickerFromPlayerStats(p54, v) then
            warn("Stickers.RepairInvalidStickersInBook: adding corrupted sticker to inbox");
            u1.AddStickerToPlayerInbox(p54, v);
        end;
    end;

    return true;
end;

function u1.GetFileFromPlayerStats(p60, p61) -- Line: 604
    -- upvalues: u1 (copy)
    local v62 = require(script.StickerFile).FromData(p61);

    if not v62 then
        return nil;
    end;

    local v63, v64, v65 = u1.SearchPlayerStatsForFile(p60, v62);

    if v63 then
        return u1.GetPlayerData(p60)[v64][v65], v64, v65;
    end;

    return nil;
end;

function u1._ResolveTypeID(p66) -- Line: 622
    local v67 = type(p66);

    if v67 == "number" then
        return p66;
    end;

    if v67 == "string" then
        return require(script.StickerTypes).NameToID(p66);
    end;

    if v67 == "table" then
        return p66.ID;
    end;

    error("error: Invalid sticker type", p66, debug.traceback());

    return nil;
end;

function u1.SearchPlayerStatsForType(p68, p69, p70, p71) -- Line: 641
    -- upvalues: u1 (copy)
    local v72 = u1._ResolveTypeID(p69);
    local PlayerData = u1.GetPlayerData(p68);
    local v73;

    if p70 then
        v73 = { PlayerData[p70] };
    else
        v73 = { PlayerData.Book, PlayerData.Inbox };
    end;

    for _, v in ipairs(v73) do
        local v74 = v;

        for i, v2 in ipairs(v) do
            if v2.TypeID == v72 and (not p71 or v2:IsOnHive()) then
                return true, v2, v74, i;
            end;
        end;
    end;

    return false;
end;

function u1.GetTakablesOfType(p75, p76, p77) -- Line: 671
    -- upvalues: u1 (copy)
    local v78 = u1._ResolveTypeID(p76);
    local PlayerData = u1.GetPlayerData(p75);
    local v79 = {};
    local v80 = 0;

    for _, v in ipairs(PlayerData.Book) do
        if v.TypeID == v78 then
            if v:IsPlaced() then
                table.insert(v79, v);
            else
                v80 = v80 + 1;
                table.insert(v79, v80, v);

                if p77 and p77 <= v80 then
                    break;
                end;
            end;
        end;
    end;

    if not p77 then
        return v79;
    end;

    if #v79 <= p77 then
        return v79;
    end;

    local table_create_ret = table.create(p77);
    table.move(v79, 1, p77, 1, table_create_ret);

    return table_create_ret;
end;

function u1.GetStickerFromBookByIDs(p81, p82) -- Line: 723
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p81);

    for i, v in ipairs(PlayerData.Book) do
        if v[1] == p82[1] and v[2] == p82[2] then
            return v, i;
        end;
    end;

    return nil;
end;

function u1.ChangeStickerBookIndex(p83, p84, p85) -- Line: 737
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p83);

    if p85 <= 0 or PlayerData.BookSize < p85 then
        warn("Trying to change Sticker\'s book index to invalid index ", p85);

        return false, "Invalid book index";
    end;

    local v86, v87 = u1.CheckPlayerHasStickerInBook(p83, p84);

    if not v86 then
        return false, "Not in book";
    end;

    if v87 == p85 then
        return false, "Already there";
    end;

    local v88 = nil;

    for _, v in ipairs(PlayerData.Book) do
        if v.BookIndex == p85 then
            v88 = v;
            break;
        end;
    end;

    if v88 then
        v88.BookIndex = v87;
    end;

    p84.BookIndex = p85;

    return true;
end;

function u1.GiveStickerToPlayerStats(p89, p90, p91, p92) -- Line: 779
    -- upvalues: u1 (copy)
    local v93 = require(script.StickerFile).FromData(p90);
    local v94, v95, v96 = u1.SearchPlayerStatsForFile(p89, v93);

    if v94 then
        return false, v95, v96;
    end;

    local v97;

    if p92 then
        v97 = false;
    else
        v97 = u1.AddStickerToPlayerBook(p89, v93);
    end;

    local v98 = nil;

    if v97 then
        v98 = "Book";
    else
        v97 = u1.AddStickerToPlayerInbox(p89, v93);

        if v97 then
            v98 = "Inbox";
        end;
    end;

    if not v97 then
        return false;
    end;

    local v99 = tostring(v93.TypeID);
    p89.Totals.Stickers.AnyReceived = (p89.Totals.Stickers.AnyReceived or 0) + 1;
    p89.Totals.Stickers.Received[v99] = (p89.Totals.Stickers.Received[v99] or 0) + 1;

    if p91 then
        local ReceivedBySource = p89.Totals.Stickers.ReceivedBySource;

        if not ReceivedBySource then
            ReceivedBySource = {};
            p89.Totals.Stickers.ReceivedBySource = ReceivedBySource;
        end;

        if type(p91) == "string" then
            ReceivedBySource[p91] = (ReceivedBySource[p91] or 0) + 1;
        else
            for _, v in ipairs(p91) do
                ReceivedBySource[v] = (ReceivedBySource[v] or 0) + 1;
            end;
        end;
    end;

    return true, v98;
end;

function u1.RemoveStickerFromPlayerStats(p100, p101) -- Line: 857
    -- upvalues: u1 (copy)
    local v102, v103, v104 = u1.SearchPlayerStatsForFile(p100, p101);

    if not v102 then
        return false;
    end;

    local v105 = u1.GetPlayerData(p100)[v103];
    table.remove(v105, v104);
    p101:ClearLocationData();

    return true, v103, v104;
end;

function u1.InitializePlayerStatClasses(p106) -- Line: 876
    -- upvalues: u1 (copy)
    local script_StickerFile = require(script.StickerFile);
    local PlayerData = u1.GetPlayerData(p106);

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

function u1.MoveStickerFromInboxToBook(p107, p108, p109) -- Line: 899
    -- upvalues: u1 (copy)
    local PlayerData = u1.GetPlayerData(p107);
    local Inbox = PlayerData.Inbox;
    local v110 = 0;

    for i, v in ipairs(Inbox) do
        if p108:Equals(v) then
            v110 = i;
            break;
        end;
    end;

    if v110 == 0 then
        return false;
    end;

    if u1.GetStickerAtBookIndex(p107, p109) then
        return false;
    end;

    local v111 = PlayerData.Inbox[v110];
    table.remove(Inbox, v110);
    u1.AddStickerToPlayerBook(p107, v111, p109);

    return true;
end;

function u1.UpdateStickerOnClient(p112) -- Line: 938
    -- upvalues: u1 (copy)
    local script_StickerFile = require(script.StickerFile);
    script_StickerFile.FromData(p112);
    local v113 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v113 then
        return;
    end;

    local FileFromPlayerStats, v114, v115 = u1.GetFileFromPlayerStats(v113, p112);

    if not FileFromPlayerStats then
        return;
    end;

    local PlayerData = u1.GetPlayerData(v113);
    local v116 = script_StickerFile.FromData(p112);
    local BookIndex = v116.BookIndex;

    if FileFromPlayerStats.BookIndex ~= BookIndex then
        if v114 == "Inbox" then
            table.remove(PlayerData.Inbox, v115);
            u1.AddStickerToPlayerBook(v113, FileFromPlayerStats, BookIndex);
        else
            u1.ChangeStickerBookIndex(v113, FileFromPlayerStats, BookIndex);
        end;
    end;

    FileFromPlayerStats:SetLocationData(v116:GetLocationData());
    require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).UpdateSticker(FileFromPlayerStats);
end;

function u1.InitClientListeners() -- Line: 1001
    -- upvalues: u1 (copy)
    local Events = require(game.ReplicatedStorage.Events);
    Events.ClientListen("StickerPlacement", function(p117) -- Line: 1006
        -- upvalues: u1 (ref)
        u1.UpdateStickerOnClient(p117);
    end);
    Events.ClientListen("StickerPeel", function(p118) -- Line: 1019
        -- upvalues: u1 (ref)
        u1.UpdateStickerOnClient(p118);
    end);
    local PublicStickers = workspace:FindFirstChild("PublicStickers");

    local function addPublicStickerClickDetector(p119) -- Line: 1029
        -- upvalues: Events (copy)
        local u120 = require(script.StickerFile).FromPart(p119);

        if not u120 then
            warn("invalid part added to public sticker folder");

            return;
        end;

        local ClickDetector = Instance.new("ClickDetector");
        ClickDetector.Parent = p119;
        ClickDetector.MaxActivationDistance = 50;
        ClickDetector.MouseClick:Connect(function() -- Line: 1042
            -- upvalues: u120 (copy), Events (ref)
            print("calling StickerPublicClick for ", u120:ToString());
            Events.ClientCall("StickerPublicClick", u120);
        end);
    end;

    for _, child in ipairs(PublicStickers:GetChildren()) do
        addPublicStickerClickDetector(child);
    end;

    PublicStickers.ChildAdded:Connect(function(p121) -- Line: 1054
        -- upvalues: addPublicStickerClickDetector (copy)
        print("child added to public stickers");

        if not p121:IsA("BasePart") then
            return;
        end;

        addPublicStickerClickDetector(p121);
    end);
end;

function u1.SortBook(p122) -- Line: 1068
    -- upvalues: u1 (copy)
    local Book = u1.GetPlayerData(p122).Book;
    table.sort(Book, function(p123, p124) -- Line: 1075
        local SortID = p123:GetSortID();
        local SortID2 = p124:GetSortID();

        if SortID2 < SortID then
            return false;
        end;

        if SortID < SortID2 then
            return true;
        end;

        local v125 = p123:IsPlaced();

        if v125 ~= p124:IsPlaced() then
            return v125;
        end;

        if p123.CreationTime ~= p124.CreationTime then
            return p123.CreationTime < p124.CreationTime;
        end;

        if p123.CreatorID == p124.CreatorID then
            return p123.CreationID < p124.CreationID;
        end;

        return p123.CreatorID < p124.CreatorID;
    end);
    local v126 = false;

    for i, v in pairs(Book) do
        if v.BookIndex ~= i then
            v.BookIndex = i;
            v126 = true;
        end;
    end;

    return v126;
end;

return u1;