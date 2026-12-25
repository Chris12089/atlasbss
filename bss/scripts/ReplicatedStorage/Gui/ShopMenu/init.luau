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

local function showBundleIcon(u7, u8, p9) -- Line: 204
    local u10 = {};

    if type(p9) == "table" then
        for _, v in ipairs(p9) do
            if type(v) == "table" and (v.Category and v.Type) then
                local v11 = tostring(v.Category) .. "/" .. tostring(v.Type);
                u10[v11] = (u10[v11] or 0) + (type(v.Amount) == "number" and (v.Amount or 1) or 1);
            end;
        end;
    end;

    local success, result = pcall(function() -- Line: 224
        -- upvalues: u8 (copy), u7 (copy), u10 (copy)
        if not require(game.ReplicatedStorage.ItemClump).TextOf(u8) then
            return false;
        end;

        require(game.ReplicatedStorage.Gui.AnimatedBundleIcon).Show(u7, u8, {
            Fill = true,
            Align = "Left",
            HoverTime = 0.075,
            Amounts = u10
        });
        local PopUp = u7:FindFirstChild("PopUp");

        if PopUp then
            PopUp:Destroy();
        end;

        return true;
    end);

    if success and result then
        return;
    end;

    if not success then
        warn("[ShopMenu] The bundle \"" .. tostring(u8) .. "\" could not be drawn with its items moving, so it is drawn still: " .. tostring(result));
    end;

    local success2, result2 = pcall(function() -- Line: 240
        -- upvalues: u8 (copy), u7 (copy)
        local ItemClump = require(game.ReplicatedStorage.ItemClump);

        if not ItemClump.TextOf(u8) then
            return;
        end;

        local Size = u7.Size;

        if Size.X.Scale ~= 0 or Size.Y.Scale ~= 0 then
            return;
        end;

        local v12 = math.min(Size.X.Offset, Size.Y.Offset) + 0.5;
        local math_floor_ret = math.floor(v12);

        if math_floor_ret < 8 then
            return;
        end;

        local Image = u7.Image;

        local function fillOf() -- Line: 255
            -- upvalues: ItemClump (copy), u8 (ref)
            local u13 = 1;
            local u14 = 0.5;
            local u15 = 0.5;
            pcall(function() -- Line: 263
                -- upvalues: ItemClump (ref), u8 (ref), u13 (ref), u14 (ref), u15 (ref)
                local v16 = ItemClump.TextOf(u8);
                local v17 = ItemClump.Decode(v16);
                local v18 = ItemClump.Decode(v16);
                local v19 = v17.Pictures[1];
                ItemClump.Fit(v18);
                local v20 = v18.Pictures[1].Size / v19.Size;

                if v20 == v20 and (v20 > 0.25 and v20 < 4) then
                    u13 = v20;
                    u14 = v19.X - (v18.Pictures[1].X - 0.5) / v20;
                    u15 = v19.Y - (v18.Pictures[1].Y - 0.5) / v20;
                end;
            end);

            return u13, u14, u15;
        end;

        local function follow(p21) -- Line: 279
            -- upvalues: ItemClump (copy), u8 (ref)
            local Offset = p21.Size.X.Offset;

            if Offset <= 0 then
                return;
            end;

            for _, child in ipairs(p21:GetChildren()) do
                if child:IsA("GuiObject") then
                    local Position = child.Position;
                    local Size2 = child.Size;
                    child.Position = UDim2.new(Position.X.Scale + Position.X.Offset / Offset, 0, Position.Y.Scale + Position.Y.Offset / Offset, 0);
                    child.Size = UDim2.new(Size2.X.Scale + Size2.X.Offset / Offset, 0, Size2.Y.Scale + Size2.Y.Offset / Offset, 0);
                end;
            end;

            local u22 = 1;
            local u23 = 0.5;
            local u24 = 0.5;
            pcall(function() -- Line: 263
                -- upvalues: ItemClump (ref), u8 (ref), u22 (ref), u23 (ref), u24 (ref)
                local v25 = ItemClump.TextOf(u8);
                local v26 = ItemClump.Decode(v25);
                local v27 = ItemClump.Decode(v25);
                local v28 = v26.Pictures[1];
                ItemClump.Fit(v27);
                local v29 = v27.Pictures[1].Size / v28.Size;

                if v29 == v29 and (v29 > 0.25 and v29 < 4) then
                    u22 = v29;
                    u23 = v28.X - (v27.Pictures[1].X - 0.5) / v29;
                    u24 = v28.Y - (v27.Pictures[1].Y - 0.5) / v29;
                end;
            end);
            local v30 = u22;
            p21.AnchorPoint = Vector2.new(u23, u24);
            p21.Position = UDim2.new(0.5, 0, 0.5, 0);
            p21.Size = UDim2.new(v30, 0, v30, 0);
        end;

        u7.ChildAdded:Connect(function(p31) -- Line: 299
            -- upvalues: follow (copy), u7 (ref)
            if p31.Name == "ItemClump" and p31:IsA("Frame") then
                follow(p31);
                u7.Image = "";
            end;
        end);
        u7.ChildRemoved:Connect(function(p32) -- Line: 305
            -- upvalues: u7 (ref), Image (copy)
            if p32.Name == "ItemClump" and not u7:FindFirstChild("ItemClump") then
                u7.Image = Image;
            end;
        end);
        local u33 = 1;
        local u34 = 0.5;
        local u35 = 0.5;
        pcall(function() -- Line: 263
            -- upvalues: ItemClump (copy), u8 (ref), u33 (ref), u34 (ref), u35 (ref)
            local v36 = ItemClump.TextOf(u8);
            local v37 = ItemClump.Decode(v36);
            local v38 = ItemClump.Decode(v36);
            local v39 = v37.Pictures[1];
            ItemClump.Fit(v38);
            local v40 = v38.Pictures[1].Size / v39.Size;

            if v40 == v40 and (v40 > 0.25 and v40 < 4) then
                u33 = v40;
                u34 = v39.X - (v38.Pictures[1].X - 0.5) / v40;
                u35 = v39.Y - (v38.Pictures[1].Y - 0.5) / v40;
            end;
        end);
        ItemClump.Show(u7, u8, {
            Size = math.floor(math_floor_ret * u33 + 0.5)
        });
    end);

    if not success2 then
        warn("[ShopMenu] The bundle \"" .. tostring(u8) .. "\" could not be drawn, so its deal shows its plain picture: " .. tostring(result2));
    end;
end;

local TweenService = game:GetService("TweenService");
local TextService = game:GetService("TextService");
local Highway = Enum.Font.Highway;
local SourceSansBold = Enum.Font.SourceSansBold;
local Font_new_ret = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Heavy);
local u41 = {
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
local u42 = {};
local u43 = {};
local TileScale = ScreenInfo.GetTileScale();

local function px(p44) -- Line: 424
    -- upvalues: TileScale (copy)
    return math.floor(p44 * TileScale + 0.5);
end;

local function textPx(p45) -- Line: 428
    -- upvalues: TileScale (copy)
    local math_floor_ret = math.floor(p45 * TileScale + 0.5);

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
local u46 = Value:Lerp(Color3_new_ret2, 0.75):Lerp(Color3_new_ret2, 0.4);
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
local u47 = math_floor_ret20 + math_floor_ret21 - math_floor_ret25 + math_floor_ret26 + math.floor(2 * TileScale + 0.5);
local math_floor_ret27 = math.floor(13 * TileScale + 0.5);
local math_floor_ret28 = math.floor(48 * TileScale + 0.5);
local math_floor_ret29 = math.floor(8 * TileScale + 0.5);
local math_floor_ret30 = math.floor(18 * TileScale + 0.5);
local u48 = math_floor_ret27 + math_floor_ret28 - math_floor_ret29 + math_floor_ret30 + math.floor(2 * TileScale + 0.5);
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
local u49 = math_floor_ret35 + math_floor_ret36 + math_floor_ret38 + math_floor_ret40 + math_floor_ret43 + math_floor_ret44 + math_floor_ret35;
local math_floor_ret47 = math.floor(6 * TileScale + 0.5);
math.floor(6 * TileScale + 0.5);
local math_floor_ret48 = math.floor(3 * TileScale + 0.5);
local math_floor_ret49 = math.floor(5 * TileScale + 0.5);
local math_floor_ret50 = math.floor(6 * TileScale + 0.5);
local math_floor_ret51 = math.floor(6 * TileScale + 0.5);
local math_floor_ret52 = math.floor(6 * TileScale + 0.5);
local math_floor_ret53 = math.floor(124 * TileScale + 0.5);
local math_floor_ret54 = math.floor(80 * TileScale + 0.5);
local math_floor_ret55 = math.floor(26 * TileScale + 0.5);
local math_floor_ret56 = math.floor(17 * TileScale + 0.5);
local math_max_ret14 = math.max(8, math_floor_ret56);
local math_floor_ret57 = math.floor(34 * TileScale + 0.5);
local math_floor_ret58 = math.floor(34 * TileScale + 0.5);
local math_floor_ret59 = math.floor(24 * TileScale + 0.5);
local math_floor_ret60 = math.floor(22 * TileScale + 0.5);
local math_max_ret15 = math.max(8, math_floor_ret60);
local math_floor_ret61 = math.floor(2 * TileScale + 0.5);
local math_floor_ret62 = math.floor(14 * TileScale + 0.5);
local math_max_ret16 = math.max(8, math_floor_ret62);
local math_floor_ret63 = math.floor(16 * TileScale + 0.5);
local math_floor_ret64 = math.floor(44 * TileScale + 0.5);
local math_floor_ret65 = math.floor(6 * TileScale + 0.5);
local math_floor_ret66 = math.floor(8 * TileScale + 0.5);
local math_floor_ret67 = math.floor(90 * TileScale + 0.5);
local math_floor_ret68 = math.floor(11 * TileScale + 0.5);
local math_max_ret17 = math.max(8, math_floor_ret68);
local math_floor_ret69 = math.floor(12 * TileScale + 0.5);
local math_max_ret18 = math.max(8, math_floor_ret69);
local math_floor_ret70 = math.floor(4 * TileScale + 0.5);
local math_floor_ret71 = math.floor(18 * TileScale + 0.5);
local math_floor_ret72 = math.floor(3 * TileScale + 0.5);
local math_floor_ret73 = math.floor(44 * TileScale + 0.5);
local math_floor_ret74 = math.floor(62 * TileScale + 0.5);
local u50 = px(5);
local u51 = px(2);
local u52 = px(15);
local u53 = textPx(16);
local u54 = px(14);
local u55 = textPx(15);
local u56 = px(12);
local u57 = textPx(13);
local u58 = textPx(9);
local u59 = px(6);
local u60 = px(44);
local u61 = px(24);
local u62 = textPx(22);
local u63 = textPx(14);
local u64 = px(44);
local u65 = px(14);
local u66 = textPx(12);
local u67 = px(22);
local u68 = textPx(16);
local u69 = px(6);
local TweenInfo_new_ret4 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

local function newFrame(p70, p71) -- Line: 749
    local Frame = Instance.new("Frame");
    Frame.Name = p70;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p71;

    return Frame;
end;

local function newLabel(p72, p73, p74, p75) -- Line: 758
    -- upvalues: Color3_fromRGB_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p72;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = p74;
    TextLabel.TextSize = p75;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.Parent = p73;

    return TextLabel;
end;

local function newButton(p76, p77, p78, p79) -- Line: 771
    local TextButton = Instance.new("TextButton");
    TextButton.Name = p76;
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.BorderSizePixel = 0;
    TextButton.BackgroundColor3 = p79;
    TextButton.Size = UDim2.new(0, p77, 0, p78);

    return TextButton;
end;

local function addCorner(p80, p81) -- Line: 783
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p81);
    UICorner.Parent = p80;

    return UICorner;
end;

local function addStroke(p82, p83, p84) -- Line: 790
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = p83;
    UIStroke.Thickness = p84;
    UIStroke.Parent = p82;

    return UIStroke;
end;

local function shrinkToFit(p85, p86) -- Line: 799
    p85.TextWrapped = true;
    p85.TextScaled = true;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = p86;
    UITextSizeConstraint.MinTextSize = math.min(8, p86);
    UITextSizeConstraint.Parent = p85;
end;

local function addShade(p87, p88) -- Line: 810
    -- upvalues: Color3_new_ret (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Shadeout";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p87;
    Frame.BackgroundColor3 = Color3_new_ret;
    Frame.BackgroundTransparency = 0.6;
    Frame.Size = UDim2.new(1, 0, 1, 0);

    if p88 then
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, p88);
        UICorner.Parent = Frame;
    end;

    return Frame;
end;

local function squareOffCorners(p89, p90, p91, p92, p93, p94, p95) -- Line: 822
    local v96 = {};

    for _, v in ipairs({
        { 0, 0, p92 },
        { 1, 0, p93 },
        { 0, 1, p94 },
        { 1, 1, p95 }
    }) do
        if not v[3] then
            local Frame = Instance.new("Frame");
            Frame.Name = "Square";
            Frame.BackgroundTransparency = 1;
            Frame.BorderSizePixel = 0;
            Frame.Parent = p89;
            Frame.BackgroundTransparency = 0;
            Frame.BackgroundColor3 = p91;
            Frame.AnchorPoint = Vector2.new(v[1], v[2]);
            Frame.Position = UDim2.new(v[1], 0, v[2], 0);
            Frame.Size = UDim2.new(0, p90, 0, p90);
            table.insert(v96, Frame);
        end;
    end;

    return v96;
end;

local function bottomColor(p97) -- Line: 853
    local BackgroundColor3 = p97.BackgroundColor3;
    local v98 = p97:FindFirstChildOfClass("UIGradient");

    if v98 then
        local Keypoints = v98.Color.Keypoints;
        local Value2 = Keypoints[#Keypoints].Value;
        BackgroundColor3 = Color3.new(BackgroundColor3.R * Value2.R, BackgroundColor3.G * Value2.G, BackgroundColor3.B * Value2.B);
    end;

    return BackgroundColor3;
end;

local function measure(p99, p100, p101) -- Line: 867
    -- upvalues: TextService (copy)
    return TextService:GetTextSize(p99, p100, p101, Vector2.new(100000, 100000)).X;
end;

local function fitText(p102, p103, p104, p105, p106) -- Line: 872
    -- upvalues: TextService (copy)
    while p105 < p104 and p106 < TextService:GetTextSize(p103, p104, p102.Font, Vector2.new(100000, 100000)).X do
        p104 = p104 - 1;
    end;

    p102.AutoLocalize = false;
    p102.Text = p103;
    p102.TextSize = p104;
    p102.TextScaled = p106 < TextService:GetTextSize(p103, p104, p102.Font, Vector2.new(100000, 100000)).X;
end;

local function wrappedTextFits(p107, p108, p109, p110, p111) -- Line: 890
    -- upvalues: TextService (copy)
    for i in string.gmatch(p107, "%S+") do
        if p110 < TextService:GetTextSize(i, p108, p109, Vector2.new(100000, 100000)).X then
            return false;
        end;
    end;

    return TextService:GetTextSize(p107, p108, p109, Vector2.new(p110, 100000)).Y <= p111;
end;

local function fitWrappedText(u112, u113, p114, p115, u116, u117) -- Line: 901
    -- upvalues: wrappedTextFits (copy)
    local function fits(p118) -- Line: 906
        -- upvalues: wrappedTextFits (ref), u113 (copy), u112 (copy), u116 (copy), u117 (copy)
        return wrappedTextFits(u113, p118, u112.Font, u116, u117);
    end;

    while p115 < p114 and not wrappedTextFits(u113, p114, u112.Font, u116, u117) do
        p114 = p114 - 1;
    end;

    u112.AutoLocalize = false;
    u112.Text = u113;
    u112.TextSize = p114;
    u112.TextWrapped = true;
    u112.TextScaled = not wrappedTextFits(u113, p114, u112.Font, u116, u117);
end;

local function giveRowsRoom(p119) -- Line: 942
    if p119.TextScaled then
        return;
    end;

    local math_ceil_ret = math.ceil(p119.TextSize * 1);

    if math_ceil_ret <= 0 then
        return;
    end;

    local TextYAlignment = p119.TextYAlignment;

    if TextYAlignment == Enum.TextYAlignment.Top then
        p119.Size = p119.Size + UDim2.new(0, 0, 0, math_ceil_ret * 2);

        return;
    end;

    if TextYAlignment == Enum.TextYAlignment.Bottom then
        p119.Position = p119.Position - UDim2.new(0, 0, 0, math_ceil_ret * 2);
        p119.Size = p119.Size + UDim2.new(0, 0, 0, math_ceil_ret * 2);

        return;
    end;

    p119.Position = p119.Position - UDim2.new(0, 0, 0, math_ceil_ret);
    p119.Size = p119.Size + UDim2.new(0, 0, 0, math_ceil_ret * 2);
end;

local function inGame(p120) -- Line: 967
    return p120:IsDescendantOf(game);
end;

local function withoutEnding(p121, p122) -- Line: 972
    if #p121 > #p122 and string.sub(p121, -#p122) == p122 then
        return string.sub(p121, 1, #p121 - #p122);
    end;

    return p121;
end;

local function withoutStart(p123, p124) -- Line: 980
    if #p123 > #p124 and string.sub(p123, 1, #p124) == p124 then
        return string.sub(p123, #p124 + 1);
    end;

    return p123;
end;

local function resolve(p125) -- Line: 992
    -- upvalues: ClientStatCache (copy)
    if type(p125) == "function" then
        return p125(ClientStatCache:Get());
    end;

    return p125;
end;

local function isDealShown(p126) -- Line: 1000
    -- upvalues: RobuxDeals (copy), u1 (ref), ClientStatCache (copy)
    if p126.Hidden then
        return false;
    end;

    if p126.PaidRandom and type(p126.OtherVersions) == "table" then
        for _, v in ipairs(p126.OtherVersions) do
            local v127 = RobuxDeals[v];

            if v127 and not (v127.Hidden or v127.PaidRandom) then
                return false;
            end;
        end;
    end;

    if p126.Expiration and workspace:GetServerTimeNow() > p126.Expiration then
        return false;
    end;

    if p126.StartTime and workspace:GetServerTimeNow() < p126.StartTime then
        return false;
    end;

    if p126.Hide then
        return false;
    end;

    if p126.NoChina and u1 then
        return false;
    end;

    local PlaceType = require(game.ReplicatedFirst.PlaceInfo).PlaceType;

    if p126.InvalidPlaceTypes and p126.InvalidPlaceTypes[PlaceType] then
        return false;
    end;

    if p126.ShowReqs then
        local v128 = ClientStatCache:Get();

        if not require(game.ReplicatedStorage.StatReqs).Check(v128, p126.ShowReqs) then
            return false;
        end;
    end;

    return true;
end;

local function boughtCount(p129, p130) -- Line: 1039
    local v131 = p130[p129.Name];

    if type(p129.OtherVersions) == "table" then
        for _, v in ipairs(p129.OtherVersions) do
            local v132 = p130[v];

            if type(v132) == "number" then
                v131 = (type(v131) == "number" and v131 and v131 or 0) + v132;
            end;
        end;
    end;

    return v131;
end;

local function getBoughtMessage(p133) -- Line: 1062
    -- upvalues: ClientStatCache (copy), boughtCount (copy)
    local v134 = nil;

    if p133.Unique then
        local v135 = ClientStatCache:Get("RobuxPurchases");

        if v135 then
            local v136 = boughtCount(p133, v135);
            v134 = v136 and v136 > 0 and "(Already purchased)" or v134;
        end;
    end;

    if p133.Limit then
        local v137 = ClientStatCache:Get("RobuxPurchases");

        if v137 then
            local v138 = boughtCount(p133, v137);
            v134 = v138 and p133.Limit <= v138 and "(Purchase limit exceeded)" or v134;
        end;
    end;

    return v134;
end;

local function isOnSale(p139) -- Line: 1093
    local v140;

    if p139.Sale == nil then
        v140 = false;
    else
        v140 = workspace:GetServerTimeNow() < p139.Sale.Expiration;
    end;

    return v140;
end;

local function dealCost(p141) -- Line: 1097
    local Cost = p141.Cost;
    local v142;

    if p141.Sale == nil then
        v142 = false;
    else
        v142 = workspace:GetServerTimeNow() < p141.Sale.Expiration;
    end;

    if v142 then
        Cost = math.floor(Cost * (1 - p141.Sale.Discount) + 0.5);
    end;

    return Cost;
end;

local function costText(p143) -- Line: 1105
    local Cost = p143.Cost;
    local v144;

    if p143.Sale == nil then
        v144 = false;
    else
        v144 = workspace:GetServerTimeNow() < p143.Sale.Expiration;
    end;

    if v144 then
        Cost = math.floor(Cost * (1 - p143.Sale.Discount) + 0.5);
    end;

    return Cost .. "";
end;

local function dealTitle(p145) -- Line: 1109
    -- upvalues: ClientStatCache (copy)
    local DisplayName = p145.DisplayName;

    if type(DisplayName) == "function" then
        DisplayName = DisplayName(ClientStatCache:Get());
    end;

    local v146 = DisplayName or p145.Name;
    local v147;

    if p145.Sale == nil then
        v147 = false;
    else
        v147 = workspace:GetServerTimeNow() < p145.Sale.Expiration;
    end;

    if v147 then
        v146 = v146 .. " (" .. math.floor(p145.Sale.Discount * 100 + 0.5) .. "% Off)";
    end;

    return v146;
end;

local function dealSubtext(p148) -- Line: 1117
    -- upvalues: ClientStatCache (copy)
    local v149;

    if p148.Sale == nil then
        v149 = false;
    else
        v149 = workspace:GetServerTimeNow() < p148.Sale.Expiration;
    end;

    if v149 then
        return p148.Sale.Description or "";
    end;

    local Subtext = p148.Subtext;

    if type(Subtext) == "function" then
        Subtext = Subtext(ClientStatCache:Get());
    end;

    return Subtext or "";
end;

local function dealNote(p150) -- Line: 1124
    -- upvalues: ClientStatCache (copy)
    local Subtext = p150.Subtext;

    if type(Subtext) == "function" then
        Subtext = Subtext(ClientStatCache:Get());
    end;

    local string_gsub_ret = string.gsub(string.gsub(Subtext or "", "^%(", ""), "%)$", "");

    return string.match(string_gsub_ret, "^(.-)%. ") or string.gsub(string_gsub_ret, "%.$", "");
end;

local function dealHoverText(p151) -- Line: 1133
    -- upvalues: ClientStatCache (copy)
    local Description = p151.Description;

    if type(Description) == "function" then
        Description = Description(ClientStatCache:Get());
    end;

    local v152 = Description or "";
    local Subtext = p151.Subtext;

    if type(Subtext) == "function" then
        Subtext = Subtext(ClientStatCache:Get());
    end;

    local v153 = Subtext or "";

    if v153 ~= "" then
        v152 = v152 .. "\n" .. v153;
    end;

    return v152;
end;

local function pressBuy(p154) -- Line: 1144
    -- upvalues: u5 (ref), ClientStatCache (copy), Events (copy)
    if p154.ProductID == 0 and not p154.PassID then
        return;
    end;

    if u5 then
        return;
    end;

    u5 = true;
    local v155;

    if p154.StatReqs then
        local v156 = ClientStatCache:Get();

        if v156 then
            v155 = require(game.ReplicatedStorage.StatTools).CheckReqs(v156, p154.StatReqs);
        else
            v155 = false;
        end;

        if not v155 then
            local StatReqsMsg = p154.StatReqsMsg;
            require(game.ReplicatedStorage.Gui.MessagePromptBox).Show(StatReqsMsg);
        end;
    else
        v155 = true;
    end;

    if v155 then
        Events.ClientCall("PlayerPurchase", p154.Name);
    end;

    task.wait(0.25);
    u5 = false;
end;

local function pressGift(u157) -- Line: 1183
    -- upvalues: u5 (ref), ClientStatCache (copy)
    if u5 then
        return;
    end;

    u5 = true;
    local success, result = pcall(function() -- Line: 1192
        -- upvalues: u157 (copy), ClientStatCache (ref)
        local Show = require(game.ReplicatedStorage.Gui.RobuxGiftMenu).Show;
        local DisplayName = u157.DisplayName;

        if type(DisplayName) == "function" then
            DisplayName = DisplayName(ClientStatCache:Get());
        end;

        Show(u157, DisplayName or u157.Name);
    end);

    if not success then
        warn("The gift menu couldn\'t be opened: " .. tostring(result));
    end;

    task.wait(0.25);
    u5 = false;
end;

local function connectPress(p158, p159) -- Line: 1205
    if game:GetService("UserInputService").TouchEnabled then
        p158.TouchTap:Connect(p159);

        return;
    end;

    p158.MouseButton1Click:Connect(p159);
end;

local function getProtoRow(p160) -- Line: 1216
    -- upvalues: u2 (copy), ScreenInfo (copy)
    local v161 = u2[p160];

    if not v161 then
        v161 = script:FindFirstChild(p160);

        if v161 then
            ScreenInfo.ResizeGui(v161);
            u2[p160] = v161;
        end;
    end;

    return v161;
end;

local function trimRow(p162) -- Line: 1234
    local BuyButton = p162:FindFirstChild("BuyButton");

    if BuyButton and (BuyButton:IsA("GuiObject") and (BuyButton.Size.Y.Scale == 0 and BuyButton.Size.Y.Offset > p162.Size.Y.Offset)) then
        BuyButton.Size = UDim2.new(BuyButton.Size.X.Scale, BuyButton.Size.X.Offset, 0, p162.Size.Y.Offset);
    end;
end;

local function makeSectionHeader(p163) -- Line: 1244
    -- upvalues: Color3_new_ret2 (copy), Highway (copy), math_max_ret (copy), Color3_fromRGB_ret (copy), math_floor_ret2 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = p163 .. " Section";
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
    TextLabel.Text = p163;

    return Frame;
end;

local function makeMenuTitle(p164, p165, p166) -- Line: 1262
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
    TextLabel.Size = UDim2.new(0, p166, 0, math_floor_ret6);
    TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
    TextLabel.TextTransparency = 0.4;
    TextLabel.TextStrokeColor3 = Color3_fromRGB_ret;
    TextLabel.TextStrokeTransparency = 0.4;
    TextLabel.Text = p164;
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
    TextLabel2.TextColor3 = p165;
    TextLabel2.TextStrokeColor3 = Color3_fromRGB_ret;
    TextLabel2.TextStrokeTransparency = 0;
    TextLabel2.Text = p164;

    return TextLabel;
end;

local function makePriceTag(p167, p168, p169) -- Line: 1292
    -- upvalues: math_max_ret7 (copy), SourceSansBold (copy), TextService (copy), math_floor_ret17 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), math_floor_ret16 (copy), math_floor_ret11 (copy), fitText (copy), math_max_ret8 (copy)
    local Cost = p168.Cost;
    local v170;

    if p168.Sale == nil then
        v170 = false;
    else
        v170 = workspace:GetServerTimeNow() < p168.Sale.Expiration;
    end;

    if v170 then
        Cost = math.floor(Cost * (1 - p168.Sale.Discount) + 0.5);
    end;

    local v171 = Cost .. "";
    local v172 = TextService:GetTextSize(v171, math_max_ret7, SourceSansBold, Vector2.new(100000, 100000)).X + 2 * math_floor_ret17;
    local math_min_ret = math.min(v172, p169);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "PriceTag";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = SourceSansBold;
    TextLabel.TextSize = math_max_ret7;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.Parent = p167;
    TextLabel.BackgroundTransparency = 0;
    TextLabel.BackgroundColor3 = Color3_fromRGB_ret5;
    TextLabel.TextColor3 = Color3_fromRGB_ret6;
    TextLabel.AnchorPoint = Vector2.new(1, 0);
    TextLabel.Position = UDim2.new(1, 0, 0, 0);
    TextLabel.Size = UDim2.new(0, math_min_ret, 0, math_floor_ret16);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret11);
    UICorner.Parent = TextLabel;
    fitText(TextLabel, v171, math_max_ret7, math_max_ret8, math_min_ret - math_floor_ret17);

    return TextLabel;
end;

local function makeButtonName(p173, p174, p175, p176, p177, p178, p179) -- Line: 1314
    -- upvalues: Highway (copy), math_max_ret4 (copy), Color3_fromRGB_ret (copy), TileScale (copy), math_max_ret6 (copy), fitWrappedText (copy), Translate (copy), math_max_ret5 (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret4;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.Parent = p173;
    TextLabel.TextColor3 = p178;
    TextLabel.Position = UDim2.new(0, math.floor(2 * TileScale + 0.5), 0, p175);
    TextLabel.Size = UDim2.new(0, p177 - math.floor(4 * TileScale + 0.5), 0, p176);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = p179;
    UIStroke.Thickness = math_max_ret6;
    UIStroke.Parent = TextLabel;
    fitWrappedText(TextLabel, Translate(p174), math_max_ret4, math_max_ret5, p177 - math.floor(4 * TileScale + 0.5), p176);

    return TextLabel;
end;

local function makeEggButton(p180, p181, p182) -- Line: 1330
    -- upvalues: u48 (copy), Color3_fromRGB_ret12 (copy), math_floor_ret11 (copy), math_floor_ret28 (copy), TileScale (copy), math_floor_ret27 (copy), ClientStatCache (copy), makeButtonName (copy), math_floor_ret29 (copy), math_floor_ret30 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), makePriceTag (copy), Color3_new_ret (copy)
    local v183 = p180.Name .. " Button";
    local TextButton = Instance.new("TextButton");
    TextButton.Name = v183;
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.BorderSizePixel = 0;
    TextButton.BackgroundColor3 = Color3_fromRGB_ret12;
    TextButton.Size = UDim2.new(0, p181, 0, u48);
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
    local v184 = p181 - math.floor(2 * TileScale + 0.5);
    local math_min_ret = math.min(math_floor_ret28, v184);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Icon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.new(0.5, 0, 0, math_floor_ret27 + math_floor_ret28 / 2);
    ImageLabel.Size = UDim2.new(0, math_min_ret, 0, math_min_ret);
    local Icon = p180.Icon;

    if type(Icon) == "function" then
        Icon = Icon(ClientStatCache:Get());
    end;

    ImageLabel.Image = Icon or "";
    ImageLabel.Parent = Frame;
    local DisplayName = p180.DisplayName;

    if type(DisplayName) == "function" then
        DisplayName = DisplayName(ClientStatCache:Get());
    end;

    local v185 = DisplayName or p180.Name;
    local v186;

    if p180.Sale == nil then
        v186 = false;
    else
        v186 = workspace:GetServerTimeNow() < p180.Sale.Expiration;
    end;

    if v186 then
        v185 = v185 .. " (" .. math.floor(p180.Sale.Discount * 100 + 0.5) .. "% Off)";
    end;

    if #v185 > 4 and string.sub(v185, -4) == " Egg" then
        v185 = string.sub(v185, 1, #v185 - 4);
    end;

    makeButtonName(Frame, v185, math_floor_ret27 + math_floor_ret28 - math_floor_ret29, math_floor_ret30, p181, Color3_fromRGB_ret3, Color3_fromRGB_ret4);
    makePriceTag(Frame, p180, p181);

    if p182 then
        local v187 = math_floor_ret11;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Shadeout";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        Frame2.BackgroundColor3 = Color3_new_ret;
        Frame2.BackgroundTransparency = 0.6;
        Frame2.Size = UDim2.new(1, 0, 1, 0);

        if v187 then
            local UICorner2 = Instance.new("UICorner");
            UICorner2.CornerRadius = UDim.new(0, v187);
            UICorner2.Parent = Frame2;
        end;
    end;

    return TextButton;
end;

local function makeVoucherButton(p188, u189, p190) -- Line: 1380
    -- upvalues: u47 (copy), Color3_fromRGB_ret8 (copy), math_floor_ret11 (copy), u2 (copy), ScreenInfo (copy), TileScale (copy), math_floor_ret20 (copy), math_floor_ret21 (copy), math_floor_ret22 (copy), math_floor_ret23 (copy), math_floor_ret24 (copy), ClientStatCache (copy), makeButtonName (copy), math_floor_ret25 (copy), math_floor_ret26 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy), makePriceTag (copy), Color3_new_ret (copy)
    local v191 = p188.Name .. " Button";
    local TextButton = Instance.new("TextButton");
    TextButton.Name = v191;
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.BorderSizePixel = 0;
    TextButton.BackgroundColor3 = Color3_fromRGB_ret8;
    TextButton.Size = UDim2.new(0, u189, 0, u47);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret11);
    UICorner.Parent = TextButton;
    local RowType = p188.RowType;

    if RowType then
        local RowType2 = p188.RowType;
        RowType = u2[RowType2];

        if not RowType then
            RowType = script:FindFirstChild(RowType2);

            if RowType then
                ScreenInfo.ResizeGui(RowType);
                u2[RowType2] = RowType;
            end;
        end;
    end;

    local v192 = nil;
    local v193 = nil;
    local v194, v195;

    if RowType then
        TextButton.BackgroundColor3 = RowType.BackgroundColor3;
        local v196 = RowType:FindFirstChildOfClass("UIGradient");

        if v196 then
            v196:Clone().Parent = TextButton;
        end;

        v194 = RowType:FindFirstChild("IconPack");

        if v194 and v194:IsA("ImageLabel") then
            if not v194.Visible then
                v194 = v192;
            end;
        else
            v194 = v192;
        end;

        v195 = RowType:FindFirstChild("IconVoucher");

        if v195 and v195:IsA("ImageLabel") then
            if not v195.Visible then
                v195 = v193;
            end;
        else
            v195 = v193;
        end;
    else
        v195 = v193;
        v194 = v192;
    end;

    local u197 = u189 - math.floor(2 * TileScale + 0.5);

    local function addIcon(p198, p199, p200, p201) -- Line: 1420
        -- upvalues: RowType (copy), u197 (copy), u189 (copy), TextButton (copy)
        local v202 = p198.Size.X.Scale * RowType.Size.X.Offset + p198.Size.X.Offset;
        local v203 = p198.Size.Y.Scale * RowType.Size.Y.Offset + p198.Size.Y.Offset;
        local v204;

        if v203 > 0 then
            v204 = p199 * v202 / v203;
        else
            v204 = p199;
        end;

        if u197 < v204 then
            p199 = p199 * u197 / v204;
            v204 = u197;
        end;

        local v205 = p198:Clone();
        v205.Size = UDim2.new(0, v204, 0, p199);
        v205.Position = UDim2.new(0, (u189 - u197) / 2 + p200 * (u197 - v204) + v205.AnchorPoint.X * v204, 0, p201 + v205.AnchorPoint.Y * p199);
        v205.Parent = TextButton;
    end;

    local v206 = math_floor_ret20 + math.floor((math_floor_ret21 - math_floor_ret22) / 2);

    if v194 and v195 then
        addIcon(v194, math_floor_ret22, 0, v206);
        addIcon(v195, math_floor_ret23, 1, math_floor_ret20 + math_floor_ret21 + math_floor_ret24 - math_floor_ret23);
    elseif v194 or v195 then
        addIcon(v194 or v195, math_floor_ret22, 0.5, v206);
    else
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Icon";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.BorderSizePixel = 0;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0);
        ImageLabel.Position = UDim2.new(0.5, 0, 0, math_floor_ret20);
        ImageLabel.Size = UDim2.new(0, math_floor_ret21, 0, math_floor_ret21);
        local Icon = p188.Icon;

        if type(Icon) == "function" then
            Icon = Icon(ClientStatCache:Get());
        end;

        ImageLabel.Image = Icon or "";
        ImageLabel.Parent = TextButton;
    end;

    local DisplayName = p188.DisplayName;

    if type(DisplayName) == "function" then
        DisplayName = DisplayName(ClientStatCache:Get());
    end;

    local v207 = DisplayName or p188.Name;
    local v208;

    if p188.Sale == nil then
        v208 = false;
    else
        v208 = workspace:GetServerTimeNow() < p188.Sale.Expiration;
    end;

    if v208 then
        v207 = v207 .. " (" .. math.floor(p188.Sale.Discount * 100 + 0.5) .. "% Off)";
    end;

    if #v207 > 8 and string.sub(v207, -8) == " Voucher" then
        v207 = string.sub(v207, 1, #v207 - 8);
    end;

    makeButtonName(TextButton, v207, math_floor_ret20 + math_floor_ret21 - math_floor_ret25, math_floor_ret26, u189, Color3_fromRGB_ret10, Color3_fromRGB_ret11);
    makePriceTag(TextButton, p188, u189);

    if p190 then
        local v209 = math_floor_ret11;
        local Frame = Instance.new("Frame");
        Frame.Name = "Shadeout";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = TextButton;
        Frame.BackgroundColor3 = Color3_new_ret;
        Frame.BackgroundTransparency = 0.6;
        Frame.Size = UDim2.new(1, 0, 1, 0);

        if v209 then
            local UICorner2 = Instance.new("UICorner");
            UICorner2.CornerRadius = UDim.new(0, v209);
            UICorner2.Parent = Frame;
        end;
    end;

    return TextButton;
end;

local function makeBuyBar(u210, p211, u212, u213, p214, p215) -- Line: 1493
    -- upvalues: Translate (copy), squareOffCorners (copy), SourceSansBold (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret6 (copy), fitText (copy), math_max_ret8 (copy), TileScale (copy), Color3_new_ret (copy), math_max_ret9 (copy), TextService (copy), Color3_fromRGB_ret5 (copy), pressBuy (copy), Color3_fromRGB_ret15 (copy), pressGift (copy)
    local u216 = p215 or {};
    local u217 = u216.Radius or 0;
    local Frame = Instance.new("Frame");
    Frame.Name = "BuyBar";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.Size = UDim2.new(0, p211, 0, u212);
    local v218 = u216.Gift ~= false;
    local v219 = Translate("Gift");
    local v220 = not v218 and 0 or math.floor(p211 * 0.38);
    local v221 = p211 - v220;

    local function makePart(p222, p223, p224, u225, p226, p227, p228, p229) -- Line: 1532
        -- upvalues: u212 (copy), Frame (copy), u217 (copy), u216 (ref), squareOffCorners (ref), SourceSansBold (ref), u213 (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret6 (ref), fitText (ref), math_max_ret8 (ref), TileScale (ref), Color3_new_ret (ref)
        local TextButton = Instance.new("TextButton");
        TextButton.Name = p222;
        TextButton.Text = "";
        TextButton.AutoButtonColor = false;
        TextButton.BorderSizePixel = 0;
        TextButton.BackgroundColor3 = u225;
        TextButton.Size = UDim2.new(0, p224, 0, u212);
        TextButton.Position = UDim2.new(0, p223, 0, 0);
        TextButton.Parent = Frame;
        local u230 = { TextButton };

        if u217 > 0 then
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, u217);
            UICorner.Parent = TextButton;
            local RoundTop = u216.RoundTop;
            local RoundBottom = u216.RoundBottom;

            for _, v in ipairs((squareOffCorners(TextButton, u217, u225, RoundTop and p227, RoundTop and p228, RoundBottom and p227, RoundBottom and p228))) do
                table.insert(u230, v);
            end;
        end;

        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Label";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.BorderSizePixel = 0;
        TextLabel.Font = SourceSansBold;
        TextLabel.TextSize = u213;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.Text = "";
        TextLabel.Parent = TextButton;
        TextLabel.TextColor3 = Color3_fromRGB_ret6;
        TextLabel.Size = UDim2.new(1, 0, 1, 0);
        fitText(TextLabel, p226, u213, math_max_ret8, p224 - math.floor(4 * TileScale + 0.5));

        if p229 and not game:GetService("UserInputService").TouchEnabled then
            TextButton.MouseEnter:Connect(function() -- Line: 1567
                -- upvalues: u230 (copy), u225 (copy), Color3_new_ret (ref)
                for _, v in ipairs(u230) do
                    v.BackgroundColor3 = u225:Lerp(Color3_new_ret, 0.15);
                end;
            end);
            TextButton.MouseLeave:Connect(function() -- Line: 1573
                -- upvalues: u230 (copy), u225 (copy)
                for _, v in ipairs(u230) do
                    v.BackgroundColor3 = u225;
                end;
            end);
        end;

        return TextButton, u230, TextLabel;
    end;

    local v231 = Translate("Buy");
    local Cost = u210.Cost;
    local v232;

    if u210.Sale == nil then
        v232 = false;
    else
        v232 = workspace:GetServerTimeNow() < u210.Sale.Expiration;
    end;

    if v232 then
        Cost = math.floor(Cost * (1 - u210.Sale.Discount) + 0.5);
    end;

    local v233 = v231 .. "  " .. Cost .. "";

    if u216.Word == false or TextService:GetTextSize(v233, math_max_ret9, SourceSansBold, Vector2.new(100000, 100000)).X > v221 - math.floor(4 * TileScale + 0.5) then
        local Cost2 = u210.Cost;
        local v234;

        if u210.Sale == nil then
            v234 = false;
        else
            v234 = workspace:GetServerTimeNow() < u210.Sale.Expiration;
        end;

        if v234 then
            Cost2 = math.floor(Cost2 * (1 - u210.Sale.Discount) + 0.5);
        end;

        v233 = Cost2 .. "";
    end;

    local v235, v236, v237 = makePart("BuyButton", 0, v221, Color3_fromRGB_ret5, v233, true, not v218, not p214);

    if not p214 then
        local function v238() -- Line: 1594
            -- upvalues: pressBuy (ref), u210 (copy)
            pressBuy(u210);
        end;

        if game:GetService("UserInputService").TouchEnabled then
            v235.TouchTap:Connect(v238);
        else
            v235.MouseButton1Click:Connect(v238);
        end;
    end;

    if v218 then
        local v239 = makePart("GiftButton", v221, v220, Color3_fromRGB_ret15, v219, false, true, true);

        local function v240() -- Line: 1605
            -- upvalues: pressGift (ref), u210 (copy)
            pressGift(u210);
        end;

        if game:GetService("UserInputService").TouchEnabled then
            v239.TouchTap:Connect(v240);
        else
            v239.MouseButton1Click:Connect(v240);
        end;
    end;

    if p214 and v218 then
        for _, v in ipairs(v236) do
            v.BackgroundColor3 = Color3_fromRGB_ret5:Lerp(Color3_new_ret, 0.4);
        end;

        v237.TextColor3 = Color3_fromRGB_ret6:Lerp(Color3_new_ret, 0.4);
    elseif p214 and u216.Shade ~= false then
        local v241 = nil;

        if u217 > 0 and u216.RoundTop then
            if not u216.RoundBottom then
                u217 = v241;
            end;
        else
            u217 = v241;
        end;

        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Shadeout";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        Frame2.BackgroundColor3 = Color3_new_ret;
        Frame2.BackgroundTransparency = 0.6;
        Frame2.Size = UDim2.new(1, 0, 1, 0);

        if u217 then
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, u217);
            UICorner.Parent = Frame2;
        end;
    end;

    return Frame;
end;

local function addBuyStrip(p242, p243, p244) -- Line: 1634
    -- upvalues: math_floor_ret34 (copy), math_floor_ret44 (copy), makeBuyBar (copy), math_floor_ret32 (copy), math_floor_ret9 (copy), math_max_ret13 (copy), getBoughtMessage (copy), math_floor_ret46 (copy)
    local Offset = p242.Size.Y.Offset;
    local v245 = math_floor_ret34 + math_floor_ret44 + math_floor_ret34;
    local Frame = Instance.new("Frame");
    Frame.Name = "BuyStrip";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p242;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = p242.BackgroundColor3;
    Frame.Position = UDim2.new(0, 0, 0, Offset);
    Frame.Size = UDim2.new(1, 0, 0, v245);
    local v246 = makeBuyBar(p243, math.min(math_floor_ret32, p244 - 2 * math_floor_ret9), math_floor_ret44, math_max_ret13, getBoughtMessage(p243), {
        RoundTop = true,
        RoundBottom = true,
        Radius = math_floor_ret46
    });
    v246.AnchorPoint = Vector2.new(0.5, 0);
    v246.Position = UDim2.new(0, p244 / 2, 0, math_floor_ret34);
    v246.Parent = Frame;

    return Offset + v245;
end;

local function bounceEgg(p247) -- Line: 1662
    -- upvalues: math_floor_ret27 (copy), math_floor_ret28 (copy), TweenService (copy), TweenInfo_new_ret (copy), math_floor_ret31 (copy), TweenInfo_new_ret2 (copy), TweenInfo_new_ret3 (copy)
    local Icon = p247:FindFirstChild("Icon", true);

    if not (Icon and Icon:IsDescendantOf(game)) then
        return;
    end;

    local UDim2_new_ret = UDim2.new(0.5, 0, 0, math_floor_ret27 + math_floor_ret28 / 2);
    local v248 = TweenService:Create(Icon, TweenInfo_new_ret, {
        Position = UDim2_new_ret - UDim2.new(0, 0, 0, math_floor_ret31)
    });
    local u249 = TweenService:Create(Icon, TweenInfo_new_ret2, {
        Position = UDim2_new_ret
    });
    v248.Completed:Connect(function() -- Line: 1675
        -- upvalues: Icon (copy), u249 (copy)
        if Icon:IsDescendantOf(game) then
            u249:Play();
        end;
    end);
    v248:Play();
    task.spawn(function() -- Line: 1684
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

local function makeChancesButton(u250) -- Line: 1694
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
    TextButton.Activated:Connect(function() -- Line: 1722
        -- upvalues: u250 (copy)
        require(game.ReplicatedStorage.Gui.EggOddsPopup).Show(u250.ChancesEggType);
    end);

    return TextButton;
end;

local function makeEggCard(p251, p252, p253) -- Line: 1730
    -- upvalues: Color3_fromRGB_ret13 (copy), u49 (copy), math_floor_ret11 (copy), math_floor_ret35 (copy), Highway (copy), math_max_ret10 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), math_floor_ret36 (copy), ClientStatCache (copy), Color3_fromRGB_ret4 (copy), TileScale (copy), SourceSansBold (copy), math_max_ret11 (copy), math_floor_ret38 (copy), makeChancesButton (copy), math_floor_ret40 (copy), math_floor_ret42 (copy), math_max_ret12 (copy), math_floor_ret43 (copy), makeBuyBar (copy), math_floor_ret32 (copy), math_floor_ret44 (copy), math_max_ret13 (copy), math_floor_ret46 (copy)
    local DealText = require(game.ReplicatedStorage.EggOddsText).GetDealText(p251.Name);
    local v254 = p251.Name .. " Card";
    local Frame = Instance.new("Frame");
    Frame.Name = v254;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret13;
    Frame.Size = UDim2.new(0, p252, 0, u49);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret11);
    UICorner.Parent = Frame;
    local v255 = p252 - 2 * math_floor_ret35;
    local v256 = math_floor_ret35;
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
    TextLabel.Position = UDim2.new(0, math_floor_ret35, 0, v256);
    TextLabel.Size = UDim2.new(0, v255, 0, math_floor_ret36);
    local DisplayName = p251.DisplayName;

    if type(DisplayName) == "function" then
        DisplayName = DisplayName(ClientStatCache:Get());
    end;

    local v257 = DisplayName or p251.Name;
    local v258;

    if p251.Sale == nil then
        v258 = false;
    else
        v258 = workspace:GetServerTimeNow() < p251.Sale.Expiration;
    end;

    if v258 then
        v257 = v257 .. " (" .. math.floor(p251.Sale.Discount * 100 + 0.5) .. "% Off)";
    end;

    TextLabel.Text = v257;
    local v259 = math_max_ret10;
    TextLabel.TextWrapped = true;
    TextLabel.TextScaled = true;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = v259;
    UITextSizeConstraint.MinTextSize = math.min(8, v259);
    UITextSizeConstraint.Parent = TextLabel;
    local math_floor_ret75 = math.floor(2 * TileScale + 0.5);
    local math_max_ret19 = math.max(1, math_floor_ret75);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret4;
    UIStroke.Thickness = math_max_ret19;
    UIStroke.Parent = TextLabel;
    local v260 = v256 + math_floor_ret36;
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
    TextLabel2.Position = UDim2.new(0, math_floor_ret35, 0, v260);
    TextLabel2.Size = UDim2.new(0, v255, 0, math_floor_ret38);
    local Description = p251.Description;

    if type(Description) == "function" then
        Description = Description(ClientStatCache:Get());
    end;

    TextLabel2.Text = Description or "";
    local v261 = math_max_ret11;
    TextLabel2.TextWrapped = true;
    TextLabel2.TextScaled = true;
    local UITextSizeConstraint2 = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint2.MaxTextSize = v261;
    UITextSizeConstraint2.MinTextSize = math.min(8, v261);
    UITextSizeConstraint2.Parent = TextLabel2;

    if DealText and DealText.Description then
        TextLabel2.AutoLocalize = false;
        TextLabel2.Text = DealText.Description;
    end;

    local v262 = v260 + math_floor_ret38;
    local v263;

    if p251.ChancesEggType then
        local v264 = makeChancesButton(p251);
        v264.AnchorPoint = Vector2.new(1, 0.5);
        v264.Position = UDim2.new(0, math_floor_ret35 + v255, 0, v262 + math_floor_ret40 / 2);
        v264.Size = UDim2.new(0, math_floor_ret42, 0, math_floor_ret40 - math.floor(2 * TileScale + 0.5));
        v264.Parent = Frame;
        v263 = v255 - math_floor_ret42 - math.floor(6 * TileScale + 0.5);
    else
        v263 = v255;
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
    TextLabel3.Position = UDim2.new(0, math_floor_ret35, 0, v262);
    TextLabel3.Size = UDim2.new(0, v263, 0, math_floor_ret40);
    local v265;

    if p253 then
        v265 = p253;
    else
        local v266;

        if p251.Sale == nil then
            v266 = false;
        else
            v266 = workspace:GetServerTimeNow() < p251.Sale.Expiration;
        end;

        if v266 then
            v265 = p251.Sale.Description or "";
        else
            local Subtext = p251.Subtext;

            if type(Subtext) == "function" then
                Subtext = Subtext(ClientStatCache:Get());
            end;

            v265 = Subtext or "";
        end;
    end;

    TextLabel3.Text = v265;
    local v267 = math_max_ret12;
    TextLabel3.TextWrapped = true;
    TextLabel3.TextScaled = true;
    local UITextSizeConstraint3 = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint3.MaxTextSize = v267;
    UITextSizeConstraint3.MinTextSize = math.min(8, v267);
    UITextSizeConstraint3.Parent = TextLabel3;

    if DealText and (DealText.Subtext and not p253) then
        TextLabel3.AutoLocalize = false;
        TextLabel3.Text = DealText.Subtext;
    end;

    local v268 = makeBuyBar(p251, math.min(math_floor_ret32, v255), math_floor_ret44, math_max_ret13, p253, {
        RoundTop = true,
        RoundBottom = true,
        Radius = math_floor_ret46
    });
    v268.AnchorPoint = Vector2.new(0.5, 0);
    v268.Position = UDim2.new(0.5, 0, 0, v262 + math_floor_ret40 + math_floor_ret43);
    v268.Parent = Frame;

    return Frame;
end;

local function makeIsland(p269, p270, p271) -- Line: 1817
    -- upvalues: Color3_fromRGB_ret2 (copy), math_floor_ret11 (copy), squareOffCorners (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = p269;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame.Size = UDim2.new(0, p270, 0, p271);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret11);
    UICorner.Parent = Frame;
    squareOffCorners(Frame, math_floor_ret11, Color3_fromRGB_ret2, false, true, true, true);

    return Frame;
end;

local function addIslandShade(u272) -- Line: 1839
    -- upvalues: math_floor_ret11 (copy), Color3_new_ret (copy)
    local u273 = math_floor_ret11;

    local function makePiece(p274, p275, p276, p277, p278) -- Line: 1855
        -- upvalues: u272 (copy), Color3_new_ret (ref), u273 (copy)
        local Frame = Instance.new("Frame");
        Frame.Name = p274;
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = u272;
        Frame.ClipsDescendants = true;
        Frame.Position = p275;
        Frame.Size = p276;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Shade";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        Frame2.BackgroundColor3 = Color3_new_ret;
        Frame2.BackgroundTransparency = 0.6;
        Frame2.Position = p277;
        Frame2.Size = p278;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, u273);
        UICorner.Parent = Frame2;
    end;

    local UDim2_new_ret = UDim2.new(0, 0, 0, 0);
    local UDim2_new_ret2 = UDim2.new(1, 0, 0, u273);
    local UDim2_new_ret3 = UDim2.new(0, -u273, 0, 0);
    local UDim2_new_ret4 = UDim2.new(1, u273, 0, 3 * u273);
    local Frame = Instance.new("Frame");
    Frame.Name = "ShadeoutTop";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = u272;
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
    UICorner.CornerRadius = UDim.new(0, u273);
    UICorner.Parent = Frame2;
    local UDim2_new_ret5 = UDim2.new(0, 0, 0, u273);
    local UDim2_new_ret6 = UDim2.new(1, 0, 1, -u273);
    local UDim2_new_ret7 = UDim2.new(0, 0, 0, -3 * u273);
    local UDim2_new_ret8 = UDim2.new(1, 0, 1, 3 * u273);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Shadeout";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = u272;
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
    UICorner2.CornerRadius = UDim.new(0, u273);
    UICorner2.Parent = Frame4;
end;

local function makeTierRow(u279, p280, u281) -- Line: 1880
    -- upvalues: math_floor_ret51 (copy), math_floor_ret72 (copy), math_floor_ret66 (copy), math_floor_ret67 (copy), Translate (copy), ClientStatCache (copy), math_floor_ret65 (copy), math_floor_ret74 (copy), wrappedTextFits (copy), math_max_ret17 (copy), SourceSansBold (copy), math_floor_ret57 (copy), math_floor_ret61 (copy), math_floor_ret63 (copy), TextService (copy), math_max_ret16 (copy), math_floor_ret64 (copy), math_floor_ret71 (copy), makeIsland (copy), math_floor_ret53 (copy), math_floor_ret54 (copy), math_floor_ret58 (copy), math_floor_ret52 (copy), Highway (copy), math_max_ret15 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), math_floor_ret59 (copy), Color3_fromRGB_ret4 (copy), TileScale (copy), fitWrappedText (copy), giveRowsRoom (copy), fitText (copy), u58 (copy), math_max_ret18 (copy), makeChancesButton (copy), math_floor_ret70 (copy), math_floor_ret42 (copy), u43 (ref), Color3_new_ret3 (copy), Color3_fromRGB_ret14 (copy), makeBuyBar (copy), math_floor_ret55 (copy), math_max_ret14 (copy), getBoughtMessage (copy), math_floor_ret46 (copy), math_floor_ret73 (copy), u50 (copy), dealNote (copy), u51 (copy), u56 (copy), u52 (copy), u54 (copy), u53 (copy), Font_new_ret (copy), u55 (copy), Color3_fromRGB_ret5 (copy), u57 (copy), MouseoverBox (copy), pressBuy (copy)
    local v282 = p280[1];
    local v283 = #p280;
    local v284 = u281 - 2 * math_floor_ret51;
    local math_max_ret19 = math.max(v283, 4);
    local math_floor_ret75 = math.floor((v284 - math_floor_ret72 * (math_max_ret19 - 1)) / math_max_ret19);
    local v285 = math_floor_ret51 + v283 * (math_floor_ret75 + math_floor_ret72) - math_floor_ret72 + math_floor_ret66;
    local v286 = u281 - math_floor_ret51 - v285;
    local v287 = math_floor_ret67 <= v286;
    local v288 = u279.Odds and v282.ChancesEggType ~= nil;
    local v289;

    if v288 then
        v289 = require(game.ReplicatedStorage.EggOddsText).GetDealText(v282.Name);
    else
        v289 = nil;
    end;

    local v290;

    if u279.NoDescription then
        v290 = "";
    elseif v289 and v289.Description then
        v290 = v289.Description;
    else
        local Description = u279.Description;

        if not Description then
            local Description2 = v282.Description;

            if type(Description2) == "function" then
                Description2 = Description2(ClientStatCache:Get());
            end;

            Description = Description2 or "";
        end;

        v290 = Translate(Description);
    end;

    local v291 = v287 and v288;
    local v292 = math_floor_ret65 + math_floor_ret74;
    local v293 = v287 and not v288 and wrappedTextFits(v290, math_max_ret17, SourceSansBold, v286, v292);
    local u294 = math_floor_ret51;
    local v295 = u294 + math_floor_ret57;
    local v296, v297;

    if v290 == "" or v293 then
        v296 = 0;
        v297 = 0;
    else
        v297 = v295 + math_floor_ret61;

        if u279.OneLineDescription then
            v296 = math_floor_ret63;
        else
            local Y = TextService:GetTextSize(v290, math_max_ret16, SourceSansBold, Vector2.new(v284, 100000)).Y;
            v296 = math.min(Y, math_floor_ret64);
        end;

        v295 = v297 + v296;
    end;

    local v298;

    if v288 and not v291 then
        v298 = v295 + math_floor_ret61;
        v295 = v298 + math_floor_ret71;
    else
        v298 = 0;
    end;

    local v299 = v295 + math_floor_ret65;
    local v300 = v299 + math_floor_ret74 + math_floor_ret51;
    local u301 = makeIsland(u279.Title .. " Row", u281, v300);
    local u302 = math_floor_ret53;

    if u279.NoGift then
        u302 = math_floor_ret54;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Icon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.Position = UDim2.new(0, math_floor_ret51, 0, u294);
    ImageLabel.Size = UDim2.new(0, math_floor_ret58, 0, math_floor_ret58);
    local Icon = v282.Icon;

    if type(Icon) == "function" then
        Icon = Icon(ClientStatCache:Get());
    end;

    ImageLabel.Image = Icon or "";
    ImageLabel.Parent = u301;
    local v303 = math_floor_ret51 + math_floor_ret58 + math_floor_ret52;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret15;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.Parent = u301;
    TextLabel.TextColor3 = Color3_fromRGB_ret3;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.Position = UDim2.new(0, v303, 0, u294 + math.floor((math_floor_ret57 - math_floor_ret59) / 2));
    TextLabel.Size = UDim2.new(0, u281 - math_floor_ret51 - u302 - math_floor_ret52 - v303, 0, math_floor_ret59);
    TextLabel.Text = u279.Title;
    local v304 = math_max_ret15;
    TextLabel.TextWrapped = true;
    TextLabel.TextScaled = true;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = v304;
    UITextSizeConstraint.MinTextSize = math.min(8, v304);
    UITextSizeConstraint.Parent = TextLabel;
    local math_floor_ret76 = math.floor(2 * TileScale + 0.5);
    local math_max_ret20 = math.max(1, math_floor_ret76);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret4;
    UIStroke.Thickness = math_max_ret20;
    UIStroke.Parent = TextLabel;

    if v290 ~= "" then
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Description";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.BorderSizePixel = 0;
        TextLabel2.Font = SourceSansBold;
        TextLabel2.TextSize = math_max_ret16;
        TextLabel2.TextColor3 = Color3_fromRGB_ret;
        TextLabel2.Text = "";
        TextLabel2.Parent = u301;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;

        if v293 then
            TextLabel2.Position = UDim2.new(0, v285, 0, v299 - math_floor_ret65);
            TextLabel2.Size = UDim2.new(0, v286, 0, v292);
            fitWrappedText(TextLabel2, v290, math_max_ret16, math_max_ret17, v286, v292);
            giveRowsRoom(TextLabel2);
        elseif u279.OneLineDescription then
            TextLabel2.Position = UDim2.new(0, math_floor_ret51, 0, v297);
            TextLabel2.Size = UDim2.new(0, v284, 0, v296);
            fitText(TextLabel2, v290, math_max_ret16, u58, v284);
        else
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel2.Position = UDim2.new(0, math_floor_ret51, 0, v297);
            TextLabel2.Size = UDim2.new(0, v284, 0, v296);
            fitWrappedText(TextLabel2, v290, math_max_ret16, u58, v284, v296);
            giveRowsRoom(TextLabel2);
        end;
    end;

    if v288 then
        local v305 = v289 and v289.Subtext;

        if not v305 then
            local v306;

            if v282.Sale == nil then
                v306 = false;
            else
                v306 = workspace:GetServerTimeNow() < v282.Sale.Expiration;
            end;

            local v307;

            if v306 then
                v307 = v282.Sale.Description or "";
            else
                local Subtext = v282.Subtext;

                if type(Subtext) == "function" then
                    Subtext = Subtext(ClientStatCache:Get());
                end;

                v307 = Subtext or "";
            end;

            v305 = Translate(v307);
        end;

        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Subtext";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.BorderSizePixel = 0;
        TextLabel2.Font = SourceSansBold;
        TextLabel2.TextSize = math_max_ret18;
        TextLabel2.TextColor3 = Color3_fromRGB_ret;
        TextLabel2.Text = "";
        TextLabel2.Parent = u301;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        local v308 = makeChancesButton(v282);
        v308.Parent = u301;

        if v291 then
            local v309 = math_floor_ret74 - math_floor_ret71 - math_floor_ret70;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel2.Position = UDim2.new(0, v285, 0, v299);
            TextLabel2.Size = UDim2.new(0, v286, 0, v309);
            fitWrappedText(TextLabel2, v305, math_max_ret18, u58, v286, v309);
            v308.AnchorPoint = Vector2.new(0, 1);
            v308.Position = UDim2.new(0, v285, 0, v299 + math_floor_ret74);
            v308.Size = UDim2.new(0, math.min(math_floor_ret42, v286), 0, math_floor_ret71);
        else
            local v310 = v284 - math_floor_ret42 - math_floor_ret52;
            TextLabel2.Position = UDim2.new(0, math_floor_ret51, 0, v298);
            TextLabel2.Size = UDim2.new(0, v310, 0, math_floor_ret71);
            fitText(TextLabel2, v305, math_max_ret18, u58, v310);
            v308.AnchorPoint = Vector2.new(1, 0);
            v308.Position = UDim2.new(0, u281 - math_floor_ret51, 0, v298);
            v308.Size = UDim2.new(0, math_floor_ret42, 0, math_floor_ret71);
        end;
    end;

    local u311 = {};
    local u312 = nil;
    local u313 = nil;

    local function choose(p314) -- Line: 2084
        -- upvalues: u313 (ref), u43 (ref), u279 (copy), u311 (copy), Color3_new_ret3 (ref), Color3_fromRGB_ret14 (ref), u312 (ref), makeBuyBar (ref), u302 (ref), math_floor_ret55 (ref), math_max_ret14 (ref), getBoughtMessage (ref), math_floor_ret46 (ref), u281 (copy), math_floor_ret51 (ref), u294 (copy), math_floor_ret57 (ref), u301 (copy)
        u313 = p314;
        u43[u279.Title] = p314.Name;

        for _, v in ipairs(u311) do
            if v.Deal == p314 then
                v.Button.BackgroundColor3 = Color3_new_ret3;
            else
                v.Button.BackgroundColor3 = Color3_fromRGB_ret14;
            end;
        end;

        if u312 then
            u312:Destroy();
        end;

        u312 = makeBuyBar(p314, u302, math_floor_ret55, math_max_ret14, getBoughtMessage(p314), {
            RoundTop = true,
            RoundBottom = true,
            Radius = math_floor_ret46,
            Gift = not u279.NoGift
        });
        u312.AnchorPoint = Vector2.new(1, 0);
        u312.Position = UDim2.new(0, u281 - math_floor_ret51, 0, u294 + math.floor((math_floor_ret57 - math_floor_ret55) / 2));
        u312.Parent = u301;
    end;

    for i, v in ipairs(p280) do
        local v315 = math_floor_ret51 + (i - 1) * (math_floor_ret75 + math_floor_ret72);
        local v316;

        if i == v283 and v283 == math_max_ret19 then
            v316 = u281 - math_floor_ret51 - v315;
        else
            v316 = math_floor_ret75;
        end;

        local v317 = math_floor_ret74;

        if v283 > 1 then
            v317 = math.floor(math_floor_ret73 + (math_floor_ret74 - math_floor_ret73) * (i - 1) / (v283 - 1) + 0.5);
        end;

        local v318 = v.Name .. " Tier";
        local TextButton = Instance.new("TextButton");
        TextButton.Name = v318;
        TextButton.Text = "";
        TextButton.AutoButtonColor = false;
        TextButton.BorderSizePixel = 0;
        TextButton.BackgroundColor3 = Color3_fromRGB_ret14;
        TextButton.Size = UDim2.new(0, v316, 0, v317);
        TextButton.AnchorPoint = Vector2.new(0, 1);
        TextButton.Position = UDim2.new(0, v315, 0, v299 + math_floor_ret74);
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, u50);
        UICorner.Parent = TextButton;
        TextButton.Parent = u301;
        local v319 = v.Count or "";
        local v320 = v319 == "" and "x1" or v319;

        if u279.BareCounts and (#v320 > 1 and string.sub(v320, 1, 1) == "x") then
            v320 = string.sub(v320, 2);
        end;

        local v321 = Translate("for") .. " ";
        local Cost = v.Cost;
        local v322;

        if v.Sale == nil then
            v322 = false;
        else
            v322 = workspace:GetServerTimeNow() < v.Sale.Expiration;
        end;

        if v322 then
            Cost = math.floor(Cost * (1 - v.Sale.Discount) + 0.5);
        end;

        local v323 = Cost .. "";
        local v324 = v288 and i == 1 and "" or dealNote(v);

        if v324 ~= "" then
            v324 = "(" .. Translate(v324) .. ")";
        end;

        local v325 = v316 - 2 * u51;
        local v326 = false;
        local v327;

        if v324 == "" then
            v327 = 0;
        else
            v327 = u56;

            if v325 < TextService:GetTextSize(v324, u58, SourceSansBold, Vector2.new(100000, 100000)).X and u52 + u54 + 2 * u56 <= v317 then
                v327 = 2 * u56;
                v326 = true;
            end;
        end;

        local math_floor_ret77 = math.floor((v317 - (u52 + u54 + v327)) / 2);
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Count";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.BorderSizePixel = 0;
        TextLabel2.Font = SourceSansBold;
        TextLabel2.TextSize = u53;
        TextLabel2.TextColor3 = Color3_fromRGB_ret;
        TextLabel2.Text = "";
        TextLabel2.Parent = TextButton;
        TextLabel2.Position = UDim2.new(0, u51, 0, math_floor_ret77);
        TextLabel2.Size = UDim2.new(0, v325, 0, u52);
        fitText(TextLabel2, v320, u53, u58, (math.floor(v325 * 0.96)));
        TextLabel2.FontFace = Font_new_ret;
        local v328 = math_floor_ret77 + u52;
        local v329 = v321 .. v323;
        local v330 = u55;
        local u331 = v;

        while u58 < v330 and v325 < TextService:GetTextSize(v329, v330, SourceSansBold, Vector2.new(100000, 100000)).X do
            v330 = v330 - 1;
        end;

        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Cost";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.BorderSizePixel = 0;
        TextLabel3.Font = SourceSansBold;
        TextLabel3.TextSize = v330;
        TextLabel3.TextColor3 = Color3_fromRGB_ret;
        TextLabel3.Text = "";
        TextLabel3.Parent = TextButton;
        TextLabel3.AutoLocalize = false;
        TextLabel3.RichText = true;
        TextLabel3.Text = v321 .. "<font color=\"#" .. Color3_fromRGB_ret5:ToHex() .. "\">" .. v323 .. "</font>";
        TextLabel3.TextScaled = v325 < TextService:GetTextSize(v329, v330, SourceSansBold, Vector2.new(100000, 100000)).X;
        TextLabel3.Position = UDim2.new(0, u51, 0, v328);
        TextLabel3.Size = UDim2.new(0, v325, 0, u54);
        local v332 = v328 + u54;

        if v324 ~= "" then
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "Note";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.BorderSizePixel = 0;
            TextLabel4.Font = SourceSansBold;
            TextLabel4.TextSize = u57;
            TextLabel4.TextColor3 = Color3_fromRGB_ret;
            TextLabel4.Text = "";
            TextLabel4.Parent = TextButton;
            TextLabel4.Position = UDim2.new(0, u51, 0, v332);
            TextLabel4.Size = UDim2.new(0, v325, 0, v327);

            if v326 then
                fitWrappedText(TextLabel4, v324, u57, u58, v325, v327);
            else
                fitText(TextLabel4, v324, u57, u58, v325);
            end;
        end;

        local Description = u331.Description;

        if type(Description) == "function" then
            Description = Description(ClientStatCache:Get());
        end;

        local v333 = Description or "";
        local Subtext = u331.Subtext;

        if type(Subtext) == "function" then
            Subtext = Subtext(ClientStatCache:Get());
        end;

        local v334 = Subtext or "";

        if v334 ~= "" then
            v333 = v333 .. "\n" .. v334;
        end;

        if v333 ~= "" then
            MouseoverBox.Register(TextButton, v333);
        end;

        table.insert(u311, {
            Deal = u331,
            Button = TextButton
        });

        local function v335() -- Line: 2227
            -- upvalues: u313 (ref), u331 (copy), choose (copy), getBoughtMessage (ref), pressBuy (ref)
            if u313 == u331 then
                if not getBoughtMessage(u331) then
                    pressBuy(u331);
                end;

                return;
            end;

            choose(u331);
        end;

        if game:GetService("UserInputService").TouchEnabled then
            TextButton.TouchTap:Connect(v335);
        else
            TextButton.MouseButton1Click:Connect(v335);
        end;
    end;

    local v336 = p280[1];

    for _, v in ipairs(p280) do
        if v.Name == u43[u279.Title] then
            v336 = v;
        end;
    end;

    choose(v336);

    return u301, v300;
end;

local function makeSmallRow(p337, p338, p339) -- Line: 2252
    -- upvalues: getBoughtMessage (copy), math_floor_ret51 (copy), u60 (copy), math_floor_ret52 (copy), Translate (copy), ClientStatCache (copy), TextService (copy), u63 (copy), SourceSansBold (copy), u64 (copy), u65 (copy), u59 (copy), u61 (copy), makeIsland (copy), makeBuyBar (copy), math_floor_ret53 (copy), u67 (copy), u68 (copy), math_floor_ret46 (copy), Highway (copy), u62 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), TileScale (copy), fitWrappedText (copy), math_max_ret8 (copy), giveRowsRoom (copy), u66 (copy), addIslandShade (copy)
    local v340 = getBoughtMessage(p337);
    local v341 = math_floor_ret51 + u60 + math_floor_ret52;
    local v342 = p338 - v341 - math_floor_ret51;
    local v343 = p339 and p339.Description;

    if not v343 then
        local Description = p337.Description;

        if type(Description) == "function" then
            Description = Description(ClientStatCache:Get());
        end;

        v343 = Description or "";
    end;

    local v344 = Translate(v343);
    local Y = TextService:GetTextSize(v344, u63, SourceSansBold, Vector2.new(v342, 100000)).Y;
    local math_min_ret = math.min(Y, u64);
    local v345;

    if p337.Sale == nil then
        v345 = false;
    else
        v345 = workspace:GetServerTimeNow() < p337.Sale.Expiration;
    end;

    local v346;

    if v345 then
        v346 = p337.Sale.Description or "";
    else
        local Subtext = p337.Subtext;

        if type(Subtext) == "function" then
            Subtext = Subtext(ClientStatCache:Get());
        end;

        v346 = Subtext or "";
    end;

    if p339 and p339.Subtext then
        local v347;

        if p337.Sale == nil then
            v347 = false;
        else
            v347 = workspace:GetServerTimeNow() < p337.Sale.Expiration;
        end;

        if not v347 then
            v346 = p339.Subtext;
        end;
    end;

    local v348 = v340 or v346;
    local math_max_ret19 = math.max(u59 + u61 + math_min_ret + (v348 == "" and 0 or (u65 or 0)) + u59, u59 + u60 + u59);
    local v349 = makeIsland(p337.Name .. " SmallRow", p338, math_max_ret19);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Icon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.AnchorPoint = Vector2.new(0, 0.5);
    ImageLabel.Position = UDim2.new(0, math_floor_ret51, 0.5, 0);
    ImageLabel.Size = UDim2.new(0, u60, 0, u60);
    local Icon = p337.Icon;

    if type(Icon) == "function" then
        Icon = Icon(ClientStatCache:Get());
    end;

    ImageLabel.Image = Icon or "";
    ImageLabel.Parent = v349;
    local v350 = makeBuyBar(p337, math_floor_ret53, u67, u68, v340, {
        RoundTop = true,
        RoundBottom = true,
        Shade = false,
        Radius = math_floor_ret46
    });
    v350.AnchorPoint = Vector2.new(1, 0);
    v350.Position = UDim2.new(0, p338 - math_floor_ret51, 0, u59 + math.floor((u61 - u67) / 2));
    v350.Parent = v349;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = u62;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.Parent = v349;
    TextLabel.TextColor3 = Color3_fromRGB_ret3;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.Position = UDim2.new(0, v341, 0, u59);
    TextLabel.Size = UDim2.new(0, p338 - math_floor_ret51 - math_floor_ret53 - math_floor_ret52 - v341, 0, u61);
    local DisplayName = p337.DisplayName;

    if type(DisplayName) == "function" then
        DisplayName = DisplayName(ClientStatCache:Get());
    end;

    local v351 = DisplayName or p337.Name;
    local v352;

    if p337.Sale == nil then
        v352 = false;
    else
        v352 = workspace:GetServerTimeNow() < p337.Sale.Expiration;
    end;

    if v352 then
        v351 = v351 .. " (" .. math.floor(p337.Sale.Discount * 100 + 0.5) .. "% Off)";
    end;

    TextLabel.Text = v351;
    local v353 = u62;
    TextLabel.TextWrapped = true;
    TextLabel.TextScaled = true;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = v353;
    UITextSizeConstraint.MinTextSize = math.min(8, v353);
    UITextSizeConstraint.Parent = TextLabel;
    local math_floor_ret75 = math.floor(2 * TileScale + 0.5);
    local math_max_ret20 = math.max(1, math_floor_ret75);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret4;
    UIStroke.Thickness = math_max_ret20;
    UIStroke.Parent = TextLabel;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Description";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.BorderSizePixel = 0;
    TextLabel2.Font = SourceSansBold;
    TextLabel2.TextSize = u63;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.Text = "";
    TextLabel2.Parent = v349;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel2.Position = UDim2.new(0, v341, 0, u59 + u61);
    TextLabel2.Size = UDim2.new(0, v342, 0, math_min_ret);
    fitWrappedText(TextLabel2, v344, u63, math_max_ret8, v342, math_min_ret);
    giveRowsRoom(TextLabel2);

    if v348 ~= "" then
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Subtext";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.BorderSizePixel = 0;
        TextLabel3.Font = SourceSansBold;
        TextLabel3.TextSize = u66;
        TextLabel3.TextColor3 = Color3_fromRGB_ret;
        TextLabel3.Text = "";
        TextLabel3.Parent = v349;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.Position = UDim2.new(0, v341, 0, u59 + u61 + math_min_ret);
        TextLabel3.Size = UDim2.new(0, v342, 0, u65);
        TextLabel3.Text = v348;
        local v354 = u66;
        TextLabel3.TextWrapped = true;
        TextLabel3.TextScaled = true;
        local UITextSizeConstraint2 = Instance.new("UITextSizeConstraint");
        UITextSizeConstraint2.MaxTextSize = v354;
        UITextSizeConstraint2.MinTextSize = math.min(8, v354);
        UITextSizeConstraint2.Parent = TextLabel3;
    end;

    if v340 then
        addIslandShade(v349);

        if v350:FindFirstChild("GiftButton") then
            v350.Parent = nil;
            v350.Parent = v349;
        end;
    end;

    return v349, math_max_ret19;
end;

local function createSections(u355, p356, u357, u358) -- Line: 2358
    -- upvalues: TweenService (copy), TweenInfo_new_ret4 (copy), math_floor_ret9 (copy), math_floor_ret10 (copy), u69 (copy), u42 (ref), trimRow (copy), Color3_fromRGB_ret9 (copy), addBuyStrip (copy), makeEggCard (copy), getBoughtMessage (copy), u49 (copy), math_floor_ret44 (copy), math_floor_ret34 (copy), TileScale (copy), math_floor_ret11 (copy), pressBuy (copy), math_floor_ret49 (copy), math_floor_ret48 (copy), TextService (copy), Color3_fromRGB_ret15 (copy), math_floor_ret46 (copy), SourceSansBold (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret6 (copy), fitText (copy), Translate (copy), math_max_ret8 (copy), Color3_new_ret (copy), pressGift (copy), math_floor_ret47 (copy), bounceEgg (copy), math_floor_ret12 (copy), u47 (copy), u48 (copy), math_floor_ret11 (copy), Color3_fromRGB_ret13 (copy), makeVoucherButton (copy), makeEggButton (copy), isDealShown (copy), u41 (copy), makeMenuTitle (copy), u46 (copy), math_floor_ret6 (copy), makeSectionHeader (copy), math_floor_ret (copy), math_floor_ret4 (copy), math_floor_ret5 (copy), makeTierRow (copy), math_floor_ret50 (copy), makeSmallRow (copy)
    local u359 = p356 or u355.Frame:FindFirstChild("Content");
    local Frame = Instance.new("Frame");
    Frame.Name = "ShopList";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    local u360 = 0;

    local function measureWidth() -- Line: 2372
        -- upvalues: u360 (ref), u359 (ref), u355 (copy)
        u360 = u359.AbsoluteSize.X;

        if u360 <= 0 then
            u360 = u355.RowSize.X.Offset;
        end;

        local math_floor_ret75 = math.floor(u360 - u359.ScrollBarThickness - 2 + 0.5);
        local X = u359.AbsoluteWindowSize.X;

        if X > 0 then
            if X >= math_floor_ret75 then
                X = math_floor_ret75;
            end;
        else
            X = math_floor_ret75;
        end;

        return X;
    end;

    u360 = u359.AbsoluteSize.X;

    if u360 <= 0 then
        u360 = u355.RowSize.X.Offset;
    end;

    local math_floor_ret75 = math.floor(u360 - u359.ScrollBarThickness - 2 + 0.5);
    local X = u359.AbsoluteWindowSize.X;

    if X <= 0 or X >= math_floor_ret75 then
        X = math_floor_ret75;
    end;

    local u361 = X;
    Frame.Size = UDim2.new(0, u361, 0, u355.RowSize.Y.Offset);
    local u362 = {};
    local u363 = {};
    local u364 = 0;
    local u365 = {};

    local function place(p366, p367, p368, p369) -- Line: 2408
        -- upvalues: u363 (ref), u365 (ref), u355 (copy), TweenService (ref), TweenInfo_new_ret4 (ref)
        local UDim2_new_ret = UDim2.new(0, p367, 0, p368);
        local v370 = u363[p366] ~= nil;

        if u363[p366] == UDim2_new_ret and not p369 then
            return;
        end;

        u363[p366] = UDim2_new_ret;

        if u365[p366] then
            u365[p366]:Cancel();
            u365[p366] = nil;
        end;

        if p369 or not (v370 and (u355.IsOpen and p366:IsDescendantOf(game))) then
            p366.Position = UDim2_new_ret;

            return;
        end;

        local v371 = TweenService:Create(p366, TweenInfo_new_ret4, {
            Position = UDim2_new_ret
        });
        u365[p366] = v371;
        v371:Play();
    end;

    local function forget(p372) -- Line: 2434
        -- upvalues: u365 (ref), u363 (ref)
        if u365[p372] then
            u365[p372]:Cancel();
            u365[p372] = nil;
        end;

        u363[p372] = nil;
    end;

    local function arrange(p373) -- Line: 2442
        -- upvalues: u362 (ref), math_floor_ret9 (ref), math_floor_ret10 (ref), place (copy), u355 (copy), u69 (ref), u359 (ref)
        local v374 = 0;
        local v375 = false;
        local v376 = 0;

        for _, v in ipairs(u362) do
            if v.Buttons then
                local v377 = v;

                for i, v2 in ipairs(v.Buttons) do
                    local v378 = math_floor_ret9 + (i - 1) * (v377.ButtonWidth + math_floor_ret10);
                    place(v2.Obj, v378, v374, p373);

                    if v2 == v377.Open and v377.Card then
                        place(v377.Tab, v378 - v377.TabPad, v374 + v377.TabY, p373);
                    end;
                end;

                v374 = v374 + v377.Height + math_floor_ret10;
                v376 = math_floor_ret10;
                v375 = false;

                if v377.Open and v377.Card then
                    place(v377.Card, v377.CardX, v374, p373);
                    v374 = v374 + v377.CardHeight + v377.CardGap;
                    v376 = v377.CardGap;
                end;
            else
                if v.SpaceAbove and (v374 > 0 and not v375) then
                    v374 = v374 - v376 + v.SpaceAbove;
                end;

                place(v.Obj, v.X, v374, p373);
                v374 = v374 + v.Height + v.Gap;
                v376 = v.Gap;

                if v.IsTitle == true then
                    v375 = true;
                else
                    v375 = false;
                end;
            end;
        end;

        local math_max_ret19 = math.max(u355.RowPadY + v374 + u69, u359.AbsoluteSize.Y + 1);
        u355.ForceContentCanvasSize(UDim2.new(1, 0, 0, math_max_ret19));
    end;

    local function setOpen(p379, p380, p381) -- Line: 2506
        -- upvalues: u365 (ref), u363 (ref), u42 (ref), u358 (copy), trimRow (ref), Color3_fromRGB_ret9 (ref), addBuyStrip (ref), u361 (ref), u355 (copy), math_floor_ret10 (ref), makeEggCard (ref), getBoughtMessage (ref), math_floor_ret9 (ref), u49 (ref), Frame (copy), arrange (copy), u359 (ref)
        if p379.Card then
            local Card = p379.Card;

            if u365[Card] then
                u365[Card]:Cancel();
                u365[Card] = nil;
            end;

            u363[Card] = nil;
            p379.Card:Destroy();
            p379.Card = nil;
        end;

        p379.Open = p380;
        local v382;

        if p380 then
            v382 = p380.Deal.Name or nil;
        else
            v382 = nil;
        end;

        u42[p379.Key] = v382;

        if p380 then
            local Deal = p380.Deal;

            if p379.Kind == "Vouchers" then
                local v383 = u358(Deal, true);

                if v383 then
                    trimRow(v383);
                    local PriceTag = v383:FindFirstChild("PriceTag");

                    if PriceTag and PriceTag:IsA("GuiObject") then
                        PriceTag.Visible = false;
                    end;

                    local v384 = Color3_fromRGB_ret9;

                    if p380.Obj:FindFirstChildOfClass("UIGradient") then
                        local Obj = p380.Obj;
                        v384 = Obj.BackgroundColor3;
                        local v385 = Obj:FindFirstChildOfClass("UIGradient");

                        if v385 then
                            local Keypoints = v385.Color.Keypoints;
                            local Value2 = Keypoints[#Keypoints].Value;
                            v384 = Color3.new(v384.R * Value2.R, v384.G * Value2.G, v384.B * Value2.B);
                        end;

                        local TitleBar = v383:FindFirstChild("TitleBar");

                        if TitleBar and TitleBar:IsA("GuiObject") then
                            TitleBar.BackgroundColor3 = v384;
                        end;
                    end;

                    p379.Tab.BackgroundColor3 = v384;
                    p379.Card = v383;
                    p379.CardX = 0;
                    p379.CardHeight = addBuyStrip(v383, Deal, u361);
                    p379.CardGap = u355.RowPadY;
                end;
            else
                local v386 = #p379.Buttons;
                p379.Card = makeEggCard(Deal, v386 * p379.ButtonWidth + (v386 - 1) * math_floor_ret10 + 2 * p379.TabPad, (getBoughtMessage(Deal)));
                p379.CardX = math_floor_ret9 - p379.TabPad;
                p379.CardHeight = u49;
                p379.CardGap = math_floor_ret10;
            end;

            if p379.Card then
                p379.Card.Parent = Frame;
            end;
        end;

        p379.Tab.Visible = p379.Card ~= nil;
        local Tab = p379.Tab;

        if u365[Tab] then
            u365[Tab]:Cancel();
            u365[Tab] = nil;
        end;

        u363[Tab] = nil;
        arrange(p381);

        if p379.Card and (u363[p379.Card] and not p381) then
            local v387 = u355.RowPadY + u363[p379.Card].Y.Offset + p379.CardHeight + math_floor_ret10;
            local Y = u359.AbsoluteWindowSize.Y;

            if Y > 0 and u359.CanvasPosition.Y + Y < v387 then
                u359.CanvasPosition = Vector2.new(0, v387 - Y);
            end;
        end;
    end;

    local function addLine(p388, p389, p390, p391, p392) -- Line: 2609
        -- upvalues: Frame (copy), u362 (ref)
        p388.Parent = Frame;
        table.insert(u362, {
            Obj = p388,
            X = p389,
            Height = p390,
            Gap = p391,
            SpaceAbove = p392
        });
    end;

    local u393 = {};
    local u394 = nil;
    local u395 = 0;
    local u396 = 0;

    local function colorPack(p397, p398) -- Line: 2623
        local v399 = ((1 - math.cos(6.283185307179586 * (p398 / 3 + p397.Phase))) / 2) ^ 1.5;
        local v400 = v399 * (p397.Pulse or 0.55);
        local math_min_ret = math.min(1, v400 + 0.45);
        local v401 = 0;

        if p397.Cover then
            local GuiState = p397.Cover.GuiState;
            v401 = GuiState == Enum.GuiState.Press and 0.16 or (GuiState == Enum.GuiState.Hover and 0.08 or v401);
        end;

        local Color3_new_ret4 = Color3.new(0, 0, 0);
        p397.Gradient.Color = ColorSequence.new(p397.First:Lerp(p397.Second, v400):Lerp(Color3_new_ret4, v401), p397.First:Lerp(p397.Second, math_min_ret):Lerp(Color3_new_ret4, v401));

        if p397.Trim then
            local v402 = (v399 * 28 + 222) / 255;
            local Color3_new_ret5 = Color3.new(v402, v402, v402);

            if p397.TrimColor then
                Color3_new_ret5 = p397.TrimColor:Lerp(Color3_new_ret4, 1 - v402 * 255 / 250);
            end;

            p397.Trim.Color = Color3_new_ret5:Lerp(Color3_new_ret4, v401);
        end;
    end;

    local function stepPackColors(p403) -- Line: 2656
        -- upvalues: u395 (ref), u393 (copy), colorPack (copy), u394 (ref)
        u395 = u395 - p403;

        if u395 > 0 then
            return;
        end;

        u395 = 0.03333333333333333;
        local os_clock_ret = os.clock();

        for i, v in pairs(u393) do
            if v.Gradient.Parent == i and (i.Parent ~= nil or os_clock_ret - v.Since <= 5) then
                if i:IsDescendantOf(game) then
                    colorPack(v, os_clock_ret);
                end;
            else
                u393[i] = nil;
            end;
        end;

        if next(u393) == nil and u394 then
            u394:Disconnect();
            u394 = nil;
        end;
    end;

    local function givePackColors(p404, p405, p406) -- Line: 2679
        -- upvalues: u396 (ref), colorPack (copy), u393 (copy), u394 (ref), stepPackColors (copy)
        local v407 = 0;

        for i = 1, #p406.Name do
            v407 = (v407 + string.byte(p406.Name, i) * 7) % 100;
            local _ = i;
        end;

        local _ = v407 / 100;
        local v408 = -u396 * 0.25;
        u396 = u396 + 1;
        local v409 = {
            Gradient = p405,
            First = p406.PackColors[1],
            Second = p406.PackColors[2],
            Phase = v408,
            Since = os.clock()
        };

        if type(p406.PackPulse) == "number" then
            v409.Pulse = math.clamp(p406.PackPulse, 0, 1);
        end;

        colorPack(v409, v409.Since);
        u393[p404] = v409;

        if not u394 then
            u394 = game:GetService("RunService").Heartbeat:Connect(stepPackColors);
        end;

        return v409;
    end;

    local function addPackLine(u410, u411) -- Line: 2705
        -- upvalues: trimRow (ref), math_floor_ret44 (ref), math_floor_ret34 (ref), u361 (ref), math_floor_ret9 (ref), TileScale (ref), math_floor_ret11 (ref), givePackColors (copy), getBoughtMessage (ref), pressBuy (ref), math_floor_ret49 (ref), math_floor_ret48 (ref), TextService (ref), Color3_fromRGB_ret15 (ref), math_floor_ret46 (ref), SourceSansBold (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret6 (ref), fitText (ref), Translate (ref), math_max_ret8 (ref), Color3_new_ret (ref), pressGift (ref), math_floor_ret47 (ref), Frame (copy), u362 (ref)
        trimRow(u410);
        local Offset = u410.Size.Y.Offset;
        math.floor(math_floor_ret44 * 0.8 + 0.5);
        math.floor(math_floor_ret34 * 0.8 + 0.5);
        local v412 = u361 - 2 * math_floor_ret9;

        local function pin(p413, p414) -- Line: 2744
            -- upvalues: u410 (copy), Offset (copy)
            local v415 = u410:FindFirstChild(p413);

            if v415 and v415:IsA("GuiObject") then
                v415.Position = UDim2.new(v415.Position.X.Scale, v415.Position.X.Offset, 0, v415.Position.Y.Scale * Offset + v415.Position.Y.Offset - p414);
                v415.Size = UDim2.new(v415.Size.X.Scale, v415.Size.X.Offset, 0, v415.Size.Y.Scale * Offset + v415.Size.Y.Offset);
            end;
        end;

        pin("Title", 0);
        pin("PriceTag", 0);
        pin("Description", (math.floor(8 * TileScale + 0.5)));
        pin("Icon", (math.floor(12 * TileScale + 0.5)));
        pin("Subtext", (math.floor(14 * TileScale + 0.5)));
        local v416 = Offset - math.floor(10 * TileScale + 0.5);
        local math_floor_ret76 = math.floor(3 * TileScale + 0.5);
        local math_max_ret19 = math.max(1, 3.6 * TileScale);
        local v417 = math.ceil(math_floor_ret76 + math_max_ret19) + math.floor(2 * TileScale + 0.5);
        local v418 = u411.Name .. " PackBox";
        local Frame2 = Instance.new("Frame");
        Frame2.Name = v418;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = nil;
        Frame2.BackgroundTransparency = 0;
        Frame2.BackgroundColor3 = u410.BackgroundColor3;
        Frame2.Size = UDim2.new(0, v412, 0, v416 + 0);
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, math_floor_ret11);
        UICorner.Parent = Frame2;
        local v419;

        if type(u411.PackColors) == "table" and typeof(u411.PackColors[1]) == "Color3" then
            v419 = typeof(u411.PackColors[2]) == "Color3";
        else
            v419 = false;
        end;

        local v420 = nil;

        for _, child in ipairs(u410:GetChildren()) do
            if child:IsA("UIGradient") then
                child.Parent = Frame2;
                v420 = child;
            elseif child:IsA("LuaSourceContainer") and string.sub(child.Name, 1, 14) == "RowColorChange" then
                if v419 then
                    child:Destroy();
                else
                    child.Parent = Frame2;
                end;
            end;
        end;

        local v421;

        if v419 then
            if not v420 then
                v420 = Instance.new("UIGradient");
                v420.Rotation = 90;
                v420.Parent = Frame2;
            end;

            Frame2.BackgroundColor3 = Color3.new(1, 1, 1);
            v421 = givePackColors(Frame2, v420, u411);
        else
            v421 = nil;
        end;

        local BuyButton = u410:FindFirstChild("BuyButton");

        if BuyButton and BuyButton:IsA("GuiObject") then
            BuyButton.Position = UDim2.new(0, 0, 0, 0);
            BuyButton.Size = UDim2.new(1, 0, 1, 0);
            BuyButton.ZIndex = 1;

            if v419 then
                local v422 = type(u411.PackWash) ~= "number" and 0.5 or math.clamp(u411.PackWash, 0, 1);
                BuyButton.BackgroundColor3 = BuyButton.BackgroundColor3:Lerp(Color3.new(1, 1, 1), 1);
                BuyButton.BackgroundTransparency = 1 - v422;
            end;

            local UICorner2 = Instance.new("UICorner");
            UICorner2.CornerRadius = UDim.new(0, math_floor_ret11);
            UICorner2.Parent = BuyButton;
            BuyButton.Parent = Frame2;

            if BuyButton:IsA("GuiButton") then
                local v423 = not getBoughtMessage(u411);
                local v424;

                if v423 then
                    v424 = v421 == nil;
                else
                    v424 = v423;
                end;

                BuyButton.AutoButtonColor = v424;

                if v423 and v421 then
                    v421.Cover = BuyButton;
                end;

                if v423 then
                    local function v425() -- Line: 2833
                        -- upvalues: pressBuy (ref), u411 (copy)
                        pressBuy(u411);
                    end;

                    if game:GetService("UserInputService").TouchEnabled then
                        BuyButton.TouchTap:Connect(v425);
                    else
                        BuyButton.MouseButton1Click:Connect(v425);
                    end;
                end;
            end;
        end;

        u410.BackgroundTransparency = 1;
        u410.Position = UDim2.new(0, 0, 0, 0);
        u410.Size = UDim2.new(0, v412, 0, v416);
        u410.ZIndex = 2;
        u410.Parent = Frame2;
        local PriceTag = u410:FindFirstChild("PriceTag");

        if PriceTag and (PriceTag:IsA("GuiObject") and PriceTag.Size.X.Scale == 0) then
            local math_max_ret20 = math.max(math_floor_ret49, v417);
            PriceTag.Position = UDim2.new(0, v412 - math_max_ret20 - PriceTag.Size.X.Offset, 0, math_max_ret20);
        end;

        local Icon = u410:FindFirstChild("Icon");
        local v426;

        if Icon and (Icon:IsA("GuiObject") and (Icon.Size.X.Scale == 0 and Icon.Size.Y.Scale == 0)) then
            local v427 = math.min(Icon.Size.X.Offset, Icon.Size.Y.Offset) * 1.02 + 0.5;
            local math_floor_ret77 = math.floor(v427);
            Icon.Size = UDim2.new(0, math_floor_ret77, 0, math_floor_ret77);
            local v428 = 2 - math_floor_ret9;
            Icon.Position = UDim2.new(0, v428 + math_floor_ret77 * Icon.AnchorPoint.X, Icon.Position.Y.Scale, Icon.Position.Y.Offset);
            v426 = v428 + math_floor_ret77;
        else
            v426 = 0;
        end;

        local Description = u410:FindFirstChild("Description");

        if Description and (Description:IsA("GuiObject") and v426 > 0) then
            local v429 = Description.Position.X.Scale * v412 + Description.Position.X.Offset;
            local v430 = v429 + Description.Size.X.Scale * v412 + Description.Size.X.Offset;
            local math_max_ret20 = math.max(v429, v426 + math_floor_ret48);

            if v430 - math_max_ret20 >= math.floor(40 * TileScale + 0.5) then
                Description.Position = UDim2.new(0, math_max_ret20, Description.Position.Y.Scale, Description.Position.Y.Offset);
                Description.Size = UDim2.new(0, v430 - math_max_ret20, Description.Size.Y.Scale, Description.Size.Y.Offset);
            end;
        end;

        if Description and Description:IsA("TextLabel") then
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Name = "Outline";
            UIStroke.Color = Color3.new(1, 1, 1);

            if v419 then
                UIStroke.Color = UIStroke.Color:Lerp(u411.PackColors[1], 0.3);
            end;

            UIStroke.Thickness = math.max(1, 1.5 * TileScale);
            UIStroke.Transparency = 0;
            UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
            UIStroke.Parent = Description;
            Description.TextStrokeTransparency = 1;
        end;

        local Title = u410:FindFirstChild("Title");

        if Title and (Title:IsA("GuiObject") and (PriceTag and (PriceTag:IsA("GuiObject") and (PriceTag.Size.X.Scale == 0 and PriceTag.Position.X.Scale == 0)))) then
            local v431 = Title.Size.X.Scale * v412 + Title.Size.X.Offset;
            local v432 = Title.Position.X.Scale * v412 + Title.Position.X.Offset - Title.AnchorPoint.X * v431;
            local v433 = PriceTag.Position.X.Offset - math.floor(4 * TileScale + 0.5) - v432;
            local math_min_ret = math.min(v431, v433);

            if math.floor(40 * TileScale + 0.5) <= math_min_ret then
                Title.Position = UDim2.new(0, v432 + Title.AnchorPoint.X * math_min_ret, Title.Position.Y.Scale, Title.Position.Y.Offset + math.max(0, v417 - math_floor_ret49));
                Title.Size = UDim2.new(0, math_min_ret, Title.Size.Y.Scale, Title.Size.Y.Offset);
            end;
        end;

        if v419 and (Title and (Title:IsA("TextLabel") and type(u411.PackTitleColors) == "table")) then
            if typeof(u411.PackTitleColors[1]) == "Color3" then
                Title.TextColor3 = u411.PackTitleColors[1];
            end;

            if typeof(u411.PackTitleColors[2]) == "Color3" then
                Title.TextStrokeColor3 = u411.PackTitleColors[2];
                local v434 = Title:FindFirstChildOfClass("UIStroke");

                if v434 then
                    for _, child in ipairs(v434:GetChildren()) do
                        if child:IsA("UIGradient") then
                            child:Destroy();
                        end;
                    end;

                    v434.Color = u411.PackTitleColors[2];
                end;
            end;
        end;

        if v419 and (Title and Title:IsA("GuiObject")) then
            local v435 = Title.Size.X.Scale * v412 + Title.Size.X.Offset;
            local v436 = Title.Size.Y.Scale * v416 + Title.Size.Y.Offset;
            local v437 = Title.Position.X.Scale * v412 + Title.Position.X.Offset - Title.AnchorPoint.X * v435 - 6;
            local v438 = Title.Position.Y.Scale * v416 + Title.Position.Y.Offset - Title.AnchorPoint.Y * v436 - 5;
            local v439 = v435 + 12;
            local v440 = v436 + 10;
            local v441, v442 = u411.PackColors[1]:ToHSV();
            local Color3_fromHSV_ret = Color3.fromHSV(v441, v442 * 0.6, 0.28);
            local Frame3 = Instance.new("Frame");
            Frame3.Name = "TitleShadow";
            Frame3.BackgroundTransparency = 1;
            Frame3.BorderSizePixel = 0;
            Frame3.Position = UDim2.new(0, v437, 0, v438);
            Frame3.Size = UDim2.new(0, v439, 0, v440);
            Frame3.ZIndex = 1;

            for i = 0, 9 do
                local v443 = i * 1.8 * TileScale;

                if v440 - 2 * v443 < 2 or v439 - 2 * v443 < 2 then
                    break;
                end;

                local Frame4 = Instance.new("Frame");
                Frame4.Name = "Layer";
                Frame4.BorderSizePixel = 0;
                Frame4.BackgroundColor3 = Color3_fromHSV_ret;
                Frame4.BackgroundTransparency = 0.956352499790037;
                Frame4.Position = UDim2.new(0, v443, 0, v443);
                Frame4.Size = UDim2.new(1, -2 * v443, 1, -2 * v443);
                local UICorner2 = Instance.new("UICorner");
                UICorner2.CornerRadius = UDim.new(0.5, 0);
                UICorner2.Parent = Frame4;
                Frame4.Parent = Frame3;
                local _ = i;
            end;

            Frame3.Parent = Frame2;
        end;

        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Trim";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Position = UDim2.new(0, math_floor_ret76, 0, math_floor_ret76);
        Frame3.Size = UDim2.new(1, math_floor_ret76 * -2, 1, math_floor_ret76 * -2);
        Frame3.ZIndex = 1;
        local math_max_ret20 = math.max(0, math_floor_ret11 - math_floor_ret76);
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, math_max_ret20);
        UICorner2.Parent = Frame3;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Name = "Rim";
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
        UIStroke.Thickness = math_max_ret19;

        if not pcall(function() -- Line: 2992
            -- upvalues: UIStroke (copy)
            UIStroke.BorderStrokePosition = Enum.BorderStrokePosition.Inner;
        end) then
            local math_floor_ret77 = math.floor(math_floor_ret76 + math_max_ret19 + 0.5);
            Frame3.Position = UDim2.new(0, math_floor_ret77, 0, math_floor_ret77);
            Frame3.Size = UDim2.new(1, math_floor_ret77 * -2, 1, math_floor_ret77 * -2);
            UICorner2.CornerRadius = UDim.new(0, (math.max(0, math_floor_ret11 - math_floor_ret77)));
            UIStroke.Thickness = math_floor_ret77 - math_floor_ret76;
        end;

        UIStroke.Color = Color3.fromRGB(250, 250, 250);
        UIStroke.Parent = Frame3;
        Frame3.Parent = Frame2;
        UIStroke.Transparency = 0.5;
        local v444;

        if v419 and (type(u411.PackTitleColors) == "table" and typeof(u411.PackTitleColors[2]) == "Color3") then
            v444 = u411.PackTitleColors[2];
            UIStroke.Color = v444;
        else
            v444 = nil;
        end;

        if v421 then
            v421.Trim = UIStroke;
            v421.TrimColor = v444;
        end;

        if Title and (Title:IsA("TextLabel") and Icon) then
            pcall(function() -- Line: 3018
                -- upvalues: Icon (copy), Title (copy)
                require(game.ReplicatedStorage.Gui.AnimatedBundleIcon).ShineText(Icon, Title);
            end);
        end;

        local Shadeout = u410:FindFirstChild("Shadeout");

        if Shadeout and Shadeout:IsA("GuiObject") then
            Shadeout.Position = UDim2.new(0, 0, 0, 0);
            Shadeout.Size = UDim2.new(1, 0, 1, 0);
            Shadeout.ZIndex = 3;
            local UICorner3 = Instance.new("UICorner");
            UICorner3.CornerRadius = UDim.new(0, math_floor_ret11);
            UICorner3.Parent = Shadeout;
            Shadeout.Parent = Frame2;
        end;

        local math_floor_ret77 = math.floor(50 * TileScale + 0.5);
        local math_floor_ret78 = math.floor(23 * TileScale + 0.5);
        local math_floor_ret79 = math.floor(6 * TileScale + 0.5);
        local math_max_ret21 = math.max(math_floor_ret79, v417);
        local v445 = v412 - math_max_ret21 - math_floor_ret77;
        local v446 = v416 - math_max_ret21 - math_floor_ret78 / 2;
        local Subtext = u410:FindFirstChild("Subtext");

        if Subtext and Subtext:IsA("TextLabel") then
            local v447 = Subtext.Size.X.Scale * v412 + Subtext.Size.X.Offset;
            local v448 = Subtext.Size.Y.Scale * v416 + Subtext.Size.Y.Offset;
            v446 = Subtext.Position.Y.Scale * v416 + Subtext.Position.Y.Offset - Subtext.AnchorPoint.Y * v448 + v448 / 2;
            local v449 = Subtext.Position.X.Scale * v412 + Subtext.Position.X.Offset - Subtext.AnchorPoint.X * v447 - math.floor(10 * TileScale + 0.5);
            Subtext.Position = UDim2.new(0, v449 + Subtext.AnchorPoint.X * v447, Subtext.Position.Y.Scale, Subtext.Position.Y.Offset);
            Subtext.Size = UDim2.new(0, v447, Subtext.Size.Y.Scale, Subtext.Size.Y.Offset);
            local v450 = v445 - math.floor(5 * TileScale + 0.5);

            if Subtext.TextXAlignment == Enum.TextXAlignment.Center and (v450 < v449 + v447 / 2 + TextService:GetTextSize(Subtext.Text, Subtext.TextSize, Subtext.Font, Vector2.new(100000, 100000)).X / 2 and v450 - v449 >= math.floor(40 * TileScale + 0.5)) then
                local math_max_ret22 = math.max(v449, v417);

                if TextService:GetTextSize(Subtext.Text, Subtext.TextSize, Subtext.Font, Vector2.new(100000, 100000)).X <= v450 - math_max_ret22 then
                    v449 = math_max_ret22;
                end;

                Subtext.Position = UDim2.new(0, v449 + Subtext.AnchorPoint.X * (v450 - v449), Subtext.Position.Y.Scale, Subtext.Position.Y.Offset);
                Subtext.Size = UDim2.new(0, v450 - v449, Subtext.Size.Y.Scale, Subtext.Size.Y.Offset);
            end;
        end;

        local TextButton = Instance.new("TextButton");
        TextButton.Name = "GiftButton";
        TextButton.Text = "";
        TextButton.AutoButtonColor = false;
        TextButton.BorderSizePixel = 0;
        TextButton.BackgroundColor3 = Color3_fromRGB_ret15;
        TextButton.Size = UDim2.new(0, math_floor_ret77, 0, math_floor_ret78);
        local UDim2_new = UDim2.new;
        local v451 = math.min(v446 - math_floor_ret78 / 2, v416 - math_max_ret21 - math_floor_ret78) + 0.5;
        TextButton.Position = UDim2_new(0, v445, 0, (math.floor(v451)));
        TextButton.ZIndex = 4;
        local math_floor_ret80 = math.floor(math_floor_ret78 / 2);
        local math_min_ret = math.min(math_floor_ret46, math_floor_ret80);
        local UICorner3 = Instance.new("UICorner");
        UICorner3.CornerRadius = UDim.new(0, math_min_ret);
        UICorner3.Parent = TextButton;
        local math_floor_ret81 = math.floor(17 * TileScale + 0.5);
        local math_max_ret22 = math.max(8, math_floor_ret81);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Label";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.BorderSizePixel = 0;
        TextLabel.Font = SourceSansBold;
        TextLabel.TextSize = math_max_ret22;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.Text = "";
        TextLabel.Parent = TextButton;
        TextLabel.TextColor3 = Color3_fromRGB_ret6;
        TextLabel.Size = UDim2.new(1, 0, 1, 0);
        local v452 = Translate("Gift");
        local math_floor_ret82 = math.floor(17 * TileScale + 0.5);
        fitText(TextLabel, v452, math.max(8, math_floor_ret82), math_max_ret8, math_floor_ret77 - math.floor(4 * TileScale + 0.5));

        if not game:GetService("UserInputService").TouchEnabled then
            TextButton.MouseEnter:Connect(function() -- Line: 3100
                -- upvalues: TextButton (copy), Color3_fromRGB_ret15 (ref), Color3_new_ret (ref)
                TextButton.BackgroundColor3 = Color3_fromRGB_ret15:Lerp(Color3_new_ret, 0.15);
            end);
            TextButton.MouseLeave:Connect(function() -- Line: 3103
                -- upvalues: TextButton (copy), Color3_fromRGB_ret15 (ref)
                TextButton.BackgroundColor3 = Color3_fromRGB_ret15;
            end);
        end;

        local function v453() -- Line: 3108
            -- upvalues: pressGift (ref), u411 (copy)
            pressGift(u411);
        end;

        if game:GetService("UserInputService").TouchEnabled then
            TextButton.TouchTap:Connect(v453);
        else
            TextButton.MouseButton1Click:Connect(v453);
        end;

        TextButton.Parent = Frame2;
        Frame2.Parent = Frame;
        table.insert(u362, {
            SpaceAbove = nil,
            Obj = Frame2,
            X = math_floor_ret9,
            Height = v416 + 0,
            Gap = math_floor_ret47
        });
    end;

    local function addRowLine(p454) -- Line: 3120
        -- upvalues: u358 (copy), addPackLine (copy), trimRow (ref), addBuyStrip (ref), u361 (ref), u355 (copy), Frame (copy), u362 (ref)
        local v455 = u358(p454, true);

        if v455 and type(p454.IconBundle) == "string" then
            addPackLine(v455, p454);

            return;
        end;

        if v455 then
            trimRow(v455);
            local v456 = addBuyStrip(v455, p454, u361);
            local RowPadY = u355.RowPadY;
            v455.Parent = Frame;
            table.insert(u362, {
                X = 0,
                SpaceAbove = nil,
                Obj = v455,
                Height = v456,
                Gap = RowPadY
            });
        end;
    end;

    local function magnify(p457, p458) -- Line: 3132
        -- upvalues: TweenService (ref), TweenInfo_new_ret4 (ref)
        if p457.Kind ~= "Eggs" then
            return;
        end;

        local v459 = nil;

        for i, v in ipairs(p457.Buttons) do
            if p457.Hover == v then
                v459 = i;
            end;
        end;

        for i, v in ipairs(p457.Buttons) do
            local v460, v461;

            if v459 and math.abs(i - v459) == 1 then
                v460 = 2;
                v461 = 1.05;
            else
                v460 = 1;
                v461 = 1;
            end;

            if v == p457.Open then
                v460 = 3;
                v461 = 1.12;
            end;

            if i == v459 then
                v460 = 4;
                v461 = 1.12;
            end;

            v.Obj.ZIndex = v460;
            local Magnify = v.Obj:FindFirstChild("Magnify", true);

            if Magnify and v.Magnified ~= v461 then
                v.Magnified = v461;

                if v.Obj:IsDescendantOf(game) and not p458 then
                    TweenService:Create(Magnify, TweenInfo_new_ret4, {
                        Scale = v461
                    }):Play();
                else
                    Magnify.Scale = v461;
                end;
            end;
        end;
    end;

    local function startEggWave(u462) -- Line: 3192
        -- upvalues: u364 (ref), Frame (copy), u355 (copy), bounceEgg (ref)
        local u463 = u364;
        task.spawn(function() -- Line: 3200
            -- upvalues: u364 (ref), u463 (copy), Frame (ref), u355 (ref), u462 (copy), bounceEgg (ref)
            local v464 = false;
            local v465 = 0;

            while true do
                task.wait(5);

                if u364 ~= u463 then
                    break;
                end;

                if Frame:IsDescendantOf(game) then
                    v464 = true;
                else
                    if v464 then
                        return;
                    end;

                    v465 = v465 + 1;

                    if v465 > 10 then
                        return;
                    end;
                end;

                if v464 and u355.IsOpen then
                    for i, v in ipairs(u462.Buttons) do
                        task.delay((i - 1) * 0.12, function() -- Line: 3223
                            -- upvalues: u364 (ref), u463 (ref), bounceEgg (ref), v (copy)
                            if u364 == u463 then
                                bounceEgg(v.Obj);
                            end;
                        end);
                    end;
                end;
            end;
        end);
    end;

    local function addButtonLine(p466, p467, p468) -- Line: 3237
        -- upvalues: u361 (ref), math_floor_ret9 (ref), math_floor_ret10 (ref), TileScale (ref), math_floor_ret12 (ref), u47 (ref), u48 (ref), Frame (copy), Color3_fromRGB_ret9 (ref), math_floor_ret11 (ref), Color3_fromRGB_ret13 (ref), getBoughtMessage (ref), makeVoucherButton (ref), makeEggButton (ref), setOpen (copy), bounceEgg (ref), magnify (copy), u362 (ref), u364 (ref), u355 (copy)
        local u469 = p467.Kind == "Vouchers";
        local v470 = #p468;
        local math_floor_ret76 = math.floor((u361 - math_floor_ret9 * 2 - math_floor_ret10 * (v470 - 1)) / v470);
        local math_floor_ret77 = math.floor(24 * TileScale + 0.5);
        local math_clamp_ret = math.clamp(math_floor_ret76, math_floor_ret77, math_floor_ret12);
        local v471 = u469 and u47 or u48;
        local u472 = {
            Tab = nil,
            TabPad = 0,
            TabY = 0,
            Open = nil,
            Card = nil,
            CardX = 0,
            CardHeight = 0,
            CardGap = 0,
            Key = p466.Title,
            Kind = p467.Kind,
            Buttons = {},
            ButtonWidth = math_clamp_ret,
            Height = v471
        };
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "SelectedTab";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        Frame2.Visible = false;
        Frame2.BackgroundTransparency = 0;

        if u469 then
            Frame2.BackgroundColor3 = Color3_fromRGB_ret9;
            u472.TabPad = 0;
            u472.TabY = v471 - math_floor_ret11;
        else
            Frame2.BackgroundColor3 = Color3_fromRGB_ret13;
            u472.TabPad = math.floor(math_clamp_ret * 0.1200000000000001 / 2 + 0.5);
            u472.TabY = math.floor(v471 / 2);
        end;

        Frame2.Size = UDim2.new(0, math_clamp_ret + 2 * u472.TabPad, 0, v471 - u472.TabY + math_floor_ret10 + math_floor_ret11);
        u472.Tab = Frame2;

        for _, v in ipairs(p468) do
            local v473 = getBoughtMessage(v);
            local u474;

            if u469 then
                u474 = makeVoucherButton(v, math_clamp_ret, v473);
            else
                u474 = makeEggButton(v, math_clamp_ret, v473);
            end;

            u474.Parent = Frame;
            local u475 = {
                Obj = u474,
                Deal = v
            };
            table.insert(u472.Buttons, u475);
            u474.MouseButton1Click:Connect(function() -- Line: 3312
                -- upvalues: u472 (copy), u475 (copy), setOpen (ref), u469 (copy), bounceEgg (ref), u474 (ref), magnify (ref)
                if u472.Open == u475 then
                    setOpen(u472, nil);
                else
                    setOpen(u472, u475);

                    if not u469 then
                        bounceEgg(u474);
                    end;
                end;

                magnify(u472);
            end);

            if not (u469 or game:GetService("UserInputService").TouchEnabled) then
                u474.MouseEnter:Connect(function() -- Line: 3331
                    -- upvalues: u472 (copy), u475 (copy), magnify (ref)
                    u472.Hover = u475;
                    magnify(u472);
                end);
                u474.MouseLeave:Connect(function() -- Line: 3336
                    -- upvalues: u472 (copy), u475 (copy), magnify (ref)
                    if u472.Hover == u475 then
                        u472.Hover = nil;
                        magnify(u472);
                    end;
                end);
            end;
        end;

        table.insert(u362, u472);

        if not u469 then
            local u476 = u364;
            task.spawn(function() -- Line: 3200
                -- upvalues: u364 (ref), u476 (copy), Frame (ref), u355 (ref), u472 (copy), bounceEgg (ref)
                local v477 = false;
                local v478 = 0;

                while true do
                    task.wait(5);

                    if u364 ~= u476 then
                        break;
                    end;

                    if Frame:IsDescendantOf(game) then
                        v477 = true;
                    else
                        if v477 then
                            return;
                        end;

                        v478 = v478 + 1;

                        if v478 > 10 then
                            return;
                        end;
                    end;

                    if v477 and u355.IsOpen then
                        for i, v in ipairs(u472.Buttons) do
                            task.delay((i - 1) * 0.12, function() -- Line: 3223
                                -- upvalues: u364 (ref), u476 (ref), bounceEgg (ref), v (copy)
                                if u364 == u476 then
                                    bounceEgg(v.Obj);
                                end;
                            end);
                        end;
                    end;
                end;
            end);
        end;
    end;

    local function build() -- Line: 3356
        -- upvalues: u365 (ref), Frame (copy), u364 (ref), u362 (ref), u363 (ref), u396 (ref), u357 (copy), isDealShown (ref), u41 (ref), makeMenuTitle (ref), u46 (ref), u361 (ref), math_floor_ret6 (ref), u355 (copy), makeSectionHeader (ref), u360 (ref), math_floor_ret (ref), math_floor_ret4 (ref), math_floor_ret5 (ref), addRowLine (copy), math_floor_ret9 (ref), addButtonLine (copy), makeTierRow (ref), math_floor_ret50 (ref), makeSmallRow (ref), arrange (copy), u42 (ref), setOpen (copy), magnify (copy)
        for _, v in pairs(u365) do
            v:Cancel();
        end;

        Frame:ClearAllChildren();
        u364 = u364 + 1;
        u362 = {};
        u363 = {};
        u365 = {};
        u396 = 0;
        local v479 = {};

        for _, v in ipairs(u357) do
            if isDealShown(v) then
                v479[v.Name] = v;
            end;
        end;

        local v480 = {};

        for _, v in ipairs(u41) do
            for _, v2 in ipairs(v.Parts) do
                for _, v3 in ipairs(v2.Deals) do
                    v480[v3] = true;
                end;
            end;
        end;

        local v481 = makeMenuTitle("Robux Shop", u46, u361);
        v481.Parent = Frame;
        table.insert(u362, {
            X = 0,
            IsTitle = true,
            Obj = v481,
            Height = math_floor_ret6,
            Gap = u355.RowPadY
        });
        local v482 = false;

        for _, v in ipairs(u357) do
            if v479[v.Name] and not v480[v.Name] then
                if not v482 then
                    local v483 = makeSectionHeader("Special Offers");
                    v483.Size = UDim2.new(0, u360, 0, math_floor_ret);
                    v483.Parent = Frame;
                    table.insert(u362, {
                        X = 0,
                        Obj = v483,
                        Height = math_floor_ret,
                        Gap = math_floor_ret4,
                        SpaceAbove = math_floor_ret5
                    });
                end;

                addRowLine(v);
                v482 = true;
            end;
        end;

        local v484 = u361 - 2 * math_floor_ret9;

        for _, v in ipairs(u41) do
            local v485 = v;
            local v486 = {};
            local v487 = false;

            for i, v2 in ipairs(v.Parts) do
                v486[i] = {};
                local v488 = i;

                for _, v3 in ipairs(v2.Deals) do
                    if v479[v3] then
                        table.insert(v486[v488], v479[v3]);
                        v487 = true;
                    end;
                end;
            end;

            if v487 then
                local v489 = makeSectionHeader(v485.Title);
                v489.Size = UDim2.new(0, u360, 0, math_floor_ret);
                v489.Parent = Frame;
                table.insert(u362, {
                    X = 0,
                    Obj = v489,
                    Height = math_floor_ret,
                    Gap = math_floor_ret4,
                    SpaceAbove = math_floor_ret5
                });

                for i, v2 in ipairs(v485.Parts) do
                    local v490 = v486[i];

                    if #v490 > 0 then
                        if v2.Kind == "Vouchers" or v2.Kind == "Eggs" then
                            addButtonLine(v485, v2, v490);
                        elseif v2.Kind == "Tiers" then
                            local v491, v492 = makeTierRow(v2, v490, v484);
                            v491.Parent = Frame;
                            table.insert(u362, {
                                SpaceAbove = nil,
                                Obj = v491,
                                X = math_floor_ret9,
                                Height = v492,
                                Gap = math_floor_ret50
                            });
                        elseif v2.Kind == "SmallRows" then
                            local v493 = v2;

                            for _, v3 in ipairs(v490) do
                                local v494, v495 = makeSmallRow(v3, v484, v493.Words and v493.Words[v3.Name]);
                                v494.Parent = Frame;
                                table.insert(u362, {
                                    SpaceAbove = nil,
                                    Obj = v494,
                                    X = math_floor_ret9,
                                    Height = v495,
                                    Gap = math_floor_ret50
                                });
                            end;
                        else
                            for _, v3 in ipairs(v490) do
                                addRowLine(v3);
                            end;
                        end;
                    end;
                end;
            end;
        end;

        arrange(true);

        for _, v in ipairs(u362) do
            if v.Buttons and u42[v.Key] then
                local v496 = v;
                local v497 = nil;

                for _, v2 in ipairs(v.Buttons) do
                    if v2.Deal.Name == u42[v496.Key] then
                        v497 = v2;
                    end;
                end;

                setOpen(v496, v497, true);
                magnify(v496, true);
            end;
        end;
    end;

    local u498 = u359:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function() -- Line: 3483
        -- upvalues: u360 (ref), u359 (ref), u355 (copy), u361 (ref), Frame (copy), build (copy)
        u360 = u359.AbsoluteSize.X;

        if u360 <= 0 then
            u360 = u355.RowSize.X.Offset;
        end;

        local math_floor_ret76 = math.floor(u360 - u359.ScrollBarThickness - 2 + 0.5);
        local X2 = u359.AbsoluteWindowSize.X;

        if X2 > 0 then
            if X2 >= math_floor_ret76 then
                X2 = math_floor_ret76;
            end;
        else
            X2 = math_floor_ret76;
        end;

        if X2 == u361 then
            return;
        end;

        u361 = X2;
        Frame.Size = UDim2.new(0, u361, 0, u355.RowSize.Y.Offset);
        build();
    end);
    Frame.Destroying:Connect(function() -- Line: 3496
        -- upvalues: u498 (copy), u364 (ref)
        u498:Disconnect();
        u364 = -1;
    end);
    build();

    return Frame;
end;

function u3.Create() -- Line: 3508
    -- upvalues: u4 (ref), Menus (copy), Value (copy), Row (copy), isDealShown (copy), getBoughtMessage (copy), u2 (copy), ScreenInfo (copy), ClientStatCache (copy), showBundleIcon (copy), pressBuy (copy), RobuxDeals (copy), createSections (copy), u42 (ref), u43 (ref), u3 (copy), u6 (ref)
    u4 = Menus.Make("Shop", Value);
    u4.HasTab = true;
    u4.DisplayName = "Robux Shop";
    u4.Decal = "rbxassetid://1436824376";
    u4.BackgroundTransparency = 0.2;
    u4.RowSize = Row.Size;
    Value:lerp(Color3.fromRGB(255, 255, 255), 0.25);
    local _ = require(game.ReplicatedFirst.PlaceInfo).PlaceType;

    local function makeDealRow(u499, p500) -- Line: 3522
        -- upvalues: isDealShown (ref), getBoughtMessage (ref), u2 (ref), ScreenInfo (ref), ClientStatCache (ref), showBundleIcon (ref), pressBuy (ref)
        if not isDealShown(u499) then
            return nil;
        end;

        local v501 = getBoughtMessage(u499);
        local v502 = u499.RowType or "Default";
        local v503 = u2[v502];

        if not v503 then
            v503 = script:FindFirstChild(v502);
            ScreenInfo.ResizeGui(v503);
            u2[v502] = v503;
        end;

        local v504 = v503:Clone();
        v504.Name = u499.Name .. " ShopRow";

        if u499.RowUpdateCall then
            u499.RowUpdateCall(v504, ClientStatCache:Get());
        end;

        local Sale = u499.Sale;
        local v505;

        if Sale then
            v505 = workspace:GetServerTimeNow() < Sale.Expiration;
        else
            v505 = false;
        end;

        if not u499.ImmutableRow then
            local Icon = u499.Icon;

            if type(Icon) == "function" then
                Icon = Icon(ClientStatCache:Get());
            end;

            v504.Icon.Image = Icon;

            if type(u499.IconBundle) == "string" then
                showBundleIcon(v504.Icon, u499.IconBundle, u499.Items);
            end;

            if u499.Expiration or v505 then
                v504.PriceTag.BackgroundColor3 = Color3.fromRGB(180, 128, 11);
                local v506;

                if u499.RowType == "Large" or (u499.RowType == "LargeNew" or u499.RowType == "ExtraLargeNew") then
                    v506 = script.RowColorChangeLarge:Clone();
                else
                    v506 = script.RowColorChange:Clone();
                    v504.BackgroundColor3 = Color3.fromRGB(249, 246, 10);
                    v504.BuyButton.BackgroundColor3 = Color3.fromRGB(249, 246, 10);
                end;

                v506.Parent = v504;
            end;

            local DisplayName = u499.DisplayName;

            if type(DisplayName) == "function" then
                DisplayName = DisplayName(ClientStatCache:Get());
            end;

            if v505 then
                DisplayName = DisplayName .. " (" .. math.floor(Sale.Discount * 100 + 0.5) .. "% Off)";
            end;

            if u499.ForceScaledTitle then
                v504.Title.Text = DisplayName;
                v504.Title.TextScaled = true;
            elseif string.len(DisplayName) > 18 then
                v504.Title.Text = " " .. DisplayName .. " ";
                v504.Title.TextScaled = true;
            else
                v504.Title.Text = DisplayName;
                v504.Title.TextScaled = false;
            end;

            if v504:FindFirstChild("Subtitle") then
                local Subtitle = u499.Subtitle;

                if Subtitle and type(Subtitle) == "function" then
                    Subtitle = Subtitle(ClientStatCache:Get());
                end;

                v504.Subtitle.Text = Subtitle or "";
            end;

            local Description = u499.Description;

            if type(Description) == "function" then
                Description = Description(ClientStatCache:Get());
            end;

            v504.Description.Text = Description;
            local Description2 = v504.Description;
            local v507 = not u499.UnscaledText and string.len(Description) > 65;
            Description2.TextScaled = v507;
            v504.Icon.Count.Text = u499.Count;
            local Cost = u499.Cost;

            if v505 then
                Cost = math.floor(Cost * (1 - Sale.Discount) + 0.5);
            end;

            v504.PriceTag.Text = Cost .. "";
        end;

        if u499.RowType == "ReindeerPuppy" then
            local v508, v509 = u499.Description(ClientStatCache:Get(), v501);
            v504.PackContainsBG.OtherItems1.Text = v508;
            v504.PackContainsBG.OtherItems2.Text = v508;

            if v509 then
                v504.Subtext.Text = "(" .. v509 .. ". Offer ends Feb 14.)";
            end;
        end;

        if v501 then
            if u499.ImmutableRow then
                v504.Subtext.Text = v501;
                v504.Shadeout.BackgroundTransparency = 0.6;
                v504.BuyButton.AutoButtonColor = false;
            else
                v504.Subtext.Text = v501;
                v504.Shadeout.BackgroundTransparency = 0.6;
                v504.BuyButton.AutoButtonColor = false;
            end;
        else
            if not u499.ImmutableRow then
                if v505 then
                    v504.Subtext.Text = Sale.Description;
                else
                    local Subtext = u499.Subtext;

                    if type(Subtext) == "function" then
                        Subtext = Subtext(ClientStatCache:Get());
                    end;

                    v504.Subtext.Text = Subtext;
                end;

                v504.Shadeout.BackgroundTransparency = 1;
            end;

            v504.BuyButton.AutoButtonColor = not p500;

            local function pressBuyButton() -- Line: 3734
                -- upvalues: pressBuy (ref), u499 (copy)
                pressBuy(u499);
            end;

            local UserInputService = game:GetService("UserInputService");

            if not p500 then
                if UserInputService.TouchEnabled then
                    v504.BuyButton.TouchTap:connect(pressBuyButton);
                else
                    v504.BuyButton.MouseButton1Click:connect(pressBuyButton);
                end;
            end;
        end;

        if not (u499.ImmutableRow or (v502 ~= "Default" or string.len(v504.Subtext.Text) < 49)) then
            v504.Subtext.TextScaled = true;
        end;

        if u499.ChancesEggType then
            local EggOddsText = require(game.ReplicatedStorage.EggOddsText);
            local Subtext = v504.Subtext;
            local DealText = EggOddsText.GetDealText(u499.Name);

            if DealText then
                if DealText.Description then
                    v504.Description.AutoLocalize = false;
                    v504.Description.Text = DealText.Description;
                    v504.Description.TextScaled = false;
                end;

                if DealText.Subtext and not v501 then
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
            TextButton.Activated:Connect(function() -- Line: 3854
                -- upvalues: u499 (copy)
                require(game.ReplicatedStorage.Gui.EggOddsPopup).Show(u499.ChancesEggType);
            end);
            TextButton.Parent = v504;
        end;

        return v504;
    end;

    local u510 = {};

    for _, v in pairs(RobuxDeals) do
        u510[v.Order] = v;
    end;

    u4.AddRow(function(p511) -- Line: 3876
        -- upvalues: createSections (ref), u4 (ref), u510 (copy), makeDealRow (copy)
        return createSections(u4, p511, u510, makeDealRow);
    end);
    u4.DoOnClose(function() -- Line: 3878
        -- upvalues: u42 (ref), u43 (ref)
        u42 = {};
        u43 = {};
    end);
    ClientStatCache:OnRefresh(function() -- Line: 3894
        -- upvalues: u3 (ref)
        u3.Update();
    end);

    if u6 then
        u4.Alert();
        u6 = false;
    end;

    return u4;
end;

function u3.Update() -- Line: 3923
    -- upvalues: u4 (ref), u6 (ref)
    if u4 and u6 then
        u4.Alert();
        u6 = false;
    end;

    if u4 and u4.IsOpen then
        u4.ConstructContent();
    end;
end;

function u3.Alert() -- Line: 3939
    -- upvalues: u4 (ref), u6 (ref)
    if u4 then
        u4.Alert();

        return;
    end;

    u6 = true;
end;

return u3;