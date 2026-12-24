-- Decompiled with Potassium's decompiler.

local CameraTools = require(game.ReplicatedStorage.CameraTools);
local TweenService = game:GetService("TweenService");
game:GetService("ControllerService");
local Events = require(game.ReplicatedStorage.Events);
local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local Color3_fromRGB_ret = Color3.fromRGB(247, 255, 249);
local Color3_fromRGB_ret2 = Color3.fromRGB(252, 34, 33);
local Color3_fromRGB_ret3 = Color3.fromRGB(20, 255, 20);
Color3.fromRGB(27, 119, 43);
Color3.fromRGB(37, 114, 53);
Color3.fromRGB(201, 39, 28);
Color3.fromRGB(110, 45, 39);
local CFrameValue = Instance.new("CFrameValue");
local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
local LocalPlayer = game:GetService("Players").LocalPlayer;
local ScreenGui = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui");
local Shop = ScreenGui:WaitForChild("Shop");
require(game.ReplicatedStorage.ScreenInfo).ResizeGui(Shop);
LocalPlayer:WaitForChild("PlayerScripts");
local ActivateButton = ScreenGui:WaitForChild("ActivateButton");
local IngredientIcons = Shop:WaitForChild("ItemIngredients"):WaitForChild("IngredientIcons");
local AbsoluteSize = IngredientIcons.AbsoluteSize;
local AbsoluteSize2 = IngredientIcons:WaitForChild("Icon1").AbsoluteSize;
local u1 = nil;
local u2 = false;
local u3 = nil;
local u4 = 1;
local u5 = 1;

for i = 2, 7 do
    local v6 = IngredientIcons.Icon1:Clone();
    v6.Name = "Icon" .. i;
    v6.Parent = IngredientIcons;
    local _ = i;
end;

local u7 = nil;
local Timer = Shop:WaitForChild("Scroller"):WaitForChild("Timer");
local Clock = Timer:WaitForChild("Clock");
local RestockLabel = Timer:WaitForChild("RestockLabel");
local u8 = 0;
local u9 = 0;
local u10 = 0;

local function setRestockTime(p11, p12) -- Line: 90
    -- upvalues: RestockLabel (copy), u8 (ref), u10 (ref), u9 (ref), Clock (copy), Timer (copy)
    if p12 and p12 ~= "Refreshes in:" then
        RestockLabel.Text = p12;
    end;

    if p11 and u8 ~= p11 then
        u8 = p11;
        local v13 = p11 - require(game.ReplicatedStorage.OsTime)();
        u10 = os.time() + v13;
        local u14 = u9 + 1;
        u9 = u14;
        local TimeString = require(game.ReplicatedStorage.TimeString);

        local function updateClock() -- Line: 113
            -- upvalues: u10 (ref), Clock (ref), TimeString (copy)
            local v15 = u10 - os.time();

            if v15 <= 0 then
                Clock.Text = "0 Seconds";

                return;
            end;

            Clock.Text = TimeString(v15 + 1);
        end;

        local v16 = u10 - os.time();

        if v16 <= 0 then
            Clock.Text = "0 Seconds";
        else
            Clock.Text = TimeString(v16 + 1);
        end;

        task.spawn(function() -- Line: 126
            -- upvalues: u9 (ref), u14 (copy), u10 (ref), Clock (ref), TimeString (copy)
            while task.wait(1) do
                if u9 ~= u14 then
                    return;
                end;

                local v17 = u10 - os.time();

                if v17 <= 0 then
                    Clock.Text = "0 Seconds";
                else
                    Clock.Text = TimeString(v17 + 1);
                end;
            end;
        end);
    end;

    Timer.Visible = p11 ~= nil;
end;

local u18 = false;
local u19 = {};
local u20 = {};

local function enableIngredientMouseover(u21, p22) -- Line: 154
    -- upvalues: u20 (copy), u19 (copy)
    u20[u21] = {
        Type = p22.Type,
        Amount = p22.Amount
    };

    if not u19[u21] then
        u19[u21] = require(game.ReplicatedStorage.Gui.MouseoverBox).Register(u21, function() -- Line: 165
            -- upvalues: u20 (ref), u21 (copy)
            return " " .. require(game.ReplicatedStorage.EggTypes).Get(u20[u21].Type).DisplayName .. " ";
        end);
    end;
end;

local function disableIngredientMouseover(p23) -- Line: 178
    -- upvalues: u19 (copy)
    local v24 = u19[p23];

    if not v24 then
        return;
    end;

    for _, v in ipairs(v24) do
        v:disconnect();
    end;

    u19[p23] = nil;
end;

Shop.Visible = false;
local LeftButton = Shop.Scroller.LeftButton;
local RightButton = Shop.Scroller.RightButton;
local Position = LeftButton.ImageLabel.Position;
local Position2 = RightButton.ImageLabel.Position;

local function rightButtonPress(p25) -- Line: 222
    -- upvalues: u5 (ref), RightButton (copy), Position2 (copy)
    u5 = u5 + 1;
    RightButton.ImageLabel.Position = Position2 + UDim2.new(0.25, 0, 0, 0);
    RightButton.ImageLabel:TweenPosition(Position2, "Out", "Quad", 0.2, true);
end;

LeftButton.MouseButton1Click:Connect(function(p26) -- Line: 213, Name: leftButtonPress
    -- upvalues: u5 (ref), LeftButton (copy), Position (copy)
    u5 = u5 - 1;
    LeftButton.ImageLabel.Position = Position + UDim2.new(-0.25, 0, 0, 0);
    LeftButton.ImageLabel:TweenPosition(Position, "Out", "Quad", 0.2, true);
end);
RightButton.MouseButton1Click:Connect(rightButtonPress);
local u27 = false;

local function itemCFrame(p28) -- Line: 243
    return CFrame.new(p28.View.WorldPosition, p28.Position);
end;

local u29 = {
    Treat = true,
    RoyalJelly = true
};
local AmountBar = Shop.Scroller:WaitForChild("AmountBar");
local u30 = nil;
local u31 = nil;
local u32 = nil;
local u33 = {
    Item = nil,
    Time = 0,
    Value = 1
};

local function itemAllowsCustomAmount(p34) -- Line: 272
    -- upvalues: u29 (copy)
    if not p34:FindFirstChild("ItemAmount") then
        return false;
    end;

    if p34.ItemCategory.Value == "Eggs" then
        return u29[p34.ItemType.Value] == true;
    end;

    return false;
end;

local function getMaxPurchaseAmount(p35) -- Line: 279
    -- upvalues: u33 (copy), ClientStatCache (copy), ItemPackages (copy)
    local os_clock_ret = os.clock();

    if u33.Item == p35 and os_clock_ret - u33.Time < 0.25 then
        return u33.Value;
    end;

    local u36 = ClientStatCache:Get();
    local u37 = {
        Category = p35.ItemCategory.Value,
        Type = p35.ItemType.Value
    };

    local function canBuy(p38) -- Line: 293
        -- upvalues: u37 (copy), ItemPackages (ref), u36 (copy)
        u37.Amount = p38;

        if not ItemPackages.CanPurchase(u37, u36) then
            return false;
        end;

        local Cost = ItemPackages.GetCost(u37, u36);

        if not Cost then
            return false;
        end;

        if not Cost[1] then
            return ItemPackages.PlayerHas(Cost, u36) == true;
        end;

        for _, v in ipairs(Cost) do
            if not ItemPackages.PlayerHas(v, u36) then
                return false;
            end;
        end;

        return true;
    end;

    local v39 = 1;

    if u36 and canBuy(1) then
        local v40 = 2;

        while v40 <= 999999999999999 and canBuy(v40) do
            v39 = v40;
            v40 = v40 * 2;
        end;

        if v40 > 999999999999999 then
            v40 = 1000000000000000;
        end;

        while v40 - v39 > 1 do
            local math_floor_ret = math.floor((v39 + v40) / 2);

            if canBuy(math_floor_ret) then
                v39 = math_floor_ret;
                math_floor_ret = v40;
            end;

            v40 = math_floor_ret;
        end;
    end;

    u33.Item = p35;
    u33.Time = os_clock_ret;
    u33.Value = v39;

    return v39;
end;

local u41 = true;
u30 = require(game.ReplicatedStorage.Gui.NumberSelector).Make(AmountBar:WaitForChild("AmountBox"), nil, nil, 1, 1, function() -- Line: 350
    -- upvalues: u31 (ref), getMaxPurchaseAmount (copy), u32 (ref), u30 (ref)
    if not u31 then
        return 1;
    end;

    local v42 = getMaxPurchaseAmount(u31);

    if u32 == nil and not (u30 and u30.Typing) then
        return math.max(v42, u31.ItemAmount.Value);
    end;

    return v42;
end, function(p43) -- Line: 360
    -- upvalues: u41 (ref), u32 (ref)
    if u41 then
        return;
    end;

    u32 = p43;
end);
u41 = false;

local function showAmountOfItem(p44) -- Line: 369
    -- upvalues: u31 (ref), u32 (ref), u33 (copy), u29 (copy), u41 (ref), u30 (ref), AmountBar (copy)
    u31 = p44;
    u32 = nil;
    u33.Item = nil;
    local v45;

    if p44 == nil or (not p44:FindFirstChild("ItemAmount") or p44.ItemCategory.Value ~= "Eggs") then
        v45 = false;
    else
        v45 = u29[p44.ItemType.Value] == true;
    end;

    u41 = true;
    u30:StopHold();

    if v45 then
        u30:SetValue(p44.ItemAmount.Value);
    end;

    u41 = false;
    AmountBar.Visible = v45;
end;

local function itemToPack(p46) -- Line: 391
    -- upvalues: u32 (ref), u31 (ref), u29 (copy)
    local v47 = {
        Category = p46.ItemCategory.Value,
        Type = p46.ItemType.Value
    };
    local ItemAmount = p46:FindFirstChild("ItemAmount");

    if ItemAmount ~= nil then
        v47.Amount = ItemAmount.Value;
    end;

    if u32 and p46 == u31 then
        local v48;

        if p46:FindFirstChild("ItemAmount") and p46.ItemCategory.Value == "Eggs" then
            v48 = u29[p46.ItemType.Value] == true;
        else
            v48 = false;
        end;

        if v48 then
            v47.Amount = u32;
        end;
    end;

    return v47;
end;

local function updateMenuToItem(p49) -- Line: 406
    -- upvalues: Shop (copy), u31 (ref), u32 (ref), u33 (copy), u29 (copy), u41 (ref), u30 (ref), AmountBar (copy), itemToPack (copy), ItemPackages (copy), ClientStatCache (copy), AbsoluteSize (copy), AbsoluteSize2 (copy), u19 (copy), enableIngredientMouseover (copy), u18 (ref), u27 (ref), setRestockTime (copy), Color3_fromRGB_ret2 (copy), ScreenGui (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy)
    local ItemInfo = Shop.ItemInfo;

    if p49 == u31 then
        if AmountBar.Visible then
            u30:Refresh();
        end;
    else
        u31 = p49;
        u32 = nil;
        u33.Item = nil;
        local v50;

        if p49 == nil or (not p49:FindFirstChild("ItemAmount") or p49.ItemCategory.Value ~= "Eggs") then
            v50 = false;
        else
            v50 = u29[p49.ItemType.Value] == true;
        end;

        u41 = true;
        u30:StopHold();

        if v50 then
            u30:SetValue(p49.ItemAmount.Value);
        end;

        u41 = false;
        AmountBar.Visible = v50;
    end;

    local v51 = itemToPack(p49);
    local v52 = ItemPackages.Title(v51);
    local v53 = ClientStatCache:Get();
    local v54, v55 = ItemPackages.CanPurchase(v51, v53);
    v51.Promo = true;
    local v56 = ItemPackages.Description(v51);
    v51.Promo = nil;
    local v57 = ItemPackages.PurchaseRequirements(v51);
    local v58;

    if v57 then
        local StatReqs = require(game.ReplicatedStorage.StatReqs);
        v58 = StatReqs.Check(v53, v57);
        local v59 = StatReqs.Desc(v57) .. " to Unlock";
        local v60 = StatReqs.ProgressDescription(v53, v57);

        if v60 then
            v59 = v59 .. " " .. v60;
        end;

        Shop.Requirements.Text = v59;
    else
        v58 = true;
    end;

    Shop.Requirements.Visible = not v58;
    local Cost = ItemPackages.GetCost(v51, v53);
    local ItemIngredients = Shop.ItemIngredients;
    local BuyButton = Shop.Scroller.BuyButton;
    local GuiService = game:GetService("GuiService");
    local v61;

    if require(game.ReplicatedStorage.TestingConsts).GAMEPAD or GuiService:IsTenFootInterface() then
        v61 = BuyButton.GamepadTextLbl;
    else
        v61 = BuyButton;
    end;

    local v62;

    if Cost then
        if Cost[1] then
            local v63 = {};
            local v64 = nil;

            for _, v in ipairs(Cost) do
                if v.Category == "Honey" then
                    v64 = v;
                else
                    table.insert(v63, v);
                end;
            end;

            v62 = not v64 and "Craftable Item" or ItemPackages.NumericDescription(v64);
            ItemIngredients.Visible = true;
            local IngredientIcons2 = ItemIngredients.IngredientIcons;
            local v65 = #v63;

            if v65 > 0 then
                local v66 = AbsoluteSize.X * (0.08 - (v65 - 1) * 0.008571428571428572);
                local v67 = v65 * (AbsoluteSize2.X + v66);
                local v68 = AbsoluteSize2.Y + v66;

                if AbsoluteSize.X < v67 then
                    local v69 = AbsoluteSize.X / v67;
                    v67 = v67 * v69;
                    v68 = v68 * v69;
                    v66 = v66 * v69;
                end;

                local v70 = v67 / IngredientIcons2.AbsoluteSize.X;
                local v71 = v68 / IngredientIcons2.AbsoluteSize.Y;
                local _ = v66 / IngredientIcons2.AbsoluteSize.X;
                local UDim2_new_ret = UDim2.new(v70 / v65, 0, v71, 0);
                local v72 = 0.5 - v70 / 2;
                local Scale = UDim2_new_ret.X.Scale;
                local v73 = 0.5 - v71 / 2;

                for i = 1, v65 do
                    local v74 = IngredientIcons2:FindFirstChild("Icon" .. i);
                    v74.Size = UDim2_new_ret;
                    v74.Position = UDim2.new(v72, 0, v73, 0);
                    v72 = v72 + Scale;
                    local _ = i;
                end;
            end;

            for i = 1, 7 do
                local v75 = IngredientIcons2:FindFirstChild("Icon" .. i);
                local v76;

                if v65 < i then
                    local v77 = u19[v75];

                    if v77 then
                        v76 = i;

                        for _, v in ipairs(v77) do
                            v:disconnect();
                        end;

                        u19[v75] = nil;
                    else
                        v76 = i;
                    end;

                    v75.Visible = false;
                else
                    v75.Visible = true;
                    local v78 = v63[i];
                    v75.Image = ItemPackages.Icon(v78, v53);
                    v75.AmountLabel.Text = "x" .. v78.Amount;
                    enableIngredientMouseover(v75, v78);

                    if ItemPackages.PlayerHas(v78, v53) then
                        v75.AmountLabel.TextColor3 = Color3.fromRGB(255, 255, 255);
                        v76 = i;
                    else
                        v75.AmountLabel.TextColor3 = Color3.fromRGB(255, 10, 10);
                        v76 = i;
                    end;
                end;
            end;
        else
            ItemIngredients.Visible = false;
            v62 = ItemPackages.NumericDescription(Cost) or "error";

            if Cost.Discount then
                v62 = v62 .. " (" .. math.floor(Cost.Discount * 100 + 0.5) .. "% Off)";
            end;
        end;
    else
        ItemIngredients.Visible = false;
        v61.Text = "Not For Sale";
        v54 = false;
        v62 = "Not For Sale";
    end;

    if u18 and not ItemIngredients.Visible then
        local IngredientIcons2 = ItemIngredients.IngredientIcons;

        for i = 1, 7 do
            local v79 = IngredientIcons2:FindFirstChild("Icon" .. i);
            local v80 = u19[v79];
            local v81;

            if v80 then
                v81 = i;

                for _, v in ipairs(v80) do
                    v:disconnect();
                end;

                u19[v79] = nil;
            else
                v81 = i;
            end;
        end;
    end;

    u18 = ItemIngredients.Visible;
    local v82;

    if p49:FindFirstChild("HideCost") then
        ItemIngredients.Visible = false;
        v62 = "???";
        v82 = true;
    else
        v82 = false;
    end;

    ItemInfo.ItemName.Text = v52;
    ItemInfo.ItemName.TextScaled = string.len(v52) > 12;
    ItemInfo.ItemCost.Text = v62;
    ItemInfo.ItemDescription.Text = v56;
    ItemInfo.ItemDescription.TextScaled = false;
    ItemInfo.ItemDescription.TextScaled = not ItemInfo.ItemDescription.TextFits;
    local v83 = ItemPackages.CanGive(v51, v53);
    BuyButton.Transparency = 0;
    v61.TextScaled = false;
    equippable = false;
    u27 = false;
    local v84, v85 = ItemPackages.PurchaseExpiration(v51, v53);
    setRestockTime(v84, v85);

    if not v83 then
        local v86 = ItemPackages.Equippable(v51);

        if Cost and Cost.Discount then
            ItemInfo.ItemCost.TextColor3 = Color3_fromRGB_ret3;
        else
            ItemInfo.ItemCost.TextColor3 = Color3_fromRGB_ret;
        end;

        u27 = false;

        if not v86 then
            BuyButton.BackgroundColor3 = ScreenGui:FindFirstChild("BoxColorRed").Value;
            BuyButton.BorderColor3 = ScreenGui:FindFirstChild("BorderColorRed").Value;
            v61.Text = "Purchased";
            equippable = false;

            return;
        end;

        BuyButton.BackgroundColor3 = ScreenGui:FindFirstChild("BoxColorGreen").Value;
        BuyButton.BorderColor3 = ScreenGui:FindFirstChild("BorderColorGreen").Value;

        if not ItemPackages.PlayerHasEquipped(v51, v53) then
            v61.Text = "Equip";
            equippable = true;

            return;
        end;

        BuyButton.Transparency = 0.5;
        v61.Text = "Equipped";
        equippable = false;

        return;
    end;

    if not v58 then
        ItemInfo.ItemCost.TextColor3 = Color3_fromRGB_ret2;
        v61.Text = "Locked";
        BuyButton.BackgroundColor3 = ScreenGui:FindFirstChild("BoxColorRed").Value;
        BuyButton.BorderColor3 = ScreenGui:FindFirstChild("BorderColorRed").Value;
        u27 = false;

        return;
    end;

    if not v54 then
        ItemInfo.ItemCost.TextColor3 = Color3_fromRGB_ret;
        v61.Text = v55 or "Not For Sale";
        BuyButton.BackgroundColor3 = ScreenGui:FindFirstChild("BoxColorRed").Value;
        BuyButton.BorderColor3 = ScreenGui:FindFirstChild("BorderColorRed").Value;
        u27 = false;

        return;
    end;

    local v87 = Cost ~= nil;
    local v88 = true;

    if v87 then
        if Cost[1] then
            v87 = true;

            for _, v in ipairs(Cost) do
                if not ItemPackages.PlayerHas(v, v53) then
                    if v.Category == "Honey" then
                        v88 = false;
                    end;

                    v87 = false;
                    break;
                end;
            end;
        else
            v87 = ItemPackages.PlayerHas(Cost, v53);

            if Cost.Category == "Honey" then
                v88 = v87;
            end;
        end;
    end;

    if v87 then
        if v82 then
            local v89;

            if v88 then
                v89 = Color3_fromRGB_ret;
            else
                v89 = Color3_fromRGB_ret2;
            end;

            ItemInfo.ItemCost.TextColor3 = v89;
        elseif v88 then
            if Cost.Discount then
                ItemInfo.ItemCost.TextColor3 = Color3_fromRGB_ret3;
            else
                ItemInfo.ItemCost.TextColor3 = Color3_fromRGB_ret;
            end;
        else
            ItemInfo.ItemCost.TextColor3 = Color3_fromRGB_ret2;
        end;

        if Cost[1] then
            v61.Text = "Craft Item";
        else
            v61.Text = "Buy for " .. v62;
        end;

        v61.TextScaled = v61.Text:len() >= 18;
        BuyButton.BackgroundColor3 = ScreenGui:FindFirstChild("BoxColorGreen").Value;
        BuyButton.BorderColor3 = ScreenGui:FindFirstChild("BorderColorGreen").Value;
        u27 = true;

        return;
    end;

    local v90;

    if v88 then
        v90 = Color3_fromRGB_ret;
    else
        v90 = Color3_fromRGB_ret2;
    end;

    ItemInfo.ItemCost.TextColor3 = v90;
    v61.Text = "Can\'t afford";
    BuyButton.BackgroundColor3 = ScreenGui:FindFirstChild("BoxColorRed").Value;
    BuyButton.BorderColor3 = ScreenGui:FindFirstChild("BorderColorRed").Value;
    u27 = false;
end;

local u91 = false;
local u92 = false;

local function buyButtonPress(p93) -- Line: 845
    -- upvalues: u92 (ref), u91 (ref), u30 (ref), u1 (ref), u3 (ref), u4 (ref), itemToPack (copy), u27 (ref), Events (copy), ItemPackages (copy), ClientStatCache (copy), Shop (copy), u33 (copy), updateMenuToItem (copy)
    if u92 or u91 then
        return;
    end;

    u30:StopHold();

    if u1 == nil or u3 == nil then
        u91 = true;
        task.wait(0.08);
        u91 = false;

        return;
    end;

    local _ = game.Players.LocalPlayer;
    local v94 = u3[u4];

    if v94 == nil then
        u91 = true;
        task.wait(0.25);
        u91 = false;

        return;
    end;

    local v95 = itemToPack(v94);

    if not u27 then
        if equippable and Events.ClientCall("ItemPackageEvent", "Equip", v95) then
            v95.Mute = false;
            ItemPackages.Equip(v95, ClientStatCache:Get());
        end;

        u91 = true;
        task.wait(0.25);
        u91 = false;

        return;
    end;

    Shop.Scroller.BuyButton.Transparency = 0.5;
    u92 = true;
    local v96 = Events.ClientCall("ItemPackageEvent", "Purchase", v95);
    u92 = false;

    if v96 then
        ClientStatCache:Update();
        u33.Item = nil;
        script.ChaChing:Play();
        updateMenuToItem(v94);
    else
        Shop.Scroller.BuyButton.Transparency = 0;
    end;

    u91 = true;
    task.wait(0.25);
    u91 = false;
end;

Shop.Scroller.BuyButton.MouseButton1Click:Connect(buyButtonPress);

script:WaitForChild("Init").OnInvoke = function(p97, p98) -- Line: 946, Name: OnInvoke
    -- upvalues: LocalPlayer (ref), u1 (ref), Shop (copy), u2 (ref), u3 (ref), CFrameValue (copy), CameraTools (copy), u4 (ref), u5 (ref), u31 (ref), updateMenuToItem (copy), ActivateButton (copy), ScreenGui (copy), LeftButton (copy), Position (copy), RightButton (copy), Position2 (copy), buyButtonPress (copy), u7 (ref)
    LocalPlayer = p97;
    u1 = script.ActiveShop.Value;

    if u1 == nil then
        return "Default";
    end;

    Shop.Visible = true;
    u2 = false;
    local Children = u1.Items:GetChildren();
    local v99 = #Children;
    u3 = {};

    for i = 1, v99 do
        local v100 = i;

        for _, v in ipairs(Children) do
            if v:WaitForChild("Order").Value == v100 then
                table.insert(u3, v);
                break;
            end;
        end;
    end;

    local v101 = v99 > 1;
    Shop.Scroller.LeftButton.Visible = v101;
    Shop.Scroller.RightButton.Visible = v101;
    local v102 = u3[1];
    CFrameValue.Value = CFrame.new(v102.View.WorldPosition, v102.Position);
    CameraTools.CameraType = "Scriptable";
    u4 = 1;
    u5 = 1;
    u31 = nil;
    updateMenuToItem(u3[1]);
    ActivateButton.TextBox.Text = "Leave Shop";
    ActivateButton.BackgroundColor3 = ScreenGui:FindFirstChild("BoxColorRed").Value;
    ActivateButton.BorderColor3 = ScreenGui:FindFirstChild("BorderColorRed").Value;
    require(game.ReplicatedStorage.LocalCameraTools).DisablePlayerMovement();
    local Active = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();

    if Active then
        Active:Hide();
    end;

    local UserInputService = game:GetService("UserInputService");
    local GuiService = game:GetService("GuiService");

    if require(game.ReplicatedStorage.TestingConsts).GAMEPAD or GuiService:IsTenFootInterface() then
        Shop.Scroller.BuyButton.GamepadIcon.Image = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonA);
        Shop.Scroller.BuyButton.GamepadIcon.Visible = true;
        Shop.Scroller.BuyButton.GamepadTextLbl.Visible = true;
        Shop.Scroller.DPadLeftIcon.Visible = false;
        Shop.Scroller.DPadRightIcon.Visible = false;
    else
        Shop.Scroller.BuyButton.GamepadIcon.Visible = false;
        Shop.Scroller.BuyButton.GamepadTextLbl.Visible = false;
        Shop.Scroller.DPadLeftIcon.Visible = false;
        Shop.Scroller.DPadRightIcon.Visible = false;
    end;

    if UserInputService.GamepadEnabled then
        local ContextActionService = game:GetService("ContextActionService");
        ContextActionService:BindAction("ShopGamepadLeftButton", function(p103, p104, p105) -- Line: 1034
            -- upvalues: Shop (ref), u5 (ref), LeftButton (ref), Position (ref)
            if not Shop.Visible then
                return Enum.ContextActionResult.Pass;
            end;

            if p104 == Enum.UserInputState.Begin then
                u5 = u5 - 1;
                LeftButton.ImageLabel.Position = Position + UDim2.new(-0.25, 0, 0, 0);
                LeftButton.ImageLabel:TweenPosition(Position, "Out", "Quad", 0.2, true);
            end;
        end, false, Enum.KeyCode.DPadLeft);
        ContextActionService:BindAction("ShopGamepadRightButton", function(p106, p107, p108) -- Line: 1046
            -- upvalues: Shop (ref), u5 (ref), RightButton (ref), Position2 (ref)
            if not Shop.Visible then
                return Enum.ContextActionResult.Pass;
            end;

            if p107 == Enum.UserInputState.Begin then
                u5 = u5 + 1;
                RightButton.ImageLabel.Position = Position2 + UDim2.new(0.25, 0, 0, 0);
                RightButton.ImageLabel:TweenPosition(Position2, "Out", "Quad", 0.2, true);
            end;
        end, false, Enum.KeyCode.DPadRight);
        ContextActionService:BindAction("ShopGamepadBuyButton", function(p109, p110, p111) -- Line: 1057
            -- upvalues: Shop (ref), buyButtonPress (ref)
            if not Shop.Visible then
                return Enum.ContextActionResult.Pass;
            end;

            if p110 == Enum.UserInputState.Begin then
                buyButtonPress(p111);
            end;
        end, false, Enum.KeyCode.ButtonA);
        ContextActionService:BindAction("ShopGamepadExitButton", function(p112, p113, p114) -- Line: 1068
            -- upvalues: Shop (ref), u2 (ref)
            if not Shop.Visible then
                return Enum.ContextActionResult.Pass;
            end;

            if p113 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            u2 = true;
        end, false, Enum.KeyCode.ButtonB);
        local os_clock_ret = os.clock();
        local u115 = 0;
        local u116 = 0;
        u7 = UserInputService.InputChanged:Connect(function(p117, p118) -- Line: 1095
            -- upvalues: os_clock_ret (copy), u115 (ref), u116 (ref), u5 (ref), LeftButton (ref), Position (ref), RightButton (ref), Position2 (ref)
            if p117.UserInputType ~= Enum.UserInputType.Gamepad1 then
                return;
            end;

            if p117.KeyCode ~= Enum.KeyCode.Thumbstick1 then
                return;
            end;

            local GuiService2 = game:GetService("GuiService");

            if GuiService2.GuiNavigationEnabled and GuiService2.SelectedObject ~= nil then
                return;
            end;

            if game.GamepadService.GamepadCursorEnabled then
                return;
            end;

            local os_clock_ret2 = os.clock();

            if os_clock_ret2 - os_clock_ret < 0.25 then
                return;
            end;

            if os_clock_ret2 - u115 < 0.01 then
                return;
            end;

            u115 = os_clock_ret2;
            local X = p117.Position.X;

            if math.abs(X) < 0.5 then
                u116 = 0;

                return;
            end;

            local math_sign_ret = math.sign(X);

            if math_sign_ret == u116 then
                return;
            end;

            u116 = math_sign_ret;

            if math_sign_ret < 0 then
                u5 = u5 - 1;
                LeftButton.ImageLabel.Position = Position + UDim2.new(-0.25, 0, 0, 0);
                LeftButton.ImageLabel:TweenPosition(Position, "Out", "Quad", 0.2, true);

                return;
            end;

            u5 = u5 + 1;
            RightButton.ImageLabel.Position = Position2 + UDim2.new(0.25, 0, 0, 0);
            RightButton.ImageLabel:TweenPosition(Position2, "Out", "Quad", 0.2, true);
        end);
    end;
end;

local u119 = nil;

script:WaitForChild("Update").OnInvoke = function(p120, p121) -- Line: 1152, Name: OnInvoke
    -- upvalues: u2 (ref), u3 (ref), LocalPlayer (ref), u5 (ref), u4 (ref), u119 (ref), TweenService (copy), CFrameValue (copy), TweenInfo_new_ret (copy), updateMenuToItem (copy), CameraTools (copy)
    if u2 or not u3 then
        script.ActiveShop.Value = nil;

        return "Default";
    end;

    local Value = script.ActiveShop.Value;

    if Value == nil then
        return "Default";
    end;

    if require(game.ReplicatedStorage.Activatables).GetTarget() ~= Value then
        script.ActiveShop.Value = nil;

        return "Default";
    end;

    LocalPlayer = p120;

    if u3 then
        u5 = math.floor((u5 - 1) % #u3) + 1;

        if u5 ~= u4 then
            u4 = u5;
            local v122 = u3[u4];
            u119 = TweenService:Create(CFrameValue, TweenInfo_new_ret, {
                Value = CFrame.new(v122.View.WorldPosition, v122.Position)
            });
            u119:Play();
        end;

        updateMenuToItem(u3[u4]);
    end;

    CameraTools.CFrame = CFrameValue.Value;
end;

function script.Close.OnInvoke(p123, p124) -- Line: 1207
    -- upvalues: Shop (copy), u30 (ref), u119 (ref), u7 (ref)
    Shop.Visible = false;
    u30:StopHold();
    local Character = p123.Character;
    local v125 = Character ~= nil and Character:FindFirstChild("Humanoid");

    if v125 then
        v125:ChangeState(Enum.HumanoidStateType.PlatformStanding);
    end;

    require(game.ReplicatedStorage.LocalCameraTools).EnablePlayerMovement();

    if u119 ~= nil then
        u119:Cancel();
        u119 = nil;
    end;

    if u7 then
        u7:Disconnect();
        u7 = nil;
    end;

    local Active = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();

    if Active then
        Active:Reveal();
    end;

    if game:GetService("UserInputService").GamepadEnabled then
        local ContextActionService = game:GetService("ContextActionService");
        ContextActionService:UnbindAction("ShopGamepadRightButton");
        ContextActionService:UnbindAction("ShopGamepadLeftButton");
        ContextActionService:UnbindAction("ShopGamepadBuyButton");
        ContextActionService:UnbindAction("ShopGamepadExitButton");
    end;
end;