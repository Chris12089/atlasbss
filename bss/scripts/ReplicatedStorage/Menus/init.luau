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

function u1.GetDefaultRowSize(p7) -- Line: 132
    -- upvalues: UDim2_new_ret2 (copy)
    return UDim2_new_ret2 + UDim2.new();
end;

local function newGuiElem(p8) -- Line: 143
    local Instance_new_ret = Instance.new(p8);
    Instance_new_ret.BorderSizePixel = 2;

    return Instance_new_ret;
end;

local function eSetColor(p9, p10) -- Line: 149
    p9.BackgroundColor3 = p10;
    p9.BorderColor3 = p10:lerp(Color3.new(0, 0, 0), 0.2);
end;

local u104 = {
    Open = function(p11, p12) -- Line: 160
        -- upvalues: UDim2_new_ret3 (copy)
        if p11.IsOpen then
            return;
        end;

        p11.IsOpen = true;
        local v13 = (p11.OpenID or 0) + 1;
        p11.OpenID = v13;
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
                task.spawn(function() -- Line: 187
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

            if not p11.IsOpen or p11.OpenID ~= v13 then
                return;
            end;

            local v14 = p11.OpenRightToLeft and -1 or 0;

            if p12 then
                Frame.Position = UDim2.new(v14, 0, 0, 0);
            else
                Frame:TweenPosition(UDim2.new(v14, 0, 0, 0), "Out", "Quint", 0.25, true);
            end;
        end;

        for _, v in ipairs(p11.OnOpen) do
            v();
        end;
    end,

    Close = function(u15, p16) -- Line: 277
        -- upvalues: u6 (copy)
        if not u15.IsOpen then
            return;
        end;

        u15.IsOpen = false;

        if u15.OnClose then
            for _, v in ipairs(u15.OnClose) do
                v(u15);
            end;
        end;

        if u15.Tab ~= nil then
            local Tab = u15.Tab;
            local Icon = Tab.Icon;

            if Icon then
                if u15.Decal == nil then
                    Icon.BackgroundTransparency = 0.2;
                else
                    Icon.ImageTransparency = 0.2;
                end;
            end;

            if p16 then
                Tab.Size = u6;
            else
                Tab:TweenSize(u6, "Out", "Quad", 0.1, true);
            end;
        end;

        for _, v in ipairs(u15.Children) do
            v.Close(p16);
        end;

        local Frame = u15.Frame;

        if Frame ~= nil then
            local v17 = u15.OpenRightToLeft and 0.01 or -1.01;

            if p16 then
                Frame.Position = UDim2.new(v17, 0, 0, 0);
                u15.ClearContent();

                return;
            end;

            Frame:TweenPosition(UDim2.new(v17, 0, 0, 0), "Out", "Quint", 0.25, true, function() -- Line: 371
                -- upvalues: u15 (copy)
                if not u15.IsOpen then
                    u15.ClearContent();
                end;
            end);
        end;
    end,

    OpenWithParent = function(p18, p19) -- Line: 388
        if p18.Parent then
            p18.Parent.OpenWithParent();
            p18.Open();
        end;
    end,

    CloseWithParent = function(p20, p21) -- Line: 398
        if p20.Parent then
            p20.Parent.CloseWithParent();

            return;
        end;

        p20.Close();
    end,

    Toggle = function(p22, p23) -- Line: 409
        if p22.IsOpen then
            p22.Close(p23);

            return;
        end;

        p22.Open(p23);
    end,

    AddChild = function(p24, p25) -- Line: 426
        table.insert(p24.Children, p25);
        p24.ChildrenByName[p25.Name] = p25;
        p25.Parent = p24;

        if p24.MenuSize and not p25.MenuSize then
            p25.MenuSize = p24.MenuSize;
        end;
    end,

    MakeChild = function(p26, p27, p28) -- Line: 438
        -- upvalues: u1 (copy)
        if p28 == nil then
            p28 = p26.Color;
        end;

        local v29 = u1.Make(p27, p28);
        p26.AddChild(v29);

        return v29;
    end,

    GetChild = function(p30, p31) -- Line: 445
        return p30.ChildrenByName[p31];
    end,

    AddRow = function(p32, u33, u34) -- Line: 449
        table.insert(p32.Rows, u34 and function() -- Line: 456
            -- upvalues: u33 (copy), u34 (copy)
            local v35 = u33();

            if type(v35) ~= "userdata" then
                return v35;
            end;

            if u34.Center then
                local BoolValue = Instance.new("BoolValue");
                BoolValue.Name = "MenuCenterX";
                BoolValue.Value = true;
                BoolValue.Parent = v35;
            end;

            if u34.SkipPadY then
                local BoolValue = Instance.new("BoolValue");
                BoolValue.Name = "SkipPadY";
                BoolValue.Value = true;
                BoolValue.Parent = v35;
            end;

            return v35;
        end or u33);
    end,

    Construct = function(u36) -- Line: 486
        -- upvalues: u6 (copy), MouseoverBox (copy)
        if u36.Frame ~= nil then
            u36.Frame:Destroy();
        end;

        local v37 = u36.CreateFrame();
        local v38 = 0;

        for _, v in ipairs(u36.Children) do
            if v.HasTab then
                v38 = v38 + 1;
                break;
            end;
        end;

        if u36.GamepadDoOnOpen then
            u36.RemoveOnOpen(u36.GamepadDoOnOpen);
            u36.GamepadDoOnOpen = nil;
        end;

        if u36.GamepadDoOnClose then
            u36.RemoveOnClose(u36.GamepadDoOnClose);
            u36.GamepadDoOnClose = nil;
        end;

        local u39 = "ButtonBCloseMenu" .. tostring(u36);

        local function v47() -- Line: 524
            -- upvalues: u39 (copy), u36 (copy)
            local ContextActionService = game:GetService("ContextActionService");
            ContextActionService:BindAction(u39, function(p40, p41, p42) -- Line: 529
                -- upvalues: u36 (ref)
                if p41 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass;
                end;

                u36.Close();
            end, false, Enum.KeyCode.ButtonB);
            local Content = u36.Frame:FindFirstChild("Content");
            local u43;

            if Content then
                u43 = Content:GetPropertyChangedSignal("CanvasPosition"):Connect(function() -- Line: 542
                    -- upvalues: Content (copy)
                    Content.CanvasPosition = Vector2.new(0, Content.CanvasPosition.Y);
                end);
            else
                u43 = nil;
            end;

            local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);

            if not GamepadUtil.UseGamepadUI() then
                local function u44() -- Line: 552
                    -- upvalues: ContextActionService (copy), u39 (ref), u44 (ref), u36 (ref), u43 (ref)
                    ContextActionService:UnbindAction(u39);

                    if u44 then
                        u36.RemoveOnClose(u44);
                        u44 = nil;
                    end;

                    if u43 then
                        u43:Disconnect();
                        u43 = nil;
                    end;

                    u36.GamepadDoOnClose = nil;
                end;

                u36.DoOnClose(u44);
                u36.GamepadDoOnClose = u44;

                return;
            end;

            if game.GamepadService.GamepadCursorEnabled then
                local function u45() -- Line: 589
                    -- upvalues: ContextActionService (copy), u39 (ref), u45 (ref), u36 (ref), u43 (ref)
                    ContextActionService:UnbindAction(u39);

                    if u45 then
                        u36.RemoveOnClose(u45);
                        u45 = nil;
                    end;

                    if u43 then
                        u43:Disconnect();
                        u43 = nil;
                    end;

                    u36.GamepadDoOnClose = nil;
                end;

                u36.DoOnClose(u45);
                u36.GamepadDoOnClose = u45;

                return;
            end;

            GamepadUtil.EnableCursor(u36.Tab);

            local function u46() -- Line: 615
                -- upvalues: ContextActionService (copy), u39 (ref), GamepadUtil (copy), u46 (ref), u36 (ref), u43 (ref)
                ContextActionService:UnbindAction(u39);
                GamepadUtil.DisableCursor();

                if u46 then
                    u36.RemoveOnClose(u46);
                    u46 = nil;
                end;

                if u43 then
                    u43:Disconnect();
                    u43 = nil;
                end;

                u36.GamepadDoOnClose = nil;
            end;

            u36.DoOnClose(u46);
            u36.GamepadDoOnClose = u46;
        end;

        u36.DoOnOpen(v47);
        u36.GamepadDoOnOpen = v47;

        if v38 > 0 then
            local v48 = u36.RowSize.X.Offset * 0.25 * 0.7;
            local v49 = u36.RowSize.Y.Offset * 0.7;
            UDim2.new(0, v48, 0, v49);
            local Frame = Instance.new("Frame");
            Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0);
            Frame.BackgroundTransparency = 1;
            Frame.BorderSizePixel = 0;
            Frame.Size = UDim2.new(0, v48 * 6, 0, v49);
            Frame.Parent = v37.ChildTabs;
            Frame.Position = UDim2.new(0, 0, 0, u36.RowSize.Y.Offset * 0.15000000000000002);
            local v50 = 0;

            for _, v in ipairs(u36.Children) do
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
                    local v51 = (v50 + 0.5) * v48;

                    if u36.TabsRightToLeft then
                        v51 = -v51;
                    end;

                    ImageButton.Position = UDim2.new(0, v51, 0, v49 * 1.15);
                    ImageButton.Parent = v37.ChildTabs;
                    ImageButton.MouseButton1Click:Connect(function(p52) -- Line: 687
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

                    v50 = v50 + 1;
                    MouseoverBox.Register(ImageButton, "   " .. (v.DisplayName or v.Name));
                end;
            end;
        end;

        local Children = v37:WaitForChild("Children");

        for _, v in ipairs(u36.Children) do
            v.Construct().Parent = Children;
        end;

        if u36.Parent == nil then
            u36.Close(true);
        end;

        if u36.OnConstruct then
            for _, v in pairs(u36.OnConstruct) do
                v();
            end;
        end;

        return v37;
    end,

    ConstructContent = function(u53) -- Line: 763
        -- upvalues: TitleBar (copy)
        if not u53.ContentVisible then
            if u53.Frame then
                u53.Frame.Active = false;
            end;

            return;
        end;

        if not u53.Frame then
            return;
        end;

        u53.Frame.Active = true;
        local Content = u53.Frame:FindFirstChild("Content");
        u53.Canvas = Content;
        Content.ScrollBarThickness = u53.ScrollBarThickness;
        Content.ScrollingEnabled = true;
        Content.ScrollingDirection = Enum.ScrollingDirection.Y;
        Content:ClearAllChildren();
        local v54 = (u53.ContentBuildID or 0) + 1;
        u53.ContentBuildID = v54;
        local RowPadY = u53.RowPadY;
        local u55 = RowPadY;
        local u56 = 0;

        local function _(p57) -- Line: 808
            -- upvalues: u55 (ref)
            p57.Position = UDim2.new(0, 0, 0, u55);
        end;

        local Offset = Content.Size.X.Offset;

        if u53.ForceVerticalScrollBarVisible then
            Offset = Offset - u53.ScrollBarThickness;
        end;

        local u58;

        if u53.RowsUnsized then
            u58 = function(p59) -- Line: 824
                -- upvalues: Offset (ref), u55 (ref), RowPadY (copy)
                local MenuCenterX = p59:FindFirstChild("MenuCenterX");

                if MenuCenterX and MenuCenterX.Value then
                    p59.Position = UDim2.new(0, (Offset - p59.Size.X.Offset) * 0.5, 0, u55);
                else
                    p59.Position = UDim2.new(0, 0, 0, u55);
                end;

                local Offset2 = p59.Size.Y.Offset;

                if not p59:FindFirstChild("SkipPadY") then
                    Offset2 = Offset2 + RowPadY;
                end;

                u55 = u55 + Offset2;
            end;
        else
            u58 = function(p60) -- Line: 848
                -- upvalues: u53 (copy), u55 (ref), u56 (ref), RowPadY (copy)
                p60.Size = u53.RowSize;
                p60.Position = UDim2.new(0, 0, 0, u55);
                u56 = u56 + 1;
                local Offset2 = u53.RowSize.Y.Offset;

                if not p60:FindFirstChild("SkipPadY") then
                    Offset2 = Offset2 + RowPadY;
                end;

                u55 = u55 + Offset2;
            end;
        end;

        local function addRow(u61) -- Line: 864
            -- upvalues: u55 (ref), RowPadY (copy), TitleBar (ref), u53 (copy), addRow (copy), Content (copy), u58 (ref), u56 (ref)
            if typeof(u61) == "table" then
                for i, v in pairs(u61) do
                    if i == "TitleBar" then
                        u55 = u55 - RowPadY;
                        local v62 = TitleBar:Clone();
                        local v63 = v.Color or u53.Color;
                        v62.BackgroundColor3 = v63;
                        v62.TextLabel.BackgroundColor3 = v63;
                        v62.TextLabel.Text = v.Name;

                        if v.TextSize then
                            v62.TextLabel.TextSize = v.TextSize;
                        else
                            v62.TextLabel.TextScaled = string.len(v.Name) >= 18;
                        end;

                        v62.MouseButton1Click:Connect(function(p64) -- Line: 892
                            -- upvalues: u53 (ref)
                            u53.Toggle();
                        end);
                        addRow(v62);
                    end;
                end;

                return;
            end;

            local success, result = pcall(function() -- Line: 907
                -- upvalues: u61 (copy), Content (ref)
                u61.Parent = Content;
            end);

            if not success then
                print("Menu error: " .. result);
                print("Suspect: " .. u61.Name);
            end;

            u58(u61);
            u56 = u56 + 1;
        end;

        for _, v in ipairs(u53.Rows) do
            local v65 = v(Content);

            if u53.ContentBuildID ~= v54 then
                if typeof(v65) == "Instance" then
                    v65:Destroy();
                end;

                return;
            end;

            if v65 then
                addRow(v65);
            end;
        end;

        if u53.ForcedContentCanvasSize ~= nil then
            Content.CanvasSize = u53.ForcedContentCanvasSize;

            return;
        end;

        if u53.ForceVerticalScrollBarVisible and u55 < Content.Size.Y.Offset then
            u55 = Content.Size.Y.Offset + 1;
        end;

        Content.CanvasSize = UDim2.new(1, 0, 0, u55);
    end,

    ClearContent = function(p66) -- Line: 988
        p66.ContentBuildID = (p66.ContentBuildID or 0) + 1;

        if not p66.ContentVisible then
            return;
        end;

        if p66.Frame == nil then
            return;
        end;

        local Content = p66.Frame:FindFirstChild("Content");

        if not p66.PreserveScrollPosition then
            Content.CanvasPosition = Vector2.new(0, 0);
        end;

        Content:ClearAllChildren();

        if p66.OnClearContent then
            for _, v in ipairs(p66.OnClearContent) do
                v(p66);
            end;
        end;
    end,

    CreateFrame = function(p67) -- Line: 1012
        -- upvalues: UDim2_new_ret (copy), UDim2_new_ret2 (copy)
        local Name = p67.Name;
        local Color = p67.Color;
        local v68 = p67.BlockMouse and "ImageButton" or "Frame";
        local v69;

        if p67.MenuSize then
            v69 = p67.MenuSize;
        elseif p67.SizeYScale then
            v69 = UDim2.new(UDim2_new_ret.X.Scale, UDim2_new_ret.X.Offset, UDim2_new_ret.Y.Scale * p67.SizeYScale, UDim2_new_ret.Y.Offset * p67.SizeYScale);
        else
            v69 = UDim2_new_ret;
        end;

        local Instance_new_ret = Instance.new(v68);
        Instance_new_ret.Name = Name;
        Instance_new_ret.Size = v69;
        Instance_new_ret.BackgroundTransparency = 1;
        Instance_new_ret.Active = false;
        Instance_new_ret.Selectable = p67.FrameSelectable;

        if p67.BlockMouse then
            Instance_new_ret.AutoButtonColor = false;
            Instance_new_ret:SetAttribute("BlocksHover", true);
        end;

        local Frame = Instance.new("Frame");
        Frame.BackgroundTransparency = 1;
        Frame.Size = UDim2.new(1, 0, 1, 0);
        Frame.Name = "Backstage";
        Frame.Parent = Instance_new_ret;

        if p67.ContentVisible then
            local ScrollingFrame = Instance.new("ScrollingFrame");
            ScrollingFrame.BorderSizePixel = 2;
            ScrollingFrame.Name = "Content";
            local v70 = p67.ContentColor or Color:lerp(Color3.new(0, 0, 0), 0.2);
            ScrollingFrame.BackgroundColor3 = v70;
            ScrollingFrame.BorderColor3 = v70:lerp(Color3.new(0, 0, 0), 0.2);
            ScrollingFrame.Size = UDim2.new(0, v69.Width.Offset, 0, v69.Height.Offset - UDim2_new_ret2.Height.Offset);
            ScrollingFrame.CanvasSize = v69;
            ScrollingFrame.ScrollBarThickness = p67.ScrollBarThickness;
            ScrollingFrame.Parent = Instance_new_ret;
            ScrollingFrame.Position = UDim2.new(0, 0, 0, UDim2_new_ret2.Y.Offset);
            ScrollingFrame.BackgroundTransparency = p67.BackgroundTransparency;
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
        p67.Frame = Instance_new_ret;

        return Instance_new_ret;
    end,

    ForceContentCanvasSize = function(p71, p72) -- Line: 1122
        if not p72 then
            p71.ForcedContentCanvasSize = nil;

            return;
        end;

        p71.ForcedContentCanvasSize = p72;

        if p71.Frame and p71.Frame.Content then
            p71.Frame.Content.CanvasSize = p72;
        end;
    end,

    VisibleRowSize = function(p73) -- Line: 1138
        local RowSize = p73.RowSize;

        return UDim2.new(RowSize.X.Scale, RowSize.X.Offset - p73.ScrollBarThickness, RowSize.Y.Scale, RowSize.Y.Offset);
    end,

    SetRowHeightScale = function(p74, p75) -- Line: 1151
        -- upvalues: UDim2_new_ret2 (copy)
        p74.RowSize = UDim2.new(UDim2_new_ret2.X.Scale, UDim2_new_ret2.X.Offset, UDim2_new_ret2.Y.Scale, (math.floor(UDim2_new_ret2.Y.Offset * p75 + 0.5)));
    end,

    Alert = function(p76) -- Line: 1163
        p76.ShakeTab();

        if not (p76.AlertOn or p76.IsOpen) then
            p76.AlertOn = true;
            p76.UpdateAlert();
        end;
    end,

    ShakeTab = function(p77) -- Line: 1178
        local Tab = p77.Tab;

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

    UpdateAlert = function(p78) -- Line: 1199
        if p78.Tab == nil then
            return;
        end;

        if p78.Tab.Icon == nil then
            return;
        end;

        local Alert = p78.Tab.Alert;

        if Alert == nil then
            return;
        end;

        if p78.AlertOn then
            Alert:TweenSize(UDim2.new(0.4, 0, 0.4, 0), "Out", "Elastic", 0.5, true);

            return;
        end;

        Alert:TweenSize(UDim2.new(0, 0, 0, 0), "Out", "Quad", 0.25, true);
    end,

    UpdateAlerts = function(p79) -- Line: 1233
        p79.UpdateAlert();

        for _, v in ipairs(p79.Children) do
            v.UpdateAlerts();
        end;
    end,

    MakeContentInvisible = function(p80) -- Line: 1243
        p80.ContentVisible = false;
    end,

    ShowGuiObject = function(p81) -- Line: 1253
        p81.Frame.Visible = true;
    end,

    HideGuiObject = function(p82) -- Line: 1262
        p82.Frame.Visible = false;
    end,

    DoOnClearContent = function(p83, p84) -- Line: 1272
        if p83.OnClearContent then
            table.insert(p83.OnClearContent, p84);

            return;
        end;

        p83.OnClearContent = { p84 };
    end,

    DoOnOpen = function(p85, p86) -- Line: 1283
        if p85.OnOpen then
            table.insert(p85.OnOpen, p86);

            return;
        end;

        p85.OnOpen = { p86 };
    end,

    DoOnClose = function(p87, p88) -- Line: 1295
        if p87.OnClose then
            table.insert(p87.OnClose, p88);

            return;
        end;

        p87.OnClose = { p88 };
    end,

    DoOnConstruct = function(p89, p90) -- Line: 1309
        if p89.OnConstruct then
            table.insert(p89.OnConstruct, p90);

            return;
        end;

        p89.OnConstruct = { p90 };
    end,

    RemoveOnOpen = function(p91, p92) -- Line: 1320
        if not p91.OnOpen then
            return;
        end;

        local v93 = {};

        for _, v in ipairs(p91.OnOpen) do
            if v ~= p92 then
                table.insert(v93, v);
            end;
        end;

        p91.OnOpen = v93;
    end,

    RemoveOnClose = function(p94, p95) -- Line: 1332
        if not p94.OnClose then
            return;
        end;

        local v96 = {};

        for _, v in ipairs(p94.OnClose) do
            if v ~= p95 then
                table.insert(v96, v);
            end;
        end;

        p94.OnClose = v96;
    end,

    ChildIsOpen = function(p97) -- Line: 1347
        local v98, v99, v100;
        v98, v99, v100 = ipairs(p97.Children);
        local v101, v102, v103;

        if type(v98) == "function" then
            v101, v102 = v98(v99, v103);
        else
            v101, v102 = next(v98, v103);
        end;

        v103 = v101;

        return v102.IsOpen and true or v102:ChildIsOpen();
    end
};

function u1.Make(p105, p106) -- Line: 1358
    -- upvalues: u3 (copy), UDim2_new_ret2 (copy), TileSize (copy), u104 (copy)
    local u107 = {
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
        Name = p105,
        ScrollBarThickness = 12 * u3,
        RowSize = UDim2_new_ret2,
        RowPadY = TileSize * 0.125,
        Color = p106,
        Rows = {},
        RowsByName = {},
        Children = {},
        ChildrenByName = {},
        OnOpen = {},
        OnClose = {},
        OnClearContent = {}
    };

    for i, v in pairs(u104) do
        u107[i] = function(...) -- Line: 1401
            -- upvalues: v (copy), u107 (copy)
            return v(u107, ...);
        end;
    end;

    return u107;
end;

return u1;