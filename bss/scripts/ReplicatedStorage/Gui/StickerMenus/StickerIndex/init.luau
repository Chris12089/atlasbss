-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = nil;
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
Color3.fromRGB(27, 42, 53);

local function _getInspector() -- Line: 11
    return require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).GetInspector();
end;

function v1.GetMenu() -- Line: 18
    -- upvalues: u2 (ref)
    return u2;
end;

function v1.Create() -- Line: 22
    -- upvalues: u2 (ref), ScreenInfo (copy)
    local Color3_fromRGB_ret = Color3.fromRGB(255, 249, 64);
    u2 = require(game.ReplicatedStorage.Menus).Make("Sticker Index", Color3_fromRGB_ret);
    u2.DisplayName = "Sticker Index";
    u2.RowsUnsized = true;
    u2.ForceVerticalScrollBarVisible = true;
    u2.BackgroundTransparency = 0;
    u2.PreserverScrollPosition = true;
    u2.BlockMouse = true;
    u2.ContentColor = Color3.fromRGB(217, 205, 67);
    u2.DoOnOpen(function() -- Line: 42
        local Inspector = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).GetInspector();

        if Inspector then
            Inspector:SetMode("Index");
        end;
    end);
    u2.DoOnClose(function() -- Line: 49
        local Inspector = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).GetInspector();

        if Inspector then
            Inspector:SetMode("Book");
        end;
    end);
    u2.AddRow(function() -- Line: 57
        return {
            TitleBar = {
                Name = "Sticker Index",
                Color = Color3.fromRGB(255, 249, 64)
            }
        };
    end);
    u2.AddRow(function() -- Line: 63
        -- upvalues: ScreenInfo (ref)
        local v3 = script.InboxDesc:Clone();
        ScreenInfo.ResizeGui(v3);

        return v3;
    end, {
        Center = true
    });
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
        local u4 = CosmeticTypes.Get(v.CosmeticType);
        u2.AddRow(function() -- Line: 104
            -- upvalues: ScreenInfo (ref), u4 (copy), v (copy)
            local v5 = script.TitleRowFrame:Clone();
            ScreenInfo.ResizeGui(v5);
            v5:FindFirstChild("CosmeticIcon" .. 1).Image = u4.Icon;
            v5:FindFirstChild("CosmeticIcon" .. 2).Image = u4.Icon;

            for _, v2 in ipairs({ v5.TextLabel, v5.TextLabel.TextLabel }) do
                v2.Text = v.Title;
            end;

            return v5;
        end, {
            Center = true
        });
        local CosmeticType = v.CosmeticType;
        u2.AddRow(function() -- Line: 165
            -- upvalues: ScreenInfo (ref), CosmeticTypes (copy), CosmeticType (copy), v (copy)
            local v6 = script.StackCountLabel:Clone();
            ScreenInfo.ResizeGui(v6);
            require(game.ReplicatedStorage.Stickers.StickerTypes);
            CosmeticTypes.GetStickersOfType(CosmeticType);
            local NumReal = CosmeticTypes.GetNumReal(v.CosmeticType);
            local Stickers = require(game.ReplicatedStorage.Stickers);
            local v7 = require(game.ReplicatedStorage.GetLocalPlayerStats)();
            local _, _, v8 = Stickers.GetTypesInBookMap(v7);
            v6.Text = "• You have " .. tostring(v8[v.CosmeticType] or 0) .. "/" .. NumReal .. " " .. v.Title .. " types in your Sticker Book";
            v6.TextScaled = true;

            return v6;
        end, {
            Center = true,
            SkipPadY = true
        });
        u2.AddRow(function() -- Line: 188
            -- upvalues: ScreenInfo (ref), CosmeticTypes (copy), CosmeticType (copy), v (copy)
            local v9 = script.StackCountLabel:Clone();
            ScreenInfo.ResizeGui(v9);
            local StickerStack = require(game.ReplicatedStorage.StickerStack);
            local v10 = require(game.ReplicatedStorage.GetLocalPlayerStats)();
            local StickerStackMap = StickerStack.GetStickerStackMap(v10);
            require(game.ReplicatedStorage.Stickers.StickerTypes);
            local StickersOfType = CosmeticTypes.GetStickersOfType(CosmeticType);
            local v11 = 0;

            for _, v2 in ipairs(StickersOfType) do
                if StickerStackMap[v2] then
                    v11 = v11 + 1;
                end;
            end;

            local NumReal = CosmeticTypes.GetNumReal(v.CosmeticType);
            v9.Text = "• You have " .. tostring(v11) .. "/" .. NumReal .. " " .. v.Title .. " types in your Sticker Stack";
            v9.TextScaled = true;

            return v9;
        end, {
            Center = true,
            SkipPadY = true
        });
        u2.AddRow(function() -- Line: 216
            -- upvalues: CosmeticTypes (copy), CosmeticType (copy), TileScale (copy)
            local StickerTypes = require(game.ReplicatedStorage.Stickers.StickerTypes);
            local StickersOfType = CosmeticTypes.GetStickersOfType(CosmeticType);
            local v12 = {};

            for _, v2 in ipairs(StickersOfType) do
                local v13 = StickerTypes.Get(v2);

                if not (v13.Test or (v13.System or v13.HiddenFromIndex)) then
                    table.insert(v12, v13);
                end;
            end;

            table.sort(v12, function(p14, p15) -- Line: 229
                return p14.SortID < p15.SortID;
            end);
            local math_ceil_ret = math.ceil(#v12 / 5);
            local GuiGrid = require(game.ReplicatedStorage.Gui.GuiGrid);
            local v16 = 52 * TileScale;
            local u17 = GuiGrid.new({
                NumCols = 5,
                SimpleSlots = true,
                TileSize = Vector2.new(v16, v16),
                Stride = Vector2.new(1.1, 1.1),
                NumRows = math_ceil_ret
            });
            u17._StickerToTile = {};

            function u17.StickerToTile(p18, p19) -- Line: 250
                -- upvalues: u17 (copy)
                if type(p19) == "string" then
                    return u17._StickerToTile[p19];
                end;

                return u17._StickerToTile[p19:GetIDString()];
            end;

            u17:DrawGridLines(Color3.fromRGB(217, 205, 67), Color3.fromRGB(181, 171, 56));
            local StickerStack = require(game.ReplicatedStorage.StickerStack);
            local v20 = require(game.ReplicatedStorage.GetLocalPlayerStats)();
            local v21 = not v20 and {} or StickerStack.GetStickerStackMap(v20);
            local StickerFile = require(game.ReplicatedStorage.Stickers.StickerFile);
            local StickerTile = require(game.ReplicatedStorage.Gui.StickerTile);

            for _, v2 in ipairs(v12) do
                local v22 = StickerTile.new({
                    HideCosmeticIcon = true
                });
                local u23 = StickerFile.new();
                u23.TypeID = v2.ID;
                v22:SetStickerFile(u23);
                v22:GrowOnHover();
                v22:SetMouseoverText(v2.Name);

                if v21[v2.Name] then
                    v22:ShowCheckMark();
                end;

                v22:DoOnPress(function() -- Line: 299
                    -- upvalues: u23 (copy)
                    local Inspector = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).GetInspector();

                    if not Inspector then
                        return;
                    end;

                    if Inspector.Sticker == u23 then
                        Inspector:ToggleOpen();

                        return;
                    end;

                    Inspector:SetSticker(u23);
                    Inspector:Open();
                end);
                u17:AddTile(v22);
            end;

            return u17.Obj;
        end, {
            Center = true
        });
    end;

    return u2;
end;

return v1;