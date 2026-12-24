-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local Players = game:GetService("Players");
local TextChatService = game:GetService("TextChatService");
local u1 = {};
local Highway = Enum.Font.Highway;
local Color3_fromRGB_ret = Color3.fromRGB(50, 131, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(20, 50, 120);
local Color3_fromRGB_ret3 = Color3.fromRGB(247, 255, 249);
local Color3_fromRGB_ret4 = Color3.fromRGB(245, 205, 48);
local u2 = nil;
local u3 = nil;

function u1.Init() -- Line: 26
    -- upvalues: Players (copy), u2 (ref), u3 (ref), ReplicatedStorage (copy), u1 (copy)
    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
    local workspace_CurrentCamera = workspace.CurrentCamera;
    u2 = Instance.new("ScreenGui");
    u2.Name = "GlobalChatGui";
    u2.ResetOnSpawn = false;
    u2.DisplayOrder = 10;
    u2.Parent = PlayerGui;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = u2;
    UIScale.Scale = workspace_CurrentCamera.ViewportSize.Y / 1080;
    workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- Line: 44, Name: updateScale
        -- upvalues: UIScale (copy), workspace_CurrentCamera (copy)
        UIScale.Scale = workspace_CurrentCamera.ViewportSize.Y / 1080;
    end);
    u3 = Instance.new("Frame");
    u3.Name = "MessageContainer";
    u3.Position = UDim2.new(0.5, 0, 0.2, 0);
    u3.Size = UDim2.new(1, 0, 0.5, 0);
    u3.AnchorPoint = Vector2.new(0.5, 1);
    u3.BackgroundTransparency = 1;
    u3.Parent = u2;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.Parent = u3;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom;
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    UIListLayout.Padding = UDim.new(0, 8);
    ReplicatedStorage:WaitForChild("GlobalChatEvent").OnClientEvent:Connect(function(p4) -- Line: 69
        -- upvalues: u1 (ref)
        u1.DisplayMessage(p4);
    end);
end;

function u1.DisplayMessage(p5) -- Line: 74
    -- upvalues: TextChatService (copy), Color3_fromRGB_ret4 (copy), u3 (ref), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), Highway (copy), Color3_fromRGB_ret2 (copy), TweenService (copy)
    local v6 = p5.Sender or "System";
    local v7 = p5.Message or "...";
    local v8 = TextChatService:FindFirstChild("TextChannels") and TextChatService.TextChannels:FindFirstChild("RBXGeneral");

    if v8 then
        local v9 = Color3_fromRGB_ret4:ToHex();
        v8:DisplaySystemMessage((string.format("<font color=\'#%s\'><b>[ %s 📢 ]:</b></font> <font><b>%s</b></font>", v9, v6, v7)));
    end;

    if not u3 then
        return;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "MsgPill";
    Frame.BackgroundColor3 = Color3_fromRGB_ret;
    Frame.BackgroundTransparency = 0.3;
    Frame.BorderSizePixel = 0;
    Frame.AutomaticSize = Enum.AutomaticSize.X;
    Frame.Size = UDim2.new(0, 0, 0, 64);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 12);
    UICorner.Parent = Frame;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.Padding = UDim.new(0, 10);
    UIListLayout.Parent = Frame;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingTop = UDim.new(0, 10);
    UIPadding.PaddingBottom = UDim.new(0, 10);
    UIPadding.PaddingLeft = UDim.new(0, 20);
    UIPadding.PaddingRight = UDim.new(0, 20);
    UIPadding.Parent = Frame;
    local u10;

    if p5.UsePicture and p5.SenderUserId then
        u10 = Instance.new("ImageLabel");
        u10.Name = "SenderIcon";
        u10.Size = UDim2.new(0, 52, 0, 52);
        u10.BackgroundTransparency = 1;
        u10.LayoutOrder = 1;

        if p5.Image then
            u10.Image = p5.Image;
        elseif p5.SenderUserId then
            u10.Image = "rbxthumb://type=AvatarHeadShot&id=" .. p5.SenderUserId .. "&w=150&h=150";
        end;

        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(1, 0);
        UICorner2.Parent = u10;
        u10.Parent = Frame;
    else
        u10 = nil;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "TextContent";
    TextLabel.LayoutOrder = 2;
    TextLabel.Text = v6 .. ": " .. v7;
    TextLabel.TextColor3 = Color3_fromRGB_ret3;
    TextLabel.Font = Highway;
    TextLabel.TextSize = 40;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.TextStrokeTransparency = 0;
    TextLabel.TextStrokeColor3 = Color3_fromRGB_ret2;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = UDim2.new(0, 0, 1, 0);
    TextLabel.Parent = Frame;
    Frame.Parent = u3;
    Frame.Size = UDim2.new(0, 0, 0, 0);
    Frame.BackgroundTransparency = 1;
    TextLabel.TextTransparency = 1;
    TextLabel.TextStrokeTransparency = 1;

    if u10 then
        u10.ImageTransparency = 1;
    end;

    local TweenInfo_new_ret = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
    local TweenInfo_new_ret2 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local v11 = TweenService:Create(Frame, TweenInfo_new_ret, {
        Size = UDim2.new(0, 0, 0, 64)
    });
    local v12 = TweenService:Create(Frame, TweenInfo_new_ret2, {
        BackgroundTransparency = 0.3
    });
    local v13 = TweenService:Create(TextLabel, TweenInfo_new_ret2, {
        TextTransparency = 0,
        TextStrokeTransparency = 0
    });
    v11:Play();
    v12:Play();
    v13:Play();

    if u10 then
        TweenService:Create(u10, TweenInfo_new_ret2, {
            ImageTransparency = 0
        }):Play();
    end;

    task.delay(p5.Duration or 10, function() -- Line: 192
        -- upvalues: Frame (copy), TweenService (ref), TweenInfo_new_ret2 (copy), TextLabel (copy), u10 (ref)
        if Frame and Frame.Parent then
            local v14 = TweenService:Create(Frame, TweenInfo_new_ret2, {
                BackgroundTransparency = 1
            });
            local v15 = TweenService:Create(TextLabel, TweenInfo_new_ret2, {
                TextTransparency = 1,
                TextStrokeTransparency = 1
            });
            v14:Play();
            v15:Play();

            if u10 then
                TweenService:Create(u10, TweenInfo_new_ret2, {
                    ImageTransparency = 1
                }):Play();
            end;

            v14.Completed:Wait();

            if Frame then
                Frame:Destroy();
            end;
        end;
    end);
end;

return u1;