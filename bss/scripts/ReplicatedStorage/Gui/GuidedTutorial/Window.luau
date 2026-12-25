-- Decompiled with Potassium's decompiler.

local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(50, 131, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(40, 104, 204);
local Color3_fromRGB_ret3 = Color3.fromRGB(240, 247, 251);
local Color3_fromRGB_ret4 = Color3.fromRGB(0, 0, 0);
local Color3_fromRGB_ret5 = Color3.fromRGB(201, 39, 28);
local Color3_fromRGB_ret6 = Color3.fromRGB(110, 45, 39);
local Color3_fromRGB_ret7 = Color3.fromRGB(27, 42, 53);
local Color3_fromRGB_ret8 = Color3.fromRGB(244, 108, 85);
local Color3_fromRGB_ret9 = Color3.fromRGB(110, 255, 96);
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = nil;
local u10 = nil;
local u11 = nil;
local u12 = nil;
local u13 = nil;
local u14 = nil;
local u15 = nil;
local u16 = nil;
local u17 = 1;
local u18 = "Hidden";
local u19 = true;
local u20 = "";
local u21 = false;
local u22 = false;
local u23 = 0;
local u24 = false;
local u25 = nil;
local u26 = nil;
local u27 = nil;
local u28 = 1;
local u29 = 1;
local u30 = 0;
local u31 = 0;
local u32 = 0;
local u33 = 0;
local u34 = {};
local u35 = 1;

local function make(p36, p37, p38) -- Line: 96
    local Instance_new_ret = Instance.new(p36);

    for i, v in pairs(p37) do
        Instance_new_ret[i] = v;
    end;

    Instance_new_ret.Parent = p38;

    return Instance_new_ret;
end;

local function round(p39) -- Line: 105
    return math.floor(p39 + 0.5);
end;

local function heightOf(p40) -- Line: 108
    -- upvalues: u19 (ref)
    local v41 = 24;

    if p40 ~= "Slim" then
        v41 = v41 + 149;
    end;

    if u19 and p40 ~= "Big" then
        v41 = v41 + 26;
    end;

    return v41;
end;

local function ownSeat() -- Line: 117
    -- upvalues: u2 (ref), u17 (ref)
    local Parent = u2.Parent;
    local PopupStack = Parent:FindFirstChild("PopupStack");
    local v42;

    if PopupStack and PopupStack:IsA("GuiObject") then
        v42 = PopupStack.AbsolutePosition.Y + PopupStack.AbsoluteSize.Y - Parent.AbsolutePosition.Y;
    else
        v42 = Parent.AbsoluteSize.Y * 0.5 + u17 * 140;
    end;

    return Parent.AbsoluteSize.X, v42;
end;

local function seatNow() -- Line: 130
    -- upvalues: u2 (ref), u3 (ref)
    local v43 = u3.AbsolutePosition - u2.Parent.AbsolutePosition;

    return v43.X, v43.Y + u3.AbsoluteSize.Y;
end;

local function seat() -- Line: 137
    -- upvalues: u3 (ref), u18 (ref), u17 (ref), u19 (ref), u21 (ref), u22 (ref), u16 (ref), u24 (ref), u23 (ref), ownSeat (copy)
    if not u3 then
        return;
    end;

    if u18 == "Card" or u18 == "Slim" then
        local v44 = math.floor(u17 * 236 + 0.5) + 0;
        local v45 = u18;
        local v46 = 24;

        if v45 ~= "Slim" then
            v46 = v46 + 149;
        end;

        if u19 and v45 ~= "Big" then
            v46 = v46 + 26;
        end;

        local math_floor_ret = math.floor(v46 * u17 + 0.5);
        local v47 = u3.Size.X.Offset ~= v44 and true or u3.Size.Y.Offset ~= math_floor_ret;

        if v47 then
            local v48 = math_floor_ret - u3.Size.Y.Offset;
            u3.Size = UDim2.fromOffset(v44, math_floor_ret);

            if u21 then
                u3.Position = u3.Position - UDim2.fromOffset(0, v48);
            end;
        end;

        if not (u21 and (not v47 and u22)) then
            u21 = true;
            local v49, v50;

            if u16 then
                v49, v50 = pcall(u16.ShowBox, u3);
            else
                v49 = false;
                v50 = false;
            end;

            if v49 then
                v49 = v50 == true;
            end;

            u22 = v49;

            if u22 then
                u24 = v47;
                u23 = 0.1;

                return;
            end;

            local v51, v52 = ownSeat();
            u3.Visible = true;
            u3.Position = UDim2.fromOffset(math.floor(v51 - v44 + 0.5), (math.floor(v52 - math_floor_ret + 0.5)));
            u23 = 1;
        end;
    elseif u21 then
        u21 = false;
        local v53, v54;

        if u16 and u22 then
            v53, v54 = pcall(u16.HideBox, u3);
        else
            v53 = false;
            v54 = false;
        end;

        if not v53 or v54 ~= true then
            u3.Visible = false;
        end;

        u22 = false;
    end;
end;

local function showTitle() -- Line: 181
    -- upvalues: u5 (ref), u18 (ref), u20 (ref)
    u5.Text = u18 == "Slim" and "Tutorial" or "Tutorial: " .. u20;
end;

function v1.Init(p55, p56, p57, u58) -- Line: 188
    -- upvalues: u17 (ref), u16 (ref), u3 (ref), u19 (ref), u2 (ref), Color3_fromRGB_ret (copy), u4 (ref), u7 (ref), Color3_fromRGB_ret3 (copy), u8 (ref), Color3_fromRGB_ret2 (copy), u9 (ref), u34 (copy), u10 (ref), Color3_fromRGB_ret8 (copy), u11 (ref), Color3_fromRGB_ret9 (copy), u12 (ref), Color3_fromRGB_ret7 (copy), u13 (ref), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), u5 (ref), u6 (ref), u14 (ref), u15 (ref), u30 (ref)
    u17 = p57 or 1;
    local success, result = pcall(function() -- Line: 192
        return require(game.ReplicatedStorage.Gui.PopupStack);
    end);
    u16 = success and result and result or nil;
    local v59 = {
        Name = "GuidedTutorialPlace",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Active = false,
        Visible = false
    };
    local UDim2_fromOffset = UDim2.fromOffset;
    local v60 = math.floor(u17 * 236 + 0.5) + 0;
    local v61 = 24 + 149;

    if u19 then
        v61 = v61 + 26;
    end;

    v59.Size = UDim2_fromOffset(v60, (math.floor(v61 * u17 + 0.5)));
    local Frame = Instance.new("Frame");

    for i, v in pairs(v59) do
        Frame[i] = v;
    end;

    Frame.Parent = p55;
    u3 = Frame;
    local v62 = {
        Name = "GuidedTutorial",
        BorderSizePixel = 0,
        Active = true,
        ClipsDescendants = true,
        Visible = false
    };
    local v63 = 24 + 149;

    if u19 then
        v63 = v63 + 26;
    end;

    v62.Size = UDim2.fromOffset(236, v63);
    v62.BackgroundColor3 = Color3_fromRGB_ret;
    v62.ZIndex = p56;
    local Frame2 = Instance.new("Frame");

    for i, v in pairs(v62) do
        Frame2[i] = v;
    end;

    Frame2.Parent = p55;
    u2 = Frame2;
    local v64 = {
        Scale = u17
    };
    local UIScale = Instance.new("UIScale");

    for i, v in pairs(v64) do
        UIScale[i] = v;
    end;

    UIScale.Parent = u2;
    u4 = UIScale;
    local v65 = {
        Name = "OpenButton",
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        Size = UDim2.fromScale(1, 1)
    };
    local TextButton = Instance.new("TextButton");

    for i, v in pairs(v65) do
        TextButton[i] = v;
    end;

    TextButton.Parent = u2;
    TextButton.MouseButton1Click:Connect(function() -- Line: 226
        -- upvalues: u58 (copy)
        if u58.Open then
            u58.Open();
        end;
    end);
    local v66 = {
        Name = "Image",
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, 24),
        Size = UDim2.new(1, 0, 0, 103),
        BackgroundColor3 = Color3_fromRGB_ret3
    };
    local ImageLabel = Instance.new("ImageLabel");

    for i, v in pairs(v66) do
        ImageLabel[i] = v;
    end;

    ImageLabel.Parent = u2;
    u7 = ImageLabel;
    local v67 = {
        Name = "TextBox",
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, 127),
        Size = UDim2.new(1, 0, 0, 46),
        BackgroundColor3 = Color3_fromRGB_ret2
    };
    local Frame3 = Instance.new("Frame");

    for i, v in pairs(v67) do
        Frame3[i] = v;
    end;

    Frame3.Parent = u2;
    u8 = Frame3;
    local v68 = {
        Name = "Text",
        BackgroundTransparency = 1,
        Text = "",
        TextScaled = true,
        TextWrapped = true,
        Position = UDim2.fromOffset(8, 3),
        Size = UDim2.new(1, -16, 1, -6),
        Font = Enum.Font.Highway,
        TextColor3 = Color3_fromRGB_ret3
    };
    local TextLabel = Instance.new("TextLabel");

    for i, v in pairs(v68) do
        TextLabel[i] = v;
    end;

    TextLabel.Parent = u8;
    u9 = TextLabel;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");

    for i, v in pairs({
        MaxTextSize = 14,
        MinTextSize = 8
    }) do
        UITextSizeConstraint[i] = v;
    end;

    UITextSizeConstraint.Parent = u9;
    u34[UITextSizeConstraint] = {
        Max = 14,
        Min = 8
    };
    local v69 = {
        Name = "Goal",
        BorderSizePixel = 0,
        ZIndex = 3,
        Position = UDim2.fromOffset(0, 173),
        Size = UDim2.new(1, 0, 0, 26),
        BackgroundColor3 = Color3_fromRGB_ret
    };
    local Frame4 = Instance.new("Frame");

    for i, v in pairs(v69) do
        Frame4[i] = v;
    end;

    Frame4.Parent = u2;
    u10 = Frame4;
    local v70 = {
        Name = "Bar",
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(4, 4),
        Size = UDim2.new(1, -8, 1, -8),
        BackgroundColor3 = Color3_fromRGB_ret8
    };
    local Frame5 = Instance.new("Frame");

    for i, v in pairs(v70) do
        Frame5[i] = v;
    end;

    Frame5.Parent = u10;
    local v71 = {
        CornerRadius = UDim.new(0, 4)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in pairs(v71) do
        UICorner[i] = v;
    end;

    UICorner.Parent = Frame5;
    local v72 = {
        Name = "FillBar",
        BorderSizePixel = 0,
        Visible = false,
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = Color3_fromRGB_ret9
    };
    local Frame6 = Instance.new("Frame");

    for i, v in pairs(v72) do
        Frame6[i] = v;
    end;

    Frame6.Parent = Frame5;
    u11 = Frame6;
    local v73 = {
        CornerRadius = UDim.new(0, 4)
    };
    local UICorner2 = Instance.new("UICorner");

    for i, v in pairs(v73) do
        UICorner2[i] = v;
    end;

    UICorner2.Parent = u11;
    local v74 = {
        Name = "Text",
        BackgroundTransparency = 1,
        Text = "",
        TextScaled = true,
        ZIndex = 2,
        Position = UDim2.fromOffset(6, 1),
        Size = UDim2.new(1, -12, 1, -2),
        Font = Enum.Font.Highway,
        TextColor3 = Color3_fromRGB_ret7,
        TextXAlignment = Enum.TextXAlignment.Left
    };
    local TextLabel2 = Instance.new("TextLabel");

    for i, v in pairs(v74) do
        TextLabel2[i] = v;
    end;

    TextLabel2.Parent = Frame5;
    u12 = TextLabel2;
    local UITextSizeConstraint2 = Instance.new("UITextSizeConstraint");

    for i, v in pairs({
        MaxTextSize = 14,
        MinTextSize = 8
    }) do
        UITextSizeConstraint2[i] = v;
    end;

    UITextSizeConstraint2.Parent = u12;
    u34[UITextSizeConstraint2] = {
        Max = 14,
        Min = 8
    };
    local v75 = {
        Name = "Amount",
        BackgroundTransparency = 1,
        Text = "",
        TextSize = 14,
        Visible = false,
        ZIndex = 2,
        Position = UDim2.new(1, -76, 0, 0),
        Size = UDim2.new(0, 70, 1, 0),
        Font = Enum.Font.SourceSansBold,
        TextColor3 = Color3_fromRGB_ret7,
        TextXAlignment = Enum.TextXAlignment.Right
    };
    local TextLabel3 = Instance.new("TextLabel");

    for i, v in pairs(v75) do
        TextLabel3[i] = v;
    end;

    TextLabel3.Parent = Frame5;
    u13 = TextLabel3;
    local v76 = {
        Name = "TitleBar",
        BorderSizePixel = 0,
        ZIndex = 4,
        Size = UDim2.new(1, 0, 0, 24),
        BackgroundColor3 = Color3_fromRGB_ret2
    };
    local Frame7 = Instance.new("Frame");

    for i, v in pairs(v76) do
        Frame7[i] = v;
    end;

    Frame7.Parent = u2;
    local v77 = {
        Name = "CloseButton",
        BorderSizePixel = 2,
        AutoButtonColor = true,
        Text = "x",
        TextSize = 24,
        ZIndex = 2,
        Position = UDim2.fromOffset(2, 2),
        Size = UDim2.fromOffset(20, 20),
        BackgroundColor3 = Color3_fromRGB_ret5,
        BorderColor3 = Color3_fromRGB_ret6,
        BorderMode = Enum.BorderMode.Inset,
        Font = Enum.Font.Cartoon,
        TextColor3 = Color3_fromRGB_ret3
    };
    local TextButton2 = Instance.new("TextButton");

    for i, v in pairs(v77) do
        TextButton2[i] = v;
    end;

    TextButton2.Parent = Frame7;
    TextButton2.MouseButton1Click:Connect(function() -- Line: 337
        -- upvalues: u58 (copy)
        if u58.Close then
            u58.Close();
        end;
    end);
    local v78 = {
        Name = "Title",
        BackgroundTransparency = 1,
        Text = "",
        TextScaled = true,
        Position = UDim2.fromOffset(28, 0),
        Size = UDim2.new(1, -96, 1, 0),
        Font = Enum.Font.Highway,
        TextColor3 = Color3_fromRGB_ret3,
        TextXAlignment = Enum.TextXAlignment.Left
    };
    local TextLabel4 = Instance.new("TextLabel");

    for i, v in pairs(v78) do
        TextLabel4[i] = v;
    end;

    TextLabel4.Parent = Frame7;
    u5 = TextLabel4;
    local UITextSizeConstraint3 = Instance.new("UITextSizeConstraint");

    for i, v in pairs({
        MaxTextSize = 15,
        MinTextSize = 8
    }) do
        UITextSizeConstraint3[i] = v;
    end;

    UITextSizeConstraint3.Parent = u5;
    u34[UITextSizeConstraint3] = {
        Max = 15,
        Min = 8
    };
    local v79 = {
        Name = "PageNumber",
        BackgroundTransparency = 1,
        Text = "",
        TextSize = 13,
        Position = UDim2.new(1, -48, 0, 0),
        Size = UDim2.new(0, 30, 1, 0),
        Font = Enum.Font.Highway,
        TextColor3 = Color3_fromRGB_ret3
    };
    local TextLabel5 = Instance.new("TextLabel");

    for i, v in pairs(v79) do
        TextLabel5[i] = v;
    end;

    TextLabel5.Parent = Frame7;
    u6 = TextLabel5;

    local function arrowButton(p80, p81, u82, u83) -- Line: 365
        -- upvalues: Frame7 (copy)
        local v84 = {
            BackgroundTransparency = 1,
            Text = "",
            ZIndex = 2,
            Name = p80,
            Position = u82 > 0 and UDim2.new(1, -18, 0, 0) or UDim2.new(1, -66, 0, 0),
            Size = UDim2.new(0, 18, 1, 0)
        };
        local TextButton3 = Instance.new("TextButton");

        for i, v in pairs(v84) do
            TextButton3[i] = v;
        end;

        TextButton3.Parent = Frame7;
        local v85 = {
            Name = "ImageLabel",
            BackgroundTransparency = 1,
            ImageTransparency = 0.8,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(14, 14),
            Image = p81
        };
        local ImageLabel2 = Instance.new("ImageLabel");

        for i, v in pairs(v85) do
            ImageLabel2[i] = v;
        end;

        ImageLabel2.Parent = TextButton3;
        TextButton3.MouseButton1Click:Connect(function() -- Line: 383
            -- upvalues: ImageLabel2 (copy), u82 (copy), u83 (copy)
            if ImageLabel2.ImageTransparency < 0.8 then
                ImageLabel2.Position = UDim2.fromScale(0.5 + u82 * 0.4, 0.5);
                ImageLabel2:TweenPosition(UDim2.fromScale(0.5, 0.5), "Out", "Quad", 0.25, true);
            end;

            if u83 then
                u83();
            end;
        end);

        return ImageLabel2;
    end;

    u14 = arrowButton("BackButton", "rbxassetid://1520189641", -1, u58.Back);
    u15 = arrowButton("ForwardButton", "rbxassetid://1520173766", 1, u58.Forward);
    local v86 = 24 + 149;

    if u19 then
        v86 = v86 + 26;
    end;

    u30 = v86;
end;

function v1.SetPage(p87, p88, p89) -- Line: 403
    -- upvalues: u2 (ref), u20 (ref), u5 (ref), u18 (ref), u9 (ref), u7 (ref), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), u6 (ref), u14 (ref), u15 (ref)
    if not u2 then
        return;
    end;

    u20 = p87.Title or "";
    u5.Text = u18 == "Slim" and "Tutorial" or "Tutorial: " .. u20;
    u9.Text = p87.Text or "";

    if p87.Image then
        u7.Image = p87.Image;
        u7.ScaleType = p87.Fit and Enum.ScaleType.Fit or Enum.ScaleType.Stretch;
        u7.BackgroundColor3 = p87.Fit and Color3_fromRGB_ret4 or Color3_fromRGB_ret3;
    end;

    u6.Text = p89 > 1 and (p88 .. "/" .. p89 or "") or "";
    u14.ImageTransparency = p88 > 1 and 0.05 or 0.8;
    u15.ImageTransparency = p88 < p89 and 0.05 or 0.8;
end;

function v1.SetForwardLit(p90) -- Line: 420
    -- upvalues: u2 (ref), u15 (ref)
    if not u2 then
        return;
    end;

    u15.ImageTransparency = p90 and 0.05 or 0.8;
end;

function v1.SetGoal(p91, p92, p93, p94) -- Line: 429
    -- upvalues: u2 (ref), u19 (ref), u29 (ref), u18 (ref), u10 (ref), seat (copy), u12 (ref), u13 (ref), u32 (ref), u33 (ref)
    if not u2 then
        return;
    end;

    local v95 = u19;
    u19 = p91 ~= nil;

    if v95 ~= u19 then
        u29 = u19 and u18 ~= "Big" and 1 or 0;
        u10.Visible = u29 > 0;
        seat();
    end;

    if not u19 then
        return;
    end;

    u12.Text = p91;
    u13.Text = p92 or "";
    u13.Visible = p92 ~= nil;
    u12.Size = p92 ~= nil and UDim2.new(1, -84, 1, -2) or UDim2.new(1, -12, 1, -2);

    if not p94 then
        u32 = math.clamp(p93 or 0, 0, 1);

        return;
    end;

    if u32 < 1 or u33 <= 0 then
        u33 = 1;
    end;

    u32 = 1;
end;

function v1.SetPlace(p96) -- Line: 457
    -- upvalues: u2 (ref), u18 (ref), u5 (ref), u20 (ref), seat (copy)
    if not u2 then
        return;
    end;

    if p96 ~= u18 then
        u18 = p96;
        u5.Text = u18 == "Slim" and "Tutorial" or "Tutorial: " .. u20;
        seat();
    end;
end;

function v1.Home(p97) -- Line: 469
    -- upvalues: u2 (ref), u18 (ref), u17 (ref), u19 (ref), u21 (ref), u3 (ref), ownSeat (copy)
    if not u2 then
        return 0, 0, 0, 0;
    end;

    local v98 = p97 or (u18 == "Slim" and "Slim" or "Card");
    local v99 = u17 * 236;
    local v100 = 24;

    if v98 ~= "Slim" then
        v100 = v100 + 149;
    end;

    if u19 and v98 ~= "Big" then
        v100 = v100 + 26;
    end;

    local v101 = v100 * u17;
    local v102, v103;

    if u21 then
        local v104 = u3.AbsolutePosition - u2.Parent.AbsolutePosition;
        v102 = v104.X;
        v103 = v104.Y + u3.AbsoluteSize.Y;
    else
        local v105;
        v105, v103 = ownSeat();
        v102 = v105 - v99 - 0;
    end;

    return v102, v103 - v101, v99, v101;
end;

function v1.Rect() -- Line: 486
    -- upvalues: u2 (ref), u25 (ref), u26 (ref), u30 (ref), u27 (ref)
    if u2 and (u2.Visible and u25) then
        return u25, u26 - u30 * u27, 236 * u27, u30 * u27;
    end;

    return nil;
end;

function v1.Showing() -- Line: 492
    -- upvalues: u2 (ref)
    local v106;

    if u2 == nil then
        v106 = false;
    else
        v106 = u2.Visible;
    end;

    return v106;
end;

function v1.Step(p107) -- Line: 497
    -- upvalues: u2 (ref), u21 (ref), u23 (ref), u22 (ref), u24 (ref), u16 (ref), u3 (ref), seat (copy), u29 (ref), u19 (ref), u18 (ref), u28 (ref), u30 (ref), u17 (ref), u27 (ref), u26 (ref), ownSeat (copy), u25 (ref), u4 (ref), u35 (ref), u34 (copy), u10 (ref), u7 (ref), u8 (ref), u31 (ref), u32 (ref), u11 (ref), u33 (ref), Color3_fromRGB_ret9 (copy)
    if not u2 then
        return;
    end;

    local AbsoluteSize = u2.Parent.AbsoluteSize;

    if u21 then
        u23 = u23 - p107;

        if u23 <= 0 then
            if u22 then
                if u24 then
                    u24 = false;
                    pcall(u16.ShowBox, u3);
                end;

                u23 = 1;
            else
                seat();
            end;
        end;
    end;

    local v108 = (not u19 or u18 == "Big") and 0 or ((u18 == "Card" or u18 == "Slim") and 1 or u29);

    if u2.Visible then
        u29 = u29 + (v108 - u29) * (1 - math.exp(-12 * p107));

        if math.abs(v108 - u29) < 0.004 then
            u29 = v108;
        end;
    else
        u29 = v108;
    end;

    local v109 = u18 == "Slim" and 0 or ((u18 == "Card" or u18 == "Big") and 1 or u28);
    u28 = u28 + (v109 - u28) * (1 - math.exp(-14 * p107));

    if math.abs(v109 - u28) < 0.004 then
        u28 = v109;
    end;

    local v110 = u28 * 149 + 24;
    local v111 = v110 + u29 * 26;
    u30 = v111;
    local v112 = u17 * (u18 == "Big" and 1.9 or 1);
    local v113, v114;

    if u18 == "Big" then
        local v115 = (24 + 149) * v112;
        v113 = (AbsoluteSize.X - 236 * v112) / 2;
        v114 = math.max(4, AbsoluteSize.Y * 0.47 - v115 / 2) + v115;
    elseif u18 == "Hidden" then
        v112 = u27 or v112;
        v113 = AbsoluteSize.X + 20;
        v114 = u26 or select(2, ownSeat());
    else
        local v116 = u3.AbsolutePosition - u2.Parent.AbsolutePosition;
        v113 = v116.X;
        v114 = v116.Y + u3.AbsoluteSize.Y;
    end;

    if not u2.Visible then
        if u18 == "Hidden" then
            return;
        end;

        u2.Visible = true;
        u27 = v112;

        if u18 == "Big" then
            u25 = v113;
            u26 = v114;
        else
            u25 = AbsoluteSize.X + 20;
            u26 = v114;
        end;
    end;

    local v117 = 1 - math.exp(-12 * p107);
    u25 = u25 + (v113 - u25) * v117;
    u26 = u26 + (v114 - u26) * v117;
    u27 = u27 + (v112 - u27) * v117;

    if u18 == "Hidden" and u25 >= AbsoluteSize.X then
        u2.Visible = false;
        u25 = nil;
        u26 = nil;
        u27 = nil;

        return;
    end;

    u4.Scale = u27;
    local math_max_ret = math.max(1, u27 / u17);

    if math.abs(math_max_ret - u35) > 0.02 then
        local v118 = u35 < math_max_ret;
        u35 = math_max_ret;

        for i, v in pairs(u34) do
            local math_floor_ret = math.floor(v.Max * math_max_ret + 0.5);
            local math_max_ret2 = math.max(1, math_floor_ret);
            local math_floor_ret2 = math.floor(v.Min * math_max_ret + 0.5);
            local math_min_ret = math.min(math_max_ret2, math_floor_ret2);
            local math_max_ret3 = math.max(1, math_min_ret);

            if v118 then
                i.MaxTextSize = math_max_ret2;
                i.MinTextSize = math_max_ret3;
            else
                i.MinTextSize = math_max_ret3;
                i.MaxTextSize = math_max_ret2;
            end;
        end;
    end;

    u2.Size = UDim2.fromOffset(236, (math.floor(v111 + 0.5)));
    u2.Position = UDim2.fromOffset(math.floor(u25 + 0.5), (math.floor(u26 - v111 * u27 + 0.5)));
    u10.Position = UDim2.fromOffset(0, (math.floor(v110 + 0.5)));
    u10.Visible = u29 > 0.02;
    u7.Visible = u28 > 0.02;
    u8.Visible = u28 > 0.02;
    u31 = u31 + (u32 - u31) * (1 - math.exp(-8 * p107));

    if math.abs(u32 - u31) < 0.003 then
        u31 = u32;
    end;

    u11.Visible = u31 > 0.004;
    u11.Size = UDim2.fromScale(u31, 1);

    if u33 <= 0 then
        u11.BackgroundColor3 = Color3_fromRGB_ret9;

        return;
    end;

    u33 = math.max(0, u33 - p107 / 0.6);
    u11.BackgroundColor3 = Color3_fromRGB_ret9:Lerp(Color3.new(1, 1, 1), u33);
end;

return v1;