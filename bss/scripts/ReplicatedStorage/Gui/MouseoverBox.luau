-- Decompiled with Potassium's decompiler.

local u1 = {};
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local TextService = game:GetService("TextService");
local u2 = ScreenInfo.CheckIfMobile();
local TileScale = ScreenInfo.GetTileScale();
local Translate = require(game.ReplicatedStorage.Translate);
local math_floor_ret = math.floor(16 * TileScale + 0.5);
local math_max_ret = math.max(8, math_floor_ret);
local math_min_ret = math.min(math_max_ret, 8);
local math_floor_ret2 = math.floor(10 * TileScale + 0.5);
local math_max_ret2 = math.max(4, math_floor_ret2);
local math_floor_ret3 = math.floor(2 * TileScale + 0.5);
local math_max_ret3 = math.max(1, math_floor_ret3);
local u3 = u2 and 0 or 14;
local TextLabel = Instance.new("TextLabel");
TextLabel.Name = "MouseoverBox";
TextLabel.BackgroundColor3 = Color3.new(0, 0, 0);
TextLabel.BackgroundTransparency = 0.2;
TextLabel.Size = UDim2.new(0, 256 * TileScale, 0, 256 * TileScale);
TextLabel.Font = script.Parent:WaitForChild("DefaultFont").Value;
TextLabel.TextSize = math_max_ret;
TextLabel.TextWrapped = true;
TextLabel.AnchorPoint = Vector2.new(0, 0);
TextLabel.TextColor3 = Color3.new(1, 1, 1);
TextLabel.Visible = false;
TextLabel.AutoLocalize = false;
local UIPadding = Instance.new("UIPadding");
UIPadding.PaddingLeft = UDim.new(0, math_max_ret2);
UIPadding.PaddingRight = UDim.new(0, math_max_ret2);
UIPadding.PaddingTop = UDim.new(0, math_max_ret3);
UIPadding.PaddingBottom = UDim.new(0, math_max_ret3);
UIPadding.Parent = TextLabel;
local UICorner = Instance.new("UICorner");
local UDim_new = UDim.new;
local math_floor_ret4 = math.floor(3 * TileScale + 0.5);
UICorner.CornerRadius = UDim_new(0, (math.max(2, math_floor_ret4)));
UICorner.Parent = TextLabel;
local u4 = nil;

local function getMouse() -- Line: 109
    return game:GetService("Players").LocalPlayer:GetMouse();
end;

local function isBehindAWindow(p5) -- Line: 131
    -- upvalues: u4 (ref)
    if u4 == nil then
        return false;
    end;

    local Parent = u4.Parent;

    if Parent == nil then
        return false;
    end;

    local Mouse = game:GetService("Players").LocalPlayer:GetMouse();
    local GuiObjectsAtPosition = Parent:GetGuiObjectsAtPosition(Mouse.X, Mouse.Y);

    for _, v in ipairs(GuiObjectsAtPosition) do
        if v == p5 or v:IsDescendantOf(p5) then
            return false;
        end;

        if v:GetAttribute("BlocksHover") == true and not p5:IsDescendantOf(v) then
            return true;
        end;
    end;

    return false;
end;

local function measure(p6, p7, p8) -- Line: 170
    -- upvalues: TextService (copy), TextLabel (copy)
    return TextService:GetTextSize(p6, p7, TextLabel.Font, Vector2.new(p8, 100000));
end;

local function narrowestWidth(p9, p10, p11, p12, p13) -- Line: 175
    -- upvalues: TextService (copy), TextLabel (copy)
    while p12 - p11 > 2 do
        local math_floor_ret5 = math.floor((p11 + p12) / 2);

        if TextService:GetTextSize(p9, p10, TextLabel.Font, Vector2.new(math_floor_ret5, 100000)).Y <= p13 then
            p12 = math_floor_ret5;
            math_floor_ret5 = p11;
        end;

        p11 = math_floor_ret5;
    end;

    return p12;
end;

local function tidyText(p14) -- Line: 196
    local string_gsub_ret = string.gsub(tostring(p14), "[ \t]*\n[ \t]*", "\n");

    return string.match(string_gsub_ret, "^%s*(.-)%s*$");
end;

local function fitTextAtSize(p15, p16, p17, p18, p19) -- Line: 203
    -- upvalues: TextService (copy), TextLabel (copy), narrowestWidth (copy)
    local TextSize = TextService:GetTextSize(p15, p16, TextLabel.Font, Vector2.new(100000, 100000));

    if p17 < TextSize.X then
        local TextSize2 = TextService:GetTextSize(p15, p16, TextLabel.Font, Vector2.new(p17, 100000));
        local v20;

        if TextSize2.Y <= p19 then
            v20 = narrowestWidth(p15, p16, math.floor(p17 / 3), p17, TextSize2.Y);
        else
            if TextService:GetTextSize(p15, p16, TextLabel.Font, Vector2.new(p18, 100000)).Y > p19 then
                return nil;
            end;

            v20 = narrowestWidth(p15, p16, p17, p18, p19);
        end;

        TextSize = TextService:GetTextSize(p15, p16, TextLabel.Font, Vector2.new(v20, 100000));
    end;

    if p19 < TextSize.Y then
        return nil;
    end;

    return TextSize;
end;

local function fitText(p21, p22) -- Line: 247
    -- upvalues: math_max_ret2 (copy), math_max_ret3 (copy), u3 (copy), math_max_ret (copy), fitTextAtSize (copy), math_min_ret (copy), TextService (copy), TextLabel (copy)
    local math_max_ret4 = math.max(1, p22.X - 8 - math_max_ret2 * 2 - 2);
    local math_max_ret5 = math.max(1, p22.Y - 8 - math_max_ret3 * 2);
    local v23 = math.floor(p22.X / 2) - 4 - u3 - math_max_ret2 * 2 - 2;
    local math_clamp_ret = math.clamp(v23, 1, math_max_ret4);
    local v24 = math_max_ret;
    local v25 = fitTextAtSize(p21, v24, math_clamp_ret, math_max_ret4, math_max_ret5);

    while not v25 and math_min_ret < v24 do
        v24 = v24 - 1;
        v25 = fitTextAtSize(p21, v24, math_clamp_ret, math_max_ret4, math_max_ret5);
    end;

    if v25 then
        return {
            Scaled = false,
            Width = math.ceil(v25.X) + 2,
            Height = math.ceil(v25.Y),
            TextSize = v24
        };
    end;

    local v26 = {
        Scaled = true
    };
    local X = TextService:GetTextSize(p21, v24, TextLabel.Font, Vector2.new(100000, 100000)).X;
    local v27 = math.ceil(X) + 2;
    v26.Width = math.min(math_max_ret4, v27);
    v26.Height = math_max_ret5;
    v26.TextSize = v24;

    return v26;
end;

local u28 = nil;
local u29 = nil;
local u30 = nil;
local u31 = nil;
local u32 = nil;
local u33 = nil;
local u34 = nil;
local u35 = false;
local u36 = 0;
local u37 = 0;

local function placeBox() -- Line: 309
    -- upvalues: u4 (ref), u36 (ref), u3 (copy), u37 (ref), TextLabel (copy)
    local Mouse = game:GetService("Players").LocalPlayer:GetMouse();
    local X = Mouse.X;
    local Y = Mouse.Y;
    local AbsoluteSize = u4.AbsoluteSize;
    local v38 = AbsoluteSize.Y * 0.5 < Y;

    if AbsoluteSize.X * 0.5 < X then
        X = X - u36;
    elseif not v38 then
        X = X + u3;
    end;

    if v38 then
        Y = Y - u37;
    end;

    local math_max_ret4 = math.max(4, AbsoluteSize.X - 4 - u36);
    local math_clamp_ret = math.clamp(X, 4, math_max_ret4);
    local math_max_ret5 = math.max(4, AbsoluteSize.Y - 4 - u37);
    local math_clamp_ret2 = math.clamp(Y, 4, math_max_ret5);
    TextLabel.Position = UDim2.new(0, math.floor(math_clamp_ret), 0, (math.floor(math_clamp_ret2)));
end;

local function updateText() -- Line: 348
    -- upvalues: u29 (ref), u1 (copy), Translate (copy), u30 (ref), u31 (ref), u32 (ref), TextLabel (copy), u4 (ref), u33 (ref), u34 (ref), fitText (copy), u35 (ref), u36 (ref), math_max_ret2 (copy), u37 (ref), math_max_ret3 (copy), UIPadding (copy), placeBox (copy)
    local v39 = type(u29);
    local v40 = nil;

    if v39 == "string" then
        v40 = u29;
    elseif v39 == "function" then
        v40 = u29();
    end;

    if v40 == nil then
        u1.Hide();

        return;
    end;

    local v41 = Translate(v40, u30);

    if v41 ~= u31 then
        u31 = v41;
        local string_gsub_ret = string.gsub(tostring(v41), "[ \t]*\n[ \t]*", "\n");
        u32 = string.match(string_gsub_ret, "^%s*(.-)%s*$");
    end;

    local v42 = u32;

    if v42 == "" then
        TextLabel.Visible = false;

        return;
    end;

    local AbsoluteSize = u4.AbsoluteSize;

    if v42 == u33 and AbsoluteSize == u34 then
        if not u35 then
            local v43 = math.ceil(TextLabel.TextBounds.Y) + math_max_ret3 * 2;

            if u37 < v43 and v43 <= AbsoluteSize.Y - 8 then
                u37 = v43;
                TextLabel.Size = UDim2.new(0, u36, 0, u37);
            end;
        end;
    else
        local v44 = fitText(v42, AbsoluteSize);
        u33 = v42;
        u34 = AbsoluteSize;
        u35 = v44.Scaled;
        u36 = v44.Width + math_max_ret2 * 2;
        u37 = v44.Height + math_max_ret3 * 2;
        TextLabel.Text = v42;
        TextLabel.TextScaled = v44.Scaled;
        TextLabel.TextSize = v44.TextSize;
        local v45 = v44.Scaled and 0 or math.ceil(v44.TextSize * 1);
        UIPadding.PaddingTop = UDim.new(0, math_max_ret3 - v45);
        UIPadding.PaddingBottom = UDim.new(0, math_max_ret3 - v45);
        TextLabel.Size = UDim2.new(0, u36, 0, u37);
    end;

    placeBox();
    TextLabel.Visible = true;
end;

function u1.Show(p46, p47, p48, p49, p50) -- Line: 421
    -- upvalues: u4 (ref), u28 (ref), u29 (ref), u30 (ref), updateText (copy)
    if u4 == nil then
        return;
    end;

    u28 = p48;
    u29 = p49;
    u30 = p50;
    updateText();
end;

function u1.Move(p51, p52, p53, p54, p55) -- Line: 429
    -- upvalues: u4 (ref), u28 (ref), u1 (copy), TextLabel (copy), placeBox (copy)
    if u4 == nil then
        return;
    end;

    if u28 == p53 then
        if TextLabel.Visible then
            placeBox();
        end;

        return;
    end;

    u1.Show(p51, p52, p53, p54, p55);
end;

function u1.Hide(p56) -- Line: 440
    -- upvalues: u4 (ref), u28 (ref), u29 (ref), u30 (ref), TextLabel (copy)
    if u4 == nil then
        return;
    end;

    u28 = nil;
    u29 = nil;
    u30 = nil;
    TextLabel.Visible = false;
end;

function u1.Register(u57, u58, u59) -- Line: 455
    -- upvalues: isBehindAWindow (copy), u1 (copy), u28 (ref), u2 (copy)
    local u60 = false;
    local v63 = u57.MouseEnter:connect(function(p61, p62) -- Line: 462
        -- upvalues: u60 (ref), isBehindAWindow (ref), u57 (copy), u1 (ref), u58 (copy), u59 (copy)
        if u60 then
            return;
        end;

        if isBehindAWindow(u57) then
            return;
        end;

        u1.Show(p61, p62, u57, u58, u59);
    end);
    local v66 = u57.MouseMoved:connect(function(p64, p65) -- Line: 469
        -- upvalues: u60 (ref), isBehindAWindow (ref), u57 (copy), u28 (ref), u1 (ref), u58 (copy), u59 (copy)
        if u60 then
            return;
        end;

        if isBehindAWindow(u57) then
            if u28 == u57 then
                u1.Hide(u57);
            end;

            return;
        end;

        u1.Move(p64, p65, u57, u58, u59);
    end);
    local v69 = u57.MouseLeave:connect(function(p67, p68) -- Line: 479
        -- upvalues: u1 (ref), u57 (copy)
        u1.Hide(u57);
    end);
    local u70 = (u57:IsA("ImageButton") or u57:IsA("TextButton")) and {
        v63,
        v66,
        v69,
        (u57.MouseButton1Up:connect(function() -- Line: 485
            -- upvalues: u60 (ref), u2 (ref), u1 (ref), u57 (copy)
            if u60 then
                return;
            end;

            u60 = true;

            if u2 then
                task.wait(0.75);
            end;

            u1.Hide(u57);

            if not u2 then
                task.wait(0.5);
            end;

            u60 = false;
        end))
    } or { v63, v66, v69 };
    u57.Destroying:Connect(function() -- Line: 498
        -- upvalues: u70 (ref), u57 (copy), u28 (ref), u1 (ref)
        for _, v in ipairs(u70) do
            v:Disconnect();
        end;

        if u57 == u28 then
            u1.Hide();
        end;
    end);

    return u70;
end;

function u1.Init() -- Line: 511
    -- upvalues: u4 (ref), TextLabel (copy), u28 (ref), updateText (copy)
    u4 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui");
    TextLabel.Parent = u4;
    task.spawn(function() -- Line: 521
        -- upvalues: u28 (ref), updateText (ref)
        while task.wait() do
            if u28 ~= nil then
                updateText();
            end;
        end;
    end);
end;

return u1;