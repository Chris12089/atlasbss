-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local _ = UserSettings().GameSettings;
local script_Parent = require(script.Parent);
local v1 = {};
local u2 = false;

while not Players.LocalPlayer do
    Players.PlayerAdded:wait();
end;

local LocalPlayer = Players.LocalPlayer;
local u3 = nil;
local u4 = false;
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = {};
local u9 = nil;
local u10 = nil;
local u11 = nil;
local u12 = nil;
local u13 = nil;
local u14 = nil;
local u15 = nil;
local u16 = Vector3.new(0, 0, 0);
local u17 = true;
local u18 = { 0.10999999999999999, 0.30000000000000004, 0.4, 0.5, 0.6, 0.7, 0.75 };
local u19 = #u18;
local u20 = false;
local u21 = false;
local u22 = nil;
local u23 = nil;
local u24 = 0.3;
local u25 = 0.5;
local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut);

local function isDynamicThumbstickEnabled() -- Line: 85
    -- upvalues: u10 (ref)
    return u10 and u10.Visible;
end;

local function enableAutoJump(p26) -- Line: 89
    -- upvalues: u10 (ref), LocalPlayer (copy), u4 (ref)
    if p26 then
        if u10 and u10.Visible then
            u4 = p26.AutoJumpEnabled == false and LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice;
            p26.AutoJumpEnabled = true;
        end;
    end;
end;

local function onCharacterAdded(p27) -- Line: 99
    -- upvalues: LocalPlayer (copy), u3 (ref), u10 (ref), u4 (ref)
    for _, child in ipairs(LocalPlayer.Character:GetChildren()) do
        if child:IsA("Tool") then
            u3 = child;
        end;
    end;

    p27.ChildAdded:Connect(function(p28) -- Line: 105
        -- upvalues: u3 (ref), u10 (ref), LocalPlayer (ref), u4 (ref)
        if p28:IsA("Tool") then
            u3 = p28;

            return;
        end;

        if p28:IsA("Humanoid") and p28 then
            if u10 and u10.Visible then
                u4 = p28.AutoJumpEnabled == false and LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice;
                p28.AutoJumpEnabled = true;
            end;
        end;
    end);
    p27.ChildRemoved:Connect(function(p29) -- Line: 112
        -- upvalues: u3 (ref)
        if p29:IsA("Tool") and p29 == u3 then
            u3 = nil;
        end;
    end);
    local v30 = p27:FindFirstChildOfClass("Humanoid");

    if v30 and v30 then
        if u10 and u10.Visible then
            u4 = v30.AutoJumpEnabled == false and LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice;
            v30.AutoJumpEnabled = true;
        end;
    end;
end;

LocalPlayer.CharacterAdded:Connect(onCharacterAdded);

if LocalPlayer.Character then
    onCharacterAdded(LocalPlayer.Character);
end;

function v1.Enable(p31) -- Line: 134
    -- upvalues: u2 (ref), u10 (ref), script_Parent (copy), LocalPlayer (copy), u4 (ref)
    u2 = true;
    u10.Visible = true;
    local Humanoid = script_Parent:GetHumanoid();

    if Humanoid then
        if u10 and u10.Visible then
            u4 = Humanoid.AutoJumpEnabled == false and LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice;
            Humanoid.AutoJumpEnabled = true;
        end;
    end;
end;

function v1.Disable(p32) -- Line: 141
    -- upvalues: u2 (ref), u4 (ref), script_Parent (copy), u10 (ref), u11 (ref)
    u2 = false;
    local v33 = u4 and script_Parent:GetHumanoid();

    if v33 then
        v33.AutoJumpEnabled = false;
    end;

    u10.Visible = false;
    u11();
end;

function v1.GetInputObject(p34) -- Line: 153
    -- upvalues: u9 (ref)
    return u9;
end;

function v1.Create(p35, p36) -- Line: 157
    -- upvalues: u10 (ref), u12 (ref), u13 (ref), u15 (ref), u14 (ref), u5 (ref), u6 (ref), u7 (ref), u19 (copy), u8 (copy), u18 (copy), u9 (ref), u17 (ref), TweenService (copy), TweenInfo_new_ret (copy), u24 (ref), u25 (ref), u22 (ref), script_Parent (copy), u16 (ref), LocalPlayer (copy), u21 (ref), u20 (ref), UserInputService (copy), u11 (ref), RunService (copy), u23 (ref), GuiService (copy)
    if u10 then
        u10:Destroy();
        u10 = nil;

        if u12 then
            u12:disconnect();
            u12 = nil;
        end;

        if u13 then
            u13:disconnect();
            u13 = nil;
        end;

        if u15 then
            u15:disconnect();
            u15 = nil;
        end;

        if u14 then
            u14:disconnect();
            u14 = nil;
        end;
    end;

    local u37 = 45;
    local u38 = 20;
    local u39 = 10;
    local u40 = u39 + 4;
    local u41 = 2;
    local u42 = 50;
    local AbsoluteSize = p36.AbsoluteSize;

    if math.min(AbsoluteSize.x, AbsoluteSize.y) > 500 then
        u37 = u37 * 2;
        u38 = u38 * 2;
        u39 = u39 * 2;
        u40 = u40 * 2;
        u41 = u41 * 2;
        u42 = u42 * 2;
    end;

    Color3.fromRGB(255, 255, 255);

    local function layoutThumbstickFrame(p43) -- Line: 199
        -- upvalues: u10 (ref), u5 (ref)
        if p43 then
            u10.Size = UDim2.new(1, 0, 0.4, 0);
            u10.Position = UDim2.new(0, 0, 0.6, 0);
            u5.Size = UDim2.new(1, 0, 0.6, 0);
            u5.Position = UDim2.new(0, 0, 0, 0);

            return;
        end;

        u10.Size = UDim2.new(0.4, 0, 0.6666666666666666, 0);
        u10.Position = UDim2.new(0, 0, 0.3333333333333333, 0);
        u5.Size = UDim2.new(1, 0, 1, 0);
        u5.Position = UDim2.new(0, 0, 0, 0);
    end;

    u5 = Instance.new("Frame");
    u5.Name = "GestureArea";
    u5.Active = false;
    u5.Visible = true;
    u5.BackgroundTransparency = 1;
    u5.BackgroundColor3 = Color3.fromRGB(0, 0, 0);
    u10 = Instance.new("Frame");
    u10.Name = "DynamicThumbstickFrame";
    u10.Active = false;
    u10.Visible = false;
    u10.BackgroundTransparency = 1;
    u10.BackgroundColor3 = Color3.fromRGB(0, 0, 0);
    layoutThumbstickFrame();
    u6 = Instance.new("ImageLabel");
    u6.Name = "ThumbstickStart";
    u6.Visible = true;
    u6.BackgroundTransparency = 1;
    u6.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png";
    u6.ImageRectOffset = Vector2.new(1, 1);
    u6.ImageRectSize = Vector2.new(144, 144);
    u6.ImageColor3 = Color3.new(0, 0, 0);
    u6.AnchorPoint = Vector2.new(0.5, 0.5);
    u6.Position = UDim2.new(0, u38 * 3.3, 1, -u38 * 2.8);
    u6.Size = UDim2.new(0, u38 * 3.7, 0, u38 * 3.7);
    u6.ZIndex = 10;
    u6.Parent = u10;
    u7 = Instance.new("ImageLabel");
    u7.Name = "ThumbstickEnd";
    u7.Visible = true;
    u7.BackgroundTransparency = 1;
    u7.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png";
    u7.ImageRectOffset = Vector2.new(1, 1);
    u7.ImageRectSize = Vector2.new(144, 144);
    u7.AnchorPoint = Vector2.new(0.5, 0.5);
    u7.Position = u6.Position;
    u7.Size = UDim2.new(0, u37 * 0.8, 0, u37 * 0.8);
    u7.ZIndex = 10;
    u7.Parent = u10;

    for i = 1, u19 do
        u8[i] = Instance.new("ImageLabel");
        u8[i].Name = "ThumbstickMiddle";
        u8[i].Visible = false;
        u8[i].BackgroundTransparency = 1;
        u8[i].Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png";
        u8[i].ImageRectOffset = Vector2.new(1, 1);
        u8[i].ImageRectSize = Vector2.new(144, 144);
        u8[i].ImageTransparency = u18[i];
        u8[i].AnchorPoint = Vector2.new(0.5, 0.5);
        u8[i].ZIndex = 9;
        u8[i].Parent = u10;
        local _ = i;
    end;

    local u44 = nil;

    local function onCurrentCameraChanged() -- Line: 271
        -- upvalues: u44 (ref), layoutThumbstickFrame (copy)
        if u44 then
            u44:Disconnect();
            u44 = nil;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            local function onViewportSizeChanged() -- Line: 278
                -- upvalues: workspace_CurrentCamera (copy), layoutThumbstickFrame (ref)
                local ViewportSize = workspace_CurrentCamera.ViewportSize;
                layoutThumbstickFrame(ViewportSize.X < ViewportSize.Y);
            end;

            u44 = workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(onViewportSizeChanged);
            local ViewportSize = workspace_CurrentCamera.ViewportSize;
            layoutThumbstickFrame(ViewportSize.X < ViewportSize.Y);
        end;
    end;

    workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(onCurrentCameraChanged);

    if workspace.CurrentCamera then
        onCurrentCameraChanged();
    end;

    u9 = nil;
    local u45 = nil;
    local u46 = nil;
    local u47 = nil;
    local u48 = nil;
    local u49 = {};

    local function fadeThumbstick(p50) -- Line: 297
        -- upvalues: u9 (ref), u17 (ref), u47 (ref), u48 (ref), u8 (ref), u49 (copy), TweenService (ref), u6 (ref), TweenInfo_new_ret (ref), u7 (ref), u18 (ref)
        if not p50 and u9 then
            return;
        end;

        if u17 then
            return;
        end;

        if u47 then
            u47:Cancel();
        end;

        if u48 then
            u48:Cancel();
        end;

        for i = 1, #u8 do
            local v51;

            if u49[i] then
                u49[i]:Cancel();
                v51 = i;
            else
                v51 = i;
            end;
        end;

        if p50 then
            u47 = TweenService:Create(u6, TweenInfo_new_ret, {
                ImageTransparency = 0
            });
            u47:Play();
            u48 = TweenService:Create(u7, TweenInfo_new_ret, {
                ImageTransparency = 0.2
            });
            u48:Play();

            for i = 1, #u8 do
                u49[i] = TweenService:Create(u8[i], TweenInfo_new_ret, {
                    ImageTransparency = u18[i]
                });
                u49[i]:Play();
                local _ = i;
            end;

            return;
        end;

        u47 = TweenService:Create(u6, TweenInfo_new_ret, {
            ImageTransparency = 1
        });
        u47:Play();
        u48 = TweenService:Create(u7, TweenInfo_new_ret, {
            ImageTransparency = 1
        });
        u48:Play();

        for i = 1, #u8 do
            u49[i] = TweenService:Create(u8[i], TweenInfo_new_ret, {
                ImageTransparency = 1
            });
            u49[i]:Play();
            local _ = i;
        end;
    end;

    local function fadeThumbstickFrame(p52, p53) -- Line: 339
        -- upvalues: u24 (ref), u25 (ref), u22 (ref)
        u24 = p52 * 0.5;
        u25 = p53;
        u22 = tick();
    end;

    local function doMove(p54) -- Line: 345
        -- upvalues: script_Parent (ref), u16 (ref), u41 (ref), u42 (ref)
        script_Parent:AddToPlayerMovement(-u16);
        u16 = p54;

        if u16.magnitude < u41 then
            u16 = Vector3.new();
        else
            u16 = u16.unit * (1 - math.max(0, (u42 - u16.magnitude) / u42));
            u16 = Vector3.new(u16.x, 0, u16.y);
        end;

        script_Parent:AddToPlayerMovement(u16);
    end;

    local function layoutMiddleImages(p55, p56) -- Line: 362
        -- upvalues: u37 (ref), u39 (ref), u38 (ref), u40 (ref), u19 (ref), u8 (ref)
        local v57 = u37 / 2 + u39;
        local v58 = p56 - p55;
        local v59 = v58.magnitude - u38 / 2 - u39;
        local unit = v58.unit;
        local v60 = u40;

        if u40 * u19 < v59 then
            v60 = v59 / u19;
        end;

        for i = 1, u19 do
            local v61 = u8[i];
            local v62 = v57 + v60 * (i - 1);
            local v63;

            if v57 + v60 * (i - 2) < v59 then
                local v64 = p56 - unit * v62;
                local math_clamp_ret = math.clamp(1 - (v62 - v59) / v60, 0, 1);
                v61.Visible = true;
                v61.Position = UDim2.new(0, v64.X, 0, v64.Y);
                v61.Size = UDim2.new(0, u39 * math_clamp_ret, 0, u39 * math_clamp_ret);
                v63 = i;
            else
                v61.Visible = false;
                v63 = i;
            end;
        end;
    end;

    local function moveStick(p65) -- Line: 393
        -- upvalues: u46 (ref), u10 (ref), u7 (ref), layoutMiddleImages (copy)
        local v66 = Vector2.new(u46.X, u46.Y) - u10.AbsolutePosition;
        local v67 = Vector2.new(p65.X, p65.Y) - u10.AbsolutePosition;
        local v68 = v67 - v66;
        local _ = v68 * math.min(v68.magnitude, u10.AbsoluteSize.X);
        u7.Position = UDim2.new(0, v67.X, 0, v67.Y);
        layoutMiddleImages(v66, v67);
    end;

    u10.InputBegan:connect(function(p69) -- Line: 409
        -- upvalues: u9 (ref), u17 (ref), TweenService (ref), u6 (ref), u7 (ref), u37 (ref), u45 (ref), u46 (ref), u10 (ref), fadeThumbstick (copy), moveStick (copy), LocalPlayer (ref), u21 (ref), u20 (ref), u24 (ref), u25 (ref), u22 (ref)
        if p69.UserInputType ~= Enum.UserInputType.Touch or p69.UserInputState ~= Enum.UserInputState.Begin then
            return;
        end;

        if u9 then
            return;
        end;

        if u17 then
            u17 = false;
            local TweenInfo_new_ret2 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0);
            TweenService:Create(u6, TweenInfo_new_ret2, {
                Size = UDim2.new(0, 0, 0, 0)
            }):Play();
            TweenService:Create(u7, TweenInfo_new_ret2, {
                Size = UDim2.new(0, u37, 0, u37),
                ImageColor3 = Color3.new(0, 0, 0)
            }):Play();
        end;

        u9 = p69;
        u45 = tick();
        u46 = p69.Position;
        local Vector2_new_ret = Vector2.new(p69.Position.X - u10.AbsolutePosition.X, p69.Position.Y - u10.AbsolutePosition.Y);
        u6.Visible = true;
        u6.Position = UDim2.new(0, Vector2_new_ret.X, 0, Vector2_new_ret.Y);
        u7.Visible = true;
        u7.Position = u6.Position;
        fadeThumbstick(true);
        moveStick(p69.Position);
        local v70 = LocalPlayer:FindFirstChildOfClass("PlayerGui");
        local v71 = false;

        if v70 then
            if v70.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeLeft or v70.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeRight then
                v71 = u21;
                u21 = true;
            elseif v70.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait then
                v71 = u20;
                u20 = true;
            end;
        end;

        if not v71 then
            u24 = 0.3;
            u25 = 0.5;
            u22 = tick();
        end;
    end);
    u12 = UserInputService.TouchMoved:connect(function(p72, p73) -- Line: 461
        -- upvalues: u9 (ref), u46 (ref), doMove (copy), moveStick (copy)
        if p72 == u9 then
            local Vector2_new_ret = Vector2.new(p72.Position.x - u46.x, p72.Position.y - u46.y);

            if math.abs(Vector2_new_ret.x) > 0 or math.abs(Vector2_new_ret.y) > 0 then
                doMove(Vector2_new_ret);
                moveStick(p72.Position);
            end;
        end;
    end);

    u11 = function(p74) -- Line: 472
        -- upvalues: u46 (ref), u9 (ref), fadeThumbstick (copy), script_Parent (ref), u16 (ref)
        if p74 then
            Vector2.new(p74.Position.x - u46.x, p74.Position.y - u46.y);
        end;

        u9 = nil;
        fadeThumbstick(false);
        script_Parent:AddToPlayerMovement(-u16);
        u16 = Vector3.new(0, 0, 0);
    end;

    u15 = RunService.RenderStepped:Connect(function(p75) -- Line: 484
        -- upvalues: u22 (ref), u24 (ref), u25 (ref), u10 (ref), u23 (ref)
        if u22 == nil then
            if u23 ~= nil then
                local v76 = tick() - u23;
                local v77 = u24 * 2 - u24 * 2 * u25;
                u10.BackgroundTransparency = math.min(v76 / v77, 1) * 0.35 + 0.65;

                if v77 < v76 then
                    u23 = nil;
                end;
            end;
        else
            local v78 = tick() - u22;
            local v79 = u24 * 2 * u25;
            u10.BackgroundTransparency = 1 - math.min(v78 / v79, 1) * 0.35;

            if v79 < v78 then
                u23 = tick();
                u22 = nil;
            end;
        end;
    end);
    u13 = UserInputService.TouchEnded:connect(function(p80, p81) -- Line: 503
        -- upvalues: u9 (ref), u11 (ref)
        if p80 == u9 then
            u11(p80);
        end;
    end);
    GuiService.MenuOpened:connect(function() -- Line: 510
        -- upvalues: u9 (ref), u11 (ref)
        if u9 then
            u11(nil);
        end;
    end);
    local u82 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    while not u82 do
        LocalPlayer.ChildAdded:wait();
        u82 = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    local u83 = nil;
    local u84 = u82.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeLeft and true or u82.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeRight;

    local function longShowBackground() -- Line: 526
        -- upvalues: u24 (ref), u25 (ref), u22 (ref)
        u24 = 2.5;
        u25 = 0.05;
        u22 = tick();
    end;

    u83 = u82.Changed:connect(function(p85) -- Line: 532
        -- upvalues: u84 (copy), u82 (ref), u83 (ref), u24 (ref), u25 (ref), u22 (ref), u20 (ref), u21 (ref)
        if p85 == "CurrentScreenOrientation" and not ((not u84 or u82.CurrentScreenOrientation ~= Enum.ScreenOrientation.Portrait) and (u84 or u82.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait)) then
            u83:disconnect();
            u24 = 2.5;
            u25 = 0.05;
            u22 = tick();

            if u84 then
                u20 = true;

                return;
            end;

            u21 = true;
        end;
    end);
    u5.Parent = p36.Parent;
    u10.Parent = p36;
    task.spawn(function() -- Line: 551
        -- upvalues: u24 (ref), u25 (ref), u22 (ref)
        task.wait();

        if game:IsLoaded() then
            u24 = 2.5;
            u25 = 0.05;
            u22 = tick();

            return;
        end;

        game.Loaded:Wait();
        u24 = 2.5;
        u25 = 0.05;
        u22 = tick();
    end);
end;

return v1;