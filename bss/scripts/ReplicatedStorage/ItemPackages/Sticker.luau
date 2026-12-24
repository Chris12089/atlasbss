-- Decompiled with Potassium's decompiler.

local u1 = {};
local Events = require(game.ReplicatedStorage.Events);
local StickerTypes = require(game.ReplicatedStorage.Stickers.StickerTypes);

local function _updateGui() -- Line: 9
    require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).FullUpdate();
end;

function u1.ResolveFileFromPack(p2, p3, p4) -- Line: 31
    -- upvalues: u1 (copy)
    local StickerFile = require(game.ReplicatedStorage.Stickers.StickerFile);

    if p2.File then
        return StickerFile.FromData(p2.File);
    end;

    if not p4 then
        return nil;
    end;

    local ID = u1.ResolveTypeFromPack(p2).ID;
    local v5 = StickerFile.new();
    v5:Initialize(p4, ID);

    return v5;
end;

function u1.ResolveTypeFromPack(p6) -- Line: 66
    -- upvalues: StickerTypes (copy)
    local File = p6.File;

    if not File and p6.Files then
        File = p6.Files[1];
    end;

    if File then
        return require(game.ReplicatedStorage.Stickers.StickerFile).FromData(File):GetTypeDef();
    end;

    if p6.TypeID then
        return StickerTypes.GetByID(p6.TypeID);
    end;

    local Type = p6.Type;

    if not Type then
        warn("No sticker type assigned to pack ", p6);

        return nil;
    end;

    if type(Type) == "table" then
        if Type[1] then
            Type = Type[math.random(#Type)];
        else
            Type = require(game.ReplicatedStorage.RandomPools).SelectFromMap(Type);
        end;
    end;

    local v7 = StickerTypes.Get(Type);

    if not v7 then
        warn("Invalid sticker type \"", Type, "\" assigned to pack", p6);
    end;

    return v7;
end;

function u1.Exists(p8) -- Line: 128
    -- upvalues: u1 (copy)
    local v9 = u1.ResolveTypeFromPack(p8);

    if v9 then
        return true, v9;
    end;

    return false;
end;

function u1.PlayerHas(p10, p11) -- Line: 135
    -- upvalues: u1 (copy)
    if not p11 then
        return false;
    end;

    if not u1.Exists(p10) then
        return false;
    end;

    local Stickers = require(game.ReplicatedStorage.Stickers);
    local File = p10.File;

    if File then
        local v12 = require(game.ReplicatedStorage.Stickers.StickerFile).FromData(File);
        local v13, _, _ = Stickers.SearchPlayerStatsForFile(p11, v12);

        return v13;
    end;

    local Name = u1.ResolveTypeFromPack(p10).Name;
    local v14 = p10.Amount or 1;

    if v14 == 1 then
        local v15, _ = Stickers.SearchPlayerStatsForType(p11, Name);

        return v15;
    end;

    local TakablesOfType = Stickers.GetTakablesOfType(p11, Name, v14);

    if TakablesOfType then
        TakablesOfType = v14 <= #TakablesOfType;
    end;

    return TakablesOfType;
end;

function u1.CountAmountPlayerHas(p16, p17) -- Line: 182
    return require(game.ReplicatedStorage.Stickers).CountStickersOfTypeInBook(p17, p16.Type);
end;

function u1.NumericDescription(p18, p19) -- Line: 190
    -- upvalues: u1 (copy)
    if not u1.Exists(p18) then
        warn("Sticker does not exist in pack ", p18);

        return nil;
    end;

    local v20 = u1.ResolveTypeFromPack(p18);
    local Name = v20.Name;

    if v20.CosmeticType == "Sticker" then
        Name = Name .. " Sticker";
    end;

    local v21 = p18.Amount or 1;

    if p19 or v21 == 1 then
        return "1 " .. Name;
    end;

    return require(game.ReplicatedStorage.NumberCommas)(v21) .. " " .. Name .. "s";
end;

function u1.Title(p22, p23) -- Line: 215
    -- upvalues: u1 (copy)
    if not u1.Exists(p22) then
        warn("Sticker does not exist in pack ", p22);

        return nil;
    end;

    local v24 = u1.ResolveTypeFromPack(p22);
    local Name = v24.Name;

    if v24.CosmeticType == "Sticker" then
        Name = Name .. " Sticker";
    end;

    local v25 = p22.Amount or 1;

    if p23 or v25 == 1 then
        return Name;
    end;

    return require(game.ReplicatedStorage.NumberCommas)(v25) .. " " .. Name .. "s";
end;

function u1.Description(p26) -- Line: 239
    -- upvalues: u1 (copy)
    if u1.Exists(p26) then
        return u1.ResolveTypeFromPack(p26).Description;
    end;

    return nil;
end;

function u1.GetCost(p27, p28) -- Line: 245
    return nil;
end;

function u1.CanPurchase(p29) -- Line: 249
    return false;
end;

function u1.CanGive(p30, p31) -- Line: 253
    -- upvalues: u1 (copy)
    if not u1.Exists(p30, p31) then
        warn("sticker does not exist", p30);

        return false;
    end;

    if p30.TreasureID ~= nil then
        local Treasures = p31.Treasures;

        if not Treasures then
            Treasures = {};
            p31.Treasures = Treasures;
        end;

        for _, v in ipairs(Treasures) do
            if v == p30.TreasureID then
                return false;
            end;
        end;
    end;

    local Stickers = require(game.ReplicatedStorage.Stickers);

    if p30.File then
        local v32 = require(game.ReplicatedStorage.Stickers.StickerFile).FromData(p30.File);
        local v33, _, _ = Stickers.SearchPlayerStatsForFile(p31, v32);

        if v33 then
            warn("Player already has this sticker");
            print(p30);

            return false;
        end;
    end;

    return true;
end;

local function _clientStickerReceivedPostProcess(p34, p35, p36, p37, p38) -- Line: 296
    local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
    local v39 = p34.Logged == nil and true or p34.Logged == true;
    local v40 = p38 or 1;
    local v41 = "+" .. tostring(v40) .. " " .. p36:GetDisplayName();

    if v40 > 1 then
        v41 = v41 .. "s";
    end;

    if not p34.HideSource then
        local v42 = p34.VisibleSource or p34.Source;

        if not v42 and p34.Sources then
            v42 = p34.Sources[1];
        end;

        if v42 then
            if type(v42) == "table" then
                v42 = v42[1];
            end;

            v41 = v41 .. " (from " .. tostring(v42) .. ")";
        end;
    end;

    local v43 = nil;
    local v44 = p37 or p36:GetStorageName();

    if v44 == "Inbox" then
        v41 = v41 .. " (Sent To Sticker Inbox)";

        if p34.OpenMenu then
            v43 = "Sticker Inbox";
        end;
    elseif v44 == "Book" then
        local TypeDef = p36:GetTypeDef();

        if p34.OpenMenu or TypeDef.Permanent then
            v43 = "Sticker Book";
        end;
    end;

    if v43 then
        require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).OpenToInspectSticker(p36);
    end;

    AlertBoxes:Push(v41, nil, nil, not v39, false);
    require(game.ReplicatedStorage.Gui.QuestMenu).Update();
end;

function u1._GiveSingle(p45, p46, p47, p48) -- Line: 382
    -- upvalues: u1 (copy), Events (copy), _clientStickerReceivedPostProcess (copy)
    if not u1.CanGive(p45, p46, p47) then
        return false;
    end;

    if p45.TreasureID then
        local Treasures = p46.Treasures;
        local v49 = false;

        for _, v in ipairs(Treasures) do
            if v == p45.TreasureID then
                v49 = true;
                break;
            end;
        end;

        if not v49 then
            table.insert(Treasures, p45.TreasureID);
        end;
    end;

    local _ = p45.File == nil;
    local v50 = u1.ResolveFileFromPack(p45, p46, p47);

    if p47 then
        if not v50 then
            print("no file resolved");

            return false;
        end;

        if p45.ServerAlertReward then
            require(game.ServerStorage.PlayerTools).AlertAll("🎉 " .. p47.Name .. " earned the " .. p45.Type .. "! 🎉", "Gold");
        end;
    elseif not v50 then
        print("no file resolved");

        return false;
    end;

    local v51, v52 = require(game.ReplicatedStorage.Stickers).GiveStickerToPlayerStats(p46, v50, p45.Source or p45.Sources, p45.Inbox);

    if not v51 then
        return false;
    end;

    if p47 then
        require(game.ServerStorage.TradeDupeDetector).AddItemPack(p47, {
            Category = "Sticker",
            Type = p45.Type,
            File = v50
        }, true);

        if not p45.Mute then
            local v53 = {
                SkipPostProcessing = p48,
                File = v50
            };

            for i, v in pairs(p45) do
                v53[i] = v;
            end;

            Events.ServerCall("ServerItemPackEvent", p47, "Give", v53);
        end;

        if v52 ~= "Inbox" then
            local OnGive = v50:GetCosmeticTypeDef().OnGive;

            if OnGive then
                OnGive(p47, v50);
            end;
        end;
    else
        if not p48 then
            _clientStickerReceivedPostProcess(p45, p46, v50, v52);
        end;

        local StickerBookMenu = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu);
        StickerBookMenu.UpdateSticker(v50);
        require(game.ReplicatedStorage.Gui.TradeGui).UpdateTradableInventory("Sticker");
        local v54 = nil;

        if v52 == "Inbox" then
            v54 = p45.OpenMenu and "Sticker Inbox" or v54;
        elseif v52 == "Book" then
            local TypeDef = v50:GetTypeDef();
            v54 = (p45.OpenMenu or TypeDef.Permanent) and "Sticker Book" or v54;
        end;

        if v54 then
            StickerBookMenu.OpenToInspectSticker(v50);
        end;
    end;

    return true, v50, v52;
end;

function u1.Give(p55, p56, p57) -- Line: 569
    -- upvalues: u1 (copy), Events (copy), _clientStickerReceivedPostProcess (copy)
    if not u1.Exists(p55) then
        return false;
    end;

    if p55.File then
        return u1._GiveSingle(p55, p56, p57, p55.SkipPostProcessing);
    end;

    local v58 = p55.Amount or 1;

    if v58 == 1 then
        return u1._GiveSingle(p55, p56, p57, p55.SkipPostProcessing);
    end;

    if v58 <= 0 then
        return false;
    end;

    if not p57 then
        local v59 = require(game.ReplicatedStorage.Stickers.StickerFile).FromData(p55.LastGivenFile);
        _clientStickerReceivedPostProcess(p55, p56, v59, nil, v58);

        return true, v59.LastGivenFile;
    end;

    local v60 = nil;
    local v61 = {};

    for i = 1, v58 do
        local v62, v63, v64 = u1._GiveSingle(p55, p56, p57, true);

        if not v62 then
            break;
        end;

        if v60 then
            v60 = v64 == "Inbox" and "Inbox" or v60;
        else
            v60 = v64;
        end;

        table.insert(v61, v63);
        local _ = i;
    end;

    if #v61 <= 0 then
        return false;
    end;

    local v65 = {
        LastGivenFile = v61[#v61]
    };

    for i, v in pairs(p55) do
        v65[i] = v;
    end;

    Events.ServerCall("ServerItemPackEvent", p57, "Give", v65, v58);

    return true, v61[1];
end;

function u1._TakeFile(p66, p67, p68, p69) -- Line: 682
    -- upvalues: Events (copy)
    local v70 = require(game.ReplicatedStorage.Stickers.StickerFile).FromData(p66);
    local v71 = v70:Clone();
    local v72, _, _ = require(game.ReplicatedStorage.Stickers).RemoveStickerFromPlayerStats(p67, v70);

    if not v72 then
        return false, "Could not find the sticker";
    end;

    if p68 then
        require(game.ServerStorage.TradeDupeDetector).RemoveItemPack({
            Category = "Sticker",
            File = v70
        });

        if v71:IsPlaced() then
            require(game.ServerStorage.StickerManager.StickerEditor).PeelSticker(v71:Clone(), p68);
        end;

        if p69 then
            if not p69.Mute then
                local v73 = {};

                for i, v in pairs(p69) do
                    v73[i] = v;
                end;

                v73.File = v71;
                Events.ServerCall("ServerItemPackEvent", p68, "Take", v73);
            end;

            require(game.ServerStorage.TradeManager).ResolveTradableItemTakenFromPlayer(p68);
        end;

        local OnTake = v70:GetCosmeticTypeDef().OnTake;

        if OnTake then
            OnTake(p68, v70);
        end;
    else
        require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).UpdateSticker(v70, true);

        if p69 then
            if v70 and not p69.Mute then
                local v74 = p69.Logged == nil and true or p69.Logged == true;

                if (p69.Alert == nil and true or p69.Alert == true) and not p69.Expired then
                    local v75 = "-1 " .. v70:GetDisplayName();
                    require(game.ReplicatedStorage.AlertBoxes):Push(v75, nil, nil, not v74, false);
                end;
            end;

            require(game.ReplicatedStorage.Gui.TradeGui).UpdateTradableInventory("Sticker");
        end;
    end;

    return true, v71;
end;

function u1._TakeType(p76, p77, p78, p79) -- Line: 776
    -- upvalues: u1 (copy), Events (copy)
    local v80 = p76.Amount or 1;
    local TakablesOfType = require(game.ReplicatedStorage.Stickers).GetTakablesOfType(p77, p79, v80);

    if not TakablesOfType or #TakablesOfType < v80 then
        return false, "Could not find stickers";
    end;

    local v81 = TakablesOfType[1]:Clone();

    for _, v in ipairs(TakablesOfType) do
        local _, _ = u1._TakeFile(v, p77, p78, nil);
    end;

    if p78 then
        if not p76.Mute then
            local table_clone_ret = table.clone(p76);
            Events.ServerCall("ServerItemPackEvent", p78, "Take", table_clone_ret);
        end;

        require(game.ServerStorage.TradeManager).ResolveTradableItemTakenFromPlayer(p78);
    else
        if not p76.Mute then
            local v82 = p76.Logged == nil and true or p76.Logged == true;

            if (p76.Alert == nil and true or p76.Alert == true) and not p76.Expired then
                local v83 = "-" .. tostring(v80) .. " " .. v81:GetDisplayName();

                if v80 > 1 then
                    v83 = v83 .. "s";
                end;

                require(game.ReplicatedStorage.AlertBoxes):Push(v83, nil, nil, not v82, false);
            end;
        end;

        require(game.ReplicatedStorage.Gui.TradeGui).UpdateTradableInventory("Sticker");
    end;

    return true;
end;

function u1.Take(p84, p85, p86) -- Line: 847
    -- upvalues: u1 (copy)
    local v87, v88 = u1.Exists(p84);

    if not v87 then
        return false;
    end;

    require(game.ReplicatedStorage.Stickers.StickerFile);

    if not p84.File then
        return u1._TakeType(p84, p85, p86, v88.ID);
    end;

    local v89, _ = u1._TakeFile(p84.File, p85, p86, p84);

    return v89;
end;

function u1.TakeOld(p90, p91, p92) -- Line: 879
    -- upvalues: u1 (copy), Events (copy)
    if not u1.Exists(p90) then
        return false;
    end;

    local File = p90.File;
    local v93 = require(game.ReplicatedStorage.Stickers.StickerFile).FromData(File);
    local v94 = v93:Clone();
    local v95, _, _ = require(game.ReplicatedStorage.Stickers).RemoveStickerFromPlayerStats(p91, v93);

    if not v95 then
        return false, "Could not find the sticker";
    end;

    if p92 then
        if v94:IsPlaced() then
            require(game.ServerStorage.StickerManager.StickerEditor).PeelSticker(v94:Clone(), p92);
        end;

        if not p90.Mute then
            local v96 = {};

            for i, v in pairs(p90) do
                v96[i] = v;
            end;

            v96.File = v94;
            Events.ServerCall("ServerItemPackEvent", p92, "Take", v96);
        end;

        require(game.ServerStorage.TradeManager).ResolveTradableItemTakenFromPlayer(p92);
        local OnTake = v93:GetCosmeticTypeDef().OnTake;

        if OnTake then
            OnTake(p92, v93);
        end;
    else
        require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).UpdateSticker(v93, true);

        if v93 and not p90.Mute then
            local v97 = p90.Logged == nil and true or p90.Logged == true;

            if (p90.Alert == nil and true or p90.Alert == true) and not p90.Expired then
                local v98 = "-1 " .. v93:GetTypeName();

                if v93:GetCosmeticType() == "Sticker" then
                    v98 = v98 .. " Sticker";
                end;

                require(game.ReplicatedStorage.AlertBoxes):Push(v98, nil, nil, not v97, false);
            end;
        end;

        require(game.ReplicatedStorage.Gui.TradeGui).UpdateTradableInventory("Sticker");
    end;

    return true;
end;

function u1.Equippable(p99, p100, p101) -- Line: 970
    return false;
end;

function u1.PlayerHasEquipped(p102, p103) -- Line: 977
    return false;
end;

function u1.PurchaseEffect(p104, p105, p106) -- Line: 982
end;

function u1.Icon(p107) -- Line: 989
    -- upvalues: u1 (copy)
    local v108 = u1.ResolveTypeFromPack(p107);

    if v108 then
        return v108.Image;
    end;

    return nil;
end;

return u1;