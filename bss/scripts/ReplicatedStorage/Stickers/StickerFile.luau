-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
u1.RANDOM_BIT_SIZE = 27;
u1.CREATOR_ID_BIT_SIZE = 40;
u1.TRADE_COUNT_BIT_SIZE = 19;
u1.CREATION_TIME_BIT_SIZE = 31;
u1.CREATION_ID_BIT_SIZE = 26;
local u2 = {
    { {
            Name = "TypeID",
            Size = 13
        }, {
            Name = "CreatorID",
            Size = 40
        } },
    {
        {
            Name = "CreationID",
            Size = u1.CREATION_ID_BIT_SIZE
        },
        {
            Name = "RandomID",
            Size = 27
        }
    },
    {
        {
            Name = "CreationTime",
            Size = u1.CREATION_TIME_BIT_SIZE
        },
        {
            Name = "TradeCount",
            Size = u1.TRADE_COUNT_BIT_SIZE
        },
        {
            Name = "DupeFlag",
            Size = 1
        },
        {
            Name = "ValidatedFlag",
            Size = 1
        },
        {
            Name = "Misc",
            Size = 1
        }
    },
    { {
            Name = "BookIndex",
            Size = 9
        }, {
            Name = "CanvasIndex",
            Size = 9
        }, {
            Name = "CanvasID",
            Size = 3
        }, {
            Name = "Loc1",
            Size = 16
        }, {
            Name = "Loc2",
            Size = 16
        } }
};

function u1.new() -- Line: 99
    -- upvalues: u2 (copy), u1 (copy)
    local u3 = require(game.ReplicatedStorage.Utils.NumBitsArray).Make(u2, nil, u1);
    local u4 = getmetatable(u3);
    setmetatable(u3, {
        __index = function(p5, p6) -- Line: 109, Name: __index
            -- upvalues: u4 (copy), u3 (copy), u1 (ref)
            local v7 = u4.__index(u3, p6);

            if v7 == nil then
                return u1[p6] or rawget(p5, p6);
            end;

            return v7;
        end,

        __newindex = u4.__newindex
    });

    return u3;
end;

function u1.FromData(p8) -- Line: 134
    -- upvalues: u2 (copy), u1 (copy)
    local u9 = require(game.ReplicatedStorage.Utils.NumBitsArray).Make(u2, p8, u1);
    local u10 = getmetatable(u9);
    setmetatable(u9, {
        __index = function(p11, p12) -- Line: 143, Name: __index
            -- upvalues: u10 (copy), u9 (copy), u1 (ref)
            local v13 = u10.__index(u9, p12);

            if v13 == nil then
                return u1[p12] or rawget(p11, p12);
            end;

            return v13;
        end,

        __newindex = u10.__newindex
    });

    return u9;
end;

function u1.FromPart(p14) -- Line: 169
    -- upvalues: u1 (copy)
    local StickerIds = p14:WaitForChild("StickerIds", 10);

    if not StickerIds then
        return nil;
    end;

    local v15 = u1.new();
    v15[1] = StickerIds:WaitForChild("Id1").Value;
    v15[2] = StickerIds:WaitForChild("Id2").Value;
    v15[3] = StickerIds:WaitForChild("Id3").Value;
    v15[4] = StickerIds:WaitForChild("Id4").Value;

    return v15;
end;

function u1.FromDynamic(p16) -- Line: 184
    -- upvalues: u1 (copy)
    if p16 == nil then
        return nil;
    end;

    if type(p16) ~= "table" then
        return nil;
    end;

    local v17 = #p16;

    if v17 > 5 then
        return nil;
    end;

    local SanitizeNumber = require(game.ReplicatedStorage.Utils.SanitizeNumber);

    for i = 1, v17 do
        local v18 = SanitizeNumber(p16[i]);

        if not v18 then
            return nil;
        end;

        p16[i] = v18;
        local _ = i;
    end;

    return u1.FromData(p16);
end;

function u1.Initialize(p19, p20, p21) -- Line: 208
    return require(game.ServerStorage.StickerManager).InitializeFile(p19, p20, p21);
end;

function u1.InitializeTest(p22, p23) -- Line: 215
    return require(game.ServerStorage.StickerManager).InitializeTestFile(p22, p23);
end;

function u1.Clone(p24) -- Line: 221
    -- upvalues: u1 (copy)
    local v25 = {
        p24[1],
        p24[2],
        p24[3],
        p24[4]
    };

    if p24[5] then
        table.insert(v25, p24[5]);
    end;

    return u1.FromData(v25);
end;

function u1.GetInboxAddedTime(p26) -- Line: 242
    local v27 = p26[5];

    if v27 == nil then
        v27 = p26.CreatedTime;
    end;

    return v27 or 0;
end;

function u1.SetInboxAddedTime(p28, p29) -- Line: 254
    p28[5] = p29 or require(game.ReplicatedStorage.OsTime)();
end;

function u1.RemoveInboxAddedTime(p30) -- Line: 266
    p30[5] = nil;
end;

function u1.PrintTypeName(p31) -- Line: 275
    print("type " .. p31.TypeID);
end;

function u1.IsSystemSticker(p32) -- Line: 281
    local TypeDef = p32:GetTypeDef();

    return not TypeDef and true or (TypeDef.System or TypeDef.Test);
end;

function u1.GetX(p33) -- Line: 293
    return p33.Loc1;
end;

function u1.SetX(p34, p35) -- Line: 297
    p34.Loc1 = p35;
end;

function u1.GetY(p36) -- Line: 301
    return p36.Loc2;
end;

function u1.SetY(p37, p38) -- Line: 305
    p37.Loc2 = p38;
end;

function u1.GetLocationData(p39) -- Line: 319
    return p39[4];
end;

function u1.SetLocationData(p40, p41) -- Line: 325
    p40[4] = p41;
end;

function u1.ClearLocationData(p42) -- Line: 329
    p42:SetLocationData(0);
end;

function u1.ClearCanvasPos(p43) -- Line: 333
    p43.CanvasID = 0;
    p43:SetX(0);
    p43:SetY(0);
end;

function u1.SetCanvasPos(p44, p45, p46, p47) -- Line: 339
    p44.CanvasID = p45;
    p44:SetX(p46);
    p44:SetY(p47);
end;

u1.Peel = u1.ClearCanvasPos;

function u1.IsPlaced(p48) -- Line: 347
    return p48.CanvasID > 0;
end;

function u1.IsOnHive(p49) -- Line: 351
    local Stickers = require(game.ReplicatedStorage.Stickers);
    local CanvasID = p49.CanvasID;
    local v50;

    if CanvasID > 0 then
        v50 = CanvasID < Stickers.CANVAS_ID_PUBLIC;
    else
        v50 = false;
    end;

    return v50;
end;

function u1.IsInInbox(p51) -- Line: 358
    return p51.BookIndex <= 0;
end;

function u1.GetStorageName(p52) -- Line: 362
    return p52:IsInInbox() and "Inbox" or "Book";
end;

function u1.GetBookXY(p53, p54) -- Line: 369
    local v55 = p54 or 4;

    if p53.BookIndex <= 0 then
        return 0, 0;
    end;

    local v56 = p53.BookIndex - 1;

    return 1 + v56 % v55, math.floor(v56 / v55) + 1;
end;

function u1.IncrementTradeCount(p57) -- Line: 382
    -- upvalues: u1 (copy)
    local v58 = p57.TradeCount + 1;
    local v59 = 2 ^ u1.TRADE_COUNT_BIT_SIZE - 1;

    if v59 < v58 then
        v58 = v59;
    end;

    p57.TradeCount = v58;
end;

function u1.SetNormalizedX(p60, p61) -- Line: 394
    p60.Loc1 = math.floor(p61 * 65535 + 0.5);
end;

function u1.GetNormalizedX(p62) -- Line: 400
    return p62.Loc1 * 0.000015259021896696422;
end;

function u1.SetNormalizedY(p63, p64) -- Line: 405
    p63.Loc2 = math.floor(p64 * 65535 + 0.5);
end;

function u1.GetNormalizedY(p65) -- Line: 411
    return p65.Loc2 * 0.000015259021896696422;
end;

function u1.GetTypeDef(p66) -- Line: 422
    return require(script.Parent.StickerTypes).GetByID(p66.TypeID);
end;

function u1.GetTypeName(p67) -- Line: 428
    local TypeDef = p67:GetTypeDef();

    if TypeDef then
        return TypeDef.Name;
    end;

    return nil;
end;

function u1.GetImage(p68) -- Line: 435
    local TypeDef = p68:GetTypeDef();

    if TypeDef then
        return TypeDef.Image;
    end;

    return nil;
end;

function u1.GetCosmeticType(p69) -- Line: 442
    return p69:GetTypeDef().CosmeticType or "Sticker";
end;

function u1.GetCosmeticTypeDef(p70) -- Line: 448
    local v71 = p70:GetTypeDef().CosmeticType or "Sticker";

    return require(game.ReplicatedStorage.CosmeticTypes).Get(v71);
end;

function u1.GetDisplayName(p72) -- Line: 455
    local TypeName = p72:GetTypeName();

    if p72:GetCosmeticType() == "Sticker" then
        return TypeName .. " Sticker";
    end;

    return TypeName;
end;

function u1.GetSortID(p73) -- Line: 464
    local TypeDef = p73:GetTypeDef();

    if TypeDef then
        return TypeDef.SortID;
    end;

    return nil;
end;

function u1.IsTradeRestricted(p74) -- Line: 471
    if p74:GetDupeFlag() then
        return true;
    end;

    if not p74:GetValidatedFlag() then
        return true;
    end;

    local TypeDef = p74:GetTypeDef();

    return TypeDef.TradeLimit and p74.TradeCount >= TypeDef.TradeLimit and true or false;
end;

function u1.GetDupeFlag(p75) -- Line: 490
    return p75.DupeFlag == 1;
end;

function u1.SetDupeFlag(p76: table, p77: boolean) -- Line: 494
    if p77 then
        p76.DupeFlag = 1;

        return;
    end;

    p76.DupeFlag = 0;
end;

function u1.GetValidatedFlag(p78) -- Line: 502
    return p78.ValidatedFlag == 1;
end;

function u1.SetValidatedFlag(p79: table, p80: boolean) -- Line: 506
    if p80 then
        p79.ValidatedFlag = 1;

        return;
    end;

    p79.ValidatedFlag = 0;
end;

function u1.Equals(p81, p82) -- Line: 516
    if p82 == nil then
        return false;
    end;

    if p81 == p82 then
        return true;
    end;

    local v83;

    if p82[2] == p81[2] and p82[1] == p81[1] then
        v83 = p81.CreationTime == p82.CreationTime;
    else
        v83 = false;
    end;

    return v83;
end;

function u1.ToString(p84) -- Line: 523
    local TypeDef = p84:GetTypeDef();
    local BookXY, v85 = p84:GetBookXY(4);

    return (("{ Type: " .. TypeDef.Name .. " (" .. tostring(p84.TypeID) .. "), CanvasID: " .. tostring(p84.CanvasID) .. " bx: " .. BookXY .. ", by: " .. v85 .. ", bIndex:" .. p84.BookIndex) .. ", CreatorID: " .. tostring(p84.CreatorID) .. ", CreationID: " .. tostring(p84.CreationID) .. ", CreationTime: " .. tostring(p84.CreationTime) .. ", RID: " .. tostring(p84.RandomID)) .. ", TradeCount: " .. tostring(p84.TradeCount) .. ", Flag1: " .. tostring(p84:GetDupeFlag()) .. ", Flag2: " .. tostring(p84:GetValidatedFlag()) .. ", Loc1: " .. tostring(p84.Loc1) .. ", Loc2: " .. tostring(p84.Loc2) .. "}";
end;

function u1.GetIDString(p86) -- Line: 535
    return tostring(p86[1]) .. "-" .. tostring(p86[2]) .. "-" .. tostring(p86.CreationTime);
end;

function u1.DestroyStickerPart(p87) -- Line: 542
    return require(game.ReplicatedStorage.Stickers.StickerPlacer).DestroyStickerPart(p87);
end;

function u1.PlaceStickerPart(p88, p89, p90, p91, p92) -- Line: 547
    return require(game.ServerStorage.StickerManager.StickerEditor).PlaceSticker(p89, p88, p90, p91, p92);
end;

function u1.GetStickerPart(p93) -- Line: 553
    local IDString = p93:GetIDString();

    return require(game.ReplicatedStorage.Stickers.StickerPlacer).FileToPart[IDString];
end;

function u1.test() -- Line: 564
    -- upvalues: u1 (copy)
    local v94 = u1.new();
    v94.Loc1 = 3;
    print("loc1: " .. v94.Loc1);
    print("data: " .. v94[3]);
    print(v94);
    v94:PrintTypeName();
end;

return u1;