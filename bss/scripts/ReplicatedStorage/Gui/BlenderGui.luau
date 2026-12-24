-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = -1;
local u7 = false;
local u8 = nil;
local u9 = { "RedExtract", "BlueExtract", "Enzymes", "Oil", "Glue", "TropicalDrink", "Gumdrops", "MoonCharm", "Glitter", "StarJelly", "PurplePotion", "SoftWax", "HardWax", "SwirledWax", "CausticWax", "FieldDice", "SmoothDice", "LoadedDice", "SuperSmoothie", "Turpentine" };
local u10 = -1;
local u11 = nil;
local u12 = {
    Recipe = nil,
    Time = 0,
    Value = 1
};
local u13 = 0;
local u14 = nil;
local u15 = false;
local u16 = nil;

local function updateIngredientQuantities() -- Line: 79
    -- upvalues: u3 (ref), u8 (ref), u10 (ref)
    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
    local IngredientsFrame = u3.IngredientsFrame;
    local Ingredients = u8.Ingredients;

    for i = 1, 4 do
        local v17 = IngredientsFrame:FindFirstChild("Ingredient" .. i);
        local v18;

        if i <= #Ingredients then
            local v19 = Ingredients[i];
            v17.Visible = true;
            v17.Image = ItemPackages.Icon(v19);
            v17.AmountLabel.Text = "x" .. v19.Amount * u10;
            local Size = v17.Size;
            v17.Size = UDim2.new();
            v17.Size = Size;
            v18 = i;
        else
            v17.Visible = false;
            v18 = i;
        end;
    end;
end;

function u1.Open() -- Line: 110
    -- upvalues: u2 (ref), u9 (copy), u1 (copy), u15 (ref), u16 (ref), u14 (ref)
    if u2.Visible then
        return;
    end;

    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.DisablePlayerMovement();
    CameraTools.EnableBlur("Blender");
    require(game.ReplicatedStorage.Gui.GamepadUtil).DisableYMenuSelect();
    local v20 = require(game.ReplicatedStorage.ClientStatCache):Get("BlenderState");
    local v21 = 1;
    local v22 = 1;

    if v20 then
        for i, v in ipairs(u9) do
            if v == v20.Recipe then
                v22 = v20.Count;
                v21 = i;
                break;
            end;
        end;
    end;

    u1.FocusRecipe(v21);
    u1.SetSelectedQuantity(v22);

    if v20 then
        u1.OpenProgressInfo();
    end;

    local game_GuiService = game.GuiService;
    u15 = game_GuiService.GuiNavigationEnabled;
    u16 = game_GuiService.SelectedObject;

    if require(game.ReplicatedStorage.ClientStatTools).HasFlag("RedeemedOfflineVoucher") then
        u2:FindFirstChild("InGameReminder", true).Text = "You\'ve redeemed the Offline Voucher! The Blender will continue running for up to 24 hours while you are offline.";
    end;

    u2.Visible = true;

    if u14 then
        u14();
    end;
end;

function u1.Close() -- Line: 171
    -- upvalues: u2 (ref), u11 (ref), u14 (ref), u1 (copy), u6 (ref), u15 (ref), u16 (ref)
    if not u2.Visible then
        return;
    end;

    u2.Visible = false;

    if u11 then
        u11:StopHold();
    end;

    if u14 then
        u14();
    end;

    u1.CloseProgressInfo();
    u6 = -1;
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.EnablePlayerMovement();
    CameraTools.DisableBlur("Blender");
    require(game.ReplicatedStorage.Gui.GamepadUtil).EnableYMenuSelect();
    local GuiService = game:GetService("GuiService");
    GuiService.GuiNavigationEnabled = u15;

    if u15 then
        GuiService.SelectedObject = u16;

        if u16 then
            print("selectedObj " .. u16.Name);
        end;
    else
        GuiService.SelectedObject = nil;
    end;
end;

function u1.FocusRecipe(p23) -- Line: 227
    -- upvalues: u9 (copy), u6 (ref), u8 (ref), u7 (ref), u3 (ref), u2 (ref), updateIngredientQuantities (copy), u12 (copy), u11 (ref), u5 (ref)
    local v24 = 1 + (p23 - 1) % #u9;

    if v24 == u6 then
        return;
    end;

    u6 = v24;
    local BlenderRecipes = require(game.ReplicatedStorage.BlenderRecipes);
    local v25 = u9[v24];
    u8 = BlenderRecipes.Get(v25);
    local v26 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
    u7 = true;

    for _, v in ipairs(u8.Ingredients) do
        if not ItemPackages.PlayerHas(v, v26) then
            u7 = false;
            break;
        end;
    end;

    local v27 = require(game.ReplicatedStorage.EggTypes).Get(v25);
    u3.Description.Text = v27.Description;
    u3.RecipeName.Text = "- " .. v27.DisplayName .. " -";
    u3.Item.Image = v27.ProportionateIcon;
    local SelectButton = u2.Box.SelectBox.SelectButton;
    SelectButton.Text = "Make " .. v27.DisplayName;

    if u7 then
        SelectButton.BackgroundTransparency = 0;
        SelectButton.TextTransparency = 0;
        SelectButton.AutoButtonColor = true;
    else
        SelectButton.BackgroundTransparency = 0.5;
        SelectButton.TextTransparency = 0.5;
        SelectButton.AutoButtonColor = false;
    end;

    u2.Box.PageNumber.Text = v24 .. " / " .. #u9;
    updateIngredientQuantities();
    u12.Recipe = nil;

    if u11 and (u5 and u5.Visible) then
        u11:Refresh();
    end;
end;

local function getMaxQuantity() -- Line: 300
    -- upvalues: u8 (ref), u12 (copy)
    if not u8 then
        return 1;
    end;

    local os_clock_ret = os.clock();

    if u12.Recipe == u8 and os_clock_ret - u12.Time < 0.2 then
        return u12.Value;
    end;

    local u28 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

    local function canAffordQuantity(p29) -- Line: 317
        -- upvalues: u8 (ref), ItemPackages (copy), u28 (copy)
        for _, v in ipairs(u8.Ingredients) do
            local v30 = {};

            for i, v2 in pairs(v) do
                v30[i] = v2;
            end;

            v30.Amount = math.floor(v30.Amount * p29 + 0.5);

            if not ItemPackages.PlayerHas(v30, u28) then
                return false;
            end;
        end;

        return true;
    end;

    local v31 = 1;

    if u28 and canAffordQuantity(1) then
        local v32 = 2;

        while v32 <= 999999999999999 and canAffordQuantity(v32) do
            v31 = v32;
            v32 = v32 * 2;
        end;

        if v32 > 999999999999999 then
            v32 = 1000000000000000;
        end;

        while v32 - v31 > 1 do
            local math_floor_ret = math.floor((v31 + v32) / 2);

            if canAffordQuantity(math_floor_ret) then
                v31 = math_floor_ret;
                math_floor_ret = v32;
            end;

            v32 = math_floor_ret;
        end;
    end;

    u12.Recipe = u8;
    u12.Time = os_clock_ret;
    u12.Value = v31;

    return v31;
end;

function u1.SetSelectedQuantity(p33) -- Line: 367
    -- upvalues: u8 (ref), u10 (ref), updateIngredientQuantities (copy)
    if not u8 then
        return;
    end;

    u10 = p33;
    updateIngredientQuantities();
end;

function u1.OpenQuantitySelect() -- Line: 381
    -- upvalues: u12 (copy), u11 (ref), u1 (copy), u5 (ref)
    u12.Recipe = nil;

    if u11 then
        u11:StopHold();
        u11:SetValue(1);
        u11:Refresh();
    end;

    u1.SetSelectedQuantity(1);
    u5.Visible = true;
end;

function u1.CloseQuantitySelect() -- Line: 398
    -- upvalues: u5 (ref), u11 (ref), u1 (copy)
    u5.Visible = false;

    if u11 then
        u11:StopHold();
        u11:SetValue(1);
    end;

    u1.SetSelectedQuantity(1);
end;

function u1.UpdateProgressInfo() -- Line: 414
    -- upvalues: u8 (ref), u9 (copy), u6 (ref), u4 (ref), u13 (ref)
    if not u8 then
        return;
    end;

    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    local u34 = ClientStatCache:Get("BlenderState");

    if not u34 then
        return;
    end;

    local v35 = u9[u6];
    local v36 = require(game.ReplicatedStorage.EggTypes).Get(v35);
    u4.ActionLabel.Text = "Crafting " .. v36.DisplayName .. "...";
    u4.Item.Image = v36.Icon;
    local u37 = u13 + 1;
    u13 = u37;
    local u38 = u8;
    task.spawn(function() -- Line: 441
        -- upvalues: u13 (ref), u37 (copy), ClientStatCache (copy), u34 (copy), u38 (copy), u8 (ref), u4 (ref)
        task.wait();

        while u13 == u37 do
            local v39 = ClientStatCache:Get("PlaytimeAtLoad");
            local v40 = v39 and ClientStatCache:Get("LoadTime");

            if not v40 then
                break;
            end;

            local v41 = ClientStatCache:Get("OfflineProgressTime") or 0;
            local v42 = require(game.ReplicatedStorage.OsTime)() - v40;
            local v43 = v39 + v41 + v42 - u34.StartTime;
            local Count = u34.Count;
            local v44 = Count * u38.Time;
            local math_clamp_ret = math.clamp(v43 / v44, 0, 1);
            local v45 = math.floor(math_clamp_ret * Count) / u8.AutoCompletePerTicket;
            local v46 = (Count - math.floor(v45) * u8.AutoCompletePerTicket) / u8.AutoCompletePerTicket;
            local math_ceil_ret = math.ceil(v46);
            u4.TicketButton.Text = "Speed Up for " .. math_ceil_ret .. " Ticket";

            if math_ceil_ret > 1 then
                u4.TicketButton.Text = u4.TicketButton.Text .. "s";
            end;

            u4.ProgressBar.FillBar.Size = UDim2.new(math_clamp_ret, 0, 1, 0);
            local math_floor_ret = math.floor(math_clamp_ret * Count);
            u4.Item.AmountLabel.Text = math_floor_ret .. " / " .. u34.Count;

            if u34.Count <= math_floor_ret then
                u4.EndButton.BackgroundColor3 = Color3.fromRGB(26, 204, 36);
                u4.EndButton.BorderColor3 = Color3.fromRGB(43, 143, 58);
                u4.TicketButton.Visible = false;
            else
                u4.EndButton.BackgroundColor3 = Color3.fromRGB(201, 39, 28);
                u4.EndButton.BorderColor3 = Color3.fromRGB(104, 23, 16);
                u4.TicketButton.Visible = true;
            end;

            u4.ProgressBar.TimeLabel.Text = require(game.ReplicatedStorage.TimeString)(v44 - v43);
            task.wait(1);
        end;
    end);
end;

function u1.OpenProgressInfo() -- Line: 522
    -- upvalues: u1 (copy), u4 (ref)
    u1.UpdateProgressInfo();
    u4.Visible = true;
    u1.CloseQuantitySelect();
end;

function u1.CloseProgressInfo() -- Line: 531
    -- upvalues: u13 (ref), u4 (ref)
    u13 = u13 + 1;
    u4.Visible = false;
end;

function u1.PlaceOrder(p47) -- Line: 541
    -- upvalues: u8 (ref), u11 (ref), u12 (copy), u9 (copy), u6 (ref), u10 (ref), u1 (copy)
    if not u8 then
        return false;
    end;

    if u11 then
        u11:StopHold();
        u12.Recipe = nil;
        u11:Refresh();
    end;

    local v48 = require(game.ReplicatedStorage.Events).ClientCall("BlenderCommand", "PlaceOrder", {
        Recipe = u9[u6],
        Count = u10
    });

    if not v48 then
        return;
    end;

    require(game.ReplicatedStorage.ClientStatCache):Set("BlenderState", v48);
    u1.OpenProgressInfo();
end;

function u1.StopOrder() -- Line: 569
    -- upvalues: u1 (copy), u6 (ref)
    require(game.ReplicatedStorage.Events).ClientCall("BlenderCommand", "StopOrder");
    u1.CloseProgressInfo();
    u1.FocusRecipe(u6);
    u1.SetSelectedQuantity(1);
    require(game.ReplicatedStorage.ClientStatCache):Set("BlenderState", nil);
end;

function u1.SpeedUpOrder() -- Line: 588
    -- upvalues: u8 (ref), u1 (copy)
    if not u8 then
        return;
    end;

    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    local v49 = ClientStatCache:Get("BlenderState");

    if not v49 then
        return;
    end;

    local v50 = ClientStatCache:Get("PlaytimeAtLoad");

    if not v50 then
        return;
    end;

    local v51 = ClientStatCache:Get("LoadTime");

    if not v51 then
        return;
    end;

    local v52 = ClientStatCache:Get("OfflineProgressTime") or 0;
    local v53 = v50 + (require(game.ReplicatedStorage.OsTime)() - v51) + v52 - v49.StartTime;
    local Count = v49.Count;
    local v54 = Count * u8.Time;
    local math_clamp_ret = math.clamp(v53 / v54, 0, 1);
    local _ = v54 - v53;
    local v55 = math.floor(math_clamp_ret * Count) / u8.AutoCompletePerTicket;
    local v56 = (Count - math.floor(v55) * u8.AutoCompletePerTicket) / u8.AutoCompletePerTicket;
    local math_ceil_ret = math.ceil(v56);

    if math_ceil_ret <= 0 then
        return;
    end;

    local QuestionBox = require(game.ReplicatedStorage.Gui.QuestionBox);
    local v57 = "Complete blending for " .. math_ceil_ret .. " Ticket";

    if math_ceil_ret > 1 then
        v57 = v57 .. "s";
    end;

    if not QuestionBox.Ask(v57 .. "?") then
        return;
    end;

    require(game.ReplicatedStorage.Events).ClientCall("BlenderCommand", "SpeedUpOrder");
    u1.CloseProgressInfo();
end;

local Color3_fromRGB_ret = Color3.fromRGB(244, 108, 85);
local Color3_fromRGB_ret2 = Color3.fromRGB(110, 255, 96);

local function addCorner(p58, p59) -- Line: 701
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p59);
    UICorner.Parent = p58;
end;

local function roundButton(u60) -- Line: 710
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 8);
    UICorner.Parent = u60;

    if u60.BorderSizePixel <= 0 then
        return;
    end;

    local UIStroke = Instance.new("UIStroke");
    UIStroke.Name = "Border";
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Thickness = u60.BorderSizePixel;
    UIStroke.Color = u60.BorderColor3;
    UIStroke.Transparency = u60.BackgroundTransparency;
    UIStroke.Parent = u60;
    u60.BorderSizePixel = 0;
    u60:GetPropertyChangedSignal("BorderColor3"):Connect(function() -- Line: 723
        -- upvalues: UIStroke (copy), u60 (copy)
        UIStroke.Color = u60.BorderColor3;
    end);
    u60:GetPropertyChangedSignal("BackgroundTransparency"):Connect(function() -- Line: 726
        -- upvalues: UIStroke (copy), u60 (copy)
        UIStroke.Transparency = u60.BackgroundTransparency;
    end);
end;

local function roundBottom(p61) -- Line: 738
    local Children = p61:GetChildren();
    local Frame = Instance.new("Frame");
    Frame.Name = "ShapeFill";
    Frame.Size = UDim2.new(1, 0, 1, 0);
    Frame.BackgroundColor3 = p61.BackgroundColor3;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p61.ZIndex;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 10);
    UICorner.Parent = Frame;
    Frame.Parent = p61;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "ShapeTop";
    Frame2.Size = UDim2.new(1, 0, 1, -10);
    Frame2.BackgroundColor3 = p61.BackgroundColor3;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = p61.ZIndex;
    Frame2.Parent = p61;
    p61.BackgroundTransparency = 1;
    p61.BorderSizePixel = 0;

    for _, v in ipairs(Children) do
        local v62 = v:Clone();
        v:Destroy();
        v62.Parent = p61;
    end;
end;

local function shapeArrow(u63, p64) -- Line: 777
    local ImageLabel = u63:WaitForChild("ImageLabel");
    local BackgroundColor3 = u63.BackgroundColor3;
    local u65 = {};

    local function piece(p66, p67, p68, p69) -- Line: 782
        -- upvalues: BackgroundColor3 (copy), u63 (copy), u65 (copy)
        local Frame = Instance.new("Frame");
        Frame.Name = p66;
        Frame.Size = p67;
        Frame.Position = p68;
        Frame.BackgroundColor3 = BackgroundColor3;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = u63.ZIndex;

        if p69 then
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, 10);
            UICorner.Parent = Frame;
        end;

        Frame.Parent = u63;
        table.insert(u65, Frame);
    end;

    local UDim2_new_ret = UDim2.new(1, 0, 1, 0);
    local UDim2_new_ret2 = UDim2.new(0, 0, 0, 0);
    local Frame = Instance.new("Frame");
    Frame.Name = "ShapeFill";
    Frame.Size = UDim2_new_ret;
    Frame.Position = UDim2_new_ret2;
    Frame.BackgroundColor3 = BackgroundColor3;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = u63.ZIndex;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 10);
    UICorner.Parent = Frame;
    Frame.Parent = u63;
    table.insert(u65, Frame);
    local UDim2_new_ret3 = UDim2.new(1, 0, 1, -10);
    local UDim2_new_ret4 = UDim2.new(0, 0, 0, 0);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "ShapeTop";
    Frame2.Size = UDim2_new_ret3;
    Frame2.Position = UDim2_new_ret4;
    Frame2.BackgroundColor3 = BackgroundColor3;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = u63.ZIndex;
    Frame2.Parent = u63;
    table.insert(u65, Frame2);

    if p64 < 0 then
        local UDim2_new_ret5 = UDim2.new(1, -10, 1, 0);
        local UDim2_new_ret6 = UDim2.new(0, 10, 0, 0);
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "ShapeInner";
        Frame3.Size = UDim2_new_ret5;
        Frame3.Position = UDim2_new_ret6;
        Frame3.BackgroundColor3 = BackgroundColor3;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = u63.ZIndex;
        Frame3.Parent = u63;
        table.insert(u65, Frame3);
    else
        local UDim2_new_ret5 = UDim2.new(1, -10, 1, 0);
        local UDim2_new_ret6 = UDim2.new(0, 0, 0, 0);
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "ShapeInner";
        Frame3.Size = UDim2_new_ret5;
        Frame3.Position = UDim2_new_ret6;
        Frame3.BackgroundColor3 = BackgroundColor3;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = u63.ZIndex;
        Frame3.Parent = u63;
        table.insert(u65, Frame3);
    end;

    u63.BackgroundTransparency = 1;
    u63.AutoButtonColor = false;
    local v70 = ImageLabel:Clone();
    ImageLabel:Destroy();
    v70.Size = UDim2.new(0.78, 0, v70.Size.Y.Scale * 0.78 / 0.875, 0);

    if p64 < 0 then
        v70.AnchorPoint = Vector2.new(0, 0.5);
        v70.Position = UDim2.new(0, 7, 0.5, 0);
    else
        v70.AnchorPoint = Vector2.new(1, 0.5);
        v70.Position = UDim2.new(1, -7, 0.5, 0);
    end;

    v70.Parent = u63;
    local u71 = false;
    local u72 = false;

    local function shade() -- Line: 819
        -- upvalues: u72 (ref), u71 (ref), BackgroundColor3 (copy), u65 (copy)
        local v73 = BackgroundColor3:Lerp(Color3.new(0, 0, 0), u72 and 0.5 or (u71 and 0.3 or 0));

        for _, v in ipairs(u65) do
            v.BackgroundColor3 = v73;
        end;
    end;

    u63.MouseEnter:Connect(function() -- Line: 826
        -- upvalues: u71 (ref), shade (copy)
        u71 = true;
        shade();
    end);
    u63.MouseLeave:Connect(function() -- Line: 827
        -- upvalues: u71 (ref), u72 (ref), shade (copy)
        u71 = false;
        u72 = false;
        shade();
    end);
    u63.MouseButton1Down:Connect(function() -- Line: 828
        -- upvalues: u72 (ref), shade (copy)
        u72 = true;
        shade();
    end);
    u63.MouseButton1Up:Connect(function() -- Line: 829
        -- upvalues: u72 (ref), shade (copy)
        u72 = false;
        shade();
    end);
end;

local function shapeBox(p74) -- Line: 832
    -- upvalues: shapeArrow (copy), roundBottom (copy), roundButton (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local RecipeInfo = p74:WaitForChild("RecipeInfo");
    local RecipeProgress = p74:WaitForChild("RecipeProgress");
    local QuantitySelect = p74:WaitForChild("QuantitySelect");
    RecipeInfo.Position = UDim2.new(0, 0, 0.145, 0);
    RecipeInfo.Size = UDim2.new(1, 0, 0.6, 0);
    RecipeProgress.Position = UDim2.new(0, 0, 0.145, 0);
    RecipeProgress.Size = UDim2.new(1, 0, 0.855, 0);
    QuantitySelect.Position = UDim2.new(0, 0, 0.745, 0);
    QuantitySelect.Size = UDim2.new(1, 0, 0.255, 0);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 10);
    UICorner.Parent = p74;
    shapeArrow(p74:WaitForChild("BackButton"), -1);
    shapeArrow(p74:WaitForChild("ForwardButton"), 1);
    roundBottom(QuantitySelect);
    roundBottom(RecipeProgress);
    local CloseButton = p74:WaitForChild("CloseButton");
    CloseButton.Position = UDim2.new(0, 0, 0, 0);
    CloseButton.BorderMode = Enum.BorderMode.Inset;
    roundButton(p74.SelectBox.SelectButton);
    roundButton(QuantitySelect.ConfirmButton);
    roundButton(QuantitySelect.CancelButton);
    roundButton(QuantitySelect.MinusButton);
    roundButton(QuantitySelect.PlusButton);
    local QuantityLabel = QuantitySelect.QuantityLabel;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, 8);
    UICorner2.Parent = QuantityLabel;
    roundButton(RecipeProgress.EndButton);
    roundButton(RecipeProgress.TicketButton);
    RecipeInfo.Item.Position = UDim2.new(0, 18, 0, 31);
    RecipeInfo.Item.Size = UDim2.new(0, 124, 0, 124);
    RecipeProgress.Item.Position = UDim2.new(0, 18, 0, 36);
    RecipeProgress.Item.Size = UDim2.new(0, 130, 0, 126);
    QuantitySelect.HowManyLabel.Position = UDim2.new(0, 14, 0, 6);
    QuantitySelect.HowManyLabel.Size = UDim2.new(0, 248, 0, 37);
    QuantitySelect.MinusButton.Position = UDim2.new(0, 14, 0, 43);
    QuantitySelect.MinusButton.Size = UDim2.new(0, 70, 0, 50);
    QuantitySelect.QuantityLabel.Position = UDim2.new(0, 90, 0, 43);
    QuantitySelect.QuantityLabel.Size = UDim2.new(0, 90, 0, 50);
    QuantitySelect.PlusButton.Position = UDim2.new(0, 186, 0, 43);
    QuantitySelect.PlusButton.Size = UDim2.new(0, 76, 0, 50);
    QuantitySelect.ConfirmButton.Position = UDim2.new(0, 286, 0, 27);
    QuantitySelect.CancelButton.Position = UDim2.new(0, 411, 0, 27);
    local ProgressBar = RecipeProgress.ProgressBar;
    ProgressBar.BackgroundColor3 = Color3_fromRGB_ret;
    ProgressBar.BorderSizePixel = 0;
    local UICorner3 = Instance.new("UICorner");
    UICorner3.CornerRadius = UDim.new(0, 5);
    UICorner3.Parent = ProgressBar;
    ProgressBar.FillBar.BackgroundColor3 = Color3_fromRGB_ret2;
    local FillBar = ProgressBar.FillBar;
    local UICorner4 = Instance.new("UICorner");
    UICorner4.CornerRadius = UDim.new(0, 5);
    UICorner4.Parent = FillBar;
end;

function u1.Init(p75) -- Line: 899
    -- upvalues: u2 (ref), shapeBox (copy), u3 (ref), u4 (ref), u5 (ref), u1 (copy), u6 (ref), u7 (ref), u11 (ref), getMaxQuantity (copy), u14 (ref)
    u2 = p75:WaitForChild("Blender");
    shapeBox(u2:WaitForChild("Box"));
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(u2);
    local Box = u2:WaitForChild("Box");
    u3 = Box:WaitForChild("RecipeInfo");
    u4 = Box:WaitForChild("RecipeProgress");
    u5 = Box:WaitForChild("QuantitySelect");
    u1.FocusRecipe(1);
    u1.SetSelectedQuantity(1);

    local function initArrow(p76, u77, p78) -- Line: 924
        -- upvalues: u1 (ref), u6 (ref)
        local ImageLabel = p76:WaitForChild("ImageLabel");
        local Position = ImageLabel.Position;
        local u79 = Position + UDim2.new(u77 * 0.5, 0, 0, 0);
        local v80 = p78 or {};
        table.insert(v80, p76);

        local function bpress() -- Line: 938
            -- upvalues: ImageLabel (copy), u79 (copy), Position (copy), u1 (ref), u6 (ref), u77 (copy)
            ImageLabel.Position = u79;
            ImageLabel:TweenPosition(Position, "Out", "Quad", 0.25, true);
            u1.FocusRecipe(u6 + u77);
        end;

        for _, v in ipairs(v80) do
            v.MouseButton1Click:connect(bpress);
        end;
    end;

    initArrow(Box:WaitForChild("BackButton"), -1);
    initArrow(Box:WaitForChild("ForwardButton"), 1);
    u2.Box.SelectBox.SelectButton.MouseButton1Click:connect(function() -- Line: 964
        -- upvalues: u7 (ref), u1 (ref)
        if u7 then
            u1.OpenQuantitySelect();
        end;
    end);
    u5.CancelButton.MouseButton1Click:connect(function() -- Line: 974
        -- upvalues: u1 (ref)
        u1.CloseQuantitySelect();
    end);
    u11 = require(game.ReplicatedStorage.Gui.NumberSelector).Make(u5.QuantityLabel, u5.PlusButton, u5.MinusButton, 1, 1, getMaxQuantity, function(p81) -- Line: 990
        -- upvalues: u1 (ref)
        u1.SetSelectedQuantity(p81);
    end);
    u2.Box.CloseButton.MouseButton1Click:connect(function() -- Line: 997
        -- upvalues: u1 (ref)
        u1.Close();
    end);

    local function safeRegister(p82, u83) -- Line: 1005
        local u84 = -1;
        p82.MouseButton1Click:connect(function() -- Line: 1008
            -- upvalues: u84 (ref), u83 (copy)
            local v85 = tick();

            if v85 - u84 < 0.2 then
                return;
            end;

            u84 = v85;
            u83();
        end);
    end;

    local function u86() -- Line: 1023
        -- upvalues: u1 (ref)
        u1.PlaceOrder();
    end;

    local u87 = -1;
    u5.ConfirmButton.MouseButton1Click:connect(function() -- Line: 1008
        -- upvalues: u87 (ref), u86 (copy)
        local v88 = tick();

        if v88 - u87 < 0.2 then
            return;
        end;

        u87 = v88;
        u86();
    end);

    local function u89() -- Line: 1032
        -- upvalues: u1 (ref)
        u1.StopOrder();
    end;

    local u90 = -1;
    u4.EndButton.MouseButton1Click:connect(function() -- Line: 1008
        -- upvalues: u90 (ref), u89 (copy)
        local v91 = tick();

        if v91 - u90 < 0.2 then
            return;
        end;

        u90 = v91;
        u89();
    end);

    local function u92() -- Line: 1037
        -- upvalues: u1 (ref)
        u1.SpeedUpOrder();
    end;

    local u93 = -1;
    u4.TicketButton.MouseButton1Click:connect(function() -- Line: 1008
        -- upvalues: u93 (ref), u92 (copy)
        local v94 = tick();

        if v94 - u93 < 0.2 then
            return;
        end;

        u93 = v94;
        u92();
    end);
    u2.Visible = false;
    u1.CloseProgressInfo();
    u6 = -1;

    if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
        game:GetService("UserInputService");
        local GuiService = game:GetService("GuiService");
        local u95 = { u2.Box.RecipeProgress, u2.Box.QuantitySelect, u2.Box };
        local u96 = nil;

        u14 = function() -- Line: 1074
            -- upvalues: u95 (copy), u96 (ref), GuiService (copy)
            local v97 = nil;

            for _, v in ipairs(u95) do
                local Visible = v.Visible;
                local v98;

                if Visible then
                    local Parent = v.Parent;
                    v98 = v;

                    while Parent and Parent:IsA("GuiObject") do
                        if not Parent.Visible then
                            Visible = false;
                            break;
                        end;

                        Parent = Parent.Parent;
                    end;
                else
                    v98 = v;
                end;

                if Visible then
                    v97 = v98;
                end;
            end;

            if u96 == v97 then
                return;
            end;

            if u96 then
                GuiService:RemoveSelectionGroup("Bender" .. u96.Name .. "Selectables");
                u96.SelectionGroup = false;
            end;

            u96 = v97;

            if not v97 then
                return;
            end;

            game.GamepadService:DisableGamepadCursor();
            GuiService.GuiNavigationEnabled = true;
            GuiService:AddSelectionParent("Bender" .. v97.Name .. "Selectables", v97);
            v97.SelectionGroup = true;
            GuiService:Select(v97);
        end;

        for _, v in ipairs(u95) do
            v.Changed:Connect(function(p99) -- Line: 1131
                -- upvalues: u14 (ref)
                if p99 ~= "Visible" then
                    return;
                end;

                u14();
            end);
        end;
    end;
end;

return u1;