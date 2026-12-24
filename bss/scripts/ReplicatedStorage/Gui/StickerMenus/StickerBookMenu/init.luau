-- Decompiled with Potassium's decompiler.

local u1 = {};
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local Menus = require(game.ReplicatedStorage.Menus);
local Stickers = require(game.ReplicatedStorage.Stickers);
local StickerFile = require(game.ReplicatedStorage.Stickers.StickerFile);
local Color3_fromRGB_ret = Color3.fromRGB(217, 205, 67);
local TileScale = ScreenInfo.GetTileScale();
local UDim2_new_ret = UDim2.new(0, 320 * TileScale, 0, 80 * TileScale);

local function getStats() -- Line: 18
    return require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
end;

local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = -1;
local u9 = nil;
local u10 = nil;
local u11 = nil;

function u1.GetInbox() -- Line: 41
    -- upvalues: u5 (ref)
    return u5;
end;

function u1.Create() -- Line: 47
    -- upvalues: u10 (ref), u11 (ref), u2 (ref), Menus (copy), Color3_fromRGB_ret (copy), Stickers (copy), u1 (copy), TileScale (copy), u4 (ref), u5 (ref), u3 (ref), ScreenInfo (copy), u7 (ref), u9 (ref), u8 (ref)
    require(game.ReplicatedStorage.Events).ClientListen("StickerIgnoredRequest", function() -- Line: 50
        -- upvalues: u10 (ref), u11 (ref)
        print("request IGNORED");
        u10 = nil;
        u11 = nil;
    end);
    u2 = Menus.Make("Sticker Book", Color3_fromRGB_ret);
    u2.HasTab = false;
    u2.Decal = "rbxassetid://1436824376";
    u2.BackgroundTransparency = 0;
    u2.BlockMouse = true;
    Color3_fromRGB_ret:lerp(Color3.fromRGB(255, 255, 255), 0.25);
    require(game.ReplicatedStorage.ClientStatCache):OnRefresh(function(p12) -- Line: 70
        -- upvalues: Stickers (ref), u1 (ref)
        Stickers.InitializePlayerStatClasses(p12);
        u1.FullUpdate();
    end);
    u2.DoOnConstruct(function() -- Line: 76
        -- upvalues: u2 (ref), Color3_fromRGB_ret (ref), TileScale (ref), u4 (ref), u1 (ref), u5 (ref), u3 (ref)
        u2.Frame.Content.BackgroundColor3 = Color3_fromRGB_ret;
        local UDim2_new_ret2 = UDim2.new(1, 12 * TileScale, 0, 25 * TileScale);
        local v13 = UDim2_new_ret2 - UDim2.new(0, 200 * TileScale, 0, -100 * TileScale);
        u4 = require(script.Parent.StickerInspector).new({
            PosOpen = UDim2_new_ret2,
            PosClosed = v13
        });
        u2.StickerInspector = u4;
        u1.StickerInspector = u4;
        local Obj = u4.Obj;
        Obj.Parent = u2.Frame.Backstage;
        Obj.Position = UDim2_new_ret2;
        local UDim2_new_ret3 = UDim2.new(1, 12 * TileScale, 0, 270 * TileScale);
        local v14 = UDim2_new_ret3 - UDim2.new(0, 300 * TileScale, 0, 0);
        u5 = require(script.Parent.StickerInbox).new(UDim2_new_ret3, v14, u4);
        local Obj2 = u5.Obj;
        Obj2.Parent = u2.Frame.Backstage;
        Obj2.Position = v14;
        local u15 = nil;
        u4:DoOnAssignSticker(function() -- Line: 113
            -- upvalues: u4 (ref), u3 (ref), u15 (ref), u5 (ref)
            if u4.Mode == "Index" then
                return;
            end;

            if not u3 then
                return;
            end;

            if not u3.SlotIndicator then
                return;
            end;

            u3.SlotIndicator:SetSticker(u4.Sticker);

            if u15 then
                u15:HideDiscardButton();
                u15:HideClaimButton();
                u15 = nil;
            end;

            local IDString = u4.Sticker:GetIDString();
            local v16 = u3._StickerToTile[IDString];
            local v17;

            if v16 or not (u5 and (u5.Grid and u5.Grid._StickerToTile)) then
                v17 = false;
            else
                v16 = u5.Grid._StickerToTile[IDString];

                if v16 == nil then
                    v17 = false;
                else
                    v17 = true;
                end;
            end;

            if v16 then
                v16:ShowDiscardButton();

                if v17 then
                    v16:ShowClaimButton();
                end;
            end;

            u15 = v16;
        end);
    end);
    u2.AddRow(function() -- Line: 171
        return {
            TitleBar = {
                Name = "Sticker Book",
                Color = Color3.fromRGB(255, 249, 64)
            }
        };
    end);
    u2.AddRow(function() -- Line: 177
        -- upvalues: ScreenInfo (ref), u2 (ref), u7 (ref), u9 (ref), u1 (ref), u4 (ref), u5 (ref), u11 (ref), u10 (ref), Stickers (ref), u8 (ref)
        local v18 = script.InfoFrame:Clone();
        ScreenInfo.ResizeGui(v18);

        local function assignButton(p19, u20) -- Line: 181
            -- upvalues: u2 (ref)
            local u21 = false;
            p19.MouseButton1Click:Connect(function() -- Line: 183
                -- upvalues: u21 (ref), u2 (ref), u20 (copy)
                if u21 then
                    return;
                end;

                u21 = true;

                if u2:ChildIsOpen() then
                    return;
                end;

                u20();
                task.wait(0.1);
                u21 = false;
            end);
        end;

        u7 = v18:FindFirstChild("ButtonInbox", true);
        u9 = v18:FindFirstChild("SlotsNumberLabel", true);
        u1.UpdateSlotsLabel();
        local ButtonTop = v18:FindFirstChild("ButtonIndex", true).ButtonTop;

        local function u22() -- Line: 202
            -- upvalues: u4 (ref), u5 (ref)
            require(game.ReplicatedStorage.Gui.StickerMenus.StickerIndex).GetMenu().Open();

            if u4 then
                u4:Close();
            end;

            if u5 then
                u5:Close();
            end;
        end;

        local u23 = false;
        ButtonTop.MouseButton1Click:Connect(function() -- Line: 183
            -- upvalues: u23 (ref), u2 (ref), u22 (copy)
            if u23 then
                return;
            end;

            u23 = true;

            if u2:ChildIsOpen() then
                return;
            end;

            u22();
            task.wait(0.1);
            u23 = false;
        end);

        local function u24() -- Line: 214
            -- upvalues: u5 (ref)
            if not u5 then
                return;
            end;

            u5:ToggleOpen();
        end;

        local u25 = false;
        u7.ButtonTop.MouseButton1Click:Connect(function() -- Line: 183
            -- upvalues: u25 (ref), u2 (ref), u24 (copy)
            if u25 then
                return;
            end;

            u25 = true;

            if u2:ChildIsOpen() then
                return;
            end;

            u24();
            task.wait(0.1);
            u25 = false;
        end);
        local ButtonTop2 = v18:FindFirstChild("ButtonPeelAll", true).ButtonTop;

        local function u26() -- Line: 221
            -- upvalues: u1 (ref)
            if not require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad() then
                return;
            end;

            if require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Peel all Stickers off your Hive and return them to the Sticker Book?", true) then
                u1.PeelAllStickers();
            end;
        end;

        local u27 = false;
        ButtonTop2.MouseButton1Click:Connect(function() -- Line: 183
            -- upvalues: u27 (ref), u2 (ref), u26 (copy)
            if u27 then
                return;
            end;

            u27 = true;

            if u2:ChildIsOpen() then
                return;
            end;

            u26();
            task.wait(0.1);
            u27 = false;
        end);
        local ButtonTop3 = v18:FindFirstChild("ButtonSort", true).ButtonTop;

        local function u28() -- Line: 238
            -- upvalues: u11 (ref)
            if not require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad() then
                return;
            end;

            if u11 then
                return;
            end;

            u11 = true;
            print("SENDING sort request");
            require(game.ReplicatedStorage.Events).ClientCall("StickerBookSort");
        end;

        local u29 = false;
        ButtonTop3.MouseButton1Click:Connect(function() -- Line: 183
            -- upvalues: u29 (ref), u2 (ref), u28 (copy)
            if u29 then
                return;
            end;

            u29 = true;

            if u2:ChildIsOpen() then
                return;
            end;

            u28();
            task.wait(0.1);
            u29 = false;
        end);
        local ButtonTop4 = v18:FindFirstChild("ButtonUpgrade", true).ButtonTop;

        local function u35() -- Line: 249
            -- upvalues: u10 (ref), Stickers (ref)
            if u10 then
                return;
            end;

            local v30 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();

            if not v30 then
                return;
            end;

            local BookUpgradeCostForPlayer, v31 = Stickers.GetBookUpgradeCostForPlayer(v30);

            if not BookUpgradeCostForPlayer then
                require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("You\'ve already unlocked the maximum Sticker Book size.");

                return;
            end;

            local v32 = Stickers.START_BOOK_SIZE + Stickers.BOOK_EXPANSION_SIZE * v31;
            local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

            if not require(game.ReplicatedStorage.ItemPackages).PlayerHas({
                Category = "Eggs",
                Type = "Ticket",
                Amount = BookUpgradeCostForPlayer
            }, v30) then
                local v33 = "You need " .. NumberCommas(BookUpgradeCostForPlayer) .. " Tickets to expand to " .. v32 .. " slots.";
                require(game.ReplicatedStorage.Gui.MessagePromptBox).Show(v33);

                return;
            end;

            local v34 = "Expand to " .. v32 .. " slots for " .. NumberCommas(BookUpgradeCostForPlayer) .. " Tickets?";

            if not require(game.ReplicatedStorage.Gui.QuestionBox).Ask(v34) then
                return;
            end;

            u10 = true;
            require(game.ReplicatedStorage.Events).ClientCall("StickerBookExpand");
        end;

        local u36 = false;
        ButtonTop4.MouseButton1Click:Connect(function() -- Line: 183
            -- upvalues: u36 (ref), u2 (ref), u35 (copy)
            if u36 then
                return;
            end;

            u36 = true;

            if u2:ChildIsOpen() then
                return;
            end;

            u35();
            task.wait(0.1);
            u36 = false;
        end);
        local v37 = u8 == -1 and require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();

        if v37 then
            local v38 = v37.Totals.Stickers.AddedToInbox or 0;

            if #v37.Stickers.Inbox <= 0 then
                u8 = v38;
            end;
        end;

        u1.UpdateInboxAlertIcon();

        return v18;
    end);
    u2.AddRow(function() -- Line: 315
        -- upvalues: u1 (ref)
        return u1.CreateStickerGrid(true);
    end);
    u2.DoOnOpen(function() -- Line: 322
    end);
    u2.DoOnClose(function() -- Line: 328
        -- upvalues: u3 (ref), u4 (ref), u5 (ref)
        if u3 then
            u3:Destroy();
            u3 = nil;
        end;

        u4:Close();
        u5:Close();
    end);

    return u2;
end;

function u1.RegisterInboxOpened() -- Line: 343
    -- upvalues: u8 (ref), u7 (ref)
    local v39 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();

    if not v39 then
        return;
    end;

    if not v39.Totals.Stickers then
        v39.Totals.Stickers = {
            AddedToInbox = 0
        };
    end;

    u8 = v39.Totals.Stickers.AddedToInbox or 0;
    u7.AlertLabel.Visible = false;
end;

function u1.UpdateInboxAlertIcon() -- Line: 360
    -- upvalues: u8 (ref), u7 (ref)
    local v40 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();

    if not v40 then
        return;
    end;

    if not v40.Totals.Stickers then
        v40.Totals.Stickers = {
            AddedToInbox = 0
        };
    end;

    if (v40.Totals.Stickers.AddedToInbox or 0) <= u8 then
        return;
    end;

    if u7 == nil or u7.Parent == nil then
        return;
    end;

    u7.AlertLabel.Visible = true;
end;

function u1.StickerToSlot(p41) -- Line: 384
    -- upvalues: u3 (ref)
    local IDString = p41:GetIDString();
    local v42 = u3._StickerToTile[IDString];

    if v42 then
        return v42.Slot;
    end;

    return nil;
end;

function u1.UpdateSlotIndicator(p43) -- Line: 394
    -- upvalues: u3 (ref)
    if not u3 then
        return;
    end;

    u3.SlotIndicator:SetSlot(p43);
end;

function u1.StickerFileToIconTransparency(p44) -- Line: 425
    return p44:IsPlaced() and 0.75 or 0;
end;

function u1.ScreenPointToBookSlot(p45) -- Line: 434
    -- upvalues: u3 (ref)
    local AbsolutePosition = u3.Obj.AbsolutePosition;
    local v46 = Vector2.new(p45.X, p45.Y) - AbsolutePosition;

    return math.ceil(v46.X / (u3.StrideX * u3.TileSize.X)), math.ceil(v46.Y / (u3.StrideY * u3.TileSize.Y));
end;

function u1.GetGrid() -- Line: 448
    -- upvalues: u3 (ref)
    return u3;
end;

function u1.MoveStickerToSlot(p47, p48, p49) -- Line: 454
    -- upvalues: u3 (ref), Stickers (copy)
    if p48 < 1 or (u3.NumCols < p48 or (p49 < 1 or u3.NumRows < p49)) then
        warn("StickerBookMenu.MoveStickerToSlot: slot out of range");

        return false;
    end;

    local _ = p47.BookIndex;
    local BookXY, v50 = p47:GetBookXY();

    if BookXY == p48 and v50 == p49 then
        return false;
    end;

    local Slot = u3:GetSlot(BookXY, v50);
    local Slot2 = u3:GetSlot(p48, p49);
    local v51 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
    local BookSize = Stickers.GetPlayerData(v51).BookSize;
    local Index = Slot.Index;

    if Index <= 0 or BookSize < Index then
        warn("StickerBookMenu.MoveStickerToSlot: grid slot1 has invalid index ", Index);

        return false;
    end;

    local Index2 = Slot2.Index;

    if Index2 <= 0 or BookSize < Index2 then
        warn("StickerBookMenu.MoveStickerToSlot: grid slot2 has invalid index ", Index2);

        return false;
    end;

    local Tile = Slot:GetTile();
    local Tile2 = Slot2:GetTile();
    Slot:RemoveTile(true);
    Slot2:RemoveTile(true);

    if Tile then
        Slot2:SetTile(Tile, true);
        Tile.StickerFile.BookIndex = Index2;
        Tile.DragManager.PinParent = Slot2.Content;
        Tile.DragManager:TweenToPin();
    end;

    if Tile2 then
        Slot:SetTile(Tile2, true);
        Tile2.StickerFile.BookIndex = Index;
        Tile2.DragManager.PinParent = Slot.Content;
        Tile2.DragManager:TweenToPin();
    end;

    return true;
end;

function u1.CreateStickerTile(u52, p53) -- Line: 522
    -- upvalues: u3 (ref), u1 (copy), u4 (ref), u2 (ref)
    if p53 or u3 then
        local u54 = require(game.ReplicatedStorage.Gui.StickerTile).new();
        u54:SetStickerFile(u52);
        u54:SetImageTransparency(u1.StickerFileToIconTransparency(u52));
        local v55, v56 = u3:IndexToSlot(u52.BookIndex);

        if u3.NumCols < v55 or u3.NumRows < v56 then
            print("OUT OF BOUNDS sticker ", u52:GetTypeName());
            print("tx", v55, "ty", v56);
        end;

        u3:AddTile(u54, v55, v56);
        local Slot = u54:GetSlot();

        if not Slot then
            warn("no grid slot at ", v55, ",", v56, debug.traceback());

            return nil;
        end;

        Slot:GrabTile();
        local Obj = Slot.Obj;

        if not Obj then
            return nil;
        end;

        local Obj2 = u54.Obj;
        Obj2.Size = Obj.Size;
        local _ = Obj2.Size;
        local ImageObj = u54:GetImageObj();
        local StickerPlacer = require(game.ReplicatedStorage.Stickers.StickerPlacer);
        local LocalBees = require(game.ReplicatedStorage.LocalAnimation.LocalBees);

        local function v58(p57) -- Line: 611
            -- upvalues: u54 (copy), StickerPlacer (copy), LocalBees (copy), u1 (ref), u52 (copy)
            u54:OnDragStart();
            StickerPlacer.MakeCanvasSurfacesVisible();
            LocalBees.HideBeesFolder();
            local _, _ = u1.ScreenPointToBookSlot(p57);
            local _ = u52.BookIndex;
        end;

        local u59 = nil;

        local function v61(p60) -- Line: 630
            -- upvalues: u59 (ref), StickerPlacer (copy), u52 (copy), u54 (copy)
            u59 = StickerPlacer.PreviewPart(u52, p60, u54);
            u54:SetImageTransparency(u59 == nil and 0.5 or 1);
        end;

        local u62 = nil;

        local function v69(p63) -- Line: 644
            -- upvalues: u54 (copy), StickerPlacer (copy), LocalBees (copy), u1 (ref), u52 (copy), u59 (ref), u62 (ref)
            u54:OnDragEnd();
            StickerPlacer.MakeCanvasSurfacesInvisible();
            LocalBees.ShowBeesFolder();
            local v64, v65 = u1.ScreenPointToBookSlot(p63);
            local v66 = u1.MoveStickerToSlot(u52, v64, v65);
            u54:SetImageTransparency((u1.StickerFileToIconTransparency(u52)));

            if v66 then
                local v67 = u1.StickerToSlot(u52);
                u1.UpdateSlotIndicator(v67);
                require(game.ReplicatedStorage.Events).ClientCall("StickerBookMove", u52);

                if u59 ~= nil then
                    u59:Destroy();
                    u59 = nil;
                end;

                return;
            end;

            local _, v68 = StickerPlacer.AttemptPlacement(u52, nil, u54);

            if u54.HiddenForPopUp then
                u54.HiddenForPopUp = nil;

                function u62.DoPostReturnToPinOnce() -- Line: 686
                    -- upvalues: u54 (ref)
                    print("post return to pin");

                    if not u54.Obj then
                        return;
                    end;

                    u54.Obj.Visible = true;
                end;
            end;

            if not v68 and u59 ~= nil then
                u59:Destroy();
                u59 = nil;
            end;

            u54:SetImageTransparency(u1.StickerFileToIconTransparency(u52));
        end;

        local u70 = nil;

        local function v72(p71) -- Line: 712
            -- upvalues: u70 (ref), u54 (copy), u4 (ref)
            if u70 == u54.StickerFile then
                u4:ToggleOpen();

                return;
            end;

            u70 = u54.StickerFile;
            u4:SetSticker(u54.StickerFile);
            u4:Open();
        end;

        local function v74(p73) -- Line: 724
            -- upvalues: u70 (ref), u4 (ref), u54 (copy), u3 (ref)
            u70 = u4.Sticker;
            u4:SetSticker(u54.StickerFile);
            u3.SlotIndicator:Show();
        end;

        u62 = require(game.ReplicatedStorage.Gui.DragManager).new(Obj2, {
            ScalableLayer = ImageObj,

            Menu = function() -- Line: 734, Name: Menu
                -- upvalues: u2 (ref)
                return u2;
            end,

            OnStart = v58,
            OnUpdate = v61,
            OnPress = v74,
            OnClick = v72,
            OnEnd = v69
        });
        u54.DragManager = u62;
        u3._StickerToTile[u52:GetIDString()] = u54;
        u54:DoOnDestroy(function() -- Line: 746
            -- upvalues: u52 (copy), u3 (ref), u54 (copy)
            local IDString = u52:GetIDString();
            local v75 = u3._StickerToTile[IDString];

            if v75 and v75 == u54 then
                u3._StickerToTile[IDString] = nil;
            end;
        end);

        return u54;
    end;
end;

function u1.CreateStickerGrid(p76) -- Line: 761
    -- upvalues: TileScale (copy), u3 (ref), UDim2_new_ret (copy), u1 (copy), StickerFile (copy), u6 (ref), u4 (ref), u5 (ref)
    local v77 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
    local math_ceil_ret = math.ceil(v77.Stickers.BookSize / 4);
    local GuiGrid = require(game.ReplicatedStorage.Gui.GuiGrid);
    local v78 = 56 * TileScale;
    u3 = GuiGrid.new({
        NumCols = 4,
        SimpleSlots = true,
        TileSize = Vector2.new(v78, v78),
        Stride = Vector2.new(1.15, 1.15),
        NumRows = math_ceil_ret
    });
    u3._StickerToTile = {};

    function u3.StickerToTile(p79, p80) -- Line: 785
        -- upvalues: u3 (ref)
        if type(p80) == "string" then
            return u3._StickerToTile[p80];
        end;

        return u3._StickerToTile[p80:GetIDString()];
    end;

    u3:DrawGridLines(Color3.fromRGB(217, 205, 67), Color3.fromRGB(181, 171, 56));
    local Obj = u3:GetObj();
    local Offset = UDim2_new_ret.X.Offset;
    local Offset2 = Obj.Size.Y.Offset;

    for _, v in ipairs(v77.Stickers.Book) do
        u1.CreateStickerTile(StickerFile.FromData(v), u3);
    end;

    local u81 = require(script.Parent.SlotIndicator).new();
    u6 = u81;
    u81:AddGrid(u3);
    u3.SlotIndicator = u81;
    u4.SlotIndicator = u81;
    u5.SlotIndicator = u81;
    u81:DoOnDestroy(function() -- Line: 839
        -- upvalues: u3 (ref), u81 (copy), u4 (ref), u5 (ref), u6 (ref)
        if u3 and (u3.SlotIndicator == u81 and u3.Obj.Parent ~= nil) then
            local v82 = u4 and u4.SlotIndicator == u81;
            local v83 = u5 and u5.SlotIndicator == u81;
            local v84 = require(script.Parent.SlotIndicator).new();
            u6 = v84;
            v84:AddGrid(u3);
            u3.SlotIndicator = v84;

            if u5 and v83 then
                u5.SlotIndicator = v84;
                v84:AddGrid(u5.Grid);
            end;

            if v82 then
                u4.SlotIndicator = v84;
            end;
        end;
    end);

    if not p76 then
        return u3;
    end;

    local Frame = Instance.new("Frame");
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.new(0, Offset, 0, Offset2);
    Obj.Parent = Frame;
    Obj.Position = UDim2.new(0, 21 * TileScale, 0, 0);

    return Frame;
end;

function u1.UpdateSlotsLabel() -- Line: 904
    -- upvalues: u9 (ref)
    if not u9 then
        return;
    end;

    local v85 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
    u9.Text = #v85.Stickers.Book .. " / " .. v85.Stickers.BookSize;
end;

function u1.PeelAllStickers() -- Line: 920
    -- upvalues: u4 (ref), u1 (copy)
    local v86 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();

    if not v86 then
        return;
    end;

    local v87 = false;

    for _, v in pairs(v86.Stickers.Book) do
        if v:IsPlaced() and v:GetCosmeticTypeDef().MassPeelable then
            v:Peel();
            v87 = true;
        end;
    end;

    if u4 then
        u4:Update();
    end;

    u1.FullUpdate();

    if v87 then
        require(game.ReplicatedStorage.Events).ClientCall("StickerPeelAll");
    end;
end;

function u1.UpdateSticker(p88, p89) -- Line: 975
    -- upvalues: u3 (ref), u1 (copy), Stickers (copy), u5 (ref), u4 (ref)
    if not u3 then
        return;
    end;

    u1.UpdateInboxAlertIcon();
    u1.UpdateSlotsLabel();
    local v90 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
    local v91;

    if p89 then
        v91 = p88;
    else
        v91 = Stickers.GetFileFromPlayerStats(v90, p88);

        if not v91 then
            return;
        end;
    end;

    local v92 = false;
    local v93 = nil;

    for _, v in ipairs({ u3, u5.Grid }) do
        v93 = v:StickerToTile(v91);

        if v93 then
            v92 = v == u3;
            break;
        end;
    end;

    if v92 and not p89 then
        p89 = v91.BookIndex == 0;
    end;

    if v93 and (u4.Sticker and u4.Sticker:Equals(v91)) then
        u3.SlotIndicator:SetSlot(v93.Slot);

        if p89 then
            u4:Close();
        else
            u4:Update();
        end;
    end;

    if p89 then
        if v93 then
            if v93.Slot and v93.Slot == u3.SlotIndicator.Slot then
                u3.SlotIndicator:SetSlot(nil);
            end;

            v93:Destroy();
        end;

        return;
    end;

    if not v93 then
        if p88.BookIndex ~= 0 then
            u1.CreateStickerTile(v91);

            return;
        end;

        u5:CreateStickerTile(v91, 1);

        return;
    end;

    v93:SetStickerFile(v91);
    v93:SetImageTransparency(u1.StickerFileToIconTransparency(v91));

    if not v93.Slot or v91.BookIndex ~= v93.Slot.Index then
        local X = v91:GetX();
        local Y = v91:GetY();
        u1.MoveStickerToSlot(v91, X, Y);
    end;
end;

function u1.UpdateStickerOld(p94, p95) -- Line: 1103
    -- upvalues: u3 (ref), Stickers (copy), u4 (ref), u1 (copy)
    if not u3 then
        return;
    end;

    local v96 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();

    if not p95 then
        p94 = Stickers.GetFileFromPlayerStats(v96, p94);

        if not p94 then
            return;
        end;
    end;

    local v97 = p94.BookIndex == 0;
    local v98 = u4.Sticker and u4.Sticker:Equals(p94) and u1.StickerToSlot(p94);

    if v98 then
        u1.UpdateSlotIndicator(v98);

        if v97 then
            u4:Close();
        else
            u4:Update();
        end;
    end;

    local v99 = u3:StickerToTile(p94);
    local v100 = nil;

    if v99 then
        v100 = v99.Slot;
    else
        for _, v in pairs(u3.SlotArray) do
            local Tile = v:GetTile();

            if Tile then
                local StickerFile2 = Tile.StickerFile;

                if StickerFile2 and StickerFile2:Equals(p94) then
                    v100 = v;
                    v99 = Tile;
                    break;
                end;
            end;
        end;
    end;

    if v97 then
        if v99 then
            print("destroying tile");

            if v99.Slot == u3.SlotIndicator.Slot then
                u1.UpdateSlotIndicator(nil);
            end;

            v99:Destroy();
        end;

        return;
    end;

    if not v99 then
        u1.CreateStickerTile(p94);

        return;
    end;

    v99:SetStickerFile(p94);
    v99:SetImageTransparency(u1.StickerFileToIconTransparency(p94));

    if p94.BookIndex ~= v100.Index then
        local X = p94:GetX();
        local Y = p94:GetY();
        u1.MoveStickerToSlot(p94, X, Y);
    end;
end;

function u1.UpdateStickers(p101) -- Line: 1213
end;

function u1.FullUpdate() -- Line: 1221
    -- upvalues: u11 (ref), u10 (ref), u1 (copy), u3 (ref), TileScale (copy), u2 (ref), u4 (ref), u5 (ref)
    u11 = nil;
    u10 = nil;
    u1.UpdateInboxAlertIcon();
    u1.UpdateSlotsLabel();

    if u3 then
        local v102 = u3;
        local v103 = u1.CreateStickerGrid();
        v103.Obj.Parent = v102.Obj.Parent;
        v103.Obj.Position = UDim2.new(0, 21 * TileScale, 0, 0);
        v102:Destroy();

        if u2.Canvas then
            u2.Canvas.CanvasSize = UDim2.new(1, 0, 0, u2.Canvas.CanvasSize.Y.Offset + (v103.Obj.Size.Y.Offset - v102.Obj.Size.Y.Offset));
        end;
    end;

    if u4 then
        u4:Update();
    end;

    if u5 then
        u5:FullUpdate();
    end;
end;

function u1.Open() -- Line: 1261
    -- upvalues: u2 (ref)
    if not u2 then
        return;
    end;

    u2.OpenWithParent();
end;

function u1.OpenToInspectSticker(u104) -- Line: 1269
    -- upvalues: u2 (ref), u5 (ref), u1 (copy), u4 (ref)
    if not u2 then
        return;
    end;

    u2.OpenWithParent();
    task.spawn(function() -- Line: 1275
        -- upvalues: u104 (copy), u5 (ref), u1 (ref), u4 (ref)
        task.wait();

        if u104:IsInInbox() then
            u5:Open();
            u5:ScrollToSticker(u104);
        else
            u1.ScrollToSticker(u104);
        end;

        u4:Open();
        u4:SetSticker(u104, true);
    end);
end;

function u1.ScrollToSticker(p105) -- Line: 1317
    -- upvalues: u3 (ref), u2 (ref)
    if not u3 then
        return;
    end;

    local v106 = u3:StickerToTile(p105);

    if not v106 then
        return;
    end;

    local math_clamp_ret = math.clamp(v106.Obj.AbsolutePosition.Y - u2.Canvas.AbsolutePosition.Y, 0, u2.Canvas.CanvasSize.Y.Offset);
    u2.Canvas.CanvasPosition = Vector2.new(0, math_clamp_ret);
end;

function u1.PromptRedeem(p107, p108) -- Line: 1335
    if not p107 then
        return false;
    end;

    local RedeemPromptMessage = p107:GetTypeDef().RedeemPromptMessage;
    local QuestionBox = require(game.ReplicatedStorage.Gui.QuestionBox);

    if not QuestionBox.Ask(RedeemPromptMessage) then
        return false;
    end;

    if not QuestionBox.Ask("⚠️ Redeeming this will permanently remove the Voucher. Continue? ⚠️") then
        return false;
    end;

    require(game.ReplicatedStorage.Events).ClientCall("StickerRedeemVoucher", p107, true);

    return true;
end;

function u1.PromptDiscard(p109, p110) -- Line: 1359
    -- upvalues: u1 (copy)
    if not p109 then
        return false;
    end;

    local QuestionBox = require(game.ReplicatedStorage.Gui.QuestionBox);
    local CosmeticType = p109:GetCosmeticType();

    if CosmeticType == "Voucher" then
        if p109:GetDupeFlag() then
            if not QuestionBox.Ask("This Voucher ID has already been redeemed. Discard voucher?") then
                return false;
            end;

            require(game.ReplicatedStorage.Events).ClientCall("StickerDiscard", p109, false);

            return true;
        end;

        local ClientStatTools = require(game.ReplicatedStorage.ClientStatTools);
        local TypeName = p109:GetTypeName();

        if TypeName == "Ticket Voucher" then
            local RedeemCooldown = p109:GetTypeDef().RedeemCooldown;
            local v111, v112 = ClientStatTools.CheckCooldown("RedeemedTicket Voucher", RedeemCooldown);

            if not v111 then
                local v113 = v112 + RedeemCooldown - workspace:GetServerTimeNow();
                local v114 = "You must wait " .. require(game.ReplicatedStorage.TimeString)(v113) .. " to redeem another " .. TypeName .. ". Discard the voucher instead?";

                if not QuestionBox.Ask(v114) then
                    return false;
                end;

                if not QuestionBox.Ask("⚠️ You can still redeem this later. Are you sure you want to discard it? ⚠️") then
                    return false;
                end;

                if not QuestionBox.Ask("⚠️ Are you ABSOLUTELY sure you want to DISCARD it??? ⚠️") then
                    return false;
                end;

                require(game.ReplicatedStorage.Events).ClientCall("StickerDiscard", p109, false);

                return true;
            end;
        end;

        local TypeDef = p109:GetTypeDef();

        if ClientStatTools.CheckReqs(TypeDef.RedeemReqs) then
            return u1.PromptRedeem(p109, p110);
        end;
    end;

    local v115 = "Permanently discard " .. p109:GetDisplayName() .. "?";

    if not QuestionBox.Ask(v115) then
        return false;
    end;

    if CosmeticType ~= "Sticker" then
        local v116 = "⚠️ You are about to discard a " .. p109:GetCosmeticType() .. ". Continue? ⚠️";

        if not QuestionBox.Ask(v116) then
            return false;
        end;

        local v117 = "⚠️ Are you REALLY sure you want to discard the " .. p109:GetDisplayName() .. "? ⚠️";

        if not QuestionBox.Ask(v117) then
            return false;
        end;

        local v118 = "⚠️ Ok, well, last chance to back out. Discard " .. p109:GetDisplayName() .. "? ⚠️";

        if not QuestionBox.Ask(v118) then
            return false;
        end;
    end;

    require(game.ReplicatedStorage.Events).ClientCall("StickerDiscard", p109, false);

    return true;
end;

function u1.PressButtonClaimFromInbox(p119) -- Line: 1463
    -- upvalues: u4 (ref)
    local Stickers2 = require(game.ReplicatedStorage.Stickers);
    local v120 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
    local v121 = Stickers2.PlayerStatsToFirstEmptyBookIndex(v120);

    if not v121 then
        require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("Your Sticker Book is full.");

        return;
    end;

    if not Stickers2.MoveStickerFromInboxToBook(v120, p119, v121) then
        return;
    end;

    require(game.ReplicatedStorage.Events).ClientCall("StickerClaimFromInbox", p119);
    local StickerBookMenu = require(script.Parent.StickerBookMenu);
    local Inbox = StickerBookMenu.GetInbox();
    local v122 = Inbox and Inbox:StickerToTile(p119);

    if v122 then
        v122:Destroy();
    end;

    StickerBookMenu.CreateStickerTile(p119);
    StickerBookMenu.UpdateSlotsLabel();

    if u4 then
        u4:Update();

        if u4.Sticker and u4.Sticker:Equals(p119) then
            u4:DoStickerAssignmentCalls();
        end;
    end;
end;

function u1.GetInspector() -- Line: 1517
    -- upvalues: u4 (ref)
    return u4;
end;

return u1;