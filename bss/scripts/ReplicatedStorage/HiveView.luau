-- Decompiled with Potassium's decompiler.

local u1 = {
    Enabled = true
};
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local ContextActionService = game:GetService("ContextActionService");
local GuiService = game:GetService("GuiService");
local TextChatService = game:GetService("TextChatService");
local CameraTools = require(game.ReplicatedStorage.CameraTools);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local Activatables = require(game.ReplicatedStorage.Activatables);
local LocalPlayer = Players.LocalPlayer;
local ScreenGui = ScreenInfo:GetScreenGui();
local R = Enum.KeyCode.R;
local ButtonL3 = Enum.KeyCode.ButtonL3;
local Quint = Enum.EasingStyle.Quint;
local Out = Enum.EasingDirection.Out;
local u2 = false;
local u3 = nil;
local u4 = false;
local CFrameValue = Instance.new("CFrameValue");
local TweenInfo_new_ret = TweenInfo.new(0.5, Quint, Out);
local u5 = nil;
local u6 = nil;
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;

local function px(p7) -- Line: 147
    -- upvalues: ScreenInfo (copy)
    return p7 * ScreenInfo.GetTileScale();
end;

local u8 = nil;

local function getCamStateValue() -- Line: 153
    -- upvalues: LocalPlayer (copy)
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui");

    if PlayerGui then
        PlayerGui = PlayerGui:FindFirstChild("Camera");
    end;

    if PlayerGui then
        PlayerGui = PlayerGui:FindFirstChild("CamState");
    end;

    return PlayerGui;
end;

local function getCamState() -- Line: 159
    -- upvalues: LocalPlayer (copy)
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui");

    if PlayerGui then
        PlayerGui = PlayerGui:FindFirstChild("Camera");
    end;

    if PlayerGui then
        PlayerGui = PlayerGui:FindFirstChild("CamState");
    end;

    if PlayerGui then
        PlayerGui = PlayerGui.Value;
    end;

    return PlayerGui;
end;

local function getOwnHive() -- Line: 164
    -- upvalues: LocalPlayer (copy)
    local Honeycomb = LocalPlayer:FindFirstChild("Honeycomb");

    if Honeycomb then
        Honeycomb = Honeycomb.Value;
    end;

    if not (Honeycomb and Honeycomb.Parent) then
        return nil;
    end;

    local Owner = Honeycomb:FindFirstChild("Owner");

    if Owner and Owner.Value == LocalPlayer then
        return Honeycomb;
    end;

    return nil;
end;

local function hiveStoodAt() -- Line: 173
    -- upvalues: LocalPlayer (copy)
    local Honeycomb = LocalPlayer:FindFirstChild("Honeycomb");

    if Honeycomb then
        Honeycomb = Honeycomb.Value;
    end;

    if Honeycomb and Honeycomb.Parent then
        local Owner = Honeycomb:FindFirstChild("Owner");

        if not Owner or Owner.Value ~= LocalPlayer then
            Honeycomb = nil;
        end;
    else
        Honeycomb = nil;
    end;

    if not Honeycomb then
        return nil;
    end;

    local Platform = Honeycomb:FindFirstChild("Platform");

    if Platform then
        Platform = Platform.Value;
    end;

    if Platform then
        Platform = Platform:FindFirstChild("Platform");
    end;

    if not Platform then
        return nil;
    end;

    local Character = LocalPlayer.Character;
    local v9;

    if Character then
        v9 = Character.PrimaryPart;
    else
        v9 = Character;
    end;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if not (v9 and (Character and Character.Health > 0)) then
        return nil;
    end;

    local Position = v9.Position;
    local Position2 = Platform.Position;

    if Position.Y < Position2.Y or Position.Y >= Position2.Y + 40 then
        return nil;
    end;

    local v10 = Position.X - Position2.X;
    local v11 = Position.Z - Position2.Z;

    if v10 * v10 + v11 * v11 > 100 then
        return nil;
    end;

    return Honeycomb;
end;

local function getLens(p12) -- Line: 201
    local ViewportSize = p12.ViewportSize;
    local v13 = ViewportSize.Y / 2;
    local v14 = math.rad(p12.FieldOfView) / 2;
    local v15 = v13 / math.tan(v14);
    local CFrame2 = p12.CFrame;
    local v16 = p12:WorldToViewportPoint((CFrame2 * CFrame.new(0, 0, -100)).Position);
    local v17 = p12:WorldToViewportPoint((CFrame2 * CFrame.new(0, 10, -100)).Position);
    local v18 = (v16.Y - v17.Y) * 10;

    if v15 * 0.5 < v18 and v18 < v15 * 2 then
        return v16.X, v16.Y, v18;
    end;

    return ViewportSize.X / 2, ViewportSize.Y / 2, v15;
end;

local function computeView(p19, p20) -- Line: 228
    -- upvalues: GuiService (copy), ScreenInfo (copy), u8 (ref), getLens (copy)
    local Cells = p19:FindFirstChild("Cells");

    if not Cells then
        return nil;
    end;

    local v21 = nil;
    local v22 = (-1 / 0);
    local v23 = nil;
    local v24 = nil;
    local v25 = (1 / 0);
    local v26 = (-1 / 0);
    local v27 = (1 / 0);
    local v28 = (-1 / 0);

    for _, child in ipairs(Cells:GetChildren()) do
        local CellLocked = child:FindFirstChild("CellLocked");
        local BeeCFrame = child:FindFirstChild("BeeCFrame");

        if BeeCFrame and not (CellLocked and CellLocked.Value) then
            local Value = BeeCFrame.Value;

            if not v21 then
                v21 = Value.Position;
                local Vector3_new_ret = Vector3.new(Value.LookVector.X, 0, Value.LookVector.Z);

                if Vector3_new_ret.Magnitude < 0.01 then
                    return nil;
                end;

                v24 = Vector3_new_ret.Unit;
                v23 = (-v24):Cross(Vector3.new(0, 1, 0));
            end;

            local v29 = Value.Position - v21;
            local v30 = v29:Dot(v23);
            local v31 = v29:Dot(Vector3.new(0, 1, 0));
            local v32 = v29:Dot(v24);

            if v30 < v25 then
                v25 = v30;
            end;

            if v26 >= v30 then
                v30 = v26;
            end;

            if v31 < v27 then
                v27 = v31;
            end;

            if v28 >= v31 then
                v31 = v28;
            end;

            if v22 < v32 then
                v28 = v31;
                v26 = v30;
                v22 = v32;
            else
                v28 = v31;
                v26 = v30;
            end;
        end;
    end;

    if not v21 then
        return nil;
    end;

    local v33 = (v26 - v25) / 2 + 3;
    local v34 = (v28 - v27) / 2 + 3;
    local ViewportSize = p20.ViewportSize;
    local GuiInset = GuiService:GetGuiInset();
    local v35 = 350 * ScreenInfo.GetTileScale();
    local v36 = ViewportSize.X - 350 * ScreenInfo.GetTileScale();

    if v36 - v35 < ViewportSize.X * 0.35 then
        v35 = ViewportSize.X * 0.65 / 2;
        v36 = ViewportSize.X - v35;
    end;

    local v37 = GuiInset.Y + 120 * ScreenInfo.GetTileScale();
    local v38 = ViewportSize.Y - 150 * ScreenInfo.GetTileScale();

    if u8 then
        local v39, _, v40 = u8();
        v38 = ViewportSize.Y - 8 * ScreenInfo.GetTileScale();
        v37 = GuiInset.Y + v40 + 8 * ScreenInfo.GetTileScale();
        local math_min_ret = math.min((v36 - v35) / (v33 * 2), (v38 - v37) / (v34 * 2));
        local v41 = GuiInset.Y + 8 * ScreenInfo.GetTileScale();
        local v42 = v39 - 8 * ScreenInfo.GetTileScale();
        local math_min_ret2 = math.min(v36, v42);
        local math_max_ret = math.max(v35, ViewportSize.X - math_min_ret2);

        if math_min_ret < math.min((math_min_ret2 - math_max_ret) / (v33 * 2), (v38 - v41) / (v34 * 2)) then
            v36 = math_min_ret2;
            v37 = v41;
            v35 = math_max_ret;
        end;
    end;

    if v38 - v37 < ViewportSize.Y * 0.35 then
        v37 = ViewportSize.Y * 0.65 / 2;
        v38 = ViewportSize.Y - v37;
    end;

    local v43, v44, v45 = getLens(p20);
    local v46 = v45 / math.min((v36 - v35) / (v33 * 2), (v38 - v37) / (v34 * 2));
    local math_clamp_ret = math.clamp(v46, 15, 120);
    local v47 = v45 / math_clamp_ret;
    local v48 = v21 + v23 * ((v25 + v26) / 2) + Vector3.new(0, 1, 0) * ((v27 + v28) / 2) + v24 * v22 + v24 * math_clamp_ret - v23 * (((v35 + v36) / 2 - v43) / v47) + Vector3.new(0, 1, 0) * (((v37 + v38) / 2 - v44) / v47);

    return CFrame.new(v48, v48 - v24);
end;

local function moveCameraTo(p49) -- Line: 333
    -- upvalues: u6 (ref), u5 (ref), TweenService (copy), CFrameValue (copy), TweenInfo_new_ret (copy)
    u6 = p49;

    if u5 then
        u5:Cancel();
        u5:Destroy();
    end;

    u5 = TweenService:Create(CFrameValue, TweenInfo_new_ret, {
        Value = p49
    });
    u5:Play();
end;

local u50 = {};
local u51 = {};
local u52 = {};
local u53 = {};
local u54 = {};
local u55 = nil;

local function isEffect(p56) -- Line: 359
    return p56:IsA("ParticleEmitter") or p56:IsA("Trail") or (p56:IsA("Beam") or p56:IsA("Light") or (p56:IsA("Fire") or p56:IsA("Smoke")) or (p56:IsA("Sparkles") or p56:IsA("Highlight") or (p56:IsA("BillboardGui") or p56:IsA("SurfaceGui"))));
end;

local function hideOne(p57, p58) -- Line: 365
    -- upvalues: u50 (ref), u53 (ref), isEffect (copy), u51 (ref), u52 (ref)
    if not (p57:IsA("BasePart") or p57:IsA("Decal")) then
        if isEffect(p57) then
            if p57.Enabled then
                u51[p57] = true;
            elseif u51[p57] == nil then
                u51[p57] = false;
            end;

            p57.Enabled = false;

            if p57:IsA("ParticleEmitter") or p57:IsA("Trail") then
                p57:Clear();

                return;
            end;
        elseif p57:IsA("Humanoid") then
            if u52[p57] == nil then
                u52[p57] = p57.DisplayDistanceType;
            end;

            p57.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
        end;

        return;
    end;

    if u50[p57] == nil then
        u50[p57] = p57.LocalTransparencyModifier;

        if p58 then
            table.insert(u53, p57);
        end;
    end;

    p57.LocalTransparencyModifier = 1;
end;

local function hideTree(p59, u60) -- Line: 406
    -- upvalues: u54 (ref), u2 (ref), hideOne (copy)
    table.insert(u54, p59.DescendantAdded:Connect(function(p61) -- Line: 409
        -- upvalues: u2 (ref), hideOne (ref), u60 (copy)
        if u2 then
            hideOne(p61, u60);
        end;
    end));

    for _, descendant in ipairs(p59:GetDescendants()) do
        hideOne(descendant, u60);
    end;
end;

local function hideAgain() -- Line: 419
    -- upvalues: u50 (ref), u51 (ref), u52 (ref)
    for i, _ in pairs(u50) do
        local LocalTransparencyModifier = i.LocalTransparencyModifier;

        if LocalTransparencyModifier ~= 1 then
            u50[i] = LocalTransparencyModifier;
            i.LocalTransparencyModifier = 1;
        end;
    end;

    for i, _ in pairs(u51) do
        if i.Enabled then
            u51[i] = true;
            i.Enabled = false;
        end;
    end;

    for i, _ in pairs(u52) do
        local DisplayDistanceType = i.DisplayDistanceType;

        if DisplayDistanceType ~= Enum.HumanoidDisplayDistanceType.None then
            u52[i] = DisplayDistanceType;
            i.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
        end;
    end;
end;

local function forgetGone() -- Line: 450
    -- upvalues: u50 (ref), u51 (ref)
    for i, v in pairs(u50) do
        if not i.Parent then
            i.LocalTransparencyModifier = v;
            u50[i] = nil;
        end;
    end;

    for i, v in pairs(u51) do
        if not i.Parent then
            if v then
                i.Enabled = true;
            end;

            u51[i] = nil;
        end;
    end;
end;

local function isLobPiece(p62) -- Line: 473
    local Name = p62.Name;
    local v63;

    if Name == "ShadowDisc" or Name == "LobSparkles" then
        v63 = true;
    elseif Name == "Ball" then
        v63 = p62:FindFirstChild("FrontDecal") ~= nil;
    else
        v63 = false;
    end;

    return v63;
end;

local function hideLobPiece(p64) -- Line: 481
    -- upvalues: hideOne (copy)
    hideOne(p64, false);

    for _, descendant in ipairs(p64:GetDescendants()) do
        hideOne(descendant, false);
    end;
end;

local function keepHidden() -- Line: 488
    -- upvalues: u53 (ref), u50 (ref), hideAgain (copy)
    for _, v in ipairs(u53) do
        local LocalTransparencyModifier = v.LocalTransparencyModifier;

        if LocalTransparencyModifier ~= 1 and v.Parent then
            u50[v] = LocalTransparencyModifier;
            v.LocalTransparencyModifier = 1;
        end;
    end;

    local Bees = workspace:FindFirstChild("Bees");

    if Bees then
        Bees = Bees:FindFirstChildWhichIsA("BasePart", true);
    end;

    if Bees and Bees.LocalTransparencyModifier ~= 1 then
        hideAgain();
    end;
end;

local function hideCharacterOf(p65) -- Line: 509
    -- upvalues: LocalPlayer (copy), hideTree (copy), u54 (ref), u2 (ref)
    local u66 = p65 == LocalPlayer;

    if p65.Character then
        hideTree(p65.Character, u66);
    end;

    table.insert(u54, p65.CharacterAdded:Connect(function(p67) -- Line: 514
        -- upvalues: u2 (ref), hideTree (ref), u66 (copy)
        if u2 then
            hideTree(p67, u66);
        end;
    end));
end;

local function hideEverything() -- Line: 519
    -- upvalues: hideTree (copy), Players (copy), LocalPlayer (copy), u54 (ref), u2 (ref), hideLobPiece (copy), RunService (copy), keepHidden (copy), TextChatService (copy), u55 (ref)
    local Bees = workspace:FindFirstChild("Bees");

    if Bees then
        hideTree(Bees, false);
    end;

    for _, v in ipairs(Players:GetPlayers()) do
        local u68 = v == LocalPlayer;

        if v.Character then
            hideTree(v.Character, u68);
        end;

        table.insert(u54, v.CharacterAdded:Connect(function(p69) -- Line: 514
            -- upvalues: u2 (ref), hideTree (ref), u68 (copy)
            if u2 then
                hideTree(p69, u68);
            end;
        end));
    end;

    local Amulets = workspace:FindFirstChild("Amulets");

    if Amulets then
        hideTree(Amulets, false);
    end;

    local Cubs = workspace:FindFirstChild("Cubs");

    if Cubs then
        hideTree(Cubs, false);
    end;

    local Collectibles = workspace:FindFirstChild("Collectibles");

    if Collectibles then
        hideTree(Collectibles, false);
    end;

    local Particles = workspace:FindFirstChild("Particles");

    if Particles then
        for _, child in ipairs(Particles:GetChildren()) do
            local Name = child.Name;
            local v70;

            if Name == "ShadowDisc" or Name == "LobSparkles" then
                v70 = true;
            elseif Name == "Ball" then
                v70 = child:FindFirstChild("FrontDecal") ~= nil;
            else
                v70 = false;
            end;

            if v70 then
                hideLobPiece(child);
            end;
        end;

        table.insert(u54, Particles.ChildAdded:Connect(function(p71) -- Line: 558
            -- upvalues: u2 (ref), hideLobPiece (ref)
            if u2 then
                local Name = p71.Name;
                local v72;

                if Name == "ShadowDisc" or Name == "LobSparkles" then
                    v72 = true;
                elseif Name == "Ball" then
                    v72 = p71:FindFirstChild("FrontDecal") ~= nil;
                else
                    v72 = false;
                end;

                if v72 then
                    hideLobPiece(p71);
                end;
            end;
        end));
    end;

    table.insert(u54, Players.PlayerAdded:Connect(function(p73) -- Line: 565
        -- upvalues: u2 (ref), LocalPlayer (ref), hideTree (ref), u54 (ref)
        if u2 then
            local u74 = p73 == LocalPlayer;

            if p73.Character then
                hideTree(p73.Character, u74);
            end;

            table.insert(u54, p73.CharacterAdded:Connect(function(p75) -- Line: 514
                -- upvalues: u2 (ref), hideTree (ref), u74 (copy)
                if u2 then
                    hideTree(p75, u74);
                end;
            end));
        end;
    end));
    table.insert(u54, RunService.RenderStepped:Connect(keepHidden));
    local v76 = TextChatService:FindFirstChildOfClass("BubbleChatConfiguration");

    if v76 and u55 == nil then
        u55 = v76.Enabled;
        v76.Enabled = false;
    end;
end;

local function showEverything() -- Line: 582
    -- upvalues: u54 (ref), TextChatService (copy), u55 (ref), u50 (ref), u51 (ref), u52 (ref), u53 (ref)
    for _, v in ipairs(u54) do
        v:Disconnect();
    end;

    u54 = {};
    local v77 = TextChatService:FindFirstChildOfClass("BubbleChatConfiguration");

    if v77 and u55 ~= nil then
        v77.Enabled = u55;
    end;

    u55 = nil;

    for i, v in pairs(u50) do
        i.LocalTransparencyModifier = v;
    end;

    for i, v in pairs(u51) do
        if v then
            i.Enabled = true;
        end;
    end;

    for i, v in pairs(u52) do
        i.DisplayDistanceType = v;
    end;

    u50 = {};
    u51 = {};
    u52 = {};
    u53 = {};
end;

local function holdBeequipsVisible(p78) -- Line: 618
    local BeequipHiveView = require(game.ReplicatedStorage.Beequips.BeequipHiveView);

    if not BeequipHiveView.SetHeldVisible then
        return;
    end;

    if p78 then
        BeequipHiveView.Init();
    end;

    BeequipHiveView.SetHeldVisible(p78);
end;

local ActivateButton = ScreenGui:WaitForChild("ActivateButton");

local function scaleGui(p79, p80, p81) -- Line: 634
    -- upvalues: scaleGui (copy)
    for _, child in ipairs(p79:GetChildren()) do
        scaleGui(child, p80, false);
    end;

    if p79:IsA("GuiObject") then
        local Size = p79.Size;
        p79.Size = UDim2.new(Size.X.Scale, Size.X.Offset * p80, Size.Y.Scale, Size.Y.Offset * p80);

        if not p81 then
            local Position = p79.Position;
            p79.Position = UDim2.new(Position.X.Scale, Position.X.Offset * p80, Position.Y.Scale, Position.Y.Offset * p80);
        end;

        p79.BorderSizePixel = math.floor(p79.BorderSizePixel * p80 + 0.5);

        if p79:IsA("TextLabel") or p79:IsA("TextButton") then
            local math_floor_ret = math.floor(p79.TextSize * p80 + 0.5);
            p79.TextSize = math.max(1, math_floor_ret);
        end;
    else
        if p79:IsA("UICorner") then
            local CornerRadius = p79.CornerRadius;
            p79.CornerRadius = UDim.new(CornerRadius.Scale, CornerRadius.Offset * p80);

            return;
        end;

        if p79:IsA("UIStroke") then
            p79.Thickness = p79.Thickness * p80;
        end;
    end;
end;

local u84, u85 = (function() -- Line: 670, Name: makeButton
    -- upvalues: ScreenInfo (copy), ActivateButton (copy), scaleGui (copy), GuiService (copy), UserInputService (copy), ButtonL3 (copy)
    local ScreenGui2 = game:GetService("StarterGui"):FindFirstChild("ScreenGui");

    if ScreenGui2 then
        ScreenGui2 = ScreenGui2:FindFirstChild("ActivateButton");
    end;

    local v82 = 4;
    local v83;

    if ScreenGui2 then
        v83 = ScreenGui2:Clone();
        v82 = ScreenGui2.Position.Y.Offset;
        ScreenInfo.ResizeGui(v83);
    else
        v83 = ActivateButton:Clone();
    end;

    scaleGui(v83, 0.6, true);
    v83.Name = "HiveViewButton";
    v83.ZIndex = 1;
    local KeyTag = v83.KeyTag;
    KeyTag.Visible = true;

    if GuiService:IsTenFootInterface() then
        KeyTag.Text = " ";
        KeyTag.GamepadButtonIcon.Visible = true;
        KeyTag.GamepadButtonIcon.Image = UserInputService:GetImageForKeyCode(ButtonL3);
    else
        KeyTag.GamepadButtonIcon.Visible = false;

        if UserInputService.TouchEnabled then
            KeyTag.Text = " Tap ";
            KeyTag.TextScaled = true;
        else
            KeyTag.Text = "R";
        end;
    end;

    v83.BigTextBox.Visible = false;
    v83.TextBox.Visible = true;
    v83.TextBox.Text = "";

    return v83, v82;
end)();
local Size = u84.TextBox.Size;

local function getButtonPos() -- Line: 720
    -- upvalues: ActivateButton (copy), u84 (copy), ScreenInfo (copy), ScreenGui (copy), u85 (copy)
    local Size2 = ActivateButton.Size;
    local Size3 = u84.Size;
    local v86 = Size2.X.Offset / 2 + 8 * ScreenInfo.GetTileScale() + Size3.X.Offset / 2;

    if v86 + Size3.X.Offset / 2 + 6 * ScreenInfo.GetTileScale() <= ScreenGui.AbsoluteSize.X / 2 then
        return UDim2.new(0.5, math.floor(v86 + 0.5), 0, u85 + math.floor((Size2.Y.Offset - Size3.Y.Offset) / 2 + 0.5));
    end;

    return UDim2.new(0.5, 0, 0, u85 + Size2.Y.Offset + 6 * ScreenInfo.GetTileScale());
end;

u8 = function() -- Line: 747
    -- upvalues: getButtonPos (copy), u84 (copy), ScreenGui (copy)
    local v87 = getButtonPos();
    local Size2 = u84.Size;
    local v88 = ScreenGui.AbsoluteSize.X / 2 + v87.X.Offset;

    return v88 - Size2.X.Offset / 2, v88 + Size2.X.Offset / 2, v87.Y.Offset + Size2.Y.Offset;
end;

local function getButtonHideY() -- Line: 756
    -- upvalues: ActivateButton (copy), u84 (copy)
    local Offset = ActivateButton.Size.Y.Offset;

    return -(Offset * 2 + 32) + math.floor((Offset - u84.Size.Y.Offset) / 2 + 0.5);
end;

local u89 = getButtonPos();
local Offset = ActivateButton.Size.Y.Offset;
local UDim2_new_ret = UDim2.new(0.5, u89.X.Offset, 0, -(Offset * 2 + 32) + math.floor((Offset - u84.Size.Y.Offset) / 2 + 0.5));
local u90 = false;
local u91 = nil;
u84.Position = UDim2_new_ret;
u84.Visible = true;
u84.Parent = ScreenGui;

local function updateButtonLook() -- Line: 789
    -- upvalues: u2 (ref), u91 (ref), u84 (copy), Size (copy), ScreenGui (copy)
    local v92 = u2 and "Exit Hive View" or "View Hive";

    if v92 == u91 then
        return;
    end;

    u91 = v92;
    local TextBox = u84.TextBox;
    TextBox.Text = v92;
    TextBox.Size = Size:Lerp(UDim2.new(UDim.new(0, 0), Size.Y), 0.2);
    TextBox:TweenSize(Size, "Out", "Quint", 0.15, true);
    local v93 = u2 and "Red" or "Blue";
    local v94 = ScreenGui:FindFirstChild("BoxColor" .. v93);
    local v95 = ScreenGui:FindFirstChild("BorderColor" .. v93);

    if v94 then
        u84.BackgroundColor3 = v94.Value;
    end;

    if v95 then
        u84.BorderColor3 = v95.Value;
    end;
end;

local u96 = false;

local function pressButton() -- Line: 812
    -- upvalues: u96 (ref), u90 (ref), u2 (ref), u1 (copy)
    if u96 or not u90 then
        return;
    end;

    u96 = true;

    if u2 then
        u1.Close();
    else
        u1.Open();
    end;

    task.wait(0.1);
    u96 = false;
end;

local function keyAction(p97, p98, p99) -- Line: 830
    -- upvalues: u96 (ref), u90 (ref), u2 (ref), u1 (copy)
    if u96 or not u90 then
        return Enum.ContextActionResult.Pass;
    end;

    if p98 == Enum.UserInputState.Begin and not u96 then
        if not u90 then
            return;
        end;

        u96 = true;

        if u2 then
            u1.Close();
        else
            u1.Open();
        end;

        task.wait(0.1);
        u96 = false;
    end;
end;

u84.MouseButton1Click:Connect(function() -- Line: 842
    -- upvalues: u96 (ref), u90 (ref), u2 (ref), u1 (copy)
    if not u96 then
        if not u90 then
            return;
        end;

        u96 = true;

        if u2 then
            u1.Close();
        else
            u1.Open();
        end;

        task.wait(0.1);
        u96 = false;
    end;
end);

local function hideButton() -- Line: 846
    -- upvalues: u90 (ref), u84 (copy), UDim2_new_ret (ref), ContextActionService (copy)
    if not u90 then
        return;
    end;

    u90 = false;
    u84:TweenPosition(UDim2_new_ret, "Out", "Quad", 0.1, true);
    ContextActionService:UnbindAction("hiveViewKeyPress");
end;

local function showButton() -- Line: 853
    -- upvalues: u90 (ref), u84 (copy), ActivateButton (copy), u89 (ref), getButtonPos (copy), UDim2_new_ret (ref), ContextActionService (copy), keyAction (copy), R (copy), ButtonL3 (copy)
    if u90 then
        return;
    end;

    u90 = true;
    u84.ZIndex = math.max(ActivateButton.ZIndex - 1, 1);
    u89 = getButtonPos();
    UDim2_new_ret = UDim2.new(0.5, u89.X.Offset, 0, UDim2_new_ret.Y.Offset);
    u84.Position = UDim2.new(0.5, u89.X.Offset, 0, u84.Position.Y.Offset);
    u84:TweenPosition(u89, "Out", "Back", 0.25, true);
    ContextActionService:BindAction("hiveViewKeyPress", keyAction, false, R, ButtonL3);
end;

local u100 = false;
local u101 = {};

local function getHotbar() -- Line: 882
    return require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();
end;

local function hideHud() -- Line: 887
    -- upvalues: u100 (ref), Activatables (copy), ScreenGui (copy), u101 (ref)
    if u100 then
        return;
    end;

    u100 = true;
    Activatables.HideButton();
    Activatables.Update();
    local Active = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();

    if Active then
        Active:Hide();
    end;

    for _, child in ipairs(ScreenGui:GetChildren()) do
        if child.Name == "TileGrid" and (child:IsA("GuiObject") and (child.Position.Y.Scale > 0.5 and child.Visible)) then
            child.Visible = false;
            table.insert(u101, child);
        end;
    end;
end;

local function showHud() -- Line: 915
    -- upvalues: u100 (ref), u101 (ref), Activatables (copy)
    if not u100 then
        return;
    end;

    u100 = false;

    for _, v in ipairs(u101) do
        v.Visible = true;
    end;

    u101 = {};
    Activatables.ShowButton();
    local Active = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();

    if Active then
        Active:Reveal();
    end;
end;

local function closeView() -- Line: 937
    -- upvalues: u2 (ref), u3 (ref), u5 (ref), u6 (ref), CameraTools (copy), showEverything (copy), holdBeequipsVisible (copy), showHud (copy), updateButtonLook (copy)
    if not u2 then
        return;
    end;

    u2 = false;
    u3 = nil;

    if u5 then
        u5:Cancel();
        u5:Destroy();
        u5 = nil;
    end;

    u6 = nil;
    CameraTools.CFrame = nil;
    CameraTools.CameraType = "Custom";
    local success, result = pcall(showEverything);

    if not success then
        warn("HiveView could not show everything again: " .. tostring(result));
    end;

    local success2, result2 = pcall(holdBeequipsVisible, false);

    if not success2 then
        warn("HiveView could not let go of the Beequip pictures: " .. tostring(result2));
    end;

    local success3, result3 = pcall(showHud);

    if not success3 then
        warn("HiveView could not bring the Make Honey button and the hotbar back: " .. tostring(result3));
    end;

    updateButtonLook();
end;

function u1.IsOpen() -- Line: 974
    -- upvalues: u2 (ref)
    return u2;
end;

function u1.Open() -- Line: 978
    -- upvalues: u2 (ref), u1 (copy), u4 (ref), hiveStoodAt (copy), LocalPlayer (copy)
    if u2 or not (u1.Enabled and u4) then
        return;
    end;

    if not hiveStoodAt() then
        return;
    end;

    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui");

    if PlayerGui then
        PlayerGui = PlayerGui:FindFirstChild("Camera");
    end;

    if PlayerGui then
        PlayerGui = PlayerGui:FindFirstChild("CamState");
    end;

    if not PlayerGui or PlayerGui.Value ~= "Default" then
        return;
    end;

    PlayerGui.Value = "HiveView";
end;

function u1.Close() -- Line: 992
    -- upvalues: LocalPlayer (copy)
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui");

    if PlayerGui then
        PlayerGui = PlayerGui:FindFirstChild("Camera");
    end;

    if PlayerGui then
        PlayerGui = PlayerGui:FindFirstChild("CamState");
    end;

    if PlayerGui and PlayerGui.Value == "HiveView" then
        PlayerGui.Value = "Default";
    end;
end;

function u1.Toggle() -- Line: 1001
    -- upvalues: u2 (ref), u1 (copy)
    if u2 then
        u1.Close();

        return;
    end;

    u1.Open();
end;

function u1.SlotPartUnderMouse() -- Line: 1009
    -- upvalues: u2 (ref), u3 (ref), LocalPlayer (copy), RaycastParams_new_ret (copy)
    if not (u2 and u3) then
        return nil;
    end;

    local Cells = u3:FindFirstChild("Cells");

    if not Cells then
        return nil;
    end;

    local UnitRay = LocalPlayer:GetMouse().UnitRay;
    RaycastParams_new_ret.FilterDescendantsInstances = { Cells };
    local v102 = workspace:Raycast(UnitRay.Origin, UnitRay.Direction * 1000, RaycastParams_new_ret);

    if v102 then
        v102 = v102.Instance;
    end;

    while v102 and (v102.Parent and v102.Parent.Parent ~= Cells) do
        v102 = v102.Parent;

        if v102 == Cells then
            return nil;
        end;
    end;

    return v102;
end;

function u1.CameraReady() -- Line: 1039
    -- upvalues: u4 (ref)
    u4 = true;
end;

function u1.CameraInit(p103, p104) -- Line: 1045
    -- upvalues: u1 (copy), hiveStoodAt (copy), computeView (copy), u2 (ref), u3 (ref), CFrameValue (copy), CameraTools (copy), moveCameraTo (copy), hideEverything (copy), holdBeequipsVisible (copy), hideHud (copy), updateButtonLook (copy)
    local v105 = u1.Enabled and hiveStoodAt();
    local v106;

    if v105 then
        v106 = computeView(v105, p104);
    else
        v106 = v105;
    end;

    if not v106 then
        return "Default";
    end;

    u2 = true;
    u3 = v105;
    CFrameValue.Value = CameraTools.GetActiveCFrame();
    CameraTools.CameraType = "Scriptable";
    CameraTools.CFrame = CFrameValue.Value;
    moveCameraTo(v106);
    local success, result = pcall(hideEverything);

    if not success then
        warn("HiveView could not hide the players and the bees: " .. tostring(result));
    end;

    local success2, result2 = pcall(holdBeequipsVisible, true);

    if not success2 then
        warn("HiveView could not show the Beequip pictures: " .. tostring(result2));
    end;

    local success3, result3 = pcall(hideHud);

    if not success3 then
        warn("HiveView could not put the Make Honey button and the hotbar away: " .. tostring(result3));
    end;

    updateButtonLook();
end;

function u1.CameraUpdate(p107, p108) -- Line: 1081
    -- upvalues: u2 (ref), CameraTools (copy), CFrameValue (copy)
    if not u2 then
        return "Default";
    end;

    CameraTools.CFrame = CFrameValue.Value;
end;

function u1.CameraClose(p109, p110) -- Line: 1091
    -- upvalues: closeView (copy)
    closeView();
end;

function u1.Update() -- Line: 1098
    -- upvalues: u1 (copy), hiveStoodAt (copy), LocalPlayer (copy), u2 (ref), closeView (copy), u3 (ref), forgetGone (copy), hideAgain (copy), computeView (copy), u6 (ref), moveCameraTo (copy), u4 (ref), showButton (copy), u90 (ref), u84 (copy), UDim2_new_ret (ref), ContextActionService (copy), updateButtonLook (copy)
    local v111;

    if u1.Enabled then
        v111 = hiveStoodAt();
    else
        v111 = nil;
    end;

    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui");

    if PlayerGui then
        PlayerGui = PlayerGui:FindFirstChild("Camera");
    end;

    if PlayerGui then
        PlayerGui = PlayerGui:FindFirstChild("CamState");
    end;

    if PlayerGui then
        PlayerGui = PlayerGui.Value;
    end;

    if u2 then
        if PlayerGui == "HiveView" then
            if v111 == u3 then
                forgetGone();
                hideAgain();
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if workspace_CurrentCamera then
                    workspace_CurrentCamera = computeView(v111, workspace_CurrentCamera);
                end;

                if workspace_CurrentCamera and (u6 and (workspace_CurrentCamera.Position - u6.Position).Magnitude > 0.05) then
                    moveCameraTo(workspace_CurrentCamera);
                end;
            else
                u1.Close();
            end;
        else
            closeView();
        end;
    end;

    if v111 and (u4 and (PlayerGui == "Default" or PlayerGui == "HiveView")) then
        showButton();
    elseif u90 then
        u90 = false;
        u84:TweenPosition(UDim2_new_ret, "Out", "Quad", 0.1, true);
        ContextActionService:UnbindAction("hiveViewKeyPress");
    end;

    updateButtonLook();
end;

return u1;