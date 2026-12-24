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
local u29 = 0;
local u30 = 0;
local u31 = 0;
local u32 = 0;
local u33 = {};
local u34 = 1;

local function make(p35, p36, p37) -- Line: 89
    local Instance_new_ret = Instance.new(p35);

    for i, v in pairs(p36) do
        Instance_new_ret[i] = v;
    end;

    Instance_new_ret.Parent = p37;

    return Instance_new_ret;
end;

local function round(p38) -- Line: 98
    return math.floor(p38 + 0.5);
end;

local function heightOf(p39) -- Line: 101
    -- upvalues: u19 (ref)
    local v40 = 24;

    if p39 ~= "Slim" then
        v40 = v40 + 149;
    end;

    if u19 then
        v40 = v40 + 26;
    end;

    return v40;
end;

local function ownSeat() -- Line: 110
    -- upvalues: u2 (ref), u17 (ref)
    local Parent = u2.Parent;
    local PopupStack = Parent:FindFirstChild("PopupStack");
    local v41;

    if PopupStack and PopupStack:IsA("GuiObject") then
        v41 = PopupStack.AbsolutePosition.Y + PopupStack.AbsoluteSize.Y - Parent.AbsolutePosition.Y;
    else
        v41 = Parent.AbsoluteSize.Y * 0.5 + u17 * 140;
    end;

    return Parent.AbsoluteSize.X, v41;
end;

local function seatNow() -- Line: 123
    -- upvalues: u2 (ref), u3 (ref)
    local v42 = u3.AbsolutePosition - u2.Parent.AbsolutePosition;

    return v42.X, v42.Y + u3.AbsoluteSize.Y;
end;

local function seat() -- Line: 130
    -- upvalues: u3 (ref), u18 (ref), u17 (ref), u19 (ref), u21 (ref), u22 (ref), u16 (ref), u24 (ref), u23 (ref), ownSeat (copy)
    if not u3 then
        return;
    end;

    if u18 == "Card" or u18 == "Slim" then
        local v43 = math.floor(u17 * 236 + 0.5) + 0;
        local v44 = 24;

        if u18 ~= "Slim" then
            v44 = v44 + 149;
        end;

        if u19 then
            v44 = v44 + 26;
        end;

        local math_floor_ret = math.floor(v44 * u17 + 0.5);
        local v45 = u3.Size.X.Offset ~= v43 and true or u3.Size.Y.Offset ~= math_floor_ret;

        if v45 then
            local v46 = math_floor_ret - u3.Size.Y.Offset;
            u3.Size = UDim2.fromOffset(v43, math_floor_ret);

            if u21 then
                u3.Position = u3.Position - UDim2.fromOffset(0, v46);
            end;
        end;

        if not (u21 and (not v45 and u22)) then
            u21 = true;
            local v47, v48;

            if u16 then
                v47, v48 = pcall(u16.ShowBox, u3);
            else
                v47 = false;
                v48 = false;
            end;

            if v47 then
                v47 = v48 == true;
            end;

            u22 = v47;

            if u22 then
                u24 = v45;
                u23 = 0.1;

                return;
            end;

            local v49, v50 = ownSeat();
            u3.Visible = true;
            u3.Position = UDim2.fromOffset(math.floor(v49 - v43 + 0.5), (math.floor(v50 - math_floor_ret + 0.5)));
            u23 = 1;
        end;
    elseif u21 then
        u21 = false;
        local v51, v52;

        if u16 and u22 then
            v51, v52 = pcall(u16.HideBox, u3);
        else
            v51 = false;
            v52 = false;
        end;

        if not v51 or v52 ~= true then
            u3.Visible = false;
        end;

        u22 = false;
    end;
end;

local function showTitle() -- Line: 174
    -- upvalues: u5 (ref), u18 (ref), u20 (ref)
    u5.Text = u18 == "Slim" and "Tutorial" or "Tutorial: " .. u20;
end;

function v1.Init(p53, p54, p55, u56) -- Line: 181
    -- upvalues: u17 (ref), u16 (ref), u3 (ref), u19 (ref), u2 (ref), Color3_fromRGB_ret (copy), u4 (ref), u7 (ref), Color3_fromRGB_ret3 (copy), u8 (ref), Color3_fromRGB_ret2 (copy), u9 (ref), u33 (copy), u10 (ref), Color3_fromRGB_ret8 (copy), u11 (ref), Color3_fromRGB_ret9 (copy), u12 (ref), Color3_fromRGB_ret7 (copy), u13 (ref), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), u5 (ref), u6 (ref), u14 (ref), u15 (ref), u29 (ref)
    u17 = p55 or 1;
    local success, result = pcall(function() -- Line: 185
        return require(game.ReplicatedStorage.Gui.PopupStack);
    end);
    u16 = success and result and result or nil;
    local v57 = {
        Name = "GuidedTutorialPlace",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Active = false,
        Visible = false
    };
    local UDim2_fromOffset = UDim2.fromOffset;
    local v58 = math.floor(u17 * 236 + 0.5) + 0;
    local v59 = 24 + 149;

    if u19 then
        v59 = v59 + 26;
    end;

    v57.Size = UDim2_fromOffset(v58, (math.floor(v59 * u17 + 0.5)));
    local Frame = Instance.new("Frame");

    for i, v in pairs(v57) do
        Frame[i] = v;
    end;

    Frame.Parent = p53;
    u3 = Frame;
    local v60 = {
        Name = "GuidedTutorial",
        BorderSizePixel = 0,
        Active = true,
        ClipsDescendants = true,
        Visible = false
    };
    local v61 = 24 + 149;

    if u19 then
        v61 = v61 + 26;
    end;

    v60.Size = UDim2.fromOffset(236, v61);
    v60.BackgroundColor3 = Color3_fromRGB_ret;
    v60.ZIndex = p54;
    local Frame2 = Instance.new("Frame");

    for i, v in pairs(v60) do
        Frame2[i] = v;
    end;

    Frame2.Parent = p53;
    u2 = Frame2;
    local v62 = {
        Scale = u17
    };
    local UIScale = Instance.new("UIScale");

    for i, v in pairs(v62) do
        UIScale[i] = v;
    end;

    UIScale.Parent = u2;
    u4 = UIScale;
    local v63 = {
        Name = "OpenButton",
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        Size = UDim2.fromScale(1, 1)
    };
    local TextButton = Instance.new("TextButton");

    for i, v in pairs(v63) do
        TextButton[i] = v;
    end;

    TextButton.Parent = u2;
    TextButton.MouseButton1Click:Connect(function() -- Line: 219
        -- upvalues: u56 (copy)
        if u56.Open then
            u56.Open();
        end;
    end);
    local v64 = {
        Name = "Image",
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, 24),
        Size = UDim2.new(1, 0, 0, 103),
        BackgroundColor3 = Color3_fromRGB_ret3
    };
    local ImageLabel = Instance.new("ImageLabel");

    for i, v in pairs(v64) do
        ImageLabel[i] = v;
    end;

    ImageLabel.Parent = u2;
    u7 = ImageLabel;
    local v65 = {
        Name = "TextBox",
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, 127),
        Size = UDim2.new(1, 0, 0, 46),
        BackgroundColor3 = Color3_fromRGB_ret2
    };
    local Frame3 = Instance.new("Frame");

    for i, v in pairs(v65) do
        Frame3[i] = v;
    end;

    Frame3.Parent = u2;
    u8 = Frame3;
    local v66 = {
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

    for i, v in pairs(v66) do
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
    u33[UITextSizeConstraint] = {
        Max = 14,
        Min = 8
    };
    local v67 = {
        Name = "Goal",
        BorderSizePixel = 0,
        ZIndex = 3,
        Position = UDim2.fromOffset(0, 173),
        Size = UDim2.new(1, 0, 0, 26),
        BackgroundColor3 = Color3_fromRGB_ret
    };
    local Frame4 = Instance.new("Frame");

    for i, v in pairs(v67) do
        Frame4[i] = v;
    end;

    Frame4.Parent = u2;
    u10 = Frame4;
    local v68 = {
        Name = "Bar",
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(4, 4),
        Size = UDim2.new(1, -8, 1, -8),
        BackgroundColor3 = Color3_fromRGB_ret8
    };
    local Frame5 = Instance.new("Frame");

    for i, v in pairs(v68) do
        Frame5[i] = v;
    end;

    Frame5.Parent = u10;
    local v69 = {
        CornerRadius = UDim.new(0, 4)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in pairs(v69) do
        UICorner[i] = v;
    end;

    UICorner.Parent = Frame5;
    local v70 = {
        Name = "FillBar",
        BorderSizePixel = 0,
        Visible = false,
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = Color3_fromRGB_ret9
    };
    local Frame6 = Instance.new("Frame");

    for i, v in pairs(v70) do
        Frame6[i] = v;
    end;

    Frame6.Parent = Frame5;
    u11 = Frame6;
    local v71 = {
        CornerRadius = UDim.new(0, 4)
    };
    local UICorner2 = Instance.new("UICorner");

    for i, v in pairs(v71) do
        UICorner2[i] = v;
    end;

    UICorner2.Parent = u11;
    local v72 = {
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

    for i, v in pairs(v72) do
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
    u33[UITextSizeConstraint2] = {
        Max = 14,
        Min = 8
    };
    local v73 = {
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

    for i, v in pairs(v73) do
        TextLabel3[i] = v;
    end;

    TextLabel3.Parent = Frame5;
    u13 = TextLabel3;
    local v74 = {
        Name = "TitleBar",
        BorderSizePixel = 0,
        ZIndex = 4,
        Size = UDim2.new(1, 0, 0, 24),
        BackgroundColor3 = Color3_fromRGB_ret2
    };
    local Frame7 = Instance.new("Frame");

    for i, v in pairs(v74) do
        Frame7[i] = v;
    end;

    Frame7.Parent = u2;
    local v75 = {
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

    for i, v in pairs(v75) do
        TextButton2[i] = v;
    end;

    TextButton2.Parent = Frame7;
    TextButton2.MouseButton1Click:Connect(function() -- Line: 330
        -- upvalues: u56 (copy)
        if u56.Close then
            u56.Close();
        end;
    end);
    local v76 = {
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

    for i, v in pairs(v76) do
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
    u33[UITextSizeConstraint3] = {
        Max = 15,
        Min = 8
    };
    local v77 = {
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

    for i, v in pairs(v77) do
        TextLabel5[i] = v;
    end;

    TextLabel5.Parent = Frame7;
    u6 = TextLabel5;

    local function arrowButton(p78, p79, u80, u81) -- Line: 358
        -- upvalues: Frame7 (copy)
        local v82 = {
            BackgroundTransparency = 1,
            Text = "",
            ZIndex = 2,
            Name = p78,
            Position = u80 > 0 and UDim2.new(1, -18, 0, 0) or UDim2.new(1, -66, 0, 0),
            Size = UDim2.new(0, 18, 1, 0)
        };
        local TextButton3 = Instance.new("TextButton");

        for i, v in pairs(v82) do
            TextButton3[i] = v;
        end;

        TextButton3.Parent = Frame7;
        local v83 = {
            Name = "ImageLabel",
            BackgroundTransparency = 1,
            ImageTransparency = 0.8,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(14, 14),
            Image = p79
        };
        local ImageLabel2 = Instance.new("ImageLabel");

        for i, v in pairs(v83) do
            ImageLabel2[i] = v;
        end;

        ImageLabel2.Parent = TextButton3;
        TextButton3.MouseButton1Click:Connect(function() -- Line: 376
            -- upvalues: ImageLabel2 (copy), u80 (copy), u81 (copy)
            if ImageLabel2.ImageTransparency < 0.8 then
                ImageLabel2.Position = UDim2.fromScale(0.5 + u80 * 0.4, 0.5);
                ImageLabel2:TweenPosition(UDim2.fromScale(0.5, 0.5), "Out", "Quad", 0.25, true);
            end;

            if u81 then
                u81();
            end;
        end);

        return ImageLabel2;
    end;

    u14 = arrowButton("BackButton", "rbxassetid://1520189641", -1, u56.Back);
    u15 = arrowButton("ForwardButton", "rbxassetid://1520173766", 1, u56.Forward);
    local v84 = 24 + 149;

    if u19 then
        v84 = v84 + 26;
    end;

    u29 = v84;
end;

function v1.SetPage(p85, p86, p87) -- Line: 396
    -- upvalues: u2 (ref), u20 (ref), u5 (ref), u18 (ref), u9 (ref), u7 (ref), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), u6 (ref), u14 (ref), u15 (ref)
    if not u2 then
        return;
    end;

    u20 = p85.Title or "";
    u5.Text = u18 == "Slim" and "Tutorial" or "Tutorial: " .. u20;
    u9.Text = p85.Text or "";

    if p85.Image then
        u7.Image = p85.Image;
        u7.ScaleType = p85.Fit and Enum.ScaleType.Fit or Enum.ScaleType.Stretch;
        u7.BackgroundColor3 = p85.Fit and Color3_fromRGB_ret4 or Color3_fromRGB_ret3;
    end;

    u6.Text = p87 > 1 and (p86 .. "/" .. p87 or "") or "";
    u14.ImageTransparency = p86 > 1 and 0.05 or 0.8;
    u15.ImageTransparency = p86 < p87 and 0.05 or 0.8;
end;

function v1.SetForwardLit(p88) -- Line: 413
    -- upvalues: u2 (ref), u15 (ref)
    if not u2 then
        return;
    end;

    u15.ImageTransparency = p88 and 0.05 or 0.8;
end;

function v1.SetGoal(p89, p90, p91, p92) -- Line: 422
    -- upvalues: u2 (ref), u19 (ref), u10 (ref), seat (copy), u12 (ref), u13 (ref), u31 (ref), u32 (ref)
    if not u2 then
        return;
    end;

    local v93 = u19;
    u19 = p89 ~= nil;

    if v93 ~= u19 then
        u10.Visible = u19;
        seat();
    end;

    if not u19 then
        return;
    end;

    u12.Text = p89;
    u13.Text = p90 or "";
    u13.Visible = p90 ~= nil;
    u12.Size = p90 ~= nil and UDim2.new(1, -84, 1, -2) or UDim2.new(1, -12, 1, -2);

    if not p92 then
        u31 = math.clamp(p91 or 0, 0, 1);

        return;
    end;

    if u31 < 1 or u32 <= 0 then
        u32 = 1;
    end;

    u31 = 1;
end;

function v1.SetPlace(p94) -- Line: 447
    -- upvalues: u2 (ref), u18 (ref), u5 (ref), u20 (ref), seat (copy)
    if not u2 then
        return;
    end;

    if p94 ~= u18 then
        u18 = p94;
        u5.Text = u18 == "Slim" and "Tutorial" or "Tutorial: " .. u20;
        seat();
    end;
end;

function v1.Home(p95) -- Line: 459
    -- upvalues: u2 (ref), u18 (ref), u17 (ref), u19 (ref), u21 (ref), u3 (ref), ownSeat (copy)
    if not u2 then
        return 0, 0, 0, 0;
    end;

    local v96 = u17 * 236;
    local v97 = 24;

    if (p95 or (u18 == "Slim" and "Slim" or "Card")) ~= "Slim" then
        v97 = v97 + 149;
    end;

    if u19 then
        v97 = v97 + 26;
    end;

    local v98 = v97 * u17;
    local v99, v100;

    if u21 then
        local v101 = u3.AbsolutePosition - u2.Parent.AbsolutePosition;
        v99 = v101.X;
        v100 = v101.Y + u3.AbsoluteSize.Y;
    else
        local v102;
        v102, v100 = ownSeat();
        v99 = v102 - v96 - 0;
    end;

    return v99, v100 - v98, v96, v98;
end;

function v1.Rect() -- Line: 476
    -- upvalues: u2 (ref), u25 (ref), u26 (ref), u29 (ref), u27 (ref)
    if u2 and (u2.Visible and u25) then
        return u25, u26 - u29 * u27, 236 * u27, u29 * u27;
    end;

    return nil;
end;

function v1.Showing() -- Line: 482
    -- upvalues: u2 (ref)
    local v103;

    if u2 == nil then
        v103 = false;
    else
        v103 = u2.Visible;
    end;

    return v103;
end;

function v1.Step(p104) -- Line: 487
    -- upvalues: u2 (ref), u21 (ref), u23 (ref), u22 (ref), u24 (ref), u16 (ref), u3 (ref), seat (copy), u28 (ref), u18 (ref), u19 (ref), u29 (ref), u17 (ref), u27 (ref), u26 (ref), ownSeat (copy), u25 (ref), u4 (ref), u34 (ref), u33 (copy), u10 (ref), u7 (ref), u8 (ref), u30 (ref), u31 (ref), u11 (ref), u32 (ref), Color3_fromRGB_ret9 (copy)
    if not u2 then
        return;
    end;

    local AbsoluteSize = u2.Parent.AbsoluteSize;

    if u21 then
        u23 = u23 - p104;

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

    local v105 = u18 == "Slim" and 0 or ((u18 == "Card" or u18 == "Big") and 1 or u28);
    u28 = u28 + (v105 - u28) * (1 - math.exp(-14 * p104));

    if math.abs(v105 - u28) < 0.004 then
        u28 = v105;
    end;

    local v106 = u28 * 149 + 24 + (u19 and 26 or 0);
    u29 = v106;
    local v107 = u17 * (u18 == "Big" and 1.9 or 1);
    local v108, v109;

    if u18 == "Big" then
        local v110 = 24 + 149;

        if u19 then
            v110 = v110 + 26;
        end;

        local v111 = v110 * v107;
        v108 = (AbsoluteSize.X - 236 * v107) / 2;
        v109 = math.max(4, AbsoluteSize.Y * 0.47 - v111 / 2) + v111;
    elseif u18 == "Hidden" then
        v107 = u27 or v107;
        v108 = AbsoluteSize.X + 20;
        v109 = u26 or select(2, ownSeat());
    else
        local v112 = u3.AbsolutePosition - u2.Parent.AbsolutePosition;
        v108 = v112.X;
        v109 = v112.Y + u3.AbsoluteSize.Y;
    end;

    if not u2.Visible then
        if u18 == "Hidden" then
            return;
        end;

        u2.Visible = true;
        u27 = v107;

        if u18 == "Big" then
            u25 = v108;
            u26 = v109;
        else
            u25 = AbsoluteSize.X + 20;
            u26 = v109;
        end;
    end;

    local v113 = 1 - math.exp(-12 * p104);
    u25 = u25 + (v108 - u25) * v113;
    u26 = u26 + (v109 - u26) * v113;
    u27 = u27 + (v107 - u27) * v113;

    if u18 == "Hidden" and u25 >= AbsoluteSize.X then
        u2.Visible = false;
        u25 = nil;
        u26 = nil;
        u27 = nil;

        return;
    end;

    u4.Scale = u27;
    local math_max_ret = math.max(1, u27 / u17);

    if math.abs(math_max_ret - u34) > 0.02 then
        local v114 = u34 < math_max_ret;
        u34 = math_max_ret;

        for i, v in pairs(u33) do
            local math_floor_ret = math.floor(v.Max * math_max_ret + 0.5);
            local math_max_ret2 = math.max(1, math_floor_ret);
            local math_floor_ret2 = math.floor(v.Min * math_max_ret + 0.5);
            local math_min_ret = math.min(math_max_ret2, math_floor_ret2);
            local math_max_ret3 = math.max(1, math_min_ret);

            if v114 then
                i.MaxTextSize = math_max_ret2;
                i.MinTextSize = math_max_ret3;
            else
                i.MinTextSize = math_max_ret3;
                i.MaxTextSize = math_max_ret2;
            end;
        end;
    end;

    u2.Size = UDim2.fromOffset(236, (math.floor(v106 + 0.5)));
    u2.Position = UDim2.fromOffset(math.floor(u25 + 0.5), (math.floor(u26 - v106 * u27 + 0.5)));
    u10.Position = UDim2.fromOffset(0, math.floor(v106 + 0.5) - 26);
    u7.Visible = u28 > 0.02;
    u8.Visible = u28 > 0.02;
    u30 = u30 + (u31 - u30) * (1 - math.exp(-8 * p104));

    if math.abs(u31 - u30) < 0.003 then
        u30 = u31;
    end;

    u11.Visible = u30 > 0.004;
    u11.Size = UDim2.fromScale(u30, 1);

    if u32 <= 0 then
        u11.BackgroundColor3 = Color3_fromRGB_ret9;

        return;
    end;

    u32 = math.max(0, u32 - p104 / 0.6);
    u11.BackgroundColor3 = Color3_fromRGB_ret9:Lerp(Color3.new(1, 1, 1), u32);
end;

return v1;