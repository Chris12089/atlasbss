-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local TextService = game:GetService("TextService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local ShopBonus = require(ReplicatedStorage.ShopBonus);
local v1 = {};
local Back = Enum.EasingStyle.Back;
local Quad = Enum.EasingStyle.Quad;
local SourceSansBold = Enum.Font.SourceSansBold;
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(0, 0, 0);
local Color3_fromRGB_ret3 = Color3.fromRGB(71, 214, 98);
local Color3_fromRGB_ret4 = Color3.fromRGB(227, 248, 231);
local Color3_fromRGB_ret5 = Color3.fromRGB(66, 19, 19);
local Color3_fromRGB_ret6 = Color3.fromRGB(110, 255, 96);
local Color3_fromRGB_ret7 = Color3.fromRGB(101, 162, 89);
local Color3_fromRGB_ret8 = Color3.fromRGB(72, 82, 88);
local Color3_fromRGB_ret9 = Color3.fromRGB(128, 138, 142);
local Color3_fromRGB_ret10 = Color3.fromRGB(247, 255, 249);
local UDim2_new_ret = UDim2.new(0.4, 0, 0.4, 0);
local UDim2_new_ret2 = UDim2.new(0.9, 0, 0.15, 0);
local Vector2_new_ret = Vector2.new(0.45, 0.45);
local LocalPlayer = Players.LocalPlayer;
local u2 = false;
local u3 = false;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = nil;
local u10 = nil;
local u11 = 1;
local u12 = 0.9;
local u13 = Color3_fromRGB_ret3;
local u14 = "";
local u15 = "";
local u16 = nil;
local u17 = nil;
local u18 = nil;
local u19 = nil;
local NumberValue = Instance.new("NumberValue");
local u20 = nil;
local u21 = 0;
local u22 = 0;
local u23 = false;
local u24 = 0;
local u25 = 0;
local u26 = false;
local u27 = {};
local u28 = false;
local u29 = nil;
local u30 = nil;
local u31 = nil;
local u32 = false;
local u33 = -100;
local u34 = 0;
local u35 = 0;
local u36 = nil;
local u37 = nil;
local u38 = false;

local function px(p39) -- Line: 207
    -- upvalues: u11 (ref)
    return math.floor(p39 * u11 + 0.5);
end;

local function new(p40, p41, p42) -- Line: 211
    local Instance_new_ret = Instance.new(p40);

    for i, v in pairs(p41) do
        Instance_new_ret[i] = v;
    end;

    Instance_new_ret.Parent = p42;

    return Instance_new_ret;
end;

local function corner(p43, p44) -- Line: 220
    local v45 = {
        CornerRadius = UDim.new(0, p44)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in pairs(v45) do
        UICorner[i] = v;
    end;

    UICorner.Parent = p43;

    return UICorner;
end;

local function stroke(p46, p47, p48, p49) -- Line: 224
    -- upvalues: u12 (ref)
    local v50 = {
        Thickness = p47 * u12,
        Color = p48
    };
    local UIStroke = Instance.new("UIStroke");

    for i, v in pairs(v50) do
        UIStroke[i] = v;
    end;

    UIStroke.Parent = p46;

    if p49 then
        for i, v in pairs(p49) do
            UIStroke[i] = v;
        end;
    end;

    return UIStroke;
end;

local function text(p51) -- Line: 235
    -- upvalues: u9 (ref)
    if u9 then
        local success, result = pcall(u9, p51);

        if success and type(result) == "string" then
            return result;
        end;
    end;

    return p51;
end;

local function menuEdge() -- Line: 243
    -- upvalues: u6 (ref)
    return u6.AbsolutePosition.X + u6.AbsoluteSize.X;
end;

local function pretending() -- Line: 251
    -- upvalues: RunService (copy), LocalPlayer (copy)
    if not RunService:IsStudio() then
        return nil;
    end;

    local Attribute = LocalPlayer:GetAttribute("ShopBonusPretend");

    if Attribute == nil then
        return nil;
    end;

    return tostring(Attribute);
end;

local function readState() -- Line: 259
    -- upvalues: RunService (copy), LocalPlayer (copy), u32 (ref), ShopBonus (copy), u8 (ref)
    local v52;

    if RunService:IsStudio() then
        local Attribute = LocalPlayer:GetAttribute("ShopBonusPretend");

        if Attribute == nil then
            v52 = nil;
        else
            v52 = tostring(Attribute);
        end;
    else
        v52 = nil;
    end;

    if not v52 then
        local v53 = u8 and u8:Get();

        return ShopBonus.Count(v53), ShopBonus.IsClaimed(v53), ShopBonus.IsOver();
    end;

    if v52 == "claimed" or u32 then
        return #ShopBonus.PACKS, true, false;
    end;

    if v52 == "over" then
        return 0, false, true;
    end;

    local v54 = tonumber(v52) or 0;
    local math_floor_ret = math.floor(v54);

    return math.clamp(math_floor_ret, 0, #ShopBonus.PACKS), false, false;
end;

local function packsOnShow() -- Line: 271
    -- upvalues: u27 (copy), u6 (ref), u29 (ref), ShopBonus (copy)
    table.clear(u27);
    local Content = u6:FindFirstChild("Content");

    if Content then
        Content = Content:FindFirstChild("ShopList");
    end;

    if not Content then
        return false;
    end;

    u29 = Content:FindFirstAncestorWhichIsA("ScrollingFrame") or u6;

    for _, child in ipairs(Content:GetChildren()) do
        if child:IsA("GuiObject") then
            local Name = child.Name;
            local v55 = child;
            local v56 = false;

            for _, v in ipairs(ShopBonus.PACKS) do
                for _, v2 in ipairs(v) do
                    if Name:sub(1, #v2) == v2 then
                        v56 = true;
                    end;
                end;
            end;

            if v56 then
                table.insert(u27, v55);
            end;
        end;
    end;

    return #u27 > 0;
end;

local function packsInView() -- Line: 300
    -- upvalues: u29 (ref), u11 (ref), u27 (copy), u25 (ref)
    if not (u29 and u29.Parent) then
        return false;
    end;

    local Y = u29.AbsolutePosition.Y;
    local v57 = Y + u29.AbsoluteSize.Y;
    local math_floor_ret = math.floor(40 * u11 + 0.5);

    for _, v in ipairs(u27) do
        if v.Parent == nil then
            u25 = 0;
        elseif v.Visible then
            local Y2 = v.AbsolutePosition.Y;

            if math.min(Y2 + v.AbsoluteSize.Y, v57) - math.max(Y2, Y) >= math.min(math_floor_ret, v.AbsoluteSize.Y) then
                return true;
            end;
        end;
    end;

    return false;
end;

local function makeBox(p58, p59) -- Line: 326
    -- upvalues: u12 (ref), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), u13 (ref), stroke (copy)
    local v60 = {
        Name = "Card",
        BackgroundTransparency = 1,
        ZIndex = 5,
        Size = UDim2.fromOffset(160, 200)
    };
    local Frame = Instance.new("Frame");

    for i, v in pairs(v60) do
        Frame[i] = v;
    end;

    Frame.Parent = nil;
    local v61 = {
        Scale = u12
    };
    local UIScale = Instance.new("UIScale");

    for i, v in pairs(v61) do
        UIScale[i] = v;
    end;

    UIScale.Parent = Frame;
    local v62 = {
        Name = "Shade",
        BackgroundTransparency = 0.75,
        BorderSizePixel = 0,
        ZIndex = 1,
        BackgroundColor3 = Color3_fromRGB_ret2,
        Position = UDim2.fromOffset(3, 4),
        Size = UDim2.fromScale(1, 1)
    };
    local Frame2 = Instance.new("Frame");

    for i, v in pairs(v62) do
        Frame2[i] = v;
    end;

    Frame2.Parent = Frame;
    local v63 = {
        CornerRadius = UDim.new(0, 6)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in pairs(v63) do
        UICorner[i] = v;
    end;

    UICorner.Parent = Frame2;
    local v64 = {
        Name = "Body",
        BorderSizePixel = 0,
        ZIndex = 2,
        BackgroundColor3 = Color3_fromRGB_ret,
        Size = UDim2.fromScale(1, 1)
    };
    local Frame3 = Instance.new("Frame");

    for i, v in pairs(v64) do
        Frame3[i] = v;
    end;

    Frame3.Parent = Frame;
    local v65 = {
        CornerRadius = UDim.new(0, 6)
    };
    local UICorner2 = Instance.new("UICorner");

    for i, v in pairs(v65) do
        UICorner2[i] = v;
    end;

    UICorner2.Parent = Frame3;
    local v66 = {
        Rotation = 90,
        Color = ColorSequence.new(u13, u13:Lerp(Color3_fromRGB_ret, 0.4))
    };
    local UIGradient = Instance.new("UIGradient");

    for i, v in pairs(v66) do
        UIGradient[i] = v;
    end;

    UIGradient.Parent = Frame3;
    local v67 = {
        Name = "Wash",
        BackgroundTransparency = 0.8,
        BorderSizePixel = 0,
        ZIndex = 1,
        BackgroundColor3 = Color3_fromRGB_ret,
        Size = UDim2.fromScale(1, 1)
    };
    local Frame4 = Instance.new("Frame");

    for i, v in pairs(v67) do
        Frame4[i] = v;
    end;

    Frame4.Parent = Frame3;
    local v68 = {
        CornerRadius = UDim.new(0, 6)
    };
    local UICorner3 = Instance.new("UICorner");

    for i, v in pairs(v68) do
        UICorner3[i] = v;
    end;

    UICorner3.Parent = Frame4;
    local v69 = {
        Name = "Trim",
        BackgroundTransparency = 1,
        ZIndex = 1,
        Position = UDim2.fromOffset(3, 3),
        Size = UDim2.new(1, -6, 1, -6)
    };
    local Frame5 = Instance.new("Frame");

    for i, v in pairs(v69) do
        Frame5[i] = v;
    end;

    Frame5.Parent = Frame3;
    local v70 = {
        CornerRadius = UDim.new(0, 3)
    };
    local UICorner4 = Instance.new("UICorner");

    for i, v in pairs(v70) do
        UICorner4[i] = v;
    end;

    UICorner4.Parent = Frame5;
    local u71 = stroke(Frame5, 3.6, u13:Lerp(Color3_fromRGB_ret2, 0.6), {
        Transparency = 0.5,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    });
    u71.Name = "Rim";
    pcall(function() -- Line: 385
        -- upvalues: u71 (copy)
        u71.BorderStrokePosition = Enum.BorderStrokePosition.Inner;
    end);

    return Frame, Frame3;
end;

local function makeTitle(p72) -- Line: 394
    -- upvalues: ShopBonus (copy), u9 (ref), Color3_fromRGB_ret4 (copy), stroke (copy), u13 (ref), Color3_fromRGB_ret2 (copy)
    local v73 = {
        Name = "Title",
        BackgroundTransparency = 1,
        TextScaled = true,
        AutoLocalize = false,
        ZIndex = 5,
        Position = UDim2.fromOffset(29, 8),
        Size = UDim2.fromOffset(122, 26),
        Font = Enum.Font.Highway
    };
    local SKIN = ShopBonus.SKIN;

    if u9 then
        local success, result = pcall(u9, SKIN);

        if success and type(result) == "string" then
            SKIN = result;
        end;
    end;

    v73.Text = SKIN;
    v73.TextColor3 = Color3_fromRGB_ret4;
    local TextLabel = Instance.new("TextLabel");

    for i, v in pairs(v73) do
        TextLabel[i] = v;
    end;

    TextLabel.Parent = p72;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");

    for i, v in pairs({
        MaxTextSize = 24,
        MinTextSize = 10
    }) do
        UITextSizeConstraint[i] = v;
    end;

    UITextSizeConstraint.Parent = TextLabel;
    stroke(TextLabel, 2.5, u13:Lerp(Color3_fromRGB_ret2, 0.6));

    return TextLabel;
end;

local function makeLinePlain(p74, p75) -- Line: 414
    -- upvalues: SourceSansBold (copy), Color3_fromRGB_ret5 (copy), stroke (copy), u13 (ref), Color3_fromRGB_ret (copy)
    local v76 = {
        Name = "Line",
        BackgroundTransparency = 1,
        TextSize = 14,
        TextWrapped = true,
        AutoLocalize = false,
        ZIndex = 5,
        Position = UDim2.fromOffset(32, 109),
        Size = UDim2.fromOffset(116, 46),
        Font = SourceSansBold,
        Text = p75,
        TextColor3 = Color3_fromRGB_ret5,
        TextYAlignment = Enum.TextYAlignment.Top
    };
    local TextLabel = Instance.new("TextLabel");

    for i, v in pairs(v76) do
        TextLabel[i] = v;
    end;

    TextLabel.Parent = p74;
    stroke(TextLabel, 1.5, u13:Lerp(Color3_fromRGB_ret, 0.75));

    return TextLabel;
end;

local function makeLine(p77) -- Line: 435
    -- upvalues: u9 (ref), u37 (ref), makeLinePlain (copy), TextService (copy), SourceSansBold (copy), u13 (ref), Color3_fromRGB_ret (copy), Color3_fromRGB_ret5 (copy), u12 (ref)
    local v78;

    if u9 then
        local success, result = pcall(u9, "Receive all 4 Special Offers to claim a");
        v78 = (not success or type(result) ~= "string") and "Receive all 4 Special Offers to claim a" or result;
    else
        v78 = "Receive all 4 Special Offers to claim a";
    end;

    local v79;

    if u9 then
        local success, result = pcall(u9, "Hive Skin");
        v79 = (not success or type(result) ~= "string") and "Hive Skin" or result;
    else
        v79 = "Hive Skin";
    end;

    local v80 = nil;

    if u37 then
        local success, result = pcall(u37.New);

        if success then
            v80 = result or v80;
        end;
    end;

    if not v80 then
        local v81;

        if u9 then
            local success, result = pcall(u9, "Limited");
            v81 = (not success or type(result) ~= "string") and "Limited" or result;
        else
            v81 = "Limited";
        end;

        return makeLinePlain(p77, v78 .. " " .. v81 .. " " .. v79);
    end;

    local Vector2_new_ret2 = Vector2.new(10000, 10000);

    local function width(p82) -- Line: 456
        -- upvalues: TextService (ref), SourceSansBold (ref), Vector2_new_ret2 (copy)
        return TextService:GetTextSize(p82, 14, SourceSansBold, Vector2_new_ret2).X;
    end;

    local u83 = TextService:GetTextSize("a a", 14, SourceSansBold, Vector2_new_ret2).X - TextService:GetTextSize("aa", 14, SourceSansBold, Vector2_new_ret2).X;
    local v84 = TextService:GetTextSize("A\nA", 14, SourceSansBold, Vector2_new_ret2).Y - TextService:GetTextSize("A", 14, SourceSansBold, Vector2_new_ret2).Y;
    local Offset = v80.Size.X.Offset;
    local Frame = v80:FindFirstChild("Frame");
    local v85 = Frame and Frame.Size.Y.Offset or v80.Size.Y.Offset;
    local u86 = { {
            Width = 0
        } };

    local function add(p87, p88) -- Line: 468
        -- upvalues: Offset (copy), TextService (ref), SourceSansBold (ref), Vector2_new_ret2 (copy), u86 (copy), u83 (copy)
        local v89 = p88 and Offset or TextService:GetTextSize(p87, 14, SourceSansBold, Vector2_new_ret2).X;
        local v90 = u86[#u86];
        local v91 = v90[#v90];
        local v92;

        if v91 then
            v92 = (p88 or v91.Tag) and 4 or u83;

            if v90.Width + v92 + v89 > 116 then
                v90 = {
                    Width = 0
                };
                table.insert(u86, v90);
                v91 = nil;
                v92 = 0;
            end;
        else
            v92 = 0;
        end;

        if not v91 or (p88 or v91.Tag) then
            table.insert(v90, {
                Words = p87,
                Tag = p88,
                Width = v89,
                Gap = v92
            });
            v90.Width = v90.Width + v92 + v89;

            return;
        end;

        v90.Width = v90.Width - v91.Width;
        v91.Words = v91.Words .. " " .. p87;
        v91.Width = TextService:GetTextSize(v91.Words, 14, SourceSansBold, Vector2_new_ret2).X;
        v90.Width = v90.Width + v91.Width;
    end;

    for i in v78:gmatch("%S+") do
        add(i, false);
    end;

    add(nil, true);

    for i in v79:gmatch("%S+") do
        add(i, false);
    end;

    local v93 = {
        Name = "Line",
        BackgroundTransparency = 1,
        ZIndex = 5,
        Position = UDim2.fromOffset(32, 109),
        Size = UDim2.fromOffset(116, 46)
    };
    local Frame2 = Instance.new("Frame");

    for i, v in pairs(v93) do
        Frame2[i] = v;
    end;

    Frame2.Parent = p77;
    local v94 = u13:Lerp(Color3_fromRGB_ret, 0.75);

    for i, v in ipairs(u86) do
        local v95 = (116 - v.Width) / 2;
        local v96 = (i - 1) * v84;

        for _, v2 in ipairs(v) do
            local v97 = v95 + v2.Gap;
            local v98;

            if v2.Tag then
                v80.Position = UDim2.fromOffset(math.floor(v97 + 0.5), (math.floor(v96 + (v84 - v85) / 2 + 0.5)));
                v80.ZIndex = 5;
                v80.Parent = Frame2;
                v98 = v2;
            else
                local v99 = {
                    Name = "Words",
                    BackgroundTransparency = 1,
                    TextSize = 14,
                    TextWrapped = false,
                    AutoLocalize = false,
                    ZIndex = 5,
                    Position = UDim2.fromOffset(v97 - 2, v96),
                    Size = UDim2.fromOffset(v2.Width + 4, v84),
                    Font = SourceSansBold,
                    Text = v2.Words,
                    TextColor3 = Color3_fromRGB_ret5
                };
                local TextLabel = Instance.new("TextLabel");
                v98 = v2;

                for i2, v3 in pairs(v99) do
                    TextLabel[i2] = v3;
                end;

                TextLabel.Parent = Frame2;
                local v100 = {
                    Thickness = 1.5 * u12,
                    Color = v94
                };
                local UIStroke = Instance.new("UIStroke");

                for i2, v3 in pairs(v100) do
                    UIStroke[i2] = v3;
                end;

                UIStroke.Parent = TextLabel;
            end;

            v95 = v97 + v98.Width;
        end;
    end;

    return Frame2;
end;

local function pressClaim() -- Line: 546
    -- upvalues: u33 (ref), RunService (copy), LocalPlayer (copy), u32 (ref), u25 (ref), u10 (ref)
    local os_clock_ret = os.clock();

    if os_clock_ret - u33 < 3 then
        return;
    end;

    u33 = os_clock_ret;
    local v101;

    if RunService:IsStudio() then
        local Attribute = LocalPlayer:GetAttribute("ShopBonusPretend");

        if Attribute == nil then
            v101 = nil;
        else
            v101 = tostring(Attribute);
        end;
    else
        v101 = nil;
    end;

    if not v101 then
        if u10 then
            pcall(u10.ClientCall, "ShopBonusClaim");
        end;

        return;
    end;

    u32 = true;
    u25 = 0;
end;

local function makeWell(p102, p103) -- Line: 562
    -- upvalues: Color3_fromRGB_ret6 (copy), u13 (ref), Color3_fromRGB_ret2 (copy), stroke (copy), Color3_fromRGB_ret7 (copy), pressClaim (copy), Color3_fromRGB_ret (copy), u14 (ref), u15 (ref), TweenService (copy)
    local v104 = {
        Name = "Skin",
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ZIndex = 4,
        BackgroundColor3 = p103 and Color3_fromRGB_ret6 or u13:Lerp(Color3_fromRGB_ret2, 0.34),
        Position = UDim2.fromOffset(32, 36),
        Size = UDim2.fromOffset(116, 68)
    };
    local v105;

    if p103 then
        v104.AutoButtonColor = false;
        v104.Image = "";
        v105 = Instance.new("ImageButton");

        for i, v in pairs(v104) do
            v105[i] = v;
        end;

        v105.Parent = p102;
        stroke(v105, 2, Color3_fromRGB_ret7, {
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        });
        v105.MouseButton1Click:Connect(pressClaim);
    else
        v105 = Instance.new("Frame");

        for i, v in pairs(v104) do
            v105[i] = v;
        end;

        v105.Parent = p102;
    end;

    local v106 = {
        CornerRadius = UDim.new(0, 6)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in pairs(v106) do
        UICorner[i] = v;
    end;

    UICorner.Parent = v105;
    local v107 = {
        Rotation = 90,
        Color = ColorSequence.new(Color3.new(0.5, 0.5, 0.5), Color3_fromRGB_ret)
    };
    local UIGradient = Instance.new("UIGradient");

    for i, v in pairs(v107) do
        UIGradient[i] = v;
    end;

    UIGradient.Parent = v105;
    local v108 = {
        Name = "Icon",
        BackgroundTransparency = 1,
        ZIndex = 5,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(64, 64),
        Image = u14,
        ScaleType = Enum.ScaleType.Fit
    };
    local ImageLabel = Instance.new("ImageLabel");

    for i, v in pairs(v108) do
        ImageLabel[i] = v;
    end;

    ImageLabel.Parent = v105;

    if p103 then
        local v109 = {
            Name = "Alert",
            BackgroundTransparency = 1,
            ZIndex = 7,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(1, -5, 0, 5),
            Size = UDim2.fromOffset(0, 0),
            Image = u15
        };
        local ImageLabel2 = Instance.new("ImageLabel");

        for i, v in pairs(v109) do
            ImageLabel2[i] = v;
        end;

        ImageLabel2.Parent = v105;
        TweenService:Create(ImageLabel2, TweenInfo.new(0.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(28, 28)
        }):Play();
    end;

    return v105;
end;

local function makeCheckBox(p110, p111, p112) -- Line: 622
    -- upvalues: ShopBonus (copy), Color3_fromRGB_ret8 (copy), stroke (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret10 (copy)
    local v113 = {
        BorderSizePixel = 0,
        ZIndex = 5,
        Name = "Box" .. p111,
        BackgroundColor3 = Color3_fromRGB_ret8,
        Position = UDim2.fromOffset((116 - ((#ShopBonus.PACKS - 1) * 30 + 24)) / 2 + 32 + (p111 - 1) * 30, 160),
        Size = UDim2.fromOffset(24, 24)
    };
    local Frame = Instance.new("Frame");

    for i, v in pairs(v113) do
        Frame[i] = v;
    end;

    Frame.Parent = p110;
    local v114 = {
        CornerRadius = UDim.new(0, 4)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in pairs(v114) do
        UICorner[i] = v;
    end;

    UICorner.Parent = Frame;
    stroke(Frame, 2, Color3_fromRGB_ret9, {
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    });

    if p112 then
        local v115 = {
            Name = "Check",
            BackgroundTransparency = 1,
            Text = "✓",
            TextSize = 27,
            AutoLocalize = false,
            ZIndex = 6,
            Size = UDim2.fromScale(1, 1),
            Font = Enum.Font.SourceSansBold,
            TextColor3 = Color3_fromRGB_ret10
        };
        local TextLabel = Instance.new("TextLabel");

        for i, v in pairs(v115) do
            TextLabel[i] = v;
        end;

        TextLabel.Parent = Frame;
    end;

    return Frame;
end;

local function pose() -- Line: 654
    -- upvalues: u17 (ref), NumberValue (copy), u12 (ref), u11 (ref)
    if not u17 then
        return;
    end;

    local Value = NumberValue.Value;
    local v116 = -(u12 * 160 + math.floor(8 * u11 + 0.5));
    u17.Position = UDim2.fromOffset(v116 + (-math.floor(20 * u11 + 0.5) - v116) * Value, (math.floor(164 * u11 + 0.5)));
    u17.Rotation = 4 * Value;
end;

NumberValue.Changed:Connect(pose);

local function peekTo(p117, p118, p119) -- Line: 666
    -- upvalues: u20 (ref), TweenService (copy), NumberValue (copy)
    if u20 then
        u20:Cancel();
    end;

    u20 = TweenService:Create(NumberValue, TweenInfo.new(p118, p119, Enum.EasingDirection.Out), {
        Value = p117
    });
    u20:Play();
end;

local function drawCard(p120, p121) -- Line: 673
    -- upvalues: u16 (ref), u12 (ref), u11 (ref), u6 (ref), u5 (ref), u17 (ref), makeBox (copy), makeTitle (copy), u18 (ref), makeWell (copy), makeLine (copy), ShopBonus (copy), makeCheckBox (copy), u30 (ref), u31 (ref), u36 (ref), pose (copy)
    if not u16 then
        local v122 = {
            Name = "ShopBonusCard",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Visible = false,
            ZIndex = 1,
            Size = UDim2.fromOffset(math.ceil(u12 * 160) + math.floor(60 * u11 + 0.5), u6.AbsoluteSize.Y)
        };
        local CanvasGroup = Instance.new("CanvasGroup");

        for i, v in pairs(v122) do
            CanvasGroup[i] = v;
        end;

        CanvasGroup.Parent = u5;
        u16 = CanvasGroup;
    end;

    if u17 then
        u17:Destroy();
    end;

    local v123, v124 = makeBox(p120, p121);
    makeTitle(v124);
    u18 = makeWell(v124, p121);
    makeLine(v124);

    for i = 1, #ShopBonus.PACKS do
        makeCheckBox(v124, i, i <= p120);
        local _ = i;
    end;

    u17 = v123;
    u30 = p120;
    u31 = p121;

    if u36 then
        u36.Prepare(ShopBonus.HIVE_SKIN);
    end;

    pose();
    u17.Parent = u16;
end;

local function setTabAlert(p125) -- Line: 709
    -- upvalues: u19 (ref), Vector2_new_ret (copy), UDim2_new_ret2 (copy), u15 (ref), u7 (ref), UDim2_new_ret (copy)
    if p125 then
        if not (u19 and u19.Parent) then
            local v126 = {
                Name = "ShopBonusAlert",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AnchorPoint = Vector2_new_ret,
                Position = UDim2_new_ret2,
                Size = UDim2.new(0, 0, 0, 0),
                Image = u15
            };
            local ImageLabel = Instance.new("ImageLabel");

            for i, v in pairs(v126) do
                ImageLabel[i] = v;
            end;

            ImageLabel.Parent = u7;
            u19 = ImageLabel;
            u19:SetAttribute("On", false);
        end;

        if not u19:GetAttribute("On") then
            u19:SetAttribute("On", true);
            u19:TweenSize(UDim2_new_ret, "Out", "Elastic", 0.5, true);
        end;
    elseif u19 and (u19.Parent and u19:GetAttribute("On")) then
        u19:SetAttribute("On", false);
        u19:TweenSize(UDim2.new(0, 0, 0, 0), "Out", "Quad", 0.25, true);
    end;
end;

local function check() -- Line: 735
    -- upvalues: readState (copy), ShopBonus (copy), u28 (ref), packsOnShow (copy), u26 (ref), setTabAlert (copy), u17 (ref), u30 (ref), u31 (ref), drawCard (copy), RunService (copy), u3 (ref)
    local v127, v128, v129 = readState();
    local v130 = ShopBonus.ENABLED and true;
    local v131;

    if v130 then
        if #ShopBonus.PACKS <= v127 then
            v131 = not v128 and not v129;
        else
            v131 = false;
        end;
    else
        v131 = v130;
    end;

    u28 = packsOnShow();
    u26 = v130 and not (v128 or v129) and (v131 or u28);
    setTabAlert(v131);

    if u17 and (v127 ~= u30 or v131 ~= u31) and not v128 then
        drawCard(v127, v131);
    end;

    if v128 and not RunService:IsStudio() then
        u3 = true;
    end;

    return v127, v131;
end;

local function mouseOverSkin() -- Line: 761
    -- upvalues: u17 (ref), u18 (ref), u21 (ref), NumberValue (copy), UserInputService (copy), GuiService (copy)
    if not (u17 and (u18 and (u18.Parent and (u21 == 1 and NumberValue.Value > 0.9)))) then
        return false;
    end;

    if UserInputService:GetLastInputType() == Enum.UserInputType.Touch then
        return false;
    end;

    if not UserInputService.MouseEnabled then
        return false;
    end;

    local v132 = UserInputService:GetMouseLocation() - GuiService:GetGuiInset();
    local v133 = u18.AbsoluteSize / 2;
    local v134 = v132 - (u18.AbsolutePosition + v133);
    local math_rad_ret = math.rad(u18.AbsoluteRotation);
    local v135 = v134.X * math.cos(math_rad_ret) + v134.Y * math.sin(math_rad_ret);
    local v136 = -v134.X * math.sin(math_rad_ret) + v134.Y * math.cos(math_rad_ret);
    local v137;

    if math.abs(v135) <= v133.X then
        v137 = math.abs(v136) <= v133.Y;
    else
        v137 = false;
    end;

    return v137;
end;

local function pulse(p138) -- Line: 779
    -- upvalues: u35 (ref), u34 (ref), u18 (ref), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret (copy)
    if p138 - u35 < 0.03333333333333333 then
        return;
    end;

    u35 = p138;
    local v139 = (math.sin(u34 * 25 + 11.1) + 1) * 127.5;
    local v140 = (math.cos(u34 * 11.5213) + 1) * 127.5;
    local v141 = (math.sin(u34 * 6.1415) + 1) * 127.5;
    u18.BackgroundColor3 = Color3.fromRGB(v139, v140, v141):Lerp(Color3_fromRGB_ret6, 0.8):Lerp(Color3_fromRGB_ret, 0.1);
    u34 = u34 + 0.011111111111111112;
end;

local function step() -- Line: 792
    -- upvalues: u6 (ref), u22 (ref), u23 (ref), u24 (ref), u25 (ref), check (copy), packsInView (copy), u28 (ref), u26 (ref), u21 (ref), u17 (ref), drawCard (copy), peekTo (copy), Back (copy), Quad (copy), u16 (ref), NumberValue (copy), u31 (ref), u18 (ref), pulse (copy), u36 (ref), mouseOverSkin (copy), u38 (ref), ShopBonus (copy), u3 (ref), u4 (ref), u19 (ref)
    if not u6:IsDescendantOf(game) then
        return;
    end;

    local os_clock_ret = os.clock();
    local v142 = u6.AbsolutePosition.X + u6.AbsoluteSize.X;

    if u22 + 0.5 < v142 then
        if not u23 then
            u23 = true;
            u24 = os_clock_ret;
            u25 = 0;
        end;
    elseif v142 < u22 - 0.5 then
        u23 = false;
    end;

    u22 = v142;

    if (u23 and 0.25 or 1) <= os_clock_ret - u25 then
        u25 = os_clock_ret;
        check();
    end;

    local v143 = u23 and (u26 and ((packsInView() or not u28) and os_clock_ret - u24 >= 0.1)) and 1 or 0;

    if v143 ~= u21 then
        u21 = v143;

        if v143 == 1 then
            if not u17 then
                drawCard(check());
            end;

            peekTo(1, 0.4, Back);
        else
            peekTo(0, 0.12, Quad);
        end;
    end;

    if u16 then
        local v144 = u21 == 1 and true or NumberValue.Value > 0.001;
        u16.Visible = v144;

        if v144 then
            u16.Position = UDim2.fromOffset(v142, u6.AbsolutePosition.Y);

            if u31 and (u18 and u18.Parent) then
                pulse(os_clock_ret);
            end;
        end;
    end;

    if u36 then
        local v145 = mouseOverSkin();

        if v145 ~= u38 then
            u38 = v145;

            if v145 then
                u36.Show(ShopBonus.HIVE_SKIN, u18:FindFirstChild("Icon", true) or u18, "ShopBonusCard");
            else
                u36.Hide("ShopBonusCard");
            end;
        end;
    end;

    if u3 and (u21 == 0 and NumberValue.Value <= 0.001) then
        if u4 then
            u4:Disconnect();
            u4 = nil;
        end;

        if u16 then
            u16:Destroy();
            u16 = nil;
            u17 = nil;
        end;

        if u19 and (u19.Parent and u19:GetAttribute("On")) then
            u19:SetAttribute("On", false);
            u19:TweenSize(UDim2.new(0, 0, 0, 0), "Out", "Quad", 0.25, true);
        end;
    end;
end;

function v1.Init() -- Line: 869
    -- upvalues: u2 (ref), ShopBonus (copy), LocalPlayer (copy), u5 (ref), u6 (ref), u7 (ref), ReplicatedStorage (copy), u8 (ref), u9 (ref), u10 (ref), u11 (ref), u12 (ref), u13 (ref), u14 (ref), u36 (ref), u37 (ref), u15 (ref), RunService (copy), u32 (ref), u25 (ref), u22 (ref), u23 (ref), u24 (ref), u4 (ref), step (copy), u16 (ref)
    if u2 then
        return;
    end;

    u2 = true;

    if not ShopBonus.ENABLED then
        return;
    end;

    task.spawn(function() -- Line: 877
        -- upvalues: LocalPlayer (ref), u5 (ref), u6 (ref), u7 (ref), ReplicatedStorage (ref), u8 (ref), u9 (ref), u10 (ref), u11 (ref), u12 (ref), u13 (ref), ShopBonus (ref), u14 (ref), u36 (ref), u37 (ref), u15 (ref), RunService (ref), u32 (ref), u25 (ref), u22 (ref), u23 (ref), u24 (ref), u4 (ref), step (ref), u16 (ref)
        local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");

        while true do
            u5 = PlayerGui:FindFirstChild("ScreenGui");
            local v146 = u5 and u5:FindFirstChild("Menus");
            local v147;

            if v146 then
                v147 = v146:FindFirstChild("Children");
            else
                v147 = v146;
            end;

            if v146 then
                v146 = v146:FindFirstChild("ChildTabs");
            end;

            if v147 then
                v147 = v147:FindFirstChild("Shop");
            end;

            u6 = v147;

            if v146 then
                v146 = v146:FindFirstChild("Shop Tab");
            end;

            u7 = v146;

            if u6 and u7 then
                local ScreenInfo = require(ReplicatedStorage.ScreenInfo);
                u8 = require(ReplicatedStorage.ClientStatCache);
                u9 = require(ReplicatedStorage.Translate);
                u10 = require(ReplicatedStorage.Events);
                u11 = ScreenInfo.GetTileScale();
                u12 = u11 * 0.9;
                local Color = ReplicatedStorage.Gui.ShopMenu:FindFirstChild("Color");

                if Color and Color:IsA("Color3Value") then
                    u13 = Color.Value;
                end;

                local success, result = pcall(function() -- Line: 906
                    -- upvalues: ReplicatedStorage (ref), ShopBonus (ref)
                    return require(ReplicatedStorage.HiveSkinTypes).Get(ShopBonus.HIVE_SKIN);
                end);

                if success and (result and result.Image) then
                    u14 = result.Image;
                end;

                local success2, result2 = pcall(require, ReplicatedStorage.Gui:WaitForChild("HiveSkinShowcase", 5));

                if success2 and type(result2) == "table" then
                    u36 = result2;
                end;

                local success3, result3 = pcall(function() -- Line: 918
                    -- upvalues: ReplicatedStorage (ref)
                    return require(ReplicatedStorage.Gui:WaitForChild("LimitedTag", 5));
                end);

                if success3 and type(result3) == "table" then
                    u37 = result3;
                end;

                local AlertDecal = ReplicatedStorage.Menus:FindFirstChild("AlertDecal");

                if AlertDecal then
                    u15 = AlertDecal.Texture;
                end;

                if RunService:IsStudio() then
                    LocalPlayer:GetAttributeChangedSignal("ShopBonusPretend"):Connect(function() -- Line: 931
                        -- upvalues: u32 (ref), u25 (ref)
                        u32 = false;
                        u25 = 0;
                    end);
                end;

                u22 = u6.AbsolutePosition.X + u6.AbsoluteSize.X;
                u23 = u22 > u6.AbsoluteSize.X * 0.5;
                u24 = os.clock() - 0.1;
                local u148 = false;
                u4 = RunService.RenderStepped:Connect(function() -- Line: 943
                    -- upvalues: u148 (ref), step (ref), u16 (ref)
                    if u148 then
                        return;
                    end;

                    local success4, result4 = pcall(step);

                    if not success4 then
                        u148 = true;
                        warn("Shop bonus card: it stopped: " .. tostring(result4));

                        if u16 then
                            u16.Visible = false;
                        end;
                    end;
                end);

                return;
            end;

            task.wait(0.5);
        end;
    end);
end;

return v1;