-- Decompiled with Potassium's decompiler.

local u1 = {};
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = false;
local u8 = nil;
local UDim2_new_ret = UDim2.new(0.5, 0, 0.75, 0);
local UDim2_new_ret2 = UDim2.new(0.4, 0, 0.1, 0);

local function formatTime(p9) -- Line: 26
    local v10 = p9 < 0 and 0 or p9;
    local math_floor_ret = math.floor(v10 / 60);

    return string.format("%02d:%02d", math_floor_ret, v10 % 60);
end;

local function constructInterface() -- Line: 34
    -- upvalues: u2 (ref), Players (copy), u3 (ref), UDim2_new_ret (copy), UDim2_new_ret2 (copy), u4 (ref), u5 (ref)
    if u2 then
        return;
    end;

    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
    u2 = Instance.new("ScreenGui");
    u2.Name = "ShutdownGUI";
    u2.ResetOnSpawn = false;
    u2.IgnoreGuiInset = true;
    u2.Enabled = false;
    u2.DisplayOrder = 3;
    u2.Parent = PlayerGui;
    u3 = Instance.new("Frame");
    u3.Name = "Container";
    u3.AnchorPoint = Vector2.new(0.5, 0.5);
    u3.Position = UDim2_new_ret;
    u3.Size = UDim2_new_ret2;
    u3.BackgroundTransparency = 1;
    u3.Parent = u2;
    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint");
    UIAspectRatioConstraint.AspectRatio = 6;
    UIAspectRatioConstraint.Parent = u3;
    u4 = Instance.new("UIScale");
    u4.Parent = u3;
    local Frame = Instance.new("Frame");
    Frame.Name = "Background";
    Frame.Size = UDim2.new(1, 0, 1, 0);
    Frame.BackgroundColor3 = Color3.fromRGB(215, 28, 5);
    Frame.BackgroundTransparency = 0.3;
    Frame.BorderSizePixel = 0;
    Frame.Parent = u3;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.2, 0);
    UICorner.Parent = Frame;
    u5 = Instance.new("TextLabel");
    u5.Name = "TimerLabel";
    u5.Size = UDim2.new(1, 0, 1, 0);
    u5.BackgroundTransparency = 1;
    u5.Font = Enum.Font.Highway;
    u5.TextColor3 = Color3.fromRGB(255, 255, 255);
    u5.TextScaled = true;
    u5.Text = "Server Closing in 00:00";
    u5.Parent = u3;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Thickness = 2;
    UIStroke.Color = Color3.fromRGB(0, 0, 0);
    UIStroke.Transparency = 0.5;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
    UIStroke.Parent = u5;
end;

local function startTimer() -- Line: 94
    -- upvalues: u2 (ref), constructInterface (copy), u8 (ref), RunService (copy), u7 (ref), u5 (ref), u6 (ref)
    if not u2 then
        constructInterface();
    end;

    u2.Enabled = true;

    if u8 then
        u8:Disconnect();
    end;

    local u11 = false;
    u8 = RunService.Heartbeat:Connect(function() -- Line: 103
        -- upvalues: u7 (ref), u5 (ref), u6 (ref), u11 (ref)
        if u7 then
            u5.Text = "Server Closing...";
            u5.TextColor3 = Color3.fromRGB(247, 255, 249);

            return;
        end;

        if not u6 then
            return;
        end;

        local v12 = u6 - os.time();
        local math_ceil_ret = math.ceil(v12);

        if math_ceil_ret <= 0 then
            if not u11 then
                u11 = true;
                require(game.ReplicatedFirst.LoadingGui).Show();
            end;

            u5.Text = "Saving Data...";
            u5.TextColor3 = Color3.fromRGB(247, 255, 249);

            return;
        end;

        local v13 = math_ceil_ret < 0 and 0 or math_ceil_ret;
        local math_floor_ret = math.floor(v13 / 60);
        u5.Text = "   Server Reboot: " .. string.format("%02d:%02d", math_floor_ret, v13 % 60) .. "   ";
        u5.TextColor3 = Color3.fromRGB(247, 255, 249);
    end);
end;

function u1.ShowGui(p14) -- Line: 133
    -- upvalues: u2 (ref), constructInterface (copy), u6 (ref), u8 (ref), RunService (copy), u7 (ref), u5 (ref), u4 (ref), TweenService (copy)
    if not u2 then
        constructInterface();
    end;

    if not p14 then
        return;
    end;

    local State = p14.State;

    if State ~= "Preparing" then
        if State ~= "ShuttingDown" then
            if State == "Cancelled" then
                u7 = false;
                u6 = nil;

                if u8 then
                    u8:Disconnect();
                end;

                u8 = nil;

                if u4 then
                    local v15 = TweenService:Create(u4, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                        Scale = 0
                    });
                    v15:Play();
                    v15.Completed:Connect(function() -- Line: 176
                        -- upvalues: u2 (ref)
                        u2.Enabled = false;
                    end);
                end;
            end;

            return;
        end;

        u7 = true;
        u6 = nil;
        u2.Enabled = true;

        if (p14.Mode or "Kick") == "Teleport" then
            u5.Text = "Teleporting to New Server...";
        else
            u5.Text = "Server Shutting Down...";
        end;

        u5.TextColor3 = Color3.fromRGB(255, 85, 85);

        return;
    end;

    u6 = p14.TargetTimestamp;

    if not u2 then
        constructInterface();
    end;

    u2.Enabled = true;

    if u8 then
        u8:Disconnect();
    end;

    local u16 = false;
    u8 = RunService.Heartbeat:Connect(function() -- Line: 103
        -- upvalues: u7 (ref), u5 (ref), u6 (ref), u16 (ref)
        if u7 then
            u5.Text = "Server Closing...";
            u5.TextColor3 = Color3.fromRGB(247, 255, 249);

            return;
        end;

        if not u6 then
            return;
        end;

        local v17 = u6 - os.time();
        local math_ceil_ret = math.ceil(v17);

        if math_ceil_ret <= 0 then
            if not u16 then
                u16 = true;
                require(game.ReplicatedFirst.LoadingGui).Show();
            end;

            u5.Text = "Saving Data...";
            u5.TextColor3 = Color3.fromRGB(247, 255, 249);

            return;
        end;

        local v18 = math_ceil_ret < 0 and 0 or math_ceil_ret;
        local math_floor_ret = math.floor(v18 / 60);
        u5.Text = "   Server Reboot: " .. string.format("%02d:%02d", math_floor_ret, v18 % 60) .. "   ";
        u5.TextColor3 = Color3.fromRGB(247, 255, 249);
    end);
    u4.Scale = 0;
    TweenService:Create(u4, TweenInfo.new(0.5, Enum.EasingStyle.Back), {
        Scale = 1
    }):Play();
end;

function u1.Init() -- Line: 183
    -- upvalues: ReplicatedStorage (copy), u1 (copy)
    require(ReplicatedStorage:WaitForChild("Events")).ClientListen("ServerShutdown", function(p19) -- Line: 187
        -- upvalues: u1 (ref)
        u1.ShowGui(p19);
    end);
end;

return u1;