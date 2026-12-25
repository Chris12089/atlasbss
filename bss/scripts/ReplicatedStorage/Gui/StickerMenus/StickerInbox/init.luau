-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local Stickers = require(game.ReplicatedStorage.Stickers);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local TweenService = game:GetService("TweenService");

local function getStats() -- Line: 9
    return require(game.ReplicatedStorage.ClientStatCache):Get();
end;

function u1.new(p2, p3, p4) -- Line: 14
    -- upvalues: ScreenInfo (copy), u1 (copy)
    local v5;

    if ScreenInfo.CheckIfMobile() then
        v5 = script.StickerInbox:Clone();
    else
        v5 = script.StickerInboxLarge:Clone();
    end;

    local v6 = {
        IsOpen = false,
        Grid = nil,
        RenderUpdateConnection = nil,
        Obj = v5,
        PosOpen = p2,
        PosClosed = p3,
        Inspector = p4
    };
    setmetatable(v6, u1);
    v6.Obj.Visible = false;

    if p3 then
        v6.Obj.Position = p3;
    end;

    v6:RegisterButtonListeners();
    ScreenInfo.ResizeGui(v6.Obj);

    return v6;
end;

function u1.Open(u7) -- Line: 57
    -- upvalues: TweenService (copy)
    if u7.IsOpen then
        return;
    end;

    u7.IsOpen = true;
    u7:CreateGrid();
    local u8 = tick();
    u7.RenderUpdateConnection = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 68
        -- upvalues: u7 (copy), u8 (ref)
        if not u7.Grid then
            return;
        end;

        local v9 = tick();

        if v9 - u8 >= 1 then
            u8 = v9;

            for _, v in pairs(u7.Grid._StickerToTile) do
                if v.StickerFile then
                    u7:UpdateTimeLeft(v.StickerFile, v);
                end;
            end;
        end;
    end);
    require(script.Parent.StickerBookMenu).RegisterInboxOpened();
    u7:Show();

    if u7.ToggleOpenTween then
        u7.ToggleOpenTween:Pause();
        u7.ToggleOpenTween = nil;
    end;

    local TweenInfo_new_ret = TweenInfo.new(0.4, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false, 0);
    local u10 = TweenService:Create(u7.Obj, TweenInfo_new_ret, {
        Position = u7.PosOpen
    });
    u10:Play();
    u10.Completed:Connect(function(p11) -- Line: 108
        -- upvalues: u7 (copy), u10 (copy)
        if p11 == Enum.PlaybackState.Completed and u7.ToggleOpenTween == u10 then
            u7.ToggleOpenTween = nil;
        end;
    end);
    u7.ToggleOpenTween = u10;
end;

function u1.Close(u12) -- Line: 121
    if not u12.IsOpen then
        return;
    end;

    u12.IsOpen = false;

    if u12.Grid then
        u12.Grid:Destroy();
        u12.Grid = nil;
    end;

    if u12.ToggleOpenTween then
        u12.ToggleOpenTween:Pause();
        u12.ToggleOpenTween = nil;
    end;

    if u12.RenderUpdateConnection then
        u12.RenderUpdateConnection:Disconnect();
        u12.RenderUpdateConnection = nil;
    end;

    local TweenInfo_new_ret = TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0);
    local v13 = {
        Position = u12.PosClosed
    };
    local u14 = game:GetService("TweenService"):Create(u12.Obj, TweenInfo_new_ret, v13);
    u14:Play();
    u14.Completed:Connect(function(p15) -- Line: 158
        -- upvalues: u12 (copy), u14 (copy)
        if p15 == Enum.PlaybackState.Completed then
            u12:Hide();

            if u12.ToggleOpenTween == u14 then
                u12.ToggleOpenTween = nil;
            end;
        end;
    end);
    u12.ToggleOpenTween = u14;
end;

function u1.ToggleOpen(p16) -- Line: 176
    if p16.IsOpen then
        p16:Close();

        return;
    end;

    p16:Open();
end;

function u1.Show(p17) -- Line: 184
    p17.Obj.Visible = true;
end;

function u1.Hide(p18) -- Line: 188
    if not p18.Obj then
        return;
    end;

    p18.Obj.Visible = false;
    local ScrollingFrame = p18.Obj:FindFirstChild("ScrollingFrame");

    if ScrollingFrame then
        ScrollingFrame.CanvasPosition = Vector2.new(0, 0);
    end;
end;

function u1.StickerToTile(p19, p20) -- Line: 200
    if p19.Grid then
        return p19.Grid:StickerToTile(p20) or nil;
    end;

    return nil;
end;

function u1.StickerToSlot(p21, p22) -- Line: 213
    if not p21.Grid then
        return nil;
    end;

    local v23 = p21.Grid:StickerToTile(p22);

    if v23 then
        return v23.Slot;
    end;

    return nil;
end;

function u1.CreateGrid(p24) -- Line: 225
    -- upvalues: ScreenInfo (copy)
    local v25 = require(game.ReplicatedStorage.Stickers).MAX_INBOX_SIZE / 4;
    local math_ceil_ret = math.ceil(v25);
    local GuiGrid = require(game.ReplicatedStorage.Gui.GuiGrid);
    ScreenInfo.GetTileScale();
    local v26 = ScreenInfo.CheckIfMobile() and 52 or 56;
    local u27 = GuiGrid.new({
        NumCols = 6,
        SimpleSlots = true,
        TileSize = Vector2.new(v26, v26),
        Stride = Vector2.new(1.1, 1.1),
        NumRows = math_ceil_ret
    });
    p24.Grid = u27;
    u27._StickerToTile = {};

    function u27.StickerToTile(p28, p29) -- Line: 253
        -- upvalues: u27 (copy)
        if type(p29) == "string" then
            return u27._StickerToTile[p29];
        end;

        return u27._StickerToTile[p29:GetIDString()];
    end;

    u27.Obj.Parent = p24.Obj.ScrollingFrame;
    u27:DrawGridLines(Color3.fromRGB(217, 205, 67), nil);
    local StickerFile = require(game.ReplicatedStorage.Stickers.StickerFile);
    local v30 = require(game.ReplicatedStorage.ClientStatCache):Get();

    for i, v in ipairs(v30.Stickers.Inbox) do
        p24:CreateStickerTile(StickerFile.FromData(v), i, true);
    end;

    local v31 = math.max(#v30.Stickers.Inbox, 20) / 4;
    local v32 = math.ceil(v31) * u27.TileSize.Y * u27.StrideY;
    local ScrollingFrame = p24.Obj.ScrollingFrame;
    ScrollingFrame.CanvasSize = UDim2.new(1, 0, 0, v32);
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.Changed:Connect(function(p33) -- Line: 300
        -- upvalues: ScrollingFrame (copy)
        if p33 ~= "CanvasPosition" then
            return;
        end;

        ScrollingFrame.CanvasPosition = Vector2.new(0, ScrollingFrame.CanvasPosition.Y);
    end);

    if p24.SlotIndicator then
        p24.SlotIndicator:AddGrid(u27);
    end;

    return u27;
end;

function u1.ScrollToSticker(p34, p35) -- Line: 324
    local ScrollingFrame = p34.Obj:FindFirstChild("ScrollingFrame");

    if ScrollingFrame then
        ScrollingFrame.CanvasPosition = Vector2.new(0, 0);
    end;
end;

function u1.RegisterButtonListeners(u36) -- Line: 332
    local function assignButton(p37, u38) -- Line: 334
        local u39 = false;
        p37.MouseButton1Click:Connect(function() -- Line: 336
            -- upvalues: u39 (ref), u38 (copy)
            if u39 then
                return;
            end;

            u39 = true;
            u38();
            task.wait(0.1);
            u39 = false;
        end);
    end;

    local function u40() -- Line: 346
        -- upvalues: u36 (copy)
        u36:Close();
    end;

    local u41 = false;
    u36.Obj.TitleBar.CloseBar.MouseButton1Click:Connect(function() -- Line: 336
        -- upvalues: u41 (ref), u40 (copy)
        if u41 then
            return;
        end;

        u41 = true;
        u40();
        task.wait(0.1);
        u41 = false;
    end);
end;

function u1.ShiftStickersPastIndex(p42, p43) -- Line: 353
    if not p42.Grid then
        return;
    end;

    p42.Grid:ShiftTilesPastIndex(p43);

    for _, v in pairs(p42.Grid._StickerToTile) do
        if v.Slot then
            v.DragManager.PinParent = v.Slot.Content;
            v.DragManager:TweenToPin(nil, true);
        end;
    end;
end;

function u1.CreateStickerTile(u44, u45, p46, p47) -- Line: 371
    if u44.Grid then
        local v48 = p46 or 1;

        if not p47 then
            u44:ShiftStickersPastIndex(v48);
        end;

        local u49 = require(game.ReplicatedStorage.Gui.StickerTile).new();
        u49:SetStickerFile(u45);
        u49:SetImageTransparency(0);
        script.TimeLabel:Clone().Parent = u49.Obj;
        u44.Grid:AddTileAtIndex(u49, v48);
        local Obj = u49:GetSlot().Obj;
        local Obj2 = u49.Obj;
        Obj2.Size = Obj.Size;
        local _ = Obj2.Size;
        require(game.ReplicatedStorage.Stickers.StickerPlacer);
        require(game.ReplicatedStorage.LocalAnimation.LocalBees);
        local Inspector = u44.Inspector;
        local u50 = nil;

        local function v52(p51) -- Line: 475
            -- upvalues: u50 (ref), u49 (copy), Inspector (copy)
            if u50 == u49.StickerFile then
                Inspector:ToggleOpen();

                return;
            end;

            u50 = u49.StickerFile;
            Inspector:SetSticker(u49.StickerFile);
            Inspector:Open();
        end;

        local function v54(p53) -- Line: 487
            -- upvalues: u50 (ref), Inspector (copy), u49 (copy)
            u50 = Inspector.Sticker;
            Inspector:SetSticker(u49.StickerFile);
        end;

        u49.DragManager = require(game.ReplicatedStorage.Gui.DragManager).new(Obj2, {
            ScalableLayer = u49:GetImageObj(),

            OnStart = function(p55) -- Line: 437
                -- upvalues: u49 (copy)
                u49:SaveButtonStates();
                u49:HideButtons();
            end,

            OnUpdate = function(p56) -- Line: 449
            end,

            OnPress = v54,
            OnClick = v52,

            OnEnd = function(p57) -- Line: 454
                -- upvalues: u49 (copy), u44 (copy)
                u49:RevertButtonStates();

                if u44:MoveTileToBook(u49, p57) then
                    local Inspector2 = u44.Inspector;

                    if Inspector2 and Inspector2.Sticker == u49.StickerFile then
                        Inspector2:Update();
                    end;
                end;
            end
        });
        u44.Grid._StickerToTile[u45:GetIDString()] = u49;
        u49:DoOnDestroy(function() -- Line: 506
            -- upvalues: u45 (copy), u44 (copy), u49 (copy)
            local IDString = u45:GetIDString();
            local v58 = u44.Grid._StickerToTile[IDString];

            if v58 and v58 == u49 then
                u44.Grid._StickerToTile[IDString] = nil;
            end;
        end);
        u44:UpdateTimeLeft(u45, u49);

        return u49;
    end;
end;

function u1.UpdateTimeLeft(p59, u60, p61) -- Line: 523
    -- upvalues: Stickers (copy)
    local v62 = p61 or p59:StickerToTile(u60);

    if not v62 then
        return;
    end;

    local success, result = pcall(function() -- Line: 532
        -- upvalues: u60 (copy)
        return require(game.ReplicatedStorage.InboxKeep).IsKept(u60, "Sticker");
    end);

    if success and result then
        v62.Obj.TimeLabel.Visible = false;

        return;
    end;

    local InboxAddedTime = u60:GetInboxAddedTime();
    local v63 = require(game.ReplicatedStorage.OsTime)() - InboxAddedTime;
    local INBOX_MAX_DUR = Stickers.INBOX_MAX_DUR;
    local Color3_fromRGB_ret = Color3.fromRGB(229, 6, 10);
    local Color3_fromRGB_ret2 = Color3.fromRGB(255, 217, 184);
    local v64 = v63 / INBOX_MAX_DUR;
    local v65 = Color3_fromRGB_ret2:Lerp(Color3_fromRGB_ret, (math.clamp(v64 * v64, 0, 1)));
    local TimeString = require(game.ReplicatedStorage.TimeString);
    local TimeLabel = v62.Obj.TimeLabel;
    TimeLabel.TextColor3 = v65;
    TimeLabel.Text = TimeString(INBOX_MAX_DUR - v63, true);
    TimeLabel.Visible = true;
end;

function u1.MoveTileToBook(p66, p67, p68) -- Line: 567
    -- upvalues: Stickers (copy)
    local StickerBookMenu = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu);
    local v69, v70 = StickerBookMenu.ScreenPointToBookSlot(p68);
    local Grid = StickerBookMenu.GetGrid();

    if v69 < 1 or (Grid.NumCols < v69 or (v70 < 1 or Grid.NumRows < v70)) then
        return false;
    end;

    local Slot = Grid:GetSlot(v69, v70);

    if not Slot then
        return false;
    end;

    if Slot.Tile then
        return false;
    end;

    local StickerFile = p67.StickerFile;

    if not StickerFile then
        return false;
    end;

    local v71 = Stickers.MoveStickerFromInboxToBook(require(game.ReplicatedStorage.ClientStatCache):Get(), StickerFile, Slot.Index);
    print("moved to index " .. Slot.Index, v71);
    print("sf.BookIndex ", StickerFile.BookIndex);

    if not v71 then
        return false;
    end;

    require(game.ReplicatedStorage.Events).ClientCall("StickerClaimFromInbox", StickerFile);
    p67:Destroy();
    StickerBookMenu.CreateStickerTile(StickerFile);
    StickerBookMenu.UpdateSlotsLabel();

    if p66.Inspector.Sticker and p66.Inspector.Sticker:Equals(StickerFile) then
        p66.Inspector:DoStickerAssignmentCalls();
    end;

    print("client moved from inbox");

    return true;
end;

function u1.MoveStickerToSlot(p72, p73, p74) -- Line: 639
    local Grid = p72.Grid;

    if p74 < 1 or Grid.NumSlots < p74 then
        return false;
    end;

    local v75 = p72:StickerToSlot(p73);
    local v76 = Grid.SlotArray[p74];

    if v75 == v76 then
        return false;
    end;

    local Tile = v75:GetTile();
    local Tile2 = v76:GetTile();
    v75:RemoveTile(true);
    v76:RemoveTile(true);

    if Tile then
        v76:SetTile(Tile, true);
        Tile.StickerFile.BookIndex = v76.Index;
        Tile.DragManager.PinParent = v76.Content;
        Tile.DragManager:TweenToPin();
    end;

    if Tile2 then
        v75:SetTile(Tile2, true);
        Tile2.StickerFile.BookIndex = v75.Index;
        Tile2.DragManager.PinParent = v75.Content;
        Tile2.DragManager:TweenToPin();
    end;

    return true;
end;

function u1.FullUpdate(p77) -- Line: 679
    if p77.Grid then
        local Grid = p77.Grid;
        p77:CreateGrid().Obj.Parent = Grid.Obj.Parent;
        Grid:Destroy();
    end;
end;

return u1;