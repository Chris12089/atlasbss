-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = nil;
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
Color3.fromRGB(27, 42, 53);

local function _getInspector() -- Line: 11
    return require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).GetInspector();
end;

local function _tradeListsEnabled() -- Line: 23
    local success, result = pcall(function() -- Line: 24
        local TradeLists = require(game.ReplicatedStorage.TradeLists);

        return TradeLists.TRADE_LISTS_ENABLED and TradeLists.STICKER_INDEX_ENABLED;
    end);

    if success then
        success = result == true;
    end;

    return success;
end;

local function _tradeListsCall(u3, ...) -- Line: 31
    local u4 = { ... };
    local success, result = pcall(function() -- Line: 33
        -- upvalues: u3 (copy), u4 (copy)
        return require(game.ReplicatedStorage.Gui.TradeListsGui)[u3](table.unpack(u4));
    end);

    if success then
        return result;
    end;

    warn("[Trade lists] Sticker Index, " .. u3 .. ": " .. tostring(result));

    return nil;
end;

local function _extrasCall(u5, ...) -- Line: 49
    local u6 = { ... };
    local success, result = pcall(function() -- Line: 51
        -- upvalues: u5 (copy), u6 (copy)
        return require(game.ReplicatedStorage.Gui.StickerMenus.StickerIndexExtras)[u5](table.unpack(u6));
    end);

    if success then
        return result;
    end;

    warn("[Sticker Index extras] " .. u5 .. ": " .. tostring(result));

    return nil;
end;

local function _inspectSticker(p7) -- Line: 63
    -- upvalues: _tradeListsCall (copy)
    local Inspector = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).GetInspector();

    if not Inspector then
        return;
    end;

    Inspector:SetSticker(p7);
    Inspector:Open();
    local success, result = pcall(function() -- Line: 24
        local TradeLists = require(game.ReplicatedStorage.TradeLists);

        return TradeLists.TRADE_LISTS_ENABLED and TradeLists.STICKER_INDEX_ENABLED;
    end);

    if success then
        success = result == true;
    end;

    if success then
        _tradeListsCall("UpdateInspector", Inspector);
    end;
end;

function v1.GetMenu() -- Line: 74
    -- upvalues: u2 (ref)
    return u2;
end;

function v1.Create() -- Line: 78
    -- upvalues: u2 (ref), _tradeListsCall (copy), _extrasCall (copy), ScreenInfo (copy), _inspectSticker (copy)
    local Color3_fromRGB_ret = Color3.fromRGB(255, 249, 64);
    u2 = require(game.ReplicatedStorage.Menus).Make("Sticker Index", Color3_fromRGB_ret);
    u2.DisplayName = "Sticker Index";
    u2.RowsUnsized = true;
    u2.ForceVerticalScrollBarVisible = true;
    u2.BackgroundTransparency = 0;
    u2.PreserverScrollPosition = true;
    u2.BlockMouse = true;
    u2.ContentColor = Color3.fromRGB(217, 205, 67);
    u2.DoOnOpen(function() -- Line: 98
        local Inspector = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).GetInspector();

        if Inspector then
            Inspector:SetMode("Index");
        end;
    end);
    u2.DoOnClose(function() -- Line: 105
        -- upvalues: _tradeListsCall (ref)
        local Inspector = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).GetInspector();

        if Inspector then
            Inspector:SetMode("Book");
            _tradeListsCall("HideInspectorButtons", Inspector);
        end;
    end);
    u2.AddRow(function() -- Line: 114
        -- upvalues: _extrasCall (ref), u2 (ref)
        _extrasCall("BeginBuild", u2);

        return nil;
    end);
    u2.AddRow(function() -- Line: 120
        return {
            TitleBar = {
                Name = "Sticker Index",
                Color = Color3.fromRGB(255, 249, 64)
            }
        };
    end);
    u2.AddRow(function() -- Line: 126
        -- upvalues: ScreenInfo (ref)
        local v8 = script.InboxDesc:Clone();
        ScreenInfo.ResizeGui(v8);

        return v8;
    end, {
        Center = true
    });
    local success, result = pcall(function() -- Line: 24
        local TradeLists = require(game.ReplicatedStorage.TradeLists);

        return TradeLists.TRADE_LISTS_ENABLED and TradeLists.STICKER_INDEX_ENABLED;
    end);

    if success then
        success = result == true;
    end;

    if success then
        u2.AddRow(function() -- Line: 135
            -- upvalues: _tradeListsCall (ref)
            local v9 = _tradeListsCall("MakeIndexRow");

            if not v9 then
                v9 = Instance.new("Frame");
                v9.BackgroundTransparency = 1;
                v9.Size = UDim2.new(0, 1, 0, 1);
            end;

            return v9;
        end, {
            Center = true
        });
    else
        u2.AddRow(function() -- Line: 147
            -- upvalues: _extrasCall (ref)
            return _extrasCall("MakeSearchRow");
        end, {
            Center = true
        });
    end;

    local CosmeticTypes = require(game.ReplicatedStorage.CosmeticTypes);
    local TileScale = ScreenInfo.GetTileScale();

    for _, v in ipairs({ {
            CosmeticType = "Cub Skin",
            Title = "Cub Skins"
        }, {
            CosmeticType = "Hive Skin",
            Title = "Hive Skins"
        }, {
            CosmeticType = "Voucher",
            Title = "Vouchers"
        }, {
            CosmeticType = "Sticker",
            Title = "Hive Stickers"
        } }) do
        local u10 = CosmeticTypes.Get(v.CosmeticType);
        u2.AddRow(function() -- Line: 187
            -- upvalues: ScreenInfo (ref), u10 (copy), v (copy), _extrasCall (ref)
            local v11 = script.TitleRowFrame:Clone();
            ScreenInfo.ResizeGui(v11);
            v11:FindFirstChild("CosmeticIcon" .. 1).Image = u10.Icon;
            v11:FindFirstChild("CosmeticIcon" .. 2).Image = u10.Icon;

            for _, v2 in ipairs({ v11.TextLabel, v11.TextLabel.TextLabel }) do
                v2.Text = v.Title;
            end;

            _extrasCall("MakeSectionBar", v11, v.CosmeticType);

            return v11;
        end, {
            Center = true
        });
        local CosmeticType = v.CosmeticType;
        u2.AddRow(function() -- Line: 251
            -- upvalues: ScreenInfo (ref), CosmeticTypes (copy), CosmeticType (copy), v (copy), _extrasCall (ref)
            local v12 = script.StackCountLabel:Clone();
            ScreenInfo.ResizeGui(v12);
            require(game.ReplicatedStorage.Stickers.StickerTypes);
            CosmeticTypes.GetStickersOfType(CosmeticType);
            local NumReal = CosmeticTypes.GetNumReal(v.CosmeticType);
            local Stickers = require(game.ReplicatedStorage.Stickers);
            local v13 = require(game.ReplicatedStorage.GetLocalPlayerStats)();
            local _, _, v14 = Stickers.GetTypesInBookMap(v13);
            v12.Text = "• You have " .. tostring(v14[v.CosmeticType] or 0) .. "/" .. NumReal .. " " .. v.Title .. " types in your Sticker Book";
            v12.TextScaled = true;
            _extrasCall("AddToSection", CosmeticType, v12);

            return v12;
        end, {
            Center = true,
            SkipPadY = true
        });
        u2.AddRow(function() -- Line: 276
            -- upvalues: ScreenInfo (ref), CosmeticTypes (copy), CosmeticType (copy), v (copy), _extrasCall (ref)
            local v15 = script.StackCountLabel:Clone();
            ScreenInfo.ResizeGui(v15);
            local StickerStack = require(game.ReplicatedStorage.StickerStack);
            local v16 = require(game.ReplicatedStorage.GetLocalPlayerStats)();
            local StickerStackMap = StickerStack.GetStickerStackMap(v16);
            require(game.ReplicatedStorage.Stickers.StickerTypes);
            local StickersOfType = CosmeticTypes.GetStickersOfType(CosmeticType);
            local v17 = 0;

            for _, v2 in ipairs(StickersOfType) do
                if StickerStackMap[v2] then
                    v17 = v17 + 1;
                end;
            end;

            local NumReal = CosmeticTypes.GetNumReal(v.CosmeticType);
            v15.Text = "• You have " .. tostring(v17) .. "/" .. NumReal .. " " .. v.Title .. " types in your Sticker Stack";
            v15.TextScaled = true;
            _extrasCall("AddToSection", CosmeticType, v15);

            return v15;
        end, {
            Center = true,
            SkipPadY = true
        });
        u2.AddRow(function() -- Line: 306
            -- upvalues: CosmeticTypes (copy), CosmeticType (copy), TileScale (copy), _tradeListsCall (ref), _extrasCall (ref), _inspectSticker (ref)
            local StickerTypes = require(game.ReplicatedStorage.Stickers.StickerTypes);
            local StickersOfType = CosmeticTypes.GetStickersOfType(CosmeticType);
            local v18 = {};

            for _, v2 in ipairs(StickersOfType) do
                local v19 = StickerTypes.Get(v2);

                if not (v19.Test or (v19.System or v19.HiddenFromIndex)) then
                    table.insert(v18, v19);
                end;
            end;

            table.sort(v18, function(p20, p21) -- Line: 319
                return p20.SortID < p21.SortID;
            end);
            local math_ceil_ret = math.ceil(#v18 / 5);
            local GuiGrid = require(game.ReplicatedStorage.Gui.GuiGrid);
            local v22 = 52 * TileScale;
            local u23 = GuiGrid.new({
                NumCols = 5,
                SimpleSlots = true,
                TileSize = Vector2.new(v22, v22),
                Stride = Vector2.new(1.1, 1.1),
                NumRows = math_ceil_ret
            });
            u23._StickerToTile = {};

            function u23.StickerToTile(p24, p25) -- Line: 340
                -- upvalues: u23 (copy)
                if type(p25) == "string" then
                    return u23._StickerToTile[p25];
                end;

                return u23._StickerToTile[p25:GetIDString()];
            end;

            u23:DrawGridLines(Color3.fromRGB(217, 205, 67), Color3.fromRGB(181, 171, 56));
            local StickerStack = require(game.ReplicatedStorage.StickerStack);
            local v26 = require(game.ReplicatedStorage.GetLocalPlayerStats)();
            local v27 = not v26 and {} or StickerStack.GetStickerStackMap(v26);
            local StickerFile = require(game.ReplicatedStorage.Stickers.StickerFile);
            local StickerTile = require(game.ReplicatedStorage.Gui.StickerTile);
            local success2, result2 = pcall(function() -- Line: 24
                local TradeLists = require(game.ReplicatedStorage.TradeLists);

                return TradeLists.TRADE_LISTS_ENABLED and TradeLists.STICKER_INDEX_ENABLED;
            end);

            if success2 then
                success2 = result2 == true;
            end;

            for _, v2 in ipairs(v18) do
                local v28 = StickerTile.new({
                    HideCosmeticIcon = true
                });
                local u29 = StickerFile.new();
                u29.TypeID = v2.ID;
                v28:SetStickerFile(u29);
                v28:GrowOnHover();
                v28:SetMouseoverText(v2.Name);

                if v27[v2.Name] then
                    v28:ShowCheckMark();
                end;

                if success2 then
                    _tradeListsCall("MarkIndexTile", v28, v2);
                end;

                v28:DoOnPress(function() -- Line: 395
                    -- upvalues: u29 (copy), success2 (copy), _tradeListsCall (ref)
                    local Inspector = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).GetInspector();

                    if not Inspector then
                        return;
                    end;

                    if Inspector.Sticker == u29 then
                        Inspector:ToggleOpen();
                    else
                        Inspector:SetSticker(u29);
                        Inspector:Open();
                    end;

                    if success2 then
                        _tradeListsCall("UpdateInspector", Inspector);
                    end;
                end);
                u23:AddTile(v28);
                _extrasCall("RegisterTile", CosmeticType, v2, u29, v28, _inspectSticker);
            end;

            _extrasCall("AddToSection", CosmeticType, u23.Obj);

            return u23.Obj;
        end, {
            Center = true
        });
    end;

    u2.AddRow(function() -- Line: 435
        -- upvalues: _extrasCall (ref)
        _extrasCall("FinishBuild");

        return nil;
    end);

    return u2;
end;

return v1;