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

local function px(p2) -- Line: 116
    -- upvalues: TileScale (copy)
    return math.floor(p2 * TileScale + 0.5);
end;

local function textPx(p3) -- Line: 120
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
local math_floor_ret5 = math.floor(33 * TileScale + 0.5);
local math_floor_ret6 = math.floor(8 * TileScale + 0.5);
local math_floor_ret7 = math.floor(18 * TileScale + 0.5);
local math_max_ret3 = math.max(8, math_floor_ret7);
local math_floor_ret8 = math.floor(8 * TileScale + 0.5);
local math_floor_ret9 = math.floor(13 * TileScale + 0.5);
local math_floor_ret10 = math.floor(8 * TileScale + 0.5);
local v9 = math.floor(2 * TileScale + 0.5) * 2;
local math_max_ret4 = math.max(2, v9);
local math_floor_ret11 = math.floor(5 * TileScale + 0.5);
local math_floor_ret12 = math.floor(34 * TileScale + 0.5);
local math_floor_ret13 = math.floor(4 * TileScale + 0.5);
local math_floor_ret14 = math.floor(6 * TileScale + 0.5);
local math_floor_ret15 = math.floor(4 * TileScale + 0.5);
local math_floor_ret16 = math.floor(8 * TileScale + 0.5);
local math_floor_ret17 = math.floor(6 * TileScale + 0.5);
local math_floor_ret18 = math.floor(40 * TileScale + 0.5);
local math_floor_ret19 = math.floor(104 * TileScale + 0.5);
local math_floor_ret20 = math.floor(6 * TileScale + 0.5);
local math_floor_ret21 = math.floor(24 * TileScale + 0.5);
local math_floor_ret22 = math.floor(20 * TileScale + 0.5);
local math_max_ret5 = math.max(8, math_floor_ret22);
local math_floor_ret23 = math.floor(13 * TileScale + 0.5);
local math_max_ret6 = math.max(8, math_floor_ret23);
local math_floor_ret24 = math.floor(4 * TileScale + 0.5);
local math_floor_ret25 = math.floor(22 * TileScale + 0.5);
local math_max_ret7 = math.max(8, math_floor_ret25);
local math_floor_ret26 = math.floor(4 * TileScale + 0.5);
local math_floor_ret27 = math.floor(30 * TileScale + 0.5);
local math_floor_ret28 = math.floor(4 * TileScale + 0.5);
local math_floor_ret29 = math.floor(4 * TileScale + 0.5);
local math_floor_ret30 = math.floor(6 * TileScale + 0.5);
local math_floor_ret31 = math.floor(17 * TileScale + 0.5);
local math_max_ret8 = math.max(8, math_floor_ret31);
local math_floor_ret32 = math.floor(20 * TileScale + 0.5);
local Color3_fromRGB_ret3 = Color3.fromRGB(215, 218, 223);
local Color3_fromRGB_ret4 = Color3.fromRGB(70, 80, 90);
local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

local function newFrame(p10, p11) -- Line: 323
    local Frame = Instance.new("Frame");
    Frame.Name = p10;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p11;

    return Frame;
end;

local function newLabel(p12, p13, p14, p15) -- Line: 332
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

local function giveRowsRoom(p16) -- Line: 346
    local math_ceil_ret = math.ceil(p16.TextSize * 1);

    if math_ceil_ret <= 0 then
        return;
    end;

    p16.TextYAlignment = Enum.TextYAlignment.Center;
    p16.Position = p16.Position - UDim2.new(0, 0, 0, math_ceil_ret);
    p16.Size = p16.Size + UDim2.new(0, 0, 0, math_ceil_ret * 2);
end;

local function addCorner(p17, p18) -- Line: 361
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p18);
    UICorner.Parent = p17;

    return UICorner;
end;

local function measure(p19, p20, p21) -- Line: 368
    -- upvalues: TextService (copy)
    return TextService:GetTextSize(p19, p20, p21, Vector2.new(100000, 100000)).X;
end;

local function fitText(p22, p23, p24, p25, p26) -- Line: 372
    -- upvalues: TextService (copy)
    while p25 < p24 and p26 < TextService:GetTextSize(p23, p24, p22.Font, Vector2.new(100000, 100000)).X do
        p24 = p24 - 1;
    end;

    p22.Text = p23;
    p22.TextSize = p24;
    p22.TextScaled = p26 < TextService:GetTextSize(p23, p24, p22.Font, Vector2.new(100000, 100000)).X;
end;

local function onPress(p27, u28) -- Line: 388
    local u29 = false;
    p27.MouseButton1Click:Connect(function() -- Line: 394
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

local function getVisibleWidth(p30) -- Line: 404
    return p30.RowSize.X.Offset - p30.ScrollBarThickness;
end;

local function addHex(p31, p32, p33, p34, p35) -- Line: 409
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

local function getKnown() -- Line: 431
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

local function getKnownText() -- Line: 487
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
local math_floor_ret33 = math.floor(18 * TileScale + 0.5);
local math_floor_ret34 = math.floor(15 * TileScale + 0.5);
local math_floor_ret35 = math.floor(19 * TileScale + 0.5);
local math_floor_ret36 = math.floor(8 * TileScale + 0.5);
local TweenInfo_new_ret2 = TweenInfo.new(0.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local u48 = {};

local function getUnopened() -- Line: 587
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

local function makeAlert(p52, p53, p54) -- Line: 610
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

local function removeAlert(u55, p56) -- Line: 631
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
    v57.Completed:Connect(function() -- Line: 649
        -- upvalues: u55 (copy)
        u55:Destroy();
    end);
    v57:Play();
end;

local u58 = nil;
local u59 = nil;

local function updateButtonAlert() -- Line: 659
    -- upvalues: getUnopened (copy), u59 (ref), u58 (ref), makeAlert (copy), math_floor_ret35 (copy), math_floor_ret36 (copy), removeAlert (copy)
    local _, v60 = getUnopened();

    if u59 and (not u58 or u59.Parent ~= u58) then
        u59 = nil;
    end;

    if not (u58 and u58.Parent) then
        return v60;
    end;

    if v60 > 0 and not u59 then
        u59 = makeAlert(u58, math_floor_ret35, UDim2.new(1, -math_floor_ret36, 0, math_floor_ret36));

        return v60;
    end;

    if v60 <= 0 and u59 then
        removeAlert(u59);
        u59 = nil;
    end;

    return v60;
end;

local function makeButtonIcon(p61, p62) -- Line: 686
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

local function makeOpenRow(u67) -- Line: 712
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
    ButtonTop.MouseButton1Click:Connect(function() -- Line: 394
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

local function getShapeCells(p75) -- Line: 780
    -- upvalues: HiveCombos (copy)
    local v76 = {};

    for i, v in ipairs(p75.Slots) do
        local v77 = v[1];
        v76[i] = { v77, (HiveCombos.GetSlotHeight(v[1], v[2]) - v77 + 1) / 2 };
    end;

    return v76;
end;

local function turnCells(p78, p79, p80) -- Line: 799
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

local function getCellsKey(p86) -- Line: 820
    table.sort(p86, function(p87, p88) -- Line: 825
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

local function getSpread(p90) -- Line: 839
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

local function getOrderedDefs() -- Line: 857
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

    table.sort(v95, function(p104, p105) -- Line: 894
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

local function makeDescriptionRow(p106, p107, p108) -- Line: 915
    -- upvalues: Translate (copy), math_floor_ret4 (copy), TextService (copy), math_max_ret2 (copy), Highway (copy), Color3_fromRGB_ret (copy), giveRowsRoom (copy)
    local v109 = Translate("Hive Combos are special arrangements of 3 or more specific bees in the hive. These grant special bonuses to your entire swarm!");
    local v110 = p107 - math_floor_ret4 * 2;
    local Y = TextService:GetTextSize(v109, math_max_ret2, Highway, Vector2.new(v110 - 2, 100000)).Y;
    local Frame = Instance.new("Frame");
    Frame.Name = "HiveCombosDescription";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.Size = UDim2.new(0, p106.RowSize.X.Offset - p106.ScrollBarThickness, 0, Y);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Description";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret2;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = Frame;
    TextLabel.Position = UDim2.new(0, p108 + math_floor_ret4, 0, 0);
    TextLabel.Size = UDim2.new(0, v110, 0, Y);
    TextLabel.TextWrapped = true;
    TextLabel.Text = v109;
    giveRowsRoom(TextLabel);

    return Frame;
end;

local function makeCountRow(p111, p112, u113, p114) -- Line: 942
    -- upvalues: math_floor_ret5 (copy), u6 (copy), math_floor_ret6 (copy), Highway (copy), math_max_ret3 (copy), Color3_fromRGB_ret (copy), fitText (copy), Translate (copy), HiveCombos (copy), TileScale (copy), math_floor_ret8 (copy), getKnown (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "HiveCombosCount";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.Size = UDim2.new(0, p111.RowSize.X.Offset - p111.ScrollBarThickness, 0, math_floor_ret5);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Panel";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = u6;
    Frame2.Position = UDim2.new(0, p114, 0, 0);
    Frame2.Size = UDim2.new(0, u113, 1, 0);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret6);
    UICorner.Parent = Frame2;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Count";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret3;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = Frame2;
    TextLabel.Size = UDim2.new(1, 0, 1, 0);

    function p112.SetCount(p115) -- Line: 958
        -- upvalues: TextLabel (copy), fitText (ref), Translate (ref), HiveCombos (ref), math_max_ret3 (ref), TileScale (ref), u113 (copy), math_floor_ret8 (ref)
        if not TextLabel.Parent then
            return;
        end;

        local string_format_ret = string.format(Translate("You\'ve Discovered %d of %d Hive Combos"), p115, #HiveCombos.GetAll());
        local math_floor_ret37 = math.floor(10 * TileScale + 0.5);
        fitText(TextLabel, string_format_ret, math_max_ret3, math.max(8, math_floor_ret37), u113 - math_floor_ret8 * 2);
    end;

    local _, v116 = getKnown();
    p112.SetCount(v116);

    return Frame;
end;

local function getLook(p117, p118) -- Line: 974
    return p118 and "Full" or (p117.Hidden and "Shadow" or "Shaded");
end;

local function getShownName(p119, p120) -- Line: 990
    -- upvalues: Translate (copy)
    if p120 == "Shaded" then
        return Translate("???");
    end;

    return Translate(p119.DisplayName or p119.Name);
end;

local function makeLookPiece(p121, p122, p123) -- Line: 1003
    -- upvalues: HiveComboPiece (copy), Color3_fromRGB_ret3 (copy)
    p123.Shadow = p122 == "Shadow";
    local v124 = HiveComboPiece.Make(p121, p123);

    if p122 == "Shaded" then
        v124.Obj.GroupColor3 = Color3_fromRGB_ret3;
        v124.Obj.GroupTransparency = 0.5;
    end;

    return v124;
end;

local function getMutationName(p125) -- Line: 1026
    -- upvalues: BeeMutations (copy)
    local v126 = nil;
    local v127 = nil;

    for i, v in pairs(BeeMutations.GetMutationTypes()) do
        if v.Group == p125 and (v.DisplayName and (not v126 or i < v126)) then
            v127 = v.DisplayName;
            v126 = i;
        end;
    end;

    return v127 or p125;
end;

local function getMutationColor(p128) -- Line: 1045
    -- upvalues: BeeMutations (copy)
    local v129 = nil;
    local v130 = nil;

    for i, v in pairs(BeeMutations.GetMutationTypes()) do
        if v.Group == p128 and (typeof(v.Color) == "Color3" and (not v129 or i < v129)) then
            v130 = v.Color;
            v129 = i;
        end;
    end;

    return v130;
end;

local function getMutationLine(p131) -- Line: 1064
    -- upvalues: getMutationName (copy), Translate (copy), Color3_fromRGB_ret (copy), getMutationColor (copy), Color3_fromRGB_ret4 (copy)
    if type(p131.Mutation) ~= "string" or p131.Mutation == "" then
        return nil;
    end;

    local v132 = getMutationName(p131.Mutation);
    local v133 = {
        Kind = "Level",
        Negative = false,
        Translated = true,
        Plain = true,
        Text = Translate(string.format("Requires %s Mutations", v132)),
        Color = Color3_fromRGB_ret
    };
    local v134 = getMutationColor(p131.Mutation);

    if v134 and string.find(v133.Text, v132, 1, true) then
        v133.Word = v132;
        v133.WordColor = v134;
        v133.WordOutline = Color3_fromRGB_ret4;
    end;

    return v133;
end;

local function getCardLines(p135) -- Line: 1095
    -- upvalues: HiveComboText (copy), getMutationLine (copy)
    local Lines = HiveComboText.GetLines(p135, false);
    local v136 = getMutationLine(p135);

    if v136 then
        local v137 = 1;

        while Lines[v137] and (Lines[v137].Kind == "Level" or Lines[v137].Kind == "Locked") do
            v137 = v137 + 1;
        end;

        table.insert(Lines, v137, v136);
    end;

    return Lines;
end;

local math_floor_ret37 = math.floor(62 * TileScale + 0.5);
local math_floor_ret38 = math.floor(6 * TileScale + 0.5);
local math_floor_ret39 = math.floor(15 * TileScale + 0.5);
local math_max_ret9 = math.max(8, math_floor_ret39);
local math_floor_ret40 = math.floor(9 * TileScale + 0.5);
local math_max_ret10 = math.max(8, math_floor_ret40);
local math_floor_ret41 = math.floor(3 * TileScale + 0.5);
local math_floor_ret42 = math.floor(44 * TileScale + 0.5);
local math_floor_ret43 = math.floor(6 * TileScale + 0.5);
local math_floor_ret44 = math.floor(16 * TileScale + 0.5);
local math_max_ret11 = math.max(8, math_floor_ret44);
local math_floor_ret45 = math.floor(3 * TileScale + 0.5);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 250, 232);
local Color3_fromRGB_ret6 = Color3.fromRGB(53, 48, 15);
local Color3_fromRGB_ret7 = Color3.fromRGB(31, 181, 14);
local TweenInfo_new_ret4 = TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out);
local TweenInfo_new_ret5 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut);
local u138 = {};
local u139 = nil;

local function isOnList(p140, p141) -- Line: 1217
    -- upvalues: ClientStatCache (copy)
    local v142 = ClientStatCache:Get();

    if v142 then
        v142 = v142.HiveCombos;
    end;

    local v143;

    if type(v142) == "table" then
        v143 = v142[p140];
    else
        v143 = false;
    end;

    local v144;

    if type(v143) == "table" then
        v144 = table.find(v143, p141) ~= nil;
    else
        v144 = false;
    end;

    return v144;
end;

local function getReward(p145) -- Line: 1230
    -- upvalues: HiveCombos (copy)
    if not HiveCombos.DiscoveryRewardsEnabled then
        return nil;
    end;

    local DiscoveryReward = p145.DiscoveryReward;

    if type(DiscoveryReward) ~= "table" then
        return nil;
    end;

    local success, result = pcall(function() -- Line: 1240
        -- upvalues: DiscoveryReward (copy)
        return require(game.ReplicatedStorage.ItemPackages).Icon(DiscoveryReward);
    end);

    return success and (type(result) == "string" and result ~= "") and {
        Icon = result,
        Amount = tonumber(DiscoveryReward.Amount) or 1
    } or nil;
end;

local function rewardIsDue(p146) -- Line: 1250
    -- upvalues: HiveCombos (copy), ClientStatCache (copy)
    if not HiveCombos.DiscoveryRewardsEnabled then
        return false;
    end;

    if type(p146.DiscoveryReward) ~= "table" then
        return false;
    end;

    if not HiveCombos.RewardCanBeGivenNow(p146.DiscoveryReward) then
        return false;
    end;

    local Name = p146.Name;
    local v147 = ClientStatCache:Get();

    if v147 then
        v147 = v147.HiveCombos;
    end;

    local v148;

    if type(v147) == "table" then
        v148 = v147.Discovered;
    else
        v148 = false;
    end;

    local v149;

    if type(v148) == "table" then
        v149 = table.find(v148, Name) ~= nil;
    else
        v149 = false;
    end;

    if v149 then
        local Name2 = p146.Name;
        local v150 = ClientStatCache:Get();

        if v150 then
            v150 = v150.HiveCombos;
        end;

        local v151;

        if type(v150) == "table" then
            v151 = v150.Rewarded;
        else
            v151 = false;
        end;

        local v152;

        if type(v151) == "table" then
            v152 = table.find(v151, Name2) ~= nil;
        else
            v152 = false;
        end;

        v149 = not v152;
    end;

    return v149;
end;

local function makeReward(p153, p154) -- Line: 1265
    -- upvalues: Translate (copy), TextService (copy), Highway (copy), math_floor_ret37 (copy), math_max_ret9 (copy), math_max_ret10 (copy), Color3_fromRGB_ret (copy), giveRowsRoom (copy), Color3_fromRGB_ret2 (copy), math_floor_ret41 (copy), math_floor_ret42 (copy), math_floor_ret43 (copy), SourceSansBold (copy), math_max_ret11 (copy), math_floor_ret45 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret7 (copy), TweenService (copy), TweenInfo_new_ret4 (copy)
    local u155 = Translate("Discovery Reward");

    local function measureWords(p156) -- Line: 1275
        -- upvalues: TextService (ref), Highway (ref), u155 (copy), math_floor_ret37 (ref)
        local Y = TextService:GetTextSize("A", p156, Highway, Vector2.new(100000, 100000)).Y;

        return TextService:GetTextSize(u155, p156, Highway, Vector2.new(math_floor_ret37, 100000)).Y, Y;
    end;

    local v157 = math_max_ret9;
    local v158, v159 = measureWords(v157);

    while math_max_ret10 < v157 and v159 * 2 + 1 < v158 do
        v157 = v157 - 1;
        v158, v159 = measureWords(v157);
    end;

    local math_ceil_ret = math.ceil(v159 * 2);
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
    TextLabel.TextSize = v157;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = Frame;
    TextLabel.Size = UDim2.new(1, 0, 0, math_ceil_ret);
    TextLabel.TextWrapped = true;
    TextLabel.Text = u155;
    giveRowsRoom(TextLabel);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Tile";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.BackgroundTransparency = 0.5;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame2.AnchorPoint = Vector2.new(0.5, 0);
    Frame2.Position = UDim2.new(0.5, 0, 0, math_ceil_ret + math_floor_ret41);
    Frame2.Size = UDim2.new(0, math_floor_ret42, 0, math_floor_ret42);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret43);
    UICorner.Parent = Frame2;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Icon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Image = p153.Icon;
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
    TextLabel2.TextSize = math_max_ret11;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.Text = "";
    TextLabel2.AutoLocalize = false;
    TextLabel2.Parent = Frame2;
    TextLabel2.AnchorPoint = Vector2.new(1, 1);
    TextLabel2.Position = UDim2.new(1, -math_floor_ret45, 1, 0);
    TextLabel2.Size = UDim2.new(1, -math_floor_ret45 * 2, 0, math_max_ret11 + 2);
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel2.TextColor3 = Color3_fromRGB_ret5;
    TextLabel2.TextStrokeColor3 = Color3_fromRGB_ret6;
    TextLabel2.TextStrokeTransparency = 0;
    TextLabel2.Text = string.format("x%d", p153.Amount);
    TextLabel2.ZIndex = 2;
    local u160 = nil;

    local function setChecked(p161, p162) -- Line: 1332
        -- upvalues: u160 (ref), Color3_fromRGB_ret7 (ref), Frame2 (copy), TweenService (ref), TweenInfo_new_ret4 (ref)
        if p161 == (u160 ~= nil) then
            return;
        end;

        if not p161 then
            u160:Destroy();
            u160 = nil;

            return;
        end;

        local UDim2_new_ret = UDim2.new(0.7, 0, 0.7, 0);
        u160 = Instance.new("ImageLabel");
        u160.Name = "CheckMark";
        u160.BackgroundTransparency = 1;
        u160.BorderSizePixel = 0;
        u160.Image = "http://www.roblox.com/asset/?id=4919148038";
        u160.ImageColor3 = Color3_fromRGB_ret7;
        u160.AnchorPoint = Vector2.new(0.5, 0.5);
        u160.Position = UDim2.new(0.5, 0, 0.5, 0);
        u160.Size = p162 and UDim2_new_ret and UDim2_new_ret or UDim2.new(0, 0, 0, 0);
        u160.ZIndex = 3;
        u160.Parent = Frame2;

        if not p162 then
            TweenService:Create(u160, TweenInfo_new_ret4, {
                Size = UDim2_new_ret
            }):Play();
        end;
    end;

    setChecked(p154 == true, true);
    local v163 = math_ceil_ret + math_floor_ret41 + math_floor_ret42;
    Frame.Size = UDim2.new(0, math_floor_ret37, 0, v163);

    return {
        Obj = Frame,
        Width = math_floor_ret37,
        Height = v163,
        Icon = ImageLabel,
        SetChecked = setChecked
    };
end;

local function swayIcon(p164) -- Line: 1374
    -- upvalues: RunService (copy)
    local v165 = 0;

    while v165 < 0.4 and p164:IsDescendantOf(game) do
        local v166 = v165 / 0.4;
        local v167;

        if v166 < 0.25 then
            local v168 = v166 / 0.25;
            v167 = v168 * -30 * v168;
        elseif v166 < 0.75 then
            local v169 = (v166 - 0.25) / 0.5;
            v167 = v169 * 60 * v169 + -30;
        else
            local v170 = (v166 - 0.75) / 0.25;
            v167 = 30 - v170 * 30 * v170;
        end;

        p164.Rotation = v167;
        v165 = v165 + RunService.RenderStepped:Wait();
    end;

    p164.Rotation = 0;
end;

local function popIcon(p171) -- Line: 1407
    -- upvalues: RunService (copy)
    local v172 = 0;

    while v172 < 0.39 and p171:IsDescendantOf(game) do
        local v173 = 0;
        local v174;

        if v172 < 0.12 then
            v174 = 1 - (1 - v172 / 0.12) ^ 2;
        elseif v172 < 0.27 then
            v173 = math.sin((v172 - 0.12) / 0.15 * 3 * 3.141592653589793) * 10;
            v174 = 1;
        else
            v174 = (1 - (v172 - 0.27) / 0.12) ^ 5;
        end;

        local v175 = 0.76 * (1 + 0.30000000000000004 * v174);
        p171.Size = UDim2.new(v175, 0, v175, 0);
        p171.Rotation = v173;
        v172 = v172 + RunService.RenderStepped:Wait();
    end;

    p171.Size = UDim2.new(0.76, 0, 0.76, 0);
    p171.Rotation = 0;
end;

local function isOnScreen(p176) -- Line: 1451
    if not p176:IsDescendantOf(game) then
        return false;
    end;

    while p176 do
        if p176:IsA("GuiObject") and not p176.Visible then
            return false;
        end;

        if p176:IsA("ScreenGui") then
            return p176.Enabled;
        end;

        p176 = p176.Parent;
    end;

    return false;
end;

local function flyToEggsTab(p177) -- Line: 1469
    -- upvalues: isOnScreen (copy), Players (copy), u139 (ref), GuiService (copy), TweenService (copy), TweenInfo_new_ret5 (copy)
    local Singleton = require(game.ReplicatedStorage.Gui.EggMenu).GetSingleton();
    local v178;

    if Singleton then
        v178 = Singleton.Tab;
    else
        v178 = Singleton;
    end;

    if v178 then
        v178 = v178:FindFirstChild("Icon") or v178;
    end;

    if not (v178 and (isOnScreen(v178) and v178.AbsoluteSize.X > 0)) then
        return;
    end;

    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    if not LocalPlayer then
        return;
    end;

    if not (u139 and u139.Parent) then
        u139 = Instance.new("ScreenGui");
        u139.Name = "HiveComboRewardFlight";
        u139.ResetOnSpawn = false;
        u139.IgnoreGuiInset = true;
        u139.DisplayOrder = 11;
        u139.Parent = LocalPlayer;
    end;

    local GuiInset = GuiService:GetGuiInset();

    local function middleOf(p179) -- Line: 1498
        -- upvalues: GuiInset (copy)
        local v180 = p179.AbsolutePosition + p179.AbsoluteSize / 2;
        local v181 = p179:FindFirstAncestorWhichIsA("ScreenGui");

        if not (v181 and v181.IgnoreGuiInset) then
            v180 = v180 + GuiInset;
        end;

        return v180;
    end;

    local v182 = p177.AbsolutePosition + p177.AbsoluteSize / 2;
    local v183 = p177:FindFirstAncestorWhichIsA("ScreenGui");

    if not (v183 and v183.IgnoreGuiInset) then
        v182 = v182 + GuiInset;
    end;

    local v184 = v178.AbsolutePosition + v178.AbsoluteSize / 2;
    local v185 = v178:FindFirstAncestorWhichIsA("ScreenGui");

    if not (v185 and v185.IgnoreGuiInset) then
        v184 = v184 + GuiInset;
    end;

    local AbsoluteSize = p177.AbsoluteSize;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "RewardCopy";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Image = p177.Image;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.new(0, v182.X, 0, v182.Y);
    ImageLabel.Size = UDim2.new(0, AbsoluteSize.X, 0, AbsoluteSize.Y);
    ImageLabel.Parent = u139;
    local v186 = TweenService:Create(ImageLabel, TweenInfo_new_ret5, {
        Position = UDim2.new(0, v184.X, 0, v184.Y),
        Size = UDim2.new(0, AbsoluteSize.X * 0.6, 0, AbsoluteSize.Y * 0.6)
    });
    v186.Completed:Connect(function() -- Line: 1525
        -- upvalues: ImageLabel (copy), Singleton (copy)
        ImageLabel:Destroy();
        pcall(function() -- Line: 1528
            -- upvalues: Singleton (ref)
            Singleton.ShakeTab();
        end);
    end);
    v186:Play();
end;

local function showRewardGiven(u187, u188) -- Line: 1537
    -- upvalues: u138 (copy), popIcon (copy), ClientStatCache (copy), flyToEggsTab (copy)
    if u138[u187] then
        return;
    end;

    u138[u187] = true;
    task.spawn(function() -- Line: 1545
        -- upvalues: u188 (copy), popIcon (ref), u187 (copy), ClientStatCache (ref), flyToEggsTab (ref), u138 (ref)
        local success, result = pcall(function() -- Line: 1547
            -- upvalues: u188 (ref), popIcon (ref), u187 (ref), ClientStatCache (ref), flyToEggsTab (ref)
            task.wait(0.2);

            if not u188.Obj:IsDescendantOf(game) then
                return;
            end;

            popIcon(u188.Icon);
            local v189 = 0;

            while true do
                local v190 = u187;
                local v191 = ClientStatCache:Get();

                if v191 then
                    v191 = v191.HiveCombos;
                end;

                local v192;

                if type(v191) == "table" then
                    v192 = v191.Rewarded;
                else
                    v192 = false;
                end;

                local v193;

                if type(v192) == "table" then
                    v193 = table.find(v192, v190) ~= nil;
                else
                    v193 = false;
                end;

                if v193 or v189 >= 3 then
                    local v194 = u187;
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

                    if not v197 then
                        return;
                    end;

                    if not u188.Obj:IsDescendantOf(game) then
                        return;
                    end;

                    pcall(flyToEggsTab, u188.Icon);
                    u188.SetChecked(true, false);

                    return;
                end;

                v189 = v189 + task.wait(0.05);
            end;
        end);
        u138[u187] = nil;

        if not success then
            warn("HiveComboMenu: the giving of a Discovery Reward wasn\'t shown: " .. tostring(result));
        end;
    end);
end;

local function makeCard(p198, p199) -- Line: 1586
    -- upvalues: u6 (copy), math_floor_ret14 (copy), math_floor_ret16 (copy), math_floor_ret17 (copy), getReward (copy), math_floor_ret37 (copy), math_floor_ret38 (copy), math_floor_ret19 (copy), math_floor_ret18 (copy), HiveComboPiece (copy), Color3_fromRGB_ret3 (copy), makeReward (copy), ClientStatCache (copy), math_floor_ret20 (copy), Color3_new_ret (copy), math_floor_ret21 (copy), math_floor_ret29 (copy), Highway (copy), math_max_ret5 (copy), Color3_fromRGB_ret (copy), math_floor_ret30 (copy), fitText (copy), Translate (copy), math_max_ret6 (copy), math_floor_ret24 (copy), Color3_fromRGB_ret2 (copy), math_max_ret8 (copy), math_floor_ret32 (copy), getCardLines (copy), SourceSansBold (copy), math_max_ret7 (copy), math_max_ret5 (copy), TextService (copy), math_floor_ret27 (copy), math_floor_ret26 (copy), HiveComboText (copy), giveRowsRoom (copy), HiveComboInfoBox (copy), math_floor_ret28 (copy)
    local Def = p198.Def;
    local v200 = Def.Name .. " Card";
    local Frame = Instance.new("Frame");
    Frame.Name = v200;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = u6;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret14);
    UICorner.Parent = Frame;
    local v201 = p199 - math_floor_ret16 * 2;
    local v202 = math_floor_ret17;
    local v203 = p198.Known and "Full" or (Def.Hidden and "Shadow" or "Shaded");
    local v204 = v203 == "Shaded";
    local v205;

    if v203 == "Shadow" then
        v205 = nil;
    else
        v205 = getReward(Def) or nil;
    end;

    local v206;

    if v205 then
        v206 = v201 - math_floor_ret37 - math_floor_ret38;
    else
        v206 = v201;
    end;

    local v207 = HiveComboPiece.Make(Def, {
        MaxWidth = v206,
        MaxHeight = math_floor_ret19,
        MaxCell = math_floor_ret18,
        Shadow = v203 == "Shadow"
    });

    if v203 == "Shaded" then
        v207.Obj.GroupColor3 = Color3_fromRGB_ret3;
        v207.Obj.GroupTransparency = 0.5;
    end;

    v207.Obj.Name = "BigPiece";
    v207.Obj.AnchorPoint = Vector2.new(0.5, 0);
    v207.Obj.Position = UDim2.new(0.5, 0, 0, v202);
    v207.Obj.Parent = Frame;
    local Height = v207.Height;
    local v208;

    if v205 then
        local Name = Def.Name;
        local v209 = ClientStatCache:Get();

        if v209 then
            v209 = v209.HiveCombos;
        end;

        local v210;

        if type(v209) == "table" then
            v210 = v209.Rewarded;
        else
            v210 = false;
        end;

        local v211;

        if type(v210) == "table" then
            v211 = table.find(v210, Name) ~= nil;
        else
            v211 = false;
        end;

        v208 = makeReward(v205, v211);
        v208.Obj.AnchorPoint = Vector2.new(1, 0);
        v208.Obj.Position = UDim2.new(1, -math_floor_ret16, 0, v202);
        v208.Obj.Parent = Frame;
        Height = math.max(v207.Height, v208.Height);
        local v212 = v201 / 2;

        if v207.Width / 2 > v212 - math_floor_ret37 - math_floor_ret38 then
            v212 = v206 / 2;
        end;

        v207.Obj.Position = UDim2.new(0, math_floor_ret16 + math.floor(v212 + 0.5), 0, v202 + math.floor((Height - v207.Height) / 2 + 0.5));
    else
        v208 = nil;
    end;

    local v213 = v202 + Height + math_floor_ret20;
    local v214;

    if v203 == "Shadow" then
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Undiscovered";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.BorderSizePixel = 0;
        TextLabel.Font = Highway;
        TextLabel.TextSize = math_max_ret8;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.Text = "";
        TextLabel.AutoLocalize = false;
        TextLabel.Parent = Frame;
        TextLabel.Position = UDim2.new(0, math_floor_ret16, 0, v213);
        TextLabel.Size = UDim2.new(0, v201, 0, math_floor_ret21);
        TextLabel.TextTransparency = 0.5;
        TextLabel.Text = Translate("(Undiscovered)");
        v214 = v213 + math_floor_ret21;
    else
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "NameBar";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        Frame2.BackgroundTransparency = 0.25;
        Frame2.BackgroundColor3 = Color3_new_ret;
        Frame2.Position = UDim2.new(0, math_floor_ret16, 0, v213);
        Frame2.Size = UDim2.new(0, v201, 0, math_floor_ret21);
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, math_floor_ret29);
        UICorner2.Parent = Frame2;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "ComboName";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.BorderSizePixel = 0;
        TextLabel.Font = Highway;
        TextLabel.TextSize = math_max_ret5;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.Text = "";
        TextLabel.AutoLocalize = false;
        TextLabel.Parent = Frame2;
        TextLabel.Position = UDim2.new(0, math_floor_ret30, 0, 0);
        TextLabel.Size = UDim2.new(1, -math_floor_ret30 * 2, 1, 0);
        local v215;

        if v203 == "Shaded" then
            v215 = Translate("???");
        else
            v215 = Translate(Def.DisplayName or Def.Name);
        end;

        fitText(TextLabel, v215, math_max_ret5, math_max_ret6, v201 - math_floor_ret30 * 2);
        local v216 = v213 + math_floor_ret21 + math_floor_ret24;
        local v217 = u6:Lerp(Color3_fromRGB_ret2, 0.5);

        if v204 then
            TextLabel.TextTransparency = 0.5;
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Undiscovered";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.BorderSizePixel = 0;
            TextLabel2.Font = Highway;
            TextLabel2.TextSize = math_max_ret8;
            TextLabel2.TextColor3 = Color3_fromRGB_ret;
            TextLabel2.Text = "";
            TextLabel2.AutoLocalize = false;
            TextLabel2.Parent = Frame;
            TextLabel2.Position = UDim2.new(0, math_floor_ret16, 0, v216);
            TextLabel2.Size = UDim2.new(0, v201, 0, math_floor_ret32);
            TextLabel2.TextTransparency = 0.5;
            TextLabel2.Text = Translate("(Undiscovered)");
            v216 = v216 + math_floor_ret32 + math_floor_ret24;
        end;

        for i, v in ipairs((getCardLines(Def))) do
            local v218 = v.Translated and v.Text or Translate(v.Text);
            local v219 = SourceSansBold;
            local v220 = math_max_ret7;

            if v.Plain then
                v219 = Highway;
                v220 = math_max_ret5;
            end;

            local v221 = TextService:GetTextSize(v218, v220, v219, Vector2.new(v201 - math_floor_ret30 * 2 - 2, 100000)).Y + math_floor_ret26 * 2;
            local math_max_ret12 = math.max(math_floor_ret27, v221);
            local Frame3 = Instance.new("Frame");
            Frame3.Name = "Line" .. i;
            Frame3.BackgroundTransparency = 1;
            Frame3.BorderSizePixel = 0;
            Frame3.Parent = Frame;
            Frame3.BackgroundTransparency = 0.5;
            Frame3.BackgroundColor3 = Color3_fromRGB_ret2;
            Frame3.Position = UDim2.new(0, math_floor_ret16, 0, v216);
            Frame3.Size = UDim2.new(0, v201, 0, math_max_ret12);
            local UICorner3 = Instance.new("UICorner");
            UICorner3.CornerRadius = UDim.new(0, math_floor_ret29);
            UICorner3.Parent = Frame3;
            local LineColors, v222 = HiveComboText.GetLineColors(v);
            local WordColor = v.WordColor;
            local WordOutline = v.WordOutline;

            if v.Plain then
                LineColors = v.Color or Color3_fromRGB_ret;
            end;

            if v204 then
                LineColors = LineColors:Lerp(v217, 0.5);
                v222 = v222:Lerp(v217, 0.5);

                if WordColor then
                    WordColor = WordColor:Lerp(v217, 0.5);
                end;

                if WordOutline then
                    WordOutline = WordOutline:Lerp(v217, 0.5);
                end;
            end;

            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Text";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.BorderSizePixel = 0;
            TextLabel2.Font = v219;
            TextLabel2.TextSize = v220;
            TextLabel2.TextColor3 = Color3_fromRGB_ret;
            TextLabel2.Text = "";
            TextLabel2.AutoLocalize = false;
            TextLabel2.Parent = Frame3;
            TextLabel2.Position = UDim2.new(0, math_floor_ret30, 0, 0);
            TextLabel2.Size = UDim2.new(1, -math_floor_ret30 * 2, 1, 0);
            TextLabel2.TextColor3 = LineColors;
            TextLabel2.TextStrokeColor3 = v222;
            TextLabel2.TextStrokeTransparency = v.Plain and 1 or 0;
            TextLabel2.TextWrapped = true;
            TextLabel2.Text = v218;
            giveRowsRoom(TextLabel2);
            local v223 = WordColor and v.Word and HiveComboInfoBox.ColorWord(v218, v.Word, WordColor, WordOutline);

            if v223 then
                TextLabel2.RichText = true;
                TextLabel2.Text = v223;
            end;

            v216 = v216 + math_max_ret12 + math_floor_ret28;
        end;

        v214 = v216 - math_floor_ret28;
    end;

    local v224 = v214 + math_floor_ret17;
    Frame.Size = UDim2.new(0, p199, 0, v224);

    return {
        Obj = Frame,
        Height = v224,
        Reward = v208
    };
end;

local u225 = px(16);
local u226 = px(6);
local u227 = nil;
local u228 = nil;

local function mouseIsIn(p229) -- Line: 1785
    -- upvalues: UserInputService (copy), GuiService (copy)
    local MouseLocation = UserInputService:GetMouseLocation();
    local v230 = p229:FindFirstAncestorWhichIsA("ScreenGui");

    if not (v230 and v230.IgnoreGuiInset) then
        MouseLocation = MouseLocation - GuiService:GetGuiInset();
    end;

    local AbsolutePosition = p229.AbsolutePosition;
    local AbsoluteSize = p229.AbsoluteSize;
    local v231;

    if MouseLocation.X >= AbsolutePosition.X and (MouseLocation.X < AbsolutePosition.X + AbsoluteSize.X and MouseLocation.Y >= AbsolutePosition.Y) then
        v231 = MouseLocation.Y < AbsolutePosition.Y + AbsoluteSize.Y;
    else
        v231 = false;
    end;

    return v231;
end;

local function hideHover() -- Line: 1804
    -- upvalues: u228 (ref)
    if not u228 then
        return;
    end;

    local v232 = u228;
    u228 = nil;
    v232.Connection:Disconnect();
    v232.Box:Destroy();
end;

local function placeHover() -- Line: 1816
    -- upvalues: UserInputService (copy), u228 (ref), u225 (copy), u226 (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v233 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1920, 1080);
    local MouseLocation = UserInputService:GetMouseLocation();
    local Width = u228.Width;
    local Height = u228.Height;
    local v234 = MouseLocation.X <= v233.X / 2 and MouseLocation.X + u225 or MouseLocation.X - u225 - Width;
    local v235 = MouseLocation.Y <= v233.Y / 2 and MouseLocation.Y + u225 or MouseLocation.Y - u225 - Height;
    local math_max_ret12 = math.max(u226, v233.X - u226 - Width);
    local math_clamp_ret = math.clamp(v234, u226, math_max_ret12);
    local math_max_ret13 = math.max(u226, v233.Y - u226 - Height);
    local math_clamp_ret2 = math.clamp(v235, u226, math_max_ret13);
    u228.Box.Position = UDim2.new(0, math.floor(math_clamp_ret + 0.5), 0, (math.floor(math_clamp_ret2 + 0.5)));
end;

local function showHover(u236, u237, u238) -- Line: 1836
    -- upvalues: u228 (ref), UserInputService (copy), u227 (ref), Players (copy), HiveComboInfoBox (copy), Translate (copy), getMutationLine (copy), RunService (copy), mouseIsIn (copy), placeHover (copy)
    if u228 then
        local v239 = u228;
        u228 = nil;
        v239.Connection:Disconnect();
        v239.Box:Destroy();
    end;

    if not UserInputService.MouseEnabled then
        return;
    end;

    if UserInputService:GetLastInputType() == Enum.UserInputType.Touch then
        return;
    end;

    if not (u227 and u227.Parent) then
        local LocalPlayer = Players.LocalPlayer;

        if LocalPlayer then
            LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
        end;

        if not LocalPlayer then
            return;
        end;

        u227 = Instance.new("ScreenGui");
        u227.Name = "HiveComboMenuBox";
        u227.ResetOnSpawn = false;
        u227.IgnoreGuiInset = true;
        u227.DisplayOrder = 10;
        u227.Parent = LocalPlayer;
    end;

    local v240 = u236.Known and "Full" or (u236.Def.Hidden and "Shadow" or "Shaded");
    local Make = HiveComboInfoBox.Make;
    local Def = u236.Def;
    local v241 = {
        Undiscovered = v240 == "Shadow",
        Shaded = v240 == "Shaded" and 0.5 or nil
    };
    local Def2 = u236.Def;
    local v242;

    if v240 == "Shaded" then
        v242 = Translate("???");
    else
        v242 = Translate(Def2.DisplayName or Def2.Name);
    end;

    v241.Name = v242;
    v241.Mutation = getMutationLine(u236.Def) or nil;
    local v243 = Make(Def, v241);
    v243.Obj.AnchorPoint = Vector2.new(0, 0);
    v243.Obj.Parent = u227;
    u228 = {
        Entry = u236,
        Box = v243.Obj,
        Width = v243.Width,
        Height = v243.Height
    };
    u228.Connection = RunService.RenderStepped:Connect(function() -- Line: 1874
        -- upvalues: u237 (copy), u236 (copy), mouseIsIn (ref), u238 (copy), u228 (ref), placeHover (ref)
        if u237.IsOpen and (u236.Tile.Parent and (mouseIsIn(u236.Tile) and mouseIsIn(u238))) then
            placeHover();

            return;
        end;

        if u228 and u228.Entry == u236 then
            if not u228 then
                return;
            end;

            local v244 = u228;
            u228 = nil;
            v244.Connection:Disconnect();
            v244.Box:Destroy();
        end;
    end);
    placeHover();
end;

local function getGridSize(p245) -- Line: 1897
    -- upvalues: math_floor_ret9 (copy), TileScale (copy)
    local v246 = p245.RowSize.X.Offset - p245.ScrollBarThickness;
    local math_floor_ret46 = math.floor((v246 - math_floor_ret9 * 2) / 4);
    local math_floor_ret47 = math.floor(24 * TileScale + 0.5);
    local math_max_ret12 = math.max(math_floor_ret46, math_floor_ret47);
    local v247 = math_max_ret12 * 4;

    return math_max_ret12, v247, math.floor((v246 - v247) / 2);
end;

local function makeGrid(u248, u249) -- Line: 1914
    -- upvalues: math_floor_ret9 (copy), TileScale (copy), math_max_ret4 (copy), math_floor_ret11 (copy), getKnown (copy), getKnownText (copy), getUnopened (copy), u5 (copy), math_floor_ret10 (copy), u7 (copy), getOrderedDefs (copy), math_floor_ret14 (copy), u6 (copy), TweenService (copy), TweenInfo_new_ret (copy), makeAlert (copy), math_floor_ret33 (copy), math_floor_ret34 (copy), removeAlert (copy), math_floor_ret12 (copy), HiveComboPiece (copy), Color3_fromRGB_ret3 (copy), math_floor_ret15 (copy), math_floor_ret13 (copy), u228 (ref), makeCard (copy), showHover (copy), HiveCombos (copy), ClientStatCache (copy), u138 (copy), u48 (copy), updateButtonAlert (copy), popIcon (copy), flyToEggsTab (copy), Events (copy)
    local Content = u248.Frame:FindFirstChild("Content");
    local v250 = u248.RowSize.X.Offset - u248.ScrollBarThickness;
    local math_floor_ret46 = math.floor((v250 - math_floor_ret9 * 2) / 4);
    local math_floor_ret47 = math.floor(24 * TileScale + 0.5);
    local math_max_ret12 = math.max(math_floor_ret46, math_floor_ret47);
    local u251 = math_max_ret12 * 4;
    local math_floor_ret48 = math.floor((v250 - u251) / 2);
    local u252 = math_max_ret4 / 2;
    local u253 = math_max_ret12 - math_max_ret4 - math_floor_ret11 * 2;
    local Frame = Instance.new("Frame");
    Frame.Name = "HiveComboGrid";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    local v254 = getKnown();
    local u255 = getKnownText();
    local v256 = getUnopened();
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Panel";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = u5;
    Frame2.Position = UDim2.new(0, math_floor_ret48, 0, 0);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret10);
    UICorner.Parent = Frame2;

    for i = 1, 3 do
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "LineDown" .. i;
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = Frame2;
        Frame3.BackgroundTransparency = 0;
        Frame3.BackgroundColor3 = u7;
        Frame3.Position = UDim2.new(0, i * math_max_ret12 - u252, 0, 0);
        Frame3.Size = UDim2.new(0, math_max_ret4, 1, 0);
        local _ = i;
    end;

    local v257 = getOrderedDefs();
    local math_ceil_ret = math.ceil(#v257 / 4);
    local u258 = {};

    for i = 1, math_ceil_ret - 1 do
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "LineAcross" .. i;
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = Frame2;
        Frame3.BackgroundTransparency = 0;
        Frame3.BackgroundColor3 = u7;
        Frame3.Size = UDim2.new(1, 0, 0, math_max_ret4);
        u258[i] = Frame3;
        local _ = i;
    end;

    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Selected";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = Frame2;
    Frame3.Visible = false;
    Frame3.Size = UDim2.new(0, math_max_ret12 - math_max_ret4, 0, math_max_ret12 - u252 + math_floor_ret14);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Top";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Parent = Frame3;
    Frame4.BackgroundTransparency = 0;
    Frame4.BackgroundColor3 = u6;
    Frame4.Size = UDim2.new(1, 0, 0, math_floor_ret14 * 3);
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, math_floor_ret14);
    UICorner2.Parent = Frame4;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Rest";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.Parent = Frame3;
    Frame5.BackgroundTransparency = 0;
    Frame5.BackgroundColor3 = u6;
    Frame5.Position = UDim2.new(0, 0, 0, math_floor_ret14);
    Frame5.Size = UDim2.new(1, 0, 1, -math_floor_ret14);
    local u259 = {};
    local u260 = nil;
    local u261 = {};
    local u262 = {};
    local u263 = nil;

    local function place(p264, p265, p266, p267) -- Line: 1985
        -- upvalues: u261 (copy), u262 (copy), u248 (copy), Frame (copy), TweenService (ref), TweenInfo_new_ret (ref)
        local UDim2_new_ret = UDim2.new(0, p265, 0, p266);
        local v268 = u261[p264];

        if v268 == UDim2_new_ret and not p267 then
            return;
        end;

        u261[p264] = UDim2_new_ret;

        if u262[p264] then
            u262[p264]:Cancel();
            u262[p264] = nil;
        end;

        if p267 or not (v268 and (u248.IsOpen and Frame.Parent)) then
            p264.Position = UDim2_new_ret;

            return;
        end;

        local v269 = TweenService:Create(p264, TweenInfo_new_ret, {
            Position = UDim2_new_ret
        });
        u262[p264] = v269;
        v269:Play();
    end;

    local function setAlert(p270, p271) -- Line: 2009
        -- upvalues: makeAlert (ref), math_floor_ret33 (ref), math_floor_ret34 (ref), removeAlert (ref)
        if p271 == (p270.Alert ~= nil) then
            return;
        end;

        if p271 then
            p270.Alert = makeAlert(p270.Tile, math_floor_ret33, UDim2.new(1, -math_floor_ret34, 0, math_floor_ret34));

            return;
        end;

        removeAlert(p270.Alert, true);
        p270.Alert = nil;
    end;

    local function makePiece(p272) -- Line: 2024
        -- upvalues: u253 (copy), math_floor_ret12 (ref), HiveComboPiece (ref), Color3_fromRGB_ret3 (ref)
        local v273 = p272.Known and "Full" or (p272.Def.Hidden and "Shadow" or "Shaded");
        local v274 = HiveComboPiece.Make(p272.Def, {
            MaxWidth = u253,
            MaxHeight = u253,
            MaxCell = math_floor_ret12,
            Shadow = v273 == "Shadow"
        });

        if v273 == "Shaded" then
            v274.Obj.GroupColor3 = Color3_fromRGB_ret3;
            v274.Obj.GroupTransparency = 0.5;
        end;

        v274.Obj.AnchorPoint = Vector2.new(0.5, 0.5);
        v274.Obj.Position = UDim2.new(0.5, 0, 0.5, 0);
        v274.Obj.Parent = p272.Tile;
        p272.Piece = v274.Obj;
    end;

    local function dropPiece(p275) -- Line: 2039
        if p275.Piece then
            p275.Piece:Destroy();
            p275.Piece = nil;
        end;
    end;

    local function fillPieces() -- Line: 2046
        -- upvalues: Frame (copy), Content (copy), u259 (copy), math_max_ret12 (copy), makePiece (copy)
        if not Frame.Parent then
            return;
        end;

        local Y = Content.AbsoluteWindowSize.Y;

        if Y <= 0 then
            Y = Content.Size.Y.Offset;
        end;

        local v276 = Content.CanvasPosition.Y - Frame.Position.Y.Offset;
        local v277 = v276 + Y;

        for _, v in ipairs(u259) do
            local math_max_ret13 = math.max(v276 - (v.Y + math_max_ret12), v.Y - v277);

            if math_max_ret13 < math_max_ret12 * 1 then
                if not v.Piece then
                    makePiece(v);
                end;
            elseif math_max_ret12 * 4 < math_max_ret13 and v.Piece then
                v.Piece:Destroy();
                v.Piece = nil;
            end;
        end;
    end;

    local function arrange(p278) -- Line: 2080
        -- upvalues: math_ceil_ret (copy), place (copy), u258 (copy), u252 (copy), u259 (copy), math_max_ret12 (copy), u260 (ref), Frame3 (copy), u261 (copy), u262 (copy), math_floor_ret15 (ref), u251 (copy), u263 (ref), u248 (copy), Frame (copy), Frame2 (copy), TweenService (ref), TweenInfo_new_ret (ref), math_floor_ret13 (ref), Content (copy)
        local v279 = 0;

        for i = 0, math_ceil_ret - 1 do
            if i > 0 then
                place(u258[i], 0, v279 - u252, p278);
            end;

            local v280 = i;
            local v281 = false;

            for i2 = 0, 3 do
                local v282 = u259[v280 * 4 + i2 + 1];
                local v283;

                if v282 then
                    local v284 = i2 * math_max_ret12;
                    v282.Y = v279;
                    place(v282.Tile, v284, v279, p278);

                    if v282 == u260 and v282.Card then
                        v281 = true;
                        local v285 = Frame3;
                        local UDim2_new_ret = UDim2.new(0, v284 + u252, 0, v279 + u252);
                        local _ = u261[v285] == UDim2_new_ret;
                        u261[v285] = UDim2_new_ret;

                        if u262[v285] then
                            u262[v285]:Cancel();
                            u262[v285] = nil;
                        end;

                        v285.Position = UDim2_new_ret;
                        v283 = i2;
                    else
                        v283 = i2;
                    end;
                else
                    v283 = i2;
                end;
            end;

            v279 = v279 + math_max_ret12;

            if v281 then
                local Obj = u260.Card.Obj;
                local UDim2_new_ret = UDim2.new(0, u252, 0, v279);
                local _ = u261[Obj] == UDim2_new_ret;
                u261[Obj] = UDim2_new_ret;

                if u262[Obj] then
                    u262[Obj]:Cancel();
                    u262[Obj] = nil;
                end;

                Obj.Position = UDim2_new_ret;
                v279 = v279 + u260.Card.Height + math_floor_ret15;
            end;
        end;

        local UDim2_new_ret = UDim2.new(0, u251, 0, v279);

        if u263 then
            u263:Cancel();
            u263 = nil;
        end;

        if p278 or not (u248.IsOpen and Frame.Parent) then
            Frame2.Size = UDim2_new_ret;
        else
            u263 = TweenService:Create(Frame2, TweenInfo_new_ret, {
                Size = UDim2_new_ret
            });
            u263:Play();
        end;

        local v286 = v279 + math_floor_ret13;
        local v287 = u248;
        Frame.Size = UDim2.new(0, v287.RowSize.X.Offset - v287.ScrollBarThickness, 0, v286);

        if Frame.Parent then
            Content.CanvasSize = UDim2.new(1, 0, 0, (math.max(Frame.Position.Y.Offset + v286 + u248.RowPadY, Content.AbsoluteSize.Y + 1)));
        end;
    end;

    local function setExpanded(p288, p289) -- Line: 2153
        -- upvalues: u228 (ref), u260 (ref), u261 (copy), u249 (copy), makeCard (ref), u251 (copy), math_max_ret4 (ref), Frame2 (copy), Frame3 (copy), arrange (copy), Frame (copy), math_floor_ret15 (ref), Content (copy), fillPieces (copy)
        if u228 and (u228.Entry == p288 and u228) then
            local v290 = u228;
            u228 = nil;
            v290.Connection:Disconnect();
            v290.Box:Destroy();
        end;

        if u260 and u260.Card then
            u261[u260.Card.Obj] = nil;
            u260.Card.Obj:Destroy();
            u260.Card = nil;
        end;

        u260 = p288;
        local v291;

        if p288 then
            v291 = p288.Def.Name or nil;
        else
            v291 = nil;
        end;

        u249.OpenName = v291;

        if p288 then
            p288.Card = makeCard(p288, u251 - math_max_ret4);
            p288.Card.Obj.Parent = Frame2;
        end;

        Frame3.Visible = p288 ~= nil;
        arrange(p289);

        if p288 and (Frame.Parent and not p289) then
            local v292 = Frame.Position.Y.Offset + p288.Card.Obj.Position.Y.Offset + p288.Card.Height + math_floor_ret15;
            local Y = Content.AbsoluteWindowSize.Y;

            if Y > 0 and Content.CanvasPosition.Y + Y < v292 then
                Content.CanvasPosition = Vector2.new(0, v292 - Y);
            end;
        end;

        fillPieces();
    end;

    for _, v in ipairs(v257) do
        local u293 = {
            Look = nil,
            Tile = nil,
            Piece = nil,
            Card = nil,
            Y = 0,
            Def = v,
            Known = v254[v.Name] == true
        };
        u293.Look = u293.Known and "Full" or (v.Hidden and "Shadow" or "Shaded");
        local TextButton = Instance.new("TextButton");
        TextButton.Name = v.Name;
        TextButton.AutoButtonColor = false;
        TextButton.BackgroundTransparency = 1;
        TextButton.BorderSizePixel = 0;
        TextButton.Text = "";
        TextButton.Size = UDim2.new(0, math_max_ret12, 0, math_max_ret12);
        TextButton.Parent = Frame2;
        u293.Tile = TextButton;
        local v294 = v256[v.Name] == true;

        if v294 ~= (u293.Alert ~= nil) then
            if v294 then
                u293.Alert = makeAlert(u293.Tile, math_floor_ret33, UDim2.new(1, -math_floor_ret34, 0, math_floor_ret34));
            else
                removeAlert(u293.Alert, true);
                u293.Alert = nil;
            end;
        end;

        TextButton.MouseButton1Click:Connect(function() -- Line: 2214
            -- upvalues: u260 (ref), u293 (copy), u228 (ref), u261 (copy), u249 (copy), Frame3 (copy), arrange (copy), fillPieces (copy), showHover (ref), u248 (copy), Content (copy), setExpanded (copy), v (copy), HiveCombos (ref), ClientStatCache (ref), u138 (ref), removeAlert (ref), u48 (ref), updateButtonAlert (ref), popIcon (ref), flyToEggsTab (ref), Events (ref)
            if u260 ~= u293 then
                setExpanded(u293, false);
                local v295 = v;
                local v296;

                if HiveCombos.DiscoveryRewardsEnabled and (type(v295.DiscoveryReward) == "table" and HiveCombos.RewardCanBeGivenNow(v295.DiscoveryReward)) then
                    local Name = v295.Name;
                    local v297 = ClientStatCache:Get();

                    if v297 then
                        v297 = v297.HiveCombos;
                    end;

                    local v298;

                    if type(v297) == "table" then
                        v298 = v297.Discovered;
                    else
                        v298 = false;
                    end;

                    if type(v298) == "table" then
                        v296 = table.find(v298, Name) ~= nil;
                    else
                        v296 = false;
                    end;

                    if v296 then
                        local Name2 = v295.Name;
                        local v299 = ClientStatCache:Get();

                        if v299 then
                            v299 = v299.HiveCombos;
                        end;

                        local v300;

                        if type(v299) == "table" then
                            v300 = v299.Rewarded;
                        else
                            v300 = false;
                        end;

                        local v301;

                        if type(v300) == "table" then
                            v301 = table.find(v300, Name2) ~= nil;
                        else
                            v301 = false;
                        end;

                        v296 = not v301;
                    end;
                else
                    v296 = false;
                end;

                if v296 then
                    v296 = not u138[v.Name];
                end;

                if u293.Alert or v296 then
                    if u293.Alert then
                        local v302 = u293;

                        if v302.Alert ~= nil ~= false then
                            removeAlert(v302.Alert, true);
                            v302.Alert = nil;
                        end;

                        u48[v.Name] = true;
                        updateButtonAlert();
                    end;

                    if v296 and (u293.Card and u293.Card.Reward) then
                        local Name = v.Name;
                        local Reward = u293.Card.Reward;

                        if not u138[Name] then
                            u138[Name] = true;
                            task.spawn(function() -- Line: 1545
                                -- upvalues: Reward (copy), popIcon (ref), Name (copy), ClientStatCache (ref), flyToEggsTab (ref), u138 (ref)
                                local success, result = pcall(function() -- Line: 1547
                                    -- upvalues: Reward (ref), popIcon (ref), Name (ref), ClientStatCache (ref), flyToEggsTab (ref)
                                    task.wait(0.2);

                                    if not Reward.Obj:IsDescendantOf(game) then
                                        return;
                                    end;

                                    popIcon(Reward.Icon);
                                    local v303 = 0;

                                    while true do
                                        local v304 = Name;
                                        local v305 = ClientStatCache:Get();

                                        if v305 then
                                            v305 = v305.HiveCombos;
                                        end;

                                        local v306;

                                        if type(v305) == "table" then
                                            v306 = v305.Rewarded;
                                        else
                                            v306 = false;
                                        end;

                                        local v307;

                                        if type(v306) == "table" then
                                            v307 = table.find(v306, v304) ~= nil;
                                        else
                                            v307 = false;
                                        end;

                                        if v307 or v303 >= 3 then
                                            local v308 = Name;
                                            local v309 = ClientStatCache:Get();

                                            if v309 then
                                                v309 = v309.HiveCombos;
                                            end;

                                            local v310;

                                            if type(v309) == "table" then
                                                v310 = v309.Rewarded;
                                            else
                                                v310 = false;
                                            end;

                                            local v311;

                                            if type(v310) == "table" then
                                                v311 = table.find(v310, v308) ~= nil;
                                            else
                                                v311 = false;
                                            end;

                                            if not v311 then
                                                return;
                                            end;

                                            if not Reward.Obj:IsDescendantOf(game) then
                                                return;
                                            end;

                                            pcall(flyToEggsTab, Reward.Icon);
                                            Reward.SetChecked(true, false);

                                            return;
                                        end;

                                        v303 = v303 + task.wait(0.05);
                                    end;
                                end);
                                u138[Name] = nil;

                                if not success then
                                    warn("HiveComboMenu: the giving of a Discovery Reward wasn\'t shown: " .. tostring(result));
                                end;
                            end);
                        end;
                    end;

                    task.spawn(function() -- Line: 2244
                        -- upvalues: Events (ref), v (ref)
                        local success, result = pcall(Events.ClientCall, "HiveComboOpened", v.Name);

                        if not success then
                            warn("HiveComboMenu could not tell the server a combo was opened: " .. tostring(result));
                        end;
                    end);
                end;

                return;
            end;

            if u228 and (u228.Entry == nil and u228) then
                local v312 = u228;
                u228 = nil;
                v312.Connection:Disconnect();
                v312.Box:Destroy();
            end;

            if u260 and u260.Card then
                u261[u260.Card.Obj] = nil;
                u260.Card.Obj:Destroy();
                u260.Card = nil;
            end;

            u260 = nil;
            u249.OpenName = nil;
            Frame3.Visible = false;
            arrange(false);
            fillPieces();
            showHover(u293, u248, Content);
        end);
        TextButton.MouseEnter:Connect(function() -- Line: 2256
            -- upvalues: u260 (ref), u293 (copy), showHover (ref), u248 (copy), Content (copy)
            if u260 ~= u293 then
                showHover(u293, u248, Content);
            end;
        end);
        TextButton.MouseLeave:Connect(function() -- Line: 2262
            -- upvalues: u228 (ref), u293 (copy)
            if u228 and u228.Entry == u293 then
                if not u228 then
                    return;
                end;

                local v313 = u228;
                u228 = nil;
                v313.Connection:Disconnect();
                v313.Box:Destroy();
            end;
        end);
        table.insert(u259, u293);
    end;

    local v314 = nil;

    for _, v in ipairs(u259) do
        if v.Def.Name == u249.OpenName then
            v314 = v;
        end;
    end;

    setExpanded(v314, true);

    function u249.OpenCard(p315) -- Line: 2284
        -- upvalues: u259 (copy), setExpanded (copy), u228 (ref), u260 (ref), u261 (copy), u249 (copy), Frame3 (copy), arrange (copy), fillPieces (copy)
        for _, v in ipairs(u259) do
            if v.Def.Name == p315 then
                setExpanded(v, false);

                return true;
            end;
        end;

        if u228 and (u228.Entry == nil and u228) then
            local v316 = u228;
            u228 = nil;
            v316.Connection:Disconnect();
            v316.Box:Destroy();
        end;

        if u260 and u260.Card then
            u261[u260.Card.Obj] = nil;
            u260.Card.Obj:Destroy();
            u260.Card = nil;
        end;

        u260 = nil;
        u249.OpenName = nil;
        Frame3.Visible = false;
        arrange(false);
        fillPieces();

        return false;
    end;

    u249.Content = Content;

    function u249.Refresh() -- Line: 2297
        -- upvalues: Frame (copy), u260 (ref), u138 (ref), ClientStatCache (ref), getKnownText (ref), u255 (ref), getKnown (ref), getUnopened (ref), u259 (copy), setExpanded (copy), u228 (ref), makeAlert (ref), math_floor_ret33 (ref), math_floor_ret34 (ref), removeAlert (ref), u249 (copy), fillPieces (copy)
        if not Frame.Parent then
            return;
        end;

        if u260 and (u260.Card and (u260.Card.Reward and not u138[u260.Def.Name])) then
            local SetChecked = u260.Card.Reward.SetChecked;
            local Name = u260.Def.Name;
            local v317 = ClientStatCache:Get();

            if v317 then
                v317 = v317.HiveCombos;
            end;

            local v318;

            if type(v317) == "table" then
                v318 = v317.Rewarded;
            else
                v318 = false;
            end;

            local v319;

            if type(v318) == "table" then
                v319 = table.find(v318, Name) ~= nil;
            else
                v319 = false;
            end;

            SetChecked(v319, true);
        end;

        local v320 = getKnownText();

        if v320 == u255 then
            return;
        end;

        u255 = v320;
        local v321, v322 = getKnown();
        local v323 = getUnopened();

        for _, v in ipairs(u259) do
            local v324 = v321[v.Def.Name] == true;
            local v325 = v324 and "Full" or (v.Def.Hidden and "Shadow" or "Shaded");

            if v324 ~= v.Known or v325 ~= v.Look then
                v.Known = v324;
                v.Look = v325;

                if v.Piece then
                    v.Piece:Destroy();
                    v.Piece = nil;
                end;

                if v.Tile then
                    v.Tile.Name = v.Def.Name;
                end;

                if v == u260 then
                    setExpanded(v, true);
                end;

                if u228 and (u228.Entry == v and u228) then
                    local v326 = u228;
                    u228 = nil;
                    v326.Connection:Disconnect();
                    v326.Box:Destroy();
                end;
            end;

            local v327 = v323[v.Def.Name] == true;

            if v327 ~= (v.Alert ~= nil) then
                if v327 then
                    v.Alert = makeAlert(v.Tile, math_floor_ret33, UDim2.new(1, -math_floor_ret34, 0, math_floor_ret34));
                else
                    removeAlert(v.Alert, true);
                    v.Alert = nil;
                end;
            end;
        end;

        if u249.SetCount then
            u249.SetCount(v322);
        end;

        fillPieces();
    end;

    local Y = Content.CanvasPosition.Y;
    local u328 = 0;
    local u330 = Content:GetPropertyChangedSignal("CanvasPosition"):Connect(function() -- Line: 2354
        -- upvalues: u328 (ref), Content (copy), Y (ref), math_max_ret12 (copy), fillPieces (copy)
        u328 = u328 + 1;
        local u329 = u328;
        local Y2 = Content.CanvasPosition.Y;
        local math_abs_ret = math.abs(Y2 - Y);
        Y = Y2;

        if math_abs_ret <= math_max_ret12 * 1.5 then
            fillPieces();

            return;
        end;

        task.delay(0.1, function() -- Line: 2366
            -- upvalues: u329 (copy), u328 (ref), fillPieces (ref)
            if u329 == u328 then
                fillPieces();
            end;
        end);
    end);
    Frame.Destroying:Connect(function() -- Line: 2375
        -- upvalues: u330 (copy), u228 (ref)
        u330:Disconnect();

        if not u228 then
            return;
        end;

        local v331 = u228;
        u228 = nil;
        v331.Connection:Disconnect();
        v331.Box:Destroy();
    end);
    task.defer(fillPieces);

    return Frame;
end;

local u332 = 0;
local u333 = nil;
local u334 = nil;

function v1.GetMenu() -- Line: 2396
    -- upvalues: u333 (ref)
    return u333;
end;

function v1.ShowCard(p335) -- Line: 2401
    -- upvalues: u333 (ref), u334 (ref)
    if not (u333 and (u333.IsOpen and (u334 and u334.OpenCard))) then
        return nil;
    end;

    u334.OpenCard(p335);

    return u334.Content;
end;

function v1.GetScroller() -- Line: 2409
    -- upvalues: u333 (ref), u334 (ref)
    if u333 and (u333.IsOpen and u334) then
        return u334.Content;
    end;

    return nil;
end;

function v1.AddTo(u336) -- Line: 2416
    -- upvalues: HiveCombos (copy), Menus (copy), u6 (copy), u7 (copy), Translate (copy), math_floor_ret9 (copy), TileScale (copy), makeDescriptionRow (copy), makeCountRow (copy), makeGrid (copy), u333 (ref), u334 (ref), u332 (ref), updateButtonAlert (copy), makeOpenRow (copy)
    if not HiveCombos.Enabled then
        return;
    end;

    local u337 = Menus.Make("Hive Combos", u6);
    u337.HasTab = false;
    u337.BackgroundTransparency = 0;
    u337.ContentColor = u7;
    u337.BlockMouse = true;
    u337.ForceVerticalScrollBarVisible = true;
    local u338 = {
        OpenName = nil,
        SetCount = nil,
        Refresh = nil
    };
    u337.AddRow(function() -- Line: 2444
        -- upvalues: u6 (ref), Translate (ref)
        return {
            TitleBar = {
                Color = u6,
                Name = Translate("Hive Combos")
            }
        };
    end);
    u337.AddRow(function() -- Line: 2448
        -- upvalues: u337 (copy), math_floor_ret9 (ref), TileScale (ref), makeDescriptionRow (ref)
        local v339 = u337;
        local v340 = v339.RowSize.X.Offset - v339.ScrollBarThickness;
        local math_floor_ret46 = math.floor((v340 - math_floor_ret9 * 2) / 4);
        local math_floor_ret47 = math.floor(24 * TileScale + 0.5);
        local v341 = math.max(math_floor_ret46, math_floor_ret47) * 4;

        return makeDescriptionRow(u337, v341, (math.floor((v340 - v341) / 2)));
    end);
    u337.AddRow(function() -- Line: 2453
        -- upvalues: u337 (copy), math_floor_ret9 (ref), TileScale (ref), makeCountRow (ref), u338 (copy)
        local v342 = u337;
        local v343 = v342.RowSize.X.Offset - v342.ScrollBarThickness;
        local math_floor_ret46 = math.floor((v343 - math_floor_ret9 * 2) / 4);
        local math_floor_ret47 = math.floor(24 * TileScale + 0.5);
        local v344 = math.max(math_floor_ret46, math_floor_ret47) * 4;

        return makeCountRow(u337, u338, v344, (math.floor((v343 - v344) / 2)));
    end);
    u337.AddRow(function() -- Line: 2458
        -- upvalues: makeGrid (ref), u337 (copy), u338 (copy)
        return makeGrid(u337, u338);
    end);
    local u345 = 0;
    u337.DoOnOpen(function() -- Line: 2465
        -- upvalues: u345 (ref), u337 (copy), u338 (copy)
        u345 = u345 + 1;
        local u346 = u345;
        task.spawn(function() -- Line: 2470
            -- upvalues: u346 (copy), u345 (ref), u337 (ref), u338 (ref)
            while true do
                task.wait(0.5);

                if u346 ~= u345 or not u337.IsOpen then
                    break;
                end;

                if u338.Refresh then
                    u338.Refresh();
                end;
            end;
        end);
    end);
    u337.DoOnClose(function() -- Line: 2485
        -- upvalues: u345 (ref), u338 (copy)
        u345 = u345 + 1;
        u338.OpenName = nil;
    end);
    u336.AddChild(u337);
    u333 = u337;
    u334 = u338;
    u332 = u332 + 1;
    local u347 = u332;
    task.spawn(function() -- Line: 2501
        -- upvalues: u347 (copy), u332 (ref), updateButtonAlert (ref), u336 (copy)
        local v348 = 0;
        local v349 = 0;

        while true do
            task.wait(1);

            if u347 ~= u332 then
                break;
            end;

            local success, result = pcall(updateButtonAlert);
            local v350 = success and tonumber(result) or 0;
            v348 = v348 + 1;

            if v350 > 0 and (v349 < v350 or v348 >= 5) then
                pcall(function() -- Line: 2522
                    -- upvalues: u336 (ref)
                    if not (u336.AlertOn or u336.IsOpen) then
                        u336.Alert();
                    end;
                end);
                v348 = 0;
            end;

            v349 = v350;
        end;
    end);
    u336.AddRow(function() -- Line: 2536
        -- upvalues: makeOpenRow (ref), u337 (copy)
        return makeOpenRow(function() -- Line: 2537
            -- upvalues: u337 (ref)
            u337.Open();
        end);
    end, {
        Center = true
    });
end;

return v1;