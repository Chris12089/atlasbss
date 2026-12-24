-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local Color3_fromRGB_ret = Color3.fromRGB(0, 0, 0);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 255, 255);

function u1.new(p2, p3, p4, p5) -- Line: 9
    -- upvalues: u1 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy)
    local v6 = setmetatable({}, u1);
    local v7 = p5 or {};
    local v8 = v7.FillColor or Color3_fromRGB_ret2;
    local v9 = v7.BackgroundColor or Color3_fromRGB_ret;
    local v10 = v7.Transparency or 0;
    local Frame = Instance.new("Frame");
    Frame.Name = "RadialTimer";
    Frame.Parent = p2;
    Frame.BackgroundTransparency = 1;
    Frame.Position = p3 or UDim2.new(0, 0, 0, 0);
    Frame.Size = p4 or UDim2.new(1, 0, 1, 0);
    Frame.SizeConstraint = Enum.SizeConstraint.RelativeYY;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Background";
    Frame2.Parent = Frame;
    Frame2.BackgroundColor3 = v9;
    Frame2.BackgroundTransparency = v10;
    Frame2.Size = UDim2.new(1, 0, 1, 0);
    Frame2.BorderSizePixel = 0;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(1, 0);
    UICorner.Parent = Frame2;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "RightClip";
    Frame3.Parent = Frame2;
    Frame3.BackgroundTransparency = 1;
    Frame3.ClipsDescendants = true;
    Frame3.Size = UDim2.new(0.5, 0, 1, 0);
    Frame3.Position = UDim2.new(0.5, 0, 0, 0);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Spinner";
    Frame4.Parent = Frame3;
    Frame4.BackgroundColor3 = v8;
    Frame4.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame4.Position = UDim2.new(0, 0, 0.5, 0);
    Frame4.Size = UDim2.new(2, 0, 1, 0);
    Frame4.BorderSizePixel = 0;
    Frame4.Rotation = 0;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0.5, 0);
    UICorner2.Parent = Frame4;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Parent = Frame4;
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 1),
        NumberSequenceKeypoint.new(0.501, v10),
        NumberSequenceKeypoint.new(1, v10)
    });
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "LeftClip";
    Frame5.Parent = Frame2;
    Frame5.BackgroundTransparency = 1;
    Frame5.ClipsDescendants = true;
    Frame5.Size = UDim2.new(0.5, 0, 1, 0);
    Frame5.Position = UDim2.new(0, 0, 0, 0);
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Spinner";
    Frame6.Parent = Frame5;
    Frame6.BackgroundColor3 = v8;
    Frame6.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame6.Position = UDim2.new(1, 0, 0.5, 0);
    Frame6.Size = UDim2.new(2, 0, 1, 0);
    Frame6.BorderSizePixel = 0;
    Frame6.Rotation = 0;
    local UICorner3 = Instance.new("UICorner");
    UICorner3.CornerRadius = UDim.new(0.5, 0);
    UICorner3.Parent = Frame6;
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Parent = Frame6;
    UIGradient2.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, v10),
        NumberSequenceKeypoint.new(0.5, v10),
        NumberSequenceKeypoint.new(0.501, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "TimeLabel";
    TextLabel.Parent = Frame2;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Size = UDim2.new(0.8, 0, 0.8, 0);
    TextLabel.Position = UDim2.new(0.1, 0, 0.1, 0);
    TextLabel.Font = Enum.Font.Highway;
    TextLabel.Text = "...";
    TextLabel.TextColor3 = Color3.new(1, 1, 1);
    TextLabel.TextStrokeTransparency = 0.5;
    TextLabel.TextScaled = true;
    TextLabel.ZIndex = 5;
    v6.Container = Frame;
    v6.RightSpinner = Frame4;
    v6.LeftSpinner = Frame6;
    v6.RightGradient = UIGradient;
    v6.LeftGradient = UIGradient2;
    v6.Label = TextLabel;

    return v6;
end;

function u1.Update(p11, p12, p13) -- Line: 133
    local math_clamp_ret = math.clamp(p12, 0, 1);
    local v14 = math_clamp_ret > 0.99 and 1 or math_clamp_ret;

    if v14 > 0.5 then
        p11.RightSpinner.Visible = true;
        p11.LeftGradient.Rotation = 0;
        p11.RightGradient.Rotation = (1 - v14) * 2 * 180;
    else
        p11.RightSpinner.Visible = false;
        p11.RightGradient.Rotation = 180;
        p11.LeftGradient.Rotation = (0.5 - v14) * 2 * 180;
    end;

    if p13 then
        local Label = p11.Label;
        local math_ceil_ret = math.ceil(p13);
        Label.Text = tostring(math_ceil_ret);
    end;
end;

function u1.SetVisible(p15, p16) -- Line: 162
    p15.Container.Visible = p16;
end;

function u1.Destroy(p17) -- Line: 166
    if p17.Container then
        p17.Container:Destroy();
    end;

    p17.Container = nil;
    p17.RightSpinner = nil;
    p17.LeftSpinner = nil;
    p17.RightGradient = nil;
    p17.LeftGradient = nil;
    p17.Label = nil;
end;

return u1;