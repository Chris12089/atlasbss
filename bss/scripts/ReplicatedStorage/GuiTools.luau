-- Decompiled with Potassium's decompiler.

local u1 = {};
UDim2.new(0, 0, 0, 32);
local UDim2_new_ret = UDim2.new(0, 256, 0, 384);
local UDim2_new_ret2 = UDim2.new(0, 256, 0, 64);
local UDim2_new_ret3 = UDim2.new(0, 384, 0, 256);

function u1.GetMenuSize(p2) -- Line: 12
    -- upvalues: UDim2_new_ret (copy)
    return UDim2_new_ret + UDim2.new(0, 0, 0, 0);
end;

local u3 = {};

local function newGuiElem(p4) -- Line: 22
    local Instance_new_ret = Instance.new(p4);
    Instance_new_ret.BorderSizePixel = 2;

    return Instance_new_ret;
end;

local function eSetColor(p5, p6) -- Line: 28
    p5.BackgroundColor3 = p6;
    p5.BorderColor3 = p6:lerp(Color3.new(0, 0, 0), 0.2);
end;

local function eGuiParent(p7) -- Line: 33
    local Parent = p7.Parent;

    while Parent ~= nil do
        if Parent:IsA("GuiObject") then
            return Parent;
        end;

        Parent = Parent.Parent;
    end;

    return nil;
end;

local function ePointToOffsets(p8, p9, p10) -- Line: 49
    local _ = p8.Size;

    return UDim2.new(0, p8.Size.X.Offset * p9, 0, p8.Size.Y.Offset * p10);
end;

local function ePointToPos(p11, p12, p13, p14, p15) -- Line: 57
    local Parent = p11.Parent;

    while true do
        if Parent == nil then
            Parent = nil;
            break;
        end;

        if Parent:IsA("GuiObject") then
            break;
        end;

        Parent = Parent.Parent;
    end;

    if Parent then
        local _ = p11.Size;
        local UDim2_new_ret4 = UDim2.new(0, p11.Size.X.Offset * p12, 0, p11.Size.Y.Offset * p13);
        local _ = Parent.Size;

        return UDim2.new(0, Parent.Size.X.Offset * p14, 0, Parent.Size.Y.Offset * p15) - UDim2_new_ret4;
    end;
end;

function u1.ArrangeCenter(p16, p17) -- Line: 68
    local Parent = p17.Parent;

    while true do
        if Parent == nil then
            Parent = nil;
            break;
        end;

        if Parent:IsA("GuiObject") then
            break;
        end;

        Parent = Parent.Parent;
    end;

    local v18;

    if Parent then
        local _ = p17.Size;
        local UDim2_new_ret4 = UDim2.new(0, p17.Size.X.Offset * 0.5, 0, p17.Size.Y.Offset * 0.5);
        local _ = Parent.Size;
        v18 = UDim2.new(0, Parent.Size.X.Offset * 0.5, 0, Parent.Size.Y.Offset * 0.5) - UDim2_new_ret4;
    else
        v18 = nil;
    end;

    p17.Position = v18;
end;

function u1.ArrangeCenterX(p19, p20) -- Line: 73
    local Parent = p20.Parent;

    while true do
        if Parent == nil then
            Parent = nil;
            break;
        end;

        if Parent:IsA("GuiObject") then
            break;
        end;

        Parent = Parent.Parent;
    end;

    local v21;

    if Parent then
        local _ = p20.Size;
        local UDim2_new_ret4 = UDim2.new(0, p20.Size.X.Offset * 0.5, 0, p20.Size.Y.Offset * 0);
        local _ = Parent.Size;
        v21 = UDim2.new(0, Parent.Size.X.Offset * 0.5, 0, Parent.Size.Y.Offset * 0) - UDim2_new_ret4;
    else
        v21 = nil;
    end;

    p20.Position = UDim2.new(0, v21.X.Offset, 0, p20.Position.Y.Offset);
end;

function u1.ArrangeCenterY(p22, p23) -- Line: 78
    local Parent = p23.Parent;

    while true do
        if Parent == nil then
            Parent = nil;
            break;
        end;

        if Parent:IsA("GuiObject") then
            break;
        end;

        Parent = Parent.Parent;
    end;

    local v24;

    if Parent then
        local _ = p23.Size;
        local UDim2_new_ret4 = UDim2.new(0, p23.Size.X.Offset * 0.5, 0, p23.Size.Y.Offset * 0);
        local _ = Parent.Size;
        v24 = UDim2.new(0, Parent.Size.X.Offset * 0.5, 0, Parent.Size.Y.Offset * 0) - UDim2_new_ret4;
    else
        v24 = nil;
    end;

    p23.Position = UDim2.new(0, p23.Position.X.Offset, 0, v24.Y.Offset);
end;

function u1.ArrangePoints(p25, p26, p27, p28, p29, p30) -- Line: 84
    local Parent = p26.Parent;

    while true do
        if Parent == nil then
            Parent = nil;
            break;
        end;

        if Parent:IsA("GuiObject") then
            break;
        end;

        Parent = Parent.Parent;
    end;

    local v31;

    if Parent then
        local _ = p26.Size;
        local UDim2_new_ret4 = UDim2.new(0, p26.Size.X.Offset * p27, 0, p26.Size.Y.Offset * p28);
        local _ = Parent.Size;
        v31 = UDim2.new(0, Parent.Size.X.Offset * p29, 0, Parent.Size.Y.Offset * p30) - UDim2_new_ret4;
    else
        v31 = nil;
    end;

    p26.Position = v31;
end;

local function menuMakeIsolatedSelfInvisible(p32) -- Line: 94
    p32.Bar.Visible = false;
    p32.Content.Visible = false;
end;

local function menuAddRow(p33, p34) -- Line: 101
    -- upvalues: UDim2_new_ret2 (copy)
    local NumRows = p33.NumRows;
    local Value = NumRows.Value;
    local v35 = 8 + Value * (8 + UDim2_new_ret2.Y.Offset);
    p34.Parent = p33.Content;
    p34.Position = UDim2.new(0, 0, 0, v35);
    NumRows.Value = Value + 1;
end;

local function menuAnimClose(p36) -- Line: 116
    p36:TweenPosition(UDim2.new(-1, 0, 0, 0), "Out", "Quint", 0.15, true);
end;

local function menuAnimOpen(p37) -- Line: 128
    p37:TweenPosition(UDim2.new(0, 0, 0, 0), "Out", "Quint", 0.25, true);
end;

local function menuClose(p38, p39) -- Line: 139
    -- upvalues: menuClose (copy)
    p38.IsOpen.Value = false;

    if p39 then
        p38.Position = UDim2.new(-1, 0, 0, 0);
    else
        p38:TweenPosition(UDim2.new(-1, 0, 0, 0), "Out", "Quint", 0.15, true);
    end;

    local Children = p38.ChildMenus:GetChildren();

    for _, v in pairs(Children) do
        menuClose(v);
    end;
end;

local function menuOpen(p40, p41) -- Line: 156
    -- upvalues: menuClose (copy), u3 (copy)
    p40.IsOpen.Value = true;

    if p41 then
        p40.Position = UDim2.new(0, 0, 0, 0);
    else
        p40:TweenPosition(UDim2.new(0, 0, 0, 0), "Out", "Quint", 0.25, true);
    end;

    local Parent = p40.Parent;
    p40.Parent = nil;
    p40.Parent = Parent;

    if Parent ~= nil and Parent.Name == "ChildMenus" then
        local Children = Parent:GetChildren();

        for _, v in pairs(Children) do
            if v.Name ~= p40.Name then
                v.IsOpen.Value = false;
                v:TweenPosition(UDim2.new(-1, 0, 0, 0), "Out", "Quint", 0.15, true);
                local Children2 = v.ChildMenus:GetChildren();

                for _, v2 in pairs(Children2) do
                    menuClose(v2);
                end;
            end;
        end;
    end;

    local v42 = u3[p40.Name];

    if v42 ~= nil then
        for _, v in ipairs(v42) do
            v();
        end;
    end;
end;

local function menuToggle(p43) -- Line: 192
    -- upvalues: menuClose (copy), menuOpen (copy)
    if not p43.IsOpen.Value then
        menuOpen(p43);

        return;
    end;

    p43.IsOpen.Value = false;
    p43:TweenPosition(UDim2.new(-1, 0, 0, 0), "Out", "Quint", 0.15, true);
    local Children = p43.ChildMenus:GetChildren();

    for _, v in pairs(Children) do
        menuClose(v);
    end;
end;

local function makeMenu(p44, p45) -- Line: 206
    -- upvalues: UDim2_new_ret (copy), UDim2_new_ret2 (copy), menuClose (copy), menuOpen (copy)
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = p44;
    ImageButton.Size = UDim2_new_ret;
    ImageButton.BackgroundTransparency = 1;
    local IntValue = Instance.new("IntValue");
    IntValue.Name = "NumRows";
    IntValue.Value = 0;
    IntValue.Parent = ImageButton;
    local Folder = Instance.new("Folder");
    Folder.Name = "ChildMenus";
    local Folder2 = Instance.new("Folder");
    Folder2.Name = "ChildTabs";
    local BoolValue = Instance.new("BoolValue");
    BoolValue.Name = "IsOpen";
    BoolValue.Value = true;
    BoolValue.Parent = ImageButton;
    local BoolValue2 = Instance.new("BoolValue");
    BoolValue2.Name = "IsMenu";
    BoolValue2.Value = true;
    BoolValue2.Parent = ImageButton;
    local TextButton = Instance.new("TextButton");
    TextButton.BorderSizePixel = 2;
    TextButton.Name = "Bar";
    TextButton.BackgroundColor3 = p45;
    TextButton.BorderColor3 = p45:lerp(Color3.new(0, 0, 0), 0.2);
    TextButton.Size = UDim2_new_ret2;
    TextButton.Parent = ImageButton;
    TextButton.Position = UDim2.new(0, 0, 0, 0);
    TextButton.Text = p44;
    TextButton.AutoButtonColor = false;
    TextButton.MouseButton1Click:Connect(function(p46) -- Line: 246
        -- upvalues: ImageButton (copy), menuClose (ref), menuOpen (ref)
        local v47 = ImageButton;

        if not v47.IsOpen.Value then
            menuOpen(v47);

            return;
        end;

        v47.IsOpen.Value = false;
        v47:TweenPosition(UDim2.new(-1, 0, 0, 0), "Out", "Quint", 0.15, true);
        local Children = v47.ChildMenus:GetChildren();

        for _, v in pairs(Children) do
            menuClose(v);
        end;
    end);
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.BorderSizePixel = 2;
    ScrollingFrame.Name = "Content";
    local v48 = p45:lerp(Color3.new(0, 0, 0), 0.2);
    ScrollingFrame.BackgroundColor3 = v48;
    ScrollingFrame.BorderColor3 = v48:lerp(Color3.new(0, 0, 0), 0.2);
    ScrollingFrame.Size = UDim2.new(0, UDim2_new_ret.Width.Offset, 0, UDim2_new_ret.Height.Offset - UDim2_new_ret2.Height.Offset);
    ScrollingFrame.CanvasSize = UDim2_new_ret;
    ScrollingFrame.Parent = ImageButton;
    ScrollingFrame.Position = UDim2.new(0, 0, 0, UDim2_new_ret2.Y.Offset);
    ScrollingFrame.BackgroundTransparency = 0;
    Folder2.Parent = ImageButton;
    Folder.Parent = ImageButton;

    return ImageButton;
end;

local function addChildMenu(p49, u50) -- Line: 268
    -- upvalues: menuClose (copy), menuOpen (copy)
    local ChildMenus = p49.ChildMenus;
    local v51 = #ChildMenus:GetChildren();
    u50.Parent = ChildMenus;
    u50.Position = UDim2.new(0, 0, 0, 0);
    local ImageButton = Instance.new("ImageButton");
    ImageButton.BorderSizePixel = 0;
    ImageButton.Size = UDim2.new(0, 64, 0, 64);
    ImageButton.BackgroundColor3 = u50.Bar.BackgroundColor3;
    ImageButton.Parent = p49.ChildTabs;
    ImageButton.Position = UDim2.new(0, 0, 0, v51 * 64);
    ImageButton.MouseButton1Click:Connect(function(p52) -- Line: 286
        -- upvalues: u50 (copy), menuClose (ref), menuOpen (ref)
        local v53 = u50;

        if not v53.IsOpen.Value then
            menuOpen(v53);

            return;
        end;

        v53.IsOpen.Value = false;
        v53:TweenPosition(UDim2.new(-1, 0, 0, 0), "Out", "Quint", 0.15, true);
        local Children = v53.ChildMenus:GetChildren();

        for _, v in pairs(Children) do
            menuClose(v);
        end;
    end);
    menuClose(u50, true);
end;

function u1.MakeMenu(p54, p55, p56) -- Line: 292
    -- upvalues: makeMenu (copy)
    return makeMenu(p55, p56);
end;

function u1.MenuAddRow(p57, p58, p59) -- Line: 296
    -- upvalues: UDim2_new_ret2 (copy)
    local NumRows = p58.NumRows;
    local Value = NumRows.Value;
    local v60 = 8 + Value * (8 + UDim2_new_ret2.Y.Offset);
    p59.Parent = p58.Content;
    p59.Position = UDim2.new(0, 0, 0, v60);
    NumRows.Value = Value + 1;
end;

function u1.MenuAddChild(p61, p62, p63) -- Line: 300
    -- upvalues: addChildMenu (copy)
    addChildMenu(p62, p63);
end;

function u1.MenuMakeIsolatedSelfInvisible(p64, p65) -- Line: 304
    p65.Bar.Visible = false;
    p65.Content.Visible = false;
end;

local function getMenus() -- Line: 310
    return game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Menus");
end;

function u1.GetMenus(p66) -- Line: 318
    return game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Menus");
end;

function u1.GetMenu(p67, p68) -- Line: 322
    return game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Menus").ChildMenus:FindFirstChild(p68);
end;

function u1.ToggleMenu(p69, p70) -- Line: 327
    -- upvalues: u1 (copy), menuClose (copy), menuOpen (copy)
    local Menu = u1:GetMenu(p70);

    if Menu then
        if Menu.IsOpen.Value then
            Menu.IsOpen.Value = false;
            Menu:TweenPosition(UDim2.new(-1, 0, 0, 0), "Out", "Quint", 0.15, true);
            local Children = Menu.ChildMenus:GetChildren();

            for _, v in pairs(Children) do
                menuClose(v);
            end;

            return;
        end;

        menuOpen(Menu);
    end;
end;

function u1.OnMenuOpen(p71, p72, p73) -- Line: 335
    -- upvalues: u3 (copy)
    if u3[p72] == nil then
        u3[p72] = {};
    end;

    table.insert(u3[p72], p73);
end;

local function makeShop(p74, p75) -- Line: 347
    -- upvalues: UDim2_new_ret3 (copy), UDim2_new_ret (copy), UDim2_new_ret2 (copy), menuClose (copy), menuOpen (copy)
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "ShopGui";
    ImageButton.Size = UDim2_new_ret3;
    ImageButton.BackgroundTransparency = 1;
    local ImageButton2 = Instance.new("ImageButton");
    ImageButton2.Name = p74;
    ImageButton2.Size = UDim2_new_ret;
    ImageButton2.BackgroundTransparency = 1;
    local TextButton = Instance.new("TextButton");
    TextButton.BorderSizePixel = 2;
    TextButton.Name = "Bar";
    TextButton.BackgroundColor3 = p75;
    TextButton.BorderColor3 = p75:lerp(Color3.new(0, 0, 0), 0.2);
    TextButton.Size = UDim2_new_ret2;
    TextButton.Parent = ImageButton2;
    TextButton.Position = UDim2.new(0, 0, 0, 0);
    TextButton.Text = p74;
    TextButton.AutoButtonColor = false;
    TextButton.MouseButton1Click:Connect(function(p76) -- Line: 377
        -- upvalues: ImageButton2 (copy), menuClose (ref), menuOpen (ref)
        local v77 = ImageButton2;

        if not v77.IsOpen.Value then
            menuOpen(v77);

            return;
        end;

        v77.IsOpen.Value = false;
        v77:TweenPosition(UDim2.new(-1, 0, 0, 0), "Out", "Quint", 0.15, true);
        local Children = v77.ChildMenus:GetChildren();

        for _, v in pairs(Children) do
            menuClose(v);
        end;
    end);
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.BorderSizePixel = 2;
    ScrollingFrame.Name = "Content";
    local v78 = p75:lerp(Color3.new(0, 0, 0), 0.2);
    ScrollingFrame.BackgroundColor3 = v78;
    ScrollingFrame.BorderColor3 = v78:lerp(Color3.new(0, 0, 0), 0.2);
    ScrollingFrame.Size = UDim2.new(0, UDim2_new_ret.Width.Offset, 0, UDim2_new_ret.Height.Offset - UDim2_new_ret2.Height.Offset);
    ScrollingFrame.CanvasSize = UDim2_new_ret;
    ScrollingFrame.Parent = ImageButton2;
    ScrollingFrame.Position = UDim2.new(0, 0, 0, UDim2_new_ret2.Y.Offset);
    ScrollingFrame.BackgroundTransparency = 0;
    childTabs.Parent = ImageButton2;
    children.Parent = ImageButton2;

    return ImageButton2;
end;

return u1;