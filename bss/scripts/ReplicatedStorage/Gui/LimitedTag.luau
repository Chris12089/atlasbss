-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local u1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local TweenInfo_new_ret = TweenInfo.new(0.45, Enum.EasingStyle.Linear);
local u2 = {};
local u3 = nil;
local u4 = 0;

local function prototype() -- Line: 67
    -- upvalues: ReplicatedStorage (copy)
    return ReplicatedStorage.Gui.StickerMenus.StickerInfoBox.StickerInfoBox.BoxGenInfo.BoxTags.ProtoTagLimited;
end;

local function inView(p5) -- Line: 72
    if not p5:IsDescendantOf(game) then
        return false;
    end;

    local v6 = p5;
    local v7 = false;

    while p5 do
        if p5:IsA("GuiObject") then
            if not p5.Visible then
                return false;
            end;
        elseif p5:IsA("LayerCollector") then
            v7 = p5.Enabled;
            break;
        end;

        p5 = p5.Parent;
    end;

    if not v7 then
        return false;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        local AbsolutePosition = v6.AbsolutePosition;
        local AbsoluteSize = v6.AbsoluteSize;
        local ViewportSize = workspace_CurrentCamera.ViewportSize;

        if AbsolutePosition.X + AbsoluteSize.X < 0 or (AbsolutePosition.Y + AbsoluteSize.Y < 0 or (AbsolutePosition.X > ViewportSize.X or AbsolutePosition.Y > ViewportSize.Y)) then
            return false;
        end;
    end;

    return true;
end;

local function makeGlimmer(p8) -- Line: 104
    -- upvalues: Color3_fromRGB_ret (copy), TweenService (copy), TweenInfo_new_ret (copy)
    local Glimmer = p8:FindFirstChild("Glimmer");

    if Glimmer then
        Glimmer:Destroy();
    end;

    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "Glimmer";
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.BorderSizePixel = 0;
    CanvasGroup.Size = UDim2.new(1, 0, 1, 0);
    CanvasGroup.ZIndex = 4;
    CanvasGroup.Visible = false;
    local v9 = p8:FindFirstChildWhichIsA("UICorner");

    if v9 then
        v9:Clone().Parent = CanvasGroup;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Stripe";
    Frame.BackgroundColor3 = Color3_fromRGB_ret;
    Frame.BackgroundTransparency = 0;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.new(1, 0, 1, 0);
    Frame.Parent = CanvasGroup;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 20;
    UIGradient.Offset = Vector2.new(-1, 0);
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.32999999999999996, 1),
        NumberSequenceKeypoint.new(0.5, 0.2),
        NumberSequenceKeypoint.new(0.67, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
    UIGradient.Parent = Frame;
    CanvasGroup.Parent = p8;
    local v10 = TweenService:Create(UIGradient, TweenInfo_new_ret, {
        Offset = Vector2.new(1, 0)
    });
    v10.Completed:Connect(function(p11) -- Line: 155
        -- upvalues: CanvasGroup (copy)
        if p11 == Enum.PlaybackState.Completed then
            CanvasGroup.Visible = false;
        end;
    end);

    return {
        Showing = false,
        NextAt = 0,
        Glimmer = CanvasGroup,
        Gradient = UIGradient,
        Sweep = v10
    };
end;

local function step(p12) -- Line: 165
    -- upvalues: u2 (copy), u3 (ref), u4 (ref), inView (copy)
    if next(u2) == nil then
        u3:Disconnect();
        u3 = nil;

        return;
    end;

    u4 = u4 + p12;

    if u4 < 0.1 then
        return;
    end;

    u4 = 0;
    local os_clock_ret = os.clock();

    for i, v in pairs(u2) do
        if inView(i) then
            v.OutSince = nil;

            if v.Showing then
                if v.NextAt <= os_clock_ret then
                    v.NextAt = os_clock_ret + 3.5;
                    v.Gradient.Offset = Vector2.new(-1, 0);
                    v.Glimmer.Visible = true;
                    v.Sweep:Play();
                end;
            else
                v.Showing = true;
                v.NextAt = os_clock_ret + 0.5;
            end;
        else
            v.Showing = false;

            if i:IsDescendantOf(game) then
                v.OutSince = nil;
            else
                v.OutSince = v.OutSince or os_clock_ret;

                if os_clock_ret - v.OutSince >= 60 then
                    u2[i] = nil;
                end;
            end;
        end;
    end;
end;

function u1.Gleam(p13) -- Line: 222
    -- upvalues: u2 (copy), makeGlimmer (copy), u3 (ref), u4 (ref), RunService (copy), step (copy)
    if typeof(p13) ~= "Instance" or not p13:IsA("GuiObject") then
        return;
    end;

    if u2[p13] then
        return;
    end;

    u2[p13] = makeGlimmer(p13);

    if not u3 then
        u4 = 0;
        u3 = RunService.Heartbeat:Connect(step);
    end;
end;

function u1.New() -- Line: 240
    -- upvalues: ReplicatedStorage (copy), u1 (copy)
    local v14 = ReplicatedStorage.Gui.StickerMenus.StickerInfoBox.StickerInfoBox.BoxGenInfo.BoxTags.ProtoTagLimited:Clone();
    v14.Name = "LimitedTag";
    v14.AnchorPoint = Vector2.new(0, 0);
    v14.Position = UDim2.new(0, 0, 0, 0);
    v14.Visible = true;
    u1.Gleam(v14);

    return v14;
end;

return u1;