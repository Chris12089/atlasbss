-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function getLocalUserId()
    local UserId = game:GetService("Players").LocalPlayer.UserId;

    return tostring(UserId);
end;

u1.VALID_CATAGORIES = {
    Beequip = true,
    Sticker = true
};
u1.LOCK_WINDOW_START = 1784160000;
u1.LOCK_WINDOW_END = 1785542400;
u1.STICKER_CREATION_CUTOFFS = {
    ["Doodle Cub Skin"] = 1730178000,
    ["Gloomy Cub Skin"] = 1746075600,
    ["Petal Cub Skin"] = 1780289999,
    ["Stranded Sun Bear"] = 1746075600,
    ["Wavy Doodle Hive Skin"] = 1730178000,
    ["Icy Crowned Hive Skin"] = 1746075600
};
u1.BEESMAS_CREATION_CUTOFF = 1803880799;
u1.CREATION_CUTOFF_GRACE = 86400;
u1.CREATION_CUTOFFS_ENABLED = false;
local u56 = {
    Beequip = {
        FileFromData = function(p2) -- Line: 57, Name: FileFromData
            return require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(p2);
        end,

        GetRealTradableFile = function(p3, p4) -- Line: 62, Name: GetRealTradableFile
            local v5 = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(p4);

            if not v5 then
                return nil;
            end;

            local v6, v7, _, v8 = require(game.ReplicatedStorage.Beequips).SearchPlayerStatsForFile(p3, v5);

            if not v6 then
                return nil;
            end;

            if v7 == "Inbox" or v7 == "Permanents" then
                return nil;
            end;

            local TypeDef = v8:GetTypeDef();

            if not TypeDef then
                return nil;
            end;

            if TypeDef.Permanent then
                return nil;
            end;

            return v8;
        end,

        CheckTradeLimits = function(p9) -- Line: 109, Name: CheckTradeLimits
            return true;
        end,

        GetGivableClone = function(p10) -- Line: 114, Name: GetGivableClone
            local v11 = p10:Clone();
            v11:SetInboxTime(os.time());

            return v11;
        end,

        GetImage = function(p12) -- Line: 123, Name: GetImage
            return p12:GetTypeDef().Icon;
        end,

        AssembleTradableInventory = function(p13, p14, p15) -- Line: 129, Name: AssembleTradableInventory
            -- upvalues: u1 (copy)
            local FilesForPlayerStats, v16 = require(game.ReplicatedStorage.Beequips).GetFilesForPlayerStats(p14, true);

            if #FilesForPlayerStats <= 0 then
                return {};
            end;

            local v17 = {
                Case = true,
                Storage = true
            };
            local v18 = {};

            for _, v in ipairs(FilesForPlayerStats) do
                if v17[v16[v].Space] then
                    local v19 = u1.new(p13, {
                        Category = "Beequip",
                        File = v
                    }, p15, nil, p14);
                    table.insert(v18, v19);
                end;
            end;

            return v18;
        end,

        AssembleRawTradableInventory = function(p20, p21, p22) -- Line: 165, Name: AssembleRawTradableInventory
            -- upvalues: u1 (copy)
            local FilesForPlayerStats, v23 = require(game.ReplicatedStorage.Beequips).GetFilesForPlayerStats(p21, true);

            if #FilesForPlayerStats <= 0 then
                return {};
            end;

            local v24 = {
                Case = true,
                Storage = true
            };
            local v25 = {};

            for _, v in ipairs(FilesForPlayerStats) do
                if v24[v23[v].Space] then
                    local v26 = u1.newRaw(p20, {
                        Category = "Beequip",
                        File = v
                    }, p22, nil, p21);
                    table.insert(v25, v26);
                end;
            end;

            return v25;
        end,

        IncrementTradeCount = function(p27, p28) -- Line: 201, Name: IncrementTradeCount
            local TradeCount = p27.Pack.File:GetTradeCount();
            p27.Pack.File:SetTradeCount(TradeCount + 1);
        end,

        GetInspectorGui = function(p29, p30) -- Line: 207, Name: GetInspectorGui
            return require(game.ReplicatedStorage.Gui.BQInspector).new(p29.Pack.File):ConstructGui();
        end
    },
    Sticker = {
        FileFromData = function(p31) -- Line: 219, Name: FileFromData
            return require(game.ReplicatedStorage.Stickers.StickerFile).FromData(p31);
        end,

        GetRealTradableFile = function(p32, p33) -- Line: 224, Name: GetRealTradableFile
            local v34 = require(game.ReplicatedStorage.Stickers.StickerFile).FromData(p33);
            local FileFromPlayerStats, v35, _ = require(game.ReplicatedStorage.Stickers).GetFileFromPlayerStats(p32, v34);

            if FileFromPlayerStats and v35 == "Book" then
                return FileFromPlayerStats;
            end;

            return nil;
        end,

        CheckTradeLimits = function(p36) -- Line: 244, Name: CheckTradeLimits
            local TypeDef = p36:GetTypeDef();

            if TypeDef then
                return (not TypeDef.TradeLimit or p36.TradeCount < TypeDef.TradeLimit) and true or false;
            end;

            return false;
        end,

        GetGivableClone = function(p37) -- Line: 259, Name: GetGivableClone
            local v38 = p37:Clone();
            v38:ClearLocationData();

            return v38;
        end,

        GetImage = function(p39) -- Line: 268, Name: GetImage
            return p39:GetImage();
        end,

        AssembleTradableInventory = function(p40, p41, p42) -- Line: 273, Name: AssembleTradableInventory
            -- upvalues: u1 (copy)
            local v43 = {};

            for _, v in ipairs(p41.Stickers.Book) do
                local v44 = u1.new(p40, {
                    Category = "Sticker",
                    File = v
                }, p42, nil, p41);

                if v44 then
                    table.insert(v43, v44);
                end;
            end;

            return v43;
        end,

        AssembleRawTradableInventory = function(p45, p46, p47) -- Line: 302, Name: AssembleRawTradableInventory
            -- upvalues: u1 (copy)
            local v48 = {};

            for _, v in ipairs(p46.Stickers.Book) do
                local v49 = u1.newRaw(p45, {
                    Category = "Sticker",
                    File = v
                }, p47, nil, p46);

                if v49 then
                    table.insert(v48, v49);
                end;
            end;

            return v48;
        end,

        IncrementTradeCount = function(p50, p51) -- Line: 331, Name: IncrementTradeCount
            local File = p50.Pack.File;
            File:IncrementTradeCount();
            local StatTools = require(game.ReplicatedStorage.StatTools);
            StatTools.IncrementTotal(p51, { "Stickers", "AnyTraded" }, 1);
            StatTools.IncrementTotal(p51, { "Stickers", "Traded", (tostring(File.TypeID)) }, 1);
        end,

        GetInspectorGui = function(p52, p53) -- Line: 351, Name: GetInspectorGui
            local v54 = require(game.ReplicatedStorage.Gui.StickerMenus.StickerInfoBox).new({
                ShowSources = true,
                ShowFlavor = false,
                ShowButtons = false
            });
            local File = p52:GetFile();
            v54:SetSticker(File);

            return v54.Obj, File:GetDisplayName();
        end,

        IsRestricted = function(p55) -- Line: 373, Name: IsRestricted
        end
    }
};
u1.Categories = u56;

function u1.new(p57, p58, p59, p60, p61) -- Line: 386
    -- upvalues: u1 (copy)
    local v62 = {
        Validated = false,
        Owner = p57,
        ClientSide = p59,
        Pack = p58
    };
    setmetatable(v62, u1);

    if not v62:Validate(p60) then
        return nil;
    end;

    v62.IDString = v62:GetIDString();

    return v62;
end;

function u1.newRaw(p63, p64, p65, p66, p67) -- Line: 405
    -- upvalues: u1 (copy)
    local v68 = {
        Validated = false,
        Owner = p63,
        ClientSide = p65,
        Pack = p64
    };
    setmetatable(v68, u1);

    return v68;
end;

function u1.Validate(p69, p70, p71) -- Line: 418
    -- upvalues: u1 (copy), u56 (copy)
    if u1.DEBUG_PRINT then
        print("validate 1");
    end;

    local Pack = p69.Pack;

    if type(Pack) ~= "table" then
        return false;
    end;

    if u1.DEBUG_PRINT then
        print("validate 1.1");
    end;

    if not Pack then
        return false;
    end;

    local Category = Pack.Category;

    if u1.DEBUG_PRINT then
        print("validate 1.2");
    end;

    if not Category or type(Category) ~= "string" then
        return false;
    end;

    if u1.DEBUG_PRINT then
        print("validate 1.3");
    end;

    if not u1.VALID_CATAGORIES[Category] then
        return false;
    end;

    if u1.DEBUG_PRINT then
        print("validate 1.4");
    end;

    local v72 = u56[Category];
    local File = Pack.File;

    if not File then
        return false;
    end;

    if u1.DEBUG_PRINT then
        print("validate 2");
    end;

    if type(File) ~= "table" then
        return false;
    end;

    if not p70 then
        if type(p69.Owner) == "table" then
            p70 = p69.Owner.IsTestPlayer;
        else
            p70 = false;
        end;
    end;

    if not p70 then
        p70 = p69.ClientSide and p69.Owner ~= getLocalUserId();
    end;

    if p70 then
        p69.Pack = {
            Category = Category,
            File = v72.FileFromData(File)
        };

        return true;
    end;

    if not p71 then
        if p69.ClientSide then
            p71 = require(game.ReplicatedStorage.ClientStatCache):Get();
        else
            p71 = require(game.ServerStorage.PlayerTools).GetStats(p69.Owner);
        end;
    end;

    if not p71 then
        return false;
    end;

    if u1.DEBUG_PRINT then
        print("validate 3");
    end;

    local RealTradableFile = v72.GetRealTradableFile(p71, File);

    if not RealTradableFile then
        return false;
    end;

    if u1.DEBUG_PRINT then
        print("validate 4");
    end;

    p69.Pack = {
        Category = Category,
        File = RealTradableFile
    };

    return true;
end;

function u1.GetCategory(p73) -- Line: 509
    return p73.Pack.Category;
end;

function u1.IsCubSkin(p74) -- Line: 513
    if p74.Pack.Category ~= "Sticker" then
        return false;
    end;

    local File = p74:GetFile();

    if File then
        return File:GetCosmeticType() == "Cub Skin";
    end;

    return false;
end;

function u1.IsBeequip(p75) -- Line: 529
    return p75.Pack.Category == "Beequip";
end;

function u1.IsSticker(p76) -- Line: 534
    return p76.Pack.Category == "Sticker";
end;

function u1.GetCFuncs(p77) -- Line: 539
    -- upvalues: u56 (copy)
    return u56[p77.Pack.Category];
end;

function u1.CheckTradeLimits(p78) -- Line: 544
    return p78:GetCFuncs().CheckTradeLimits(p78.Pack.File);
end;

function u1.GetImage(p79) -- Line: 548
    return p79:GetCFuncs().GetImage(p79.Pack.File);
end;

function u1.GetFile(p80) -- Line: 552
    return p80.Pack.File;
end;

function u1.GetIDString(p81) -- Line: 556
    local v82;

    if type(p81.Owner) == "string" then
        v82 = p81.Owner;
    else
        v82 = tostring(p81.Owner.UserId);
    end;

    return (("U" .. v82) .. ":" .. p81.Pack.Category .. ":") .. p81.Pack.File:GetIDString();
end;

function u1.GetFileIDString(p83) -- Line: 580
    return p83.Pack.File:GetIDString();
end;

function u1.Equals(p84, p85) -- Line: 587
    return p84.IDString == p85.IDString;
end;

function u1.GetInspectorGui(p86) -- Line: 592
    return p86:GetCFuncs().GetInspectorGui(p86);
end;

function u1.IncrementTradeCount(p87, p88) -- Line: 597
    p87:GetCFuncs().IncrementTradeCount(p87, p88);
end;

function u1.GetCreationTime(p89) -- Line: 602
    local File = p89:GetFile();

    if not File then
        return 0;
    end;

    if not p89:IsBeequip() then
        return File.CreationTime or 0;
    end;

    local IDs = File.IDs;

    return IDs and IDs[4] or 0;
end;

function u1.IsCreationWindowLocked(p90) -- Line: 618
    -- upvalues: u1 (copy)
    local CreationTime = p90:GetCreationTime();
    local v91;

    if u1.LOCK_WINDOW_START <= CreationTime then
        v91 = CreationTime < u1.LOCK_WINDOW_END;
    else
        v91 = false;
    end;

    return v91;
end;

function u1.GetCreationCutoff(p92) -- Line: 624
    -- upvalues: u1 (copy)
    local File = p92:GetFile();

    if not File then
        return nil;
    end;

    local TypeDef = File:GetTypeDef();

    if not TypeDef then
        return nil;
    end;

    local v93 = p92:IsSticker() and u1.STICKER_CREATION_CUTOFFS[TypeDef.Name];

    if v93 then
        return v93;
    end;

    if TypeDef.Beesmas then
        return u1.BEESMAS_CREATION_CUTOFF;
    end;

    return nil;
end;

function u1.IsCreationCutoffLocked(p94) -- Line: 646
    -- upvalues: u1 (copy)
    if not u1.CREATION_CUTOFFS_ENABLED then
        return false;
    end;

    local CreationCutoff = p94:GetCreationCutoff();

    if CreationCutoff then
        return p94:GetCreationTime() > CreationCutoff + u1.CREATION_CUTOFF_GRACE;
    end;

    return false;
end;

function u1.CheckClientSideTypeRestricted(p95) -- Line: 654
    local File = p95:GetFile();

    if File:GetDupeFlag() then
        return true, "This item has been flagged as a duplicate and cannot be traded.";
    end;

    if not File:GetValidatedFlag() then
        return true, "This item is waiting to be validated by the server. Please try again later.";
    end;

    if p95:IsCreationWindowLocked() or p95:IsCreationCutoffLocked() then
        return true, "This item has a creation date which has been temporarily trade restricted.";
    end;

    local workspace_GlobalSettings = workspace.GlobalSettings;

    if p95:IsSticker() then
        if workspace_GlobalSettings.TradeRestrictedStickerTypes:FindFirstChild(File:GetTypeName()) then
            return true, "This Sticker type is currently trade restricted.";
        end;
    elseif p95:IsBeequip() and not workspace_GlobalSettings.BeequipTradingEnabled.Value then
        return true, "Beequips are currently trade restricted.";
    end;

    return false;
end;

function u1.GetDupeFlag(p96) -- Line: 692
    return p96:GetFile():GetDupeFlag();
end;

function u1.SetDupeFlag(p97: table, p98: boolean) -- Line: 696
    p97:GetFile():SetDupeFlag(p98);
end;

function u1.GetValidatedFlag(p99) -- Line: 700
    return p99:GetFile():GetValidatedFlag();
end;

function u1.SetValidatedFlag(p100: table, p101: boolean) -- Line: 704
    p100:GetFile():SetValidatedFlag(p101);
end;

return u1;