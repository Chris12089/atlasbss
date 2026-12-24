-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;
local u3 = nil;

function u1.GetScreenGui() -- Line: 7
    -- upvalues: u2 (ref), u3 (ref), u1 (copy)
    local LocalPlayer = game:GetService("Players").LocalPlayer;

    if not LocalPlayer then
        return nil;
    end;

    while not u2 do
        u2 = LocalPlayer:WaitForChild("PlayerGui", 5);
    end;

    while not u3 do
        u3 = u2:WaitForChild("ScreenGui", 5);
    end;

    function u1.GetScreenGui() -- Line: 25
        -- upvalues: u3 (ref)
        return u3;
    end;

    return u3;
end;

function u1.GetScreenSize(p4) -- Line: 32
    -- upvalues: u1 (copy)
    local v5 = p4 or u1.GetScreenGui();
    local X = v5.AbsoluteSize.X;
    local Y = v5.AbsoluteSize.Y;

    if Y < X then
        return X, Y;
    end;

    return Y, X;
end;

local u6 = nil;
local u7 = nil;

function u1.GetTileSize(p8) -- Line: 83
    -- upvalues: u6 (ref), u7 (ref), u1 (copy)
    if u6 then
        return u6, u7;
    end;

    local _, v9 = u1.GetScreenSize(p8);
    u6 = 80;
    u7 = 1;

    if v9 < 500 then
        u7 = 50 / u6;
        u6 = 50;
    end;

    return u6, u7;
end;

function u1.GetTileScale() -- Line: 111
    -- upvalues: u1 (copy), u7 (ref)
    u1.GetTileSize();

    return u7;
end;

function u1.ResizeGui(p10, p11, p12) -- Line: 117
    -- upvalues: u1 (copy)
    local _, u13 = u1.GetTileSize(p11);

    if u13 > 0.99 and u13 < 1.01 then
        return;
    end;

    local u14 = p12 or u13;
    local u15 = {};

    local function storeVisibleSettings(p16) -- Line: 129
        -- upvalues: u15 (copy), storeVisibleSettings (copy)
        if p16:IsA("GuiObject") then
            u15[p16] = p16.Visible;
            p16.Visible = true;
        end;

        for _, child in ipairs(p16:GetChildren()) do
            storeVisibleSettings(child);
        end;
    end;

    storeVisibleSettings(p10);

    local function resizeUDim2(p17) -- Line: 143
        -- upvalues: u13 (copy)
        local X = p17.X;
        local Y = p17.Y;

        return UDim2.new(X.Scale, X.Offset * u13, Y.Scale, Y.Offset * u13);
    end;

    local function resizeOffsets(p18) -- Line: 149
        -- upvalues: u14 (copy), resizeOffsets (copy), u13 (copy)
        if p18:FindFirstChild("ScreenScaler") then
            local ScreenScaler = p18.ScreenScaler;
            ScreenScaler.Scale = ScreenScaler.Scale * u14;

            return;
        end;

        for _, child in ipairs(p18:GetChildren()) do
            resizeOffsets(child);
        end;

        if p18:IsA("GuiObject") then
            if not p18:FindFirstChild("SkipResizeSize") then
                local Size = p18.Size;
                local X = Size.X;
                local Y = Size.Y;
                p18.Size = UDim2.new(X.Scale, X.Offset * u13, Y.Scale, Y.Offset * u13);
            end;

            if not p18:FindFirstChild("SkipResizePosition") then
                local Position = p18.Position;
                local X = Position.X;
                local Y = Position.Y;
                p18.Position = UDim2.new(X.Scale, X.Offset * u13, Y.Scale, Y.Offset * u13);
            end;

            if p18:IsA("TextLabel") or p18:IsA("TextButton") then
                p18.TextSize = p18.TextSize * u13;

                return;
            end;

            if p18:IsA("ScrollingFrame") then
                p18.ScrollBarThickness = p18.ScrollBarThickness * u13;
            end;
        else
            if p18:IsA("UICorner") then
                local CornerRadius = p18.CornerRadius;
                p18.CornerRadius = UDim.new(CornerRadius.Scale, CornerRadius.Offset * u13);

                return;
            end;

            if p18:IsA("UIStroke") then
                p18.Thickness = p18.Thickness * u13;

                return;
            end;

            if p18:IsA("UIListLayout") then
                local Padding = p18.Padding;
                p18.Padding = UDim.new(Padding.Scale, Padding.Offset * u13);

                return;
            end;

            if p18:IsA("UIGridLayout") then
                local CellSize = p18.CellSize;
                local X = CellSize.X;
                local Y = CellSize.Y;
                p18.CellSize = UDim2.new(X.Scale, X.Offset * u13, Y.Scale, Y.Offset * u13);
                local CellPadding = p18.CellPadding;
                local X2 = CellPadding.X;
                local Y2 = CellPadding.Y;
                p18.CellPadding = UDim2.new(X2.Scale, X2.Offset * u13, Y2.Scale, Y2.Offset * u13);
            end;
        end;
    end;

    resizeOffsets(p10);

    for i, v in pairs(u15) do
        i.Visible = v;
    end;
end;

function u1.CheckIfMobile() -- Line: 211
    -- upvalues: u1 (copy)
    return u1.GetTileScale() < 0.99;
end;

u1.IsMobile = u1.CheckIfMobile;

return u1;