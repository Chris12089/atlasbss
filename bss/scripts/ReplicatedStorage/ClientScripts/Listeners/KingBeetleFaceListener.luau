-- Decompiled with Potassium's decompiler.

local v1 = {};
local RunService = game:GetService("RunService");
local Lighting = game:GetService("Lighting");
local GuiService = game:GetService("GuiService");
local TweenService = game:GetService("TweenService");
local Players = game:GetService("Players");
local Events = require(game.ReplicatedStorage.Events);
local Color3_fromRGB_ret = Color3.fromRGB(255, 240, 30);
local u2 = { 0.135, 0.39, 0.615 };
local Color3_fromRGB_ret2 = Color3.fromRGB(110, 255, 225);
local u3 = { 0.115, 0.315, 0.52, 0.715, 0.915 };
local Font_new_ret = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Bold);
local u4 = { 0.15, 0.6 };
local u5 = { 1.2, 4.5 };
local u6 = { 2, 5 };
local u7 = { 0.07, 0.14 };
local u8 = { 0.6, 1.35 };
local u9 = {
    Crawlers = 132.2
};
local u10 = {
    ServerMessage = true,
    ErrorMessage = true,
    MessagePromptBox = true
};
local u11 = {
    CursorLayer = true
};
local u12 = {
    KingBeetleFaceLetters = true,
    ShutdownGUI = true,
    LoadingScreenGui = true,
    TouchGui = true
};
local Color3_new_ret = Color3.new(0, 0, 0);
local u13 = nil;
local Random_new_ret = Random.new();

local function between(p14) -- Line: 252
    -- upvalues: Random_new_ret (copy)
    return p14[1] + Random_new_ret:NextNumber() * (p14[2] - p14[1]);
end;

local function settle(p15) -- Line: 257
    return 1 - (1 - math.clamp(p15, 0, 1)) ^ 1.5;
end;

local function getFace(p16) -- Line: 266
    if not (p16 and p16.Parent) then
        return nil;
    end;

    local v17 = p16:FindFirstChild("VisibleHead") or (p16:FindFirstChild("Head") or p16.PrimaryPart);
    local v18 = p16:FindFirstChild("TorsoShell") or p16.PrimaryPart;

    if not (v17 and v18) then
        return nil;
    end;

    local v19 = (v17.Position - v18.Position) * Vector3.new(1, 0, 1);

    if v19.Magnitude < 0.1 then
        v19 = v18.CFrame.LookVector * Vector3.new(1, 0, 1);
    end;

    return v17.Position, (v19.Magnitude < 0.01 and Vector3.new(0, 0, -1) or v19).Unit;
end;

local function getCloseUp(p20) -- Line: 280
    -- upvalues: getFace (copy)
    local v21, v22 = getFace(p20.Monster);

    if not v21 then
        return p20.CloseUp;
    end;

    local v23 = v21 + Vector3.new(0, 1.3, 0);
    local v24 = v21 + v22 * 13.5 + Vector3.new(0, 2.3, 0);

    if p20.MapOnly then
        local v25 = workspace:Raycast(v23, v24 - v23, p20.MapOnly);

        if v25 then
            local math_max_ret = math.max((v25.Position - v23).Magnitude - 1.5, 5);
            v24 = v23 + (v24 - v23).Unit * math_max_ret;
        end;
    end;

    p20.CloseUp = CFrame.lookAt(v24, v23);

    return p20.CloseUp;
end;

local function getLockedView(p26, p27) -- Line: 301
    -- upvalues: Players (copy), getFace (copy)
    local Character = Players.LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    if not Character then
        return p26.Locked;
    end;

    local v28 = Character.Position + Vector3.new(0, 1.5, 0);
    local LookDirection = p26.LookDirection;
    local v29 = getFace(p26.Monster);

    if v29 then
        local v30 = v29 + Vector3.new(0, 1.3, 0) - v28;

        if v30.Magnitude > 1 then
            LookDirection = v30.Unit;

            if math.abs(LookDirection.Y) > 0.97 then
                local Vector3_new_ret = Vector3.new(LookDirection.X, 0, LookDirection.Z);

                if Vector3_new_ret.Magnitude < 0.001 then
                    Vector3_new_ret = Character.CFrame.LookVector * Vector3.new(1, 0, 1);
                end;

                local v31 = Vector3_new_ret.Unit * 0.24310491562286443;
                local v32 = math.sign(LookDirection.Y) * 0.97;
                LookDirection = (v31 + Vector3.new(0, v32, 0)).Unit;
            end;
        end;
    end;

    local v33 = LookDirection or Character.CFrame.LookVector;

    if p26.LookDirection then
        local v34 = p26.LookDirection:Lerp(v33, 1 - math.exp(-p27 * 14));

        if v34.Magnitude > 0.001 then
            v33 = v34.Unit;
        end;

        p26.LookDirection = v33;
    else
        p26.LookDirection = v33;
    end;

    p26.Locked = CFrame.lookAt(v28, v28 + p26.LookDirection);

    return p26.Locked;
end;

local function isWornEffect(p35) -- Line: 346
    if p35:IsA("Trail") then
        return true;
    end;

    if not p35:IsA("ParticleEmitter") then
        return false;
    end;

    local v36 = p35:FindFirstAncestorWhichIsA("Accessory");
    local v37;

    if v36 == nil then
        v37 = false;
    else
        v37 = string.sub(v36.Name, -5) == "Guard";
    end;

    return v37;
end;

local function setWornEffectsHidden(p38, p39, p40) -- Line: 359
    p38.EffectsOff = p38.EffectsOff or {};

    if p40 then
        for _, v in ipairs(p39) do
            if v.Enabled then
                p38.EffectsOff[v] = true;
                v.Enabled = false;
                v:Clear();
            end;
        end;

        return;
    end;

    for i in pairs(p38.EffectsOff) do
        if i.Parent then
            i.Enabled = true;
        end;
    end;

    p38.EffectsOff = {};
end;

local function setBodyHidden(p41, p42) -- Line: 377
    -- upvalues: Players (copy), setWornEffectsHidden (copy)
    local os_clock_ret = os.clock();

    if p41.BodyHidden ~= p42 or (p41.BodyListedUntil or 0) <= os_clock_ret then
        p41.BodyHidden = p42;
        p41.BodyListedUntil = os_clock_ret + 0.5;
        p41.BodyParts = {};
        local v43 = {};
        local Character = Players.LocalPlayer.Character;

        if Character then
            for _, descendant in ipairs(Character:GetDescendants()) do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    table.insert(p41.BodyParts, descendant);
                else
                    local v44;

                    if descendant:IsA("Trail") then
                        v44 = true;
                    elseif descendant:IsA("ParticleEmitter") then
                        local v45 = descendant:FindFirstAncestorWhichIsA("Accessory");

                        if v45 == nil then
                            v44 = false;
                        else
                            v44 = string.sub(v45.Name, -5) == "Guard";
                        end;
                    else
                        v44 = false;
                    end;

                    if v44 then
                        table.insert(v43, descendant);
                    end;
                end;
            end;
        end;

        setWornEffectsHidden(p41, v43, p42);
    end;

    local v46 = p42 and 1 or 0;

    for _, v in ipairs(p41.BodyParts) do
        v.LocalTransparencyModifier = v46;
    end;
end;

local function setMovementStopped(p47, p48) -- Line: 404
    if p47.MovementStopped == p48 then
        return;
    end;

    p47.MovementStopped = p48;
    local CameraTools = require(game.ReplicatedStorage.CameraTools);

    if p48 then
        CameraTools.DisablePlayerMovement();

        return;
    end;

    CameraTools.EnablePlayerMovement();
end;

local function hideInterface(u49) -- Line: 415
    -- upvalues: u13 (ref), u10 (copy), u11 (copy), u12 (copy), Players (copy)
    u49.Hidden = {};
    u49.HiddenParts = {};
    u49.InterfaceConnections = {};

    local function watch(p50, u51) -- Line: 421
        -- upvalues: u49 (copy), u13 (ref)
        table.insert(u49.InterfaceConnections, p50:Connect(function(...) -- Line: 422
            -- upvalues: u13 (ref), u49 (ref), u51 (copy)
            if u13 == u49 then
                u51(...);
            end;
        end));
    end;

    local function keepOff(u52) -- Line: 428
        -- upvalues: u49 (copy), u13 (ref)
        local function off() -- Line: 429
            -- upvalues: u52 (copy), u49 (ref)
            if u52.Enabled then
                u49.Hidden[u52] = true;
                u52.Enabled = false;
            end;
        end;

        if u52.Enabled then
            u49.Hidden[u52] = true;
            u52.Enabled = false;
        end;

        local PropertyChangedSignal = u52:GetPropertyChangedSignal("Enabled");
        table.insert(u49.InterfaceConnections, PropertyChangedSignal:Connect(function(...) -- Line: 422
            -- upvalues: u13 (ref), u49 (ref), off (copy)
            if u13 == u49 then
                off(...);
            end;
        end));
    end;

    local function hideMain(u53) -- Line: 441
        -- upvalues: u49 (copy), u10 (ref), u11 (ref), u13 (ref)
        u49.MainGui = u53;
        u49.MainWasOn = u53.Enabled;

        local function isAlert(p54) -- Line: 446
            -- upvalues: u10 (ref)
            local v55 = p54:IsA("GuiObject") and u10[p54.Name] == true;

            return v55;
        end;

        local function isOther(p56) -- Line: 449
            -- upvalues: u10 (ref), u11 (ref)
            local v57 = p56:IsA("GuiObject") and not u10[p56.Name] and not u11[p56.Name];

            return v57;
        end;

        local function isAlertUp() -- Line: 452
            -- upvalues: u53 (copy), u10 (ref)
            for _, child in ipairs(u53:GetChildren()) do
                local v58 = child:IsA("GuiObject") and u10[child.Name] == true;

                if v58 and child.Visible then
                    return true;
                end;
            end;

            return false;
        end;

        local function hidePart(p59) -- Line: 458
            -- upvalues: u49 (ref)
            if p59.Visible then
                u49.HiddenParts[p59] = true;
                p59.Visible = false;
            end;
        end;

        local function refresh() -- Line: 466
            -- upvalues: isAlertUp (copy), u49 (ref), u53 (copy), u10 (ref), u11 (ref)
            local v60 = isAlertUp();

            if not v60 or u49.AlertUp then
                if not v60 and u49.AlertUp ~= false then
                    u49.AlertUp = false;
                    u53.Enabled = false;

                    for i in pairs(u49.HiddenParts) do
                        if i.Parent then
                            i.Visible = true;
                        end;
                    end;

                    u49.HiddenParts = {};
                end;

                return;
            end;

            u49.AlertUp = true;

            for _, child in ipairs(u53:GetChildren()) do
                local v61 = child:IsA("GuiObject") and not u10[child.Name] and not u11[child.Name];

                if v61 and child.Visible then
                    u49.HiddenParts[child] = true;
                    child.Visible = false;
                end;
            end;

            u53.Enabled = true;
        end;

        local function watchPart(u62) -- Line: 484
            -- upvalues: u10 (ref), refresh (copy), u49 (ref), u13 (ref), u11 (ref)
            local v63 = u62:IsA("GuiObject") and u10[u62.Name] == true;

            if v63 then
                local PropertyChangedSignal = u62:GetPropertyChangedSignal("Visible");
                local u64 = refresh;
                table.insert(u49.InterfaceConnections, PropertyChangedSignal:Connect(function(...) -- Line: 422
                    -- upvalues: u13 (ref), u49 (ref), u64 (copy)
                    if u13 == u49 then
                        u64(...);
                    end;
                end));

                return;
            end;

            local v65 = u62:IsA("GuiObject") and not u10[u62.Name] and not u11[u62.Name];

            if v65 then
                local PropertyChangedSignal = u62:GetPropertyChangedSignal("Visible");

                local function u67() -- Line: 489
                    -- upvalues: u49 (ref), u62 (copy)
                    if u49.AlertUp then
                        local v66 = u62;

                        if v66.Visible then
                            u49.HiddenParts[v66] = true;
                            v66.Visible = false;
                        end;
                    end;
                end;

                table.insert(u49.InterfaceConnections, PropertyChangedSignal:Connect(function(...) -- Line: 422
                    -- upvalues: u13 (ref), u49 (ref), u67 (copy)
                    if u13 == u49 then
                        u67(...);
                    end;
                end));
            end;
        end;

        for _, child in ipairs(u53:GetChildren()) do
            watchPart(child);
        end;

        local function u71(p68) -- Line: 495
            -- upvalues: watchPart (copy), u10 (ref), refresh (copy), u49 (ref), u11 (ref)
            watchPart(p68);
            local v69 = p68:IsA("GuiObject") and u10[p68.Name] == true;

            if v69 then
                refresh();

                return;
            end;

            if u49.AlertUp then
                local v70 = p68:IsA("GuiObject") and not u10[p68.Name] and not u11[p68.Name];

                if v70 and p68.Visible then
                    u49.HiddenParts[p68] = true;
                    p68.Visible = false;
                end;
            end;
        end;

        table.insert(u49.InterfaceConnections, u53.ChildAdded:Connect(function(...) -- Line: 422
            -- upvalues: u13 (ref), u49 (ref), u71 (copy)
            if u13 == u49 then
                u71(...);
            end;
        end));
        local PropertyChangedSignal = u53:GetPropertyChangedSignal("Enabled");

        local function u73() -- Line: 505
            -- upvalues: u49 (ref), u53 (copy)
            local v72 = u49.AlertUp == true;

            if u53.Enabled ~= v72 then
                u53.Enabled = v72;
            end;
        end;

        table.insert(u49.InterfaceConnections, PropertyChangedSignal:Connect(function(...) -- Line: 422
            -- upvalues: u13 (ref), u49 (ref), u73 (copy)
            if u13 == u49 then
                u73(...);
            end;
        end));
        refresh();
    end;

    local function hideScreenGui(u74) -- Line: 514
        -- upvalues: u12 (ref), u49 (copy), hideMain (copy), u13 (ref)
        if not u74:IsA("ScreenGui") or u12[u74.Name] then
            return;
        end;

        if u74.Name == "ScreenGui" then
            if not u49.MainGui then
                hideMain(u74);
            end;
        else
            local function u75() -- Line: 429
                -- upvalues: u74 (copy), u49 (ref)
                if u74.Enabled then
                    u49.Hidden[u74] = true;
                    u74.Enabled = false;
                end;
            end;

            if u74.Enabled then
                u49.Hidden[u74] = true;
                u74.Enabled = false;
            end;

            local PropertyChangedSignal = u74:GetPropertyChangedSignal("Enabled");
            table.insert(u49.InterfaceConnections, PropertyChangedSignal:Connect(function(...) -- Line: 422
                -- upvalues: u13 (ref), u49 (ref), u75 (copy)
                if u13 == u49 then
                    u75(...);
                end;
            end));
        end;
    end;

    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");

    for _, child in ipairs(PlayerGui:GetChildren()) do
        if child:IsA("ScreenGui") then
            if not u12[child.Name] then
                if child.Name == "ScreenGui" then
                    if not u49.MainGui then
                        hideMain(child);
                    end;
                else
                    local function u76() -- Line: 429
                        -- upvalues: child (copy), u49 (copy)
                        if child.Enabled then
                            u49.Hidden[child] = true;
                            child.Enabled = false;
                        end;
                    end;

                    if child.Enabled then
                        u49.Hidden[child] = true;
                        child.Enabled = false;
                    end;

                    local PropertyChangedSignal = child:GetPropertyChangedSignal("Enabled");
                    table.insert(u49.InterfaceConnections, PropertyChangedSignal:Connect(function(...) -- Line: 422
                        -- upvalues: u13 (ref), u49 (copy), u76 (copy)
                        if u13 == u49 then
                            u76(...);
                        end;
                    end));
                end;
            end;
        end;
    end;

    table.insert(u49.InterfaceConnections, PlayerGui.ChildAdded:Connect(function(...) -- Line: 422
        -- upvalues: u13 (ref), u49 (copy), hideScreenGui (copy)
        if u13 == u49 then
            hideScreenGui(...);
        end;
    end));

    local function hideBillboard(u77) -- Line: 528
        -- upvalues: u49 (copy), u13 (ref)
        if u77:IsA("BillboardGui") then
            local function u78() -- Line: 429
                -- upvalues: u77 (copy), u49 (ref)
                if u77.Enabled then
                    u49.Hidden[u77] = true;
                    u77.Enabled = false;
                end;
            end;

            if u77.Enabled then
                u49.Hidden[u77] = true;
                u77.Enabled = false;
            end;

            local PropertyChangedSignal = u77:GetPropertyChangedSignal("Enabled");
            table.insert(u49.InterfaceConnections, PropertyChangedSignal:Connect(function(...) -- Line: 422
                -- upvalues: u13 (ref), u49 (ref), u78 (copy)
                if u13 == u49 then
                    u78(...);
                end;
            end));
        end;
    end;

    if u49.Monster then
        for _, descendant in ipairs(u49.Monster:GetDescendants()) do
            if descendant:IsA("BillboardGui") then
                local function u79() -- Line: 429
                    -- upvalues: descendant (copy), u49 (copy)
                    if descendant.Enabled then
                        u49.Hidden[descendant] = true;
                        descendant.Enabled = false;
                    end;
                end;

                if descendant.Enabled then
                    u49.Hidden[descendant] = true;
                    descendant.Enabled = false;
                end;

                local PropertyChangedSignal = descendant:GetPropertyChangedSignal("Enabled");
                table.insert(u49.InterfaceConnections, PropertyChangedSignal:Connect(function(...) -- Line: 422
                    -- upvalues: u13 (ref), u49 (copy), u79 (copy)
                    if u13 == u49 then
                        u79(...);
                    end;
                end));
            end;
        end;

        table.insert(u49.InterfaceConnections, u49.Monster.DescendantAdded:Connect(function(...) -- Line: 422
            -- upvalues: u13 (ref), u49 (copy), hideBillboard (copy)
            if u13 == u49 then
                hideBillboard(...);
            end;
        end));
    end;

    local Particles = workspace:FindFirstChild("Particles");

    if Particles then
        for _, descendant in ipairs(Particles:GetDescendants()) do
            if descendant:IsA("BillboardGui") then
                local function u80() -- Line: 429
                    -- upvalues: descendant (copy), u49 (copy)
                    if descendant.Enabled then
                        u49.Hidden[descendant] = true;
                        descendant.Enabled = false;
                    end;
                end;

                if descendant.Enabled then
                    u49.Hidden[descendant] = true;
                    descendant.Enabled = false;
                end;

                local PropertyChangedSignal = descendant:GetPropertyChangedSignal("Enabled");
                table.insert(u49.InterfaceConnections, PropertyChangedSignal:Connect(function(...) -- Line: 422
                    -- upvalues: u13 (ref), u49 (copy), u80 (copy)
                    if u13 == u49 then
                        u80(...);
                    end;
                end));
            end;
        end;

        table.insert(u49.InterfaceConnections, Particles.DescendantAdded:Connect(function(...) -- Line: 422
            -- upvalues: u13 (ref), u49 (copy), hideBillboard (copy)
            if u13 == u49 then
                hideBillboard(...);
            end;
        end));
    end;
end;

local function showInterface(p81) -- Line: 543
    if not p81.Hidden then
        return;
    end;

    for _, v in ipairs(p81.InterfaceConnections) do
        v:Disconnect();
    end;

    for i in pairs(p81.HiddenParts) do
        if i.Parent then
            i.Visible = true;
        end;
    end;

    if p81.MainGui and p81.MainGui.Parent then
        p81.MainGui.Enabled = p81.MainWasOn;
    end;

    for i in pairs(p81.Hidden) do
        if i.Parent then
            i.Enabled = true;
        end;
    end;

    p81.Hidden = nil;
end;

local function makeLetters(u82) -- Line: 561
    -- upvalues: Font_new_ret (copy), Color3_fromRGB_ret (copy), u2 (copy), Color3_fromRGB_ret2 (copy), u3 (copy), Players (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "KingBeetleFaceLetters";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = -1;
    u82.Letters = {};

    local function column(p83, p84, p85, p86, p87, p88) -- Line: 571
        -- upvalues: Font_new_ret (ref), ScreenGui (copy), u82 (copy)
        for i = 1, #p83 do
            local v89 = {
                Across = p85,
                Down = p86[i] or p86[#p86],
                Toward = p88,
                Labels = {}
            };
            local v90 = i;

            for i2 = 8, 0, -1 do
                local TextLabel = Instance.new("TextLabel");
                TextLabel.Name = string.sub(p83, v90, v90) .. i2;
                TextLabel.BackgroundTransparency = 1;
                TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                TextLabel.SizeConstraint = Enum.SizeConstraint.RelativeYY;
                TextLabel.Size = UDim2.fromScale(p87, p87);
                TextLabel.Position = UDim2.fromScale(p85, v89.Down);
                TextLabel.FontFace = Font_new_ret;
                TextLabel.TextScaled = true;
                TextLabel.Text = string.sub(p83, v90, v90);
                TextLabel.TextColor3 = p84;
                TextLabel.TextTransparency = 1;
                TextLabel.Parent = ScreenGui;
                v89.Labels[i2] = TextLabel;
                local _ = i2;
            end;

            table.insert(u82.Letters, v89);
        end;
    end;

    column("BEE", Color3_fromRGB_ret, 0.052, u2, 0.1, 1);
    column("SWARM", Color3_fromRGB_ret2, 0.958, u3, 0.08, -1);
    ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui");
    u82.LettersGui = ScreenGui;
end;

local function getCameraAt(p91, p92) -- Line: 604
    local CameraTrail = p91.CameraTrail;

    for i = #CameraTrail, 1, -1 do
        local v93 = CameraTrail[i];

        if v93.Time <= p92 then
            local v94 = CameraTrail[i + 1];

            if not v94 then
                return v93.View;
            end;

            local v95 = v94.Time - v93.Time;

            return v93.View:Lerp(v94.View, v95 <= 0 and 1 or (p92 - v93.Time) / v95);
        end;

        local _ = i;
    end;

    return CameraTrail[1] and CameraTrail[1].View;
end;

local function updateLetters(p96, p97) -- Line: 619
    -- upvalues: GuiService (copy), getCameraAt (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local os_clock_ret = os.clock();
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local v98 = 0.3 * ViewportSize.Y;

    for i, v in ipairs(p96.Letters) do
        local math_clamp_ret = math.clamp((p97 - (i - 1) * 0.08) / 0.25, 0, 1);
        local Vector2_new_ret = Vector2.new(v.Across * ViewportSize.X, v.Down * ViewportSize.Y);
        v.Labels[0].Position = UDim2.fromOffset(Vector2_new_ret.X, Vector2_new_ret.Y);
        v.Labels[0].TextTransparency = 1 - math_clamp_ret;
        local v99 = workspace_CurrentCamera.CFrame:VectorToObjectSpace(workspace_CurrentCamera:ViewportPointToRay(Vector2_new_ret.X, Vector2_new_ret.Y).Direction);
        local v100 = v;

        for i2 = 1, 8 do
            local v101 = v100.Labels[i2];
            local Vector2_zero = Vector2.zero;
            local v102;

            if ReducedMotionEnabled then
                v102 = nil;
            else
                v102 = getCameraAt(p96, os_clock_ret - i2 * 0.045);
            end;

            if v102 then
                local v103 = workspace_CurrentCamera:WorldToViewportPoint(v102.Position + v102:VectorToWorldSpace(v99) * 30);

                if v103.Z > 0 then
                    Vector2_zero = (Vector2.new(v103.X, v103.Y) - Vector2_new_ret) * 0.6;
                else
                    Vector2_zero = v100.Behind and v100.Behind[i2] or Vector2.zero;
                end;

                local v104 = v98 * i2 / 8;

                if v104 < Vector2_zero.Magnitude then
                    Vector2_zero = Vector2_zero.Unit * v104;
                end;
            end;

            v100.Behind = v100.Behind or {};
            v100.Behind[i2] = Vector2_zero;
            v101.Position = UDim2.fromOffset(Vector2_new_ret.X + Vector2_zero.X + v100.Toward * i2 * 0.012 * ViewportSize.Y, Vector2_new_ret.Y + Vector2_zero.Y);
            v101.TextTransparency = 1 - math_clamp_ret * 0.45 * (1 - i2 / 9);
            local _ = i2;
        end;
    end;
end;

local function fadeLettersOut(p105) -- Line: 671
    -- upvalues: TweenService (copy)
    local LettersGui = p105.LettersGui;

    if not LettersGui then
        return;
    end;

    local TweenInfo_new_ret = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);

    for _, child in ipairs(LettersGui:GetChildren()) do
        if child:IsA("TextLabel") then
            TweenService:Create(child, TweenInfo_new_ret, {
                TextTransparency = 1
            }):Play();
        end;
    end;

    task.delay(1.2, function() -- Line: 680
        -- upvalues: LettersGui (copy)
        LettersGui:Destroy();
    end);
end;

local function getSongsPlaying() -- Line: 688
    local v106 = {};
    local MusicPlayer = game.ReplicatedStorage:FindFirstChild("MusicPlayer");

    if not MusicPlayer then
        return v106;
    end;

    for _, descendant in ipairs(MusicPlayer:GetDescendants()) do
        if descendant:IsA("Sound") and (descendant.IsPlaying and (descendant.Volume > 0.01 and descendant.TimeLength > 4)) then
            table.insert(v106, descendant);
        end;
    end;

    return v106;
end;

local function glitchSong(p107, p108) -- Line: 700
    -- upvalues: u5 (copy), u4 (copy), getSongsPlaying (copy), u7 (copy), Random_new_ret (copy), u8 (copy), u6 (copy)
    local os_clock_ret = os.clock();

    if os_clock_ret < p107.NextJump then
        return;
    end;

    local v109;

    if p108 then
        v109 = u5;
    else
        v109 = u4;
    end;

    local v110 = getSongsPlaying();

    if p107.StutterLeft > 0 then
        p107.StutterLeft = p107.StutterLeft - 1;

        for _, v in ipairs(v110) do
            if p107.JumpedTo[v] then
                v.TimePosition = p107.JumpedTo[v];
            end;
        end;

        local v111;

        if p107.StutterLeft > 0 then
            local v112 = u7;
            v111 = v112[1] + Random_new_ret:NextNumber() * (v112[2] - v112[1]);
        else
            v111 = v109[1] + Random_new_ret:NextNumber() * (v109[2] - v109[1]);
        end;

        p107.NextJump = os_clock_ret + v111;

        return;
    end;

    p107.JumpedTo = {};

    for _, v in ipairs(v110) do
        local v113 = Random_new_ret:NextNumber() * math.max(v.TimeLength - 3, 0);
        v.TimePosition = v113;
        p107.JumpedTo[v] = v113;

        if p107.RightSpeed[v] == nil then
            p107.RightSpeed[v] = v.PlaybackSpeed;
        end;

        local v114 = p107.RightSpeed[v];
        local v115;

        if Random_new_ret:NextNumber() < 0.3 then
            local v116 = u8;
            v115 = v116[1] + Random_new_ret:NextNumber() * (v116[2] - v116[1]);
        else
            v115 = 1;
        end;

        v.PlaybackSpeed = v114 * v115;
    end;

    p107.Jumps = p107.Jumps + 1;

    if Random_new_ret:NextNumber() >= 0.4 then
        p107.NextJump = os_clock_ret + (v109[1] + Random_new_ret:NextNumber() * (v109[2] - v109[1]));

        return;
    end;

    p107.StutterLeft = Random_new_ret:NextInteger(u6[1], u6[2]);
    local v117 = u7;
    p107.NextJump = os_clock_ret + (v117[1] + Random_new_ret:NextNumber() * (v117[2] - v117[1]));
end;

local function putSongRight(p118) -- Line: 738
    for i, v in pairs(p118.RightSpeed) do
        if i.Parent then
            i.PlaybackSpeed = v;
        end;
    end;

    p118.RightSpeed = {};
end;

local function skipToTriumph(p119) -- Line: 748
    -- upvalues: getSongsPlaying (copy), u9 (copy)
    for _, v in ipairs((getSongsPlaying())) do
        local v120 = p119 or (u9[v.Parent.Name] or v.TimeLength - 8);
        local math_max_ret = math.max(v.TimeLength - 0.5, 0);
        v.TimePosition = math.clamp(v120, 0, math_max_ret);
    end;
end;

local function closeWaysOut(p121, p122) -- Line: 759
    p121.Walls = {};

    if type(p122) ~= "table" then
        return;
    end;

    for _, v in ipairs(p122) do
        if typeof(v) == "Instance" and v:IsA("BasePart") then
            local Part = Instance.new("Part");
            Part.Name = "KingBeetleFaceWall";
            Part.Anchored = true;
            Part.Transparency = 1;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            local v123 = v.Size.X + 3;
            local v124 = v.Size.Y + 3;
            local math_max_ret = math.max(v.Size.Z + 3, 6);
            Part.Size = Vector3.new(v123, v124, math_max_ret);
            Part.CFrame = v.CFrame;
            Part.Parent = workspace;
            table.insert(p121.Walls, Part);
        end;
    end;
end;

local function blackOut(p125, p126, p127) -- Line: 786
    -- upvalues: Color3_new_ret (copy)
    if typeof(p126) == "Instance" and p126:IsA("BasePart") then
        p125.Floor = p126;
        p125.FloorColor = p126.Color;
        p125.FloorMaterial = p126.Material;
        p126.Material = Enum.Material.Neon;
        p126.Color = Color3_new_ret;
    else
        p126 = nil;
    end;

    if typeof(p127) == "Instance" and p127:IsA("BasePart") then
        local v128 = p126 or p127;
        local Part = Instance.new("Part");
        Part.Name = "KingBeetleFaceCeiling";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.Neon;
        Part.Color = Color3_new_ret;
        Part.Size = Vector3.new(v128.Size.X, 0.2, v128.Size.Z);
        Part.CFrame = CFrame.new(v128.Position.X, p127.Position.Y - p127.Size.Y / 2 - 0.2 - 0.1, v128.Position.Z);
        Part.Parent = workspace;
        p125.CeilingSheet = Part;
    end;
end;

local function lightUp(p129) -- Line: 820
    if p129.Floor then
        p129.Floor.Color = p129.FloorColor;
        p129.Floor.Material = p129.FloorMaterial;
        p129.Floor = nil;
    end;

    if p129.CeilingSheet then
        p129.CeilingSheet:Destroy();
        p129.CeilingSheet = nil;
    end;
end;

local u130 = nil;
local u131 = nil;

local function isCameraInLair() -- Line: 839
    -- upvalues: u130 (ref)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return false;
    end;

    if not u130 then
        local Decorations = workspace:FindFirstChild("Decorations");

        if Decorations then
            Decorations = Decorations:FindFirstChild("Misc");
        end;

        if Decorations then
            Decorations = Decorations:FindFirstChild("KingBeetleCaveBlackWalls");
        end;

        if not (Decorations and Decorations:IsA("Model")) then
            return false;
        end;

        local BoundingBox, v132 = Decorations:GetBoundingBox();
        u130 = {
            CFrame = BoundingBox,
            Size = v132
        };
    end;

    local v133 = u130.CFrame:PointToObjectSpace(workspace_CurrentCamera.CFrame.Position);
    local v134 = u130.Size / 2;
    local v135;

    if math.abs(v133.X) <= v134.X and math.abs(v133.Y) <= v134.Y then
        v135 = math.abs(v133.Z) <= v134.Z;
    else
        v135 = false;
    end;

    return v135;
end;

local function holdLairFog() -- Line: 858
    -- upvalues: isCameraInLair (copy), u131 (ref), Lighting (copy)
    if isCameraInLair() then
        if not u131 then
            u131 = {
                Start = Lighting.FogStart,
                End = Lighting.FogEnd
            };
        end;

        if Lighting.FogStart ~= 100000 then
            u131.Start = Lighting.FogStart;
            Lighting.FogStart = 100000;
        end;

        if Lighting.FogEnd ~= 100000 then
            u131.End = Lighting.FogEnd;
            Lighting.FogEnd = 100000;
        end;
    elseif u131 then
        Lighting.FogStart = u131.Start;
        Lighting.FogEnd = u131.End;
        u131 = nil;
    end;
end;

local function holdMusicOn(p136) -- Line: 884
    local success, result = pcall(function() -- Line: 885
        require(game.ReplicatedStorage.MusicPlayer).SetForcedOn("KingBeetleFace", true);
    end);
    p136.MusicHeld = success;

    if not success then
        warn("KingBeetleFaceListener: the music (" .. tostring(result) .. ")");
    end;
end;

local function letMusicGo(p137, p138) -- Line: 893
    -- upvalues: getSongsPlaying (copy)
    if not p137.MusicHeld then
        return;
    end;

    p137.MusicHeld = false;
    local MusicPlayer = require(game.ReplicatedStorage.MusicPlayer);
    local u139 = not p138 and {} or getSongsPlaying();

    if #u139 == 0 then
        MusicPlayer.SetForcedOn("KingBeetleFace", false);

        return;
    end;

    local u140 = 0;
    local u141 = {};

    for _, v in ipairs(u139) do
        local v142 = (v.TimeLength - v.TimePosition) / math.max(v.PlaybackSpeed, 0.1);
        u140 = math.max(u140, v142);
        u141[v] = v.Volume;
    end;

    task.spawn(function() -- Line: 914
        -- upvalues: u140 (ref), MusicPlayer (copy), u139 (copy), u141 (copy)
        local v143 = os.clock() + u140 - 0.15;

        while os.clock() < v143 and MusicPlayer.IsForcedOn("KingBeetleFace") do
            local v144 = false;

            for _, v in ipairs(u139) do
                if not v.IsPlaying or v.Volume < u141[v] * 0.5 then
                    v144 = true;
                end;
            end;

            if v144 then
                break;
            end;

            task.wait(0.1);
        end;

        MusicPlayer.SetForcedOn("KingBeetleFace", false);
    end);
end;

local function finish(p145) -- Line: 936
    -- upvalues: u13 (ref), RunService (copy), showInterface (copy), setBodyHidden (copy), putSongRight (copy), skipToTriumph (copy), letMusicGo (copy), fadeLettersOut (copy)
    local v146 = u13;

    if not v146 then
        return;
    end;

    u13 = nil;
    pcall(function() -- Line: 942
        -- upvalues: RunService (ref)
        RunService:UnbindFromRenderStep("KingBeetleFaceCamera");
    end);

    for _, v in ipairs(v146.Connections) do
        v:Disconnect();
    end;

    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.CameraType = "Custom";
    CameraTools.CFrame = nil;
    workspace.CurrentCamera.CameraType = Enum.CameraType.Custom;

    if v146.MovementStopped ~= false then
        v146.MovementStopped = false;
        require(game.ReplicatedStorage.CameraTools).EnablePlayerMovement();
    end;

    showInterface(v146);
    v146.BodyListedUntil = 0;
    setBodyHidden(v146, false);

    for _, v in ipairs(v146.Walls or {}) do
        v:Destroy();
    end;

    if v146.Floor then
        v146.Floor.Color = v146.FloorColor;
        v146.Floor.Material = v146.FloorMaterial;
        v146.Floor = nil;
    end;

    if v146.CeilingSheet then
        v146.CeilingSheet:Destroy();
        v146.CeilingSheet = nil;
    end;

    putSongRight(v146);

    if p145 == true then
        skipToTriumph();
    end;

    if not pcall(letMusicGo, v146, p145 == true) then
        pcall(function() -- Line: 965
            require(game.ReplicatedStorage.MusicPlayer).SetForcedOn("KingBeetleFace", false);
        end);
    end;

    fadeLettersOut(v146);
end;

local function frame(p147) -- Line: 972
    -- upvalues: u13 (ref), finish (copy), getCloseUp (copy), getLockedView (copy), Players (copy), setBodyHidden (copy), updateLetters (copy), glitchSong (copy)
    local v148 = u13;

    if not v148 then
        return;
    end;

    local os_clock_ret = os.clock();
    local v149 = os_clock_ret - v148.Began;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if v148.Monster and v148.Monster.Parent then
        v148.GoneSince = nil;
    else
        v148.GoneSince = v148.GoneSince or os_clock_ret;

        if os_clock_ret - v148.GoneSince > 2 then
            return finish();
        end;
    end;

    local ZoomSeconds = v148.ZoomSeconds;
    local v150 = ZoomSeconds + v148.FaceSeconds;
    local v151 = v150 + v148.TurnSeconds;
    local v152 = v151 + v148.MoveDelaySeconds;
    local v153;

    if v149 < ZoomSeconds then
        v153 = v148.CameraBefore:Lerp(getCloseUp(v148), 1 - (1 - math.clamp(v149 / v148.ZoomSeconds, 0, 1)) ^ 1.5);
    elseif v149 < v150 then
        v153 = getCloseUp(v148);
    elseif v149 < v151 then
        v153 = getCloseUp(v148):Lerp(getLockedView(v148, p147), 1 - (1 - math.clamp((v149 - v150) / v148.TurnSeconds, 0, 1)) ^ 1.5);
    else
        v153 = getLockedView(v148, p147);
    end;

    local v154 = v153 or workspace_CurrentCamera.CFrame;
    local CameraTools = v148.CameraTools;
    CameraTools.CameraType = "Scriptable";
    CameraTools.CFrame = v154;
    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
    workspace_CurrentCamera.CFrame = v154;
    table.insert(v148.CameraTrail, {
        Time = os_clock_ret,
        View = v154
    });

    while v148.CameraTrail[2] and v148.CameraTrail[2].Time < os_clock_ret - 0.36 - 0.1 do
        table.remove(v148.CameraTrail, 1);
    end;

    local Character = Players.LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    if Character then
        setBodyHidden(v148, (v154.Position - Character.Position).Magnitude < 4);
    end;

    if v152 <= v149 and v148.MovementStopped ~= false then
        v148.MovementStopped = false;
        require(game.ReplicatedStorage.CameraTools).EnablePlayerMovement();
    end;

    if ZoomSeconds <= v149 then
        if not v148.LettersFrom then
            v148.LettersFrom = os_clock_ret;
            v148.CameraTrail = {
                {
                    Time = os_clock_ret,
                    View = v154
                }
            };
        end;

        updateLetters(v148, os_clock_ret - v148.LettersFrom);
    end;

    glitchSong(v148, v151 <= v149);
    v148.LettersGui:SetAttribute("Part", v149 < ZoomSeconds and "Zoom" or (v149 < v150 and "Face" or (v149 < v151 and "Turn" or (v149 < v152 and "Locked" or "Fight"))));
    v148.LettersGui:SetAttribute("SongJumps", v148.Jumps);
end;

local function begin(p155) -- Line: 1042
    -- upvalues: u13 (ref), Players (copy), makeLetters (copy), hideInterface (copy), closeWaysOut (copy), blackOut (copy), finish (copy), RunService (copy), frame (copy)
    if u13 then
        return;
    end;

    local LocalPlayer = Players.LocalPlayer;
    local Monster = p155.Monster;

    if typeof(Monster) ~= "Instance" or not Monster.Parent then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v156 = {
        NextJump = 0,
        StutterLeft = 0,
        Jumps = 0,
        Monster = Monster,
        Began = os.clock(),
        CameraBefore = workspace_CurrentCamera.CFrame,
        CameraTools = require(game.ReplicatedStorage.CameraTools),
        CameraTrail = {}
    };
    local v157 = tonumber(p155.ZoomSeconds) or 0.3;
    v156.ZoomSeconds = math.max(v157, 0.01);
    v156.FaceSeconds = tonumber(p155.FaceSeconds) or 1.5;
    local v158 = tonumber(p155.TurnSeconds) or 0.35;
    v156.TurnSeconds = math.max(v158, 0.01);
    v156.MoveDelaySeconds = tonumber(p155.MoveDelaySeconds) or 0.5;
    v156.JumpedTo = {};
    v156.RightSpeed = {};
    v156.Connections = {};
    local Map = workspace:FindFirstChild("Map");

    if Map then
        v156.MapOnly = RaycastParams.new();
        v156.MapOnly.FilterType = Enum.RaycastFilterType.Include;
        v156.MapOnly.FilterDescendantsInstances = { Map };
    end;

    u13 = v156;

    if v156.MovementStopped ~= true then
        v156.MovementStopped = true;
        require(game.ReplicatedStorage.CameraTools).DisablePlayerMovement();
    end;

    makeLetters(v156);
    hideInterface(v156);
    closeWaysOut(v156, p155.WaysOut);
    blackOut(v156, p155.Floor, p155.Ceiling);

    if p155.FirstTime == true then
        local success, result = pcall(function() -- Line: 885
            require(game.ReplicatedStorage.MusicPlayer).SetForcedOn("KingBeetleFace", true);
        end);
        v156.MusicHeld = success;

        if not success then
            warn("KingBeetleFaceListener: the music (" .. tostring(result) .. ")");
        end;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if Character then
        table.insert(v156.Connections, Character.Died:Connect(finish));
    end;

    table.insert(v156.Connections, LocalPlayer.CharacterRemoving:Connect(finish));
    RunService:BindToRenderStep("KingBeetleFaceCamera", Enum.RenderPriority.Camera.Value + 1, function(p159) -- Line: 1100
        -- upvalues: frame (ref), finish (ref)
        local success, result = pcall(frame, p159);

        if not success then
            warn("KingBeetleFaceListener: " .. tostring(result));
            finish();
        end;
    end);
end;

local function onEvent(p160) -- Line: 1110
    -- upvalues: begin (copy), finish (copy), skipToTriumph (copy)
    if type(p160) ~= "table" then
        return;
    end;

    if p160.Action == "Start" then
        local success, result = pcall(begin, p160);

        if not success then
            warn("KingBeetleFaceListener: " .. tostring(result));
            finish();
        end;
    else
        if p160.Action == "End" then
            finish(p160.Defeated == true);

            return;
        end;

        if p160.Action == "Song" then
            skipToTriumph((tonumber(p160.At)));
        end;
    end;
end;

local success, result = pcall(function() -- Line: 1129
    -- upvalues: Events (copy), onEvent (copy)
    Events.ClientListen("KingBeetleFaceEvent", onEvent);
end);

if not success then
    warn("KingBeetleFaceListener: not listening (" .. tostring(result) .. ")");
end;

if RunService:IsClient() then
    local u161 = false;

    local function look() -- Line: 1139
        -- upvalues: holdLairFog (copy), u161 (ref)
        local success2, result2 = pcall(holdLairFog);

        if not (success2 or u161) then
            u161 = true;
            warn("KingBeetleFaceListener: the lair\'s fog (" .. tostring(result2) .. ")");
        end;
    end;

    RunService.Heartbeat:Connect(look);
    Lighting:GetPropertyChangedSignal("FogStart"):Connect(look);
    Lighting:GetPropertyChangedSignal("FogEnd"):Connect(look);
end;

return v1;