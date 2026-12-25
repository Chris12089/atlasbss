-- Decompiled with Potassium's decompiler.

local u1 = {};
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local Amulets = require(game.ReplicatedStorage.Amulets);
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = 0;
local u6 = nil;
local u7 = 0;
local u8 = 1;
local u9 = nil;

local function px(p10) -- Line: 78
    -- upvalues: u8 (ref)
    return math.floor(p10 * u8 + 0.5);
end;

local function makePiece(p11, p12, p13, p14, p15, p16) -- Line: 81
    local Frame = Instance.new("Frame");
    Frame.Name = p12;
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = p13;
    Frame.Position = p14;
    Frame.Size = p15;

    if p16 then
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, p16);
        UICorner.Parent = Frame;
    end;

    Frame.Parent = p11;

    return Frame;
end;

local function makeRoundBottomPiece(p17, p18, p19, p20, p21, p22) -- Line: 99
    -- upvalues: makePiece (copy)
    local v23 = makePiece(p17, p18, p19, p20, p21, p22);
    makePiece(v23, "SquareTop", p19, UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 0.5, 0));

    return v23;
end;

local function shapeBox() -- Line: 108
    -- upvalues: u2 (ref), u8 (ref), makeRoundBottomPiece (copy), makePiece (copy)
    local Children = u2:GetChildren();
    local AmuletFrame = u2.AmuletFrame;
    local BorderSizePixel = u2.BorderSizePixel;
    local BorderColor3 = u2.BorderColor3;
    local math_floor_ret = math.floor(10 * u8 + 0.5);
    makeRoundBottomPiece(u2, "ShapeBorder", BorderColor3, UDim2.new(0, -BorderSizePixel, 0, -BorderSizePixel), UDim2.new(1, BorderSizePixel * 2, 1, BorderSizePixel * 2), math_floor_ret + BorderSizePixel);
    makeRoundBottomPiece(u2, "ShapeFill", u2.BackgroundColor3, UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 1, 0), math_floor_ret);
    makeRoundBottomPiece(u2, "ShapeAmulet", AmuletFrame.BackgroundColor3, AmuletFrame.Position, AmuletFrame.Size, math_floor_ret);
    makePiece(u2, "ShapeAmuletLine", AmuletFrame.BorderColor3, UDim2.new(0, 0, AmuletFrame.Position.Y.Scale, -BorderSizePixel), UDim2.new(1, 0, 0, BorderSizePixel));
    u2.BackgroundTransparency = 1;
    u2.BorderSizePixel = 0;
    AmuletFrame.BackgroundTransparency = 1;
    AmuletFrame.BorderSizePixel = 0;

    for _, v in ipairs(Children) do
        local v24 = v:Clone();
        v:Destroy();
        v24.Parent = u2;
    end;

    for _, v in ipairs({ u2.NoButton, u2.YesButton }) do
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, (math.floor(8 * u8 + 0.5)));
        UICorner.Parent = v;
    end;
end;

local function fitGrid(p25, p26, p27, p28, p29, p30) -- Line: 156
    local v31 = 0;
    local v32 = 1;

    for i = 1, 4 do
        local v33 = p26 / math.ceil(p25 / i) / p28;
        local math_min_ret = math.min(p30, v33, p27 / i / p29);
        local v34;

        if v31 + 0.001 < math_min_ret then
            v32 = i;
            v34 = v32;
            v31 = math_min_ret;
            local v35 = v32;
            v32 = v34;
            v35 = v34;
            v34 = v32;
        else
            v34 = i;
        end;
    end;

    return v32, math.ceil(p25 / v32), v31;
end;

local function layoutItems(p36, p37) -- Line: 173
    -- upvalues: u4 (ref), u2 (ref), u8 (ref), fitGrid (copy)
    local Offset = u4.X.Offset;
    local u38 = u4.Y.Offset * u2.ItemFrame.Size.Y.Scale;
    local u39 = Offset / 4;
    local math_floor_ret = math.floor(4 * u8 + 0.5);
    local math_floor_ret2 = math.floor(4 * u8 + 0.5);
    local v40 = Offset - math_floor_ret * 2;
    local u41 = u38 - math_floor_ret * 2;
    local u42 = {};

    local function placeInCell(p43, p44, p45, p46, p47, p48) -- Line: 188
        -- upvalues: math_floor_ret2 (copy), u42 (copy)
        local math_max_ret = math.max(0.1, (p46 - math_floor_ret2) / p46);
        local v49 = p46 * math_max_ret;
        local v50 = p47 * math_max_ret;
        table.insert(u42, {
            Reward = p43,
            X = p44 + (p46 - v49) / 2,
            Y = p45 + (p47 - v50) / 2,
            W = v49,
            H = v50,
            IsAmulet = p48
        });
    end;

    local function placeGrid(p51, p52, p53, p54, p55, p56, p57) -- Line: 196
        -- upvalues: u39 (copy), u38 (copy), math_floor_ret (copy), u41 (copy), placeInCell (copy)
        local v58 = u39 * p57;
        local v59 = u38 * p57;
        local v60 = math_floor_ret + (u41 - p55 * v59) / 2;

        for i, v in ipairs(p51) do
            local math_floor_ret3 = math.floor((i - 1) / p56);
            local math_min_ret = math.min(p56, #p51 - math_floor_ret3 * p56);
            local v61;

            if p54 == "Center" then
                v61 = p52 + (p53 - math_min_ret * v58) / 2;
            elseif p54 == "Right" then
                v61 = p52 + p53 - math_min_ret * v58;
            else
                v61 = p52;
            end;

            placeInCell(v, v61 + (i - 1) % p56 * v58, v60 + math_floor_ret3 * v59, v58, v59);
        end;
    end;

    if not p37 then
        local v62, v63, v64 = fitGrid(#p36, v40, u41, u39, u38, 1);
        placeGrid(p36, math_floor_ret, v40, "Center", v62, v63, v64);

        return u42;
    end;

    local v65 = u39 * (u41 / u38);
    table.insert(u42, {
        IsAmulet = true,
        Reward = p37,
        X = (Offset - v65) / 2,
        Y = math_floor_ret,
        W = v65,
        H = u41
    });
    local v66 = {};
    local v67 = {};
    local v68 = {};

    for _, v in ipairs(p36) do
        if v ~= p37 then
            table.insert(v66, v);
        end;
    end;

    local math_ceil_ret = math.ceil(#v66 / 2);

    for i, v in ipairs(v66) do
        local v69;

        if i <= math_ceil_ret then
            v69 = v67;
        else
            v69 = v68;
        end;

        table.insert(v69, v);
    end;

    if #v67 > 0 then
        local v70 = (v40 - v65) / 2;
        local v71, v72, v73 = fitGrid(#v67, v70, u41, u39, u38, 0.7);
        placeGrid(v67, math_floor_ret, v70, "Right", v71, v72, v73);

        if #v68 > 0 then
            placeGrid(v68, math_floor_ret + v70 + v65, v70, "Left", math.ceil(#v68 / v72), v72, v73);
        end;
    end;

    return u42;
end;

local function rewardKey(p74) -- Line: 262
    if p74.Category == "Amulet" then
        return nil;
    end;

    if p74.Amount ~= nil and type(p74.Amount) ~= "number" then
        return nil;
    end;

    if type(p74.Category) ~= "string" then
        return nil;
    end;

    local Type = p74.Type;

    if Type == nil then
        Type = p74.TypeID;
    end;

    if Type == nil then
        if p74.Category ~= "Honey" then
            return nil;
        end;
    elseif type(Type) ~= "string" and type(Type) ~= "number" then
        return nil;
    end;

    return p74.Category .. "|" .. type(Type) .. ":" .. tostring(Type);
end;

local function consolidateRewards(p75) -- Line: 282
    -- upvalues: rewardKey (copy)
    local v76 = {};
    local v77 = {};

    for _, v in ipairs(p75) do
        local v78 = rewardKey(v);
        local v79;

        if v78 then
            v79 = v76[v78];
        else
            v79 = v78;
        end;

        if v79 then
            v79.Amount = (v79.Amount or 1) + (v.Amount or 1);
        else
            local v80;

            if v78 then
                v80 = table.clone(v);
                v76[v78] = v80;
            else
                v80 = v;
            end;

            table.insert(v77, v80);
        end;
    end;

    return v77;
end;

local function amountText(p81) -- Line: 309
    if type(p81) == "number" and p81 >= 1000000 then
        return require(game.ReplicatedStorage.Utils.MoneyLib).NumToString(p81);
    end;

    return require(game.ReplicatedStorage.NumberCommas)(p81);
end;

local function animateAmuletIcon(p82, p83) -- Line: 323
    local TweenService = game:GetService("TweenService");
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "Glimmer";
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.BorderSizePixel = 0;
    CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5);
    CanvasGroup.Position = UDim2.new(0.5, 0, 0.5, 0);
    CanvasGroup.Size = UDim2.new(0.9, 0, 0.9, 0);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.5, 0);
    UICorner.Parent = CanvasGroup;
    local Frame = Instance.new("Frame");
    Frame.Name = "Stripe";
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame.Size = UDim2.new(1, 0, 1, 0);
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 20;
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.38, 1),
        NumberSequenceKeypoint.new(0.5, 0.35),
        NumberSequenceKeypoint.new(0.62, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
    UIGradient.Offset = Vector2.new(-1, 0);
    UIGradient.Parent = Frame;
    Frame.Parent = CanvasGroup;
    CanvasGroup.Parent = p82;
    local v84 = 0.5;

    while p83() do
        task.wait(v84);
        v84 = 3.5;

        if not p83() then
            break;
        end;

        UIGradient.Offset = Vector2.new(-1, 0);
        local v85 = TweenService:Create(UIGradient, TweenInfo.new(0.45, Enum.EasingStyle.Linear), {
            Offset = Vector2.new(1, 0)
        });
        v85:Play();
        v85.Completed:Wait();
    end;
end;

function u1.Init(p86) -- Line: 375
    -- upvalues: u2 (ref), u4 (ref), u3 (ref), u8 (ref), u9 (ref), shapeBox (copy), u7 (ref), u1 (copy), u6 (ref), Amulets (copy)
    u2 = p86:WaitForChild("RewardsPopUp");
    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    ScreenInfo.ResizeGui(u2);
    u2.Visible = false;
    u4 = u2.Size;
    u3 = UDim2.new(0, 0, 0, 0);
    u8 = ScreenInfo.GetTileScale();
    u9 = u2.ItemFrame.Slot1:Clone();

    for _, child in ipairs(u2.ItemFrame:GetChildren()) do
        child.Visible = false;
    end;

    shapeBox();
    local u87 = false;
    u2.NoButton.MouseButton1Click:connect(function() -- Line: 405
        -- upvalues: u87 (ref), u7 (ref), u1 (ref), u6 (ref), Amulets (ref)
        if u87 then
            return;
        end;

        if tick() - u7 < 0.5 then
            return;
        end;

        u87 = true;
        u1.Close();

        if u6 then
            local Events = require(game.ReplicatedStorage.Events);
            local Group = Amulets.GetGroup(u6.Type);
            Events.ClientCall("ClientRejectAmulet", Group, u6.Type);
            u6 = nil;
        end;

        task.wait(0.2);
        u87 = false;
    end);
    local u88 = false;
    u2.YesButton.MouseButton1Click:connect(function() -- Line: 429
        -- upvalues: u88 (ref), u7 (ref), u6 (ref), Amulets (ref), u1 (ref)
        if u88 then
            return;
        end;

        if tick() - u7 < 0.5 then
            return;
        end;

        u88 = true;

        if u6 then
            if require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Equip the new amulet?", false) then
                local Events = require(game.ReplicatedStorage.Events);
                local Group = Amulets.GetGroup(u6.Type);
                local v89 = Amulets.ModsDescription(u6);
                Events.ClientCall("ClientAcceptAmulet", Group, u6.Type, v89);
                u6 = nil;
                u1.Close();
            end;
        else
            u1.Close();
        end;

        task.wait(0.2);
        u88 = false;
    end);
end;

function u1.Close() -- Line: 479
    -- upvalues: u2 (ref), u3 (ref)
    if not u2 then
        return;
    end;

    u2:TweenSize(u3, "Out", "Quint", 0.2, true, function(p90) -- Line: 483
        -- upvalues: u2 (ref)
        if p90 ~= Enum.TweenStatus.Completed then
            return;
        end;

        u2.Visible = false;
    end);

    if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
        local game_GuiService = game.GuiService;
        game_GuiService:RemoveSelectionGroup("AmuletGenSelect");
        game_GuiService.GuiNavigationEnabled = false;
        game_GuiService.SelectedObject = nil;
    end;
end;

function u1.Show(p91, p92) -- Line: 506
    -- upvalues: u2 (ref), u5 (ref), u7 (ref), u3 (ref), u4 (ref), Amulets (copy), u6 (ref), ClientStatCache (copy), consolidateRewards (copy), layoutItems (copy), u9 (ref), amountText (copy), animateAmuletIcon (copy)
    if not u2 then
        return;
    end;

    local u93 = u5 + 1;
    u5 = u93;
    u7 = tick();
    u2.Size = u3;
    u2:TweenSize(u4, "Out", "Back", 0.35, true);
    u2.Title.Text = p92 or "Rewards:";
    local v94 = nil;
    local v95 = nil;

    for _, v in ipairs(p91) do
        if v.Category == "Amulet" then
            if Amulets.Exists(v.Type) then
                v95 = Amulets.GetGroup(v.Type);
                v94 = v;
                break;
            end;

            error("invalid amulet");
        end;
    end;

    u6 = v94;
    local AmuletFrame = u2.AmuletFrame;

    if v94 then
        AmuletFrame.Title.Text = v94.Type;
        local v96 = (ClientStatCache:Get("Amulets") or {})[v95];

        if v96 then
            AmuletFrame.InfoOld.Text = Amulets.ModsDescription(v96);
        else
            AmuletFrame.InfoOld.Text = "None";
        end;

        AmuletFrame.InfoNew.Text = Amulets.ModsDescription(v94);
    else
        AmuletFrame.InfoOld.Text = "";
        AmuletFrame.InfoNew.Text = "";
    end;

    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
    require(game.ReplicatedStorage.NumberCommas);
    local EggTypes = require(game.ReplicatedStorage.EggTypes);
    local v97 = {};

    for _, v in ipairs(p91) do
        if (v.Category ~= "Eggs" or not EggTypes.Get(v.Type).Hidden) and true or false then
            table.insert(v97, v);
        end;
    end;

    local v98 = consolidateRewards(v97);
    local ItemFrame = u2.ItemFrame;

    for _, child in ipairs(ItemFrame:GetChildren()) do
        if child.Name == "Item" then
            child:Destroy();
        end;
    end;

    local Offset = u4.X.Offset;
    local v99 = u4.Y.Offset * ItemFrame.Size.Y.Scale;
    local v100 = layoutItems(v98, v94);
    local v101 = 0.6 / math.max(1, #v100);
    local math_min_ret = math.min(0.15, v101);

    for i, v in ipairs(v100) do
        local Reward = v.Reward;
        local u102 = u9:Clone();
        u102.Name = "Item";
        u102.Position = UDim2.new(v.X / Offset, 0, v.Y / v99, 0);
        u102.Size = UDim2.new(v.W / Offset, 0, v.H / v99, 0);
        u102.Visible = true;
        u102.Icon.Image = ItemPackages.Icon(Reward);
        require(game.ReplicatedStorage.Gui.EggBeeFace).AttachForItem(u102.Icon, Reward);
        local Size = u102.Icon.Size;

        if v.IsAmulet then
            Size = UDim2.new(0.94 * v.H / v.W, 0, 0.94, 0);
            u102.Icon.AnchorPoint = Vector2.new(0.5, 0.5);
            u102.Icon.Position = UDim2.new(0.5, 0, 0.5, 0);
            u102.TextLabel.Visible = false;
        else
            u102.TextLabel.Text = "x" .. amountText(not Reward.Amount and 1 or Reward.Amount);
        end;

        u102.Icon.Size = UDim2.new(0.05, 0, 0.05, 0);
        u102.Parent = ItemFrame;
        task.spawn(function() -- Line: 651
            -- upvalues: u5 (ref), u93 (copy), u2 (ref), u102 (copy), math_min_ret (copy), i (copy), Size (ref), v (copy), animateAmuletIcon (ref)
            local function isShowing() -- Line: 652
                -- upvalues: u5 (ref), u93 (ref), u2 (ref), u102 (ref)
                local v103;

                if u5 == u93 then
                    v103 = u2.Visible and u102.Parent ~= nil;
                else
                    v103 = false;
                end;

                return v103;
            end;

            task.wait(math_min_ret * (i - 1));
            local v104;

            if u5 == u93 then
                v104 = u2.Visible and u102.Parent ~= nil;
            else
                v104 = false;
            end;

            if v104 then
                u102.Icon:TweenSize(Size, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 1, true);

                if v.IsAmulet then
                    task.wait(1);
                    local v105;

                    if u5 == u93 then
                        v105 = u2.Visible and u102.Parent ~= nil;
                    else
                        v105 = false;
                    end;

                    if v105 then
                        animateAmuletIcon(u102.Icon, isShowing);
                    end;
                end;
            end;
        end);
    end;

    u2.Visible = true;
    task.spawn(function() -- Line: 683
        -- upvalues: u2 (ref)
        task.wait(0.3);

        if not u2.Visible then
            return;
        end;

        if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
            require(game.ReplicatedStorage.Gui.GamepadUtil).DisableCursor();
            local game_GuiService = game.GuiService;
            game_GuiService.GuiNavigationEnabled = true;
            game_GuiService:AddSelectionParent("AmuletGenSelect", u2);
            u2.SelectionGroup = true;
            game_GuiService.SelectedObject = u2.YesButton;
        end;
    end);
end;

return u1;