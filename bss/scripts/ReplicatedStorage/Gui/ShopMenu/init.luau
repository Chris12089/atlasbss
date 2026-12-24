-- Decompiled with Potassium's decompiler.

local Menus = require(game.ReplicatedStorage.Menus);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local Events = require(game.ReplicatedStorage.Events);
local RobuxDeals = require(game.ReplicatedStorage.RobuxDeals);
game:GetService("GamePassService");
local ChinaPolicyService = require(game.ReplicatedStorage.ChinaPolicyService);
ChinaPolicyService:WaitForReady();
local u1 = ChinaPolicyService:IsActive();
local Value = script:WaitForChild("Color").Value;
local Row = script:WaitForChild("Row");
local u2 = {
    Default = script:WaitForChild("Row"),
    Medium = script:WaitForChild("MediumRow"),
    Large = script:WaitForChild("LargeRow"),
    LargeNew = script.LargeRowNew,
    ExtraLargeNew = script.ExtraLargeRowNew,
    ReindeerPuppy = script.ReindeerPuppyRow,
    ChooseAMythic = script.ChooseAMythicRow
};
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local u3 = {};

for _, v in pairs(u2) do
    ScreenInfo.ResizeGui(v);
end;

local u4 = nil;
local u5 = false;
local u6 = false;

local function getTime() -- Line: 120
    return workspace:GetServerTimeNow();
end;

local Translate = require(game.ReplicatedStorage.Translate);
local MouseoverBox = require(game.ReplicatedStorage.Gui.MouseoverBox);
local TweenService = game:GetService("TweenService");
local TextService = game:GetService("TextService");
local Highway = Enum.Font.Highway;
local SourceSansBold = Enum.Font.SourceSansBold;
local Font_new_ret = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Heavy);
local u7 = {
    {
        Title = "Vouchers",
        Parts = { {
                Kind = "Vouchers",
                Deals = { "Bear Bee Voucher", "Cub Buddy Voucher", "x2 Bee Gather Voucher", "x2 Convert Speed Voucher" }
            } }
    },
    {
        Title = "Eggs",
        Parts = { {
                Kind = "Eggs",
                Deals = { "Silver Egg", "Gold Egg", "Diamond Egg", "Star Egg", "Mythic Egg" }
            } }
    },
    {
        Title = "Tickets",
        Parts = { {
                Kind = "Tiers",
                Title = "Tickets",
                OneLineDescription = true,
                Deals = { "Ticket", "100 Tickets", "510 Tickets", "1800 Tickets" }
            }, {
                Kind = "SmallRows",
                Deals = { "Ticket Voucher" },
                Words = {
                    ["Ticket Voucher"] = {
                        Description = "A tradable voucher that can be redeemed for 100 Tickets. Only 1 may be redeemed per day.",
                        Subtext = ""
                    }
                }
            } }
    },
    {
        Title = "Misc",
        Parts = { {
                Kind = "Tiers",
                Title = "Honey",
                NoDescription = true,
                BareCounts = true,
                NoGift = true,
                Deals = { "Honey Pouch", "Honey Sack", "Honey Chest", "Honey Vault" }
            }, {
                Kind = "Tiers",
                Title = "Royal Jelly",
                Odds = true,
                Deals = { "Royal Jelly", "10 Royal Jellies" }
            }, {
                Kind = "Tiers",
                Title = "Magic Bean",
                Deals = { "Magic Bean", "10 Magic Beans" }
            }, {
                Kind = "SmallRows",
                Deals = { "Sticker Planter", "Night Bell" }
            } }
    }
};
local u8 = {};
local u9 = {};
local TileScale = ScreenInfo.GetTileScale();

local function px(p10) -- Line: 244
    -- upvalues: TileScale (copy)
    return math.floor(p10 * TileScale + 0.5);
end;

local function textPx(p11) -- Line: 248
    -- upvalues: TileScale (copy)
    local math_floor_ret = math.floor(p11 * TileScale + 0.5);

    return math.max(8, math_floor_ret);
end;

local Color3_new_ret = Color3.new(0, 0, 0);
local Color3_new_ret2 = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(27, 42, 53);
local Color3_fromRGB_ret2 = Color3.fromRGB(136, 253, 153);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 231, 109);
local Color3_fromRGB_ret4 = Color3.fromRGB(69, 70, 45);
local Color3_fromRGB_ret5 = Color3.fromRGB(227, 51, 33);
local Color3_fromRGB_ret6 = Color3.fromRGB(253, 253, 255);
local Color3_fromRGB_ret7 = Color3.fromRGB(45, 45, 48);
local Color3_fromRGB_ret8 = Color3.fromRGB(95, 232, 86);
local Color3_fromRGB_ret9 = Color3.fromRGB(65, 141, 96);
local Color3_fromRGB_ret10 = Color3.fromRGB(252, 229, 135);
local Color3_fromRGB_ret11 = Color3.fromRGB(29, 61, 27);
local Color3_fromRGB_ret12 = Color3.fromRGB(113, 253, 135);
local Color3_fromRGB_ret13 = Color3.fromRGB(210, 255, 214);
local Color3_fromRGB_ret14 = Color3.fromRGB(100, 215, 120);
local Color3_new_ret3 = Color3.new(1, 1, 1);
local math_floor_ret = math.floor(26 * TileScale + 0.5);
local math_floor_ret2 = math.floor(8 * TileScale + 0.5);
local math_floor_ret3 = math.floor(20 * TileScale + 0.5);
local math_max_ret = math.max(8, math_floor_ret3);
local math_floor_ret4 = math.floor(6 * TileScale + 0.5);
local math_floor_ret5 = math.floor(16 * TileScale + 0.5);
local math_floor_ret6 = math.floor(28 * TileScale + 0.5);
local math_floor_ret7 = math.floor(30 * TileScale + 0.5);
local math_max_ret2 = math.max(8, math_floor_ret7);
local math_floor_ret8 = math.floor(2 * TileScale + 0.5);
local math_max_ret3 = math.max(1, math_floor_ret8);
local u12 = Value:Lerp(Color3_new_ret2, 0.75):Lerp(Color3_new_ret2, 0.4);
local math_floor_ret9 = math.floor(6 * TileScale + 0.5);
local math_floor_ret10 = math.floor(6 * TileScale + 0.5);
local math_floor_ret11 = math.floor(6 * TileScale + 0.5);
local math_floor_ret12 = math.floor(96 * TileScale + 0.5);
local math_floor_ret13 = math.floor(15 * TileScale + 0.5);
local math_max_ret4 = math.max(8, math_floor_ret13);
local math_floor_ret14 = math.floor(10 * TileScale + 0.5);
local math_max_ret5 = math.max(8, math_floor_ret14);
local math_floor_ret15 = math.floor(1.5 * TileScale + 0.5);
local math_max_ret6 = math.max(1, math_floor_ret15);
local math_floor_ret16 = math.floor(17 * TileScale + 0.5);
local math_floor_ret17 = math.floor(4 * TileScale + 0.5);
local math_floor_ret18 = math.floor(15 * TileScale + 0.5);
local math_max_ret7 = math.max(8, math_floor_ret18);
local math_floor_ret19 = math.floor(9 * TileScale + 0.5);
local math_max_ret8 = math.max(8, math_floor_ret19);
local math_floor_ret20 = math.floor(8 * TileScale + 0.5);
local math_floor_ret21 = math.floor(62 * TileScale + 0.5);
local math_floor_ret22 = math.floor(55 * TileScale + 0.5);
local math_floor_ret23 = math.floor(38 * TileScale + 0.5);
local math_floor_ret24 = math.floor(9 * TileScale + 0.5);
local math_floor_ret25 = math.floor(6 * TileScale + 0.5);
local math_floor_ret26 = math.floor(30 * TileScale + 0.5);
local u13 = math_floor_ret20 + math_floor_ret21 - math_floor_ret25 + math_floor_ret26 + math.floor(2 * TileScale + 0.5);
local math_floor_ret27 = math.floor(13 * TileScale + 0.5);
local math_floor_ret28 = math.floor(48 * TileScale + 0.5);
local math_floor_ret29 = math.floor(8 * TileScale + 0.5);
local math_floor_ret30 = math.floor(18 * TileScale + 0.5);
local u14 = math_floor_ret27 + math_floor_ret28 - math_floor_ret29 + math_floor_ret30 + math.floor(2 * TileScale + 0.5);
local math_floor_ret31 = math.floor(4 * TileScale + 0.5);
local TweenInfo_new_ret = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.35, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.06, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
local Color3_fromRGB_ret15 = Color3.fromRGB(65, 141, 96);
local math_floor_ret32 = math.floor(184 * TileScale + 0.5);
local math_floor_ret33 = math.floor(12 * TileScale + 0.5);
local math_max_ret9 = math.max(8, math_floor_ret33);
local math_floor_ret34 = math.floor(6 * TileScale + 0.5);
local math_floor_ret35 = math.floor(8 * TileScale + 0.5);
local math_floor_ret36 = math.floor(26 * TileScale + 0.5);
local math_floor_ret37 = math.floor(24 * TileScale + 0.5);
local math_max_ret10 = math.max(8, math_floor_ret37);
local math_floor_ret38 = math.floor(36 * TileScale + 0.5);
local math_floor_ret39 = math.floor(16 * TileScale + 0.5);
local math_max_ret11 = math.max(8, math_floor_ret39);
local math_floor_ret40 = math.floor(24 * TileScale + 0.5);
local math_floor_ret41 = math.floor(14 * TileScale + 0.5);
local math_max_ret12 = math.max(8, math_floor_ret41);
local math_floor_ret42 = math.floor(86 * TileScale + 0.5);
local math_floor_ret43 = math.floor(6 * TileScale + 0.5);
local math_floor_ret44 = math.floor(30 * TileScale + 0.5);
local math_floor_ret45 = math.floor(20 * TileScale + 0.5);
local math_max_ret13 = math.max(8, math_floor_ret45);
local math_floor_ret46 = math.floor(5 * TileScale + 0.5);
local u15 = math_floor_ret35 + math_floor_ret36 + math_floor_ret38 + math_floor_ret40 + math_floor_ret43 + math_floor_ret44 + math_floor_ret35;
local math_floor_ret47 = math.floor(6 * TileScale + 0.5);
local math_floor_ret48 = math.floor(6 * TileScale + 0.5);
local math_floor_ret49 = math.floor(6 * TileScale + 0.5);
local math_floor_ret50 = math.floor(124 * TileScale + 0.5);
local math_floor_ret51 = math.floor(80 * TileScale + 0.5);
local math_floor_ret52 = math.floor(26 * TileScale + 0.5);
local math_floor_ret53 = math.floor(17 * TileScale + 0.5);
local math_max_ret14 = math.max(8, math_floor_ret53);
local math_floor_ret54 = math.floor(34 * TileScale + 0.5);
local math_floor_ret55 = math.floor(34 * TileScale + 0.5);
local math_floor_ret56 = math.floor(24 * TileScale + 0.5);
local math_floor_ret57 = math.floor(22 * TileScale + 0.5);
local math_max_ret15 = math.max(8, math_floor_ret57);
local math_floor_ret58 = math.floor(2 * TileScale + 0.5);
local math_floor_ret59 = math.floor(14 * TileScale + 0.5);
local math_max_ret16 = math.max(8, math_floor_ret59);
local math_floor_ret60 = math.floor(16 * TileScale + 0.5);
local math_floor_ret61 = math.floor(44 * TileScale + 0.5);
local math_floor_ret62 = math.floor(6 * TileScale + 0.5);
local math_floor_ret63 = math.floor(8 * TileScale + 0.5);
local math_floor_ret64 = math.floor(90 * TileScale + 0.5);
local math_floor_ret65 = math.floor(11 * TileScale + 0.5);
local math_max_ret17 = math.max(8, math_floor_ret65);
local math_floor_ret66 = math.floor(12 * TileScale + 0.5);
local math_max_ret18 = math.max(8, math_floor_ret66);
local math_floor_ret67 = math.floor(4 * TileScale + 0.5);
local math_floor_ret68 = math.floor(18 * TileScale + 0.5);
local math_floor_ret69 = math.floor(3 * TileScale + 0.5);
local math_floor_ret70 = math.floor(44 * TileScale + 0.5);
local math_floor_ret71 = math.floor(62 * TileScale + 0.5);
local math_floor_ret72 = math.floor(5 * TileScale + 0.5);
local math_floor_ret73 = math.floor(2 * TileScale + 0.5);
local math_floor_ret74 = math.floor(15 * TileScale + 0.5);
local math_floor_ret75 = math.floor(16 * TileScale + 0.5);
local math_max_ret19 = math.max(8, math_floor_ret75);
local math_floor_ret76 = math.floor(14 * TileScale + 0.5);
local u16 = textPx(15);
local u17 = px(12);
local u18 = textPx(13);
local u19 = textPx(9);
local u20 = px(6);
local u21 = px(44);
local u22 = px(24);
local u23 = textPx(22);
local u24 = textPx(14);
local u25 = px(44);
local u26 = px(14);
local u27 = textPx(12);
local u28 = px(22);
local u29 = textPx(16);
local u30 = px(6);
local TweenInfo_new_ret4 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

local function newFrame(p31, p32) -- Line: 424
    local Frame = Instance.new("Frame");
    Frame.Name = p31;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p32;

    return Frame;
end;

local function newLabel(p33, p34, p35, p36) -- Line: 433
    -- upvalues: Color3_fromRGB_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p33;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = p35;
    TextLabel.TextSize = p36;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.Parent = p34;

    return TextLabel;
end;

local function newButton(p37, p38, p39, p40) -- Line: 446
    local TextButton = Instance.new("TextButton");
    TextButton.Name = p37;
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.BorderSizePixel = 0;
    TextButton.BackgroundColor3 = p40;
    TextButton.Size = UDim2.new(0, p38, 0, p39);

    return TextButton;
end;

local function addCorner(p41, p42) -- Line: 458
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p42);
    UICorner.Parent = p41;

    return UICorner;
end;

local function addStroke(p43, p44, p45) -- Line: 465
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = p44;
    UIStroke.Thickness = p45;
    UIStroke.Parent = p43;

    return UIStroke;
end;

local function shrinkToFit(p46, p47) -- Line: 474
    p46.TextWrapped = true;
    p46.TextScaled = true;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = p47;
    UITextSizeConstraint.MinTextSize = math.min(8, p47);
    UITextSizeConstraint.Parent = p46;
end;

local function addShade(p48, p49) -- Line: 485
    -- upvalues: Color3_new_ret (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Shadeout";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p48;
    Frame.BackgroundColor3 = Color3_new_ret;
    Frame.BackgroundTransparency = 0.6;
    Frame.Size = UDim2.new(1, 0, 1, 0);

    if p49 then
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, p49);
        UICorner.Parent = Frame;
    end;

    return Frame;
end;

local function squareOffCorners(p50, p51, p52, p53, p54, p55, p56) -- Line: 497
    local v57 = {};

    for _, v in ipairs({
        { 0, 0, p53 },
        { 1, 0, p54 },
        { 0, 1, p55 },
        { 1, 1, p56 }
    }) do
        if not v[3] then
            local Frame = Instance.new("Frame");
            Frame.Name = "Square";
            Frame.BackgroundTransparency = 1;
            Frame.BorderSizePixel = 0;
            Frame.Parent = p50;
            Frame.BackgroundTransparency = 0;
            Frame.BackgroundColor3 = p52;
            Frame.AnchorPoint = Vector2.new(v[1], v[2]);
            Frame.Position = UDim2.new(v[1], 0, v[2], 0);
            Frame.Size = UDim2.new(0, p51, 0, p51);
            table.insert(v57, Frame);
        end;
    end;

    return v57;
end;

local function bottomColor(p58) -- Line: 528
    local BackgroundColor3 = p58.BackgroundColor3;
    local v59 = p58:FindFirstChildOfClass("UIGradient");

    if v59 then
        local Keypoints = v59.Color.Keypoints;
        local Value2 = Keypoints[#Keypoints].Value;
        BackgroundColor3 = Color3.new(BackgroundColor3.R * Value2.R, BackgroundColor3.G * Value2.G, BackgroundColor3.B * Value2.B);
    end;

    return BackgroundColor3;
end;

local function measure(p60, p61, p62) -- Line: 542
    -- upvalues: TextService (copy)
    return TextService:GetTextSize(p60, p61, p62, Vector2.new(100000, 100000)).X;
end;

local function fitText(p63, p64, p65, p66, p67) -- Line: 547
    -- upvalues: TextService (copy)
    while p66 < p65 and p67 < TextService:GetTextSize(p64, p65, p63.Font, Vector2.new(100000, 100000)).X do
        p65 = p65 - 1;
    end;

    p63.AutoLocalize = false;
    p63.Text = p64;
    p63.TextSize = p65;
    p63.TextScaled = p67 < TextService:GetTextSize(p64, p65, p63.Font, Vector2.new(100000, 100000)).X;
end;

local function wrappedTextFits(p68, p69, p70, p71, p72) -- Line: 565
    -- upvalues: TextService (copy)
    for i in string.gmatch(p68, "%S+") do
        if p71 < TextService:GetTextSize(i, p69, p70, Vector2.new(100000, 100000)).X then
            return false;
        end;
    end;

    return TextService:GetTextSize(p68, p69, p70, Vector2.new(p71, 100000)).Y <= p72;
end;

local function fitWrappedText(u73, u74, p75, p76, u77, u78) -- Line: 576
    -- upvalues: wrappedTextFits (copy)
    local function fits(p79) -- Line: 581
        -- upvalues: wrappedTextFits (ref), u74 (copy), u73 (copy), u77 (copy), u78 (copy)
        return wrappedTextFits(u74, p79, u73.Font, u77, u78);
    end;

    while p76 < p75 and not wrappedTextFits(u74, p75, u73.Font, u77, u78) do
        p75 = p75 - 1;
    end;

    u73.AutoLocalize = false;
    u73.Text = u74;
    u73.TextSize = p75;
    u73.TextWrapped = true;
    u73.TextScaled = not wrappedTextFits(u74, p75, u73.Font, u77, u78);
end;

local function giveRowsRoom(p80) -- Line: 617
    if p80.TextScaled then
        return;
    end;

    local math_ceil_ret = math.ceil(p80.TextSize * 1);

    if math_ceil_ret <= 0 then
        return;
    end;

    local TextYAlignment = p80.TextYAlignment;

    if TextYAlignment == Enum.TextYAlignment.Top then
        p80.Size = p80.Size + UDim2.new(0, 0, 0, math_ceil_ret * 2);

        return;
    end;

    if TextYAlignment == Enum.TextYAlignment.Bottom then
        p80.Position = p80.Position - UDim2.new(0, 0, 0, math_ceil_ret * 2);
        p80.Size = p80.Size + UDim2.new(0, 0, 0, math_ceil_ret * 2);

        return;
    end;

    p80.Position = p80.Position - UDim2.new(0, 0, 0, math_ceil_ret);
    p80.Size = p80.Size + UDim2.new(0, 0, 0, math_ceil_ret * 2);
end;

local function inGame(p81) -- Line: 642
    return p81:IsDescendantOf(game);
end;

local function withoutEnding(p82, p83) -- Line: 647
    if #p82 > #p83 and string.sub(p82, -#p83) == p83 then
        return string.sub(p82, 1, #p82 - #p83);
    end;

    return p82;
end;

local function withoutStart(p84, p85) -- Line: 655
    if #p84 > #p85 and string.sub(p84, 1, #p85) == p85 then
        return string.sub(p84, #p85 + 1);
    end;

    return p84;
end;

local function resolve(p86) -- Line: 667
    -- upvalues: ClientStatCache (copy)
    if type(p86) == "function" then
        return p86(ClientStatCache:Get());
    end;

    return p86;
end;

local function isDealShown(p87) -- Line: 675
    -- upvalues: u1 (ref), ClientStatCache (copy)
    if p87.Hidden then
        return false;
    end;

    if p87.Expiration and workspace:GetServerTimeNow() > p87.Expiration then
        return false;
    end;

    if p87.StartTime and workspace:GetServerTimeNow() < p87.StartTime then
        return false;
    end;

    if p87.Hide then
        return false;
    end;

    if p87.NoChina and u1 then
        return false;
    end;

    local PlaceType = require(game.ReplicatedFirst.PlaceInfo).PlaceType;

    if p87.InvalidPlaceTypes and p87.InvalidPlaceTypes[PlaceType] then
        return false;
    end;

    if p87.ShowReqs then
        local v88 = ClientStatCache:Get();

        if not require(game.ReplicatedStorage.StatReqs).Check(v88, p87.ShowReqs) then
            return false;
        end;
    end;

    return true;
end;

local function getBoughtMessage(p89) -- Line: 702
    -- upvalues: ClientStatCache (copy)
    local v90 = nil;

    if p89.Unique then
        local v91 = ClientStatCache:Get("RobuxPurchases");

        if v91 then
            local v92 = v91[p89.Name];
            v90 = v92 and v92 > 0 and "(Already purchased)" or v90;
        end;
    end;

    if p89.Limit then
        local v93 = ClientStatCache:Get("RobuxPurchases");

        if v93 then
            local v94 = v93[p89.Name];
            v90 = v94 and p89.Limit <= v94 and "(Purchase limit exceeded)" or v90;
        end;
    end;

    return v90;
end;

local function isOnSale(p95) -- Line: 733
    local v96;

    if p95.Sale == nil then
        v96 = false;
    else
        v96 = workspace:GetServerTimeNow() < p95.Sale.Expiration;
    end;

    return v96;
end;

local function dealCost(p97) -- Line: 737
    local Cost = p97.Cost;
    local v98;

    if p97.Sale == nil then
        v98 = false;
    else
        v98 = workspace:GetServerTimeNow() < p97.Sale.Expiration;
    end;

    if v98 then
        Cost = math.floor(Cost * (1 - p97.Sale.Discount) + 0.5);
    end;

    return Cost;
end;

local function costText(p99) -- Line: 745
    local Cost = p99.Cost;
    local v100;

    if p99.Sale == nil then
        v100 = false;
    else
        v100 = workspace:GetServerTimeNow() < p99.Sale.Expiration;
    end;

    if v100 then
        Cost = math.floor(Cost * (1 - p99.Sale.Discount) + 0.5);
    end;

    return Cost .. "";
end;

local function dealTitle(p101) -- Line: 749
    -- upvalues: ClientStatCache (copy)
    local DisplayName = p101.DisplayName;

    if type(DisplayName) == "function" then
        DisplayName = DisplayName(ClientStatCache:Get());
    end;

    local v102 = DisplayName or p101.Name;
    local v103;

    if p101.Sale == nil then
        v103 = false;
    else
        v103 = workspace:GetServerTimeNow() < p101.Sale.Expiration;
    end;

    if v103 then
        v102 = v102 .. " (" .. math.floor(p101.Sale.Discount * 100 + 0.5) .. "% Off)";
    end;

    return v102;
end;

local function dealSubtext(p104) -- Line: 757
    -- upvalues: ClientStatCache (copy)
    local v105;

    if p104.Sale == nil then
        v105 = false;
    else
        v105 = workspace:GetServerTimeNow() < p104.Sale.Expiration;
    end;

    if v105 then
        return p104.Sale.Description or "";
    end;

    local Subtext = p104.Subtext;

    if type(Subtext) == "function" then
        Subtext = Subtext(ClientStatCache:Get());
    end;

    return Subtext or "";
end;

local function dealNote(p106) -- Line: 764
    -- upvalues: ClientStatCache (copy)
    local Subtext = p106.Subtext;

    if type(Subtext) == "function" then
        Subtext = Subtext(ClientStatCache:Get());
    end;

    local string_gsub_ret = string.gsub(string.gsub(Subtext or "", "^%(", ""), "%)$", "");

    return string.match(string_gsub_ret, "^(.-)%. ") or string.gsub(string_gsub_ret, "%.$", "");
end;

local function dealHoverText(p107) -- Line: 773
    -- upvalues: ClientStatCache (copy)
    local Description = p107.Description;

    if type(Description) == "function" then
        Description = Description(ClientStatCache:Get());
    end;

    local v108 = Description or "";
    local Subtext = p107.Subtext;

    if type(Subtext) == "function" then
        Subtext = Subtext(ClientStatCache:Get());
    end;

    local v109 = Subtext or "";

    if v109 ~= "" then
        v108 = v108 .. "\n" .. v109;
    end;

    return v108;
end;

local function pressBuy(p110) -- Line: 784
    -- upvalues: u5 (ref), ClientStatCache (copy), Events (copy)
    if u5 then
        return;
    end;

    u5 = true;
    local v111;

    if p110.StatReqs then
        local v112 = ClientStatCache:Get();

        if v112 then
            v111 = require(game.ReplicatedStorage.StatTools).CheckReqs(v112, p110.StatReqs);
        else
            v111 = false;
        end;

        if not v111 then
            local StatReqsMsg = p110.StatReqsMsg;
            require(game.ReplicatedStorage.Gui.MessagePromptBox).Show(StatReqsMsg);
        end;
    else
        v111 = true;
    end;

    if v111 then
        Events.ClientCall("PlayerPurchase", p110.Name);
    end;

    task.wait(0.25);
    u5 = false;
end;

local function pressGift(u113) -- Line: 820
    -- upvalues: u5 (ref), ClientStatCache (copy)
    if u5 then
        return;
    end;

    u5 = true;
    local success, result = pcall(function() -- Line: 829
        -- upvalues: u113 (copy), ClientStatCache (ref)
        local Show = require(game.ReplicatedStorage.Gui.RobuxGiftMenu).Show;
        local DisplayName = u113.DisplayName;

        if type(DisplayName) == "function" then
            DisplayName = DisplayName(ClientStatCache:Get());
        end;

        Show(u113, DisplayName or u113.Name);
    end);

    if not success then
        warn("The gift menu couldn\'t be opened: " .. tostring(result));
    end;

    task.wait(0.25);
    u5 = false;
end;

local function connectPress(p114, p115) -- Line: 842
    if game:GetService("UserInputService").TouchEnabled then
        p114.TouchTap:Connect(p115);

        return;
    end;

    p114.MouseButton1Click:Connect(p115);
end;

local function getProtoRow(p116) -- Line: 853
    -- upvalues: u2 (copy), ScreenInfo (copy)
    local v117 = u2[p116];

    if not v117 then
        v117 = script:FindFirstChild(p116);

        if v117 then
            ScreenInfo.ResizeGui(v117);
            u2[p116] = v117;
        end;
    end;

    return v117;
end;

local function trimRow(p118) -- Line: 871
    local BuyButton = p118:FindFirstChild("BuyButton");

    if BuyButton and (BuyButton:IsA("GuiObject") and (BuyButton.Size.Y.Scale == 0 and BuyButton.Size.Y.Offset > p118.Size.Y.Offset)) then
        BuyButton.Size = UDim2.new(BuyButton.Size.X.Scale, BuyButton.Size.X.Offset, 0, p118.Size.Y.Offset);
    end;
end;

local function makeSectionHeader(p119) -- Line: 881
    -- upvalues: Color3_new_ret2 (copy), Highway (copy), math_max_ret (copy), Color3_fromRGB_ret (copy), math_floor_ret2 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = p119 .. " Section";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.BackgroundColor3 = Color3_new_ret2;
    Frame.BackgroundTransparency = 0.25;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.Parent = Frame;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.Position = UDim2.new(0, math_floor_ret2, 0, 0);
    TextLabel.Size = UDim2.new(1, -2 * math_floor_ret2, 1, 0);
    TextLabel.Text = p119;

    return Frame;
end;

local function makeMenuTitle(p120, p121, p122) -- Line: 899
    -- upvalues: Highway (copy), math_max_ret2 (copy), Color3_fromRGB_ret (copy), math_floor_ret6 (copy), math_max_ret3 (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "MenuTitle";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret2;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.Parent = nil;
    TextLabel.Size = UDim2.new(0, p122, 0, math_floor_ret6);
    TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
    TextLabel.TextTransparency = 0.4;
    TextLabel.TextStrokeColor3 = Color3_fromRGB_ret;
    TextLabel.TextStrokeTransparency = 0.4;
    TextLabel.Text = p120;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Words";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.BorderSizePixel = 0;
    TextLabel2.Font = Highway;
    TextLabel2.TextSize = math_max_ret2;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.Text = "";
    TextLabel2.Parent = TextLabel;
    TextLabel2.Position = UDim2.new(0, -math_max_ret3, 0, -math_max_ret3);
    TextLabel2.Size = UDim2.new(1, 0, 1, 0);
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Bottom;
    TextLabel2.TextColor3 = p121;
    TextLabel2.TextStrokeColor3 = Color3_fromRGB_ret;
    TextLabel2.TextStrokeTransparency = 0;
    TextLabel2.Text = p120;

    return TextLabel;
end;

local function makePriceTag(p123, p124, p125) -- Line: 929
    -- upvalues: math_max_ret7 (copy), SourceSansBold (copy), TextService (copy), math_floor_ret17 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), math_floor_ret16 (copy), math_floor_ret11 (copy), fitText (copy), math_max_ret8 (copy)
    local Cost = p124.Cost;
    local v126;

    if p124.Sale == nil then
        v126 = false;
    else
        v126 = workspace:GetServerTimeNow() < p124.Sale.Expiration;
    end;

    if v126 then
        Cost = math.floor(Cost * (1 - p124.Sale.Discount) + 0.5);
    end;

    local v127 = Cost .. "";
    local v128 = TextService:GetTextSize(v127, math_max_ret7, SourceSansBold, Vector2.new(100000, 100000)).X + 2 * math_floor_ret17;
    local math_min_ret = math.min(v128, p125);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "PriceTag";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = SourceSansBold;
    TextLabel.TextSize = math_max_ret7;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.Parent = p123;
    TextLabel.BackgroundTransparency = 0;
    TextLabel.BackgroundColor3 = Color3_fromRGB_ret5;
    TextLabel.TextColor3 = Color3_fromRGB_ret6;
    TextLabel.AnchorPoint = Vector2.new(1, 0);
    TextLabel.Position = UDim2.new(1, 0, 0, 0);
    TextLabel.Size = UDim2.new(0, math_min_ret, 0, math_floor_ret16);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret11);
    UICorner.Parent = TextLabel;
    fitText(TextLabel, v127, math_max_ret7, math_max_ret8, math_min_ret - math_floor_ret17);

    return TextLabel;
end;

local function makeButtonName(p129, p130, p131, p132, p133, p134, p135) -- Line: 951
    -- upvalues: Highway (copy), math_max_ret4 (copy), Color3_fromRGB_ret (copy), TileScale (copy), math_max_ret6 (copy), fitWrappedText (copy), Translate (copy), math_max_ret5 (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret4;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.Parent = p129;
    TextLabel.TextColor3 = p134;
    TextLabel.Position = UDim2.new(0, math.floor(2 * TileScale + 0.5), 0, p131);
    TextLabel.Size = UDim2.new(0, p133 - math.floor(4 * TileScale + 0.5), 0, p132);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = p135;
    UIStroke.Thickness = math_max_ret6;
    UIStroke.Parent = TextLabel;
    fitWrappedText(TextLabel, Translate(p130), math_max_ret4, math_max_ret5, p133 - math.floor(4 * TileScale + 0.5), p132);

    return TextLabel;
end;

local function makeEggButton(p136, p137, p138) -- Line: 967
    -- upvalues: u14 (copy), Color3_fromRGB_ret12 (copy), math_floor_ret11 (copy), math_floor_ret28 (copy), TileScale (copy), math_floor_ret27 (copy), ClientStatCache (copy), makeButtonName (copy), math_floor_ret29 (copy), math_floor_ret30 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), makePriceTag (copy), Color3_new_ret (copy)
    local v139 = p136.Name .. " Button";
    local TextButton = Instance.new("TextButton");
    TextButton.Name = v139;
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.BorderSizePixel = 0;
    TextButton.BackgroundColor3 = Color3_fromRGB_ret12;
    TextButton.Size = UDim2.new(0, p137, 0, u14);
    TextButton.BackgroundTransparency = 1;
    local Frame = Instance.new("Frame");
    Frame.Name = "Face";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = TextButton;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret12;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.new(0.5, 0, 0.5, 0);
    Frame.Size = UDim2.new(1, 0, 1, 0);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret11);
    UICorner.Parent = Frame;
    local UIScale = Instance.new("UIScale");
    UIScale.Name = "Magnify";
    UIScale.Parent = Frame;
    local v140 = p137 - math.floor(2 * TileScale + 0.5);
    local math_min_ret = math.min(math_floor_ret28, v140);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Icon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.new(0.5, 0, 0, math_floor_ret27 + math_floor_ret28 / 2);
    ImageLabel.Size = UDim2.new(0, math_min_ret, 0, math_min_ret);
    local Icon = p136.Icon;

    if type(Icon) == "function" then
        Icon = Icon(ClientStatCache:Get());
    end;

    ImageLabel.Image = Icon or "";
    ImageLabel.Parent = Frame;
    local DisplayName = p136.DisplayName;

    if type(DisplayName) == "function" then
        DisplayName = DisplayName(ClientStatCache:Get());
    end;

    local v141 = DisplayName or p136.Name;
    local v142;

    if p136.Sale == nil then
        v142 = false;
    else
        v142 = workspace:GetServerTimeNow() < p136.Sale.Expiration;
    end;

    if v142 then
        v141 = v141 .. " (" .. math.floor(p136.Sale.Discount * 100 + 0.5) .. "% Off)";
    end;

    if #v141 > 4 and string.sub(v141, -4) == " Egg" then
        v141 = string.sub(v141, 1, #v141 - 4);
    end;

    makeButtonName(Frame, v141, math_floor_ret27 + math_floor_ret28 - math_floor_ret29, math_floor_ret30, p137, Color3_fromRGB_ret3, Color3_fromRGB_ret4);
    makePriceTag(Frame, p136, p137);

    if p138 then
        local v143 = math_floor_ret11;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Shadeout";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        Frame2.BackgroundColor3 = Color3_new_ret;
        Frame2.BackgroundTransparency = 0.6;
        Frame2.Size = UDim2.new(1, 0, 1, 0);

        if v143 then
            local UICorner2 = Instance.new("UICorner");
            UICorner2.CornerRadius = UDim.new(0, v143);
            UICorner2.Parent = Frame2;
        end;
    end;

    return TextButton;
end;

local function makeVoucherButton(p144, u145, p146) -- Line: 1017
    -- upvalues: u13 (copy), Color3_fromRGB_ret8 (copy), math_floor_ret11 (copy), u2 (copy), ScreenInfo (copy), TileScale (copy), math_floor_ret20 (copy), math_floor_ret21 (copy), math_floor_ret22 (copy), math_floor_ret23 (copy), math_floor_ret24 (copy), ClientStatCache (copy), makeButtonName (copy), math_floor_ret25 (copy), math_floor_ret26 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy), makePriceTag (copy), Color3_new_ret (copy)
    local v147 = p144.Name .. " Button";
    local TextButton = Instance.new("TextButton");
    TextButton.Name = v147;
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.BorderSizePixel = 0;
    TextButton.BackgroundColor3 = Color3_fromRGB_ret8;
    TextButton.Size = UDim2.new(0, u145, 0, u13);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret11);
    UICorner.Parent = TextButton;
    local RowType = p144.RowType;

    if RowType then
        local RowType2 = p144.RowType;
        RowType = u2[RowType2];

        if not RowType then
            RowType = script:FindFirstChild(RowType2);

            if RowType then
                ScreenInfo.ResizeGui(RowType);
                u2[RowType2] = RowType;
            end;
        end;
    end;

    local v148 = nil;
    local v149 = nil;
    local v150, v151;

    if RowType then
        TextButton.BackgroundColor3 = RowType.BackgroundColor3;
        local v152 = RowType:FindFirstChildOfClass("UIGradient");

        if v152 then
            v152:Clone().Parent = TextButton;
        end;

        v150 = RowType:FindFirstChild("IconPack");

        if v150 and v150:IsA("ImageLabel") then
            if not v150.Visible then
                v150 = v148;
            end;
        else
            v150 = v148;
        end;

        v151 = RowType:FindFirstChild("IconVoucher");

        if v151 and v151:IsA("ImageLabel") then
            if not v151.Visible then
                v151 = v149;
            end;
        else
            v151 = v149;
        end;
    else
        v151 = v149;
        v150 = v148;
    end;

    local u153 = u145 - math.floor(2 * TileScale + 0.5);

    local function addIcon(p154, p155, p156, p157) -- Line: 1057
        -- upvalues: RowType (copy), u153 (copy), u145 (copy), TextButton (copy)
        local v158 = p154.Size.X.Scale * RowType.Size.X.Offset + p154.Size.X.Offset;
        local v159 = p154.Size.Y.Scale * RowType.Size.Y.Offset + p154.Size.Y.Offset;
        local v160;

        if v159 > 0 then
            v160 = p155 * v158 / v159;
        else
            v160 = p155;
        end;

        if u153 < v160 then
            p155 = p155 * u153 / v160;
            v160 = u153;
        end;

        local v161 = p154:Clone();
        v161.Size = UDim2.new(0, v160, 0, p155);
        v161.Position = UDim2.new(0, (u145 - u153) / 2 + p156 * (u153 - v160) + v161.AnchorPoint.X * v160, 0, p157 + v161.AnchorPoint.Y * p155);
        v161.Parent = TextButton;
    end;

    local v162 = math_floor_ret20 + math.floor((math_floor_ret21 - math_floor_ret22) / 2);

    if v150 and v151 then
        addIcon(v150, math_floor_ret22, 0, v162);
        addIcon(v151, math_floor_ret23, 1, math_floor_ret20 + math_floor_ret21 + math_floor_ret24 - math_floor_ret23);
    elseif v150 or v151 then
        addIcon(v150 or v151, math_floor_ret22, 0.5, v162);
    else
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Icon";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.BorderSizePixel = 0;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0);
        ImageLabel.Position = UDim2.new(0.5, 0, 0, math_floor_ret20);
        ImageLabel.Size = UDim2.new(0, math_floor_ret21, 0, math_floor_ret21);
        local Icon = p144.Icon;

        if type(Icon) == "function" then
            Icon = Icon(ClientStatCache:Get());
        end;

        ImageLabel.Image = Icon or "";
        ImageLabel.Parent = TextButton;
    end;

    local DisplayName = p144.DisplayName;

    if type(DisplayName) == "function" then
        DisplayName = DisplayName(ClientStatCache:Get());
    end;

    local v163 = DisplayName or p144.Name;
    local v164;

    if p144.Sale == nil then
        v164 = false;
    else
        v164 = workspace:GetServerTimeNow() < p144.Sale.Expiration;
    end;

    if v164 then
        v163 = v163 .. " (" .. math.floor(p144.Sale.Discount * 100 + 0.5) .. "% Off)";
    end;

    if #v163 > 8 and string.sub(v163, -8) == " Voucher" then
        v163 = string.sub(v163, 1, #v163 - 8);
    end;

    makeButtonName(TextButton, v163, math_floor_ret20 + math_floor_ret21 - math_floor_ret25, math_floor_ret26, u145, Color3_fromRGB_ret10, Color3_fromRGB_ret11);
    makePriceTag(TextButton, p144, u145);

    if p146 then
        local v165 = math_floor_ret11;
        local Frame = Instance.new("Frame");
        Frame.Name = "Shadeout";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = TextButton;
        Frame.BackgroundColor3 = Color3_new_ret;
        Frame.BackgroundTransparency = 0.6;
        Frame.Size = UDim2.new(1, 0, 1, 0);

        if v165 then
            local UICorner2 = Instance.new("UICorner");
            UICorner2.CornerRadius = UDim.new(0, v165);
            UICorner2.Parent = Frame;
        end;
    end;

    return TextButton;
end;

local function makeBuyBar(u166, p167, u168, u169, p170, p171) -- Line: 1130
    -- upvalues: Translate (copy), squareOffCorners (copy), SourceSansBold (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret6 (copy), fitText (copy), math_max_ret8 (copy), TileScale (copy), Color3_new_ret (copy), math_max_ret9 (copy), TextService (copy), Color3_fromRGB_ret5 (copy), pressBuy (copy), Color3_fromRGB_ret15 (copy), pressGift (copy)
    local u172 = p171 or {};
    local u173 = u172.Radius or 0;
    local Frame = Instance.new("Frame");
    Frame.Name = "BuyBar";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.Size = UDim2.new(0, p167, 0, u168);
    local v174 = u172.Gift ~= false;
    local v175 = Translate("Gift");
    local v176 = not v174 and 0 or math.floor(p167 * 0.38);
    local v177 = p167 - v176;

    local function makePart(p178, p179, p180, u181, p182, p183, p184, p185) -- Line: 1169
        -- upvalues: u168 (copy), Frame (copy), u173 (copy), u172 (ref), squareOffCorners (ref), SourceSansBold (ref), u169 (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret6 (ref), fitText (ref), math_max_ret8 (ref), TileScale (ref), Color3_new_ret (ref)
        local TextButton = Instance.new("TextButton");
        TextButton.Name = p178;
        TextButton.Text = "";
        TextButton.AutoButtonColor = false;
        TextButton.BorderSizePixel = 0;
        TextButton.BackgroundColor3 = u181;
        TextButton.Size = UDim2.new(0, p180, 0, u168);
        TextButton.Position = UDim2.new(0, p179, 0, 0);
        TextButton.Parent = Frame;
        local u186 = { TextButton };

        if u173 > 0 then
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, u173);
            UICorner.Parent = TextButton;
            local RoundTop = u172.RoundTop;
            local RoundBottom = u172.RoundBottom;

            for _, v in ipairs((squareOffCorners(TextButton, u173, u181, RoundTop and p183, RoundTop and p184, RoundBottom and p183, RoundBottom and p184))) do
                table.insert(u186, v);
            end;
        end;

        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Label";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.BorderSizePixel = 0;
        TextLabel.Font = SourceSansBold;
        TextLabel.TextSize = u169;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.Text = "";
        TextLabel.Parent = TextButton;
        TextLabel.TextColor3 = Color3_fromRGB_ret6;
        TextLabel.Size = UDim2.new(1, 0, 1, 0);
        fitText(TextLabel, p182, u169, math_max_ret8, p180 - math.floor(4 * TileScale + 0.5));

        if p185 and not game:GetService("UserInputService").TouchEnabled then
            TextButton.MouseEnter:Connect(function() -- Line: 1204
                -- upvalues: u186 (copy), u181 (copy), Color3_new_ret (ref)
                for _, v in ipairs(u186) do
                    v.BackgroundColor3 = u181:Lerp(Color3_new_ret, 0.15);
                end;
            end);
            TextButton.MouseLeave:Connect(function() -- Line: 1210
                -- upvalues: u186 (copy), u181 (copy)
                for _, v in ipairs(u186) do
                    v.BackgroundColor3 = u181;
                end;
            end);
        end;

        return TextButton, u186, TextLabel;
    end;

    local v187 = Translate("Buy");
    local Cost = u166.Cost;
    local v188;

    if u166.Sale == nil then
        v188 = false;
    else
        v188 = workspace:GetServerTimeNow() < u166.Sale.Expiration;
    end;

    if v188 then
        Cost = math.floor(Cost * (1 - u166.Sale.Discount) + 0.5);
    end;

    local v189 = v187 .. "  " .. Cost .. "";

    if u172.Word == false or TextService:GetTextSize(v189, math_max_ret9, SourceSansBold, Vector2.new(100000, 100000)).X > v177 - math.floor(4 * TileScale + 0.5) then
        local Cost2 = u166.Cost;
        local v190;

        if u166.Sale == nil then
            v190 = false;
        else
            v190 = workspace:GetServerTimeNow() < u166.Sale.Expiration;
        end;

        if v190 then
            Cost2 = math.floor(Cost2 * (1 - u166.Sale.Discount) + 0.5);
        end;

        v189 = Cost2 .. "";
    end;

    local v191, v192, v193 = makePart("BuyButton", 0, v177, Color3_fromRGB_ret5, v189, true, not v174, not p170);

    if not p170 then
        local function v194() -- Line: 1231
            -- upvalues: pressBuy (ref), u166 (copy)
            pressBuy(u166);
        end;

        if game:GetService("UserInputService").TouchEnabled then
            v191.TouchTap:Connect(v194);
        else
            v191.MouseButton1Click:Connect(v194);
        end;
    end;

    if v174 then
        local v195 = makePart("GiftButton", v177, v176, Color3_fromRGB_ret15, v175, false, true, true);

        local function v196() -- Line: 1242
            -- upvalues: pressGift (ref), u166 (copy)
            pressGift(u166);
        end;

        if game:GetService("UserInputService").TouchEnabled then
            v195.TouchTap:Connect(v196);
        else
            v195.MouseButton1Click:Connect(v196);
        end;
    end;

    if p170 and v174 then
        for _, v in ipairs(v192) do
            v.BackgroundColor3 = Color3_fromRGB_ret5:Lerp(Color3_new_ret, 0.4);
        end;

        v193.TextColor3 = Color3_fromRGB_ret6:Lerp(Color3_new_ret, 0.4);
    elseif p170 and u172.Shade ~= false then
        local v197 = nil;

        if u173 > 0 and u172.RoundTop then
            if not u172.RoundBottom then
                u173 = v197;
            end;
        else
            u173 = v197;
        end;

        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Shadeout";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        Frame2.BackgroundColor3 = Color3_new_ret;
        Frame2.BackgroundTransparency = 0.6;
        Frame2.Size = UDim2.new(1, 0, 1, 0);

        if u173 then
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, u173);
            UICorner.Parent = Frame2;
        end;
    end;

    return Frame;
end;

local function addBuyStrip(p198, p199, p200) -- Line: 1271
    -- upvalues: math_floor_ret34 (copy), math_floor_ret44 (copy), makeBuyBar (copy), math_floor_ret32 (copy), math_floor_ret9 (copy), math_max_ret13 (copy), getBoughtMessage (copy), math_floor_ret46 (copy)
    local Offset = p198.Size.Y.Offset;
    local v201 = math_floor_ret34 + math_floor_ret44 + math_floor_ret34;
    local Frame = Instance.new("Frame");
    Frame.Name = "BuyStrip";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p198;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = p198.BackgroundColor3;
    Frame.Position = UDim2.new(0, 0, 0, Offset);
    Frame.Size = UDim2.new(1, 0, 0, v201);
    local v202 = makeBuyBar(p199, math.min(math_floor_ret32, p200 - 2 * math_floor_ret9), math_floor_ret44, math_max_ret13, getBoughtMessage(p199), {
        RoundTop = true,
        RoundBottom = true,
        Radius = math_floor_ret46
    });
    v202.AnchorPoint = Vector2.new(0.5, 0);
    v202.Position = UDim2.new(0, p200 / 2, 0, math_floor_ret34);
    v202.Parent = Frame;

    return Offset + v201;
end;

local function bounceEgg(p203) -- Line: 1299
    -- upvalues: math_floor_ret27 (copy), math_floor_ret28 (copy), TweenService (copy), TweenInfo_new_ret (copy), math_floor_ret31 (copy), TweenInfo_new_ret2 (copy), TweenInfo_new_ret3 (copy)
    local Icon = p203:FindFirstChild("Icon", true);

    if not (Icon and Icon:IsDescendantOf(game)) then
        return;
    end;

    local UDim2_new_ret = UDim2.new(0.5, 0, 0, math_floor_ret27 + math_floor_ret28 / 2);
    local v204 = TweenService:Create(Icon, TweenInfo_new_ret, {
        Position = UDim2_new_ret - UDim2.new(0, 0, 0, math_floor_ret31)
    });
    local u205 = TweenService:Create(Icon, TweenInfo_new_ret2, {
        Position = UDim2_new_ret
    });
    v204.Completed:Connect(function() -- Line: 1312
        -- upvalues: Icon (copy), u205 (copy)
        if Icon:IsDescendantOf(game) then
            u205:Play();
        end;
    end);
    v204:Play();
    task.spawn(function() -- Line: 1321
        -- upvalues: Icon (copy), TweenService (ref), TweenInfo_new_ret3 (ref)
        for _, v in ipairs({ -7, 7, -3.5, 3.5, 0 }) do
            if not Icon:IsDescendantOf(game) then
                return;
            end;

            TweenService:Create(Icon, TweenInfo_new_ret3, {
                Rotation = v
            }):Play();
            task.wait(TweenInfo_new_ret3.Time);
        end;
    end);
end;

local function makeChancesButton(u206) -- Line: 1331
    -- upvalues: Color3_fromRGB_ret7 (copy), SourceSansBold (copy), Color3_new_ret2 (copy)
    local EggOddsText = require(game.ReplicatedStorage.EggOddsText);
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "ChancesButton";
    TextButton.BackgroundColor3 = Color3_fromRGB_ret7;
    TextButton.BorderSizePixel = 0;
    TextButton.Font = SourceSansBold;
    TextButton.AutoLocalize = not EggOddsText.IsKorean();
    TextButton.Text = EggOddsText.Get("SeeChances");
    TextButton.TextColor3 = Color3_new_ret2;
    TextButton.TextScaled = true;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0.08, 0);
    UIPadding.PaddingRight = UDim.new(0.08, 0);
    UIPadding.PaddingTop = UDim.new(0.1, 0);
    UIPadding.PaddingBottom = UDim.new(0.1, 0);
    UIPadding.Parent = TextButton;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.2, 0);
    UICorner.Parent = TextButton;
    TextButton.Activated:Connect(function() -- Line: 1359
        -- upvalues: u206 (copy)
        require(game.ReplicatedStorage.Gui.EggOddsPopup).Show(u206.ChancesEggType);
    end);

    return TextButton;
end;

local function makeEggCard(p207, p208, p209) -- Line: 1367
    -- upvalues: Color3_fromRGB_ret13 (copy), u15 (copy), math_floor_ret11 (copy), math_floor_ret35 (copy), Highway (copy), math_max_ret10 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), math_floor_ret36 (copy), ClientStatCache (copy), Color3_fromRGB_ret4 (copy), TileScale (copy), SourceSansBold (copy), math_max_ret11 (copy), math_floor_ret38 (copy), makeChancesButton (copy), math_floor_ret40 (copy), math_floor_ret42 (copy), math_max_ret12 (copy), math_floor_ret43 (copy), makeBuyBar (copy), math_floor_ret32 (copy), math_floor_ret44 (copy), math_max_ret13 (copy), math_floor_ret46 (copy)
    local DealText = require(game.ReplicatedStorage.EggOddsText).GetDealText(p207.Name);
    local v210 = p207.Name .. " Card";
    local Frame = Instance.new("Frame");
    Frame.Name = v210;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret13;
    Frame.Size = UDim2.new(0, p208, 0, u15);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret11);
    UICorner.Parent = Frame;
    local v211 = p208 - 2 * math_floor_ret35;
    local v212 = math_floor_ret35;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret10;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.Parent = Frame;
    TextLabel.TextColor3 = Color3_fromRGB_ret3;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.Position = UDim2.new(0, math_floor_ret35, 0, v212);
    TextLabel.Size = UDim2.new(0, v211, 0, math_floor_ret36);
    local DisplayName = p207.DisplayName;

    if type(DisplayName) == "function" then
        DisplayName = DisplayName(ClientStatCache:Get());
    end;

    local v213 = DisplayName or p207.Name;
    local v214;

    if p207.Sale == nil then
        v214 = false;
    else
        v214 = workspace:GetServerTimeNow() < p207.Sale.Expiration;
    end;

    if v214 then
        v213 = v213 .. " (" .. math.floor(p207.Sale.Discount * 100 + 0.5) .. "% Off)";
    end;

    TextLabel.Text = v213;
    local v215 = math_max_ret10;
    TextLabel.TextWrapped = true;
    TextLabel.TextScaled = true;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = v215;
    UITextSizeConstraint.MinTextSize = math.min(8, v215);
    UITextSizeConstraint.Parent = TextLabel;
    local math_floor_ret77 = math.floor(2 * TileScale + 0.5);
    local math_max_ret20 = math.max(1, math_floor_ret77);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret4;
    UIStroke.Thickness = math_max_ret20;
    UIStroke.Parent = TextLabel;
    local v216 = v212 + math_floor_ret36;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Description";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.BorderSizePixel = 0;
    TextLabel2.Font = SourceSansBold;
    TextLabel2.TextSize = math_max_ret11;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.Text = "";
    TextLabel2.Parent = Frame;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.Position = UDim2.new(0, math_floor_ret35, 0, v216);
    TextLabel2.Size = UDim2.new(0, v211, 0, math_floor_ret38);
    local Description = p207.Description;

    if type(Description) == "function" then
        Description = Description(ClientStatCache:Get());
    end;

    TextLabel2.Text = Description or "";
    local v217 = math_max_ret11;
    TextLabel2.TextWrapped = true;
    TextLabel2.TextScaled = true;
    local UITextSizeConstraint2 = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint2.MaxTextSize = v217;
    UITextSizeConstraint2.MinTextSize = math.min(8, v217);
    UITextSizeConstraint2.Parent = TextLabel2;

    if DealText and DealText.Description then
        TextLabel2.AutoLocalize = false;
        TextLabel2.Text = DealText.Description;
    end;

    local v218 = v216 + math_floor_ret38;
    local v219;

    if p207.ChancesEggType then
        local v220 = makeChancesButton(p207);
        v220.AnchorPoint = Vector2.new(1, 0.5);
        v220.Position = UDim2.new(0, math_floor_ret35 + v211, 0, v218 + math_floor_ret40 / 2);
        v220.Size = UDim2.new(0, math_floor_ret42, 0, math_floor_ret40 - math.floor(2 * TileScale + 0.5));
        v220.Parent = Frame;
        v219 = v211 - math_floor_ret42 - math.floor(6 * TileScale + 0.5);
    else
        v219 = v211;
    end;

    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Subtext";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.BorderSizePixel = 0;
    TextLabel3.Font = SourceSansBold;
    TextLabel3.TextSize = math_max_ret12;
    TextLabel3.TextColor3 = Color3_fromRGB_ret;
    TextLabel3.Text = "";
    TextLabel3.Parent = Frame;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.Position = UDim2.new(0, math_floor_ret35, 0, v218);
    TextLabel3.Size = UDim2.new(0, v219, 0, math_floor_ret40);
    local v221;

    if p209 then
        v221 = p209;
    else
        local v222;

        if p207.Sale == nil then
            v222 = false;
        else
            v222 = workspace:GetServerTimeNow() < p207.Sale.Expiration;
        end;

        if v222 then
            v221 = p207.Sale.Description or "";
        else
            local Subtext = p207.Subtext;

            if type(Subtext) == "function" then
                Subtext = Subtext(ClientStatCache:Get());
            end;

            v221 = Subtext or "";
        end;
    end;

    TextLabel3.Text = v221;
    local v223 = math_max_ret12;
    TextLabel3.TextWrapped = true;
    TextLabel3.TextScaled = true;
    local UITextSizeConstraint3 = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint3.MaxTextSize = v223;
    UITextSizeConstraint3.MinTextSize = math.min(8, v223);
    UITextSizeConstraint3.Parent = TextLabel3;

    if DealText and (DealText.Subtext and not p209) then
        TextLabel3.AutoLocalize = false;
        TextLabel3.Text = DealText.Subtext;
    end;

    local v224 = makeBuyBar(p207, math.min(math_floor_ret32, v211), math_floor_ret44, math_max_ret13, p209, {
        RoundTop = true,
        RoundBottom = true,
        Radius = math_floor_ret46
    });
    v224.AnchorPoint = Vector2.new(0.5, 0);
    v224.Position = UDim2.new(0.5, 0, 0, v218 + math_floor_ret40 + math_floor_ret43);
    v224.Parent = Frame;

    return Frame;
end;

local function makeIsland(p225, p226, p227) -- Line: 1454
    -- upvalues: Color3_fromRGB_ret2 (copy), math_floor_ret11 (copy), squareOffCorners (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = p225;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame.Size = UDim2.new(0, p226, 0, p227);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret11);
    UICorner.Parent = Frame;
    squareOffCorners(Frame, math_floor_ret11, Color3_fromRGB_ret2, false, true, true, true);

    return Frame;
end;

local function addIslandShade(u228) -- Line: 1476
    -- upvalues: math_floor_ret11 (copy), Color3_new_ret (copy)
    local u229 = math_floor_ret11;

    local function makePiece(p230, p231, p232, p233, p234) -- Line: 1492
        -- upvalues: u228 (copy), Color3_new_ret (ref), u229 (copy)
        local Frame = Instance.new("Frame");
        Frame.Name = p230;
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = u228;
        Frame.ClipsDescendants = true;
        Frame.Position = p231;
        Frame.Size = p232;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Shade";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        Frame2.BackgroundColor3 = Color3_new_ret;
        Frame2.BackgroundTransparency = 0.6;
        Frame2.Position = p233;
        Frame2.Size = p234;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, u229);
        UICorner.Parent = Frame2;
    end;

    local UDim2_new_ret = UDim2.new(0, 0, 0, 0);
    local UDim2_new_ret2 = UDim2.new(1, 0, 0, u229);
    local UDim2_new_ret3 = UDim2.new(0, -u229, 0, 0);
    local UDim2_new_ret4 = UDim2.new(1, u229, 0, 3 * u229);
    local Frame = Instance.new("Frame");
    Frame.Name = "ShadeoutTop";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = u228;
    Frame.ClipsDescendants = true;
    Frame.Position = UDim2_new_ret;
    Frame.Size = UDim2_new_ret2;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Shade";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.BackgroundColor3 = Color3_new_ret;
    Frame2.BackgroundTransparency = 0.6;
    Frame2.Position = UDim2_new_ret3;
    Frame2.Size = UDim2_new_ret4;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, u229);
    UICorner.Parent = Frame2;
    local UDim2_new_ret5 = UDim2.new(0, 0, 0, u229);
    local UDim2_new_ret6 = UDim2.new(1, 0, 1, -u229);
    local UDim2_new_ret7 = UDim2.new(0, 0, 0, -3 * u229);
    local UDim2_new_ret8 = UDim2.new(1, 0, 1, 3 * u229);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Shadeout";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = u228;
    Frame3.ClipsDescendants = true;
    Frame3.Position = UDim2_new_ret5;
    Frame3.Size = UDim2_new_ret6;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Shade";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Parent = Frame3;
    Frame4.BackgroundColor3 = Color3_new_ret;
    Frame4.BackgroundTransparency = 0.6;
    Frame4.Position = UDim2_new_ret7;
    Frame4.Size = UDim2_new_ret8;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, u229);
    UICorner2.Parent = Frame4;
end;

local function makeTierRow(u235, p236, u237) -- Line: 1517
    -- upvalues: math_floor_ret48 (copy), math_floor_ret69 (copy), math_floor_ret63 (copy), math_floor_ret64 (copy), Translate (copy), ClientStatCache (copy), math_floor_ret62 (copy), math_floor_ret71 (copy), wrappedTextFits (copy), math_max_ret17 (copy), SourceSansBold (copy), math_floor_ret54 (copy), math_floor_ret58 (copy), math_floor_ret60 (copy), TextService (copy), math_max_ret16 (copy), math_floor_ret61 (copy), math_floor_ret68 (copy), makeIsland (copy), math_floor_ret50 (copy), math_floor_ret51 (copy), math_floor_ret55 (copy), math_floor_ret49 (copy), Highway (copy), math_max_ret15 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), math_floor_ret56 (copy), Color3_fromRGB_ret4 (copy), TileScale (copy), fitWrappedText (copy), giveRowsRoom (copy), fitText (copy), u19 (copy), math_max_ret18 (copy), makeChancesButton (copy), math_floor_ret67 (copy), math_floor_ret42 (copy), u9 (ref), Color3_new_ret3 (copy), Color3_fromRGB_ret14 (copy), makeBuyBar (copy), math_floor_ret52 (copy), math_max_ret14 (copy), getBoughtMessage (copy), math_floor_ret46 (copy), math_floor_ret70 (copy), math_floor_ret72 (copy), dealNote (copy), math_floor_ret73 (copy), u17 (copy), math_floor_ret74 (copy), math_floor_ret76 (copy), math_max_ret19 (copy), Font_new_ret (copy), u16 (copy), Color3_fromRGB_ret5 (copy), u18 (copy), MouseoverBox (copy), pressBuy (copy)
    local v238 = p236[1];
    local v239 = #p236;
    local v240 = u237 - 2 * math_floor_ret48;
    local math_max_ret20 = math.max(v239, 4);
    local math_floor_ret77 = math.floor((v240 - math_floor_ret69 * (math_max_ret20 - 1)) / math_max_ret20);
    local v241 = math_floor_ret48 + v239 * (math_floor_ret77 + math_floor_ret69) - math_floor_ret69 + math_floor_ret63;
    local v242 = u237 - math_floor_ret48 - v241;
    local v243 = math_floor_ret64 <= v242;
    local v244 = u235.Odds and v238.ChancesEggType ~= nil;
    local v245;

    if v244 then
        v245 = require(game.ReplicatedStorage.EggOddsText).GetDealText(v238.Name);
    else
        v245 = nil;
    end;

    local v246;

    if u235.NoDescription then
        v246 = "";
    elseif v245 and v245.Description then
        v246 = v245.Description;
    else
        local Description = u235.Description;

        if not Description then
            local Description2 = v238.Description;

            if type(Description2) == "function" then
                Description2 = Description2(ClientStatCache:Get());
            end;

            Description = Description2 or "";
        end;

        v246 = Translate(Description);
    end;

    local v247 = v243 and v244;
    local v248 = math_floor_ret62 + math_floor_ret71;
    local v249 = v243 and not v244 and wrappedTextFits(v246, math_max_ret17, SourceSansBold, v242, v248);
    local u250 = math_floor_ret48;
    local v251 = u250 + math_floor_ret54;
    local v252, v253;

    if v246 == "" or v249 then
        v252 = 0;
        v253 = 0;
    else
        v252 = v251 + math_floor_ret58;

        if u235.OneLineDescription then
            v253 = math_floor_ret60;
        else
            local Y = TextService:GetTextSize(v246, math_max_ret16, SourceSansBold, Vector2.new(v240, 100000)).Y;
            v253 = math.min(Y, math_floor_ret61);
        end;

        v251 = v252 + v253;
    end;

    local v254;

    if v244 and not v247 then
        v254 = v251 + math_floor_ret58;
        v251 = v254 + math_floor_ret68;
    else
        v254 = 0;
    end;

    local v255 = v251 + math_floor_ret62;
    local v256 = v255 + math_floor_ret71 + math_floor_ret48;
    local u257 = makeIsland(u235.Title .. " Row", u237, v256);
    local u258 = math_floor_ret50;

    if u235.NoGift then
        u258 = math_floor_ret51;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Icon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.Position = UDim2.new(0, math_floor_ret48, 0, u250);
    ImageLabel.Size = UDim2.new(0, math_floor_ret55, 0, math_floor_ret55);
    local Icon = v238.Icon;

    if type(Icon) == "function" then
        Icon = Icon(ClientStatCache:Get());
    end;

    ImageLabel.Image = Icon or "";
    ImageLabel.Parent = u257;
    local v259 = math_floor_ret48 + math_floor_ret55 + math_floor_ret49;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret15;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.Parent = u257;
    TextLabel.TextColor3 = Color3_fromRGB_ret3;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.Position = UDim2.new(0, v259, 0, u250 + math.floor((math_floor_ret54 - math_floor_ret56) / 2));
    TextLabel.Size = UDim2.new(0, u237 - math_floor_ret48 - u258 - math_floor_ret49 - v259, 0, math_floor_ret56);
    TextLabel.Text = u235.Title;
    local v260 = math_max_ret15;
    TextLabel.TextWrapped = true;
    TextLabel.TextScaled = true;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = v260;
    UITextSizeConstraint.MinTextSize = math.min(8, v260);
    UITextSizeConstraint.Parent = TextLabel;
    local math_floor_ret78 = math.floor(2 * TileScale + 0.5);
    local math_max_ret21 = math.max(1, math_floor_ret78);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret4;
    UIStroke.Thickness = math_max_ret21;
    UIStroke.Parent = TextLabel;

    if v246 ~= "" then
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Description";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.BorderSizePixel = 0;
        TextLabel2.Font = SourceSansBold;
        TextLabel2.TextSize = math_max_ret16;
        TextLabel2.TextColor3 = Color3_fromRGB_ret;
        TextLabel2.Text = "";
        TextLabel2.Parent = u257;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;

        if v249 then
            TextLabel2.Position = UDim2.new(0, v241, 0, v255 - math_floor_ret62);
            TextLabel2.Size = UDim2.new(0, v242, 0, v248);
            fitWrappedText(TextLabel2, v246, math_max_ret16, math_max_ret17, v242, v248);
            giveRowsRoom(TextLabel2);
        elseif u235.OneLineDescription then
            TextLabel2.Position = UDim2.new(0, math_floor_ret48, 0, v252);
            TextLabel2.Size = UDim2.new(0, v240, 0, v253);
            fitText(TextLabel2, v246, math_max_ret16, u19, v240);
        else
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel2.Position = UDim2.new(0, math_floor_ret48, 0, v252);
            TextLabel2.Size = UDim2.new(0, v240, 0, v253);
            fitWrappedText(TextLabel2, v246, math_max_ret16, u19, v240, v253);
            giveRowsRoom(TextLabel2);
        end;
    end;

    if v244 then
        local v261 = v245 and v245.Subtext;

        if not v261 then
            local v262;

            if v238.Sale == nil then
                v262 = false;
            else
                v262 = workspace:GetServerTimeNow() < v238.Sale.Expiration;
            end;

            local v263;

            if v262 then
                v263 = v238.Sale.Description or "";
            else
                local Subtext = v238.Subtext;

                if type(Subtext) == "function" then
                    Subtext = Subtext(ClientStatCache:Get());
                end;

                v263 = Subtext or "";
            end;

            v261 = Translate(v263);
        end;

        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Subtext";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.BorderSizePixel = 0;
        TextLabel2.Font = SourceSansBold;
        TextLabel2.TextSize = math_max_ret18;
        TextLabel2.TextColor3 = Color3_fromRGB_ret;
        TextLabel2.Text = "";
        TextLabel2.Parent = u257;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        local v264 = makeChancesButton(v238);
        v264.Parent = u257;

        if v247 then
            local v265 = math_floor_ret71 - math_floor_ret68 - math_floor_ret67;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel2.Position = UDim2.new(0, v241, 0, v255);
            TextLabel2.Size = UDim2.new(0, v242, 0, v265);
            fitWrappedText(TextLabel2, v261, math_max_ret18, u19, v242, v265);
            v264.AnchorPoint = Vector2.new(0, 1);
            v264.Position = UDim2.new(0, v241, 0, v255 + math_floor_ret71);
            v264.Size = UDim2.new(0, math.min(math_floor_ret42, v242), 0, math_floor_ret68);
        else
            local v266 = v240 - math_floor_ret42 - math_floor_ret49;
            TextLabel2.Position = UDim2.new(0, math_floor_ret48, 0, v254);
            TextLabel2.Size = UDim2.new(0, v266, 0, math_floor_ret68);
            fitText(TextLabel2, v261, math_max_ret18, u19, v266);
            v264.AnchorPoint = Vector2.new(1, 0);
            v264.Position = UDim2.new(0, u237 - math_floor_ret48, 0, v254);
            v264.Size = UDim2.new(0, math_floor_ret42, 0, math_floor_ret68);
        end;
    end;

    local u267 = {};
    local u268 = nil;
    local u269 = nil;

    local function choose(p270) -- Line: 1721
        -- upvalues: u269 (ref), u9 (ref), u235 (copy), u267 (copy), Color3_new_ret3 (ref), Color3_fromRGB_ret14 (ref), u268 (ref), makeBuyBar (ref), u258 (ref), math_floor_ret52 (ref), math_max_ret14 (ref), getBoughtMessage (ref), math_floor_ret46 (ref), u237 (copy), math_floor_ret48 (ref), u250 (copy), math_floor_ret54 (ref), u257 (copy)
        u269 = p270;
        u9[u235.Title] = p270.Name;

        for _, v in ipairs(u267) do
            if v.Deal == p270 then
                v.Button.BackgroundColor3 = Color3_new_ret3;
            else
                v.Button.BackgroundColor3 = Color3_fromRGB_ret14;
            end;
        end;

        if u268 then
            u268:Destroy();
        end;

        u268 = makeBuyBar(p270, u258, math_floor_ret52, math_max_ret14, getBoughtMessage(p270), {
            RoundTop = true,
            RoundBottom = true,
            Radius = math_floor_ret46,
            Gift = not u235.NoGift
        });
        u268.AnchorPoint = Vector2.new(1, 0);
        u268.Position = UDim2.new(0, u237 - math_floor_ret48, 0, u250 + math.floor((math_floor_ret54 - math_floor_ret52) / 2));
        u268.Parent = u257;
    end;

    for i, v in ipairs(p236) do
        local v271 = math_floor_ret48 + (i - 1) * (math_floor_ret77 + math_floor_ret69);
        local v272;

        if i == v239 and v239 == math_max_ret20 then
            v272 = u237 - math_floor_ret48 - v271;
        else
            v272 = math_floor_ret77;
        end;

        local v273 = math_floor_ret71;

        if v239 > 1 then
            v273 = math.floor(math_floor_ret70 + (math_floor_ret71 - math_floor_ret70) * (i - 1) / (v239 - 1) + 0.5);
        end;

        local v274 = v.Name .. " Tier";
        local TextButton = Instance.new("TextButton");
        TextButton.Name = v274;
        TextButton.Text = "";
        TextButton.AutoButtonColor = false;
        TextButton.BorderSizePixel = 0;
        TextButton.BackgroundColor3 = Color3_fromRGB_ret14;
        TextButton.Size = UDim2.new(0, v272, 0, v273);
        TextButton.AnchorPoint = Vector2.new(0, 1);
        TextButton.Position = UDim2.new(0, v271, 0, v255 + math_floor_ret71);
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, math_floor_ret72);
        UICorner.Parent = TextButton;
        TextButton.Parent = u257;
        local v275 = v.Count or "";
        local v276 = v275 == "" and "x1" or v275;

        if u235.BareCounts and (#v276 > 1 and string.sub(v276, 1, 1) == "x") then
            v276 = string.sub(v276, 2);
        end;

        local v277 = Translate("for") .. " ";
        local Cost = v.Cost;
        local v278;

        if v.Sale == nil then
            v278 = false;
        else
            v278 = workspace:GetServerTimeNow() < v.Sale.Expiration;
        end;

        if v278 then
            Cost = math.floor(Cost * (1 - v.Sale.Discount) + 0.5);
        end;

        local v279 = Cost .. "";
        local v280 = v244 and i == 1 and "" or dealNote(v);

        if v280 ~= "" then
            v280 = "(" .. Translate(v280) .. ")";
        end;

        local v281 = v272 - 2 * math_floor_ret73;
        local v282 = false;
        local v283;

        if v280 == "" then
            v283 = 0;
        else
            v283 = u17;

            if v281 < TextService:GetTextSize(v280, u19, SourceSansBold, Vector2.new(100000, 100000)).X and math_floor_ret74 + math_floor_ret76 + 2 * u17 <= v273 then
                v283 = 2 * u17;
                v282 = true;
            end;
        end;

        local math_floor_ret79 = math.floor((v273 - (math_floor_ret74 + math_floor_ret76 + v283)) / 2);
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Count";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.BorderSizePixel = 0;
        TextLabel2.Font = SourceSansBold;
        TextLabel2.TextSize = math_max_ret19;
        TextLabel2.TextColor3 = Color3_fromRGB_ret;
        TextLabel2.Text = "";
        TextLabel2.Parent = TextButton;
        TextLabel2.Position = UDim2.new(0, math_floor_ret73, 0, math_floor_ret79);
        TextLabel2.Size = UDim2.new(0, v281, 0, math_floor_ret74);
        fitText(TextLabel2, v276, math_max_ret19, u19, (math.floor(v281 * 0.96)));
        TextLabel2.FontFace = Font_new_ret;
        local v284 = math_floor_ret79 + math_floor_ret74;
        local v285 = v277 .. v279;
        local v286 = u16;
        local u287 = v;

        while u19 < v286 and v281 < TextService:GetTextSize(v285, v286, SourceSansBold, Vector2.new(100000, 100000)).X do
            v286 = v286 - 1;
        end;

        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Cost";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.BorderSizePixel = 0;
        TextLabel3.Font = SourceSansBold;
        TextLabel3.TextSize = v286;
        TextLabel3.TextColor3 = Color3_fromRGB_ret;
        TextLabel3.Text = "";
        TextLabel3.Parent = TextButton;
        TextLabel3.AutoLocalize = false;
        TextLabel3.RichText = true;
        TextLabel3.Text = v277 .. "<font color=\"#" .. Color3_fromRGB_ret5:ToHex() .. "\">" .. v279 .. "</font>";
        TextLabel3.TextScaled = v281 < TextService:GetTextSize(v285, v286, SourceSansBold, Vector2.new(100000, 100000)).X;
        TextLabel3.Position = UDim2.new(0, math_floor_ret73, 0, v284);
        TextLabel3.Size = UDim2.new(0, v281, 0, math_floor_ret76);
        local v288 = v284 + math_floor_ret76;

        if v280 ~= "" then
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "Note";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.BorderSizePixel = 0;
            TextLabel4.Font = SourceSansBold;
            TextLabel4.TextSize = u18;
            TextLabel4.TextColor3 = Color3_fromRGB_ret;
            TextLabel4.Text = "";
            TextLabel4.Parent = TextButton;
            TextLabel4.Position = UDim2.new(0, math_floor_ret73, 0, v288);
            TextLabel4.Size = UDim2.new(0, v281, 0, v283);

            if v282 then
                fitWrappedText(TextLabel4, v280, u18, u19, v281, v283);
            else
                fitText(TextLabel4, v280, u18, u19, v281);
            end;
        end;

        local Description = u287.Description;

        if type(Description) == "function" then
            Description = Description(ClientStatCache:Get());
        end;

        local v289 = Description or "";
        local Subtext = u287.Subtext;

        if type(Subtext) == "function" then
            Subtext = Subtext(ClientStatCache:Get());
        end;

        local v290 = Subtext or "";

        if v290 ~= "" then
            v289 = v289 .. "\n" .. v290;
        end;

        if v289 ~= "" then
            MouseoverBox.Register(TextButton, v289);
        end;

        table.insert(u267, {
            Deal = u287,
            Button = TextButton
        });

        local function v291() -- Line: 1864
            -- upvalues: u269 (ref), u287 (copy), choose (copy), getBoughtMessage (ref), pressBuy (ref)
            if u269 == u287 then
                if not getBoughtMessage(u287) then
                    pressBuy(u287);
                end;

                return;
            end;

            choose(u287);
        end;

        if game:GetService("UserInputService").TouchEnabled then
            TextButton.TouchTap:Connect(v291);
        else
            TextButton.MouseButton1Click:Connect(v291);
        end;
    end;

    local v292 = p236[1];

    for _, v in ipairs(p236) do
        if v.Name == u9[u235.Title] then
            v292 = v;
        end;
    end;

    choose(v292);

    return u257, v256;
end;

local function makeSmallRow(p293, p294, p295) -- Line: 1889
    -- upvalues: getBoughtMessage (copy), math_floor_ret48 (copy), u21 (copy), math_floor_ret49 (copy), Translate (copy), ClientStatCache (copy), TextService (copy), u24 (copy), SourceSansBold (copy), u25 (copy), u26 (copy), u20 (copy), u22 (copy), makeIsland (copy), makeBuyBar (copy), math_floor_ret50 (copy), u28 (copy), u29 (copy), math_floor_ret46 (copy), Highway (copy), u23 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), TileScale (copy), fitWrappedText (copy), math_max_ret8 (copy), giveRowsRoom (copy), u27 (copy), addIslandShade (copy)
    local v296 = getBoughtMessage(p293);
    local v297 = math_floor_ret48 + u21 + math_floor_ret49;
    local v298 = p294 - v297 - math_floor_ret48;
    local v299 = p295 and p295.Description;

    if not v299 then
        local Description = p293.Description;

        if type(Description) == "function" then
            Description = Description(ClientStatCache:Get());
        end;

        v299 = Description or "";
    end;

    local v300 = Translate(v299);
    local Y = TextService:GetTextSize(v300, u24, SourceSansBold, Vector2.new(v298, 100000)).Y;
    local math_min_ret = math.min(Y, u25);
    local v301;

    if p293.Sale == nil then
        v301 = false;
    else
        v301 = workspace:GetServerTimeNow() < p293.Sale.Expiration;
    end;

    local v302;

    if v301 then
        v302 = p293.Sale.Description or "";
    else
        local Subtext = p293.Subtext;

        if type(Subtext) == "function" then
            Subtext = Subtext(ClientStatCache:Get());
        end;

        v302 = Subtext or "";
    end;

    if p295 and p295.Subtext then
        local v303;

        if p293.Sale == nil then
            v303 = false;
        else
            v303 = workspace:GetServerTimeNow() < p293.Sale.Expiration;
        end;

        if not v303 then
            v302 = p295.Subtext;
        end;
    end;

    local v304 = v296 or v302;
    local math_max_ret20 = math.max(u20 + u22 + math_min_ret + (v304 == "" and 0 or (u26 or 0)) + u20, u20 + u21 + u20);
    local v305 = makeIsland(p293.Name .. " SmallRow", p294, math_max_ret20);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Icon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.AnchorPoint = Vector2.new(0, 0.5);
    ImageLabel.Position = UDim2.new(0, math_floor_ret48, 0.5, 0);
    ImageLabel.Size = UDim2.new(0, u21, 0, u21);
    local Icon = p293.Icon;

    if type(Icon) == "function" then
        Icon = Icon(ClientStatCache:Get());
    end;

    ImageLabel.Image = Icon or "";
    ImageLabel.Parent = v305;
    local v306 = makeBuyBar(p293, math_floor_ret50, u28, u29, v296, {
        RoundTop = true,
        RoundBottom = true,
        Shade = false,
        Radius = math_floor_ret46
    });
    v306.AnchorPoint = Vector2.new(1, 0);
    v306.Position = UDim2.new(0, p294 - math_floor_ret48, 0, u20 + math.floor((u22 - u28) / 2));
    v306.Parent = v305;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = u23;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.Parent = v305;
    TextLabel.TextColor3 = Color3_fromRGB_ret3;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.Position = UDim2.new(0, v297, 0, u20);
    TextLabel.Size = UDim2.new(0, p294 - math_floor_ret48 - math_floor_ret50 - math_floor_ret49 - v297, 0, u22);
    local DisplayName = p293.DisplayName;

    if type(DisplayName) == "function" then
        DisplayName = DisplayName(ClientStatCache:Get());
    end;

    local v307 = DisplayName or p293.Name;
    local v308;

    if p293.Sale == nil then
        v308 = false;
    else
        v308 = workspace:GetServerTimeNow() < p293.Sale.Expiration;
    end;

    if v308 then
        v307 = v307 .. " (" .. math.floor(p293.Sale.Discount * 100 + 0.5) .. "% Off)";
    end;

    TextLabel.Text = v307;
    local v309 = u23;
    TextLabel.TextWrapped = true;
    TextLabel.TextScaled = true;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = v309;
    UITextSizeConstraint.MinTextSize = math.min(8, v309);
    UITextSizeConstraint.Parent = TextLabel;
    local math_floor_ret77 = math.floor(2 * TileScale + 0.5);
    local math_max_ret21 = math.max(1, math_floor_ret77);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret4;
    UIStroke.Thickness = math_max_ret21;
    UIStroke.Parent = TextLabel;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Description";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.BorderSizePixel = 0;
    TextLabel2.Font = SourceSansBold;
    TextLabel2.TextSize = u24;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.Text = "";
    TextLabel2.Parent = v305;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel2.Position = UDim2.new(0, v297, 0, u20 + u22);
    TextLabel2.Size = UDim2.new(0, v298, 0, math_min_ret);
    fitWrappedText(TextLabel2, v300, u24, math_max_ret8, v298, math_min_ret);
    giveRowsRoom(TextLabel2);

    if v304 ~= "" then
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Subtext";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.BorderSizePixel = 0;
        TextLabel3.Font = SourceSansBold;
        TextLabel3.TextSize = u27;
        TextLabel3.TextColor3 = Color3_fromRGB_ret;
        TextLabel3.Text = "";
        TextLabel3.Parent = v305;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.Position = UDim2.new(0, v297, 0, u20 + u22 + math_min_ret);
        TextLabel3.Size = UDim2.new(0, v298, 0, u26);
        TextLabel3.Text = v304;
        local v310 = u27;
        TextLabel3.TextWrapped = true;
        TextLabel3.TextScaled = true;
        local UITextSizeConstraint2 = Instance.new("UITextSizeConstraint");
        UITextSizeConstraint2.MaxTextSize = v310;
        UITextSizeConstraint2.MinTextSize = math.min(8, v310);
        UITextSizeConstraint2.Parent = TextLabel3;
    end;

    if v296 then
        addIslandShade(v305);

        if v306:FindFirstChild("GiftButton") then
            v306.Parent = nil;
            v306.Parent = v305;
        end;
    end;

    return v305, math_max_ret20;
end;

local function createSections(u311, p312, u313, u314) -- Line: 1995
    -- upvalues: TweenService (copy), TweenInfo_new_ret4 (copy), math_floor_ret9 (copy), math_floor_ret10 (copy), u30 (copy), u8 (ref), trimRow (copy), Color3_fromRGB_ret9 (copy), addBuyStrip (copy), makeEggCard (copy), getBoughtMessage (copy), u15 (copy), bounceEgg (copy), TileScale (copy), math_floor_ret12 (copy), u13 (copy), u14 (copy), math_floor_ret11 (copy), Color3_fromRGB_ret13 (copy), makeVoucherButton (copy), makeEggButton (copy), isDealShown (copy), u7 (copy), makeMenuTitle (copy), u12 (copy), math_floor_ret6 (copy), makeSectionHeader (copy), math_floor_ret (copy), math_floor_ret4 (copy), math_floor_ret5 (copy), makeTierRow (copy), math_floor_ret47 (copy), makeSmallRow (copy)
    local u315 = p312 or u311.Frame:FindFirstChild("Content");
    local Frame = Instance.new("Frame");
    Frame.Name = "ShopList";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    local u316 = 0;

    local function measureWidth() -- Line: 2009
        -- upvalues: u316 (ref), u315 (ref), u311 (copy)
        u316 = u315.AbsoluteSize.X;

        if u316 <= 0 then
            u316 = u311.RowSize.X.Offset;
        end;

        local math_floor_ret77 = math.floor(u316 - u315.ScrollBarThickness - 2 + 0.5);
        local X = u315.AbsoluteWindowSize.X;

        if X > 0 then
            if X >= math_floor_ret77 then
                X = math_floor_ret77;
            end;
        else
            X = math_floor_ret77;
        end;

        return X;
    end;

    u316 = u315.AbsoluteSize.X;

    if u316 <= 0 then
        u316 = u311.RowSize.X.Offset;
    end;

    local math_floor_ret77 = math.floor(u316 - u315.ScrollBarThickness - 2 + 0.5);
    local X = u315.AbsoluteWindowSize.X;

    if X <= 0 or X >= math_floor_ret77 then
        X = math_floor_ret77;
    end;

    local u317 = X;
    Frame.Size = UDim2.new(0, u317, 0, u311.RowSize.Y.Offset);
    local u318 = {};
    local u319 = {};
    local u320 = 0;
    local u321 = {};

    local function place(p322, p323, p324, p325) -- Line: 2045
        -- upvalues: u319 (ref), u321 (ref), u311 (copy), TweenService (ref), TweenInfo_new_ret4 (ref)
        local UDim2_new_ret = UDim2.new(0, p323, 0, p324);
        local v326 = u319[p322] ~= nil;

        if u319[p322] == UDim2_new_ret and not p325 then
            return;
        end;

        u319[p322] = UDim2_new_ret;

        if u321[p322] then
            u321[p322]:Cancel();
            u321[p322] = nil;
        end;

        if p325 or not (v326 and (u311.IsOpen and p322:IsDescendantOf(game))) then
            p322.Position = UDim2_new_ret;

            return;
        end;

        local v327 = TweenService:Create(p322, TweenInfo_new_ret4, {
            Position = UDim2_new_ret
        });
        u321[p322] = v327;
        v327:Play();
    end;

    local function forget(p328) -- Line: 2071
        -- upvalues: u321 (ref), u319 (ref)
        if u321[p328] then
            u321[p328]:Cancel();
            u321[p328] = nil;
        end;

        u319[p328] = nil;
    end;

    local function arrange(p329) -- Line: 2079
        -- upvalues: u318 (ref), math_floor_ret9 (ref), math_floor_ret10 (ref), place (copy), u311 (copy), u30 (ref), u315 (ref)
        local v330 = 0;
        local v331 = false;
        local v332 = 0;

        for _, v in ipairs(u318) do
            if v.Buttons then
                local v333 = v;

                for i, v2 in ipairs(v.Buttons) do
                    local v334 = math_floor_ret9 + (i - 1) * (v333.ButtonWidth + math_floor_ret10);
                    place(v2.Obj, v334, v330, p329);

                    if v2 == v333.Open and v333.Card then
                        place(v333.Tab, v334 - v333.TabPad, v330 + v333.TabY, p329);
                    end;
                end;

                v330 = v330 + v333.Height + math_floor_ret10;
                v332 = math_floor_ret10;
                v331 = false;

                if v333.Open and v333.Card then
                    place(v333.Card, v333.CardX, v330, p329);
                    v330 = v330 + v333.CardHeight + v333.CardGap;
                    v332 = v333.CardGap;
                end;
            else
                if v.SpaceAbove and (v330 > 0 and not v331) then
                    v330 = v330 - v332 + v.SpaceAbove;
                end;

                place(v.Obj, v.X, v330, p329);
                v330 = v330 + v.Height + v.Gap;
                v332 = v.Gap;

                if v.IsTitle == true then
                    v331 = true;
                else
                    v331 = false;
                end;
            end;
        end;

        local math_max_ret20 = math.max(u311.RowPadY + v330 + u30, u315.AbsoluteSize.Y + 1);
        u311.ForceContentCanvasSize(UDim2.new(1, 0, 0, math_max_ret20));
    end;

    local function setOpen(p335, p336, p337) -- Line: 2143
        -- upvalues: u321 (ref), u319 (ref), u8 (ref), u314 (copy), trimRow (ref), Color3_fromRGB_ret9 (ref), addBuyStrip (ref), u317 (ref), u311 (copy), math_floor_ret10 (ref), makeEggCard (ref), getBoughtMessage (ref), math_floor_ret9 (ref), u15 (ref), Frame (copy), arrange (copy), u315 (ref)
        if p335.Card then
            local Card = p335.Card;

            if u321[Card] then
                u321[Card]:Cancel();
                u321[Card] = nil;
            end;

            u319[Card] = nil;
            p335.Card:Destroy();
            p335.Card = nil;
        end;

        p335.Open = p336;
        local v338;

        if p336 then
            v338 = p336.Deal.Name or nil;
        else
            v338 = nil;
        end;

        u8[p335.Key] = v338;

        if p336 then
            local Deal = p336.Deal;

            if p335.Kind == "Vouchers" then
                local v339 = u314(Deal, true);

                if v339 then
                    trimRow(v339);
                    local PriceTag = v339:FindFirstChild("PriceTag");

                    if PriceTag and PriceTag:IsA("GuiObject") then
                        PriceTag.Visible = false;
                    end;

                    local v340 = Color3_fromRGB_ret9;

                    if p336.Obj:FindFirstChildOfClass("UIGradient") then
                        local Obj = p336.Obj;
                        v340 = Obj.BackgroundColor3;
                        local v341 = Obj:FindFirstChildOfClass("UIGradient");

                        if v341 then
                            local Keypoints = v341.Color.Keypoints;
                            local Value2 = Keypoints[#Keypoints].Value;
                            v340 = Color3.new(v340.R * Value2.R, v340.G * Value2.G, v340.B * Value2.B);
                        end;

                        local TitleBar = v339:FindFirstChild("TitleBar");

                        if TitleBar and TitleBar:IsA("GuiObject") then
                            TitleBar.BackgroundColor3 = v340;
                        end;
                    end;

                    p335.Tab.BackgroundColor3 = v340;
                    p335.Card = v339;
                    p335.CardX = 0;
                    p335.CardHeight = addBuyStrip(v339, Deal, u317);
                    p335.CardGap = u311.RowPadY;
                end;
            else
                local v342 = #p335.Buttons;
                p335.Card = makeEggCard(Deal, v342 * p335.ButtonWidth + (v342 - 1) * math_floor_ret10 + 2 * p335.TabPad, (getBoughtMessage(Deal)));
                p335.CardX = math_floor_ret9 - p335.TabPad;
                p335.CardHeight = u15;
                p335.CardGap = math_floor_ret10;
            end;

            if p335.Card then
                p335.Card.Parent = Frame;
            end;
        end;

        p335.Tab.Visible = p335.Card ~= nil;
        local Tab = p335.Tab;

        if u321[Tab] then
            u321[Tab]:Cancel();
            u321[Tab] = nil;
        end;

        u319[Tab] = nil;
        arrange(p337);

        if p335.Card and (u319[p335.Card] and not p337) then
            local v343 = u311.RowPadY + u319[p335.Card].Y.Offset + p335.CardHeight + math_floor_ret10;
            local Y = u315.AbsoluteWindowSize.Y;

            if Y > 0 and u315.CanvasPosition.Y + Y < v343 then
                u315.CanvasPosition = Vector2.new(0, v343 - Y);
            end;
        end;
    end;

    local function addLine(p344, p345, p346, p347, p348) -- Line: 2246
        -- upvalues: Frame (copy), u318 (ref)
        p344.Parent = Frame;
        table.insert(u318, {
            Obj = p344,
            X = p345,
            Height = p346,
            Gap = p347,
            SpaceAbove = p348
        });
    end;

    local function addRowLine(p349) -- Line: 2252
        -- upvalues: u314 (copy), trimRow (ref), addBuyStrip (ref), u317 (ref), u311 (copy), Frame (copy), u318 (ref)
        local v350 = u314(p349, true);

        if v350 then
            trimRow(v350);
            local v351 = addBuyStrip(v350, p349, u317);
            local RowPadY = u311.RowPadY;
            v350.Parent = Frame;
            table.insert(u318, {
                X = 0,
                SpaceAbove = nil,
                Obj = v350,
                Height = v351,
                Gap = RowPadY
            });
        end;
    end;

    local function magnify(p352, p353) -- Line: 2261
        -- upvalues: TweenService (ref), TweenInfo_new_ret4 (ref)
        if p352.Kind ~= "Eggs" then
            return;
        end;

        local v354 = nil;

        for i, v in ipairs(p352.Buttons) do
            if p352.Hover == v then
                v354 = i;
            end;
        end;

        for i, v in ipairs(p352.Buttons) do
            local v355, v356;

            if v354 and math.abs(i - v354) == 1 then
                v355 = 2;
                v356 = 1.05;
            else
                v355 = 1;
                v356 = 1;
            end;

            if v == p352.Open then
                v355 = 3;
                v356 = 1.12;
            end;

            if i == v354 then
                v355 = 4;
                v356 = 1.12;
            end;

            v.Obj.ZIndex = v355;
            local Magnify = v.Obj:FindFirstChild("Magnify", true);

            if Magnify and v.Magnified ~= v356 then
                v.Magnified = v356;

                if v.Obj:IsDescendantOf(game) and not p353 then
                    TweenService:Create(Magnify, TweenInfo_new_ret4, {
                        Scale = v356
                    }):Play();
                else
                    Magnify.Scale = v356;
                end;
            end;
        end;
    end;

    local function startEggWave(u357) -- Line: 2321
        -- upvalues: u320 (ref), Frame (copy), u311 (copy), bounceEgg (ref)
        local u358 = u320;
        task.spawn(function() -- Line: 2329
            -- upvalues: u320 (ref), u358 (copy), Frame (ref), u311 (ref), u357 (copy), bounceEgg (ref)
            local v359 = false;
            local v360 = 0;

            while true do
                task.wait(5);

                if u320 ~= u358 then
                    break;
                end;

                if Frame:IsDescendantOf(game) then
                    v359 = true;
                else
                    if v359 then
                        return;
                    end;

                    v360 = v360 + 1;

                    if v360 > 10 then
                        return;
                    end;
                end;

                if v359 and u311.IsOpen then
                    for i, v in ipairs(u357.Buttons) do
                        task.delay((i - 1) * 0.12, function() -- Line: 2352
                            -- upvalues: u320 (ref), u358 (ref), bounceEgg (ref), v (copy)
                            if u320 == u358 then
                                bounceEgg(v.Obj);
                            end;
                        end);
                    end;
                end;
            end;
        end);
    end;

    local function addButtonLine(p361, p362, p363) -- Line: 2366
        -- upvalues: u317 (ref), math_floor_ret9 (ref), math_floor_ret10 (ref), TileScale (ref), math_floor_ret12 (ref), u13 (ref), u14 (ref), Frame (copy), Color3_fromRGB_ret9 (ref), math_floor_ret11 (ref), Color3_fromRGB_ret13 (ref), getBoughtMessage (ref), makeVoucherButton (ref), makeEggButton (ref), setOpen (copy), bounceEgg (ref), magnify (copy), u318 (ref), u320 (ref), u311 (copy)
        local u364 = p362.Kind == "Vouchers";
        local v365 = #p363;
        local math_floor_ret78 = math.floor((u317 - math_floor_ret9 * 2 - math_floor_ret10 * (v365 - 1)) / v365);
        local math_floor_ret79 = math.floor(24 * TileScale + 0.5);
        local math_clamp_ret = math.clamp(math_floor_ret78, math_floor_ret79, math_floor_ret12);
        local v366 = u364 and u13 or u14;
        local u367 = {
            Tab = nil,
            TabPad = 0,
            TabY = 0,
            Open = nil,
            Card = nil,
            CardX = 0,
            CardHeight = 0,
            CardGap = 0,
            Key = p361.Title,
            Kind = p362.Kind,
            Buttons = {},
            ButtonWidth = math_clamp_ret,
            Height = v366
        };
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "SelectedTab";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        Frame2.Visible = false;
        Frame2.BackgroundTransparency = 0;

        if u364 then
            Frame2.BackgroundColor3 = Color3_fromRGB_ret9;
            u367.TabPad = 0;
            u367.TabY = v366 - math_floor_ret11;
        else
            Frame2.BackgroundColor3 = Color3_fromRGB_ret13;
            u367.TabPad = math.floor(math_clamp_ret * 0.1200000000000001 / 2 + 0.5);
            u367.TabY = math.floor(v366 / 2);
        end;

        Frame2.Size = UDim2.new(0, math_clamp_ret + 2 * u367.TabPad, 0, v366 - u367.TabY + math_floor_ret10 + math_floor_ret11);
        u367.Tab = Frame2;

        for _, v in ipairs(p363) do
            local v368 = getBoughtMessage(v);
            local u369;

            if u364 then
                u369 = makeVoucherButton(v, math_clamp_ret, v368);
            else
                u369 = makeEggButton(v, math_clamp_ret, v368);
            end;

            u369.Parent = Frame;
            local u370 = {
                Obj = u369,
                Deal = v
            };
            table.insert(u367.Buttons, u370);
            u369.MouseButton1Click:Connect(function() -- Line: 2441
                -- upvalues: u367 (copy), u370 (copy), setOpen (ref), u364 (copy), bounceEgg (ref), u369 (ref), magnify (ref)
                if u367.Open == u370 then
                    setOpen(u367, nil);
                else
                    setOpen(u367, u370);

                    if not u364 then
                        bounceEgg(u369);
                    end;
                end;

                magnify(u367);
            end);

            if not (u364 or game:GetService("UserInputService").TouchEnabled) then
                u369.MouseEnter:Connect(function() -- Line: 2460
                    -- upvalues: u367 (copy), u370 (copy), magnify (ref)
                    u367.Hover = u370;
                    magnify(u367);
                end);
                u369.MouseLeave:Connect(function() -- Line: 2465
                    -- upvalues: u367 (copy), u370 (copy), magnify (ref)
                    if u367.Hover == u370 then
                        u367.Hover = nil;
                        magnify(u367);
                    end;
                end);
            end;
        end;

        table.insert(u318, u367);

        if not u364 then
            local u371 = u320;
            task.spawn(function() -- Line: 2329
                -- upvalues: u320 (ref), u371 (copy), Frame (ref), u311 (ref), u367 (copy), bounceEgg (ref)
                local v372 = false;
                local v373 = 0;

                while true do
                    task.wait(5);

                    if u320 ~= u371 then
                        break;
                    end;

                    if Frame:IsDescendantOf(game) then
                        v372 = true;
                    else
                        if v372 then
                            return;
                        end;

                        v373 = v373 + 1;

                        if v373 > 10 then
                            return;
                        end;
                    end;

                    if v372 and u311.IsOpen then
                        for i, v in ipairs(u367.Buttons) do
                            task.delay((i - 1) * 0.12, function() -- Line: 2352
                                -- upvalues: u320 (ref), u371 (ref), bounceEgg (ref), v (copy)
                                if u320 == u371 then
                                    bounceEgg(v.Obj);
                                end;
                            end);
                        end;
                    end;
                end;
            end);
        end;
    end;

    local function build() -- Line: 2485
        -- upvalues: u321 (ref), Frame (copy), u320 (ref), u318 (ref), u319 (ref), u313 (copy), isDealShown (ref), u7 (ref), makeMenuTitle (ref), u12 (ref), u317 (ref), math_floor_ret6 (ref), u311 (copy), u314 (copy), trimRow (ref), addBuyStrip (ref), math_floor_ret9 (ref), makeSectionHeader (ref), u316 (ref), math_floor_ret (ref), math_floor_ret4 (ref), math_floor_ret5 (ref), addButtonLine (copy), makeTierRow (ref), math_floor_ret47 (ref), makeSmallRow (ref), arrange (copy), u8 (ref), setOpen (copy), magnify (copy)
        for _, v in pairs(u321) do
            v:Cancel();
        end;

        Frame:ClearAllChildren();
        u320 = u320 + 1;
        u318 = {};
        u319 = {};
        u321 = {};
        local v374 = {};

        for _, v in ipairs(u313) do
            if isDealShown(v) then
                v374[v.Name] = v;
            end;
        end;

        local v375 = {};

        for _, v in ipairs(u7) do
            for _, v2 in ipairs(v.Parts) do
                for _, v3 in ipairs(v2.Deals) do
                    v375[v3] = true;
                end;
            end;
        end;

        local v376 = makeMenuTitle("Robux Shop", u12, u317);
        v376.Parent = Frame;
        table.insert(u318, {
            X = 0,
            IsTitle = true,
            Obj = v376,
            Height = math_floor_ret6,
            Gap = u311.RowPadY
        });

        for _, v in ipairs(u313) do
            if v374[v.Name] and not v375[v.Name] then
                local v377 = u314(v, true);

                if v377 then
                    trimRow(v377);
                    local v378 = addBuyStrip(v377, v, u317);
                    local RowPadY = u311.RowPadY;
                    v377.Parent = Frame;
                    table.insert(u318, {
                        X = 0,
                        SpaceAbove = nil,
                        Obj = v377,
                        Height = v378,
                        Gap = RowPadY
                    });
                end;
            end;
        end;

        local v379 = u317 - 2 * math_floor_ret9;

        for _, v in ipairs(u7) do
            local v380 = v;
            local v381 = {};
            local v382 = false;

            for i, v2 in ipairs(v.Parts) do
                v381[i] = {};
                local v383 = i;

                for _, v3 in ipairs(v2.Deals) do
                    if v374[v3] then
                        table.insert(v381[v383], v374[v3]);
                        v382 = true;
                    end;
                end;
            end;

            if v382 then
                local v384 = makeSectionHeader(v380.Title);
                v384.Size = UDim2.new(0, u316, 0, math_floor_ret);
                v384.Parent = Frame;
                table.insert(u318, {
                    X = 0,
                    Obj = v384,
                    Height = math_floor_ret,
                    Gap = math_floor_ret4,
                    SpaceAbove = math_floor_ret5
                });

                for i, v2 in ipairs(v380.Parts) do
                    local v385 = v381[i];

                    if #v385 > 0 then
                        if v2.Kind == "Vouchers" or v2.Kind == "Eggs" then
                            addButtonLine(v380, v2, v385);
                        elseif v2.Kind == "Tiers" then
                            local v386, v387 = makeTierRow(v2, v385, v379);
                            v386.Parent = Frame;
                            table.insert(u318, {
                                SpaceAbove = nil,
                                Obj = v386,
                                X = math_floor_ret9,
                                Height = v387,
                                Gap = math_floor_ret47
                            });
                        elseif v2.Kind == "SmallRows" then
                            local v388 = v2;

                            for _, v3 in ipairs(v385) do
                                local v389, v390 = makeSmallRow(v3, v379, v388.Words and v388.Words[v3.Name]);
                                v389.Parent = Frame;
                                table.insert(u318, {
                                    SpaceAbove = nil,
                                    Obj = v389,
                                    X = math_floor_ret9,
                                    Height = v390,
                                    Gap = math_floor_ret47
                                });
                            end;
                        else
                            for _, v3 in ipairs(v385) do
                                local v391 = u314(v3, true);

                                if v391 then
                                    trimRow(v391);
                                    local v392 = addBuyStrip(v391, v3, u317);
                                    local RowPadY = u311.RowPadY;
                                    v391.Parent = Frame;
                                    table.insert(u318, {
                                        X = 0,
                                        SpaceAbove = nil,
                                        Obj = v391,
                                        Height = v392,
                                        Gap = RowPadY
                                    });
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        arrange(true);

        for _, v in ipairs(u318) do
            if v.Buttons and u8[v.Key] then
                local v393 = v;
                local v394 = nil;

                for _, v2 in ipairs(v.Buttons) do
                    if v2.Deal.Name == u8[v393.Key] then
                        v394 = v2;
                    end;
                end;

                setOpen(v393, v394, true);
                magnify(v393, true);
            end;
        end;
    end;

    local u395 = u315:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function() -- Line: 2603
        -- upvalues: u316 (ref), u315 (ref), u311 (copy), u317 (ref), Frame (copy), build (copy)
        u316 = u315.AbsoluteSize.X;

        if u316 <= 0 then
            u316 = u311.RowSize.X.Offset;
        end;

        local math_floor_ret78 = math.floor(u316 - u315.ScrollBarThickness - 2 + 0.5);
        local X2 = u315.AbsoluteWindowSize.X;

        if X2 > 0 then
            if X2 >= math_floor_ret78 then
                X2 = math_floor_ret78;
            end;
        else
            X2 = math_floor_ret78;
        end;

        if X2 == u317 then
            return;
        end;

        u317 = X2;
        Frame.Size = UDim2.new(0, u317, 0, u311.RowSize.Y.Offset);
        build();
    end);
    Frame.Destroying:Connect(function() -- Line: 2616
        -- upvalues: u395 (copy), u320 (ref)
        u395:Disconnect();
        u320 = -1;
    end);
    build();

    return Frame;
end;

function u3.Create() -- Line: 2628
    -- upvalues: u4 (ref), Menus (copy), Value (copy), Row (copy), isDealShown (copy), getBoughtMessage (copy), u2 (copy), ScreenInfo (copy), ClientStatCache (copy), pressBuy (copy), RobuxDeals (copy), createSections (copy), u8 (ref), u9 (ref), u3 (copy), u6 (ref)
    u4 = Menus.Make("Shop", Value);
    u4.HasTab = true;
    u4.Decal = "rbxassetid://1436824376";
    u4.BackgroundTransparency = 0.2;
    u4.RowSize = Row.Size;
    Value:lerp(Color3.fromRGB(255, 255, 255), 0.25);
    local _ = require(game.ReplicatedFirst.PlaceInfo).PlaceType;

    local function makeDealRow(u396, p397) -- Line: 2641
        -- upvalues: isDealShown (ref), getBoughtMessage (ref), u2 (ref), ScreenInfo (ref), ClientStatCache (ref), pressBuy (ref)
        if not isDealShown(u396) then
            return nil;
        end;

        local v398 = getBoughtMessage(u396);
        local v399 = u396.RowType or "Default";
        local v400 = u2[v399];

        if not v400 then
            v400 = script:FindFirstChild(v399);
            ScreenInfo.ResizeGui(v400);
            u2[v399] = v400;
        end;

        local v401 = v400:Clone();
        v401.Name = u396.Name .. " ShopRow";

        if u396.RowUpdateCall then
            u396.RowUpdateCall(v401, ClientStatCache:Get());
        end;

        local Sale = u396.Sale;
        local v402;

        if Sale then
            v402 = workspace:GetServerTimeNow() < Sale.Expiration;
        else
            v402 = false;
        end;

        if not u396.ImmutableRow then
            local Icon = u396.Icon;

            if type(Icon) == "function" then
                Icon = Icon(ClientStatCache:Get());
            end;

            v401.Icon.Image = Icon;

            if u396.Expiration or v402 then
                v401.PriceTag.BackgroundColor3 = Color3.fromRGB(180, 128, 11);
                local v403;

                if u396.RowType == "Large" or (u396.RowType == "LargeNew" or u396.RowType == "ExtraLargeNew") then
                    v403 = script.RowColorChangeLarge:Clone();
                else
                    v403 = script.RowColorChange:Clone();
                    v401.BackgroundColor3 = Color3.fromRGB(249, 246, 10);
                    v401.BuyButton.BackgroundColor3 = Color3.fromRGB(249, 246, 10);
                end;

                v403.Parent = v401;
            end;

            local DisplayName = u396.DisplayName;

            if type(DisplayName) == "function" then
                DisplayName = DisplayName(ClientStatCache:Get());
            end;

            if v402 then
                DisplayName = DisplayName .. " (" .. math.floor(Sale.Discount * 100 + 0.5) .. "% Off)";
            end;

            if u396.ForceScaledTitle then
                v401.Title.Text = DisplayName;
                v401.Title.TextScaled = true;
            elseif string.len(DisplayName) > 18 then
                v401.Title.Text = " " .. DisplayName .. " ";
                v401.Title.TextScaled = true;
            else
                v401.Title.Text = DisplayName;
                v401.Title.TextScaled = false;
            end;

            if v401:FindFirstChild("Subtitle") then
                local Subtitle = u396.Subtitle;

                if Subtitle and type(Subtitle) == "function" then
                    Subtitle = Subtitle(ClientStatCache:Get());
                end;

                v401.Subtitle.Text = Subtitle or "";
            end;

            local Description = u396.Description;

            if type(Description) == "function" then
                Description = Description(ClientStatCache:Get());
            end;

            v401.Description.Text = Description;
            local Description2 = v401.Description;
            local v404 = not u396.UnscaledText and string.len(Description) > 65;
            Description2.TextScaled = v404;
            v401.Icon.Count.Text = u396.Count;
            local Cost = u396.Cost;

            if v402 then
                Cost = math.floor(Cost * (1 - Sale.Discount) + 0.5);
            end;

            v401.PriceTag.Text = Cost .. "";
        end;

        if u396.RowType == "ReindeerPuppy" then
            local v405, v406 = u396.Description(ClientStatCache:Get(), v398);
            v401.PackContainsBG.OtherItems1.Text = v405;
            v401.PackContainsBG.OtherItems2.Text = v405;

            if v406 then
                v401.Subtext.Text = "(" .. v406 .. ". Offer ends Feb 14.)";
            end;
        end;

        if v398 then
            if u396.ImmutableRow then
                v401.Subtext.Text = v398;
                v401.Shadeout.BackgroundTransparency = 0.6;
                v401.BuyButton.AutoButtonColor = false;
            else
                v401.Subtext.Text = v398;
                v401.Shadeout.BackgroundTransparency = 0.6;
                v401.BuyButton.AutoButtonColor = false;
            end;
        else
            if not u396.ImmutableRow then
                if v402 then
                    v401.Subtext.Text = Sale.Description;
                else
                    local Subtext = u396.Subtext;

                    if type(Subtext) == "function" then
                        Subtext = Subtext(ClientStatCache:Get());
                    end;

                    v401.Subtext.Text = Subtext;
                end;

                v401.Shadeout.BackgroundTransparency = 1;
            end;

            v401.BuyButton.AutoButtonColor = not p397;

            local function pressBuyButton() -- Line: 2848
                -- upvalues: pressBuy (ref), u396 (copy)
                pressBuy(u396);
            end;

            local UserInputService = game:GetService("UserInputService");

            if not p397 then
                if UserInputService.TouchEnabled then
                    v401.BuyButton.TouchTap:connect(pressBuyButton);
                else
                    v401.BuyButton.MouseButton1Click:connect(pressBuyButton);
                end;
            end;
        end;

        if not (u396.ImmutableRow or (v399 ~= "Default" or string.len(v401.Subtext.Text) < 49)) then
            v401.Subtext.TextScaled = true;
        end;

        if u396.ChancesEggType then
            local EggOddsText = require(game.ReplicatedStorage.EggOddsText);
            local Subtext = v401.Subtext;
            local DealText = EggOddsText.GetDealText(u396.Name);

            if DealText then
                if DealText.Description then
                    v401.Description.AutoLocalize = false;
                    v401.Description.Text = DealText.Description;
                    v401.Description.TextScaled = false;
                end;

                if DealText.Subtext and not v398 then
                    Subtext.AutoLocalize = false;
                    Subtext.Text = DealText.Subtext;
                end;
            end;

            Subtext.Size = UDim2.new(0.44, 0, Subtext.Size.Y.Scale, 0);
            Subtext.TextScaled = (utf8.len(Subtext.Text) or string.len(Subtext.Text)) >= 26;
            local TextButton = Instance.new("TextButton");
            TextButton.Name = "ChancesButton";
            TextButton.BackgroundColor3 = Color3.fromRGB(45, 45, 48);
            TextButton.BorderSizePixel = 0;
            TextButton.Font = Enum.Font.SourceSansBold;
            TextButton.AutoLocalize = not EggOddsText.IsKorean();
            TextButton.Text = EggOddsText.Get("SeeChances");
            TextButton.TextColor3 = Color3.new(1, 1, 1);
            TextButton.TextScaled = true;
            TextButton.Position = UDim2.new(0.7, 0, 0.74, 0);
            TextButton.Size = UDim2.new(0.25, 0, 0.2, 0);
            local UIPadding = Instance.new("UIPadding");
            UIPadding.PaddingLeft = UDim.new(0.08, 0);
            UIPadding.PaddingRight = UDim.new(0.08, 0);
            UIPadding.PaddingTop = UDim.new(0.1, 0);
            UIPadding.PaddingBottom = UDim.new(0.1, 0);
            UIPadding.Parent = TextButton;
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0.2, 0);
            UICorner.Parent = TextButton;
            TextButton.Activated:Connect(function() -- Line: 2968
                -- upvalues: u396 (copy)
                require(game.ReplicatedStorage.Gui.EggOddsPopup).Show(u396.ChancesEggType);
            end);
            TextButton.Parent = v401;
        end;

        return v401;
    end;

    local u407 = {};

    for _, v in pairs(RobuxDeals) do
        u407[v.Order] = v;
    end;

    u4.AddRow(function(p408) -- Line: 2990
        -- upvalues: createSections (ref), u4 (ref), u407 (copy), makeDealRow (copy)
        return createSections(u4, p408, u407, makeDealRow);
    end);
    u4.DoOnClose(function() -- Line: 2992
        -- upvalues: u8 (ref), u9 (ref)
        u8 = {};
        u9 = {};
    end);
    ClientStatCache:OnRefresh(function() -- Line: 3008
        -- upvalues: u3 (ref)
        u3.Update();
    end);

    if u6 then
        u4.Alert();
        u6 = false;
    end;

    return u4;
end;

function u3.Update() -- Line: 3037
    -- upvalues: u4 (ref), u6 (ref)
    if u4 and u6 then
        u4.Alert();
        u6 = false;
    end;

    if u4 and u4.IsOpen then
        u4.ConstructContent();
    end;
end;

function u3.Alert() -- Line: 3053
    -- upvalues: u4 (ref), u6 (ref)
    if u4 then
        u4.Alert();

        return;
    end;

    u6 = true;
end;

return u3;