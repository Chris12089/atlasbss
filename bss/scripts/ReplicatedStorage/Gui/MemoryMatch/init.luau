-- Decompiled with Potassium's decompiler.

local MemoryMatchGameTypes = require(game.ReplicatedStorage.MemoryMatchGameTypes);
local MemoryMatchGuiGrid = require(game.ReplicatedStorage.Gui.MemoryMatchGui.MemoryMatchGuiGrid);
local MemoryMatchGuiTile = require(game.ReplicatedStorage.Gui.MemoryMatchGui.MemoryMatchGuiTile);
local u1 = {};
u1.__index = u1;

function u1.new(p2) -- Line: 25
    -- upvalues: u1 (copy), MemoryMatchGameTypes (copy), MemoryMatchGuiGrid (copy)
    local v3 = p2 or {};
    local v4 = {};
    setmetatable(v4, u1);
    v4.WaitingForResponse = false;
    local v5 = MemoryMatchGameTypes[v3.GameType or "4x4"];

    if not v5 then
        return nil;
    end;

    v4.GameType = v5;
    v4.NumRows = v5.NumRows;
    v4.NumCols = v5.NumCols;
    v4.NumTiles = v4.NumRows * v4.NumCols;
    v4.RevealedTiles = {};
    v4.RevealedAll = false;
    v4.OnComplete = v3.OnComplete;
    v4.MatchedTiles = {};
    v4.Chances = 0;
    v4.Grid = MemoryMatchGuiGrid.new({
        TileSize = v3.TileSize or Vector2.new(64, 64),
        Stride = Vector2.new(1.25, 1.25),
        NumCols = v4.NumCols,
        NumRows = v4.NumRows
    });
    local Grid = v4.Grid;
    Grid.InputActive = false;
    local Obj = v4.Grid:GetObj();
    local Size = Obj.Size;
    local v6 = script.MemoryMatchFrame:Clone();
    local TileSize = Grid.TileSize;
    local v7 = TileSize.Y * 0.75;
    local v8 = 0.5 * TileSize.X;
    v6.Size = UDim2.new(0, Size.X.Offset + v8 * 2, 0, Size.Y.Offset + v7 + v7);
    v6.TitleLabel.AnchorPoint = Vector2.new(0, 0);
    v6.TitleLabel.Size = UDim2.new(1, 0, 0, v7 * 0.9);
    v6.TitleLabel.Position = UDim2.new(0, 0, 0, v7 * 0.05);
    local ChancesFrame = v6.ChancesFrame;
    local v9 = TileSize.X * 2;
    ChancesFrame.Size = UDim2.new(0, v9, 0, ChancesFrame.Size.Y.Offset / ChancesFrame.Size.X.Offset * v9);
    ChancesFrame.Position = UDim2.new(0, -v9 + v8 + 1, 0, v7);
    Obj.AnchorPoint = Vector2.new(0, 0);
    Obj.Position = UDim2.new(0, v8, 0, v7);
    Obj.Parent = v6;
    v4.Frame = v6;
    local GuiBadgeTile = require(game.ReplicatedStorage.Gui.GuiBadgeTile);
    local v10 = {};

    for i = 1, 3 do
        local BadgeObj = v4:GetBadgeObj(i);
        local v11 = GuiBadgeTile.new();
        v11:GetObj().Parent = BadgeObj;
        v10[i] = v11;
        local _ = i;
    end;

    v4.BadgeTiles = v10;

    for i, v in ipairs(v4.GameType.BonusChanceBadges) do
        local v12 = v4.BadgeTiles[i];
        v12:SetBadge(v[1], v[2]);
        v12:ShowInactive(Color3.fromRGB(200, 200, 200));
    end;

    v4:SetChances(v4.GameType.BaseChances);

    return v4;
end;

function u1.GetBadgeObj(p13, p14) -- Line: 186
    return p13.Frame.ChancesFrame:FindFirstChild("Badge" .. p14);
end;

function u1.InitBadgeChances(u15) -- Line: 194
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    local Badges = require(game.ReplicatedStorage.Badges);
    local u16 = ClientStatCache:Get();
    local StatTools = require(game.ReplicatedStorage.StatTools);
    local BaseChances = u15.GameType.BaseChances;
    local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);

    local function checkBadge(p17, p18) -- Line: 208
        -- upvalues: u15 (copy), StatTools (copy), u16 (copy), BaseChances (ref), Badges (copy), AlertBoxes (copy)
        local v19 = u15.BadgeTiles[p17];
        v19:Pop();

        if not StatTools.HasBadge(u16, p18[1], p18[2]) then
            v19:ShowInactive();
            task.wait(0.125);

            return;
        end;

        v19:ShowActive();
        v19:AnimSway(0.25, 15, 0.1);
        BaseChances = BaseChances + 1;
        AlertBoxes:Push("+1 Chance (from " .. Badges.GetName(p18[1], p18[2] + 1) .. ")", nil, nil, true);
        u15:SetChances(BaseChances, true);
        task.wait(0.25);
    end;

    task.wait(0.5);

    for i, v in ipairs(u15.GameType.BonusChanceBadges) do
        checkBadge(i, v);
    end;
end;

function u1.AddToGui(p20, p21) -- Line: 245
    p20.Frame.Parent = p21;
end;

function u1.AddToScreenGui(u22, p23) -- Line: 252
    local Frame = u22.Frame;
    Frame.Parent = p23;
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(Frame, p23);
    local UDim2_new_ret = UDim2.new(0.5, Frame.Size.X.Offset * -0.5, 1, 0);
    local UDim2_new_ret2 = UDim2.new(0.5, Frame.Size.X.Offset * -0.5, 0.5, Frame.Size.Y.Offset * -0.5);
    Frame.Position = UDim2_new_ret;
    Frame:TweenPosition(UDim2_new_ret2, Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.5, true);
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.DisablePlayerMovement();
    CameraTools.EnableBlur("MemoryMatch");
    local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);
    GamepadUtil.DisableYMenuSelect();

    if GamepadUtil.UseGamepadUI() then
        task.spawn(function() -- Line: 294
            -- upvalues: u22 (copy)
            task.wait(0.55);
            local GuiGrid = u22.Grid:GetObj().GuiGrid;
            local GuiService = game:GetService("GuiService");
            GuiService.GuiNavigationEnabled = true;
            GuiService:AddSelectionParent("MemoryMatchSelection", GuiGrid);
            GuiGrid.SelectionGroup = true;
            GuiService:Select(GuiGrid);
        end);
    end;
end;

function u1.RemoveFromScreen(p24) -- Line: 311
    local Frame = p24.Frame;
    Frame:TweenPosition(UDim2.new(0.5, Frame.Size.X.Offset * -0.5, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.4, true);
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.EnablePlayerMovement();
    CameraTools.DisableBlur("MemoryMatch");
    require(game.ReplicatedStorage.Gui.GamepadUtil).EnableYMenuSelect();
end;

function u1.GetGrid(p25) -- Line: 329
    return p25.Grid;
end;

function u1.ResolveTileSelection(p26, p27) -- Line: 334
    if not p26.RevealedTiles[p27] then
        error("trying to resolve tile selection with unrevealed tile, index " .. p27);
    end;

    if not p26.LastSelectedIndex then
        p26.LastSelectedIndex = p27;
        p26.Grid:SetInputActive(true);

        return;
    end;

    p26.Grid:SetInputActive(false);
    local v28 = p26.RevealedTiles[p26.LastSelectedIndex];
    local v29 = p26.RevealedTiles[p27];

    if v28 == v29 then
        script.SoundMatch:Play();
        p26.MatchedTiles[p26.LastSelectedIndex] = true;
        p26.MatchedTiles[p27] = true;
    end;

    local v30 = { p26.Grid:GetTileAtIndex(p26.LastSelectedIndex), p26.Grid:GetTileAtIndex(p27) };
    task.wait(0.2);

    if v28 == v29 then
        for _, v in ipairs(v30) do
            v:Pop();
        end;

        task.wait(0.8);
    else
        task.wait(0.5);
    end;

    for _, v in ipairs(v30) do
        if v28 ~= v29 then
            v:FlipDown();
            v:SetInputActive(true);
            v:HoverShrink();
            v:SetFreezeHoverGrow(false);
        end;
    end;

    p26.LastSelectedIndex = nil;
    p26:SetChances(p26.Chances - 1);

    if p26.Chances <= 0 then
        p26:Finish();

        return;
    end;

    p26.Grid:SetInputActive(true);
end;

function u1.Finish(u31) -- Line: 422
    if u31.Finished then
        return;
    end;

    u31.Finished = true;
    u31.Grid:SetInputActive(false);

    if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
        local GuiService = game:GetService("GuiService");
        GuiService:RemoveSelectionGroup("MemoryMatchSelection");
        GuiService.SelectedObject = nil;
        u31.Grid:GetObj().GuiGrid.SelectionGroup = false;
        GuiService.GuiNavigationEnabled = false;
    end;

    require(game.ReplicatedStorage.Events).ClientCall("MemoryMatchEvent", {
        Action = "RevealAll"
    });
    local v32 = time();

    while not u31.RevealedAll and time() - v32 < 4 do
        task.wait(0.1);
    end;

    local function tile(p33) -- Line: 459
        -- upvalues: u31 (copy)
        return u31.Grid:GetTileAtIndex(p33);
    end;

    for i = 1, u31.NumTiles do
        u31.Grid:GetTileAtIndex(i):FlipUp();
        local _ = i;
    end;

    task.wait(0.2);
    local v34 = {};
    local v35 = false;

    for i, _ in pairs(u31.MatchedTiles) do
        local TileAtIndex = u31.Grid:GetTileAtIndex(i);
        table.insert(v34, i);
        TileAtIndex:HoverGrow();
        v35 = true;
    end;

    table.sort(v34, function(p36, p37) -- Line: 483
        return p37 < p36;
    end);

    if v35 then
        for _, v in ipairs(v34) do
            u31.Grid:GetTileAtIndex(v):Pop();
            task.wait(0.1);
        end;

        task.wait(0.4);

        for i, _ in pairs(u31.MatchedTiles) do
            task.spawn(function() -- Line: 500
                -- upvalues: i (copy), u31 (copy)
                task.wait();
                local TileAtIndex = u31.Grid:GetTileAtIndex(i);
                TileAtIndex:AnimSway(0.3, 30);
                task.wait(0.27);
                TileAtIndex:AnimSway(0.3, 22.5);
            end);
            task.wait(0.1);
        end;

        task.wait(#v34 * 0.1 + 0.5);

        for i, _ in pairs(u31.MatchedTiles) do
            u31.Grid:GetTileAtIndex(i):HoverShrink();
        end;

        task.wait(0.1);
    else
        task.wait(0.7);
    end;

    for i = 1, math.floor(u31.NumTiles / 2) do
        local v38 = (i - 1) * 2 + 1;
        u31.Grid:GetTileAtIndex(v38):FlipDown();
        u31.Grid:GetTileAtIndex(v38 + 1):FlipDown();
        task.wait(0.03333333333333333);
        local _ = i;
    end;

    task.wait(0.1);
    u31:RemoveFromScreen();

    if u31.OnComplete then
        u31.OnComplete();
    end;

    require(game.ReplicatedStorage.Events).ClientCall("MemoryMatchEvent", {
        Action = "Finish"
    });
end;

function u1.RevealTile(p39, p40, p41) -- Line: 553
    local TileAtIndex = p39.Grid:GetTileAtIndex(p40);

    if not p39.RevealedTiles[p40] then
        p39.RevealedTiles[p40] = p41;

        if not TileAtIndex then
            return;
        end;

        TileAtIndex:GetObj();
        local v42 = p39.GameType.PoolByName[p41];
        TileAtIndex:SetImage(v42.Image);
        TileAtIndex:SetImageTransparency(0);
        local v43 = v42.Prize.Amount or 1;

        if v43 > 1 then
            TileAtIndex:SetCount(v43);
        end;
    end;

    TileAtIndex:SetInputActive(false);
    TileAtIndex:FlipUp();
    script.SoundFlip:Play();

    if not p39.Finished then
        TileAtIndex:HoverGrow();
    end;

    TileAtIndex:SetFreezeHoverGrow(true);

    for i = 1, p39.NumTiles do
        if not p39.RevealedTiles[i] then
            return;
        end;

        local _ = i;
    end;

    p39.RevealedAll = true;
end;

function u1.RegisterTileRevealed(p44, p45, p46) -- Line: 628
    p44.WaitingForResponse = false;
    p44:RevealTile(p45, p46);

    if not p44.Finished then
        p44:ResolveTileSelection(p45);
    end;
end;

function u1.RegisterTileSelected(p47, p48) -- Line: 651
    if p47.WaitingForResponse then
        return;
    end;

    local Index = p48:GetSlot():GetIndex();
    require(game.ReplicatedStorage.Events).ClientCall("MemoryMatchEvent", {
        Action = "SelectTile",
        TileIndex = Index
    });

    if p47.RevealedTiles[Index] then
        p47:RevealTile(Index);
        p47:ResolveTileSelection(Index);

        return;
    end;

    p47.WaitingForResponse = true;
    p47.Grid:SetInputActive(false);
end;

function u1.Destroy(p49) -- Line: 703
    if not p49.Alive then
        return;
    end;

    p49.Alive = false;
    p49.Frame:Destroy();
end;

function u1.GenerateTilesClientSide(u50) -- Line: 709
    -- upvalues: MemoryMatchGuiTile (copy)
    local Grid = u50.Grid;
    local NumCols = Grid:GetNumCols();
    local NumRows = Grid:GetNumRows();

    for i = 1, NumCols do
        local v51 = i;

        for i2 = 1, NumRows do
            local u52 = MemoryMatchGuiTile.new();
            Grid:AddTile(u52, v51, i2);
            u52:SetImage("http://www.roblox.com/asset/?id=3690982763");
            u52:SetColor(Color3.fromRGB(200, 200, 255));
            u52.Content.ObjImage.ImageTransparency = 1;
            u52:FlipDown(true);
            u52:OnClick(function() -- Line: 730
                -- upvalues: u50 (copy), u52 (copy)
                u50:RegisterTileSelected(u52);
            end);
            u52:GrowOnHover();
            u52:SetColor(script.TileColor.Value);
            local _ = i2;
        end;
    end;

    for i = 1, NumCols do
        local v53 = i;

        for i2 = 1, NumRows do
            local Tile = Grid:GetSlot(v53, i2):GetTile();

            if v53 > 1 then
                Tile.Button.NextSelectionLeft = Grid:GetSlot(v53 - 1, i2):GetTile().Button;
            else
                Tile.Button.NextSelectionLeft = nil;
            end;

            if v53 < NumCols then
                Tile.Button.NextSelectionRight = Grid:GetSlot(v53 + 1, i2):GetTile().Button;
            else
                Tile.Button.NextSelectionRight = nil;
            end;

            if i2 > 1 then
                Tile.Button.NextSelectionUp = Grid:GetSlot(v53, i2 - 1):GetTile().Button;
            else
                Tile.Button.NextSelectionUp = nil;
            end;

            local v54;

            if i2 < NumRows then
                Tile.Button.NextSelectionDown = Grid:GetSlot(v53, i2 + 1):GetTile().Button;
                v54 = i2;
            else
                Tile.Button.NextSelectionDown = nil;
                v54 = i2;
            end;
        end;
    end;
end;

function u1.SetChances(p55, p56, p57) -- Line: 793
    if p55.Chances == p56 then
        return;
    end;

    p55.Chances = p56;
    local CountLabel = p55.Frame.ChancesFrame.CountLabel;
    CountLabel.Text = p56;

    if p57 then
        local UDim2_new_ret = UDim2.new(0.905, 0, 0.15, 0);
        CountLabel.Size = UDim2.new(UDim2_new_ret.X.Scale * 0.5, 0, UDim2_new_ret.Y.Scale * 0.5, 0);
        CountLabel:TweenSize(UDim2_new_ret, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true);
    end;
end;

function u1.InitSequence(p58) -- Line: 822
    p58:SetChances(p58.GameType.BaseChances);
    p58:InitBadgeChances();
    p58.Grid.InputActive = true;
end;

function u1.Start(u59, p60) -- Line: 835
    task.spawn(function() -- Line: 841
        -- upvalues: u59 (copy)
        task.wait();
        local Badges = require(game.ReplicatedStorage.Badges);
        local v61 = {};

        for _, v in ipairs(u59.GameType.BonusChanceBadges) do
            local Images, v62 = Badges.GetImages(v[1], v[2]);

            if Images then
                local Decal = Instance.new("Decal");
                Decal.Texture = Images;
                table.insert(v61, Decal);
            end;

            if v62 then
                local Decal = Instance.new("Decal");
                Decal.Texture = v62;
                table.insert(v61, Decal);
            end;
        end;

        for _, v in ipairs(u59.GameType.Pool) do
            local Decal = Instance.new("Decal");
            Decal.Texture = v.Image;
            table.insert(v61, Decal);
        end;

        game:GetService("ContentProvider"):PreloadAsync(v61);
    end);
    require(game.ReplicatedStorage.Events).ClientCall("MemoryMatchEvent", {
        Action = "Start",
        GameType = u59.GameType.Name
    });
    u59:GenerateTilesClientSide();
    u59:AddToScreenGui(p60);
    task.spawn(function() -- Line: 893
        -- upvalues: u59 (copy)
        task.wait();
        u59:InitSequence();
    end);
end;

return u1;