-- Decompiled with Potassium's decompiler.

local v1 = {};
local TweenService = game:GetService("TweenService");
local TextService = game:GetService("TextService");
local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local Translate = require(game.ReplicatedStorage.Translate);
local Menus = require(game.ReplicatedStorage.Menus);
local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
local BeeMutations = require(game.ReplicatedStorage.BeeStats.BeeMutations);
local HiveCombos = require(game.ReplicatedStorage.HiveCombos);
local HiveComboText = require(game.ReplicatedStorage.HiveComboText);
local HiveComboPiece = require(game.ReplicatedStorage.Gui.HiveComboPiece);
local HiveComboInfoBox = require(game.ReplicatedStorage.HiveComboInfoBox);
local Events = require(game.ReplicatedStorage.Events);
local Highway = Enum.Font.Highway;
local SourceSansBold = Enum.Font.SourceSansBold;
local TileScale = ScreenInfo.GetTileScale();

local function px(p2) -- Line: 119
    -- upvalues: TileScale (copy)
    return math.floor(p2 * TileScale + 0.5);
end;

local function textPx(p3) -- Line: 123
    -- upvalues: TileScale (copy)
    local math_floor_ret = math.floor(p3 * TileScale + 0.5);

    return math.max(8, math_floor_ret);
end;

local Color3_fromRGB_ret = Color3.fromRGB(27, 42, 53);
local v4 = BeeTypes.ColorNameToColor3("None") or Color3.fromRGB(231, 234, 238);
local u5 = v4:lerp(Color3.new(0, 0, 0), 0.15);
local u6 = u5:lerp(Color3.new(1, 1, 1), 0.5);
local u7 = v4:lerp(Color3.new(0, 0, 0), 0.25);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret2 = Color3.fromRGB(150, 165, 173);
local u8 = u6:lerp(Color3.new(0, 0, 0), 0.31);
local math_floor_ret = math.floor(28 * TileScale + 0.5);
local math_floor_ret2 = math.floor(2 * TileScale + 0.5);
local math_max_ret = math.max(1, math_floor_ret2);
local math_floor_ret3 = math.floor(14 * TileScale + 0.5);
local math_max_ret2 = math.max(8, math_floor_ret3);
local math_floor_ret4 = math.floor(2 * TileScale + 0.5);
local math_floor_ret5 = math.floor(11 * TileScale + 0.5);
local math_max_ret3 = math.max(8, math_floor_ret5);
local math_floor_ret6 = math.floor(33 * TileScale + 0.5);
local math_floor_ret7 = math.floor(8 * TileScale + 0.5);
local math_floor_ret8 = math.floor(18 * TileScale + 0.5);
local math_max_ret4 = math.max(8, math_floor_ret8);
local math_floor_ret9 = math.floor(8 * TileScale + 0.5);
local math_floor_ret10 = math.floor(13 * TileScale + 0.5);
local math_floor_ret11 = math.floor(8 * TileScale + 0.5);
local v9 = math.floor(2 * TileScale + 0.5) * 2;
local math_max_ret5 = math.max(2, v9);
local math_floor_ret12 = math.floor(5 * TileScale + 0.5);
local math_floor_ret13 = math.floor(34 * TileScale + 0.5);
local math_floor_ret14 = math.floor(4 * TileScale + 0.5);
local math_floor_ret15 = math.floor(6 * TileScale + 0.5);
local math_floor_ret16 = math.floor(4 * TileScale + 0.5);
local math_floor_ret17 = math.floor(8 * TileScale + 0.5);
local math_floor_ret18 = math.floor(6 * TileScale + 0.5);
local math_floor_ret19 = math.floor(40 * TileScale + 0.5);
local math_floor_ret20 = math.floor(104 * TileScale + 0.5);
local math_floor_ret21 = math.floor(6 * TileScale + 0.5);
local math_floor_ret22 = math.floor(24 * TileScale + 0.5);
local math_floor_ret23 = math.floor(20 * TileScale + 0.5);
local math_max_ret6 = math.max(8, math_floor_ret23);
local math_floor_ret24 = math.floor(13 * TileScale + 0.5);
local math_max_ret7 = math.max(8, math_floor_ret24);
local math_floor_ret25 = math.floor(4 * TileScale + 0.5);
local math_floor_ret26 = math.floor(22 * TileScale + 0.5);
local math_max_ret8 = math.max(8, math_floor_ret26);
local math_floor_ret27 = math.floor(4 * TileScale + 0.5);
local math_floor_ret28 = math.floor(30 * TileScale + 0.5);
local math_floor_ret29 = math.floor(4 * TileScale + 0.5);
local math_floor_ret30 = math.floor(4 * TileScale + 0.5);
local math_floor_ret31 = math.floor(6 * TileScale + 0.5);
local math_floor_ret32 = math.floor(17 * TileScale + 0.5);
local math_max_ret9 = math.max(8, math_floor_ret32);
local math_floor_ret33 = math.floor(20 * TileScale + 0.5);
local Color3_fromRGB_ret3 = Color3.fromRGB(215, 218, 223);
local Color3_fromRGB_ret4 = Color3.fromRGB(70, 80, 90);
local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

local function newFrame(p10, p11) -- Line: 354
    local Frame = Instance.new("Frame");
    Frame.Name = p10;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p11;

    return Frame;
end;

local function newLabel(p12, p13, p14, p15) -- Line: 363
    -- upvalues: Color3_fromRGB_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p12;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = p14;
    TextLabel.TextSize = p15;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = p13;

    return TextLabel;
end;

local function giveRowsRoom(p16) -- Line: 377
    local math_ceil_ret = math.ceil(p16.TextSize * 1);

    if math_ceil_ret <= 0 then
        return;
    end;

    p16.TextYAlignment = Enum.TextYAlignment.Center;
    p16.Position = p16.Position - UDim2.new(0, 0, 0, math_ceil_ret);
    p16.Size = p16.Size + UDim2.new(0, 0, 0, math_ceil_ret * 2);
end;

local function addCorner(p17, p18) -- Line: 392
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p18);
    UICorner.Parent = p17;

    return UICorner;
end;

local function measure(p19, p20, p21) -- Line: 399
    -- upvalues: TextService (copy)
    return TextService:GetTextSize(p19, p20, p21, Vector2.new(100000, 100000)).X;
end;

local function fitText(p22, p23, p24, p25, p26) -- Line: 403
    -- upvalues: TextService (copy)
    while p25 < p24 and p26 < TextService:GetTextSize(p23, p24, p22.Font, Vector2.new(100000, 100000)).X do
        p24 = p24 - 1;
    end;

    p22.Text = p23;
    p22.TextSize = p24;
    p22.TextScaled = p26 < TextService:GetTextSize(p23, p24, p22.Font, Vector2.new(100000, 100000)).X;
end;

local function onPress(p27, u28) -- Line: 419
    local u29 = false;
    p27.MouseButton1Click:Connect(function() -- Line: 425
        -- upvalues: u29 (ref), u28 (copy)
        if u29 then
            return;
        end;

        u29 = true;
        u28();
        task.wait(0.2);
        u29 = false;
    end);
end;

local function getVisibleWidth(p30) -- Line: 435
    return p30.RowSize.X.Offset - p30.ScrollBarThickness;
end;

local function addHex(p31, p32, p33, p34, p35) -- Line: 440
    for i = 0, 2 do
        local Frame = Instance.new("Frame");
        Frame.Name = "Hex";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = p31;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = p35;
        Frame.Position = UDim2.new(0, math.floor(p32 + 0.5), 0, (math.floor(p33 + 0.5)));
        Frame.Size = UDim2.new(0, math.floor(p34 / 2 + 0.5), 0, (math.floor(p34 * 0.8660254037844386 + 0.5)));
        Frame.Rotation = i * 60;
        local _ = i;
    end;
end;

local function getKnown() -- Line: 462
    -- upvalues: ClientStatCache (copy), HiveCombos (copy), Players (copy)
    local v36 = {};
    local v37 = 0;
    local v38 = ClientStatCache:Get();

    if v38 then
        v38 = v38.HiveCombos;
    end;

    if type(v38) == "table" and type(v38.Discovered) == "table" then
        for _, v in ipairs(v38.Discovered) do
            if HiveCombos.Get(v) and not v36[v] then
                v36[v] = true;
                v37 = v37 + 1;
            end;
        end;
    end;

    local LocalPlayer = Players.LocalPlayer;
    local Honeycombs = workspace:FindFirstChild("Honeycombs");

    if LocalPlayer and Honeycombs then
        for _, child in ipairs(Honeycombs:GetChildren()) do
            local v39, v40, v41 = HiveCombos.DecodeShown(child:GetAttribute("HiveCombos"));

            if v39 == LocalPlayer.UserId then
                for _, v in ipairs(v40) do
                    if v.Name and not v36[v.Name] then
                        v36[v.Name] = true;
                        v37 = v37 + 1;
                    end;
                end;

                for _, v in ipairs(v41) do
                    if v.Name then
                        v36[v.Name] = true;
                    end;
                end;
            end;
        end;
    end;

    return v36, v37;
end;

local function getKnownText() -- Line: 518
    -- upvalues: HiveCombos (copy), ClientStatCache (copy), Players (copy)
    local v42 = {};
    local v43 = "told:" .. tostring(HiveCombos.GetVersion());
    table.insert(v42, v43);
    local v44 = ClientStatCache:Get();

    if v44 then
        v44 = v44.HiveCombos;
    end;

    if type(v44) == "table" and type(v44.Discovered) == "table" then
        for _, v in ipairs(v44.Discovered) do
            local v45 = tostring(v);
            table.insert(v42, v45);
        end;
    end;

    if type(v44) == "table" and type(v44.Unopened) == "table" then
        for _, v in ipairs(v44.Unopened) do
            local v46 = "new:" .. tostring(v);
            table.insert(v42, v46);
        end;
    end;

    local LocalPlayer = Players.LocalPlayer;
    local Honeycombs = workspace:FindFirstChild("Honeycombs");

    if LocalPlayer and Honeycombs then
        for _, child in ipairs(Honeycombs:GetChildren()) do
            local Attribute = child:GetAttribute("HiveCombos");

            if HiveCombos.DecodeShown(Attribute) == LocalPlayer.UserId then
                table.insert(v42, Attribute);
            end;
        end;
    end;

    return table.concat(v42, " ");
end;

local AlertDecal = game.ReplicatedStorage.Menus:FindFirstChild("AlertDecal");
local u47 = AlertDecal and AlertDecal.Texture or "";
local math_floor_ret34 = math.floor(18 * TileScale + 0.5);
local math_floor_ret35 = math.floor(15 * TileScale + 0.5);
local math_floor_ret36 = math.floor(19 * TileScale + 0.5);
local math_floor_ret37 = math.floor(8 * TileScale + 0.5);
local TweenInfo_new_ret2 = TweenInfo.new(0.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local u48 = {};

local function getUnopened() -- Line: 618
    -- upvalues: ClientStatCache (copy), HiveCombos (copy), u48 (copy)
    local v49 = {};
    local v50 = 0;
    local v51 = ClientStatCache:Get();

    if v51 then
        v51 = v51.HiveCombos;
    end;

    if type(v51) == "table" and type(v51.Unopened) == "table" then
        for _, v in ipairs(v51.Unopened) do
            if HiveCombos.Get(v) and not (u48[v] or v49[v]) then
                v49[v] = true;
                v50 = v50 + 1;
            end;
        end;
    end;

    return v49, v50;
end;

local function makeAlert(p52, p53, p54) -- Line: 641
    -- upvalues: u47 (copy), TweenService (copy), TweenInfo_new_ret2 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Alert";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Image = u47;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = p54;
    ImageLabel.Size = UDim2.new(0, 0, 0, 0);
    ImageLabel.ZIndex = p52.ZIndex + 2;
    ImageLabel.Parent = p52;
    TweenService:Create(ImageLabel, TweenInfo_new_ret2, {
        Size = UDim2.new(0, p53, 0, p53)
    }):Play();

    return ImageLabel;
end;

local function removeAlert(u55, p56) -- Line: 662
    -- upvalues: TweenService (copy), TweenInfo_new_ret3 (copy)
    if not (u55 and u55.Parent) then
        return;
    end;

    u55.Name = "AlertGoing";

    if p56 then
        local Position = u55.Position;
        local Size = u55.Size;
        u55.AnchorPoint = Vector2.new(0, 1);
        u55.Position = UDim2.new(Position.X.Scale, Position.X.Offset - Size.X.Offset / 2, Position.Y.Scale, Position.Y.Offset + Size.Y.Offset / 2);
    end;

    local v57 = TweenService:Create(u55, TweenInfo_new_ret3, {
        Size = UDim2.new(0, 0, 0, 0)
    });
    v57.Completed:Connect(function() -- Line: 680
        -- upvalues: u55 (copy)
        u55:Destroy();
    end);
    v57:Play();
end;

local u58 = nil;
local u59 = nil;

local function updateButtonAlert() -- Line: 690
    -- upvalues: getUnopened (copy), u59 (ref), u58 (ref), makeAlert (copy), math_floor_ret36 (copy), math_floor_ret37 (copy), removeAlert (copy)
    local _, v60 = getUnopened();

    if u59 and (not u58 or u59.Parent ~= u58) then
        u59 = nil;
    end;

    if not (u58 and u58.Parent) then
        return v60;
    end;

    if v60 > 0 and not u59 then
        u59 = makeAlert(u58, math_floor_ret36, UDim2.new(1, -math_floor_ret37, 0, math_floor_ret37));

        return v60;
    end;

    if v60 <= 0 and u59 then
        removeAlert(u59);
        u59 = nil;
    end;

    return v60;
end;

local function makeButtonIcon(p61, p62) -- Line: 717
    -- upvalues: math_max_ret (copy), addHex (copy)
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "Icon";
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.BorderSizePixel = 0;
    CanvasGroup.Size = UDim2.new(0, p61, 0, p61);
    CanvasGroup.GroupTransparency = 0.15;
    local v63 = p61 / 1.75;
    local v64 = v63 * 0.8660254037844386;
    local v65 = (p61 - v64 * 2) / 2;
    local v66 = v63 - math_max_ret;
    addHex(CanvasGroup, v63 / 2, v65 + v64 * 0.5, v66, p62);
    addHex(CanvasGroup, v63 / 2, v65 + v64 * 1.5, v66, p62);
    addHex(CanvasGroup, v63 / 2 + v63 * 0.75, v65 + v64, v66, p62);

    return CanvasGroup;
end;

local function makeOpenRow(u67) -- Line: 743
    -- upvalues: ScreenInfo (copy), u8 (copy), u6 (copy), Translate (copy), Color3_fromRGB_ret (copy), makeButtonIcon (copy), math_floor_ret (copy), u58 (ref), u59 (ref), updateButtonAlert (copy)
    local v68 = game.ReplicatedStorage.Gui.EggMenu.SubmenuButtons.ButtonStickerBook:Clone();
    ScreenInfo.ResizeGui(v68);
    v68.Name = "ButtonHiveCombos";
    v68.Position = UDim2.new(0, 0, 0, 0);
    v68.BackgroundColor3 = u8;
    local ButtonTop = v68.ButtonTop;
    ButtonTop.BackgroundColor3 = u6;
    local v69 = ButtonTop:FindFirstChildOfClass("TextLabel");

    if v69 then
        v69.AutoLocalize = false;
        v69.Text = Translate("Hive Combos");
        v69.TextColor3 = Color3_fromRGB_ret;
    end;

    local v70 = ButtonTop:FindFirstChildOfClass("ImageLabel");

    if v70 then
        v70.Image = "";
        local v71 = makeButtonIcon(math_floor_ret, Color3_fromRGB_ret);
        v71.AnchorPoint = Vector2.new(0.5, 0.5);
        v71.Position = UDim2.new(0.5, 0, 0.5, 0);
        v71.Parent = v70;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "HiveCombosButton";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.Size = UDim2.new(0, v68.Size.X.Offset, 0, v68.Size.Y.Offset);
    v68.Parent = Frame;
    local u72 = false;
    ButtonTop.MouseButton1Click:Connect(function() -- Line: 425
        -- upvalues: u72 (ref), u67 (copy)
        if u72 then
            return;
        end;

        u72 = true;
        u67();
        task.wait(0.2);
        u72 = false;
    end);
    u58 = ButtonTop;
    u59 = nil;
    updateButtonAlert();

    return Frame;
end;

local u73 = nil;
local u74 = nil;

local function getShapeCells(p75) -- Line: 811
    -- upvalues: HiveCombos (copy)
    local v76 = {};

    for i, v in ipairs(p75.Slots) do
        local v77 = v[1];
        v76[i] = { v77, (HiveCombos.GetSlotHeight(v[1], v[2]) - v77 + 1) / 2 };
    end;

    return v76;
end;

local function turnCells(p78, p79, p80) -- Line: 830
    local v81 = {};

    for i, v in ipairs(p78) do
        local v82 = v[1];
        local v83 = v[2];

        if not p80 then
            local v84 = v83;
            v83 = v82;
            v82 = v84;
        end;

        for i2 = 1, p79 do
            local v85 = -v82;
            v82 = v83 + v82;
            v83 = v85;
            local _ = i2;
        end;

        v81[i] = { v83, v82 };
    end;

    return v81;
end;

local function getCellsKey(p86) -- Line: 851
    table.sort(p86, function(p87, p88) -- Line: 856
        if p87[1] == p88[1] then
            return p87[2] < p88[2];
        end;

        return p87[1] < p88[1];
    end);
    local v89 = {};

    for i, v in ipairs(p86) do
        v89[i] = v[1] - p86[1][1] .. "," .. v[2] - p86[1][2];
    end;

    return table.concat(v89, " ");
end;

local function getSpread(p90) -- Line: 870
    local v91 = 0;

    for i = 1, #p90 do
        local v92 = i;

        for i2 = i + 1, #p90 do
            local v93 = p90[v92][1] - p90[i2][1];
            local v94 = p90[v92][2] - p90[i2][2];
            v91 = v91 + v93 * v93 + v94 * v94 + v93 * v94;
            local _ = i2;
        end;
    end;

    return v91;
end;

local function getOrderedDefs() -- Line: 888
    -- upvalues: HiveCombos (copy), u73 (ref), u74 (ref), getShapeCells (copy), getCellsKey (copy), turnCells (copy), getSpread (copy)
    local ListVersion = HiveCombos.GetListVersion();

    if u73 and u74 == ListVersion then
        return u73;
    end;

    u74 = ListVersion;
    local v95 = {};

    for i, v in ipairs(HiveCombos.GetAll()) do
        local v96 = getShapeCells(v);
        local v97 = v;
        local v98 = nil;
        local v99 = nil;

        for i2 = 0, 1 do
            local v100 = i2;

            for i3 = 0, 5 do
                local v101 = getCellsKey((turnCells(v96, i3, v100 == 1)));
                local v102;

                if v98 and v101 >= v98 then
                    v102 = i3;
                else
                    v99 = v100 * 6 + i3;
                    v98 = v101;
                    v102 = i3;
                end;
            end;
        end;

        local v103 = {
            Def = v97,
            Index = i,
            Slots = #v97.Slots,
            Spread = getSpread(v96),
            Kind = v98,
            Way = v99
        };
        table.insert(v95, v103);
    end;

    table.sort(v95, function(p104, p105) -- Line: 925
        if p104.Slots ~= p105.Slots then
            return p104.Slots < p105.Slots;
        end;

        if p104.Spread ~= p105.Spread then
            return p104.Spread > p105.Spread;
        end;

        if p104.Kind ~= p105.Kind then
            return p104.Kind < p105.Kind;
        end;

        if p104.Way == p105.Way then
            return p104.Index < p105.Index;
        end;

        return p104.Way < p105.Way;
    end);
    u73 = {};

    for i, v in ipairs(v95) do
        u73[i] = v.Def;
    end;

    return u73;
end;

local function makeDescriptionRow(p106, p107, p108, p109, p110, p111) -- Line: 946
    -- upvalues: Translate (copy), math_floor_ret4 (copy), math_max_ret2 (copy), Highway (copy), TextService (copy), Color3_fromRGB_ret (copy), giveRowsRoom (copy)
    local v112 = Translate(p109 or "Hive Combos are special arrangements of 3 or more specific bees in the hive. These grant special bonuses to your entire swarm!");
    local v113 = p107 - math_floor_ret4 * 2;
    local v114 = math_max_ret2;

    if p111 then
        for i = math_max_ret2, math.min(p111, math_max_ret2), -1 do
            if TextService:GetTextSize(v112, i, Highway, Vector2.new(100000, 100000)).X <= v113 - 2 then
                v114 = i;
                break;
            end;

            local _ = i;
        end;
    end;

    local Y = TextService:GetTextSize(v112, v114, Highway, Vector2.new(v113 - 2, 100000)).Y;
    local Frame = Instance.new("Frame");
    Frame.Name = p110 or "HiveCombosDescription";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.Size = UDim2.new(0, p106.RowSize.X.Offset - p106.ScrollBarThickness, 0, Y);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Description";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = v114;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = Frame;
    TextLabel.Position = UDim2.new(0, p108 + math_floor_ret4, 0, 0);
    TextLabel.Size = UDim2.new(0, v113, 0, Y);
    TextLabel.TextWrapped = true;
    TextLabel.Text = v112;
    giveRowsRoom(TextLabel);

    return Frame;
end;

local function makeCountRow(p115, p116, u117, p118) -- Line: 988
    -- upvalues: math_floor_ret6 (copy), u6 (copy), math_floor_ret7 (copy), Highway (copy), math_max_ret4 (copy), Color3_fromRGB_ret (copy), fitText (copy), Translate (copy), HiveCombos (copy), TileScale (copy), math_floor_ret9 (copy), getKnown (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "HiveCombosCount";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.Size = UDim2.new(0, p115.RowSize.X.Offset - p115.ScrollBarThickness, 0, math_floor_ret6);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Panel";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = u6;
    Frame2.Position = UDim2.new(0, p118, 0, 0);
    Frame2.Size = UDim2.new(0, u117, 1, 0);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret7);
    UICorner.Parent = Frame2;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Count";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret4;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = Frame2;
    TextLabel.Size = UDim2.new(1, 0, 1, 0);

    function p116.SetCount(p119) -- Line: 1004
        -- upvalues: TextLabel (copy), fitText (ref), Translate (ref), HiveCombos (ref), math_max_ret4 (ref), TileScale (ref), u117 (copy), math_floor_ret9 (ref)
        if not TextLabel.Parent then
            return;
        end;

        local string_format_ret = string.format(Translate("You\'ve Discovered %d of %d Hive Combos"), p119, #HiveCombos.GetAll());
        local math_floor_ret38 = math.floor(10 * TileScale + 0.5);
        fitText(TextLabel, string_format_ret, math_max_ret4, math.max(8, math_floor_ret38), u117 - math_floor_ret9 * 2);
    end;

    local _, v120 = getKnown();
    p116.SetCount(v120);

    return Frame;
end;

local function getLook(p121, p122) -- Line: 1020
    return p122 and "Full" or (p121.Hidden and "Shadow" or "Shaded");
end;

local function getShownName(p123, p124) -- Line: 1036
    -- upvalues: Translate (copy)
    return Translate(p123.DisplayName or p123.Name);
end;

local function makeLookPiece(p125, p126, p127) -- Line: 1050
    -- upvalues: HiveComboPiece (copy), Color3_fromRGB_ret3 (copy)
    p127.Shadow = p126 == "Shadow";
    local v128 = HiveComboPiece.Make(p125, p127);

    if p126 == "Shaded" then
        v128.Obj.GroupColor3 = Color3_fromRGB_ret3;
        v128.Obj.GroupTransparency = 0.5;
    end;

    return v128;
end;

local function getMutationName(p129) -- Line: 1073
    -- upvalues: BeeMutations (copy)
    local v130 = nil;
    local v131 = nil;

    for i, v in pairs(BeeMutations.GetMutationTypes()) do
        if v.Group == p129 and (v.DisplayName and (not v130 or i < v130)) then
            v131 = v.DisplayName;
            v130 = i;
        end;
    end;

    return v131 or p129;
end;

local function getMutationColor(p132) -- Line: 1092
    -- upvalues: BeeMutations (copy)
    local v133 = nil;
    local v134 = nil;

    for i, v in pairs(BeeMutations.GetMutationTypes()) do
        if v.Group == p132 and (typeof(v.Color) == "Color3" and (not v133 or i < v133)) then
            v134 = v.Color;
            v133 = i;
        end;
    end;

    return v134;
end;

local function getMutationLine(p135) -- Line: 1111
    -- upvalues: getMutationName (copy), Translate (copy), Color3_fromRGB_ret (copy), getMutationColor (copy), Color3_fromRGB_ret4 (copy)
    if type(p135.Mutation) ~= "string" or p135.Mutation == "" then
        return nil;
    end;

    local v136 = getMutationName(p135.Mutation);
    local v137 = {
        Kind = "Level",
        Negative = false,
        Translated = true,
        Plain = true,
        Text = Translate(string.format("Requires %s Mutations", v136)),
        Color = Color3_fromRGB_ret
    };
    local v138 = getMutationColor(p135.Mutation);

    if v138 and string.find(v137.Text, v136, 1, true) then
        v137.Word = v136;
        v137.WordColor = v138;
        v137.WordOutline = Color3_fromRGB_ret4;
    end;

    return v137;
end;

local function getCardLines(p139) -- Line: 1142
    -- upvalues: HiveComboText (copy), getMutationLine (copy)
    local Lines = HiveComboText.GetLines(p139, false);
    local v140 = getMutationLine(p139);

    if v140 then
        local v141 = 1;

        while Lines[v141] and (Lines[v141].Kind == "Level" or Lines[v141].Kind == "Locked") do
            v141 = v141 + 1;
        end;

        table.insert(Lines, v141, v140);
    end;

    return Lines;
end;

local math_floor_ret38 = math.floor(62 * TileScale + 0.5);
local math_floor_ret39 = math.floor(6 * TileScale + 0.5);
local math_floor_ret40 = math.floor(15 * TileScale + 0.5);
local math_max_ret10 = math.max(8, math_floor_ret40);
local math_floor_ret41 = math.floor(9 * TileScale + 0.5);
local math_max_ret11 = math.max(8, math_floor_ret41);
local math_floor_ret42 = math.floor(3 * TileScale + 0.5);
local math_floor_ret43 = math.floor(44 * TileScale + 0.5);
local math_floor_ret44 = math.floor(6 * TileScale + 0.5);
local math_floor_ret45 = math.floor(16 * TileScale + 0.5);
local math_max_ret12 = math.max(8, math_floor_ret45);
local math_floor_ret46 = math.floor(3 * TileScale + 0.5);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 250, 232);
local Color3_fromRGB_ret6 = Color3.fromRGB(53, 48, 15);
local Color3_fromRGB_ret7 = Color3.fromRGB(31, 181, 14);
local TweenInfo_new_ret4 = TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out);
local TweenInfo_new_ret5 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut);
local u142 = {};
local u143 = nil;

local function isOnList(p144, p145) -- Line: 1264
    -- upvalues: ClientStatCache (copy)
    local v146 = ClientStatCache:Get();

    if v146 then
        v146 = v146.HiveCombos;
    end;

    local v147;

    if type(v146) == "table" then
        v147 = v146[p144];
    else
        v147 = false;
    end;

    local v148;

    if type(v147) == "table" then
        v148 = table.find(v147, p145) ~= nil;
    else
        v148 = false;
    end;

    return v148;
end;

local function getReward(p149) -- Line: 1277
    -- upvalues: HiveCombos (copy)
    if not HiveCombos.DiscoveryRewardsEnabled then
        return nil;
    end;

    local DiscoveryReward = p149.DiscoveryReward;

    if type(DiscoveryReward) ~= "table" then
        return nil;
    end;

    local success, result = pcall(function() -- Line: 1287
        -- upvalues: DiscoveryReward (copy)
        return require(game.ReplicatedStorage.ItemPackages).Icon(DiscoveryReward);
    end);

    return success and (type(result) == "string" and result ~= "") and {
        Icon = result,
        Amount = tonumber(DiscoveryReward.Amount) or 1
    } or nil;
end;

local function rewardIsDue(p150) -- Line: 1297
    -- upvalues: HiveCombos (copy), ClientStatCache (copy)
    if not HiveCombos.DiscoveryRewardsEnabled then
        return false;
    end;

    if type(p150.DiscoveryReward) ~= "table" then
        return false;
    end;

    if not HiveCombos.RewardCanBeGivenNow(p150.DiscoveryReward) then
        return false;
    end;

    local Name = p150.Name;
    local v151 = ClientStatCache:Get();

    if v151 then
        v151 = v151.HiveCombos;
    end;

    local v152;

    if type(v151) == "table" then
        v152 = v151.Discovered;
    else
        v152 = false;
    end;

    local v153;

    if type(v152) == "table" then
        v153 = table.find(v152, Name) ~= nil;
    else
        v153 = false;
    end;

    if v153 then
        local Name2 = p150.Name;
        local v154 = ClientStatCache:Get();

        if v154 then
            v154 = v154.HiveCombos;
        end;

        local v155;

        if type(v154) == "table" then
            v155 = v154.Rewarded;
        else
            v155 = false;
        end;

        local v156;

        if type(v155) == "table" then
            v156 = table.find(v155, Name2) ~= nil;
        else
            v156 = false;
        end;

        v153 = not v156;
    end;

    return v153;
end;

local function makeReward(p157, p158) -- Line: 1312
    -- upvalues: Translate (copy), TextService (copy), Highway (copy), math_floor_ret38 (copy), math_max_ret10 (copy), math_max_ret11 (copy), Color3_fromRGB_ret (copy), giveRowsRoom (copy), Color3_fromRGB_ret2 (copy), math_floor_ret42 (copy), math_floor_ret43 (copy), math_floor_ret44 (copy), SourceSansBold (copy), math_max_ret12 (copy), math_floor_ret46 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret7 (copy), TweenService (copy), TweenInfo_new_ret4 (copy)
    local u159 = Translate("Discovery Reward");

    local function measureWords(p160) -- Line: 1322
        -- upvalues: TextService (ref), Highway (ref), u159 (copy), math_floor_ret38 (ref)
        local Y = TextService:GetTextSize("A", p160, Highway, Vector2.new(100000, 100000)).Y;

        return TextService:GetTextSize(u159, p160, Highway, Vector2.new(math_floor_ret38, 100000)).Y, Y;
    end;

    local v161 = math_max_ret10;
    local v162, v163 = measureWords(v161);

    while math_max_ret11 < v161 and v163 * 2 + 1 < v162 do
        v161 = v161 - 1;
        v162, v163 = measureWords(v161);
    end;

    local math_ceil_ret = math.ceil(v163 * 2);
    local Frame = Instance.new("Frame");
    Frame.Name = "DiscoveryReward";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Words";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = v161;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = Frame;
    TextLabel.Size = UDim2.new(1, 0, 0, math_ceil_ret);
    TextLabel.TextWrapped = true;
    TextLabel.Text = u159;
    giveRowsRoom(TextLabel);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Tile";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.BackgroundTransparency = 0.5;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame2.AnchorPoint = Vector2.new(0.5, 0);
    Frame2.Position = UDim2.new(0.5, 0, 0, math_ceil_ret + math_floor_ret42);
    Frame2.Size = UDim2.new(0, math_floor_ret43, 0, math_floor_ret43);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret44);
    UICorner.Parent = Frame2;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Icon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Image = p157.Icon;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0);
    ImageLabel.Size = UDim2.new(0.76, 0, 0.76, 0);
    ImageLabel.ZIndex = 1;
    ImageLabel.Parent = Frame2;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Count";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.BorderSizePixel = 0;
    TextLabel2.Font = SourceSansBold;
    TextLabel2.TextSize = math_max_ret12;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.Text = "";
    TextLabel2.AutoLocalize = false;
    TextLabel2.Parent = Frame2;
    TextLabel2.AnchorPoint = Vector2.new(1, 1);
    TextLabel2.Position = UDim2.new(1, -math_floor_ret46, 1, 0);
    TextLabel2.Size = UDim2.new(1, -math_floor_ret46 * 2, 0, math_max_ret12 + 2);
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel2.TextColor3 = Color3_fromRGB_ret5;
    TextLabel2.TextStrokeColor3 = Color3_fromRGB_ret6;
    TextLabel2.TextStrokeTransparency = 0;
    TextLabel2.Text = string.format("x%d", p157.Amount);
    TextLabel2.ZIndex = 2;
    local u164 = nil;

    local function setChecked(p165, p166) -- Line: 1379
        -- upvalues: u164 (ref), Color3_fromRGB_ret7 (ref), Frame2 (copy), TweenService (ref), TweenInfo_new_ret4 (ref)
        if p165 == (u164 ~= nil) then
            return;
        end;

        if not p165 then
            u164:Destroy();
            u164 = nil;

            return;
        end;

        local UDim2_new_ret = UDim2.new(0.7, 0, 0.7, 0);
        u164 = Instance.new("ImageLabel");
        u164.Name = "CheckMark";
        u164.BackgroundTransparency = 1;
        u164.BorderSizePixel = 0;
        u164.Image = "http://www.roblox.com/asset/?id=4919148038";
        u164.ImageColor3 = Color3_fromRGB_ret7;
        u164.AnchorPoint = Vector2.new(0.5, 0.5);
        u164.Position = UDim2.new(0.5, 0, 0.5, 0);
        u164.Size = p166 and UDim2_new_ret and UDim2_new_ret or UDim2.new(0, 0, 0, 0);
        u164.ZIndex = 3;
        u164.Parent = Frame2;

        if not p166 then
            TweenService:Create(u164, TweenInfo_new_ret4, {
                Size = UDim2_new_ret
            }):Play();
        end;
    end;

    setChecked(p158 == true, true);
    local v167 = math_ceil_ret + math_floor_ret42 + math_floor_ret43;
    Frame.Size = UDim2.new(0, math_floor_ret38, 0, v167);

    return {
        Obj = Frame,
        Width = math_floor_ret38,
        Height = v167,
        Icon = ImageLabel,
        SetChecked = setChecked
    };
end;

local function swayIcon(p168) -- Line: 1421
    -- upvalues: RunService (copy)
    local v169 = 0;

    while v169 < 0.4 and p168:IsDescendantOf(game) do
        local v170 = v169 / 0.4;
        local v171;

        if v170 < 0.25 then
            local v172 = v170 / 0.25;
            v171 = v172 * -30 * v172;
        elseif v170 < 0.75 then
            local v173 = (v170 - 0.25) / 0.5;
            v171 = v173 * 60 * v173 + -30;
        else
            local v174 = (v170 - 0.75) / 0.25;
            v171 = 30 - v174 * 30 * v174;
        end;

        p168.Rotation = v171;
        v169 = v169 + RunService.RenderStepped:Wait();
    end;

    p168.Rotation = 0;
end;

local function popIcon(p175) -- Line: 1454
    -- upvalues: RunService (copy)
    local v176 = 0;

    while v176 < 0.39 and p175:IsDescendantOf(game) do
        local v177 = 0;
        local v178;

        if v176 < 0.12 then
            v178 = 1 - (1 - v176 / 0.12) ^ 2;
        elseif v176 < 0.27 then
            v177 = math.sin((v176 - 0.12) / 0.15 * 3 * 3.141592653589793) * 10;
            v178 = 1;
        else
            v178 = (1 - (v176 - 0.27) / 0.12) ^ 5;
        end;

        local v179 = 0.76 * (1 + 0.30000000000000004 * v178);
        p175.Size = UDim2.new(v179, 0, v179, 0);
        p175.Rotation = v177;
        v176 = v176 + RunService.RenderStepped:Wait();
    end;

    p175.Size = UDim2.new(0.76, 0, 0.76, 0);
    p175.Rotation = 0;
end;

local function isOnScreen(p180) -- Line: 1498
    if not p180:IsDescendantOf(game) then
        return false;
    end;

    while p180 do
        if p180:IsA("GuiObject") and not p180.Visible then
            return false;
        end;

        if p180:IsA("ScreenGui") then
            return p180.Enabled;
        end;

        p180 = p180.Parent;
    end;

    return false;
end;

local function flyToEggsTab(p181) -- Line: 1516
    -- upvalues: isOnScreen (copy), Players (copy), u143 (ref), GuiService (copy), TweenService (copy), TweenInfo_new_ret5 (copy)
    local Singleton = require(game.ReplicatedStorage.Gui.EggMenu).GetSingleton();
    local v182;

    if Singleton then
        v182 = Singleton.Tab;
    else
        v182 = Singleton;
    end;

    if v182 then
        v182 = v182:FindFirstChild("Icon") or v182;
    end;

    if not (v182 and (isOnScreen(v182) and v182.AbsoluteSize.X > 0)) then
        return;
    end;

    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    if not LocalPlayer then
        return;
    end;

    if not (u143 and u143.Parent) then
        u143 = Instance.new("ScreenGui");
        u143.Name = "HiveComboRewardFlight";
        u143.ResetOnSpawn = false;
        u143.IgnoreGuiInset = true;
        u143.DisplayOrder = 11;
        u143.Parent = LocalPlayer;
    end;

    local GuiInset = GuiService:GetGuiInset();

    local function middleOf(p183) -- Line: 1545
        -- upvalues: GuiInset (copy)
        local v184 = p183.AbsolutePosition + p183.AbsoluteSize / 2;
        local v185 = p183:FindFirstAncestorWhichIsA("ScreenGui");

        if not (v185 and v185.IgnoreGuiInset) then
            v184 = v184 + GuiInset;
        end;

        return v184;
    end;

    local v186 = p181.AbsolutePosition + p181.AbsoluteSize / 2;
    local v187 = p181:FindFirstAncestorWhichIsA("ScreenGui");

    if not (v187 and v187.IgnoreGuiInset) then
        v186 = v186 + GuiInset;
    end;

    local v188 = v182.AbsolutePosition + v182.AbsoluteSize / 2;
    local v189 = v182:FindFirstAncestorWhichIsA("ScreenGui");

    if not (v189 and v189.IgnoreGuiInset) then
        v188 = v188 + GuiInset;
    end;

    local AbsoluteSize = p181.AbsoluteSize;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "RewardCopy";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Image = p181.Image;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.new(0, v186.X, 0, v186.Y);
    ImageLabel.Size = UDim2.new(0, AbsoluteSize.X, 0, AbsoluteSize.Y);
    ImageLabel.Parent = u143;
    local v190 = TweenService:Create(ImageLabel, TweenInfo_new_ret5, {
        Position = UDim2.new(0, v188.X, 0, v188.Y),
        Size = UDim2.new(0, AbsoluteSize.X * 0.6, 0, AbsoluteSize.Y * 0.6)
    });
    v190.Completed:Connect(function() -- Line: 1572
        -- upvalues: ImageLabel (copy), Singleton (copy)
        ImageLabel:Destroy();
        pcall(function() -- Line: 1575
            -- upvalues: Singleton (ref)
            Singleton.ShakeTab();
        end);
    end);
    v190:Play();
end;

local function showRewardGiven(u191, u192) -- Line: 1584
    -- upvalues: u142 (copy), popIcon (copy), ClientStatCache (copy), flyToEggsTab (copy)
    if u142[u191] then
        return;
    end;

    u142[u191] = true;
    task.spawn(function() -- Line: 1592
        -- upvalues: u192 (copy), popIcon (ref), u191 (copy), ClientStatCache (ref), flyToEggsTab (ref), u142 (ref)
        local success, result = pcall(function() -- Line: 1594
            -- upvalues: u192 (ref), popIcon (ref), u191 (ref), ClientStatCache (ref), flyToEggsTab (ref)
            task.wait(0.2);

            if not u192.Obj:IsDescendantOf(game) then
                return;
            end;

            popIcon(u192.Icon);
            local v193 = 0;

            while true do
                local v194 = u191;
                local v195 = ClientStatCache:Get();

                if v195 then
                    v195 = v195.HiveCombos;
                end;

                local v196;

                if type(v195) == "table" then
                    v196 = v195.Rewarded;
                else
                    v196 = false;
                end;

                local v197;

                if type(v196) == "table" then
                    v197 = table.find(v196, v194) ~= nil;
                else
                    v197 = false;
                end;

                if v197 or v193 >= 3 then
                    local v198 = u191;
                    local v199 = ClientStatCache:Get();

                    if v199 then
                        v199 = v199.HiveCombos;
                    end;

                    local v200;

                    if type(v199) == "table" then
                        v200 = v199.Rewarded;
                    else
                        v200 = false;
                    end;

                    local v201;

                    if type(v200) == "table" then
                        v201 = table.find(v200, v198) ~= nil;
                    else
                        v201 = false;
                    end;

                    if not v201 then
                        return;
                    end;

                    if not u192.Obj:IsDescendantOf(game) then
                        return;
                    end;

                    pcall(flyToEggsTab, u192.Icon);
                    u192.SetChecked(true, false);

                    return;
                end;

                v193 = v193 + task.wait(0.05);
            end;
        end);
        u142[u191] = nil;

        if not success then
            warn("HiveComboMenu: the giving of a Discovery Reward wasn\'t shown: " .. tostring(result));
        end;
    end);
end;

local function makeCard(p202, p203) -- Line: 1633
    -- upvalues: u6 (copy), math_floor_ret15 (copy), math_floor_ret17 (copy), math_floor_ret18 (copy), getReward (copy), math_floor_ret38 (copy), math_floor_ret39 (copy), math_floor_ret20 (copy), math_floor_ret19 (copy), HiveComboPiece (copy), Color3_fromRGB_ret3 (copy), makeReward (copy), ClientStatCache (copy), math_floor_ret21 (copy), Color3_new_ret (copy), math_floor_ret22 (copy), math_floor_ret30 (copy), Highway (copy), math_max_ret6 (copy), Color3_fromRGB_ret (copy), math_floor_ret31 (copy), fitText (copy), Translate (copy), math_max_ret7 (copy), math_floor_ret25 (copy), Color3_fromRGB_ret2 (copy), math_max_ret9 (copy), math_floor_ret33 (copy), getCardLines (copy), SourceSansBold (copy), math_max_ret8 (copy), math_max_ret6 (copy), TextService (copy), math_floor_ret28 (copy), math_floor_ret27 (copy), HiveComboText (copy), giveRowsRoom (copy), HiveComboInfoBox (copy), math_floor_ret29 (copy)
    local Def = p202.Def;
    local v204 = Def.Name .. " Card";
    local Frame = Instance.new("Frame");
    Frame.Name = v204;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = u6;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret15);
    UICorner.Parent = Frame;
    local v205 = p203 - math_floor_ret17 * 2;
    local v206 = math_floor_ret18;
    local v207 = p202.Known and "Full" or (Def.Hidden and "Shadow" or "Shaded");
    local v208 = v207 == "Shaded";
    local v209;

    if v207 == "Shadow" then
        v209 = nil;
    else
        v209 = getReward(Def) or nil;
    end;

    local v210;

    if v209 then
        v210 = v205 - math_floor_ret38 - math_floor_ret39;
    else
        v210 = v205;
    end;

    local v211 = HiveComboPiece.Make(Def, {
        MaxWidth = v210,
        MaxHeight = math_floor_ret20,
        MaxCell = math_floor_ret19,
        Shadow = v207 == "Shadow"
    });

    if v207 == "Shaded" then
        v211.Obj.GroupColor3 = Color3_fromRGB_ret3;
        v211.Obj.GroupTransparency = 0.5;
    end;

    v211.Obj.Name = "BigPiece";
    v211.Obj.AnchorPoint = Vector2.new(0.5, 0);
    v211.Obj.Position = UDim2.new(0.5, 0, 0, v206);
    v211.Obj.Parent = Frame;
    local Height = v211.Height;
    local v212;

    if v209 then
        local Name = Def.Name;
        local v213 = ClientStatCache:Get();

        if v213 then
            v213 = v213.HiveCombos;
        end;

        local v214;

        if type(v213) == "table" then
            v214 = v213.Rewarded;
        else
            v214 = false;
        end;

        local v215;

        if type(v214) == "table" then
            v215 = table.find(v214, Name) ~= nil;
        else
            v215 = false;
        end;

        v212 = makeReward(v209, v215);
        v212.Obj.AnchorPoint = Vector2.new(1, 0);
        v212.Obj.Position = UDim2.new(1, -math_floor_ret17, 0, v206);
        v212.Obj.Parent = Frame;
        Height = math.max(v211.Height, v212.Height);
        local v216 = v205 / 2;

        if v211.Width / 2 > v216 - math_floor_ret38 - math_floor_ret39 then
            v216 = v210 / 2;
        end;

        v211.Obj.Position = UDim2.new(0, math_floor_ret17 + math.floor(v216 + 0.5), 0, v206 + math.floor((Height - v211.Height) / 2 + 0.5));
    else
        v212 = nil;
    end;

    local v217 = v206 + Height + math_floor_ret21;
    local v218;

    if v207 == "Shadow" then
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Undiscovered";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.BorderSizePixel = 0;
        TextLabel.Font = Highway;
        TextLabel.TextSize = math_max_ret9;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.Text = "";
        TextLabel.AutoLocalize = false;
        TextLabel.Parent = Frame;
        TextLabel.Position = UDim2.new(0, math_floor_ret17, 0, v217);
        TextLabel.Size = UDim2.new(0, v205, 0, math_floor_ret22);
        TextLabel.TextTransparency = 0.5;
        TextLabel.Text = Translate("(Undiscovered)");
        v218 = v217 + math_floor_ret22;
    else
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "NameBar";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        Frame2.BackgroundTransparency = 0.25;
        Frame2.BackgroundColor3 = Color3_new_ret;
        Frame2.Position = UDim2.new(0, math_floor_ret17, 0, v217);
        Frame2.Size = UDim2.new(0, v205, 0, math_floor_ret22);
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, math_floor_ret30);
        UICorner2.Parent = Frame2;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "ComboName";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.BorderSizePixel = 0;
        TextLabel.Font = Highway;
        TextLabel.TextSize = math_max_ret6;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.Text = "";
        TextLabel.AutoLocalize = false;
        TextLabel.Parent = Frame2;
        TextLabel.Position = UDim2.new(0, math_floor_ret31, 0, 0);
        TextLabel.Size = UDim2.new(1, -math_floor_ret31 * 2, 1, 0);
        fitText(TextLabel, Translate(Def.DisplayName or Def.Name), math_max_ret6, math_max_ret7, v205 - math_floor_ret31 * 2);
        local v219 = v217 + math_floor_ret22 + math_floor_ret25;
        local v220 = u6:Lerp(Color3_fromRGB_ret2, 0.5);

        if v208 then
            TextLabel.TextTransparency = 0.5;
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Undiscovered";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.BorderSizePixel = 0;
            TextLabel2.Font = Highway;
            TextLabel2.TextSize = math_max_ret9;
            TextLabel2.TextColor3 = Color3_fromRGB_ret;
            TextLabel2.Text = "";
            TextLabel2.AutoLocalize = false;
            TextLabel2.Parent = Frame;
            TextLabel2.Position = UDim2.new(0, math_floor_ret17, 0, v219);
            TextLabel2.Size = UDim2.new(0, v205, 0, math_floor_ret33);
            TextLabel2.TextTransparency = 0.5;
            TextLabel2.Text = Translate("(Undiscovered)");
            v219 = v219 + math_floor_ret33 + math_floor_ret25;
        end;

        for i, v in ipairs((getCardLines(Def))) do
            local v221 = v.Translated and v.Text or Translate(v.Text);
            local v222 = SourceSansBold;
            local v223 = math_max_ret8;

            if v.Plain then
                v222 = Highway;
                v223 = math_max_ret6;
            end;

            local v224 = TextService:GetTextSize(v221, v223, v222, Vector2.new(v205 - math_floor_ret31 * 2 - 2, 100000)).Y + math_floor_ret27 * 2;
            local math_max_ret13 = math.max(math_floor_ret28, v224);
            local Frame3 = Instance.new("Frame");
            Frame3.Name = "Line" .. i;
            Frame3.BackgroundTransparency = 1;
            Frame3.BorderSizePixel = 0;
            Frame3.Parent = Frame;
            Frame3.BackgroundTransparency = 0.5;
            Frame3.BackgroundColor3 = Color3_fromRGB_ret2;
            Frame3.Position = UDim2.new(0, math_floor_ret17, 0, v219);
            Frame3.Size = UDim2.new(0, v205, 0, math_max_ret13);
            local UICorner3 = Instance.new("UICorner");
            UICorner3.CornerRadius = UDim.new(0, math_floor_ret30);
            UICorner3.Parent = Frame3;
            local LineColors, v225 = HiveComboText.GetLineColors(v);
            local WordColor = v.WordColor;
            local WordOutline = v.WordOutline;

            if v.Plain then
                LineColors = v.Color or Color3_fromRGB_ret;
            end;

            if v208 then
                LineColors = LineColors:Lerp(v220, 0.5);
                v225 = v225:Lerp(v220, 0.5);

                if WordColor then
                    WordColor = WordColor:Lerp(v220, 0.5);
                end;

                if WordOutline then
                    WordOutline = WordOutline:Lerp(v220, 0.5);
                end;
            end;

            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Text";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.BorderSizePixel = 0;
            TextLabel2.Font = v222;
            TextLabel2.TextSize = v223;
            TextLabel2.TextColor3 = Color3_fromRGB_ret;
            TextLabel2.Text = "";
            TextLabel2.AutoLocalize = false;
            TextLabel2.Parent = Frame3;
            TextLabel2.Position = UDim2.new(0, math_floor_ret31, 0, 0);
            TextLabel2.Size = UDim2.new(1, -math_floor_ret31 * 2, 1, 0);
            TextLabel2.TextColor3 = LineColors;
            TextLabel2.TextStrokeColor3 = v225;
            TextLabel2.TextStrokeTransparency = v.Plain and 1 or 0;
            TextLabel2.TextWrapped = true;
            TextLabel2.Text = v221;
            giveRowsRoom(TextLabel2);
            local v226 = WordColor and v.Word and HiveComboInfoBox.ColorWord(v221, v.Word, WordColor, WordOutline);

            if v226 then
                TextLabel2.RichText = true;
                TextLabel2.Text = v226;
            end;

            v219 = v219 + math_max_ret13 + math_floor_ret29;
        end;

        v218 = v219 - math_floor_ret29;
    end;

    local v227 = v218 + math_floor_ret18;
    Frame.Size = UDim2.new(0, p203, 0, v227);

    return {
        Obj = Frame,
        Height = v227,
        Reward = v212
    };
end;

local u228 = px(16);
local u229 = px(6);
local u230 = nil;
local u231 = nil;

local function mouseIsIn(p232) -- Line: 1832
    -- upvalues: UserInputService (copy), GuiService (copy)
    local MouseLocation = UserInputService:GetMouseLocation();
    local v233 = p232:FindFirstAncestorWhichIsA("ScreenGui");

    if not (v233 and v233.IgnoreGuiInset) then
        MouseLocation = MouseLocation - GuiService:GetGuiInset();
    end;

    local AbsolutePosition = p232.AbsolutePosition;
    local AbsoluteSize = p232.AbsoluteSize;
    local v234;

    if MouseLocation.X >= AbsolutePosition.X and (MouseLocation.X < AbsolutePosition.X + AbsoluteSize.X and MouseLocation.Y >= AbsolutePosition.Y) then
        v234 = MouseLocation.Y < AbsolutePosition.Y + AbsoluteSize.Y;
    else
        v234 = false;
    end;

    return v234;
end;

local function hideHover() -- Line: 1851
    -- upvalues: u231 (ref)
    if not u231 then
        return;
    end;

    local v235 = u231;
    u231 = nil;
    v235.Connection:Disconnect();
    v235.Box:Destroy();
end;

local function placeHover() -- Line: 1863
    -- upvalues: UserInputService (copy), u231 (ref), u228 (copy), u229 (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v236 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1920, 1080);
    local MouseLocation = UserInputService:GetMouseLocation();
    local Width = u231.Width;
    local Height = u231.Height;
    local v237 = MouseLocation.X <= v236.X / 2 and MouseLocation.X + u228 or MouseLocation.X - u228 - Width;
    local v238 = MouseLocation.Y <= v236.Y / 2 and MouseLocation.Y + u228 or MouseLocation.Y - u228 - Height;
    local math_max_ret13 = math.max(u229, v236.X - u229 - Width);
    local math_clamp_ret = math.clamp(v237, u229, math_max_ret13);
    local math_max_ret14 = math.max(u229, v236.Y - u229 - Height);
    local math_clamp_ret2 = math.clamp(v238, u229, math_max_ret14);
    u231.Box.Position = UDim2.new(0, math.floor(math_clamp_ret + 0.5), 0, (math.floor(math_clamp_ret2 + 0.5)));
end;

local function showHover(u239, u240, u241) -- Line: 1883
    -- upvalues: u231 (ref), UserInputService (copy), u230 (ref), Players (copy), HiveComboInfoBox (copy), Translate (copy), getMutationLine (copy), RunService (copy), mouseIsIn (copy), placeHover (copy)
    if u231 then
        local v242 = u231;
        u231 = nil;
        v242.Connection:Disconnect();
        v242.Box:Destroy();
    end;

    if not UserInputService.MouseEnabled then
        return;
    end;

    if UserInputService:GetLastInputType() == Enum.UserInputType.Touch then
        return;
    end;

    if not (u230 and u230.Parent) then
        local LocalPlayer = Players.LocalPlayer;

        if LocalPlayer then
            LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
        end;

        if not LocalPlayer then
            return;
        end;

        u230 = Instance.new("ScreenGui");
        u230.Name = "HiveComboMenuBox";
        u230.ResetOnSpawn = false;
        u230.IgnoreGuiInset = true;
        u230.DisplayOrder = 10;
        u230.Parent = LocalPlayer;
    end;

    local v243 = u239.Known and "Full" or (u239.Def.Hidden and "Shadow" or "Shaded");
    local Make = HiveComboInfoBox.Make;
    local Def = u239.Def;
    local v244 = {
        Undiscovered = v243 == "Shadow",
        Shaded = v243 == "Shaded" and 0.5 or nil
    };
    local Def2 = u239.Def;
    v244.Name = Translate(Def2.DisplayName or Def2.Name);
    v244.Mutation = getMutationLine(u239.Def) or nil;
    local v245 = Make(Def, v244);
    v245.Obj.AnchorPoint = Vector2.new(0, 0);
    v245.Obj.Parent = u230;
    u231 = {
        Entry = u239,
        Box = v245.Obj,
        Width = v245.Width,
        Height = v245.Height
    };
    u231.Connection = RunService.RenderStepped:Connect(function() -- Line: 1921
        -- upvalues: u240 (copy), u239 (copy), mouseIsIn (ref), u241 (copy), u231 (ref), placeHover (ref)
        if u240.IsOpen and (u239.Tile.Parent and (mouseIsIn(u239.Tile) and mouseIsIn(u241))) then
            placeHover();

            return;
        end;

        if u231 and u231.Entry == u239 then
            if not u231 then
                return;
            end;

            local v246 = u231;
            u231 = nil;
            v246.Connection:Disconnect();
            v246.Box:Destroy();
        end;
    end);
    placeHover();
end;

local function getGridSize(p247) -- Line: 1944
    -- upvalues: math_floor_ret10 (copy), TileScale (copy)
    local v248 = p247.RowSize.X.Offset - p247.ScrollBarThickness;
    local math_floor_ret47 = math.floor((v248 - math_floor_ret10 * 2) / 4);
    local math_floor_ret48 = math.floor(24 * TileScale + 0.5);
    local math_max_ret13 = math.max(math_floor_ret47, math_floor_ret48);
    local v249 = math_max_ret13 * 4;

    return math_max_ret13, v249, math.floor((v248 - v249) / 2);
end;

local function makeGrid(u250, u251) -- Line: 1961
    -- upvalues: math_floor_ret10 (copy), TileScale (copy), math_max_ret5 (copy), math_floor_ret12 (copy), getKnown (copy), getKnownText (copy), getUnopened (copy), u5 (copy), math_floor_ret11 (copy), u7 (copy), getOrderedDefs (copy), math_floor_ret15 (copy), u6 (copy), TweenService (copy), TweenInfo_new_ret (copy), makeAlert (copy), math_floor_ret34 (copy), math_floor_ret35 (copy), removeAlert (copy), math_floor_ret13 (copy), HiveComboPiece (copy), Color3_fromRGB_ret3 (copy), RunService (copy), math_floor_ret16 (copy), math_floor_ret14 (copy), u231 (ref), makeCard (copy), showHover (copy), HiveCombos (copy), ClientStatCache (copy), u142 (copy), u48 (copy), updateButtonAlert (copy), popIcon (copy), flyToEggsTab (copy), Events (copy)
    local Content = u250.Frame:FindFirstChild("Content");
    local v252 = u250.RowSize.X.Offset - u250.ScrollBarThickness;
    local math_floor_ret47 = math.floor((v252 - math_floor_ret10 * 2) / 4);
    local math_floor_ret48 = math.floor(24 * TileScale + 0.5);
    local math_max_ret13 = math.max(math_floor_ret47, math_floor_ret48);
    local u253 = math_max_ret13 * 4;
    local math_floor_ret49 = math.floor((v252 - u253) / 2);
    local u254 = math_max_ret5 / 2;
    local u255 = math_max_ret13 - math_max_ret5 - math_floor_ret12 * 2;
    local Frame = Instance.new("Frame");
    Frame.Name = "HiveComboGrid";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    local v256 = getKnown();
    local u257 = getKnownText();
    local v258 = getUnopened();
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Panel";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = u5;
    Frame2.Position = UDim2.new(0, math_floor_ret49, 0, 0);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret11);
    UICorner.Parent = Frame2;

    for i = 1, 3 do
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "LineDown" .. i;
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = Frame2;
        Frame3.BackgroundTransparency = 0;
        Frame3.BackgroundColor3 = u7;
        Frame3.Position = UDim2.new(0, i * math_max_ret13 - u254, 0, 0);
        Frame3.Size = UDim2.new(0, math_max_ret5, 1, 0);
        local _ = i;
    end;

    local v259 = getOrderedDefs();
    local math_ceil_ret = math.ceil(#v259 / 4);
    local u260 = {};

    for i = 1, math_ceil_ret - 1 do
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "LineAcross" .. i;
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = Frame2;
        Frame3.BackgroundTransparency = 0;
        Frame3.BackgroundColor3 = u7;
        Frame3.Size = UDim2.new(1, 0, 0, math_max_ret5);
        u260[i] = Frame3;
        local _ = i;
    end;

    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Selected";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = Frame2;
    Frame3.Visible = false;
    Frame3.Size = UDim2.new(0, math_max_ret13 - math_max_ret5, 0, math_max_ret13 - u254 + math_floor_ret15);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Top";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Parent = Frame3;
    Frame4.BackgroundTransparency = 0;
    Frame4.BackgroundColor3 = u6;
    Frame4.Size = UDim2.new(1, 0, 0, math_floor_ret15 * 3);
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, math_floor_ret15);
    UICorner2.Parent = Frame4;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Rest";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.Parent = Frame3;
    Frame5.BackgroundTransparency = 0;
    Frame5.BackgroundColor3 = u6;
    Frame5.Position = UDim2.new(0, 0, 0, math_floor_ret15);
    Frame5.Size = UDim2.new(1, 0, 1, -math_floor_ret15);
    local u261 = {};
    local u262 = nil;
    local u263 = {};
    local u264 = {};
    local u265 = nil;

    local function place(p266, p267, p268, p269) -- Line: 2032
        -- upvalues: u263 (copy), u264 (copy), u250 (copy), Frame (copy), TweenService (ref), TweenInfo_new_ret (ref)
        local UDim2_new_ret = UDim2.new(0, p267, 0, p268);
        local v270 = u263[p266];

        if v270 == UDim2_new_ret and not p269 then
            return;
        end;

        u263[p266] = UDim2_new_ret;

        if u264[p266] then
            u264[p266]:Cancel();
            u264[p266] = nil;
        end;

        if p269 or not (v270 and (u250.IsOpen and Frame.Parent)) then
            p266.Position = UDim2_new_ret;

            return;
        end;

        local v271 = TweenService:Create(p266, TweenInfo_new_ret, {
            Position = UDim2_new_ret
        });
        u264[p266] = v271;
        v271:Play();
    end;

    local function setAlert(p272, p273) -- Line: 2056
        -- upvalues: makeAlert (ref), math_floor_ret34 (ref), math_floor_ret35 (ref), removeAlert (ref)
        if p273 == (p272.Alert ~= nil) then
            return;
        end;

        if p273 then
            p272.Alert = makeAlert(p272.Tile, math_floor_ret34, UDim2.new(1, -math_floor_ret35, 0, math_floor_ret35));

            return;
        end;

        removeAlert(p272.Alert, true);
        p272.Alert = nil;
    end;

    local function makePiece(p274) -- Line: 2071
        -- upvalues: u255 (copy), math_floor_ret13 (ref), HiveComboPiece (ref), Color3_fromRGB_ret3 (ref)
        local v275 = p274.Known and "Full" or (p274.Def.Hidden and "Shadow" or "Shaded");
        local v276 = HiveComboPiece.Make(p274.Def, {
            MaxWidth = u255,
            MaxHeight = u255,
            MaxCell = math_floor_ret13,
            Shadow = v275 == "Shadow"
        });

        if v275 == "Shaded" then
            v276.Obj.GroupColor3 = Color3_fromRGB_ret3;
            v276.Obj.GroupTransparency = 0.5;
        end;

        v276.Obj.AnchorPoint = Vector2.new(0.5, 0.5);
        v276.Obj.Position = UDim2.new(0.5, 0, 0.5, 0);
        v276.Obj.Parent = p274.Tile;
        p274.Piece = v276.Obj;
    end;

    local function dropPiece(p277) -- Line: 2086
        if p277.Piece then
            p277.Piece:Destroy();
            p277.Piece = nil;
        end;
    end;

    local u278 = false;

    local function fillPieces(p279) -- Line: 2095
        -- upvalues: Frame (copy), Content (copy), u261 (copy), math_max_ret13 (copy), u278 (ref), makePiece (copy), RunService (ref), fillPieces (copy)
        if not Frame.Parent then
            return;
        end;

        local Y = Content.AbsoluteWindowSize.Y;

        if Y <= 0 then
            Y = Content.Size.Y.Offset;
        end;

        local v280 = Content.CanvasPosition.Y - Frame.Position.Y.Offset;
        local v281 = v280 + Y;
        local v282 = {};
        local v283 = {};

        for _, v in ipairs(u261) do
            local math_max_ret14 = math.max(v280 - (v.Y + math_max_ret13), v.Y - v281);

            if math_max_ret14 < math_max_ret13 * 1 then
                if not v.Piece then
                    if math_max_ret14 < 0 then
                        table.insert(v282, v);
                    else
                        table.insert(v283, v);
                    end;
                end;
            elseif math_max_ret13 * 4 < math_max_ret14 and v.Piece then
                v.Piece:Destroy();
                v.Piece = nil;
            end;
        end;

        for _, v in ipairs(v283) do
            table.insert(v282, v);
        end;

        if #v282 == 0 then
            return;
        end;

        local v284 = u278 and not p279 and 0 or 8;

        for i = 1, math.min(v284, #v282) do
            makePiece(v282[i]);
            local _ = i;
        end;

        if v284 < #v282 and not u278 then
            u278 = true;
            task.spawn(function() -- Line: 2160
                -- upvalues: RunService (ref), u278 (ref), fillPieces (ref)
                RunService.RenderStepped:Wait();
                u278 = false;
                fillPieces(true);
            end);
        end;
    end;

    local function arrange(p285) -- Line: 2169
        -- upvalues: math_ceil_ret (copy), place (copy), u260 (copy), u254 (copy), u261 (copy), math_max_ret13 (copy), u262 (ref), Frame3 (copy), u263 (copy), u264 (copy), math_floor_ret16 (ref), u253 (copy), u265 (ref), u250 (copy), Frame (copy), Frame2 (copy), TweenService (ref), TweenInfo_new_ret (ref), math_floor_ret14 (ref), Content (copy)
        local v286 = 0;

        for i = 0, math_ceil_ret - 1 do
            if i > 0 then
                place(u260[i], 0, v286 - u254, p285);
            end;

            local v287 = i;
            local v288 = false;

            for i2 = 0, 3 do
                local v289 = u261[v287 * 4 + i2 + 1];
                local v290;

                if v289 then
                    local v291 = i2 * math_max_ret13;
                    v289.Y = v286;
                    place(v289.Tile, v291, v286, p285);

                    if v289 == u262 and v289.Card then
                        v288 = true;
                        local v292 = Frame3;
                        local UDim2_new_ret = UDim2.new(0, v291 + u254, 0, v286 + u254);
                        local _ = u263[v292] == UDim2_new_ret;
                        u263[v292] = UDim2_new_ret;

                        if u264[v292] then
                            u264[v292]:Cancel();
                            u264[v292] = nil;
                        end;

                        v292.Position = UDim2_new_ret;
                        v290 = i2;
                    else
                        v290 = i2;
                    end;
                else
                    v290 = i2;
                end;
            end;

            v286 = v286 + math_max_ret13;

            if v288 then
                local Obj = u262.Card.Obj;
                local UDim2_new_ret = UDim2.new(0, u254, 0, v286);
                local _ = u263[Obj] == UDim2_new_ret;
                u263[Obj] = UDim2_new_ret;

                if u264[Obj] then
                    u264[Obj]:Cancel();
                    u264[Obj] = nil;
                end;

                Obj.Position = UDim2_new_ret;
                v286 = v286 + u262.Card.Height + math_floor_ret16;
            end;
        end;

        local UDim2_new_ret = UDim2.new(0, u253, 0, v286);

        if u265 then
            u265:Cancel();
            u265 = nil;
        end;

        if p285 or not (u250.IsOpen and Frame.Parent) then
            Frame2.Size = UDim2_new_ret;
        else
            u265 = TweenService:Create(Frame2, TweenInfo_new_ret, {
                Size = UDim2_new_ret
            });
            u265:Play();
        end;

        local v293 = v286 + math_floor_ret14;
        local v294 = u250;
        Frame.Size = UDim2.new(0, v294.RowSize.X.Offset - v294.ScrollBarThickness, 0, v293);

        if Frame.Parent then
            Content.CanvasSize = UDim2.new(1, 0, 0, (math.max(Frame.Position.Y.Offset + v293 + u250.RowPadY, Content.AbsoluteSize.Y + 1)));
        end;
    end;

    local function setExpanded(p295, p296) -- Line: 2242
        -- upvalues: u231 (ref), u262 (ref), u263 (copy), u251 (copy), makeCard (ref), u253 (copy), math_max_ret5 (ref), Frame2 (copy), Frame3 (copy), arrange (copy), Frame (copy), math_floor_ret16 (ref), Content (copy), fillPieces (copy)
        if u231 and (u231.Entry == p295 and u231) then
            local v297 = u231;
            u231 = nil;
            v297.Connection:Disconnect();
            v297.Box:Destroy();
        end;

        if u262 and u262.Card then
            u263[u262.Card.Obj] = nil;
            u262.Card.Obj:Destroy();
            u262.Card = nil;
        end;

        u262 = p295;
        local v298;

        if p295 then
            v298 = p295.Def.Name or nil;
        else
            v298 = nil;
        end;

        u251.OpenName = v298;

        if p295 then
            p295.Card = makeCard(p295, u253 - math_max_ret5);
            p295.Card.Obj.Parent = Frame2;
        end;

        Frame3.Visible = p295 ~= nil;
        arrange(p296);

        if p295 and (Frame.Parent and not p296) then
            local v299 = Frame.Position.Y.Offset + p295.Card.Obj.Position.Y.Offset + p295.Card.Height + math_floor_ret16;
            local Y = Content.AbsoluteWindowSize.Y;

            if Y > 0 and Content.CanvasPosition.Y + Y < v299 then
                Content.CanvasPosition = Vector2.new(0, v299 - Y);
            end;
        end;

        fillPieces();
    end;

    for _, v in ipairs(v259) do
        local u300 = {
            Look = nil,
            Tile = nil,
            Piece = nil,
            Card = nil,
            Y = 0,
            Def = v,
            Known = v256[v.Name] == true
        };
        u300.Look = u300.Known and "Full" or (v.Hidden and "Shadow" or "Shaded");
        local TextButton = Instance.new("TextButton");
        TextButton.Name = v.Name;
        TextButton.AutoButtonColor = false;
        TextButton.BackgroundTransparency = 1;
        TextButton.BorderSizePixel = 0;
        TextButton.Text = "";
        TextButton.Size = UDim2.new(0, math_max_ret13, 0, math_max_ret13);
        TextButton.Parent = Frame2;
        u300.Tile = TextButton;
        local v301 = v258[v.Name] == true;

        if v301 ~= (u300.Alert ~= nil) then
            if v301 then
                u300.Alert = makeAlert(u300.Tile, math_floor_ret34, UDim2.new(1, -math_floor_ret35, 0, math_floor_ret35));
            else
                removeAlert(u300.Alert, true);
                u300.Alert = nil;
            end;
        end;

        TextButton.MouseButton1Click:Connect(function() -- Line: 2303
            -- upvalues: u262 (ref), u300 (copy), u231 (ref), u263 (copy), u251 (copy), Frame3 (copy), arrange (copy), fillPieces (copy), showHover (ref), u250 (copy), Content (copy), setExpanded (copy), v (copy), HiveCombos (ref), ClientStatCache (ref), u142 (ref), removeAlert (ref), u48 (ref), updateButtonAlert (ref), popIcon (ref), flyToEggsTab (ref), Events (ref)
            if u262 ~= u300 then
                setExpanded(u300, false);
                local v302 = v;
                local v303;

                if HiveCombos.DiscoveryRewardsEnabled and (type(v302.DiscoveryReward) == "table" and HiveCombos.RewardCanBeGivenNow(v302.DiscoveryReward)) then
                    local Name = v302.Name;
                    local v304 = ClientStatCache:Get();

                    if v304 then
                        v304 = v304.HiveCombos;
                    end;

                    local v305;

                    if type(v304) == "table" then
                        v305 = v304.Discovered;
                    else
                        v305 = false;
                    end;

                    if type(v305) == "table" then
                        v303 = table.find(v305, Name) ~= nil;
                    else
                        v303 = false;
                    end;

                    if v303 then
                        local Name2 = v302.Name;
                        local v306 = ClientStatCache:Get();

                        if v306 then
                            v306 = v306.HiveCombos;
                        end;

                        local v307;

                        if type(v306) == "table" then
                            v307 = v306.Rewarded;
                        else
                            v307 = false;
                        end;

                        local v308;

                        if type(v307) == "table" then
                            v308 = table.find(v307, Name2) ~= nil;
                        else
                            v308 = false;
                        end;

                        v303 = not v308;
                    end;
                else
                    v303 = false;
                end;

                if v303 then
                    v303 = not u142[v.Name];
                end;

                if u300.Alert or v303 then
                    if u300.Alert then
                        local v309 = u300;

                        if v309.Alert ~= nil ~= false then
                            removeAlert(v309.Alert, true);
                            v309.Alert = nil;
                        end;

                        u48[v.Name] = true;
                        updateButtonAlert();
                    end;

                    if v303 and (u300.Card and u300.Card.Reward) then
                        local Name = v.Name;
                        local Reward = u300.Card.Reward;

                        if not u142[Name] then
                            u142[Name] = true;
                            task.spawn(function() -- Line: 1592
                                -- upvalues: Reward (copy), popIcon (ref), Name (copy), ClientStatCache (ref), flyToEggsTab (ref), u142 (ref)
                                local success, result = pcall(function() -- Line: 1594
                                    -- upvalues: Reward (ref), popIcon (ref), Name (ref), ClientStatCache (ref), flyToEggsTab (ref)
                                    task.wait(0.2);

                                    if not Reward.Obj:IsDescendantOf(game) then
                                        return;
                                    end;

                                    popIcon(Reward.Icon);
                                    local v310 = 0;

                                    while true do
                                        local v311 = Name;
                                        local v312 = ClientStatCache:Get();

                                        if v312 then
                                            v312 = v312.HiveCombos;
                                        end;

                                        local v313;

                                        if type(v312) == "table" then
                                            v313 = v312.Rewarded;
                                        else
                                            v313 = false;
                                        end;

                                        local v314;

                                        if type(v313) == "table" then
                                            v314 = table.find(v313, v311) ~= nil;
                                        else
                                            v314 = false;
                                        end;

                                        if v314 or v310 >= 3 then
                                            local v315 = Name;
                                            local v316 = ClientStatCache:Get();

                                            if v316 then
                                                v316 = v316.HiveCombos;
                                            end;

                                            local v317;

                                            if type(v316) == "table" then
                                                v317 = v316.Rewarded;
                                            else
                                                v317 = false;
                                            end;

                                            local v318;

                                            if type(v317) == "table" then
                                                v318 = table.find(v317, v315) ~= nil;
                                            else
                                                v318 = false;
                                            end;

                                            if not v318 then
                                                return;
                                            end;

                                            if not Reward.Obj:IsDescendantOf(game) then
                                                return;
                                            end;

                                            pcall(flyToEggsTab, Reward.Icon);
                                            Reward.SetChecked(true, false);

                                            return;
                                        end;

                                        v310 = v310 + task.wait(0.05);
                                    end;
                                end);
                                u142[Name] = nil;

                                if not success then
                                    warn("HiveComboMenu: the giving of a Discovery Reward wasn\'t shown: " .. tostring(result));
                                end;
                            end);
                        end;
                    end;

                    task.spawn(function() -- Line: 2333
                        -- upvalues: Events (ref), v (ref)
                        local success, result = pcall(Events.ClientCall, "HiveComboOpened", v.Name);

                        if not success then
                            warn("HiveComboMenu could not tell the server a combo was opened: " .. tostring(result));
                        end;
                    end);
                end;

                return;
            end;

            if u231 and (u231.Entry == nil and u231) then
                local v319 = u231;
                u231 = nil;
                v319.Connection:Disconnect();
                v319.Box:Destroy();
            end;

            if u262 and u262.Card then
                u263[u262.Card.Obj] = nil;
                u262.Card.Obj:Destroy();
                u262.Card = nil;
            end;

            u262 = nil;
            u251.OpenName = nil;
            Frame3.Visible = false;
            arrange(false);
            fillPieces();
            showHover(u300, u250, Content);
        end);
        TextButton.MouseEnter:Connect(function() -- Line: 2345
            -- upvalues: u262 (ref), u300 (copy), showHover (ref), u250 (copy), Content (copy)
            if u262 ~= u300 then
                showHover(u300, u250, Content);
            end;
        end);
        TextButton.MouseLeave:Connect(function() -- Line: 2351
            -- upvalues: u231 (ref), u300 (copy)
            if u231 and u231.Entry == u300 then
                if not u231 then
                    return;
                end;

                local v320 = u231;
                u231 = nil;
                v320.Connection:Disconnect();
                v320.Box:Destroy();
            end;
        end);
        table.insert(u261, u300);
    end;

    local v321 = nil;

    for _, v in ipairs(u261) do
        if v.Def.Name == u251.OpenName then
            v321 = v;
        end;
    end;

    setExpanded(v321, true);

    function u251.OpenCard(p322) -- Line: 2373
        -- upvalues: u261 (copy), setExpanded (copy), u231 (ref), u262 (ref), u263 (copy), u251 (copy), Frame3 (copy), arrange (copy), fillPieces (copy)
        for _, v in ipairs(u261) do
            if v.Def.Name == p322 then
                setExpanded(v, false);

                return true;
            end;
        end;

        if u231 and (u231.Entry == nil and u231) then
            local v323 = u231;
            u231 = nil;
            v323.Connection:Disconnect();
            v323.Box:Destroy();
        end;

        if u262 and u262.Card then
            u263[u262.Card.Obj] = nil;
            u262.Card.Obj:Destroy();
            u262.Card = nil;
        end;

        u262 = nil;
        u251.OpenName = nil;
        Frame3.Visible = false;
        arrange(false);
        fillPieces();

        return false;
    end;

    u251.Content = Content;

    function u251.Refresh() -- Line: 2386
        -- upvalues: Frame (copy), u262 (ref), u142 (ref), ClientStatCache (ref), getKnownText (ref), u257 (ref), getKnown (ref), getUnopened (ref), u261 (copy), setExpanded (copy), u231 (ref), makeAlert (ref), math_floor_ret34 (ref), math_floor_ret35 (ref), removeAlert (ref), u251 (copy), fillPieces (copy)
        if not Frame.Parent then
            return;
        end;

        if u262 and (u262.Card and (u262.Card.Reward and not u142[u262.Def.Name])) then
            local SetChecked = u262.Card.Reward.SetChecked;
            local Name = u262.Def.Name;
            local v324 = ClientStatCache:Get();

            if v324 then
                v324 = v324.HiveCombos;
            end;

            local v325;

            if type(v324) == "table" then
                v325 = v324.Rewarded;
            else
                v325 = false;
            end;

            local v326;

            if type(v325) == "table" then
                v326 = table.find(v325, Name) ~= nil;
            else
                v326 = false;
            end;

            SetChecked(v326, true);
        end;

        local v327 = getKnownText();

        if v327 == u257 then
            return;
        end;

        u257 = v327;
        local v328, v329 = getKnown();
        local v330 = getUnopened();

        for _, v in ipairs(u261) do
            local v331 = v328[v.Def.Name] == true;
            local v332 = v331 and "Full" or (v.Def.Hidden and "Shadow" or "Shaded");

            if v331 ~= v.Known or v332 ~= v.Look then
                v.Known = v331;
                v.Look = v332;

                if v.Piece then
                    v.Piece:Destroy();
                    v.Piece = nil;
                end;

                if v.Tile then
                    v.Tile.Name = v.Def.Name;
                end;

                if v == u262 then
                    setExpanded(v, true);
                end;

                if u231 and (u231.Entry == v and u231) then
                    local v333 = u231;
                    u231 = nil;
                    v333.Connection:Disconnect();
                    v333.Box:Destroy();
                end;
            end;

            local v334 = v330[v.Def.Name] == true;

            if v334 ~= (v.Alert ~= nil) then
                if v334 then
                    v.Alert = makeAlert(v.Tile, math_floor_ret34, UDim2.new(1, -math_floor_ret35, 0, math_floor_ret35));
                else
                    removeAlert(v.Alert, true);
                    v.Alert = nil;
                end;
            end;
        end;

        if u251.SetCount then
            u251.SetCount(v329);
        end;

        fillPieces();
    end;

    local Y = Content.CanvasPosition.Y;
    local u335 = 0;
    local u337 = Content:GetPropertyChangedSignal("CanvasPosition"):Connect(function() -- Line: 2443
        -- upvalues: u335 (ref), Content (copy), Y (ref), math_max_ret13 (copy), fillPieces (copy)
        u335 = u335 + 1;
        local u336 = u335;
        local Y2 = Content.CanvasPosition.Y;
        local math_abs_ret = math.abs(Y2 - Y);
        Y = Y2;

        if math_abs_ret <= math_max_ret13 * 1.5 then
            fillPieces();

            return;
        end;

        task.delay(0.1, function() -- Line: 2455
            -- upvalues: u336 (copy), u335 (ref), fillPieces (ref)
            if u336 == u335 then
                fillPieces();
            end;
        end);
    end);
    Frame.Destroying:Connect(function() -- Line: 2464
        -- upvalues: u337 (copy), u231 (ref)
        u337:Disconnect();

        if not u231 then
            return;
        end;

        local v338 = u231;
        u231 = nil;
        v338.Connection:Disconnect();
        v338.Box:Destroy();
    end);
    task.defer(fillPieces);

    return Frame;
end;

local u339 = 0;
local u340 = nil;
local u341 = nil;

function v1.GetMenu() -- Line: 2485
    -- upvalues: u340 (ref)
    return u340;
end;

function v1.ShowCard(p342) -- Line: 2490
    -- upvalues: u340 (ref), u341 (ref)
    if not (u340 and (u340.IsOpen and (u341 and u341.OpenCard))) then
        return nil;
    end;

    u341.OpenCard(p342);

    return u341.Content;
end;

function v1.GetScroller() -- Line: 2498
    -- upvalues: u340 (ref), u341 (ref)
    if u340 and (u340.IsOpen and u341) then
        return u341.Content;
    end;

    return nil;
end;

function v1.AddTo(u343) -- Line: 2505
    -- upvalues: HiveCombos (copy), Menus (copy), u6 (copy), u7 (copy), Translate (copy), math_floor_ret10 (copy), TileScale (copy), makeDescriptionRow (copy), math_max_ret3 (copy), makeCountRow (copy), makeGrid (copy), u340 (ref), u341 (ref), u339 (ref), updateButtonAlert (copy), makeOpenRow (copy)
    if not HiveCombos.Enabled then
        return;
    end;

    local u344 = Menus.Make("Hive Combos", u6);
    u344.HasTab = false;
    u344.BackgroundTransparency = 0;
    u344.ContentColor = u7;
    u344.BlockMouse = true;
    u344.ForceVerticalScrollBarVisible = true;
    local u345 = {
        OpenName = nil,
        SetCount = nil,
        Refresh = nil
    };
    u344.AddRow(function() -- Line: 2533
        -- upvalues: u6 (ref), Translate (ref)
        return {
            TitleBar = {
                Color = u6,
                Name = Translate("Hive Combos")
            }
        };
    end);
    u344.AddRow(function() -- Line: 2537
        -- upvalues: u344 (copy), math_floor_ret10 (ref), TileScale (ref), makeDescriptionRow (ref)
        local v346 = u344;
        local v347 = v346.RowSize.X.Offset - v346.ScrollBarThickness;
        local math_floor_ret47 = math.floor((v347 - math_floor_ret10 * 2) / 4);
        local math_floor_ret48 = math.floor(24 * TileScale + 0.5);
        local v348 = math.max(math_floor_ret47, math_floor_ret48) * 4;

        return makeDescriptionRow(u344, v348, (math.floor((v347 - v348) / 2)));
    end);
    u344.AddRow(function() -- Line: 2543
        -- upvalues: u344 (copy), math_floor_ret10 (ref), TileScale (ref), makeDescriptionRow (ref), math_max_ret3 (ref)
        local v349 = u344;
        local v350 = v349.RowSize.X.Offset - v349.ScrollBarThickness;
        local math_floor_ret47 = math.floor((v350 - math_floor_ret10 * 2) / 4);
        local math_floor_ret48 = math.floor(24 * TileScale + 0.5);
        local v351 = math.max(math_floor_ret47, math_floor_ret48) * 4;

        return makeDescriptionRow(u344, v351, math.floor((v350 - v351) / 2), "(Note: Combos may be changed and rebalanced in updates)", "HiveCombosUpdatesNote", math_max_ret3);
    end);
    u344.AddRow(function() -- Line: 2549
        -- upvalues: u344 (copy), math_floor_ret10 (ref), TileScale (ref), makeCountRow (ref), u345 (copy)
        local v352 = u344;
        local v353 = v352.RowSize.X.Offset - v352.ScrollBarThickness;
        local math_floor_ret47 = math.floor((v353 - math_floor_ret10 * 2) / 4);
        local math_floor_ret48 = math.floor(24 * TileScale + 0.5);
        local v354 = math.max(math_floor_ret47, math_floor_ret48) * 4;

        return makeCountRow(u344, u345, v354, (math.floor((v353 - v354) / 2)));
    end);
    u344.AddRow(function() -- Line: 2554
        -- upvalues: makeGrid (ref), u344 (copy), u345 (copy)
        return makeGrid(u344, u345);
    end);
    local u355 = 0;
    u344.DoOnOpen(function() -- Line: 2561
        -- upvalues: u355 (ref), u344 (copy), u345 (copy)
        u355 = u355 + 1;
        local u356 = u355;
        task.spawn(function() -- Line: 2566
            -- upvalues: u356 (copy), u355 (ref), u344 (ref), u345 (ref)
            while true do
                task.wait(0.5);

                if u356 ~= u355 or not u344.IsOpen then
                    break;
                end;

                if u345.Refresh then
                    u345.Refresh();
                end;
            end;
        end);
    end);
    u344.DoOnClose(function() -- Line: 2581
        -- upvalues: u355 (ref), u345 (copy)
        u355 = u355 + 1;
        u345.OpenName = nil;
    end);
    u343.AddChild(u344);
    u340 = u344;
    u341 = u345;
    u339 = u339 + 1;
    local u357 = u339;
    task.spawn(function() -- Line: 2597
        -- upvalues: u357 (copy), u339 (ref), updateButtonAlert (ref), u343 (copy)
        local v358 = 0;
        local v359 = 0;

        while true do
            task.wait(1);

            if u357 ~= u339 then
                break;
            end;

            local success, result = pcall(updateButtonAlert);
            local v360 = success and tonumber(result) or 0;
            v358 = v358 + 1;

            if v360 > 0 and (v359 < v360 or v358 >= 5) then
                pcall(function() -- Line: 2618
                    -- upvalues: u343 (ref)
                    if not (u343.AlertOn or u343.IsOpen) then
                        u343.Alert();
                    end;
                end);
                v358 = 0;
            end;

            v359 = v360;
        end;
    end);
    u343.AddRow(function() -- Line: 2632
        -- upvalues: makeOpenRow (ref), u344 (copy)
        return makeOpenRow(function() -- Line: 2633
            -- upvalues: u344 (ref)
            u344.Open();
        end);
    end, {
        Center = true
    });
end;

return v1;