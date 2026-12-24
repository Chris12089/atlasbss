-- Decompiled with Potassium's decompiler.

local u1 = {};
require(game.ReplicatedStorage.CellTools);
local HCCellTypes = require(game.ReplicatedStorage.HCCellTypes);
local EggTypes = require(game.ReplicatedStorage.EggTypes);
local Menus = require(game.ReplicatedStorage.Menus);
require(game.ReplicatedStorage.Events);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local HoneycombTools = require(game.ReplicatedStorage.HoneycombTools);
local EggBeeFace = require(game.ReplicatedStorage.Gui.EggBeeFace);
local UDim2_new_ret = UDim2.new(0, 90, 0, 90);
local UserInputService = game:GetService("UserInputService");
local _ = require(game.ReplicatedFirst.PlaceInfo).IsHiveHub;

local function udim2(p2, p3) -- Line: 26
    return UDim2.new(p2, 0, p3, 0);
end;

local Value = script:WaitForChild("Color").Value;
local EggRow = script:WaitForChild("EggRow");
ScreenInfo.ResizeGui(EggRow);

if ScreenInfo.CheckIfMobile() then
    EggRow.BackgroundColor3 = Color3.fromRGB(143, 150, 147);
end;

local Size = EggRow.Size;
local u4 = nil;

local function isGridView() -- Line: 88
    return require(game.ReplicatedStorage.ClientStatTools).GetSetting("EggMenuGridView", false) == true;
end;

local u5 = nil;
local u6 = nil;

local function menuActive() -- Line: 102
    -- upvalues: u6 (ref), u5 (ref)
    return u6 and u6.IsOpen and u5;
end;

local function getGridMetrics() -- Line: 106
    -- upvalues: ScreenInfo (copy), Size (copy), u6 (ref)
    local TileScale = ScreenInfo.GetTileScale();
    local math_floor_ret = math.floor(6 * TileScale + 0.5);
    local math_max_ret = math.max(2, math_floor_ret);
    local math_floor_ret2 = math.floor(6 * TileScale + 0.5);
    local math_max_ret2 = math.max(2, math_floor_ret2);

    return math.floor((Size.X.Offset - (u6 and u6.ScrollBarThickness or 0) - 2 - math_max_ret2 * 2 - math_max_ret * 3) / 4), math_max_ret, math_max_ret2;
end;

function u1.ArrangeRows(p7, p8) -- Line: 126
    -- upvalues: u6 (ref), u5 (ref), getGridMetrics (copy), Size (copy), u4 (ref)
    if not (u6 and u6.IsOpen and u5) then
        return;
    end;

    local v9 = {};

    for _, v in ipairs(u5) do
        if v.Update() then
            table.insert(v9, v);
        end;
    end;

    local v10 = require(game.ReplicatedStorage.ClientStatTools).GetSetting("EggMenuGridView", false) == true;
    local v11;

    if v10 then
        local v12, v13, v14 = getGridMetrics();
        local v15 = v12 + v13;

        for i, v in ipairs(v9) do
            local math_floor_ret = math.floor((i - 1) / 4);
            v.Position = UDim2.new(0, v14 + (i - 1) % 4 * v15, 0, math_floor_ret * v15);
        end;

        v11 = math.ceil(#v9 / 4) * v15 + v14;
    else
        local UDim2_new_ret2 = UDim2.new(0, 0, 0, Size.Y.Offset * 1.125);
        local UDim2_new_ret3 = UDim2.new(0, 0, 0, 0);

        for _, v in ipairs(v9) do
            v.Position = UDim2_new_ret3;
            UDim2_new_ret3 = UDim2_new_ret3 + UDim2_new_ret2;
        end;

        v11 = UDim2_new_ret3.Y.Offset;
    end;

    if u4 then
        u4.Visible = not v10 or #v9 == 0;
    end;

    if u6.SubmenuButtonsRow then
        v11 = v11 + u6.SubmenuButtonsRow.AbsoluteSize.Y * 1.5;
    end;

    if u6.OptionsRow then
        v11 = v11 + (u6.OptionsRow.Size.Y.Offset + (u6.RowPadY or 0));
    end;

    u6.ForcedContentCanvasSize = UDim2.new(1, 0, 0, v11);

    if u6.Canvas ~= nil then
        u6.Canvas.CanvasSize = u6.ForcedContentCanvasSize;
    end;

    for _, v in ipairs(v9) do
        if p7 then
            v.Obj.Position = v.Position;

            if p8 then
                v.Obj:TweenPosition(v.Position, "Out", "Linear", 0.01, true);
            end;
        else
            v.Obj:TweenPosition(v.Position, "Out", "Elastic", 0.7, true);
        end;
    end;
end;

function u1.Resize() -- Line: 216
end;

local TweenService = game:GetService("TweenService");

local function scaleSize(p16, p17) -- Line: 268
    return UDim2.new(p16.X.Scale * p17, p16.X.Offset * p17, p16.Y.Scale * p17, p16.Y.Offset * p17);
end;

local function springSize(u18, u19, u20, u21, u22, u23) -- Line: 272
    -- upvalues: TweenService (copy)
    task.spawn(function() -- Line: 277
        -- upvalues: u18 (copy), u22 (copy), u21 (copy), u19 (copy), u20 (copy), TweenService (ref), u23 (copy)
        local os_clock_ret = os.clock();

        while u18.Parent and u22() do
            local v24 = (os.clock() - os_clock_ret) / u21;

            if v24 >= 1 then
                u18.Size = u20;

                if u23 then
                    u23();
                end;

                return;
            end;

            u18.Size = u19:Lerp(u20, TweenService:GetValue(v24, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out));
            task.wait();
        end;
    end);
end;

local function makeDraggable(u25, u26, u27, u28) -- Line: 303
    -- upvalues: u6 (ref), UserInputService (copy), TweenService (copy)
    local u29 = false;
    local u30 = 0;
    local u31 = nil;
    local u32 = nil;
    local u33 = 0;
    u25.InputBegan:Connect(function(u34) -- Line: 314
        -- upvalues: u6 (ref), u26 (copy), u29 (ref), u30 (ref), u31 (ref), u25 (copy), UserInputService (ref), u27 (copy), u28 (copy), TweenService (ref), u33 (ref), u32 (ref)
        if u6 and u6:ChildIsOpen() then
            return;
        end;

        if u34.UserInputType ~= Enum.UserInputType.MouseButton1 and u34.UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        if u34.UserInputState ~= Enum.UserInputState.Begin then
            return;
        end;

        local os_clock_ret = os.clock();
        local Position = u34.Position;
        local v35 = nil;
        local v36, v37;

        if u26.Draggable then
            if u29 then
                return;
            end;

            u29 = true;
            u30 = u30 + 1;

            if u31 then
                u25.Size = u31;
            end;

            u31 = u25.Size;
            local u38 = u31;
            local u39 = u34.UserInputType == Enum.UserInputType.MouseButton1;
            u39 = u39;
            local v40;

            if u39 then
                v40 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1);
            end;

            local function where() -- Line: 362
                -- upvalues: u39 (copy), UserInputService (ref), u34 (copy)
                if u39 then
                    return UserInputService:GetMouseLocation();
                end;

                return Vector2.new(u34.Position.X, u34.Position.Y);
            end;

            if u39 then
                v36 = UserInputService:GetMouseLocation();
            else
                v36 = Vector2.new(u34.Position.X, u34.Position.Y);
            end;

            local math_max_ret = math.max(4, 0.16 * (u25.AbsoluteSize.X + u25.AbsoluteSize.Y) / 2);
            local v41 = 0.96;
            local v42 = nil;

            while not v42 do
                u25.Size = UDim2.new(u38.X.Scale * v41, u38.X.Offset * v41, u38.Y.Scale * v41, u38.Y.Offset * v41);
                task.wait();

                if u25.Parent then
                    if u34.UserInputState == Enum.UserInputState.End or (u34.UserInputState == Enum.UserInputState.Cancel or v40 and not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)) then
                        v42 = "LetGo";
                    else
                        local v43;

                        if u39 then
                            v43 = UserInputService:GetMouseLocation();
                        else
                            v43 = Vector2.new(u34.Position.X, u34.Position.Y);
                        end;

                        local v44 = (v43 - v36).Magnitude / math_max_ret;

                        if v44 >= 1 then
                            v42 = "Off";
                        else
                            v41 = 0.96 + -0.09999999999999998 * v44;
                        end;
                    end;
                else
                    v42 = "Gone";
                end;
            end;

            u29 = false;

            if v42 == "Gone" then
                u31 = nil;

                return;
            end;

            u25.Size = u38;

            if v42 == "LetGo" then
                if u27 then
                    u27(os_clock_ret);
                end;

                if u28 then
                    u28();
                end;

                local u45 = u30;
                local u46 = u25;
                local UDim2_new_ret2 = UDim2.new(u38.X.Scale * v41, u38.X.Offset * v41, u38.Y.Scale * v41, u38.Y.Offset * v41);

                local function u47() -- Line: 418
                    -- upvalues: u45 (copy), u30 (ref)
                    return u45 == u30;
                end;

                local function u48() -- Line: 420
                    -- upvalues: u31 (ref)
                    u31 = nil;
                end;

                local u49 = 0.7;
                task.spawn(function() -- Line: 277
                    -- upvalues: u46 (copy), u47 (copy), u49 (copy), UDim2_new_ret2 (copy), u38 (copy), TweenService (ref), u48 (copy)
                    local os_clock_ret2 = os.clock();

                    while u46.Parent and u47() do
                        local v50 = (os.clock() - os_clock_ret2) / u49;

                        if v50 >= 1 then
                            u46.Size = u38;

                            if u48 then
                                u48();
                            end;

                            return;
                        end;

                        u46.Size = UDim2_new_ret2:Lerp(u38, TweenService:GetValue(v50, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out));
                        task.wait();
                    end;
                end);

                return;
            end;

            u31 = nil;
            v37 = true;

            if not u39 then
                v36 = v35;
            end;
        else
            v36 = v35;
            v37 = false;
        end;

        if u27 then
            u27(os_clock_ret);
        end;

        if not u26.Draggable then
            if u26.Pressable then
                u34.Changed:Connect(function(p51) -- Line: 442
                    -- upvalues: u34 (copy), u28 (ref)
                    if u34.UserInputState == Enum.UserInputState.End and u28 then
                        u28();
                    end;
                end);
            end;

            return;
        end;

        local u52 = true;
        local v53 = u33 + 1;
        u33 = v53;
        local Position2 = u25.Position;
        local u54 = Position2;

        local function update(p55) -- Line: 477
            -- upvalues: u52 (ref), u54 (ref), Position (copy), u25 (ref), Position2 (copy)
            if not u52 then
                return;
            end;

            if p55 == u54 then
                return;
            end;

            u54 = p55;
            local v56 = p55 - Position;
            u25.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v56.X, Position2.Y.Scale, Position2.Y.Offset + v56.Y);
        end;

        u34.Changed:Connect(function(p57) -- Line: 487
            -- upvalues: u34 (copy), u52 (ref), u54 (ref), Position (copy), u25 (ref), Position2 (copy), u28 (ref)
            if u34.UserInputState ~= Enum.UserInputState.Change then
                if u34.UserInputState == Enum.UserInputState.End then
                    u52 = false;

                    if u28 then
                        u28();
                    end;
                end;

                return;
            end;

            local Position3 = u34.Position;

            if not u52 then
                return;
            end;

            if Position3 == u54 then
                return;
            end;

            u54 = Position3;
            local v58 = Position3 - Position;
            u25.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v58.X, Position2.Y.Scale, Position2.Y.Offset + v58.Y);
        end);

        if v37 then
            local Size2 = u25.Size;
            local u59 = u25;
            local UDim2_new_ret2 = UDim2.new(Size2.X.Scale * 0.85, Size2.X.Offset * 0.85, Size2.Y.Scale * 0.85, Size2.Y.Offset * 0.85);

            local function u60() -- Line: 510
                -- upvalues: u52 (ref)
                return u52;
            end;

            local u61 = 0.5;
            local u62 = nil;
            task.spawn(function() -- Line: 277
                -- upvalues: u59 (copy), u60 (copy), u61 (copy), UDim2_new_ret2 (copy), Size2 (copy), TweenService (ref), u62 (copy)
                local os_clock_ret2 = os.clock();

                while u59.Parent and u60() do
                    local v63 = (os.clock() - os_clock_ret2) / u61;

                    if v63 >= 1 then
                        u59.Size = Size2;

                        if u62 then
                            u62();
                        end;

                        return;
                    end;

                    u59.Size = UDim2_new_ret2:Lerp(Size2, TweenService:GetValue(v63, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out));
                    task.wait();
                end;
            end);

            if u34.UserInputState == Enum.UserInputState.End then
                u52 = false;

                if u28 then
                    u28();
                end;
            elseif not v36 then
                local Position3 = u34.Position;

                if u52 and Position3 ~= u54 then
                    u54 = Position3;
                    local v64 = Position3 - Position;
                    u25.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v64.X, Position2.Y.Scale, Position2.Y.Offset + v64.Y);
                end;
            end;
        end;

        if (UserInputService.MouseEnabled or UserInputService.GamepadEnabled) and u34.UserInputType == Enum.UserInputType.MouseButton1 then
            while u52 and v53 == u33 do
                if v36 then
                    local MouseLocation = UserInputService:GetMouseLocation();
                    local v65 = Position + Vector3.new(MouseLocation.X - v36.X, MouseLocation.Y - v36.Y, 0);

                    if u52 and v65 ~= u54 then
                        u54 = v65;
                        local v66 = v65 - Position;
                        u25.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v66.X, Position2.Y.Scale, Position2.Y.Offset + v66.Y);
                    end;
                elseif u32 then
                    local Position3 = u32.Position;

                    if u52 and Position3 ~= u54 then
                        u54 = Position3;
                        local v67 = Position3 - Position;
                        u25.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v67.X, Position2.Y.Scale, Position2.Y.Offset + v67.Y);
                    end;
                end;

                task.wait();
            end;
        end;
    end);
    u25.InputChanged:Connect(function(p68) -- Line: 545
        -- upvalues: u26 (copy), u32 (ref)
        if not u26.Draggable then
            return;
        end;

        if p68.UserInputType == Enum.UserInputType.MouseMovement or p68.UserInputType == Enum.UserInputType.Touch then
            u32 = p68;
        end;
    end);
end;

local function makeRow(u69) -- Line: 569
    -- upvalues: EggTypes (copy), EggRow (copy), ScreenInfo (copy), getGridMetrics (copy), ClientStatCache (copy), EggBeeFace (copy), HCCellTypes (copy), u1 (copy), u6 (ref), UDim2_new_ret (copy), HoneycombTools (copy), makeDraggable (copy), UserInputService (copy)
    local Type = EggTypes:GetType(u69);

    if Type.Hidden or Type.HideRow then
        return nil;
    end;

    if not Type then
        print("there is no egg of type " .. u69);
    end;

    local u70 = EggRow:Clone();
    local Description = u70.Description;
    local TypeName = u70.TypeName;
    local EggSlot = u70.EggSlot;
    local Count = EggSlot.Count;
    local OnOff = EggSlot.OnOff;
    local EggIcon = u70.EggSlot.EggIcon;
    local Size2 = EggIcon.Size;
    local _ = EggIcon.Position;
    local _ = EggIcon.AbsolutePosition;
    local u71 = false;
    EggSlot.Image = Type.Icon;
    EggIcon.Image = Type.Icon;
    Description.Text = Type.Description;
    Description.TextScaled = Type.Description:len() > 90;
    TypeName.Text = Type.DisplayName;

    if #Type.DisplayName >= 21 then
        TypeName.TextSize = TypeName.TextSize * 0.8;
    end;

    if not Type.DisplaySetting then
        OnOff:Destroy();
    end;

    local u72 = nil;
    local u73 = false;
    local u74 = 0;
    local u75 = {
        Visible = false,
        Draggable = false,
        EggType = u69,
        Pos = UDim2.new(0, 0, 0, 0),
        Obj = u70,
        Icon = EggIcon
    };
    local u76 = {
        Size = u70.Size,
        BackgroundColor3 = u70.BackgroundColor3,
        SlotSize = EggSlot.Size,
        SlotPosition = EggSlot.Position,
        SlotAnchorPoint = EggSlot.AnchorPoint,
        CountSize = Count.Size,
        CountPosition = Count.Position,
        CountAnchorPoint = Count.AnchorPoint,
        CountXAlignment = Count.TextXAlignment
    };

    if Type.DisplaySetting then
        u76.OnOffSize = OnOff.Size;
        u76.OnOffPosition = OnOff.Position;
        u76.OnOffAnchorPoint = OnOff.AnchorPoint;
    end;

    function u75.ApplyView(p77) -- Line: 649
        -- upvalues: u75 (copy), u70 (copy), Description (copy), TypeName (copy), ScreenInfo (ref), getGridMetrics (ref), u76 (copy), EggSlot (copy), Count (copy), Type (copy), OnOff (copy)
        u75.GridView = p77;
        u70.DescBackground.Visible = not p77;
        Description.Visible = not p77;
        TypeName.Visible = not p77;
        local GridTileCorner = u70:FindFirstChild("GridTileCorner");

        if p77 then
            local TileScale = ScreenInfo.GetTileScale();
            local v78 = getGridMetrics();
            local math_floor_ret = math.floor(v78 * 0.76 + 0.5);

            if (v78 - math_floor_ret) % 2 == 1 then
                math_floor_ret = math_floor_ret + 1;
            end;

            local v79 = (v78 - math_floor_ret) / 2;
            local math_floor_ret2 = math.floor(5 * TileScale + 0.5);
            local math_floor_ret3 = math.floor(17 * TileScale + 0.5);
            u70.Size = UDim2.new(0, v78, 0, v78);
            local BackgroundColor3 = u70.DescBackground.BackgroundColor3;
            local Color3_new_ret = Color3.new(math.min(BackgroundColor3.R, 1), math.min(BackgroundColor3.G, 1), (math.min(BackgroundColor3.B, 1)));
            u70.BackgroundColor3 = u76.BackgroundColor3:Lerp(Color3_new_ret, 1 - u70.DescBackground.BackgroundTransparency);

            if not GridTileCorner then
                GridTileCorner = Instance.new("UICorner");
                GridTileCorner.Name = "GridTileCorner";
                GridTileCorner.Parent = u70;
            end;

            GridTileCorner.CornerRadius = UDim.new(0, 6 * TileScale);
            EggSlot.AnchorPoint = Vector2.new(0.5, 0.5);
            EggSlot.Position = UDim2.new(0.5, 0, 0.5, 0);
            EggSlot.Size = UDim2.new(0, math_floor_ret, 0, math_floor_ret);
            Count.AnchorPoint = Vector2.new(1, 1);
            Count.Position = UDim2.new(1, v79 - math_floor_ret2, 1, v79 - math_floor_ret2 + 1);
            Count.Size = UDim2.new(0, v78 - math_floor_ret2 * 2, 0, math_floor_ret3);
            Count.TextXAlignment = Enum.TextXAlignment.Right;
            local GridCountStroke = Count:FindFirstChild("GridCountStroke");

            if not GridCountStroke then
                GridCountStroke = Instance.new("UIStroke");
                GridCountStroke.Name = "GridCountStroke";
                GridCountStroke.Color = Color3.fromRGB(39, 41, 43);
                GridCountStroke.LineJoinMode = Enum.LineJoinMode.Round;
                GridCountStroke.Parent = Count;
            end;

            GridCountStroke.Thickness = math.max(1.5, 1.5 * TileScale);

            if Type.DisplaySetting then
                OnOff.AnchorPoint = Vector2.new(1, 0);
                OnOff.Position = UDim2.new(1, v79 - math_floor_ret2, 0, -(v79 - math_floor_ret2 + 1));
                OnOff.Size = UDim2.new(0, v78 - math_floor_ret2 * 2, 0, math_floor_ret3);
            end;
        else
            u70.Size = u76.Size;
            u70.BackgroundColor3 = u76.BackgroundColor3;

            if GridTileCorner then
                GridTileCorner:Destroy();
            end;

            EggSlot.AnchorPoint = u76.SlotAnchorPoint;
            EggSlot.Position = u76.SlotPosition;
            EggSlot.Size = u76.SlotSize;
            Count.AnchorPoint = u76.CountAnchorPoint;
            Count.Position = u76.CountPosition;
            Count.Size = u76.CountSize;
            Count.TextXAlignment = u76.CountXAlignment;
            local GridCountStroke = Count:FindFirstChild("GridCountStroke");

            if GridCountStroke then
                GridCountStroke:Destroy();
            end;

            if Type.DisplaySetting then
                OnOff.AnchorPoint = u76.OnOffAnchorPoint;
                OnOff.Position = u76.OnOffPosition;
                OnOff.Size = u76.OnOffSize;
            end;
        end;

        if u75.UpdateSettingDisplay then
            u75.UpdateSettingDisplay();
        end;
    end;

    function u75.Update() -- Line: 762
        -- upvalues: ClientStatCache (ref), u69 (copy), u75 (copy), u71 (ref), EggBeeFace (ref), EggSlot (copy), EggIcon (copy), Type (copy), EggTypes (ref), OnOff (copy), ScreenInfo (ref), Count (copy), HCCellTypes (ref)
        local v80 = ClientStatCache:Get({ "Eggs", u69 }) or 0;
        local v81 = v80 > 0;
        u75.Visible = v81;
        u75.Obj.Visible = v81;

        if v81 and not u71 then
            u71 = true;
            EggBeeFace.Attach(EggSlot, u69, 0);
            EggBeeFace.Attach(EggIcon, u69);
        end;

        EggIcon.Draggable = false;
        local v82;

        if v81 then
            if Type.Draggable == nil or Type.Draggable == true then
                v82 = Type.PlayerActive or not Type.Unhatchable;
            else
                v82 = false;
            end;
        else
            v82 = v81;
        end;

        u75.Draggable = v82;
        u75.Pressable = Type.Pressable;
        local Type2 = EggTypes:GetType(u69);

        if Type2.DisplaySetting then
            function u75.UpdateSettingDisplay() -- Line: 803
                -- upvalues: Type2 (copy), OnOff (ref), u75 (ref), ScreenInfo (ref)
                local Setting = require(game.ReplicatedStorage.ClientStatTools).GetSetting(Type2.DisplaySetting);
                OnOff.TextScaled = false;
                OnOff.TextSize = (u75.GridView and 15 or 20) * ScreenInfo.GetTileScale();

                if Setting == nil and true or Setting then
                    OnOff.Text = "ON";
                    OnOff.TextColor3 = Color3.fromRGB(41, 255, 91);

                    return;
                end;

                OnOff.Text = "OFF";
                OnOff.TextColor3 = Color3.fromRGB(255, 73, 76);
            end;

            u75.UpdateSettingDisplay();
        end;

        if Type2.Permanent then
            Count.Text = "";
        elseif Type2.Capacity then
            Count.Text = v80 .. "/" .. Type2.Capacity;
        else
            Count.Text = "x" .. v80;
        end;

        EggSlot.ImageTransparency = 0;
        EggIcon.ImageTransparency = 0;

        if v81 and (Type2.Unique and not Type2.Unhatchable) then
            local v83 = ClientStatCache:Get("Honeycomb");

            if not v83 then
                u75.Draggable = false;
                EggIcon.ImageTransparency = 1;
                EggSlot.ImageTransparency = 0.5;

                return v81;
            end;

            local BeeType = HCCellTypes:GetBeeType(Type2.CellType);

            for _, v in pairs(v83) do
                for _, v2 in pairs(v) do
                    if BeeType == v2.Type then
                        u75.Draggable = false;
                        EggIcon.ImageTransparency = 1;
                        EggSlot.ImageTransparency = 0.5;
                        break;
                    end;
                end;

                if not u75.Draggable then
                    break;
                end;
            end;
        end;

        return v81;
    end;

    function u75.GrabIcon() -- Line: 884
        -- upvalues: EggIcon (copy), EggSlot (copy), Size2 (copy), Count (copy)
        EggIcon.Parent = EggSlot;
        EggIcon.Size = Size2;
        EggIcon.Position = UDim2.new(0.5, 0, 0.5, 0);
        EggIcon.ImageTransparency = 0;
        Count.Parent = nil;
        Count.Parent = EggSlot;
    end;

    function u75.StopDrag() -- Line: 899
        -- upvalues: u75 (copy), u73 (ref), u72 (ref), u69 (copy), u1 (ref)
        if not u75.Draggable then
            return;
        end;

        if not u73 then
            return;
        end;

        u73 = false;
        u75.GrabIcon();

        if u72 then
            u72.EggDragUpdate();
            local _, v84, _ = u72.EggDragEnd(u69);
            u72 = nil;

            if v84 then
                require(game.ReplicatedStorage.Gui.QuestMenu).Update();
                require(game.ReplicatedStorage.GateManager).UpdateGateColors();
            end;
        end;

        u1.Update();
    end;

    function u75.StartDrag(p85) -- Line: 942
        -- upvalues: u75 (copy), Type (copy), u6 (ref), u73 (ref), u74 (ref), EggIcon (copy), EggSlot (copy), UDim2_new_ret (ref), u72 (ref), HoneycombTools (ref), u69 (copy)
        if not u75.Draggable then
            local Pressable = u75.Pressable;

            if Pressable then
                local BannedPlaceTypes = Type.BannedPlaceTypes;

                if BannedPlaceTypes then
                    Pressable = not BannedPlaceTypes[require(game.ReplicatedFirst.PlaceInfo).PlaceType];
                end;
            end;

            if Pressable then
                Type.PressEffect(u75);
            end;

            return;
        end;

        if not u6 then
            return;
        end;

        u73 = true;
        u74 = os.clock();
        EggIcon.Parent = EggSlot;
        EggIcon.Position = UDim2.new(0.5, 0, 0.5, 0);
        EggIcon.Size = UDim2_new_ret;
        EggIcon.ImageTransparency = 0.6;
        local v86 = EggIcon.AbsolutePosition - u6.Frame.AbsolutePosition;
        EggIcon.Parent = u6.Frame;
        EggIcon.Position = UDim2.new(0, v86.X + UDim2_new_ret.X.Offset * 0.5, 0, v86.Y + UDim2_new_ret.Y.Offset * 0.5);
        u72 = HoneycombTools.BuildEditor(u69, u6.Frame);
        u72.EggDragStart();

        if type(p85) == "number" then
            u72.DragStartTime = p85;
        end;

        u72.EggDragUpdate();
        task.spawn(function() -- Line: 1018
            -- upvalues: u73 (ref), u72 (ref)
            task.wait();

            while u73 and u72 ~= nil do
                u72.EggDragUpdate();
                task.wait(0.06666666666666667);
            end;
        end);
    end;

    makeDraggable(EggIcon, u75, u75.StartDrag, u75.StopDrag);
    require(game.ReplicatedStorage.Gui.MouseoverBox).Register(u70, function() -- Line: 1058
        -- upvalues: u75 (copy), UserInputService (ref), Type (copy)
        if u75.GridView and not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
            return Type.DisplayName;
        end;

        return nil;
    end);

    if require(game.ReplicatedStorage.ClientStatTools).GetSetting("EggMenuGridView", false) == true then
        u75.ApplyView(true);
    end;

    return u75;
end;

local function createObj() -- Line: 1076
    -- upvalues: u5 (ref), Menus (copy), ScreenInfo (copy), u4 (ref), EggTypes (copy), makeRow (copy), u1 (copy)
    u5 = {};
    local Frame = Instance.new("Frame");
    Frame.Name = "EggRows";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "EmptyMessage";
    TextLabel.Size = Menus:GetDefaultRowSize();
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.TextSize = 34 * ScreenInfo.GetTileScale();
    TextLabel.Font = "Highway";
    TextLabel.TextTransparency = 0.5;
    TextLabel.Text = "(No eggs or items)";
    TextLabel.Parent = Frame;
    u4 = nil;
    u4 = TextLabel;
    local OrderedNames = EggTypes:GetOrderedNames();

    for _, v in ipairs(OrderedNames) do
        local v87 = makeRow(v);

        if v87 then
            v87.Obj.Parent = Frame;
            table.insert(u5, v87);
        end;
    end;

    u1.ArrangeRows(true);

    return Frame;
end;

function u1.UpdateEggType(p88) -- Line: 1124
    -- upvalues: u6 (ref), u5 (ref), u1 (copy)
    if not (u6 and u6.IsOpen and u5) then
        return;
    end;

    local v89 = nil;

    for _, v in ipairs(u5) do
        if v.EggType == p88 then
            v89 = v;
            break;
        end;
    end;

    if v89 == nil then
        return;
    end;

    if v89.Visible ~= v89.Update() then
        u1.ArrangeRows();
    end;
end;

function u1.Update() -- Line: 1152
    -- upvalues: u6 (ref), u5 (ref), u1 (copy)
    if not (u6 and u6.IsOpen and u5) then
        return;
    end;

    u1.ArrangeRows();
end;

function u1.SetGridView(p90) -- Line: 1161
    -- upvalues: u6 (ref), u5 (ref), u1 (copy)
    local v91 = p90 == true;

    if require(game.ReplicatedStorage.ClientStatTools).GetSetting("EggMenuGridView", false) == true ~= v91 then
        require(game.ReplicatedStorage.ClientStatTools).SetSetting("EggMenuGridView", v91);
    end;

    if not (u6 and u6.IsOpen and u5) then
        return;
    end;

    if u6.OptionsRow and u6.OptionsRow.Parent then
        u6.OptionsRow.GridViewButton.CheckBox.CheckMark.Visible = v91;
    end;

    for _, v in ipairs(u5) do
        v.ApplyView(v91);
    end;

    u1.ArrangeRows(true, true);

    if u6.Canvas and u6.Canvas.Parent then
        u6.Canvas.CanvasPosition = Vector2.new(0, 0);
    end;
end;

function u1.Create() -- Line: 1194
    -- upvalues: u6 (ref), Menus (copy), Value (copy), ScreenInfo (copy), u1 (copy), createObj (copy), ClientStatCache (copy)
    local _ = game:GetService("Players").LocalPlayer;
    u6 = Menus.Make("Eggs", Value);
    u6.DisplayName = "Eggs/Items";
    u6.HasTab = true;
    u6.Decal = script:WaitForChild("Icon").Texture;
    u6.BackgroundTransparency = 0.2;
    u6.PreserveScrollPosition = true;
    Value:lerp(Color3.fromRGB(255, 255, 255), 0.25);

    local function assignButton(p92, u93) -- Line: 1214
        local u94 = false;
        p92.MouseButton1Click:Connect(function() -- Line: 1216
            -- upvalues: u94 (ref), u93 (copy)
            if u94 then
                return;
            end;

            u94 = true;
            u93();
            task.wait(0.1);
            u94 = false;
        end);
    end;

    u6.AddRow(function() -- Line: 1225
        -- upvalues: ScreenInfo (ref), u6 (ref)
        local v95 = script.SubmenuButtons:Clone();
        ScreenInfo.ResizeGui(v95);
        u6.SubmenuButtonsRow = v95;

        local function u96() -- Line: 1231
            require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).Open();
        end;

        local u97 = false;
        v95.ButtonStickerBook.ButtonTop.MouseButton1Click:Connect(function() -- Line: 1216
            -- upvalues: u97 (ref), u96 (copy)
            if u97 then
                return;
            end;

            u97 = true;
            u96();
            task.wait(0.1);
            u97 = false;
        end);
        local v98 = require(game.ReplicatedStorage.GetLocalPlayerStats)();
        v95.ButtonBeequipCase.Visible = v98 and v98.Eggs.BeequipCase and v98.Eggs.BeequipCase > 0;

        local function u99() -- Line: 1241
            require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager).GetByName("Beequip Case"):Open();
        end;

        local u100 = false;
        v95.ButtonBeequipCase.ButtonTop.MouseButton1Click:Connect(function() -- Line: 1216
            -- upvalues: u100 (ref), u99 (copy)
            if u100 then
                return;
            end;

            u100 = true;
            u99();
            task.wait(0.1);
            u100 = false;
        end);

        return v95;
    end, {
        Center = true
    });
    u6.OptionsRow = nil;
    u6.AddRow(function() -- Line: 1254
        -- upvalues: ScreenInfo (ref), u6 (ref), u1 (ref)
        local v101 = script.OptionsRow:Clone();
        ScreenInfo.ResizeGui(v101);
        u6.OptionsRow = v101;
        local GridViewButton = v101.GridViewButton;
        GridViewButton.CheckBox.CheckMark.Visible = require(game.ReplicatedStorage.ClientStatTools).GetSetting("EggMenuGridView", false) == true;

        local function u102() -- Line: 1264
            -- upvalues: u1 (ref)
            u1.SetGridView(require(game.ReplicatedStorage.ClientStatTools).GetSetting("EggMenuGridView", false) ~= true);
        end;

        local u103 = false;
        GridViewButton.MouseButton1Click:Connect(function() -- Line: 1216
            -- upvalues: u103 (ref), u102 (copy)
            if u103 then
                return;
            end;

            u103 = true;
            u102();
            task.wait(0.1);
            u103 = false;
        end);

        return v101;
    end, {
        Center = true
    });
    u6.AddRow(createObj);
    ClientStatCache:OnRefresh(function() -- Line: 1276
        -- upvalues: u1 (ref)
        u1.Update();
    end);

    return u6;
end;

function u1.GetSingleton() -- Line: 1286
    -- upvalues: u6 (ref)
    return u6;
end;

function u1.Alert() -- Line: 1290
    -- upvalues: u6 (ref)
    if u6 then
        u6.Alert();
    end;
end;

function u1.Open() -- Line: 1297
    -- upvalues: u6 (ref)
    if not u6 then
        return;
    end;

    u6.Open();

    if u6.Frame then
        u6.Frame:FindFirstChild("Content").CanvasPosition = Vector2.new(0, 0);
    end;
end;

return u1;