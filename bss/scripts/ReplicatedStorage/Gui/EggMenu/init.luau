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
local MenuTitle = require(game.ReplicatedStorage.Gui.MenuTitle);
local UDim2_new_ret = UDim2.new(0, 90, 0, 90);
local UserInputService = game:GetService("UserInputService");
local _ = require(game.ReplicatedFirst.PlaceInfo).IsHiveHub;

local function udim2(p2, p3) -- Line: 27
    return UDim2.new(p2, 0, p3, 0);
end;

local Value = script:WaitForChild("Color").Value;
local EggRow = script:WaitForChild("EggRow");
ScreenInfo.ResizeGui(EggRow);

if ScreenInfo.CheckIfMobile() then
    EggRow.BackgroundColor3 = Color3.fromRGB(143, 150, 147);
end;

local Size = EggRow.Size;
local u4 = Value:lerp(Color3.fromRGB(255, 255, 255), 0.25);
local u5 = nil;

local function isGridView() -- Line: 103
    return require(game.ReplicatedStorage.ClientStatTools).GetSetting("EggMenuGridView", false) == true;
end;

local u6 = nil;
local u7 = nil;

local function menuActive() -- Line: 117
    -- upvalues: u7 (ref), u6 (ref)
    return u7 and u7.IsOpen and u6;
end;

local function getGridMetrics() -- Line: 121
    -- upvalues: ScreenInfo (copy), Size (copy), u7 (ref)
    local TileScale = ScreenInfo.GetTileScale();
    local math_floor_ret = math.floor(6 * TileScale + 0.5);
    local math_max_ret = math.max(2, math_floor_ret);
    local math_floor_ret2 = math.floor(6 * TileScale + 0.5);
    local math_max_ret2 = math.max(2, math_floor_ret2);

    return math.floor((Size.X.Offset - (u7 and u7.ScrollBarThickness or 0) - 2 - math_max_ret2 * 2 - math_max_ret * 3) / 4), math_max_ret, math_max_ret2;
end;

function u1.ArrangeRows(p8, p9) -- Line: 141
    -- upvalues: u7 (ref), u6 (ref), getGridMetrics (copy), Size (copy), u5 (ref)
    if not (u7 and u7.IsOpen and u6) then
        return;
    end;

    local v10 = {};

    for _, v in ipairs(u6) do
        if v.Update() then
            table.insert(v10, v);
        end;
    end;

    local v11 = require(game.ReplicatedStorage.ClientStatTools).GetSetting("EggMenuGridView", false) == true;
    local v12;

    if v11 then
        local v13, v14, v15 = getGridMetrics();
        local v16 = v13 + v14;

        for i, v in ipairs(v10) do
            local math_floor_ret = math.floor((i - 1) / 4);
            v.Position = UDim2.new(0, v15 + (i - 1) % 4 * v16, 0, math_floor_ret * v16);
        end;

        v12 = math.ceil(#v10 / 4) * v16 + v15;
    else
        local UDim2_new_ret2 = UDim2.new(0, 0, 0, Size.Y.Offset * 1.125);
        local UDim2_new_ret3 = UDim2.new(0, 0, 0, 0);

        for _, v in ipairs(v10) do
            v.Position = UDim2_new_ret3;
            UDim2_new_ret3 = UDim2_new_ret3 + UDim2_new_ret2;
        end;

        v12 = UDim2_new_ret3.Y.Offset;
    end;

    if u5 then
        u5.Visible = not v11 or #v10 == 0;
    end;

    if u7.TitleRow and u7.TitleRow.Parent then
        v12 = v12 + (u7.TitleRow.Size.Y.Offset + (u7.RowPadY or 0));
    end;

    if u7.SubmenuButtonsRow then
        v12 = v12 + u7.SubmenuButtonsRow.AbsoluteSize.Y * 1.5;
    end;

    if u7.OptionsRow then
        v12 = v12 + (u7.OptionsRow.Size.Y.Offset + (u7.RowPadY or 0));
    end;

    u7.ForcedContentCanvasSize = UDim2.new(1, 0, 0, v12);

    if u7.Canvas ~= nil then
        u7.Canvas.CanvasSize = u7.ForcedContentCanvasSize;
    end;

    for _, v in ipairs(v10) do
        if p8 then
            v.Obj.Position = v.Position;

            if p9 then
                v.Obj:TweenPosition(v.Position, "Out", "Linear", 0.01, true);
            end;
        else
            v.Obj:TweenPosition(v.Position, "Out", "Elastic", 0.7, true);
        end;
    end;
end;

function u1.Resize() -- Line: 236
end;

local TweenService = game:GetService("TweenService");

local function scaleSize(p17, p18) -- Line: 288
    return UDim2.new(p17.X.Scale * p18, p17.X.Offset * p18, p17.Y.Scale * p18, p17.Y.Offset * p18);
end;

local function springSize(u19, u20, u21, u22, u23, u24) -- Line: 292
    -- upvalues: TweenService (copy)
    task.spawn(function() -- Line: 297
        -- upvalues: u19 (copy), u23 (copy), u22 (copy), u20 (copy), u21 (copy), TweenService (ref), u24 (copy)
        local os_clock_ret = os.clock();

        while u19.Parent and u23() do
            local v25 = (os.clock() - os_clock_ret) / u22;

            if v25 >= 1 then
                u19.Size = u21;

                if u24 then
                    u24();
                end;

                return;
            end;

            u19.Size = u20:Lerp(u21, TweenService:GetValue(v25, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out));
            task.wait();
        end;
    end);
end;

local function makeDraggable(u26, u27, u28, u29) -- Line: 323
    -- upvalues: u7 (ref), UserInputService (copy), TweenService (copy)
    local u30 = false;
    local u31 = 0;
    local u32 = nil;
    local u33 = nil;
    local u34 = 0;
    u26.InputBegan:Connect(function(u35) -- Line: 334
        -- upvalues: u7 (ref), u27 (copy), u30 (ref), u31 (ref), u32 (ref), u26 (copy), UserInputService (ref), u28 (copy), u29 (copy), TweenService (ref), u34 (ref), u33 (ref)
        if u7 and u7:ChildIsOpen() then
            return;
        end;

        if u35.UserInputType ~= Enum.UserInputType.MouseButton1 and u35.UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        if u35.UserInputState ~= Enum.UserInputState.Begin then
            return;
        end;

        local os_clock_ret = os.clock();
        local Position = u35.Position;
        local v36 = nil;
        local v37, v38;

        if u27.Draggable then
            if u30 then
                return;
            end;

            u30 = true;
            u31 = u31 + 1;

            if u32 then
                u26.Size = u32;
            end;

            u32 = u26.Size;
            local u39 = u32;
            local u40 = u35.UserInputType == Enum.UserInputType.MouseButton1;
            u40 = u40;
            local v41;

            if u40 then
                v41 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1);
            end;

            local function where() -- Line: 382
                -- upvalues: u40 (copy), UserInputService (ref), u35 (copy)
                if u40 then
                    return UserInputService:GetMouseLocation();
                end;

                return Vector2.new(u35.Position.X, u35.Position.Y);
            end;

            if u40 then
                v37 = UserInputService:GetMouseLocation();
            else
                v37 = Vector2.new(u35.Position.X, u35.Position.Y);
            end;

            local math_max_ret = math.max(4, 0.16 * (u26.AbsoluteSize.X + u26.AbsoluteSize.Y) / 2);
            local v42 = 0.96;
            local v43 = nil;

            while not v43 do
                u26.Size = UDim2.new(u39.X.Scale * v42, u39.X.Offset * v42, u39.Y.Scale * v42, u39.Y.Offset * v42);
                task.wait();

                if u26.Parent then
                    if u35.UserInputState == Enum.UserInputState.End or (u35.UserInputState == Enum.UserInputState.Cancel or v41 and not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)) then
                        v43 = "LetGo";
                    else
                        local v44;

                        if u40 then
                            v44 = UserInputService:GetMouseLocation();
                        else
                            v44 = Vector2.new(u35.Position.X, u35.Position.Y);
                        end;

                        local v45 = (v44 - v37).Magnitude / math_max_ret;

                        if v45 >= 1 then
                            v43 = "Off";
                        else
                            v42 = 0.96 + -0.09999999999999998 * v45;
                        end;
                    end;
                else
                    v43 = "Gone";
                end;
            end;

            u30 = false;

            if v43 == "Gone" then
                u32 = nil;

                return;
            end;

            u26.Size = u39;

            if v43 == "LetGo" then
                if u28 then
                    u28(os_clock_ret);
                end;

                if u29 then
                    u29();
                end;

                local u46 = u31;
                local u47 = u26;
                local UDim2_new_ret2 = UDim2.new(u39.X.Scale * v42, u39.X.Offset * v42, u39.Y.Scale * v42, u39.Y.Offset * v42);

                local function u48() -- Line: 438
                    -- upvalues: u46 (copy), u31 (ref)
                    return u46 == u31;
                end;

                local function u49() -- Line: 440
                    -- upvalues: u32 (ref)
                    u32 = nil;
                end;

                local u50 = 0.7;
                task.spawn(function() -- Line: 297
                    -- upvalues: u47 (copy), u48 (copy), u50 (copy), UDim2_new_ret2 (copy), u39 (copy), TweenService (ref), u49 (copy)
                    local os_clock_ret2 = os.clock();

                    while u47.Parent and u48() do
                        local v51 = (os.clock() - os_clock_ret2) / u50;

                        if v51 >= 1 then
                            u47.Size = u39;

                            if u49 then
                                u49();
                            end;

                            return;
                        end;

                        u47.Size = UDim2_new_ret2:Lerp(u39, TweenService:GetValue(v51, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out));
                        task.wait();
                    end;
                end);

                return;
            end;

            u32 = nil;
            v38 = true;

            if not u40 then
                v37 = v36;
            end;
        else
            v37 = v36;
            v38 = false;
        end;

        if u28 then
            u28(os_clock_ret);
        end;

        if not u27.Draggable then
            if u27.Pressable then
                u35.Changed:Connect(function(p52) -- Line: 462
                    -- upvalues: u35 (copy), u29 (ref)
                    if u35.UserInputState == Enum.UserInputState.End and u29 then
                        u29();
                    end;
                end);
            end;

            return;
        end;

        local u53 = true;
        local v54 = u34 + 1;
        u34 = v54;
        local Position2 = u26.Position;
        local u55 = Position2;

        local function update(p56) -- Line: 497
            -- upvalues: u53 (ref), u55 (ref), Position (copy), u26 (ref), Position2 (copy)
            if not u53 then
                return;
            end;

            if p56 == u55 then
                return;
            end;

            u55 = p56;
            local v57 = p56 - Position;
            u26.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v57.X, Position2.Y.Scale, Position2.Y.Offset + v57.Y);
        end;

        u35.Changed:Connect(function(p58) -- Line: 507
            -- upvalues: u35 (copy), u53 (ref), u55 (ref), Position (copy), u26 (ref), Position2 (copy), u29 (ref)
            if u35.UserInputState ~= Enum.UserInputState.Change then
                if u35.UserInputState == Enum.UserInputState.End then
                    u53 = false;

                    if u29 then
                        u29();
                    end;
                end;

                return;
            end;

            local Position3 = u35.Position;

            if not u53 then
                return;
            end;

            if Position3 == u55 then
                return;
            end;

            u55 = Position3;
            local v59 = Position3 - Position;
            u26.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v59.X, Position2.Y.Scale, Position2.Y.Offset + v59.Y);
        end);

        if v38 then
            local Size2 = u26.Size;
            local u60 = u26;
            local UDim2_new_ret2 = UDim2.new(Size2.X.Scale * 0.85, Size2.X.Offset * 0.85, Size2.Y.Scale * 0.85, Size2.Y.Offset * 0.85);

            local function u61() -- Line: 530
                -- upvalues: u53 (ref)
                return u53;
            end;

            local u62 = 0.5;
            local u63 = nil;
            task.spawn(function() -- Line: 297
                -- upvalues: u60 (copy), u61 (copy), u62 (copy), UDim2_new_ret2 (copy), Size2 (copy), TweenService (ref), u63 (copy)
                local os_clock_ret2 = os.clock();

                while u60.Parent and u61() do
                    local v64 = (os.clock() - os_clock_ret2) / u62;

                    if v64 >= 1 then
                        u60.Size = Size2;

                        if u63 then
                            u63();
                        end;

                        return;
                    end;

                    u60.Size = UDim2_new_ret2:Lerp(Size2, TweenService:GetValue(v64, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out));
                    task.wait();
                end;
            end);

            if u35.UserInputState == Enum.UserInputState.End then
                u53 = false;

                if u29 then
                    u29();
                end;
            elseif not v37 then
                local Position3 = u35.Position;

                if u53 and Position3 ~= u55 then
                    u55 = Position3;
                    local v65 = Position3 - Position;
                    u26.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v65.X, Position2.Y.Scale, Position2.Y.Offset + v65.Y);
                end;
            end;
        end;

        if (UserInputService.MouseEnabled or UserInputService.GamepadEnabled) and u35.UserInputType == Enum.UserInputType.MouseButton1 then
            while u53 and v54 == u34 do
                if v37 then
                    local MouseLocation = UserInputService:GetMouseLocation();
                    local v66 = Position + Vector3.new(MouseLocation.X - v37.X, MouseLocation.Y - v37.Y, 0);

                    if u53 and v66 ~= u55 then
                        u55 = v66;
                        local v67 = v66 - Position;
                        u26.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v67.X, Position2.Y.Scale, Position2.Y.Offset + v67.Y);
                    end;
                elseif u33 then
                    local Position3 = u33.Position;

                    if u53 and Position3 ~= u55 then
                        u55 = Position3;
                        local v68 = Position3 - Position;
                        u26.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v68.X, Position2.Y.Scale, Position2.Y.Offset + v68.Y);
                    end;
                end;

                task.wait();
            end;
        end;
    end);
    u26.InputChanged:Connect(function(p69) -- Line: 565
        -- upvalues: u27 (copy), u33 (ref)
        if not u27.Draggable then
            return;
        end;

        if p69.UserInputType == Enum.UserInputType.MouseMovement or p69.UserInputType == Enum.UserInputType.Touch then
            u33 = p69;
        end;
    end);
end;

local function makeRow(u70) -- Line: 589
    -- upvalues: EggTypes (copy), EggRow (copy), ScreenInfo (copy), getGridMetrics (copy), ClientStatCache (copy), EggBeeFace (copy), HCCellTypes (copy), u1 (copy), u7 (ref), UDim2_new_ret (copy), HoneycombTools (copy), makeDraggable (copy), UserInputService (copy)
    local Type = EggTypes:GetType(u70);

    if Type.Hidden or Type.HideRow then
        return nil;
    end;

    if not Type then
        print("there is no egg of type " .. u70);
    end;

    local u71 = EggRow:Clone();
    local Description = u71.Description;
    local TypeName = u71.TypeName;
    local EggSlot = u71.EggSlot;
    local Count = EggSlot.Count;
    local OnOff = EggSlot.OnOff;
    local EggIcon = u71.EggSlot.EggIcon;
    local Size2 = EggIcon.Size;
    local _ = EggIcon.Position;
    local _ = EggIcon.AbsolutePosition;
    local u72 = false;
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

    local u73 = nil;
    local u74 = false;
    local u75 = 0;
    local u76 = {
        Visible = false,
        Draggable = false,
        EggType = u70,
        Pos = UDim2.new(0, 0, 0, 0),
        Obj = u71,
        Icon = EggIcon
    };
    local u77 = {
        Size = u71.Size,
        BackgroundColor3 = u71.BackgroundColor3,
        SlotSize = EggSlot.Size,
        SlotPosition = EggSlot.Position,
        SlotAnchorPoint = EggSlot.AnchorPoint,
        CountSize = Count.Size,
        CountPosition = Count.Position,
        CountAnchorPoint = Count.AnchorPoint,
        CountXAlignment = Count.TextXAlignment
    };

    if Type.DisplaySetting then
        u77.OnOffSize = OnOff.Size;
        u77.OnOffPosition = OnOff.Position;
        u77.OnOffAnchorPoint = OnOff.AnchorPoint;
    end;

    function u76.ApplyView(p78) -- Line: 669
        -- upvalues: u76 (copy), u71 (copy), Description (copy), TypeName (copy), ScreenInfo (ref), getGridMetrics (ref), u77 (copy), EggSlot (copy), Count (copy), Type (copy), OnOff (copy)
        u76.GridView = p78;
        u71.DescBackground.Visible = not p78;
        Description.Visible = not p78;
        TypeName.Visible = not p78;
        local GridTileCorner = u71:FindFirstChild("GridTileCorner");

        if p78 then
            local TileScale = ScreenInfo.GetTileScale();
            local v79 = getGridMetrics();
            local math_floor_ret = math.floor(v79 * 0.76 + 0.5);

            if (v79 - math_floor_ret) % 2 == 1 then
                math_floor_ret = math_floor_ret + 1;
            end;

            local v80 = (v79 - math_floor_ret) / 2;
            local math_floor_ret2 = math.floor(5 * TileScale + 0.5);
            local math_floor_ret3 = math.floor(17 * TileScale + 0.5);
            u71.Size = UDim2.new(0, v79, 0, v79);
            local BackgroundColor3 = u71.DescBackground.BackgroundColor3;
            local Color3_new_ret = Color3.new(math.min(BackgroundColor3.R, 1), math.min(BackgroundColor3.G, 1), (math.min(BackgroundColor3.B, 1)));
            u71.BackgroundColor3 = u77.BackgroundColor3:Lerp(Color3_new_ret, 1 - u71.DescBackground.BackgroundTransparency);

            if not GridTileCorner then
                GridTileCorner = Instance.new("UICorner");
                GridTileCorner.Name = "GridTileCorner";
                GridTileCorner.Parent = u71;
            end;

            GridTileCorner.CornerRadius = UDim.new(0, 6 * TileScale);
            EggSlot.AnchorPoint = Vector2.new(0.5, 0.5);
            EggSlot.Position = UDim2.new(0.5, 0, 0.5, 0);
            EggSlot.Size = UDim2.new(0, math_floor_ret, 0, math_floor_ret);
            Count.AnchorPoint = Vector2.new(1, 1);
            Count.Position = UDim2.new(1, v80 - math_floor_ret2, 1, v80 - math_floor_ret2 + 1);
            Count.Size = UDim2.new(0, v79 - math_floor_ret2 * 2, 0, math_floor_ret3);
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
                OnOff.Position = UDim2.new(1, v80 - math_floor_ret2, 0, -(v80 - math_floor_ret2 + 1));
                OnOff.Size = UDim2.new(0, v79 - math_floor_ret2 * 2, 0, math_floor_ret3);
            end;
        else
            u71.Size = u77.Size;
            u71.BackgroundColor3 = u77.BackgroundColor3;

            if GridTileCorner then
                GridTileCorner:Destroy();
            end;

            EggSlot.AnchorPoint = u77.SlotAnchorPoint;
            EggSlot.Position = u77.SlotPosition;
            EggSlot.Size = u77.SlotSize;
            Count.AnchorPoint = u77.CountAnchorPoint;
            Count.Position = u77.CountPosition;
            Count.Size = u77.CountSize;
            Count.TextXAlignment = u77.CountXAlignment;
            local GridCountStroke = Count:FindFirstChild("GridCountStroke");

            if GridCountStroke then
                GridCountStroke:Destroy();
            end;

            if Type.DisplaySetting then
                OnOff.AnchorPoint = u77.OnOffAnchorPoint;
                OnOff.Position = u77.OnOffPosition;
                OnOff.Size = u77.OnOffSize;
            end;
        end;

        if u76.UpdateSettingDisplay then
            u76.UpdateSettingDisplay();
        end;
    end;

    function u76.Update() -- Line: 782
        -- upvalues: ClientStatCache (ref), u70 (copy), u76 (copy), u72 (ref), EggBeeFace (ref), EggSlot (copy), EggIcon (copy), Type (copy), EggTypes (ref), OnOff (copy), ScreenInfo (ref), Count (copy), HCCellTypes (ref)
        local v81 = ClientStatCache:Get({ "Eggs", u70 }) or 0;
        local v82 = v81 > 0;
        u76.Visible = v82;
        u76.Obj.Visible = v82;

        if v82 and not u72 then
            u72 = true;
            EggBeeFace.Attach(EggSlot, u70, 0);
            EggBeeFace.Attach(EggIcon, u70);
        end;

        EggIcon.Draggable = false;
        local v83;

        if v82 then
            if Type.Draggable == nil or Type.Draggable == true then
                v83 = Type.PlayerActive or not Type.Unhatchable;
            else
                v83 = false;
            end;
        else
            v83 = v82;
        end;

        u76.Draggable = v83;
        u76.Pressable = Type.Pressable;
        local Type2 = EggTypes:GetType(u70);

        if Type2.DisplaySetting then
            function u76.UpdateSettingDisplay() -- Line: 823
                -- upvalues: Type2 (copy), OnOff (ref), u76 (ref), ScreenInfo (ref)
                local Setting = require(game.ReplicatedStorage.ClientStatTools).GetSetting(Type2.DisplaySetting);
                OnOff.TextScaled = false;
                OnOff.TextSize = (u76.GridView and 15 or 20) * ScreenInfo.GetTileScale();

                if Setting == nil and true or Setting then
                    OnOff.Text = "ON";
                    OnOff.TextColor3 = Color3.fromRGB(41, 255, 91);

                    return;
                end;

                OnOff.Text = "OFF";
                OnOff.TextColor3 = Color3.fromRGB(255, 73, 76);
            end;

            u76.UpdateSettingDisplay();
        end;

        if Type2.Permanent then
            Count.Text = "";
        elseif Type2.Capacity then
            Count.Text = v81 .. "/" .. Type2.Capacity;
        else
            Count.Text = "x" .. v81;
        end;

        EggSlot.ImageTransparency = 0;
        EggIcon.ImageTransparency = 0;

        if v82 and (Type2.Unique and not Type2.Unhatchable) then
            local v84 = ClientStatCache:Get("Honeycomb");

            if not v84 then
                u76.Draggable = false;
                EggIcon.ImageTransparency = 1;
                EggSlot.ImageTransparency = 0.5;

                return v82;
            end;

            local BeeType = HCCellTypes:GetBeeType(Type2.CellType);

            for _, v in pairs(v84) do
                for _, v2 in pairs(v) do
                    if BeeType == v2.Type then
                        u76.Draggable = false;
                        EggIcon.ImageTransparency = 1;
                        EggSlot.ImageTransparency = 0.5;
                        break;
                    end;
                end;

                if not u76.Draggable then
                    break;
                end;
            end;
        end;

        return v82;
    end;

    function u76.GrabIcon() -- Line: 904
        -- upvalues: EggIcon (copy), EggSlot (copy), Size2 (copy), Count (copy)
        EggIcon.Parent = EggSlot;
        EggIcon.Size = Size2;
        EggIcon.Position = UDim2.new(0.5, 0, 0.5, 0);
        EggIcon.ImageTransparency = 0;
        Count.Parent = nil;
        Count.Parent = EggSlot;
    end;

    function u76.StopDrag() -- Line: 919
        -- upvalues: u76 (copy), u74 (ref), u73 (ref), u70 (copy), u1 (ref)
        if not u76.Draggable then
            return;
        end;

        if not u74 then
            return;
        end;

        u74 = false;
        u76.GrabIcon();

        if u73 then
            u73.EggDragUpdate();
            local _, v85, _ = u73.EggDragEnd(u70);
            u73 = nil;

            if v85 then
                require(game.ReplicatedStorage.Gui.QuestMenu).Update();
                require(game.ReplicatedStorage.GateManager).UpdateGateColors();
            end;
        end;

        u1.Update();
    end;

    function u76.StartDrag(p86) -- Line: 962
        -- upvalues: u76 (copy), Type (copy), u7 (ref), u74 (ref), u75 (ref), EggIcon (copy), EggSlot (copy), UDim2_new_ret (ref), u73 (ref), HoneycombTools (ref), u70 (copy)
        if not u76.Draggable then
            local Pressable = u76.Pressable;

            if Pressable then
                local BannedPlaceTypes = Type.BannedPlaceTypes;

                if BannedPlaceTypes then
                    Pressable = not BannedPlaceTypes[require(game.ReplicatedFirst.PlaceInfo).PlaceType];
                end;
            end;

            if Pressable then
                Type.PressEffect(u76);
            end;

            return;
        end;

        if not u7 then
            return;
        end;

        u74 = true;
        u75 = os.clock();
        EggIcon.Parent = EggSlot;
        EggIcon.Position = UDim2.new(0.5, 0, 0.5, 0);
        EggIcon.Size = UDim2_new_ret;
        EggIcon.ImageTransparency = 0.6;
        local v87 = EggIcon.AbsolutePosition - u7.Frame.AbsolutePosition;
        EggIcon.Parent = u7.Frame;
        EggIcon.Position = UDim2.new(0, v87.X + UDim2_new_ret.X.Offset * 0.5, 0, v87.Y + UDim2_new_ret.Y.Offset * 0.5);
        u73 = HoneycombTools.BuildEditor(u70, u7.Frame);
        u73.EggDragStart();

        if type(p86) == "number" then
            u73.DragStartTime = p86;
        end;

        u73.EggDragUpdate();
        task.spawn(function() -- Line: 1038
            -- upvalues: u74 (ref), u73 (ref)
            task.wait();

            while u74 and u73 ~= nil do
                u73.EggDragUpdate();
                task.wait(0.06666666666666667);
            end;
        end);
    end;

    makeDraggable(EggIcon, u76, u76.StartDrag, u76.StopDrag);
    require(game.ReplicatedStorage.Gui.MouseoverBox).Register(u71, function() -- Line: 1078
        -- upvalues: u76 (copy), UserInputService (ref), Type (copy)
        if u76.GridView and not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
            return Type.DisplayName;
        end;

        return nil;
    end);

    if require(game.ReplicatedStorage.ClientStatTools).GetSetting("EggMenuGridView", false) == true then
        u76.ApplyView(true);
    end;

    return u76;
end;

local function createObj() -- Line: 1096
    -- upvalues: u6 (ref), Menus (copy), ScreenInfo (copy), u5 (ref), EggTypes (copy), makeRow (copy), u1 (copy)
    u6 = {};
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
    u5 = nil;
    u5 = TextLabel;
    local OrderedNames = EggTypes:GetOrderedNames();

    for _, v in ipairs(OrderedNames) do
        local v88 = makeRow(v);

        if v88 then
            v88.Obj.Parent = Frame;
            table.insert(u6, v88);
        end;
    end;

    u1.ArrangeRows(true);

    return Frame;
end;

function u1.UpdateEggType(p89) -- Line: 1144
    -- upvalues: u7 (ref), u6 (ref), u1 (copy)
    if not (u7 and u7.IsOpen and u6) then
        return;
    end;

    local v90 = nil;

    for _, v in ipairs(u6) do
        if v.EggType == p89 then
            v90 = v;
            break;
        end;
    end;

    if v90 == nil then
        return;
    end;

    if v90.Visible ~= v90.Update() then
        u1.ArrangeRows();
    end;
end;

function u1.Update() -- Line: 1172
    -- upvalues: u7 (ref), u6 (ref), u1 (copy)
    if not (u7 and u7.IsOpen and u6) then
        return;
    end;

    u1.ArrangeRows();
end;

function u1.SetGridView(p91) -- Line: 1181
    -- upvalues: u7 (ref), u6 (ref), u1 (copy)
    local v92 = p91 == true;

    if require(game.ReplicatedStorage.ClientStatTools).GetSetting("EggMenuGridView", false) == true ~= v92 then
        require(game.ReplicatedStorage.ClientStatTools).SetSetting("EggMenuGridView", v92);
    end;

    if not (u7 and u7.IsOpen and u6) then
        return;
    end;

    if u7.OptionsRow and u7.OptionsRow.Parent then
        u7.OptionsRow.GridViewButton.CheckBox.CheckMark.Visible = v92;
    end;

    for _, v in ipairs(u6) do
        v.ApplyView(v92);
    end;

    u1.ArrangeRows(true, true);

    if u7.Canvas and u7.Canvas.Parent then
        u7.Canvas.CanvasPosition = Vector2.new(0, 0);
    end;
end;

function u1.Create() -- Line: 1214
    -- upvalues: u7 (ref), Menus (copy), Value (copy), MenuTitle (copy), u4 (copy), ScreenInfo (copy), u1 (copy), createObj (copy), ClientStatCache (copy)
    local _ = game:GetService("Players").LocalPlayer;
    u7 = Menus.Make("Eggs", Value);
    u7.DisplayName = "Inventory";
    u7.HasTab = true;
    u7.Decal = script:WaitForChild("Icon").Texture;
    u7.BackgroundTransparency = 0.2;
    u7.PreserveScrollPosition = true;
    Value:lerp(Color3.fromRGB(255, 255, 255), 0.25);

    local function assignButton(p93, u94) -- Line: 1234
        local u95 = false;
        p93.MouseButton1Click:Connect(function() -- Line: 1236
            -- upvalues: u95 (ref), u94 (copy)
            if u95 then
                return;
            end;

            u95 = true;
            u94();
            task.wait(0.1);
            u95 = false;
        end);
    end;

    MenuTitle.AddTo(u7, "Inventory", u4);
    u7.AddRow(function() -- Line: 1248
        -- upvalues: ScreenInfo (ref), u7 (ref)
        local v96 = script.SubmenuButtons:Clone();
        ScreenInfo.ResizeGui(v96);
        u7.SubmenuButtonsRow = v96;

        local function u97() -- Line: 1254
            require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).Open();
        end;

        local u98 = false;
        v96.ButtonStickerBook.ButtonTop.MouseButton1Click:Connect(function() -- Line: 1236
            -- upvalues: u98 (ref), u97 (copy)
            if u98 then
                return;
            end;

            u98 = true;
            u97();
            task.wait(0.1);
            u98 = false;
        end);
        local v99 = require(game.ReplicatedStorage.GetLocalPlayerStats)();
        v96.ButtonBeequipCase.Visible = v99 and v99.Eggs.BeequipCase and v99.Eggs.BeequipCase > 0;

        local function u100() -- Line: 1264
            require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager).GetByName("Beequip Case"):Open();
        end;

        local u101 = false;
        v96.ButtonBeequipCase.ButtonTop.MouseButton1Click:Connect(function() -- Line: 1236
            -- upvalues: u101 (ref), u100 (copy)
            if u101 then
                return;
            end;

            u101 = true;
            u100();
            task.wait(0.1);
            u101 = false;
        end);

        return v96;
    end, {
        Center = true
    });
    u7.OptionsRow = nil;
    u7.AddRow(function() -- Line: 1277
        -- upvalues: ScreenInfo (ref), u7 (ref), u1 (ref)
        local v102 = script.OptionsRow:Clone();
        ScreenInfo.ResizeGui(v102);
        u7.OptionsRow = v102;
        local GridViewButton = v102.GridViewButton;
        GridViewButton.CheckBox.CheckMark.Visible = require(game.ReplicatedStorage.ClientStatTools).GetSetting("EggMenuGridView", false) == true;

        local function u103() -- Line: 1287
            -- upvalues: u1 (ref)
            u1.SetGridView(require(game.ReplicatedStorage.ClientStatTools).GetSetting("EggMenuGridView", false) ~= true);
        end;

        local u104 = false;
        GridViewButton.MouseButton1Click:Connect(function() -- Line: 1236
            -- upvalues: u104 (ref), u103 (copy)
            if u104 then
                return;
            end;

            u104 = true;
            u103();
            task.wait(0.1);
            u104 = false;
        end);

        return v102;
    end, {
        Center = true
    });
    u7.AddRow(createObj);
    ClientStatCache:OnRefresh(function() -- Line: 1299
        -- upvalues: u1 (ref)
        u1.Update();
    end);

    return u7;
end;

function u1.GetSingleton() -- Line: 1309
    -- upvalues: u7 (ref)
    return u7;
end;

function u1.Alert() -- Line: 1313
    -- upvalues: u7 (ref)
    if u7 then
        u7.Alert();
    end;
end;

function u1.Open() -- Line: 1320
    -- upvalues: u7 (ref)
    if not u7 then
        return;
    end;

    u7.Open();

    if u7.Frame then
        u7.Frame:FindFirstChild("Content").CanvasPosition = Vector2.new(0, 0);
    end;
end;

return u1;