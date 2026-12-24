-- Decompiled with Potassium's decompiler.

local u1 = {};
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local TextService = game:GetService("TextService");
local Players = game:GetService("Players");
local Events = require(game.ReplicatedStorage.Events);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local Translate = require(game.ReplicatedStorage.Translate);
local HiveCombos = require(game.ReplicatedStorage.HiveCombos);
local HiveComboText = require(game.ReplicatedStorage.HiveComboText);
local HiveComboPiece = require(game.ReplicatedStorage.Gui.HiveComboPiece);
local HiveComboTuning = require(game.ReplicatedStorage.HiveComboTuning);
local Highway = Enum.Font.Highway;
local SourceSansBold = Enum.Font.SourceSansBold;
local TileScale = ScreenInfo.GetTileScale();

local function px(p2) -- Line: 71
    -- upvalues: TileScale (copy)
    return math.floor(p2 * TileScale + 0.5);
end;

local function textPx(p3) -- Line: 75
    -- upvalues: TileScale (copy)
    local math_floor_ret = math.floor(p3 * TileScale + 0.5);

    return math.max(8, math_floor_ret);
end;

local math_floor_ret = math.floor(230 * TileScale + 0.5);
local Color3_fromRGB_ret = Color3.fromRGB(18, 17, 10);
local Color3_fromRGB_ret2 = Color3.fromRGB(11, 10, 6);
local math_floor_ret2 = math.floor(10 * TileScale + 0.5);
local math_floor_ret3 = math.floor(10 * TileScale + 0.5);
local math_floor_ret4 = math.floor(30 * TileScale + 0.5);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 232, 93);
local Color3_fromRGB_ret4 = Color3.fromRGB(97, 88, 51);
local Color3_fromRGB_ret5 = Color3.fromRGB(27, 42, 53);
local math_floor_ret5 = math.floor(20 * TileScale + 0.5);
local math_max_ret = math.max(8, math_floor_ret5);
local math_floor_ret6 = math.floor(12 * TileScale + 0.5);
local math_max_ret2 = math.max(8, math_floor_ret6);
local math_floor_ret7 = math.floor(5 * TileScale + 0.5);
local math_floor_ret8 = math.floor(18 * TileScale + 0.5);
local math_floor_ret9 = math.floor(16 * TileScale + 0.5);
local math_max_ret3 = math.max(8, math_floor_ret9);
local math_floor_ret10 = math.floor(11 * TileScale + 0.5);
local math_max_ret4 = math.max(8, math_floor_ret10);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 255, 255);
local math_floor_ret11 = math.floor(110 * TileScale + 0.5);
local math_floor_ret12 = math.floor(44 * TileScale + 0.5);
local math_floor_ret13 = math.floor(8 * TileScale + 0.5);
local math_floor_ret14 = math.floor(26 * TileScale + 0.5);
local math_floor_ret15 = math.floor(24 * TileScale + 0.5);
local math_max_ret5 = math.max(8, math_floor_ret15);
local math_floor_ret16 = math.floor(13 * TileScale + 0.5);
local math_max_ret6 = math.max(8, math_floor_ret16);
local Color3_fromRGB_ret7 = Color3.fromRGB(0, 0, 0);
local math_floor_ret17 = math.floor(6 * TileScale + 0.5);
local math_floor_ret18 = math.floor(22 * TileScale + 0.5);
local math_floor_ret19 = math.floor(3 * TileScale + 0.5);
local math_floor_ret20 = math.floor(4 * TileScale + 0.5);
local Color3_fromRGB_ret8 = Color3.fromRGB(150, 165, 173);
local math_floor_ret21 = math.floor(6 * TileScale + 0.5);
local math_floor_ret22 = math.floor(17 * TileScale + 0.5);
local math_max_ret7 = math.max(8, math_floor_ret22);
local math_floor_ret23 = math.floor(10 * TileScale + 0.5);
local math_max_ret8 = math.max(8, math_floor_ret23);
local Color3_fromRGB_ret9 = Color3.fromRGB(255, 255, 255);
local math_floor_ret24 = math.floor(6 * TileScale + 0.5);
local math_floor_ret25 = math.floor(26 * TileScale + 0.5);
local math_floor_ret26 = math.floor(306 * TileScale + 0.5);
local math_floor_ret27 = math.floor(12 * TileScale + 0.5);
local math_floor_ret28 = math.floor(6 * TileScale + 0.5);
local TweenInfo_new_ret = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

local function newFrame(p4, p5) -- Line: 205
    local Frame = Instance.new("Frame");
    Frame.Name = p4;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p5;

    return Frame;
end;

local function newLabel(p6, p7, p8, p9) -- Line: 214
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p6;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = p8;
    TextLabel.TextSize = p9;
    TextLabel.Text = "";
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = p7;

    return TextLabel;
end;

local function addCorner(p10, p11) -- Line: 227
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p11);
    UICorner.Parent = p10;

    return UICorner;
end;

local function measure(p12, p13, p14) -- Line: 234
    -- upvalues: TextService (copy)
    return TextService:GetTextSize(p12, p13, p14, Vector2.new(100000, 100000)).X;
end;

local function fitText(p15, p16, p17, p18, p19) -- Line: 238
    -- upvalues: TextService (copy)
    while p18 < p17 and p19 < TextService:GetTextSize(p16, p17, p15.Font, Vector2.new(100000, 100000)).X do
        p17 = p17 - 1;
    end;

    p15.Text = p16;
    p15.TextSize = p17;
    p15.TextScaled = p19 < TextService:GetTextSize(p16, p17, p15.Font, Vector2.new(100000, 100000)).X;
end;

local function placeAt(p20, p21, p22) -- Line: 254
    p20.Obj.AnchorPoint = Vector2.new(0, 0);
    p20.Obj.Position = UDim2.new(0, math.floor(p21 + 0.5), 0, (math.floor(p22 + 0.5)));
end;

local u23 = nil;
local u24 = nil;
local u25 = nil;
local u26 = nil;

local function findGui() -- Line: 269
    -- upvalues: u24 (ref), u23 (ref), u26 (ref), Players (copy), u25 (ref)
    if u24 and u24:IsDescendantOf(game) then
        return true;
    end;

    u23 = u26;

    if not u23 then
        local LocalPlayer = Players.LocalPlayer;

        if LocalPlayer then
            LocalPlayer = LocalPlayer:FindFirstChild("PlayerGui");
        end;

        if LocalPlayer then
            LocalPlayer = LocalPlayer:FindFirstChild("ScreenGui");
        end;

        u23 = LocalPlayer;
    end;

    local v27 = u23 and u23:FindFirstChild("MiscPopUpFrame");
    u24 = v27;
    local v28 = u23 and u23:FindFirstChild("BeePopUp");
    u25 = v28;

    return u24 ~= nil;
end;

local function getPlace() -- Line: 290
    -- upvalues: u25 (ref), math_floor_ret26 (copy), math_floor_ret27 (copy), math_floor_ret (copy), u24 (ref), math_floor_ret28 (copy)
    local UDim_new_ret = UDim.new(0.5, 0);
    local UDim_new_ret2 = UDim.new(0.4, 0);

    if u25 then
        UDim_new_ret = u25.Position.X;
        UDim_new_ret2 = u25.Position.Y;
    end;

    if not (u25 and u25.Visible) then
        return UDim2.new(UDim_new_ret.Scale, UDim_new_ret.Offset, UDim_new_ret2.Scale, UDim_new_ret2.Offset);
    end;

    local v29 = math_floor_ret26 / 2 + math_floor_ret27 + math_floor_ret / 2;
    local MutationFrame = u25:FindFirstChild("MutationFrame");

    if MutationFrame and MutationFrame.Visible then
        v29 = v29 + math_floor_ret26 * 0.52;
    end;

    local v30 = UDim_new_ret.Offset - math.floor(v29 + 0.5);
    local X = u24.AbsoluteSize.X;

    if X > 0 then
        local v31 = X * UDim_new_ret.Scale + v30 - math_floor_ret / 2;

        if v31 < math_floor_ret28 then
            v30 = v30 + math.ceil(math_floor_ret28 - v31);
        end;
    end;

    return UDim2.new(UDim_new_ret.Scale, v30, UDim_new_ret2.Scale, UDim_new_ret2.Offset);
end;

local Color3_new_ret = Color3.new(1, 1, 1);

local function measureRows(p32, p33, p34, p35) -- Line: 333
    -- upvalues: TextService (copy)
    local TextSize = TextService:GetTextSize(p32, p33, p34, Vector2.new(100000, 100000));

    if TextSize.X <= p35 then
        return 1, TextSize.Y;
    end;

    local v36 = TextService:GetTextSize(p32, p33, p34, Vector2.new(p35 - 2, 100000)).Y / TextSize.Y + 0.5;
    local math_floor_ret29 = math.floor(v36);

    return math.max(2, math_floor_ret29), TextSize.Y;
end;

local function fitRows(p37, p38, p39, p40, p41, p42) -- Line: 350
    -- upvalues: measureRows (copy)
    local v43, v44 = measureRows(p37, p38, p42, p40);

    while p41 < v43 and p39 < p38 do
        p38 = p38 - 1;
        v43, v44 = measureRows(p37, p38, p42, p40);
    end;

    return p38, math.min(v43, p41), v44;
end;

local function borderColorAt(p45, p46, p47) -- Line: 367
    -- upvalues: HiveComboTuning (copy), Color3_new_ret (copy)
    local v48 = (p46 * 1 - p47 * HiveComboTuning.Get("RainbowSpeed")) % 1;
    local v49 = p45:Lerp(Color3.fromHSV(v48, 0.8, 1), HiveComboTuning.Get("RainbowAmount")):Lerp(Color3_new_ret, 0.1);
    local v50 = HiveComboTuning.Get("PulseStrength");
    local v51 = 6.283185307179586 * (p46 * 1 - p47 * HiveComboTuning.Get("PulseSpeed"));
    local v52 = 1 - v50 * (math.sin(v51) * 0.5 + 0.5);

    return Color3.new(v49.R * v52, v49.G * v52, v49.B * v52);
end;

local function addDiscoveredColors(p53, p54) -- Line: 382
    -- upvalues: Color3_fromRGB_ret9 (copy), Color3_new_ret (copy), math_floor_ret4 (copy), borderColorAt (copy)
    local u55 = Color3_fromRGB_ret9;
    local _ = p54.Defs[1];
    local Color3_new_ret2 = Color3.new(u55.R * 0.3, u55.G * 0.3, u55.B * 0.3);
    local Frame = Instance.new("Frame");
    Frame.Name = "DiscoveredFill";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p53;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_new_ret;
    Frame.Size = UDim2.new(1, 0, 1, 0);
    Frame.ZIndex = -2;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Name = "Colors";
    UIGradient.Parent = Frame;
    local Header = p53:FindFirstChild("Header");

    if Header then
        Header.BackgroundTransparency = 1;
        Header.BorderSizePixel = 0;
    end;

    local Frame2 = Instance.new("Frame");
    Frame2.Name = "DiscoveredHeaderEdge";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = p53;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = Color3_new_ret2;
    Frame2.Position = UDim2.new(0, -2, 0, -2);
    Frame2.Size = UDim2.new(1, 4, 0, math_floor_ret4 + 4);
    Frame2.ZIndex = -1;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "DiscoveredHeaderFill";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = p53;
    Frame3.BackgroundTransparency = 0;
    Frame3.BackgroundColor3 = Color3_new_ret;
    Frame3.Size = UDim2.new(1, 0, 0, math_floor_ret4);
    Frame3.ZIndex = 0;
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Name = "Colors";
    UIGradient2.Parent = Frame3;

    local function paint(p56) -- Line: 431
        -- upvalues: borderColorAt (ref), u55 (ref), UIGradient2 (copy), UIGradient (copy)
        local v57 = {};
        local v58 = {};

        for i = 1, 9 do
            local v59 = (i - 1) / 8;
            local v60 = borderColorAt(u55, v59, p56);
            v57[i] = ColorSequenceKeypoint.new(v59, v60);
            v58[i] = ColorSequenceKeypoint.new(v59, Color3.new(v60.R * 0.4, v60.G * 0.4, v60.B * 0.4));
            local _ = i;
        end;

        UIGradient2.Color = ColorSequence.new(v57);
        UIGradient.Color = ColorSequence.new(v58);
    end;

    paint(os.clock());

    return paint;
end;

local function addHeader(p61, p62) -- Line: 453
    -- upvalues: Highway (copy), math_max_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), math_floor_ret4 (copy), fitText (copy), Translate (copy), math_max_ret2 (copy), math_floor_ret (copy), math_floor_ret2 (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Header";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret;
    TextLabel.Text = "";
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = p61;
    TextLabel.BackgroundTransparency = 0;
    TextLabel.BackgroundColor3 = Color3_fromRGB_ret3;
    TextLabel.BorderSizePixel = 2;
    TextLabel.BorderColor3 = Color3_fromRGB_ret4;
    TextLabel.TextColor3 = Color3_fromRGB_ret5;
    TextLabel.Size = UDim2.new(1, 0, 0, math_floor_ret4);
    fitText(TextLabel, Translate(p62), math_max_ret, math_max_ret2, math_floor_ret - math_floor_ret2 * 2);

    return math_floor_ret4;
end;

local function addNote(p63, p64, p65) -- Line: 470
    -- upvalues: math_floor_ret7 (copy), Highway (copy), math_max_ret3 (copy), math_floor_ret2 (copy), math_floor_ret (copy), math_floor_ret8 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret7 (copy), fitText (copy), Translate (copy), math_max_ret4 (copy)
    local v66 = p65 + math_floor_ret7;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Note";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret3;
    TextLabel.Text = "";
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = p63;
    TextLabel.Position = UDim2.new(0, math_floor_ret2, 0, v66);
    TextLabel.Size = UDim2.new(0, math_floor_ret - math_floor_ret2 * 2, 0, math_floor_ret8);
    TextLabel.TextColor3 = Color3_fromRGB_ret6;
    TextLabel.TextStrokeColor3 = Color3_fromRGB_ret7;
    TextLabel.TextStrokeTransparency = 0;
    fitText(TextLabel, Translate(p64), math_max_ret3, math_max_ret4, math_floor_ret - math_floor_ret2 * 2);

    return v66 + math_floor_ret8;
end;

local function addCombo(p67, p68, p69) -- Line: 489
    -- upvalues: math_floor_ret (copy), math_floor_ret2 (copy), HiveComboPiece (copy), math_floor_ret11 (copy), math_floor_ret12 (copy), math_floor_ret13 (copy), Highway (copy), math_max_ret5 (copy), math_floor_ret14 (copy), Color3_fromRGB_ret7 (copy), fitText (copy), Translate (copy), math_max_ret6 (copy), math_floor_ret21 (copy), HiveComboText (copy), math_max_ret7 (copy), fitRows (copy), math_max_ret8 (copy), SourceSansBold (copy), math_floor_ret17 (copy), math_floor_ret19 (copy), math_floor_ret18 (copy), Color3_fromRGB_ret8 (copy), math_floor_ret20 (copy)
    local v70 = math_floor_ret - math_floor_ret2 * 2;
    local v71 = HiveComboPiece.Make(p68, {
        MaxWidth = v70,
        MaxHeight = math_floor_ret11,
        MaxCell = math_floor_ret12
    });
    local v72 = (math_floor_ret - v71.Width) / 2;
    v71.Obj.AnchorPoint = Vector2.new(0, 0);
    v71.Obj.Position = UDim2.new(0, math.floor(v72 + 0.5), 0, (math.floor(p69 + 0.5)));
    v71.Obj.Parent = p67;
    local v73 = p69 + v71.Height + math_floor_ret13;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "ComboName";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret5;
    TextLabel.Text = "";
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = p67;
    TextLabel.Position = UDim2.new(0, math_floor_ret2, 0, v73);
    TextLabel.Size = UDim2.new(0, v70, 0, math_floor_ret14);
    TextLabel.TextColor3 = (p68.Color or Color3.new(1, 1, 1)):Lerp(Color3.new(1, 1, 1), 0.3);
    TextLabel.TextStrokeColor3 = Color3_fromRGB_ret7;
    TextLabel.TextStrokeTransparency = 0;
    fitText(TextLabel, Translate(p68.DisplayName or p68.Name), math_max_ret5, math_max_ret6, v70);
    local v74 = v73 + math_floor_ret14;
    local v75 = v70 - math_floor_ret21 * 2;
    local v76 = {};

    for _, v in ipairs(HiveComboText.GetLines(p68, false)) do
        if v.Kind ~= "Level" and v.Kind ~= "Locked" then
            local v77 = {
                Line = v,
                Text = Translate(v.Text)
            };
            table.insert(v76, v77);
        end;
    end;

    local v78 = math_max_ret7;

    for _, v in ipairs(v76) do
        local v79, v80, v81 = fitRows(v.Text, math_max_ret7, math_max_ret8, v75, 3, SourceSansBold);
        v.Size = v79;
        v.Rows = v80;
        v.RowHeight = v81;
    end;

    for i, v in ipairs(v76) do
        local v82;

        if i == 1 then
            v82 = v74 + math_floor_ret17;
        else
            v82 = v74 + math_floor_ret19;
        end;

        local v83 = v.Rows or 1;
        local v84 = math_floor_ret18 + (v83 - 1) * (v.RowHeight or 0);
        local Frame = Instance.new("Frame");
        Frame.Name = "Line" .. i;
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = p67;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_fromRGB_ret8;
        Frame.Position = UDim2.new(0, math_floor_ret2, 0, v82);
        Frame.Size = UDim2.new(0, v70, 0, v84);
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, math_floor_ret20);
        UICorner.Parent = Frame;
        local LineColors, v85 = HiveComboText.GetLineColors(v.Line);
        local v86 = v.Size or v78;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Text";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.BorderSizePixel = 0;
        TextLabel2.Font = SourceSansBold;
        TextLabel2.TextSize = v86;
        TextLabel2.Text = "";
        TextLabel2.AutoLocalize = false;
        TextLabel2.Parent = Frame;
        TextLabel2.Position = UDim2.new(0, math_floor_ret21, 0, 0);
        TextLabel2.Size = UDim2.new(1, -math_floor_ret21 * 2, 1, 0);
        TextLabel2.TextColor3 = LineColors;
        TextLabel2.TextStrokeColor3 = v85;
        TextLabel2.TextStrokeTransparency = 0;
        TextLabel2.Text = v.Text;
        TextLabel2.TextWrapped = v83 > 1;

        if v83 > 1 then
            local math_ceil_ret = math.ceil(TextLabel2.TextSize * 1);
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.Position = UDim2.new(0, math_floor_ret21, 0, -math_ceil_ret);
            TextLabel2.Size = UDim2.new(1, -math_floor_ret21 * 2, 1, math_ceil_ret * 2);
        end;

        v74 = v82 + v84;
    end;

    return v74;
end;

local function addPieces(p87, p88, p89) -- Line: 585
    -- upvalues: math_floor_ret (copy), math_floor_ret2 (copy), HiveComboPiece (copy), math_floor_ret11 (copy), math_floor_ret12 (copy), math_floor_ret24 (copy), math_floor_ret25 (copy)
    local v90 = math_floor_ret - math_floor_ret2 * 2;

    if #p88 == 1 then
        local v91 = HiveComboPiece.Make(p88[1], {
            MaxWidth = v90,
            MaxHeight = math_floor_ret11,
            MaxCell = math_floor_ret12
        });
        local v92 = (math_floor_ret - v91.Width) / 2;
        v91.Obj.AnchorPoint = Vector2.new(0, 0);
        v91.Obj.Position = UDim2.new(0, math.floor(v92 + 0.5), 0, (math.floor(p89 + 0.5)));
        v91.Obj.Parent = p87;

        return p89 + v91.Height;
    end;

    local math_min_ret = math.min(#p88, 9);
    local math_min_ret2 = math.min(math_min_ret, 3);
    local math_floor_ret29 = math.floor((v90 - math_floor_ret24 * (math_min_ret2 - 1)) / math_min_ret2);
    local v93 = 1;

    while v93 <= math_min_ret do
        local math_min_ret3 = math.min(math_min_ret2, math_min_ret - v93 + 1);
        local v94 = math_min_ret3 * math_floor_ret29 + (math_min_ret3 - 1) * math_floor_ret24;
        local v95 = {};
        local v96 = 0;

        for i = 1, math_min_ret3 do
            local v97 = HiveComboPiece.Make(p88[v93 + i - 1], {
                MaxWidth = math_floor_ret29,
                MaxHeight = math_floor_ret29,
                MaxCell = math_floor_ret25
            });
            v95[i] = v97;
            v96 = math.max(v96, v97.Height);
            local _ = i;
        end;

        for i, v in ipairs(v95) do
            local v98 = (math_floor_ret - v94) / 2 + (i - 1) * (math_floor_ret29 + math_floor_ret24) + (math_floor_ret29 - v.Width) / 2;
            local v99 = p89 + (v96 - v.Height) / 2;
            v.Obj.AnchorPoint = Vector2.new(0, 0);
            v.Obj.Position = UDim2.new(0, math.floor(v98 + 0.5), 0, (math.floor(v99 + 0.5)));
            v.Obj.Parent = p87;
        end;

        p89 = p89 + v96 + math_floor_ret24;
        v93 = v93 + math_min_ret3;
    end;

    return p89 - math_floor_ret24;
end;

local function makeBox(p100) -- Line: 633
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), addHeader (copy), addNote (copy), addDiscoveredColors (copy), addPieces (copy), math_floor_ret3 (copy), addCombo (copy), math_floor_ret (copy), RunService (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "HiveComboPopUp";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret;
    Frame.BorderSizePixel = 2;
    Frame.BorderColor3 = Color3_fromRGB_ret2;
    local v101 = #p100.Defs > 1;
    local v102 = addHeader(Frame, p100.Kind == "Activated" and (v101 and "Hive Combos Activated!" or "Hive Combo Activated!") or (v101 and "Hive Combos Discovered!" or "Hive Combo Discovered!"));

    if p100.Note then
        v102 = addNote(Frame, p100.Note, v102);
    end;

    local u103;

    if p100.Kind == "Discovered" then
        u103 = addDiscoveredColors(Frame, p100);
    else
        u103 = nil;
    end;

    local v104;

    if p100.Together then
        v104 = addPieces(Frame, p100.Defs, v102 + math_floor_ret3);
    else
        v104 = addCombo(Frame, p100.Defs[1], v102 + math_floor_ret3);
    end;

    Frame.Size = UDim2.new(0, math_floor_ret, 0, v104 + math_floor_ret3);
    local UIScale = Instance.new("UIScale");
    UIScale.Name = "OpenScale";
    UIScale.Parent = Frame;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "CloseOverlay";
    TextButton.AutoLocalize = false;
    TextButton.Text = "";
    TextButton.BackgroundTransparency = 1;
    TextButton.Size = UDim2.new(1, 0, 1, 0);
    TextButton.ZIndex = 5;
    TextButton.Parent = Frame;

    if u103 then
        local u105 = 0;
        local u107 = RunService.Heartbeat:Connect(function(p106) -- Line: 696
            -- upvalues: u105 (ref), u103 (ref)
            u105 = u105 + p106;

            if u105 < 0.05 then
                return;
            end;

            u105 = 0;
            u103(os.clock());
        end);
        Frame.Destroying:Connect(function() -- Line: 703
            -- upvalues: u107 (ref)
            u107:Disconnect();
        end);
    end;

    return {
        Obj = Frame,
        Scale = UIScale,
        Overlay = TextButton
    };
end;

local u108 = {};
local u109 = false;
local u110 = nil;

local function showOne(p111) -- Line: 724
    -- upvalues: findGui (copy), makeBox (copy), u110 (ref), getPlace (copy), u24 (ref), HiveComboTuning (copy), TweenInfo_new_ret (copy), TweenService (copy), TweenInfo_new_ret3 (copy), u25 (ref), u108 (copy), TweenInfo_new_ret2 (copy)
    if not findGui() then
        return;
    end;

    local v112 = makeBox(p111);
    local Obj = v112.Obj;
    u110 = Obj;
    Obj.Position = getPlace();
    v112.Scale.Scale = 0.02;
    Obj.Parent = u24;
    local TweenInfo_new_ret4 = TweenInfo.new(HiveComboTuning.Get("PopUpOpenTime"), TweenInfo_new_ret.EasingStyle, TweenInfo_new_ret.EasingDirection);
    TweenService:Create(v112.Scale, TweenInfo_new_ret4, {
        Scale = 1
    }):Play();
    local v113 = {};

    local function move() -- Line: 745
        -- upvalues: TweenService (ref), Obj (copy), TweenInfo_new_ret3 (ref), getPlace (ref)
        TweenService:Create(Obj, TweenInfo_new_ret3, {
            Position = getPlace()
        }):Play();
    end;

    if u25 then
        local PropertyChangedSignal = u25:GetPropertyChangedSignal("Visible");
        table.insert(v113, PropertyChangedSignal:Connect(move));
        local MutationFrame = u25:FindFirstChild("MutationFrame");

        if MutationFrame then
            local PropertyChangedSignal2 = MutationFrame:GetPropertyChangedSignal("Visible");
            table.insert(v113, PropertyChangedSignal2:Connect(move));
        end;
    end;

    local u114 = false;
    table.insert(v113, v112.Overlay.MouseButton1Click:Connect(function() -- Line: 762
        -- upvalues: u114 (ref)
        u114 = true;
    end));
    local os_clock_ret = os.clock();

    while not u114 and Obj:IsDescendantOf(game) do
        task.wait(0.1);
        local v115 = HiveComboTuning.Get("PopUpTime");

        if #u108 > 0 then
            v115 = math.min(v115, 3.5);
        end;

        if v115 <= os.clock() - os_clock_ret then
            break;
        end;
    end;

    for _, v in ipairs(v113) do
        v:Disconnect();
    end;

    TweenService:Create(v112.Scale, TweenInfo_new_ret2, {
        Scale = 0.02
    }):Play();
    task.wait(TweenInfo_new_ret2.Time);
    Obj:Destroy();
    u110 = nil;
end;

local function run() -- Line: 794
    -- upvalues: u108 (copy), showOne (copy), u110 (ref), u109 (ref)
    task.wait(0.15);

    while #u108 > 0 do
        local table_remove_ret = table.remove(u108, 1);
        local success, result = pcall(showOne, table_remove_ret);

        if not success then
            warn("HiveComboPopUp: a pop-up wasn\'t shown: " .. tostring(result));

            if u110 then
                u110:Destroy();
                u110 = nil;
            end;
        end;
    end;

    u109 = false;
end;

function u1.Show(p116, p117) -- Line: 824
    -- upvalues: HiveCombos (copy), u108 (copy), u109 (ref), run (copy)
    if not HiveCombos.Enabled then
        return;
    end;

    if type(p117) ~= "table" then
        return;
    end;

    local v118 = {};

    for _, v in ipairs(p117) do
        local v119;

        if type(v) == "string" then
            v119 = HiveCombos.Get(v);
        else
            v119 = false;
        end;

        if v119 then
            table.insert(v118, v119);
        end;
    end;

    if #v118 <= 0 then
        return;
    end;

    if p116 == "AutoJelly" then
        table.insert(u108, {
            Kind = "Discovered",
            Note = "(while Auto-Jellying)",
            Defs = v118,
            Together = #v118 > 1
        });
    elseif p116 == "OnTheWay" then
        table.insert(u108, {
            Kind = "Discovered",
            Together = true,
            Defs = v118
        });
    else
        if p116 ~= "Discovered" and p116 ~= "Activated" then
            return;
        end;

        if #v118 > 2 then
            table.insert(u108, {
                Together = true,
                Kind = p116,
                Defs = v118
            });
        else
            for _, v in ipairs(v118) do
                table.insert(u108, {
                    Kind = p116,
                    Defs = { v }
                });
            end;
        end;
    end;

    if not u109 then
        u109 = true;
        task.spawn(run);
    end;
end;

function u1.Init(p120) -- Line: 869
    -- upvalues: u26 (ref), Events (copy), u1 (copy)
    u26 = p120;
    local success, result = pcall(Events.ClientListen, "HiveComboPopUp", function(p121, p122) -- Line: 877
        -- upvalues: u1 (ref)
        u1.Show(p121, p122);
    end);

    if not success then
        warn("HiveComboPopUp: not listening for the server: " .. tostring(result));
    end;
end;

return u1;