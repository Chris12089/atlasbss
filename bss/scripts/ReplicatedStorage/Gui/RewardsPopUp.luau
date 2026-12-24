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

local function px(p10) -- Line: 72
    -- upvalues: u8 (ref)
    return math.floor(p10 * u8 + 0.5);
end;

local function makePiece(p11, p12, p13, p14, p15, p16) -- Line: 75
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

local function makeRoundBottomPiece(p17, p18, p19, p20, p21, p22) -- Line: 93
    -- upvalues: makePiece (copy)
    local v23 = makePiece(p17, p18, p19, p20, p21, p22);
    makePiece(v23, "SquareTop", p19, UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 0.5, 0));

    return v23;
end;

local function shapeBox() -- Line: 102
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

local function fitGrid(p25, p26, p27, p28, p29, p30) -- Line: 150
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

local function layoutItems(p36, p37) -- Line: 167
    -- upvalues: u4 (ref), u2 (ref), u8 (ref), fitGrid (copy)
    local Offset = u4.X.Offset;
    local u38 = u4.Y.Offset * u2.ItemFrame.Size.Y.Scale;
    local u39 = Offset / 4;
    local math_floor_ret = math.floor(4 * u8 + 0.5);
    local math_floor_ret2 = math.floor(4 * u8 + 0.5);
    local v40 = Offset - math_floor_ret * 2;
    local u41 = u38 - math_floor_ret * 2;
    local u42 = {};

    local function placeInCell(p43, p44, p45, p46, p47, p48) -- Line: 182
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

    local function placeGrid(p51, p52, p53, p54, p55, p56, p57) -- Line: 190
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

local function rewardKey(p74) -- Line: 245
    if p74.Category == "Amulet" then
        return nil;
    end;

    if p74.Amount ~= nil and type(p74.Amount) ~= "number" then
        return nil;
    end;

    local v75 = {};

    for i, v in pairs(p74) do
        if type(v) == "table" then
            return nil;
        end;

        if i ~= "Amount" then
            local v76 = tostring(i) .. "=" .. type(v) .. ":" .. tostring(v);
            table.insert(v75, v76);
        end;
    end;

    table.sort(v75);

    return table.concat(v75, "|");
end;

local function consolidateRewards(p77) -- Line: 263
    -- upvalues: rewardKey (copy)
    local v78 = {};
    local v79 = {};

    for _, v in ipairs(p77) do
        local v80 = rewardKey(v);
        local v81;

        if v80 then
            v81 = v78[v80];
        else
            v81 = v80;
        end;

        if v81 then
            v81.Amount = (v81.Amount or 1) + (v.Amount or 1);
        else
            local v82;

            if v80 then
                v82 = table.clone(v);
                v78[v80] = v82;
            else
                v82 = v;
            end;

            table.insert(v79, v82);
        end;
    end;

    return v79;
end;

local function animateAmuletIcon(p83, p84) -- Line: 287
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
    CanvasGroup.Parent = p83;
    local v85 = 0.5;

    while p84() do
        task.wait(v85);
        v85 = 3.5;

        if not p84() then
            break;
        end;

        UIGradient.Offset = Vector2.new(-1, 0);
        local v86 = TweenService:Create(UIGradient, TweenInfo.new(0.45, Enum.EasingStyle.Linear), {
            Offset = Vector2.new(1, 0)
        });
        v86:Play();
        v86.Completed:Wait();
    end;
end;

function u1.Init(p87) -- Line: 339
    -- upvalues: u2 (ref), u4 (ref), u3 (ref), u8 (ref), u9 (ref), shapeBox (copy), u7 (ref), u1 (copy), u6 (ref), Amulets (copy)
    u2 = p87:WaitForChild("RewardsPopUp");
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
    local u88 = false;
    u2.NoButton.MouseButton1Click:connect(function() -- Line: 369
        -- upvalues: u88 (ref), u7 (ref), u1 (ref), u6 (ref), Amulets (ref)
        if u88 then
            return;
        end;

        if tick() - u7 < 0.5 then
            return;
        end;

        u88 = true;
        u1.Close();

        if u6 then
            local Events = require(game.ReplicatedStorage.Events);
            local Group = Amulets.GetGroup(u6.Type);
            Events.ClientCall("ClientRejectAmulet", Group, u6.Type);
            u6 = nil;
        end;

        task.wait(0.2);
        u88 = false;
    end);
    local u89 = false;
    u2.YesButton.MouseButton1Click:connect(function() -- Line: 393
        -- upvalues: u89 (ref), u7 (ref), u6 (ref), Amulets (ref), u1 (ref)
        if u89 then
            return;
        end;

        if tick() - u7 < 0.5 then
            return;
        end;

        u89 = true;

        if u6 then
            if require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Equip the new amulet?", false) then
                local Events = require(game.ReplicatedStorage.Events);
                local Group = Amulets.GetGroup(u6.Type);
                local v90 = Amulets.ModsDescription(u6);
                Events.ClientCall("ClientAcceptAmulet", Group, u6.Type, v90);
                u6 = nil;
                u1.Close();
            end;
        else
            u1.Close();
        end;

        task.wait(0.2);
        u89 = false;
    end);
end;

function u1.Close() -- Line: 443
    -- upvalues: u2 (ref), u3 (ref)
    if not u2 then
        return;
    end;

    u2:TweenSize(u3, "Out", "Quint", 0.2, true, function(p91) -- Line: 447
        -- upvalues: u2 (ref)
        if p91 ~= Enum.TweenStatus.Completed then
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

function u1.Show(p92, p93) -- Line: 470
    -- upvalues: u2 (ref), u5 (ref), u7 (ref), u3 (ref), u4 (ref), Amulets (copy), u6 (ref), ClientStatCache (copy), consolidateRewards (copy), layoutItems (copy), u9 (ref), animateAmuletIcon (copy)
    if not u2 then
        return;
    end;

    local u94 = u5 + 1;
    u5 = u94;
    u7 = tick();
    u2.Size = u3;
    u2:TweenSize(u4, "Out", "Back", 0.35, true);
    u2.Title.Text = p93 or "Rewards:";
    local v95 = nil;
    local v96 = nil;

    for _, v in ipairs(p92) do
        if v.Category == "Amulet" then
            if Amulets.Exists(v.Type) then
                v96 = Amulets.GetGroup(v.Type);
                v95 = v;
                break;
            end;

            error("invalid amulet");
        end;
    end;

    u6 = v95;
    local AmuletFrame = u2.AmuletFrame;

    if v95 then
        AmuletFrame.Title.Text = v95.Type;
        local v97 = (ClientStatCache:Get("Amulets") or {})[v96];

        if v97 then
            AmuletFrame.InfoOld.Text = Amulets.ModsDescription(v97);
        else
            AmuletFrame.InfoOld.Text = "None";
        end;

        AmuletFrame.InfoNew.Text = Amulets.ModsDescription(v95);
    else
        AmuletFrame.InfoOld.Text = "";
        AmuletFrame.InfoNew.Text = "";
    end;

    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
    local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
    local EggTypes = require(game.ReplicatedStorage.EggTypes);
    local v98 = {};

    for _, v in ipairs(p92) do
        if (v.Category ~= "Eggs" or not EggTypes.Get(v.Type).Hidden) and true or false then
            table.insert(v98, v);
        end;
    end;

    local v99 = consolidateRewards(v98);
    local ItemFrame = u2.ItemFrame;

    for _, child in ipairs(ItemFrame:GetChildren()) do
        if child.Name == "Item" then
            child:Destroy();
        end;
    end;

    local Offset = u4.X.Offset;
    local v100 = u4.Y.Offset * ItemFrame.Size.Y.Scale;
    local v101 = layoutItems(v99, v95);
    local v102 = 0.6 / math.max(1, #v101);
    local math_min_ret = math.min(0.15, v102);

    for i, v in ipairs(v101) do
        local Reward = v.Reward;
        local u103 = u9:Clone();
        u103.Name = "Item";
        u103.Position = UDim2.new(v.X / Offset, 0, v.Y / v100, 0);
        u103.Size = UDim2.new(v.W / Offset, 0, v.H / v100, 0);
        u103.Visible = true;
        u103.Icon.Image = ItemPackages.Icon(Reward);
        require(game.ReplicatedStorage.Gui.EggBeeFace).AttachForItem(u103.Icon, Reward);
        local Size = u103.Icon.Size;

        if v.IsAmulet then
            Size = UDim2.new(0.94 * v.H / v.W, 0, 0.94, 0);
            u103.Icon.AnchorPoint = Vector2.new(0.5, 0.5);
            u103.Icon.Position = UDim2.new(0.5, 0, 0.5, 0);
            u103.TextLabel.Visible = false;
        else
            u103.TextLabel.Text = "x" .. NumberCommas(not Reward.Amount and 1 or Reward.Amount);
        end;

        u103.Icon.Size = UDim2.new(0.05, 0, 0.05, 0);
        u103.Parent = ItemFrame;
        task.spawn(function() -- Line: 615
            -- upvalues: u5 (ref), u94 (copy), u2 (ref), u103 (copy), math_min_ret (copy), i (copy), Size (ref), v (copy), animateAmuletIcon (ref)
            local function isShowing() -- Line: 616
                -- upvalues: u5 (ref), u94 (ref), u2 (ref), u103 (ref)
                local v104;

                if u5 == u94 then
                    v104 = u2.Visible and u103.Parent ~= nil;
                else
                    v104 = false;
                end;

                return v104;
            end;

            task.wait(math_min_ret * (i - 1));
            local v105;

            if u5 == u94 then
                v105 = u2.Visible and u103.Parent ~= nil;
            else
                v105 = false;
            end;

            if v105 then
                u103.Icon:TweenSize(Size, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 1, true);

                if v.IsAmulet then
                    task.wait(1);
                    local v106;

                    if u5 == u94 then
                        v106 = u2.Visible and u103.Parent ~= nil;
                    else
                        v106 = false;
                    end;

                    if v106 then
                        animateAmuletIcon(u103.Icon, isShowing);
                    end;
                end;
            end;
        end);
    end;

    u2.Visible = true;
    task.spawn(function() -- Line: 647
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