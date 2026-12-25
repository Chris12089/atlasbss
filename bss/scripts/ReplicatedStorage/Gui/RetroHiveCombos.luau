-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = { 30, 24 };
local Color3_fromRGB_ret = Color3.fromRGB(170, 173, 180);
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local HiveCombos = require(game.ReplicatedStorage.HiveCombos);
local HiveComboPiece = require(game.ReplicatedStorage.Gui.HiveComboPiece);
local HiveComboInfoBox = require(game.ReplicatedStorage.HiveComboInfoBox);
local Translate = require(game.ReplicatedStorage.Translate);

local function isOn() -- Line: 163
    -- upvalues: HiveCombos (copy)
    return HiveCombos.Enabled ~= false;
end;

local function px(p3) -- Line: 168
    local u4 = 1;
    pcall(function() -- Line: 171
        -- upvalues: u4 (ref)
        u4 = require(game.ReplicatedStorage.ScreenInfo).GetTileScale() or 1;
    end);

    return math.floor(p3 * u4 + 0.5);
end;

local function playerFile() -- Line: 178
    local u5 = nil;
    pcall(function() -- Line: 181
        -- upvalues: u5 (ref)
        u5 = require(game.ReplicatedStorage.ClientStatTools).GetCache();
    end);

    return u5;
end;

local function unlockedTest(u6) -- Line: 188
    if u6 then
        u6 = u6.Transient;
    end;

    if u6 then
        u6 = u6.RetroChallengeData;
    end;

    if u6 then
        u6 = u6.UnlockedSlots;
    end;

    return function(p7, p8) -- Line: 198
        -- upvalues: u6 (copy)
        local v9 = u6 and u6["x" .. tostring(p7)];

        return v9 and v9["y" .. tostring(p8)] and true or false;
    end;
end;

local function hiveCombos(p10) -- Line: 206
    -- upvalues: HiveCombos (copy)
    if p10 then
        p10 = p10.HiveCombos;
    end;

    local v11 = {};

    for _, v in ipairs(HiveCombos.FromSaved(p10 and p10.Active or {})) do
        local v12 = HiveCombos.Get(v.Name);

        if v12 and (v.Slots and #v.Slots == #v12.Slots) then
            table.insert(v11, {
                Def = v12,
                Slots = v.Slots
            });
        end;
    end;

    return v11;
end;

local u13 = nil;
local u14 = nil;

local function usingTouch() -- Line: 239
    -- upvalues: UserInputService (copy)
    return UserInputService:GetLastInputType() == Enum.UserInputType.Touch;
end;

local function fromTop(p15) -- Line: 244
    -- upvalues: GuiService (copy)
    local AbsolutePosition = p15.AbsolutePosition;
    local v16 = p15:FindFirstAncestorWhichIsA("ScreenGui");

    if not (v16 and v16.IgnoreGuiInset) then
        AbsolutePosition = AbsolutePosition + GuiService:GetGuiInset();
    end;

    return AbsolutePosition;
end;

local function pointIsIn(p17, p18) -- Line: 260
    -- upvalues: GuiService (copy)
    local AbsolutePosition = p17.AbsolutePosition;
    local v19 = p17:FindFirstAncestorWhichIsA("ScreenGui");

    if not (v19 and v19.IgnoreGuiInset) then
        AbsolutePosition = AbsolutePosition + GuiService:GetGuiInset();
    end;

    local AbsoluteSize = p17.AbsoluteSize;
    local v20;

    if p18.X >= AbsolutePosition.X and (p18.X < AbsolutePosition.X + AbsoluteSize.X and p18.Y >= AbsolutePosition.Y) then
        v20 = p18.Y < AbsolutePosition.Y + AbsoluteSize.Y;
    else
        v20 = false;
    end;

    return v20;
end;

local function isShowing(p21) -- Line: 267
    if not p21:IsDescendantOf(game) then
        return false;
    end;

    while p21 do
        if p21:IsA("GuiObject") and not p21.Visible then
            return false;
        end;

        if p21:IsA("ScreenGui") and not p21.Enabled then
            return false;
        end;

        p21 = p21.Parent;
    end;

    return true;
end;

local function hideBox() -- Line: 285
    -- upvalues: u14 (ref)
    if not u14 then
        return;
    end;

    local v22 = u14;
    u14 = nil;
    v22.Connection:Disconnect();
    v22.Obj:Destroy();
end;

local function placeBox() -- Line: 298
    -- upvalues: u14 (ref), GuiService (copy), UserInputService (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v23 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1920, 1080);
    local Width = u14.Width;
    local Height = u14.Height;
    local v24, v25;

    if u14.ByTouch then
        local Tile = u14.Tile;
        local AbsolutePosition = Tile.AbsolutePosition;
        local v26 = Tile:FindFirstAncestorWhichIsA("ScreenGui");

        if not (v26 and v26.IgnoreGuiInset) then
            AbsolutePosition = AbsolutePosition + GuiService:GetGuiInset();
        end;

        local AbsoluteSize = u14.Tile.AbsoluteSize;

        if u14.Below and AbsolutePosition.Y + AbsoluteSize.Y + 16 + Height <= v23.Y - 6 then
            v24 = AbsolutePosition.X + AbsoluteSize.X / 2 - Width / 2;
            v25 = AbsolutePosition.Y + AbsoluteSize.Y + 16;
        else
            v24 = AbsolutePosition.X + AbsoluteSize.X / 2 <= v23.X / 2 and AbsolutePosition.X + AbsoluteSize.X + 16 or AbsolutePosition.X - 16 - Width;
            v25 = AbsolutePosition.Y + AbsoluteSize.Y / 2 - Height / 2;
        end;
    else
        local MouseLocation = UserInputService:GetMouseLocation();
        local v27;

        if MouseLocation.Y <= v23.Y / 2 then
            v27 = true;
        else
            v27 = u14.Below and MouseLocation.Y + 16 + Height <= v23.Y - 6;
        end;

        v24 = MouseLocation.X <= v23.X / 2 and MouseLocation.X + 16 or MouseLocation.X - 16 - Width;
        v25 = v27 and MouseLocation.Y + 16 or MouseLocation.Y - 16 - Height;
    end;

    local math_max_ret = math.max(6, v23.X - 6 - Width);
    local math_clamp_ret = math.clamp(v24, 6, math_max_ret);
    local math_max_ret2 = math.max(6, v23.Y - 6 - Height);
    local math_clamp_ret2 = math.clamp(v25, 6, math_max_ret2);
    u14.Obj.Position = UDim2.new(0, math.floor(math_clamp_ret + 0.5), 0, (math.floor(math_clamp_ret2 + 0.5)));
end;

local function showBox(p28, u29, u30, p31, p32) -- Line: 334
    -- upvalues: u14 (ref), u13 (ref), Players (copy), HiveComboInfoBox (copy), RunService (copy), isShowing (copy), UserInputService (copy), GuiService (copy), placeBox (copy)
    if u14 then
        local v33 = u14;
        u14 = nil;
        v33.Connection:Disconnect();
        v33.Obj:Destroy();
    end;

    if not (u13 and u13.Parent) then
        local LocalPlayer = Players.LocalPlayer;

        if LocalPlayer then
            LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
        end;

        if not LocalPlayer then
            return;
        end;

        u13 = Instance.new("ScreenGui");
        u13.Name = "RetroHiveComboBox";
        u13.ResetOnSpawn = false;
        u13.IgnoreGuiInset = true;
        u13.DisplayOrder = 10;
        u13.Parent = LocalPlayer;
    end;

    local v34 = HiveComboInfoBox.Make(p28);
    v34.Obj.AnchorPoint = Vector2.new(0, 0);
    v34.Obj.Parent = u13;
    u14 = {
        Tile = u29,
        Clip = u30,
        Obj = v34.Obj,
        Width = v34.Width,
        Height = v34.Height,
        ByTouch = p31 == true,
        Below = p32 == true
    };
    local u35 = u14;
    u14.Connection = RunService.RenderStepped:Connect(function() -- Line: 367
        -- upvalues: u14 (ref), u35 (copy), isShowing (ref), u29 (copy), UserInputService (ref), GuiService (ref), u30 (copy), placeBox (ref)
        if u14 ~= u35 then
            return;
        end;

        local v36 = not isShowing(u29);

        if not (v36 or u35.ByTouch) then
            local MouseLocation = UserInputService:GetMouseLocation();
            local v37 = u29;
            local AbsolutePosition = v37.AbsolutePosition;
            local v38 = v37:FindFirstAncestorWhichIsA("ScreenGui");

            if not (v38 and v38.IgnoreGuiInset) then
                AbsolutePosition = AbsolutePosition + GuiService:GetGuiInset();
            end;

            local AbsoluteSize = v37.AbsoluteSize;
            local v39;

            if MouseLocation.X >= AbsolutePosition.X and (MouseLocation.X < AbsolutePosition.X + AbsoluteSize.X and MouseLocation.Y >= AbsolutePosition.Y) then
                v39 = MouseLocation.Y < AbsolutePosition.Y + AbsoluteSize.Y;
            else
                v39 = false;
            end;

            v36 = not v39;

            if not v36 then
                if u30 == nil then
                    v36 = false;
                else
                    local v40 = u30;
                    local AbsolutePosition2 = v40.AbsolutePosition;
                    local v41 = v40:FindFirstAncestorWhichIsA("ScreenGui");

                    if not (v41 and v41.IgnoreGuiInset) then
                        AbsolutePosition2 = AbsolutePosition2 + GuiService:GetGuiInset();
                    end;

                    local AbsoluteSize2 = v40.AbsoluteSize;
                    local v42;

                    if MouseLocation.X >= AbsolutePosition2.X and (MouseLocation.X < AbsolutePosition2.X + AbsoluteSize2.X and MouseLocation.Y >= AbsolutePosition2.Y) then
                        v42 = MouseLocation.Y < AbsolutePosition2.Y + AbsoluteSize2.Y;
                    else
                        v42 = false;
                    end;

                    v36 = not v42;
                end;
            end;
        end;

        if not v36 then
            placeBox();

            return;
        end;

        if not u14 then
            return;
        end;

        local v43 = u14;
        u14 = nil;
        v43.Connection:Disconnect();
        v43.Obj:Destroy();
    end);
    placeBox();
end;

local function hookTile(u44, u45, u46, u47) -- Line: 393
    -- upvalues: UserInputService (copy), showBox (copy), u14 (ref)
    u44.MouseEnter:Connect(function() -- Line: 397
        -- upvalues: UserInputService (ref), showBox (ref), u45 (copy), u44 (copy), u46 (copy), u47 (copy)
        if UserInputService:GetLastInputType() == Enum.UserInputType.Touch then
            return;
        end;

        if not UserInputService.MouseEnabled then
            return;
        end;

        showBox(u45, u44, u46, false, u47);
    end);
    u44.MouseLeave:Connect(function() -- Line: 403
        -- upvalues: u14 (ref), u44 (copy)
        if u14 and (u14.Tile == u44 and not u14.ByTouch) then
            if not u14 then
                return;
            end;

            local v48 = u14;
            u14 = nil;
            v48.Connection:Disconnect();
            v48.Obj:Destroy();
        end;
    end);
    local u49 = nil;
    u44.InputBegan:Connect(function(p50) -- Line: 413
        -- upvalues: u49 (ref)
        if p50.UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        u49 = {
            At = p50.Position,
            Time = os.clock()
        };
    end);
    u44.InputEnded:Connect(function(p51) -- Line: 418
        -- upvalues: u49 (ref), u14 (ref), u44 (copy), showBox (ref), u45 (copy), u46 (copy), u47 (copy)
        if p51.UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        local v52 = u49;
        u49 = nil;

        if not v52 then
            return;
        end;

        if os.clock() - v52.Time > 0.5 then
            return;
        end;

        if (p51.Position - v52.At).Magnitude > 12 then
            return;
        end;

        if not u14 or u14.Tile ~= u44 then
            showBox(u45, u44, u46, true, u47);

            return;
        end;

        if not u14 then
            return;
        end;

        local v53 = u14;
        u14 = nil;
        v53.Connection:Disconnect();
        v53.Obj:Destroy();
    end);
end;

UserInputService.TouchStarted:Connect(function(p54) -- Line: 442
    -- upvalues: u14 (ref), GuiService (copy)
    if not (u14 and u14.ByTouch) then
        return;
    end;

    local v55 = Vector2.new(p54.Position.X, p54.Position.Y) + GuiService:GetGuiInset();
    local Tile = u14.Tile;
    local AbsolutePosition = Tile.AbsolutePosition;
    local v56 = Tile:FindFirstAncestorWhichIsA("ScreenGui");

    if not (v56 and v56.IgnoreGuiInset) then
        AbsolutePosition = AbsolutePosition + GuiService:GetGuiInset();
    end;

    local AbsoluteSize = Tile.AbsoluteSize;
    local v57;

    if v55.X >= AbsolutePosition.X and (v55.X < AbsolutePosition.X + AbsoluteSize.X and v55.Y >= AbsolutePosition.Y) then
        v57 = v55.Y < AbsolutePosition.Y + AbsoluteSize.Y;
    else
        v57 = false;
    end;

    if not v57 then
        if not u14 then
            return;
        end;

        local v58 = u14;
        u14 = nil;
        v58.Connection:Disconnect();
        v58.Obj:Destroy();
    end;
end);
local u59 = setmetatable({}, {
    __mode = "k"
});
UserInputService.LastInputTypeChanged:Connect(function() -- Line: 461, Name: setChipsTakeTaps
    -- upvalues: UserInputService (copy), u59 (copy)
    local v60 = UserInputService:GetLastInputType() == Enum.UserInputType.Touch;

    for i, _ in pairs(u59) do
        i.Active = v60;
    end;
end);
local u61 = nil;

local function setRowsHeight(p62) -- Line: 475
    -- upvalues: u61 (ref)
    local Gui = u61.Gui;
    local Size = Gui.Size;
    local v63 = u61.Height + p62;

    if Size.Y.Offset == v63 then
        return;
    end;

    Gui.Size = UDim2.new(Size.X.Scale, Size.X.Offset, 0, v63);
    task.defer(function() -- Line: 489
        -- upvalues: Gui (copy)
        pcall(function() -- Line: 490
            -- upvalues: Gui (ref)
            if Gui.Parent and Gui.Visible then
                require(game.ReplicatedStorage.Gui.PopupStack).ShowBox(Gui);
            end;
        end);
    end);
end;

local function drawRows() -- Line: 500
    -- upvalues: u61 (ref), HiveCombos (copy), hiveCombos (copy), setRowsHeight (copy), u2 (copy), Translate (copy), HiveComboPiece (copy), Color3_fromRGB_ret (copy), hookTile (copy)
    if not u61 then
        return;
    end;

    local Gui = u61.Gui;

    if not Gui.Parent then
        return;
    end;

    local v64 = {};
    local v65 = {};

    if HiveCombos.Enabled ~= false then
        local u66 = nil;
        pcall(function() -- Line: 181
            -- upvalues: u66 (ref)
            u66 = require(game.ReplicatedStorage.ClientStatTools).GetCache();
        end);
        local v67 = u66;
        v67 = v67;
        local u68;

        if v67 then
            u68 = v67.Transient;
        else
            u68 = v67;
        end;

        if u68 then
            u68 = u68.RetroChallengeData;
        end;

        if u68 then
            u68 = u68.UnlockedSlots;
        end;

        local function v72(p69, p70) -- Line: 198
            -- upvalues: u68 (copy)
            local v71 = u68 and u68["x" .. tostring(p69)];

            return v71 and v71["y" .. tostring(p70)] and true or false;
        end;

        for _, v in ipairs((hiveCombos(v67))) do
            local v73 = true;

            for _, v2 in ipairs(v.Slots) do
                if not v72(v2[1], v2[2]) then
                    v73 = false;
                    break;
                end;
            end;

            table.insert(v73 and v64 and v64 or v65, v.Def);
        end;
    end;

    local v74 = {};

    if #v64 > 0 then
        table.insert(v74, {
            Name = "Active",
            Title = "Active Combos",
            Shaded = false,
            Defs = v64
        });
    end;

    if #v65 > 0 then
        table.insert(v74, {
            Name = "Inactive",
            Title = "Inactive Combos",
            Shaded = true,
            Defs = v65
        });
    end;

    local HiveCombos2 = Gui:FindFirstChild("HiveCombos");

    if #v74 <= 0 then
        if HiveCombos2 then
            HiveCombos2:Destroy();
            setRowsHeight(0);
        end;

        return;
    end;

    local v75 = "";

    for _, v in ipairs(v74) do
        local v76 = v75 .. v.Name .. ":";

        for _, v2 in ipairs(v.Defs) do
            v76 = v76 .. v2.Name .. ";";
        end;

        v75 = v76 .. "/";
    end;

    if HiveCombos2 and HiveCombos2:GetAttribute("Shown") == v75 then
        return;
    end;

    if HiveCombos2 then
        HiveCombos2:Destroy();
    end;

    local u77 = 1;
    pcall(function() -- Line: 171
        -- upvalues: u77 (ref)
        u77 = require(game.ReplicatedStorage.ScreenInfo).GetTileScale() or 1;
    end);
    local math_floor_ret = math.floor(8 * u77 + 0.5);
    local u78 = 1;
    pcall(function() -- Line: 171
        -- upvalues: u78 (ref)
        u78 = require(game.ReplicatedStorage.ScreenInfo).GetTileScale() or 1;
    end);
    local math_floor_ret2 = math.floor(110 * u78 + 0.5);
    local u79 = 1;
    pcall(function() -- Line: 171
        -- upvalues: u79 (ref)
        u79 = require(game.ReplicatedStorage.ScreenInfo).GetTileScale() or 1;
    end);
    local math_floor_ret3 = math.floor(3 * u79 + 0.5);
    local u80 = 1;
    pcall(function() -- Line: 171
        -- upvalues: u80 (ref)
        u80 = require(game.ReplicatedStorage.ScreenInfo).GetTileScale() or 1;
    end);
    local math_floor_ret4 = math.floor(2 * u80 + 0.5);
    local v81 = Gui.Size.X.Offset - math_floor_ret * 2 - math_floor_ret2;
    local v82 = 0;

    for _, v in ipairs(v74) do
        local v83 = #v.Defs;
        local v84 = v;

        for _, v2 in ipairs(u2) do
            local u85 = 1;
            pcall(function() -- Line: 171
                -- upvalues: u85 (ref)
                u85 = require(game.ReplicatedStorage.ScreenInfo).GetTileScale() or 1;
            end);
            v84.TileSize = math.floor(v2 * u85 + 0.5);
            local math_floor_ret5 = math.floor((v81 + math_floor_ret3) / (v84.TileSize + math_floor_ret3));
            v84.PerLine = math.max(1, math_floor_ret5);

            if v83 <= v84.PerLine then
                break;
            end;
        end;

        v84.Lines = math.ceil(v83 / v84.PerLine);
        v84.LinesHeight = v84.Lines * (v84.TileSize + math_floor_ret3) - math_floor_ret3;
        local u86 = 1;
        pcall(function() -- Line: 171
            -- upvalues: u86 (ref)
            u86 = require(game.ReplicatedStorage.ScreenInfo).GetTileScale() or 1;
        end);
        local math_floor_ret5 = math.floor(34 * u86 + 0.5);
        v84.Height = math.max(math_floor_ret5, v84.LinesHeight + math_floor_ret4 * 2);
        v84.Y = v82;
        v82 = v82 + v84.Height;
    end;

    setRowsHeight(v82);
    local ContentFrame = Gui:FindFirstChild("ContentFrame");
    ContentFrame = ContentFrame;
    local v87;

    if ContentFrame then
        v87 = ContentFrame:FindFirstChildWhichIsA("TextLabel", true);
    else
        v87 = ContentFrame;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "HiveCombos";
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = ContentFrame and ContentFrame.BackgroundColor3 or Color3.fromRGB(112, 112, 112);
    Frame.BackgroundTransparency = ContentFrame and ContentFrame.BackgroundTransparency or 0.5;
    Frame.Position = UDim2.new(0, 0, 0, u61.Height);
    Frame.Size = UDim2.new(1, 0, 0, v82);
    Frame:SetAttribute("Shown", v75);

    for i, v in ipairs(v74) do
        local Frame2 = Instance.new("Frame");
        Frame2.Name = v.Name;
        Frame2.BorderSizePixel = 0;
        Frame2.BackgroundColor3 = Color3.new(0, 0, 0);
        Frame2.BackgroundTransparency = i % 2 == 0 and 0.8 or 1;
        Frame2.Position = UDim2.new(0, 0, 0, v.Y);
        Frame2.Size = UDim2.new(1, 0, 0, v.Height);
        Frame2.Parent = Frame;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Label";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Position = UDim2.new(0, math_floor_ret, 0, 0);
        TextLabel.Size = UDim2.new(0, math_floor_ret2, 1, 0);
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.Font = v87 and v87.Font or Enum.Font.ArialBold;
        TextLabel.TextColor3 = v87 and v87.TextColor3 or Color3.new(1, 1, 1);
        local u88 = 1;
        pcall(function() -- Line: 171
            -- upvalues: u88 (ref)
            u88 = require(game.ReplicatedStorage.ScreenInfo).GetTileScale() or 1;
        end);
        TextLabel.TextSize = math.floor(13 * u88 + 0.5);
        TextLabel.AutoLocalize = false;
        TextLabel.Text = Translate(v.Title);
        TextLabel.Parent = Frame2;
        local TileSize = v.TileSize;
        local math_floor_ret5 = math.floor((v.Height - v.LinesHeight) / 2);
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "List";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Position = UDim2.new(0, math_floor_ret + math_floor_ret2, 0, 0);
        Frame3.Size = UDim2.new(0, v81, 1, 0);
        Frame3.Parent = Frame2;
        local v89 = v;

        for i2, v2 in ipairs(v.Defs) do
            local v90 = (i2 - 1) % v89.PerLine;
            local math_floor_ret6 = math.floor((i2 - 1) / v89.PerLine);
            local Frame4 = Instance.new("Frame");
            Frame4.Name = "Combo";
            Frame4.BackgroundTransparency = 1;
            Frame4.BorderSizePixel = 0;
            Frame4.Position = UDim2.new(0, v90 * (TileSize + math_floor_ret3), 0, math_floor_ret5 + math_floor_ret6 * (TileSize + math_floor_ret3));
            Frame4.Size = UDim2.new(0, TileSize, 0, TileSize);
            local v91 = HiveComboPiece.Make(v2, {
                MaxCell = 14,
                MaxWidth = TileSize - 2,
                MaxHeight = TileSize - 2
            });
            v91.Obj.AnchorPoint = Vector2.new(0.5, 0.5);
            v91.Obj.Position = UDim2.new(0.5, 0, 0.5, 0);

            if v89.Shaded then
                v91.Obj.GroupColor3 = Color3_fromRGB_ret;
                v91.Obj.GroupTransparency = 0.6;
            end;

            v91.Obj.Parent = Frame4;
            hookTile(Frame4, v2, nil, false);
            Frame4.Parent = Frame3;
        end;
    end;

    Frame.Parent = Gui;
end;

function v1.UpdateBox(p92) -- Line: 689
end;

function v1.UpdateBeeSelect(p93, p94) -- Line: 735
    -- upvalues: HiveCombos (copy), hiveCombos (copy), HiveComboPiece (copy), hookTile (copy), u59 (copy), UserInputService (copy)
    if HiveCombos.Enabled == false then
        return;
    end;

    if type(p94) ~= "table" then
        return;
    end;

    if not p93 then
        return;
    end;

    local Frame = p93:FindFirstChild("Frame");

    if not Frame then
        return;
    end;

    local u95 = nil;
    pcall(function() -- Line: 181
        -- upvalues: u95 (ref)
        u95 = require(game.ReplicatedStorage.ClientStatTools).GetCache();
    end);
    local u96 = u95;
    local v97 = hiveCombos(u96);

    if u96 then
        u96 = u96.Transient;
    end;

    if u96 then
        u96 = u96.RetroChallengeData;
    end;

    if u96 then
        u96 = u96.UnlockedSlots;
    end;

    local v98 = {};
    local v99 = false;

    local function v103(p100, p101) -- Line: 198
        -- upvalues: u96 (copy)
        local v102 = u96 and u96["x" .. tostring(p100)];

        return v102 and v102["y" .. tostring(p101)] and true or false;
    end;

    for i, v in ipairs(p94) do
        if type(v) == "table" then
            local v104 = tonumber(v[1]);
            local v105 = tonumber(v[2]);
            local v106 = i;

            for _, v2 in ipairs(v97) do
                local v107 = v2;

                for i2, v3 in ipairs(v2.Slots) do
                    if v3[1] == v104 and v3[2] == v105 then
                        v98[v106] = {
                            Combo = v107,
                            Place = i2
                        };
                        v99 = true;
                        break;
                    end;
                end;

                if v98[v106] then
                    break;
                end;
            end;
        end;
    end;

    if not v99 then
        return;
    end;

    local u108 = 1;
    pcall(function() -- Line: 171
        -- upvalues: u108 (ref)
        u108 = require(game.ReplicatedStorage.ScreenInfo).GetTileScale() or 1;
    end);
    local math_floor_ret = math.floor(76 * u108 + 0.5);
    local Size = p93.Size;
    local Position = Frame.Position;
    Frame.Position = UDim2.new(0, math.floor(Position.X.Scale * Size.X.Offset + Position.X.Offset + 0.5), 0, (math.floor(Position.Y.Scale * Size.Y.Offset + Position.Y.Offset + 0.5)));
    p93.Size = UDim2.new(Size.X.Scale, Size.X.Offset, Size.Y.Scale, Size.Y.Offset + math_floor_ret);

    for i = 1, #p94 do
        local v109 = Frame:FindFirstChild("Choice" .. i);
        local v110;

        if v109 and not v109:FindFirstChild("HiveComboTail") then
            local Button = v109:FindFirstChild("Button");
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "HiveComboTail";
            Frame2.BorderSizePixel = 0;
            Frame2.BackgroundColor3 = v109.BackgroundColor3;
            Frame2.BackgroundTransparency = v109.BackgroundTransparency;
            Frame2.Position = UDim2.new(0, 0, 1, 0);
            Frame2.Size = UDim2.new(1, 0, 0, math_floor_ret);
            Frame2.ZIndex = (Button and Button.ZIndex or v109.ZIndex) + 1;

            if Button then
                Button.Size = UDim2.new(Button.Size.X.Scale, Button.Size.X.Offset, Button.Size.Y.Scale, Button.Size.Y.Offset + math_floor_ret);
            end;

            local v111 = v98[i];

            if v111 then
                local Combo = v111.Combo;
                local Place = v111.Place;
                v110 = i;
                local v112 = {};

                for i2, v in ipairs(Combo.Slots) do
                    if i2 ~= Place and not v103(v[1], v[2]) then
                        v112[i2] = true;
                    end;
                end;

                local Make = HiveComboPiece.Make;
                local Def = Combo.Def;
                local v113 = {};
                local u114 = 1;
                pcall(function() -- Line: 171
                    -- upvalues: u114 (ref)
                    u114 = require(game.ReplicatedStorage.ScreenInfo).GetTileScale() or 1;
                end);
                v113.MaxWidth = math.floor(134 * u114 + 0.5);
                local u115 = 1;
                pcall(function() -- Line: 171
                    -- upvalues: u115 (ref)
                    u115 = require(game.ReplicatedStorage.ScreenInfo).GetTileScale() or 1;
                end);
                v113.MaxHeight = math.floor(68 * u115 + 0.5);
                local u116 = 1;
                pcall(function() -- Line: 171
                    -- upvalues: u116 (ref)
                    u116 = require(game.ReplicatedStorage.ScreenInfo).GetTileScale() or 1;
                end);
                v113.MaxCell = math.floor(30 * u116 + 0.5);
                v113.Dim = v112;
                v113.Mark = Place;
                local v117 = Make(Def, v113);
                local Frame3 = Instance.new("Frame");
                Frame3.Name = "HiveCombo";
                Frame3.BackgroundTransparency = 1;
                Frame3.BorderSizePixel = 0;
                Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
                Frame3.Position = UDim2.new(0.5, 0, 0.5, 0);
                Frame3.Size = UDim2.new(0, v117.Width, 0, v117.Height);
                Frame3.ZIndex = Frame2.ZIndex + 1;
                v117.Obj.AnchorPoint = Vector2.new(0.5, 0.5);
                v117.Obj.Position = UDim2.new(0.5, 0, 0.5, 0);
                v117.Obj.ZIndex = Frame3.ZIndex;
                v117.Obj.Parent = Frame3;
                hookTile(Frame3, Combo.Def, nil, true);
                u59[Frame3] = true;
                Frame3.Active = UserInputService:GetLastInputType() == Enum.UserInputType.Touch;
                Frame3.Parent = Frame2;
            else
                v110 = i;
            end;

            Frame2.Parent = v109;
        else
            v110 = i;
        end;
    end;
end;

function v1.Hide() -- Line: 871
    -- upvalues: u14 (ref)
    if not u14 then
        return;
    end;

    local v118 = u14;
    u14 = nil;
    v118.Connection:Disconnect();
    v118.Obj:Destroy();
end;

return v1;