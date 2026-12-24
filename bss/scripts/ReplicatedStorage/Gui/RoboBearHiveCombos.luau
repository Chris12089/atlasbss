-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {
    PerRow = 5,
    Width = 32,
    Height = 32
};
local Color3_fromRGB_ret = Color3.fromRGB(170, 173, 180);
local u3 = { 32, 28, 25, 22 };
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local TextService = game:GetService("TextService");
local HiveCombos = require(game.ReplicatedStorage.HiveCombos);
local HiveComboPiece = require(game.ReplicatedStorage.Gui.HiveComboPiece);
local HiveComboInfoBox = require(game.ReplicatedStorage.HiveComboInfoBox);
local Translate = require(game.ReplicatedStorage.Translate);

local function isOn() -- Line: 156
    -- upvalues: HiveCombos (copy)
    return HiveCombos.Enabled ~= false;
end;

local function activeBeeTest(u4) -- Line: 161
    if u4 then
        u4 = u4.ActiveBees;
    end;

    return function(p5, p6) -- Line: 168
        -- upvalues: u4 (copy)
        local v7 = u4 and u4["x" .. tostring(p5)];

        return v7 and v7["y" .. tostring(p6)] and true or false;
    end;
end;

local function hiveCombos(p8) -- Line: 176
    -- upvalues: HiveCombos (copy)
    if p8 then
        p8 = p8.HiveCombos;
    end;

    local v9 = {};

    for _, v in ipairs(HiveCombos.FromSaved(p8 and p8.Active or {})) do
        local v10 = HiveCombos.Get(v.Name);

        if v10 and (v.Slots and #v.Slots == #v10.Slots) then
            table.insert(v9, {
                Def = v10,
                Slots = v.Slots
            });
        end;
    end;

    return v9;
end;

local u11 = nil;
local u12 = nil;

local function usingTouch() -- Line: 206
    -- upvalues: UserInputService (copy)
    return UserInputService:GetLastInputType() == Enum.UserInputType.Touch;
end;

local function fromTop(p13) -- Line: 211
    -- upvalues: GuiService (copy)
    local AbsolutePosition = p13.AbsolutePosition;
    local v14 = p13:FindFirstAncestorWhichIsA("ScreenGui");

    if not (v14 and v14.IgnoreGuiInset) then
        AbsolutePosition = AbsolutePosition + GuiService:GetGuiInset();
    end;

    return AbsolutePosition;
end;

local function pointIsIn(p15, p16) -- Line: 227
    -- upvalues: GuiService (copy)
    local AbsolutePosition = p15.AbsolutePosition;
    local v17 = p15:FindFirstAncestorWhichIsA("ScreenGui");

    if not (v17 and v17.IgnoreGuiInset) then
        AbsolutePosition = AbsolutePosition + GuiService:GetGuiInset();
    end;

    local AbsoluteSize = p15.AbsoluteSize;
    local v18;

    if p16.X >= AbsolutePosition.X and (p16.X < AbsolutePosition.X + AbsoluteSize.X and p16.Y >= AbsolutePosition.Y) then
        v18 = p16.Y < AbsolutePosition.Y + AbsoluteSize.Y;
    else
        v18 = false;
    end;

    return v18;
end;

local function isShowing(p19) -- Line: 234
    if not p19:IsDescendantOf(game) then
        return false;
    end;

    while p19 do
        if p19:IsA("GuiObject") and not p19.Visible then
            return false;
        end;

        if p19:IsA("ScreenGui") and not p19.Enabled then
            return false;
        end;

        p19 = p19.Parent;
    end;

    return true;
end;

local function hideBox() -- Line: 252
    -- upvalues: u12 (ref)
    if not u12 then
        return;
    end;

    local v20 = u12;
    u12 = nil;
    v20.Connection:Disconnect();
    v20.Obj:Destroy();
end;

local function placeBox() -- Line: 265
    -- upvalues: u12 (ref), GuiService (copy), UserInputService (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v21 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1920, 1080);
    local Width = u12.Width;
    local Height = u12.Height;
    local v22, v23;

    if u12.ByTouch then
        local Tile = u12.Tile;
        local AbsolutePosition = Tile.AbsolutePosition;
        local v24 = Tile:FindFirstAncestorWhichIsA("ScreenGui");

        if not (v24 and v24.IgnoreGuiInset) then
            AbsolutePosition = AbsolutePosition + GuiService:GetGuiInset();
        end;

        local AbsoluteSize = u12.Tile.AbsoluteSize;
        local v25 = AbsolutePosition.X + AbsoluteSize.X + 16;
        local v26;

        if AbsolutePosition.X + AbsoluteSize.X / 2 <= v21.X / 2 then
            v26 = true;
        else
            v26 = u12.ToRight and v25 + Width <= v21.X - 6;
        end;

        v22 = v26 and v25 and v25 or AbsolutePosition.X - 16 - Width;
        v23 = AbsolutePosition.Y + AbsoluteSize.Y / 2 - Height / 2;
    else
        local MouseLocation = UserInputService:GetMouseLocation();
        local v27 = MouseLocation.X + 16;
        local v28;

        if MouseLocation.X <= v21.X / 2 then
            v28 = true;
        else
            v28 = u12.ToRight and v27 + Width <= v21.X - 6;
        end;

        v22 = v28 and v27 and v27 or MouseLocation.X - 16 - Width;
        v23 = MouseLocation.Y <= v21.Y / 2 and MouseLocation.Y + 16 or MouseLocation.Y - 16 - Height;
    end;

    local math_max_ret = math.max(6, v21.X - 6 - Width);
    local math_clamp_ret = math.clamp(v22, 6, math_max_ret);
    local math_max_ret2 = math.max(6, v21.Y - 6 - Height);
    local math_clamp_ret2 = math.clamp(v23, 6, math_max_ret2);
    u12.Obj.Position = UDim2.new(0, math.floor(math_clamp_ret + 0.5), 0, (math.floor(math_clamp_ret2 + 0.5)));
end;

local function showBox(p29, u30, u31, p32, p33) -- Line: 296
    -- upvalues: u12 (ref), u11 (ref), Players (copy), HiveComboInfoBox (copy), RunService (copy), isShowing (copy), UserInputService (copy), GuiService (copy), placeBox (copy)
    if u12 then
        local v34 = u12;
        u12 = nil;
        v34.Connection:Disconnect();
        v34.Obj:Destroy();
    end;

    if not (u11 and u11.Parent) then
        local LocalPlayer = Players.LocalPlayer;

        if LocalPlayer then
            LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
        end;

        if not LocalPlayer then
            return;
        end;

        u11 = Instance.new("ScreenGui");
        u11.Name = "RoboBearHiveComboBox";
        u11.ResetOnSpawn = false;
        u11.IgnoreGuiInset = true;
        u11.DisplayOrder = 10;
        u11.Parent = LocalPlayer;
    end;

    local v35 = HiveComboInfoBox.Make(p29);
    v35.Obj.AnchorPoint = Vector2.new(0, 0);
    v35.Obj.Parent = u11;
    u12 = {
        Tile = u30,
        Clip = u31,
        Obj = v35.Obj,
        Width = v35.Width,
        Height = v35.Height,
        ByTouch = p32 == true,
        ToRight = p33 == true
    };
    local u36 = u12;
    u12.Connection = RunService.RenderStepped:Connect(function() -- Line: 330
        -- upvalues: u12 (ref), u36 (copy), isShowing (ref), u30 (copy), UserInputService (ref), GuiService (ref), u31 (copy), placeBox (ref)
        if u12 ~= u36 then
            return;
        end;

        local v37 = not isShowing(u30);

        if not (v37 or u36.ByTouch) then
            local MouseLocation = UserInputService:GetMouseLocation();
            local v38 = u30;
            local AbsolutePosition = v38.AbsolutePosition;
            local v39 = v38:FindFirstAncestorWhichIsA("ScreenGui");

            if not (v39 and v39.IgnoreGuiInset) then
                AbsolutePosition = AbsolutePosition + GuiService:GetGuiInset();
            end;

            local AbsoluteSize = v38.AbsoluteSize;
            local v40;

            if MouseLocation.X >= AbsolutePosition.X and (MouseLocation.X < AbsolutePosition.X + AbsoluteSize.X and MouseLocation.Y >= AbsolutePosition.Y) then
                v40 = MouseLocation.Y < AbsolutePosition.Y + AbsoluteSize.Y;
            else
                v40 = false;
            end;

            v37 = not v40;

            if not v37 then
                if u31 == nil then
                    v37 = false;
                else
                    local v41 = u31;
                    local AbsolutePosition2 = v41.AbsolutePosition;
                    local v42 = v41:FindFirstAncestorWhichIsA("ScreenGui");

                    if not (v42 and v42.IgnoreGuiInset) then
                        AbsolutePosition2 = AbsolutePosition2 + GuiService:GetGuiInset();
                    end;

                    local AbsoluteSize2 = v41.AbsoluteSize;
                    local v43;

                    if MouseLocation.X >= AbsolutePosition2.X and (MouseLocation.X < AbsolutePosition2.X + AbsoluteSize2.X and MouseLocation.Y >= AbsolutePosition2.Y) then
                        v43 = MouseLocation.Y < AbsolutePosition2.Y + AbsoluteSize2.Y;
                    else
                        v43 = false;
                    end;

                    v37 = not v43;
                end;
            end;
        end;

        if not v37 then
            placeBox();

            return;
        end;

        if not u12 then
            return;
        end;

        local v44 = u12;
        u12 = nil;
        v44.Connection:Disconnect();
        v44.Obj:Destroy();
    end);
    placeBox();
end;

local function hookTile(u45, u46, u47, u48) -- Line: 356
    -- upvalues: UserInputService (copy), showBox (copy), u12 (ref)
    u45.MouseEnter:Connect(function() -- Line: 360
        -- upvalues: UserInputService (ref), showBox (ref), u46 (copy), u45 (copy), u47 (copy), u48 (copy)
        if UserInputService:GetLastInputType() == Enum.UserInputType.Touch then
            return;
        end;

        if not UserInputService.MouseEnabled then
            return;
        end;

        showBox(u46, u45, u47, false, u48);
    end);
    u45.MouseLeave:Connect(function() -- Line: 366
        -- upvalues: u12 (ref), u45 (copy)
        if u12 and (u12.Tile == u45 and not u12.ByTouch) then
            if not u12 then
                return;
            end;

            local v49 = u12;
            u12 = nil;
            v49.Connection:Disconnect();
            v49.Obj:Destroy();
        end;
    end);
    local u50 = nil;
    u45.InputBegan:Connect(function(p51) -- Line: 376
        -- upvalues: u50 (ref)
        if p51.UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        u50 = {
            At = p51.Position,
            Time = os.clock()
        };
    end);
    u45.InputEnded:Connect(function(p52) -- Line: 381
        -- upvalues: u50 (ref), u12 (ref), u45 (copy), showBox (ref), u46 (copy), u47 (copy), u48 (copy)
        if p52.UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        local v53 = u50;
        u50 = nil;

        if not v53 then
            return;
        end;

        if os.clock() - v53.Time > 0.5 then
            return;
        end;

        if (p52.Position - v53.At).Magnitude > 12 then
            return;
        end;

        if not u12 or u12.Tile ~= u45 then
            showBox(u46, u45, u47, true, u48);

            return;
        end;

        if not u12 then
            return;
        end;

        local v54 = u12;
        u12 = nil;
        v54.Connection:Disconnect();
        v54.Obj:Destroy();
    end);
end;

UserInputService.TouchStarted:Connect(function(p55) -- Line: 405
    -- upvalues: u12 (ref), GuiService (copy)
    if not (u12 and u12.ByTouch) then
        return;
    end;

    local v56 = Vector2.new(p55.Position.X, p55.Position.Y) + GuiService:GetGuiInset();
    local Tile = u12.Tile;
    local AbsolutePosition = Tile.AbsolutePosition;
    local v57 = Tile:FindFirstAncestorWhichIsA("ScreenGui");

    if not (v57 and v57.IgnoreGuiInset) then
        AbsolutePosition = AbsolutePosition + GuiService:GetGuiInset();
    end;

    local AbsoluteSize = Tile.AbsoluteSize;
    local v58;

    if v56.X >= AbsolutePosition.X and (v56.X < AbsolutePosition.X + AbsoluteSize.X and v56.Y >= AbsolutePosition.Y) then
        v58 = v56.Y < AbsolutePosition.Y + AbsoluteSize.Y;
    else
        v58 = false;
    end;

    if not v58 then
        if not u12 then
            return;
        end;

        local v59 = u12;
        u12 = nil;
        v59.Connection:Disconnect();
        v59.Obj:Destroy();
    end;
end);
local u60 = setmetatable({}, {
    __mode = "k"
});
UserInputService.LastInputTypeChanged:Connect(function() -- Line: 424, Name: setChipsTakeTaps
    -- upvalues: UserInputService (copy), u60 (copy)
    local v61 = UserInputService:GetLastInputType() == Enum.UserInputType.Touch;

    for i, _ in pairs(u60) do
        i.Active = v61;
    end;
end);
local u62 = setmetatable({}, {
    __mode = "k"
});

local function beesHeight(p63, p64, p65, p66) -- Line: 438
    if p63 <= 0 then
        return 0;
    end;

    local math_floor_ret = math.floor((p66 + p65) / (p64 + p65));
    local v67 = p63 / math.max(1, math_floor_ret);

    return math.ceil(v67) * (p64 + p65) - p65;
end;

local function listHeight(p68, p69) -- Line: 447
    return p69 * p68.Height + (p69 - 1) * 4;
end;

local function sectionHeight(p70, p71) -- Line: 452
    local v72 = 0;

    for i, v in ipairs(p71) do
        if i > 1 then
            v72 = v72 + 2;
        end;

        v72 = v72 + 26 + (v * p70.Height + (v - 1) * 4);
    end;

    return v72;
end;

function v1.UpdateActivePanel(p73, p74, p75) -- Line: 466
    -- upvalues: u62 (copy), HiveCombos (copy), hiveCombos (copy), u2 (copy), u3 (copy), sectionHeight (copy), Translate (copy), HiveComboPiece (copy), Color3_fromRGB_ret (copy), hookTile (copy)
    if not p73 then
        return;
    end;

    local Parent = p73.Parent;
    local v76 = p73:FindFirstChildOfClass("UIGridLayout");

    if not (Parent and v76) then
        return;
    end;

    if not u62[v76] then
        u62[v76] = v76.CellSize;
    end;

    local v77 = {};
    local v78 = {};
    local v79 = 0;

    if HiveCombos.Enabled ~= false and p74 then
        local u80;

        if p74 then
            u80 = p74.ActiveBees;
        else
            u80 = p74;
        end;

        local function v84(p81, p82) -- Line: 168
            -- upvalues: u80 (copy)
            local v83 = u80 and u80["x" .. tostring(p81)];

            return v83 and v83["y" .. tostring(p82)] and true or false;
        end;

        for _, v in ipairs((hiveCombos(p75))) do
            local v85 = true;

            for _, v2 in ipairs(v.Slots) do
                if not v84(v2[1], v2[2]) then
                    v85 = false;
                    break;
                end;
            end;

            table.insert(v85 and v77 and v77 or v78, v.Def);
        end;

        for _, v in pairs(p74.ActiveBees or {}) do
            for _, _ in pairs(v) do
                v79 = v79 + 1;
            end;
        end;
    end;

    local v86 = {};

    if #v77 > 0 then
        table.insert(v86, {
            Name = "Active",
            Title = "Active Combos",
            Shaded = false,
            Defs = v77
        });
    end;

    if #v78 > 0 then
        table.insert(v86, {
            Name = "Inactive",
            Title = "Inactive Combos",
            Shaded = true,
            Defs = v78
        });
    end;

    local HiveComboLog = Parent:FindFirstChild("HiveComboLog");

    if #v86 <= 0 then
        if HiveComboLog then
            HiveComboLog:Destroy();
        end;

        v76.CellSize = u62[v76];

        return;
    end;

    local v87 = p73:FindFirstChildOfClass("UIPadding");
    local v88 = v87 and (v87.PaddingLeft.Offset or 0) or 0;
    local v89 = v87 and (v87.PaddingRight.Offset or 0) or 0;
    local v90 = v87 and v87.PaddingBottom.Offset or 0;
    local v91 = p73.Size.X.Offset - v88 - v89;
    local v92 = p73.Size.Y.Offset - (v87 and (v87.PaddingTop.Offset or 0) or 0) - v90;
    local Offset = v76.CellPadding.Y.Offset;
    local v93 = u2;

    for _, v in ipairs(v86) do
        v.RowsNeeded = math.ceil(#v.Defs / v93.PerRow);
    end;

    local v94 = {};

    if #v86 == 1 then
        for i = math.min(v86[1].RowsNeeded, 2), 1, -1 do
            table.insert(v94, { i });
            local _ = i;
        end;
    else
        local math_min_ret = math.min(v86[1].RowsNeeded, 2);
        local math_min_ret2 = math.min(v86[2].RowsNeeded, 2);

        for i = math_min_ret + math_min_ret2, 2, -1 do
            local v95 = i;

            for i2 = math_min_ret, 1, -1 do
                local v96 = v95 - i2;
                local v97;

                if v96 >= 1 and v96 <= math_min_ret2 then
                    table.insert(v94, { i2, v96 });
                    v97 = i2;
                else
                    v97 = i2;
                end;
            end;
        end;
    end;

    local v98 = nil;
    local v99 = nil;

    for _, v in ipairs(u3) do
        local v100 = v;

        for _, v2 in ipairs(v94) do
            local v101 = v92 - sectionHeight(v93, v2) - 4;
            local v102;

            if v79 <= 0 then
                v102 = 0;
            else
                local math_floor_ret = math.floor((v91 + Offset) / (v100 + Offset));
                local v103 = v79 / math.max(1, math_floor_ret);
                v102 = math.ceil(v103) * (v100 + Offset) - Offset;
            end;

            if v102 <= v101 then
                v99 = v100;
                v98 = v2;
                break;
            end;
        end;

        if v98 then
            break;
        end;
    end;

    if not v98 then
        v98 = v94[#v94];
        v99 = u3[#u3];
    end;

    v76.CellSize = UDim2.new(0, v99, 0, v99);
    local v104 = "";

    for i, v in ipairs(v86) do
        v.Rows = v98[i];
        local v105 = v104 .. v.Name .. ":" .. v.Rows .. "|";

        for _, v2 in ipairs(v.Defs) do
            v105 = v105 .. v2.Name .. ";";
        end;

        v104 = v105 .. "/";
    end;

    if HiveComboLog and HiveComboLog:GetAttribute("Shown") == v104 then
        return;
    end;

    if HiveComboLog then
        HiveComboLog:Destroy();
    end;

    local v106 = sectionHeight(v93, v98);
    local Position = p73.Position;
    local Size = p73.Size;
    local Frame = Instance.new("Frame");
    Frame.Name = "HiveComboLog";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.AnchorPoint = Vector2.new(0, 1);
    Frame.Position = UDim2.new(Position.X.Scale, Position.X.Offset + v88, Position.Y.Scale + Size.Y.Scale, Position.Y.Offset + Size.Y.Offset - v90);
    Frame.Size = UDim2.new(0, v91, 0, v106);
    Frame.ZIndex = p73.ZIndex + 1;
    Frame:SetAttribute("Shown", v104);
    local ActiveBeesTxt = Parent:FindFirstChild("ActiveBeesTxt");
    local v107 = 0;
    local v108 = {};

    for i, v in ipairs(v86) do
        if i > 1 then
            v107 = v107 + 2;
        end;

        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = v.Name .. "Header";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Position = UDim2.new(0, -v88, 0, v107);
        TextLabel.Size = UDim2.new(1, v88 + v89, 0, 26);
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.AutoLocalize = false;
        TextLabel.Text = Translate(v.Title);

        if ActiveBeesTxt and ActiveBeesTxt:IsA("TextLabel") then
            TextLabel.FontFace = ActiveBeesTxt.FontFace;
            TextLabel.TextSize = ActiveBeesTxt.TextSize;
            TextLabel.TextColor3 = ActiveBeesTxt.TextColor3;
            TextLabel.TextStrokeTransparency = ActiveBeesTxt.TextStrokeTransparency;
            TextLabel.TextStrokeColor3 = ActiveBeesTxt.TextStrokeColor3;
        else
            TextLabel.FontFace = Font.new("rbxasset://fonts/families/Inconsolata.json", Enum.FontWeight.Bold);
            TextLabel.TextSize = 24;
            TextLabel.TextColor3 = Color3.fromRGB(240, 247, 251);
        end;

        TextLabel.Parent = Frame;
        table.insert(v108, TextLabel);
        local v109 = v107 + 26;
        local v110 = v.RowsNeeded > v.Rows;
        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.Name = v.Name .. "List";
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.Position = UDim2.new(0, 0, 0, v109);
        local Rows = v.Rows;
        ScrollingFrame.Size = UDim2.new(1, 0, 0, Rows * v93.Height + (Rows - 1) * 4);
        local RowsNeeded = v.RowsNeeded;
        ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, RowsNeeded * v93.Height + (RowsNeeded - 1) * 4);
        ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
        ScrollingFrame.ScrollingEnabled = v110;
        ScrollingFrame.ScrollBarThickness = v110 and 4 or 0;
        ScrollingFrame.ScrollBarImageColor3 = TextLabel.TextColor3;
        ScrollingFrame.Parent = Frame;
        local Rows2 = v.Rows;
        v107 = v109 + (Rows2 * v93.Height + (Rows2 - 1) * 4);
        local v111 = v;

        for i2, v2 in ipairs(v.Defs) do
            local v112 = (i2 - 1) % v93.PerRow;
            local math_floor_ret = math.floor((i2 - 1) / v93.PerRow);
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "Combo";
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.Position = UDim2.new(0, v112 * (v93.Width + 4), 0, math_floor_ret * (v93.Height + 4));
            Frame2.Size = UDim2.new(0, v93.Width, 0, v93.Height);
            local v113 = HiveComboPiece.Make(v2, {
                MaxCell = 14,
                MaxWidth = v93.Width - 2,
                MaxHeight = v93.Height - 2
            });
            v113.Obj.AnchorPoint = Vector2.new(0.5, 0.5);
            v113.Obj.Position = UDim2.new(0.5, 0, 0.5, 0);

            if v111.Shaded then
                v113.Obj.GroupColor3 = Color3_fromRGB_ret;
                v113.Obj.GroupTransparency = 0.6;
            end;

            v113.Obj.Parent = Frame2;
            hookTile(Frame2, v2, ScrollingFrame, false);
            Frame2.Parent = ScrollingFrame;
        end;
    end;

    Frame.Parent = Parent;
    local TextSize = v108[1].TextSize;

    while TextSize > 14 do
        local v114 = true;

        for _, v in ipairs(v108) do
            if not v.TextFits then
                v114 = false;
            end;
        end;

        if v114 then
            break;
        end;

        TextSize = TextSize - 1;

        for _, v in ipairs(v108) do
            v.TextSize = TextSize;
        end;
    end;
end;

local function fitSecondLine(u115, p116) -- Line: 746
    -- upvalues: TextService (copy)
    u115.TextScaled = false;
    u115.Size = UDim2.new(u115.Size.X.Scale, p116, u115.Size.Y.Scale, u115.Size.Y.Offset);
    local TextFits = u115.TextFits;

    if u115.Font ~= Enum.Font.Unknown then
        local success, result = pcall(function() -- Line: 757
            -- upvalues: TextService (ref), u115 (copy)
            return TextService:GetTextSize(u115.Text, u115.TextSize, u115.Font, Vector2.new(100000, 100000));
        end);

        if success then
            TextFits = result.X <= p116;
        end;
    end;

    u115.TextScaled = not TextFits;
end;

local function clearChip(p117) -- Line: 770
    -- upvalues: u60 (copy), fitSecondLine (copy)
    local HiveCombo = p117:FindFirstChild("HiveCombo");

    if HiveCombo then
        u60[HiveCombo] = nil;
        HiveCombo:Destroy();
    end;

    local Text2 = p117:FindFirstChild("Text2");
    local v118;

    if Text2 then
        v118 = Text2:GetAttribute("WidthWithoutHiveCombo");
    else
        v118 = Text2;
    end;

    if v118 and Text2.Size.X.Offset ~= v118 then
        fitSecondLine(Text2, v118);
    end;
end;

local function addChip(p119, p120, p121, p122) -- Line: 789
    -- upvalues: clearChip (copy), HiveComboPiece (copy), hookTile (copy), u60 (copy), UserInputService (copy), fitSecondLine (copy)
    local v123 = p120.Def.Name .. "|" .. p121 .. "|";
    local v124 = {};

    for i, v in ipairs(p120.Slots) do
        if i == p121 or p122(v[1], v[2]) then
            v123 = v123 .. "+";
        else
            v124[i] = true;
            v123 = v123 .. "-";
        end;
    end;

    local HiveCombo = p119:FindFirstChild("HiveCombo");

    if HiveCombo and HiveCombo:GetAttribute("Shown") == v123 then
        return;
    end;

    clearChip(p119);
    local Frame = Instance.new("Frame");
    Frame.Name = "HiveCombo";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.AnchorPoint = Vector2.new(1, 0.5);
    Frame.Position = UDim2.new(1, -8, 0.5, 0);
    Frame.Size = UDim2.new(0, 88, 0, 66);
    Frame.ZIndex = 2;
    Frame:SetAttribute("Shown", v123);
    local v125 = HiveComboPiece.Make(p120.Def, {
        MaxWidth = 88,
        MaxHeight = 66,
        MaxCell = 28,
        Dim = v124,
        Mark = p121
    });
    v125.Obj.AnchorPoint = Vector2.new(0.5, 0.5);
    v125.Obj.Position = UDim2.new(0.5, 0, 0.5, 0);
    v125.Obj.Parent = Frame;
    hookTile(Frame, p120.Def, nil, true);
    u60[Frame] = true;
    Frame.Active = UserInputService:GetLastInputType() == Enum.UserInputType.Touch;
    Frame.Parent = p119;
    local Text2 = p119:FindFirstChild("Text2");
    local Parent = p119.Parent;
    local v126 = Parent and (Parent:IsA("GuiObject") and Parent.Size.X.Offset) or 0;

    if Text2 and v126 > 0 then
        local Attribute = Text2:GetAttribute("WidthWithoutHiveCombo");

        if not Attribute then
            Attribute = Text2.Size.X.Offset;
            Text2:SetAttribute("WidthWithoutHiveCombo", Attribute);
        end;

        local math_floor_ret = math.floor(v126 - 8 - 88 - 6 - (Text2.Position.X.Scale * v126 + Text2.Position.X.Offset));
        local math_min_ret = math.min(Attribute, math_floor_ret);
        fitSecondLine(Text2, (math.max(40, math_min_ret)));
    end;
end;

function v1.UpdateBeeOptions(p127, p128, p129) -- Line: 862
    -- upvalues: HiveCombos (copy), hiveCombos (copy), addChip (copy), clearChip (copy)
    if not p127 then
        return;
    end;

    local v130, v131;

    if HiveCombos.Enabled ~= false and (p129 and p128) then
        v130 = hiveCombos(p129);
        local u132 = p129.RoboChallenges and p129.RoboChallenges.ActiveChallenge;

        if u132 then
            u132 = u132.ActiveBees;
        end;

        v131 = function(p133, p134) -- Line: 168
            -- upvalues: u132 (copy)
            local v135 = u132 and u132["x" .. tostring(p133)];

            return v135 and v135["y" .. tostring(p134)] and true or false;
        end;
    else
        v130 = nil;
        v131 = nil;
    end;

    for i, v in pairs(p127) do
        local v136;

        if v130 then
            if type(i) == "number" then
                v136 = p128[i];
            else
                v136 = false;
            end;
        else
            v136 = v130;
        end;

        local v137 = nil;
        local v138 = nil;
        local v139;

        if v136 and v.Visible then
            local v140 = tonumber(v136[1]);
            local v141 = tonumber(v136[2]);
            v139 = v;

            for _, v2 in ipairs(v130) do
                local v142 = v2;

                for i2, v3 in ipairs(v2.Slots) do
                    if v3[1] == v140 and v3[2] == v141 then
                        v138 = i2;
                        v137 = v142;
                        break;
                    end;
                end;

                if v137 then
                    break;
                end;
            end;
        else
            v139 = v;
        end;

        if v137 then
            addChip(v139, v137, v138, v131);
        else
            clearChip(v139);
        end;
    end;
end;

function v1.Hide() -- Line: 908
    -- upvalues: u12 (ref)
    if not u12 then
        return;
    end;

    local v143 = u12;
    u12 = nil;
    v143.Connection:Disconnect();
    v143.Obj:Destroy();
end;

return v1;