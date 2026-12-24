-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;

function u1.GetCursorLayer() -- Line: 10
    -- upvalues: u2 (ref)
    if u2 then
        return u2;
    end;

    u2 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("CursorLayer");

    return u2;
end;

local MouseoverBox = require(game.ReplicatedStorage.Gui.MouseoverBox);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local TileSize, u3 = ScreenInfo.GetTileSize();
local _, v4 = ScreenInfo.GetScreenSize();
local v5;

if u3 < 0.7 then
    v5 = 5.5;
else
    local math_floor_ret = math.floor((v4 - TileSize) / TileSize);
    v5 = math.max(math_floor_ret, 7);

    if not game:GetService("UserInputService").KeyboardEnabled then
        v5 = math.max(5.5, v5 - 2);
    end;
end;

local UDim2_new_ret = UDim2.new(0, TileSize * 4, 0, TileSize * v5);
local UDim2_new_ret2 = UDim2.new(0, TileSize * 4, 0, TileSize);
local _ = TileSize * 0.125;
local UDim2_new_ret3 = UDim2.new(0, TileSize * 0.7, 0, TileSize * 0.7);
local u6 = UDim2_new_ret3:lerp(UDim2.new(), 0.15000000000000002);
local TitleBar = script:WaitForChild("TitleBar");
ScreenInfo.ResizeGui(TitleBar);

function u1.GetDefaultRowSize(p7) -- Line: 117
    -- upvalues: UDim2_new_ret2 (copy)
    return UDim2_new_ret2 + UDim2.new();
end;

local function newGuiElem(p8) -- Line: 128
    local Instance_new_ret = Instance.new(p8);
    Instance_new_ret.BorderSizePixel = 2;

    return Instance_new_ret;
end;

local function eSetColor(p9, p10) -- Line: 134
    p9.BackgroundColor3 = p10;
    p9.BorderColor3 = p10:lerp(Color3.new(0, 0, 0), 0.2);
end;

local u102 = {
    Open = function(p11, p12) -- Line: 145
        -- upvalues: UDim2_new_ret3 (copy)
        if p11.IsOpen then
            return;
        end;

        p11.IsOpen = true;
        p11.AlertOn = false;
        p11.UpdateAlert();

        if p11.Tab ~= nil then
            local Tab = p11.Tab;
            local Icon = Tab.Icon;

            if Icon then
                if p11.Decal == nil then
                    Icon.BackgroundTransparency = 0;
                else
                    Icon.ImageTransparency = 0;
                end;
            end;

            if p12 then
                Tab.Size = UDim2_new_ret3;
            else
                task.spawn(function() -- Line: 168
                    -- upvalues: Tab (copy), UDim2_new_ret3 (ref)
                    task.wait();
                    Tab:TweenSize(UDim2_new_ret3, "Out", "Quad", 0.1, true);
                end);
            end;
        end;

        if p11.Parent ~= nil then
            for _, v in pairs(p11.Parent.Children) do
                if v ~= p11 then
                    v.Close(p12);
                end;
            end;
        end;

        local Frame = p11.Frame;

        if Frame ~= nil then
            p11.ConstructContent();
            local v13 = p11.OpenRightToLeft and -1 or 0;

            if p12 then
                Frame.Position = UDim2.new(v13, 0, 0, 0);
            else
                Frame:TweenPosition(UDim2.new(v13, 0, 0, 0), "Out", "Quint", 0.25, true);
            end;
        end;

        for _, v in ipairs(p11.OnOpen) do
            v();
        end;
    end,

    Close = function(u14, p15) -- Line: 252
        -- upvalues: u6 (copy)
        if not u14.IsOpen then
            return;
        end;

        u14.IsOpen = false;

        if u14.OnClose then
            for _, v in ipairs(u14.OnClose) do
                v(u14);
            end;
        end;

        if u14.Tab ~= nil then
            local Tab = u14.Tab;
            local Icon = Tab.Icon;

            if Icon then
                if u14.Decal == nil then
                    Icon.BackgroundTransparency = 0.2;
                else
                    Icon.ImageTransparency = 0.2;
                end;
            end;

            if p15 then
                Tab.Size = u6;
            else
                Tab:TweenSize(u6, "Out", "Quad", 0.1, true);
            end;
        end;

        for _, v in ipairs(u14.Children) do
            v.Close(p15);
        end;

        local Frame = u14.Frame;

        if Frame ~= nil then
            local v16 = u14.OpenRightToLeft and 0.01 or -1.01;

            if p15 then
                Frame.Position = UDim2.new(v16, 0, 0, 0);
                u14.ClearContent();

                return;
            end;

            Frame:TweenPosition(UDim2.new(v16, 0, 0, 0), "Out", "Quint", 0.25, true, function() -- Line: 346
                -- upvalues: u14 (copy)
                if not u14.IsOpen then
                    u14.ClearContent();
                end;
            end);
        end;
    end,

    OpenWithParent = function(p17, p18) -- Line: 363
        if p17.Parent then
            p17.Parent.OpenWithParent();
            p17.Open();
        end;
    end,

    CloseWithParent = function(p19, p20) -- Line: 373
        if p19.Parent then
            p19.Parent.CloseWithParent();

            return;
        end;

        p19.Close();
    end,

    Toggle = function(p21, p22) -- Line: 384
        if p21.IsOpen then
            p21.Close(p22);

            return;
        end;

        p21.Open(p22);
    end,

    AddChild = function(p23, p24) -- Line: 401
        table.insert(p23.Children, p24);
        p23.ChildrenByName[p24.Name] = p24;
        p24.Parent = p23;

        if p23.MenuSize and not p24.MenuSize then
            p24.MenuSize = p23.MenuSize;
        end;
    end,

    MakeChild = function(p25, p26, p27) -- Line: 413
        -- upvalues: u1 (copy)
        if p27 == nil then
            p27 = p25.Color;
        end;

        local v28 = u1.Make(p26, p27);
        p25.AddChild(v28);

        return v28;
    end,

    GetChild = function(p29, p30) -- Line: 420
        return p29.ChildrenByName[p30];
    end,

    AddRow = function(p31, u32, u33) -- Line: 424
        table.insert(p31.Rows, u33 and function() -- Line: 431
            -- upvalues: u32 (copy), u33 (copy)
            local v34 = u32();

            if type(v34) ~= "userdata" then
                return v34;
            end;

            if u33.Center then
                local BoolValue = Instance.new("BoolValue");
                BoolValue.Name = "MenuCenterX";
                BoolValue.Value = true;
                BoolValue.Parent = v34;
            end;

            if u33.SkipPadY then
                local BoolValue = Instance.new("BoolValue");
                BoolValue.Name = "SkipPadY";
                BoolValue.Value = true;
                BoolValue.Parent = v34;
            end;

            return v34;
        end or u32);
    end,

    Construct = function(u35) -- Line: 461
        -- upvalues: u6 (copy), MouseoverBox (copy)
        if u35.Frame ~= nil then
            u35.Frame:Destroy();
        end;

        local v36 = u35.CreateFrame();
        local v37 = 0;

        for _, v in ipairs(u35.Children) do
            if v.HasTab then
                v37 = v37 + 1;
                break;
            end;
        end;

        if u35.GamepadDoOnOpen then
            u35.RemoveOnOpen(u35.GamepadDoOnOpen);
            u35.GamepadDoOnOpen = nil;
        end;

        if u35.GamepadDoOnClose then
            u35.RemoveOnClose(u35.GamepadDoOnClose);
            u35.GamepadDoOnClose = nil;
        end;

        local u38 = "ButtonBCloseMenu" .. tostring(u35);

        local function v46() -- Line: 499
            -- upvalues: u38 (copy), u35 (copy)
            local ContextActionService = game:GetService("ContextActionService");
            ContextActionService:BindAction(u38, function(p39, p40, p41) -- Line: 504
                -- upvalues: u35 (ref)
                if p40 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass;
                end;

                u35.Close();
            end, false, Enum.KeyCode.ButtonB);
            local Content = u35.Frame:FindFirstChild("Content");
            local u42;

            if Content then
                u42 = Content:GetPropertyChangedSignal("CanvasPosition"):Connect(function() -- Line: 517
                    -- upvalues: Content (copy)
                    Content.CanvasPosition = Vector2.new(0, Content.CanvasPosition.Y);
                end);
            else
                u42 = nil;
            end;

            local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);

            if not GamepadUtil.UseGamepadUI() then
                local function u43() -- Line: 527
                    -- upvalues: ContextActionService (copy), u38 (ref), u43 (ref), u35 (ref), u42 (ref)
                    ContextActionService:UnbindAction(u38);

                    if u43 then
                        u35.RemoveOnClose(u43);
                        u43 = nil;
                    end;

                    if u42 then
                        u42:Disconnect();
                        u42 = nil;
                    end;

                    u35.GamepadDoOnClose = nil;
                end;

                u35.DoOnClose(u43);
                u35.GamepadDoOnClose = u43;

                return;
            end;

            if game.GamepadService.GamepadCursorEnabled then
                local function u44() -- Line: 564
                    -- upvalues: ContextActionService (copy), u38 (ref), u44 (ref), u35 (ref), u42 (ref)
                    ContextActionService:UnbindAction(u38);

                    if u44 then
                        u35.RemoveOnClose(u44);
                        u44 = nil;
                    end;

                    if u42 then
                        u42:Disconnect();
                        u42 = nil;
                    end;

                    u35.GamepadDoOnClose = nil;
                end;

                u35.DoOnClose(u44);
                u35.GamepadDoOnClose = u44;

                return;
            end;

            GamepadUtil.EnableCursor(u35.Tab);

            local function u45() -- Line: 590
                -- upvalues: ContextActionService (copy), u38 (ref), GamepadUtil (copy), u45 (ref), u35 (ref), u42 (ref)
                ContextActionService:UnbindAction(u38);
                GamepadUtil.DisableCursor();

                if u45 then
                    u35.RemoveOnClose(u45);
                    u45 = nil;
                end;

                if u42 then
                    u42:Disconnect();
                    u42 = nil;
                end;

                u35.GamepadDoOnClose = nil;
            end;

            u35.DoOnClose(u45);
            u35.GamepadDoOnClose = u45;
        end;

        u35.DoOnOpen(v46);
        u35.GamepadDoOnOpen = v46;

        if v37 > 0 then
            local v47 = u35.RowSize.X.Offset * 0.25 * 0.7;
            local v48 = u35.RowSize.Y.Offset * 0.7;
            UDim2.new(0, v47, 0, v48);
            local Frame = Instance.new("Frame");
            Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0);
            Frame.BackgroundTransparency = 1;
            Frame.BorderSizePixel = 0;
            Frame.Size = UDim2.new(0, v47 * 6, 0, v48);
            Frame.Parent = v36.ChildTabs;
            Frame.Position = UDim2.new(0, 0, 0, u35.RowSize.Y.Offset * 0.15000000000000002);
            local v49 = 0;

            for _, v in ipairs(u35.Children) do
                if v.HasTab then
                    local ImageButton = Instance.new("ImageButton");
                    ImageButton.BorderSizePixel = 0;
                    ImageButton.AutoButtonColor = false;
                    ImageButton.AnchorPoint = Vector2.new(0.5, 1);
                    ImageButton.Size = u6;
                    ImageButton.BackgroundColor3 = v.Color;
                    ImageButton.BackgroundTransparency = 0.5;
                    ImageButton.BackgroundTransparency = 1;
                    ImageButton.ImageTransparency = 1;
                    local v50 = (v49 + 0.5) * v47;

                    if u35.TabsRightToLeft then
                        v50 = -v50;
                    end;

                    ImageButton.Position = UDim2.new(0, v50, 0, v48 * 1.15);
                    ImageButton.Parent = v36.ChildTabs;
                    ImageButton.MouseButton1Click:Connect(function(p51) -- Line: 662
                        -- upvalues: v (copy)
                        v.Toggle();
                    end);
                    local ImageLabel = Instance.new("ImageLabel");
                    ImageLabel.Name = "Icon";
                    ImageLabel.Parent = ImageButton;
                    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                    ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0);
                    ImageLabel.Size = UDim2.new(1, 0, 1, 0);
                    local ImageButton2 = Instance.new("ImageButton");
                    ImageButton2.Name = "Alert";
                    ImageButton2.AnchorPoint = Vector2.new(0.45, 0.45);
                    ImageButton2.Parent = ImageButton;
                    ImageButton2.Size = UDim2.new(0, 0, 0, 0);
                    ImageButton2.Image = script.AlertDecal.Texture;
                    ImageButton2.Position = UDim2.new(0.9, 0, 0.15, 0);
                    ImageButton2.BackgroundTransparency = 1;
                    ImageButton2.BorderSizePixel = 0;
                    v.Tab = ImageButton;

                    if v.Decal ~= nil then
                        ImageButton.Icon.Image = v.Decal;
                        ImageButton.Icon.BackgroundTransparency = 1;
                    end;

                    v49 = v49 + 1;
                    MouseoverBox.Register(ImageButton, "   " .. (v.DisplayName or v.Name));
                end;
            end;
        end;

        local Children = v36:WaitForChild("Children");

        for _, v in ipairs(u35.Children) do
            v.Construct().Parent = Children;
        end;

        if u35.Parent == nil then
            u35.Close(true);
        end;

        if u35.OnConstruct then
            for _, v in pairs(u35.OnConstruct) do
                v();
            end;
        end;

        return v36;
    end,

    ConstructContent = function(u52) -- Line: 738
        -- upvalues: TitleBar (copy)
        if not u52.ContentVisible then
            if u52.Frame then
                u52.Frame.Active = false;
            end;

            return;
        end;

        if not u52.Frame then
            return;
        end;

        u52.Frame.Active = true;
        local Content = u52.Frame:FindFirstChild("Content");
        u52.Canvas = Content;
        Content.ScrollBarThickness = u52.ScrollBarThickness;
        Content.ScrollingEnabled = true;
        Content.ScrollingDirection = Enum.ScrollingDirection.Y;
        Content:ClearAllChildren();
        local RowPadY = u52.RowPadY;
        local u53 = RowPadY;
        local u54 = 0;

        local function _(p55) -- Line: 779
            -- upvalues: u53 (ref)
            p55.Position = UDim2.new(0, 0, 0, u53);
        end;

        local Offset = Content.Size.X.Offset;

        if u52.ForceVerticalScrollBarVisible then
            Offset = Offset - u52.ScrollBarThickness;
        end;

        local u56;

        if u52.RowsUnsized then
            u56 = function(p57) -- Line: 795
                -- upvalues: Offset (ref), u53 (ref), RowPadY (copy)
                local MenuCenterX = p57:FindFirstChild("MenuCenterX");

                if MenuCenterX and MenuCenterX.Value then
                    p57.Position = UDim2.new(0, (Offset - p57.Size.X.Offset) * 0.5, 0, u53);
                else
                    p57.Position = UDim2.new(0, 0, 0, u53);
                end;

                local Offset2 = p57.Size.Y.Offset;

                if not p57:FindFirstChild("SkipPadY") then
                    Offset2 = Offset2 + RowPadY;
                end;

                u53 = u53 + Offset2;
            end;
        else
            u56 = function(p58) -- Line: 819
                -- upvalues: u52 (copy), u53 (ref), u54 (ref), RowPadY (copy)
                p58.Size = u52.RowSize;
                p58.Position = UDim2.new(0, 0, 0, u53);
                u54 = u54 + 1;
                local Offset2 = u52.RowSize.Y.Offset;

                if not p58:FindFirstChild("SkipPadY") then
                    Offset2 = Offset2 + RowPadY;
                end;

                u53 = u53 + Offset2;
            end;
        end;

        local function addRow(u59) -- Line: 835
            -- upvalues: u53 (ref), RowPadY (copy), TitleBar (ref), u52 (copy), addRow (copy), Content (copy), u56 (ref), u54 (ref)
            if typeof(u59) == "table" then
                for i, v in pairs(u59) do
                    if i == "TitleBar" then
                        u53 = u53 - RowPadY;
                        local v60 = TitleBar:Clone();
                        local v61 = v.Color or u52.Color;
                        v60.BackgroundColor3 = v61;
                        v60.TextLabel.BackgroundColor3 = v61;
                        v60.TextLabel.Text = v.Name;

                        if v.TextSize then
                            v60.TextLabel.TextSize = v.TextSize;
                        else
                            v60.TextLabel.TextScaled = string.len(v.Name) >= 18;
                        end;

                        v60.MouseButton1Click:Connect(function(p62) -- Line: 863
                            -- upvalues: u52 (ref)
                            u52.Toggle();
                        end);
                        addRow(v60);
                    end;
                end;

                return;
            end;

            local success, result = pcall(function() -- Line: 878
                -- upvalues: u59 (copy), Content (ref)
                u59.Parent = Content;
            end);

            if not success then
                print("Menu error: " .. result);
                print("Suspect: " .. u59.Name);
            end;

            u56(u59);
            u54 = u54 + 1;
        end;

        for _, v in ipairs(u52.Rows) do
            local v63 = v(Content);

            if v63 then
                addRow(v63);
            end;
        end;

        if u52.ForcedContentCanvasSize ~= nil then
            Content.CanvasSize = u52.ForcedContentCanvasSize;

            return;
        end;

        if u52.ForceVerticalScrollBarVisible and u53 < Content.Size.Y.Offset then
            u53 = Content.Size.Y.Offset + 1;
        end;

        Content.CanvasSize = UDim2.new(1, 0, 0, u53);
    end,

    ClearContent = function(p64) -- Line: 950
        if not p64.ContentVisible then
            return;
        end;

        if p64.Frame == nil then
            return;
        end;

        local Content = p64.Frame:FindFirstChild("Content");

        if not p64.PreserveScrollPosition then
            Content.CanvasPosition = Vector2.new(0, 0);
        end;

        Content:ClearAllChildren();

        if p64.OnClearContent then
            for _, v in ipairs(p64.OnClearContent) do
                v(p64);
            end;
        end;
    end,

    CreateFrame = function(p65) -- Line: 970
        -- upvalues: UDim2_new_ret (copy), UDim2_new_ret2 (copy)
        local Name = p65.Name;
        local Color = p65.Color;
        local v66 = p65.BlockMouse and "ImageButton" or "Frame";
        local v67;

        if p65.MenuSize then
            v67 = p65.MenuSize;
        elseif p65.SizeYScale then
            v67 = UDim2.new(UDim2_new_ret.X.Scale, UDim2_new_ret.X.Offset, UDim2_new_ret.Y.Scale * p65.SizeYScale, UDim2_new_ret.Y.Offset * p65.SizeYScale);
        else
            v67 = UDim2_new_ret;
        end;

        local Instance_new_ret = Instance.new(v66);
        Instance_new_ret.Name = Name;
        Instance_new_ret.Size = v67;
        Instance_new_ret.BackgroundTransparency = 1;
        Instance_new_ret.Active = false;
        Instance_new_ret.Selectable = p65.FrameSelectable;

        if p65.BlockMouse then
            Instance_new_ret.AutoButtonColor = false;
            Instance_new_ret:SetAttribute("BlocksHover", true);
        end;

        local Frame = Instance.new("Frame");
        Frame.BackgroundTransparency = 1;
        Frame.Size = UDim2.new(1, 0, 1, 0);
        Frame.Name = "Backstage";
        Frame.Parent = Instance_new_ret;

        if p65.ContentVisible then
            local ScrollingFrame = Instance.new("ScrollingFrame");
            ScrollingFrame.BorderSizePixel = 2;
            ScrollingFrame.Name = "Content";
            local v68 = p65.ContentColor or Color:lerp(Color3.new(0, 0, 0), 0.2);
            ScrollingFrame.BackgroundColor3 = v68;
            ScrollingFrame.BorderColor3 = v68:lerp(Color3.new(0, 0, 0), 0.2);
            ScrollingFrame.Size = UDim2.new(0, v67.Width.Offset, 0, v67.Height.Offset - UDim2_new_ret2.Height.Offset);
            ScrollingFrame.CanvasSize = v67;
            ScrollingFrame.ScrollBarThickness = p65.ScrollBarThickness;
            ScrollingFrame.Parent = Instance_new_ret;
            ScrollingFrame.Position = UDim2.new(0, 0, 0, UDim2_new_ret2.Y.Offset);
            ScrollingFrame.BackgroundTransparency = p65.BackgroundTransparency;
        end;

        local Frame2 = Instance.new("Frame");
        Frame2.BackgroundTransparency = 1;
        Frame2.Size = UDim2.new(1, 0, 1, 0);
        Frame2.Name = "Children";
        Frame2.Parent = Instance_new_ret;
        local Frame3 = Instance.new("Frame");
        Frame3.BackgroundTransparency = 1;
        Frame2.Size = UDim2.new(1, 0, 1, 0);
        Frame3.Name = "ChildTabs";
        Frame3.Parent = Instance_new_ret;
        p65.Frame = Instance_new_ret;

        return Instance_new_ret;
    end,

    ForceContentCanvasSize = function(p69, p70) -- Line: 1080
        if not p70 then
            p69.ForcedContentCanvasSize = nil;

            return;
        end;

        p69.ForcedContentCanvasSize = p70;

        if p69.Frame and p69.Frame.Content then
            p69.Frame.Content.CanvasSize = p70;
        end;
    end,

    VisibleRowSize = function(p71) -- Line: 1096
        local RowSize = p71.RowSize;

        return UDim2.new(RowSize.X.Scale, RowSize.X.Offset - p71.ScrollBarThickness, RowSize.Y.Scale, RowSize.Y.Offset);
    end,

    SetRowHeightScale = function(p72, p73) -- Line: 1109
        -- upvalues: UDim2_new_ret2 (copy)
        p72.RowSize = UDim2.new(UDim2_new_ret2.X.Scale, UDim2_new_ret2.X.Offset, UDim2_new_ret2.Y.Scale, (math.floor(UDim2_new_ret2.Y.Offset * p73 + 0.5)));
    end,

    Alert = function(p74) -- Line: 1121
        p74.ShakeTab();

        if not (p74.AlertOn or p74.IsOpen) then
            p74.AlertOn = true;
            p74.UpdateAlert();
        end;
    end,

    ShakeTab = function(p75) -- Line: 1136
        local Tab = p75.Tab;

        if not Tab then
            return;
        end;

        local Icon = Tab.Icon;

        if not Icon then
            return;
        end;

        Icon.Size = UDim2.new(0.75, 0, 0.75, 0);
        Icon:TweenSize(UDim2.new(1, 0, 1, 0), "Out", "Elastic", 1, true);
    end,

    UpdateAlert = function(p76) -- Line: 1157
        if p76.Tab == nil then
            return;
        end;

        if p76.Tab.Icon == nil then
            return;
        end;

        local Alert = p76.Tab.Alert;

        if Alert == nil then
            return;
        end;

        if p76.AlertOn then
            Alert:TweenSize(UDim2.new(0.4, 0, 0.4, 0), "Out", "Elastic", 0.5, true);

            return;
        end;

        Alert:TweenSize(UDim2.new(0, 0, 0, 0), "Out", "Quad", 0.25, true);
    end,

    UpdateAlerts = function(p77) -- Line: 1191
        p77.UpdateAlert();

        for _, v in ipairs(p77.Children) do
            v.UpdateAlerts();
        end;
    end,

    MakeContentInvisible = function(p78) -- Line: 1201
        p78.ContentVisible = false;
    end,

    ShowGuiObject = function(p79) -- Line: 1211
        p79.Frame.Visible = true;
    end,

    HideGuiObject = function(p80) -- Line: 1220
        p80.Frame.Visible = false;
    end,

    DoOnClearContent = function(p81, p82) -- Line: 1230
        if p81.OnClearContent then
            table.insert(p81.OnClearContent, p82);

            return;
        end;

        p81.OnClearContent = { p82 };
    end,

    DoOnOpen = function(p83, p84) -- Line: 1241
        if p83.OnOpen then
            table.insert(p83.OnOpen, p84);

            return;
        end;

        p83.OnOpen = { p84 };
    end,

    DoOnClose = function(p85, p86) -- Line: 1253
        if p85.OnClose then
            table.insert(p85.OnClose, p86);

            return;
        end;

        p85.OnClose = { p86 };
    end,

    DoOnConstruct = function(p87, p88) -- Line: 1267
        if p87.OnConstruct then
            table.insert(p87.OnConstruct, p88);

            return;
        end;

        p87.OnConstruct = { p88 };
    end,

    RemoveOnOpen = function(p89, p90) -- Line: 1278
        if not p89.OnOpen then
            return;
        end;

        local v91 = {};

        for _, v in ipairs(p89.OnOpen) do
            if v ~= p90 then
                table.insert(v91, v);
            end;
        end;

        p89.OnOpen = v91;
    end,

    RemoveOnClose = function(p92, p93) -- Line: 1290
        if not p92.OnClose then
            return;
        end;

        local v94 = {};

        for _, v in ipairs(p92.OnClose) do
            if v ~= p93 then
                table.insert(v94, v);
            end;
        end;

        p92.OnClose = v94;
    end,

    ChildIsOpen = function(p95) -- Line: 1305
        local v96, v97, v98;
        v96, v97, v98 = ipairs(p95.Children);
        local v99, v100, v101;

        if type(v96) == "function" then
            v99, v100 = v96(v97, v101);
        else
            v99, v100 = next(v96, v101);
        end;

        v101 = v99;

        return v100.IsOpen and true or v100:ChildIsOpen();
    end
};

function u1.Make(p103, p104) -- Line: 1316
    -- upvalues: u3 (copy), UDim2_new_ret2 (copy), TileSize (copy), u102 (copy)
    local u105 = {
        Parent = nil,
        IsOpen = true,
        Frame = nil,
        HasTab = false,
        ForceVerticalScrollBarVisible = false,
        RowsUnsized = true,
        BackgroundTransparency = 0,
        Tab = nil,
        ContentVisible = true,
        ForcedContentCanvasSize = nil,
        Decal = nil,
        PreserveScrollPosition = false,
        AlertOn = false,
        Name = p103,
        ScrollBarThickness = 12 * u3,
        RowSize = UDim2_new_ret2,
        RowPadY = TileSize * 0.125,
        Color = p104,
        Rows = {},
        RowsByName = {},
        Children = {},
        ChildrenByName = {},
        OnOpen = {},
        OnClose = {},
        OnClearContent = {}
    };

    for i, v in pairs(u102) do
        u105[i] = function(...) -- Line: 1359
            -- upvalues: v (copy), u105 (copy)
            return v(u105, ...);
        end;
    end;

    return u105;
end;

return u1;