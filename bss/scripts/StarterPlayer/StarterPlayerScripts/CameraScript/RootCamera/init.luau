-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local StarterGui = game:GetService("StarterGui");
local GuiService = game:GetService("GuiService");
local ContextActionService = game:GetService("ContextActionService");
local VRService = game:GetService("VRService");
local LocalPlayer = Players.LocalPlayer;
local u1;

if LocalPlayer then
    u1 = Players.LocalPlayer:WaitForChild("PlayerGui");
else
    u1 = nil;
end;

local u2 = false;
local script_Parent = script.Parent;
local ShiftLockController = require(script_Parent:WaitForChild("ShiftLockController"));
local GameSettings = UserSettings().GameSettings;

local function clamp(p3, p4, p5) -- Line: 23
    if p4 < p5 and p4 then
        p5 = p4;
    elseif p5 < p3 then
        p5 = p3 or p5;
    end;

    return p5;
end;

local math_atan2 = math.atan2;

local function findAngleBetweenXZVectors(p6, p7) -- Line: 28
    -- upvalues: math_atan2 (copy)
    return math_atan2(p7.X * p6.Z - p7.Z * p6.X, p7.X * p6.X + p7.Z * p6.Z);
end;

local function IsFinite(p8) -- Line: 32
    local v9;

    if p8 == p8 and p8 ~= (1 / 0) then
        v9 = p8 ~= (-1 / 0);
    else
        v9 = false;
    end;

    return v9;
end;

local u10 = {};

local function findPlayerHumanoid(p11) -- Line: 42
    -- upvalues: u10 (copy)
    local v12;

    if p11 then
        v12 = p11.Character;
    else
        v12 = p11;
    end;

    if v12 then
        local v13 = u10[p11];

        if v13 and v13.Parent == v12 then
            return v13;
        end;

        u10[p11] = nil;
        local v14 = v12:FindFirstChildOfClass("Humanoid");

        if v14 then
            u10[p11] = v14;
        end;

        return v14;
    end;
end;

local Vector2_new_ret = Vector2.new(0.2617993877991494, 0);
local Vector2_new_ret2 = Vector2.new(0.7853981633974483, 0);
local Vector2_new_ret3 = Vector2.new(0, 0);
local Vector2_new_ret4 = Vector2.new(7.0685834705770345, 6.283185307179586);
local Vector2_new_ret5 = Vector2.new(12.566370614359172, 5.969026041820607);
local u15 = true;
local u16 = false;
local u17 = nil;
local u18 = false;

local function layoutGestureArea(p19) -- Line: 95
    -- upvalues: u17 (ref), u18 (ref)
    if u17 and not u18 then
        if p19 then
            u17.Size = UDim2.new(1, 0, 0.6, 0);
            u17.Position = UDim2.new(0, 0, 0, 0);

            return;
        end;

        u17.Size = UDim2.new(1, 0, 0.5, -18);
        u17.Position = UDim2.new(0, 0, 0, 0);
    end;
end;

local function OnCharacterAdded(p20) -- Line: 108
    -- upvalues: UserInputService (copy), LocalPlayer (copy), u1 (ref), u17 (ref), u18 (ref), layoutGestureArea (copy), u2 (ref)
    if UserInputService.TouchEnabled then
        for _, child in ipairs(LocalPlayer.Character:GetChildren()) do
            if child:IsA("Tool") then
                IsAToolEquipped = true;
            end;
        end;

        p20.ChildAdded:Connect(function(p21) -- Line: 115
            if p21:IsA("Tool") then
                IsAToolEquipped = true;
            end;
        end);
        p20.ChildRemoved:Connect(function(p22) -- Line: 120
            if p22:IsA("Tool") then
                IsAToolEquipped = false;
            end;
        end);

        if u1 then
            local TouchGui = u1:FindFirstChild("TouchGui");

            if TouchGui and TouchGui:WaitForChild("GestureArea", 0.5) then
                u17 = TouchGui.GestureArea;
                u18 = true;

                return;
            end;

            u18 = false;
            local ScreenGui = Instance.new("ScreenGui");
            ScreenGui.Name = "GestureArea";
            ScreenGui.Parent = u1;
            u17 = Instance.new("Frame");
            u17.BackgroundTransparency = 1;
            u17.Visible = true;
            u17.BackgroundColor3 = Color3.fromRGB(0, 0, 0);
            layoutGestureArea(u2);
            u17.Parent = ScreenGui;
        end;
    end;
end;

if LocalPlayer then
    if LocalPlayer.Character ~= nil then
        OnCharacterAdded(LocalPlayer.Character);
    end;

    LocalPlayer.CharacterAdded:connect(function(p23) -- Line: 152
        -- upvalues: OnCharacterAdded (copy)
        OnCharacterAdded(p23);
    end);
end;

local function positionIntersectsGuiObject(p24, p25) -- Line: 158
    return p24.X < p25.AbsolutePosition.X + p25.AbsoluteSize.X and (p24.X > p25.AbsolutePosition.X and (p24.Y < p25.AbsolutePosition.Y + p25.AbsoluteSize.Y and p24.Y > p25.AbsolutePosition.Y));
end;

local function GetRenderCFrame(p26) -- Line: 168
    return p26:GetRenderCFrame();
end;

return function() -- Line: 172, Name: CreateCamera
    -- upvalues: u2 (ref), StarterGui (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), Vector2_new_ret3 (copy), u1 (ref), UserInputService (copy), layoutGestureArea (copy), ShiftLockController (copy), Players (copy), findPlayerHumanoid (copy), VRService (copy), GameSettings (copy), script_Parent (copy), Vector2_new_ret4 (copy), math_atan2 (copy), u16 (ref), Vector2_new_ret5 (copy), ContextActionService (copy), GuiService (copy), u10 (copy), u15 (ref), LocalPlayer (copy)
    local u27 = {};
    local u28 = Vector3.new(0, 2, 0);

    function u27.GetActivateValue(p29) -- Line: 175
        return 0.7;
    end;

    function u27.IsPortraitMode(p30) -- Line: 179
        -- upvalues: u2 (ref)
        return u2;
    end;

    function u27.GetRotateAmountValue(p31, p32) -- Line: 183
        -- upvalues: StarterGui (ref), Vector2_new_ret (ref), Vector2_new_ret2 (ref), Vector2_new_ret3 (ref)
        local v33 = p32 or StarterGui:GetCore("VRRotationIntensity");

        if v33 then
            if v33 == "Low" then
                return Vector2_new_ret;
            end;

            if v33 == "High" then
                return Vector2_new_ret2;
            end;
        end;

        return Vector2_new_ret3;
    end;

    function u27.GetRepeatDelayValue(p34, p35) -- Line: 194
        -- upvalues: StarterGui (ref)
        local v36 = p35 or StarterGui:GetCore("VRRotationIntensity");

        if v36 then
            if v36 == "Low" then
                return 0.1;
            end;

            if v36 == "High" then
                return 0.4;
            end;
        end;

        return 0;
    end;

    u27.ShiftLock = false;
    u27.Enabled = false;
    local u37 = false;
    local u38 = false;
    local u39 = false;
    u27.RotateInput = Vector2_new_ret3;
    u27.DefaultZoom = 12.5;
    u27.activeGamepad = nil;
    local u40 = {};
    u27.lastSubject = nil;
    u27.lastSubjectPosition = Vector3.new(0, 5, 0);
    local u41 = 0;
    local u42 = {};
    local u43 = false;
    local u44 = nil;

    local function getDynamicThumbstickFrame() -- Line: 226
        -- upvalues: u44 (ref), u1 (ref)
        if u44 and u44:IsDescendantOf(game) then
            return u44;
        end;

        local TouchGui = u1:FindFirstChild("TouchGui");

        if not TouchGui then
            return nil;
        end;

        local TouchControlFrame = TouchGui:FindFirstChild("TouchControlFrame");

        if not TouchControlFrame then
            return nil;
        end;

        u44 = TouchControlFrame:FindFirstChild("DynamicThumbstickFrame");

        return u44;
    end;

    local u45 = nil;

    local function onWorkspaceCameraChanged() -- Line: 244
        -- upvalues: UserInputService (ref), u45 (ref), u2 (ref), layoutGestureArea (ref)
        if UserInputService.TouchEnabled then
            if u45 then
                u45:Disconnect();
                u45 = nil;
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                local ViewportSize = workspace_CurrentCamera.ViewportSize;
                u2 = ViewportSize.X < ViewportSize.Y;
                layoutGestureArea(u2);
                DefaultZoom = u2 and 25 or 12.5;
                u45 = workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- Line: 256
                    -- upvalues: ViewportSize (ref), workspace_CurrentCamera (copy), u2 (ref), layoutGestureArea (ref)
                    ViewportSize = workspace_CurrentCamera.ViewportSize;
                    u2 = ViewportSize.X < ViewportSize.Y;
                    layoutGestureArea(u2);
                    DefaultZoom = u2 and 25 or 12.5;
                end);
            end;
        end;
    end;

    workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(onWorkspaceCameraChanged);

    if workspace.CurrentCamera then
        onWorkspaceCameraChanged();
    end;

    function u27.GetShiftLock(p46) -- Line: 271
        -- upvalues: ShiftLockController (ref)
        return ShiftLockController:IsShiftLocked();
    end;

    function u27.GetHumanoid(p47) -- Line: 275
        -- upvalues: Players (ref), findPlayerHumanoid (ref)
        return findPlayerHumanoid(Players.LocalPlayer);
    end;

    function u27.GetHumanoidRootPart(p48) -- Line: 280
        -- upvalues: u27 (copy)
        local Humanoid = u27:GetHumanoid();

        if Humanoid then
            Humanoid = Humanoid.Torso;
        end;

        return Humanoid;
    end;

    function u27.GetRenderCFrame(p49, p50) -- Line: 285
        p50:GetRenderCFrame();
    end;

    local Dead = Enum.HumanoidStateType.Dead;

    local function getHumanoidPartToFollow(p51, p52) -- Line: 292
        -- upvalues: Dead (copy)
        if p52 ~= Dead then
            return p51.Torso;
        end;

        local Parent = p51.Parent;

        if Parent then
            return Parent:FindFirstChild("Head") or p51.Torso;
        end;

        return p51.Torso;
    end;

    local _ = Enum.HumanoidStateType.Dead;

    function u27.GetSubjectPosition(p53) -- Line: 307
        -- upvalues: VRService (ref), Dead (copy), u27 (copy), u28 (ref), u2 (ref)
        local v54 = nil;
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            workspace_CurrentCamera = workspace_CurrentCamera.CameraSubject;
        end;

        if workspace_CurrentCamera then
            if workspace_CurrentCamera:IsA("Humanoid") then
                local State = workspace_CurrentCamera:GetState();

                if VRService.VREnabled and (State == Dead and workspace_CurrentCamera == u27.lastSubject) then
                    v54 = u27.lastSubjectPosition;
                else
                    local v55;

                    if State == Dead then
                        local Parent = workspace_CurrentCamera.Parent;

                        if Parent then
                            v55 = Parent:FindFirstChild("Head") or workspace_CurrentCamera.Torso;
                        else
                            v55 = workspace_CurrentCamera.Torso;
                        end;
                    else
                        v55 = workspace_CurrentCamera.Torso;
                    end;

                    if v55 and v55:IsA("BasePart") then
                        local RenderCFrame = v55:GetRenderCFrame();
                        local v56 = State == Dead and Vector3.new(0, 0, 0) or (workspace_CurrentCamera.RigType == Enum.HumanoidRigType.R15 and u28 or Vector3.new(0, 1.5, 0));

                        if u2 then
                            v56 = v56 + Vector3.new(0, 2, 0);
                        end;

                        v54 = RenderCFrame.p + RenderCFrame:vectorToWorldSpace(v56 + workspace_CurrentCamera.CameraOffset);
                    end;
                end;
            elseif workspace_CurrentCamera:IsA("VehicleSeat") then
                local RenderCFrame = workspace_CurrentCamera:GetRenderCFrame();
                v54 = RenderCFrame.p + RenderCFrame:vectorToWorldSpace(VRService.VREnabled and Vector3.new(0, 4, 0) or Vector3.new(0, 5, 0));
            elseif workspace_CurrentCamera:IsA("SkateboardPlatform") then
                v54 = workspace_CurrentCamera:GetRenderCFrame().p + Vector3.new(0, 5, 0);
            elseif workspace_CurrentCamera:IsA("BasePart") then
                v54 = workspace_CurrentCamera:GetRenderCFrame().p;
            elseif workspace_CurrentCamera:IsA("Model") then
                v54 = workspace_CurrentCamera:GetModelCFrame().p;
            end;
        end;

        u27.lastSubject = workspace_CurrentCamera;
        u27.lastSubjectPosition = v54;

        return v54;
    end;

    function u27.ResetCameraLook(p57) -- Line: 355
    end;

    function u27.GetCameraLook(p58) -- Line: 358
        return workspace.CurrentCamera and workspace.CurrentCamera.CoordinateFrame.lookVector or Vector3.new(0, 0, 1);
    end;

    function u27.GetCameraZoom(p59) -- Line: 362
        -- upvalues: u27 (copy), Players (ref)
        if u27.currentZoom == nil then
            local LocalPlayer2 = Players.LocalPlayer;
            local v60;

            if LocalPlayer2 then
                local CameraMinZoomDistance = LocalPlayer2.CameraMinZoomDistance;
                local CameraMaxZoomDistance = LocalPlayer2.CameraMaxZoomDistance;
                v60 = u27.DefaultZoom;

                if CameraMaxZoomDistance < v60 and CameraMaxZoomDistance then
                    v60 = CameraMaxZoomDistance;
                elseif v60 < CameraMinZoomDistance then
                    v60 = CameraMinZoomDistance or v60;
                end;

                if not v60 then
                    v60 = u27.DefaultZoom;
                end;
            else
                v60 = u27.DefaultZoom;
            end;

            u27.currentZoom = v60;
        end;

        return u27.currentZoom;
    end;

    function u27.GetCameraActualZoom(p61) -- Line: 370
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            return (workspace_CurrentCamera.CoordinateFrame.p - workspace_CurrentCamera.Focus.p).magnitude;
        end;
    end;

    function u27.GetCameraHeight(p62) -- Line: 377
        -- upvalues: VRService (ref), u27 (copy)
        return (not VRService.VREnabled or u27:IsInFirstPerson()) and 0 or 0.25881904510252074 * u27:GetCameraZoom();
    end;

    function u27.ViewSizeX(p63) -- Line: 385
        local workspace_CurrentCamera = workspace.CurrentCamera;

        return not workspace_CurrentCamera and 1024 or workspace_CurrentCamera.ViewportSize.X;
    end;

    function u27.ViewSizeY(p64) -- Line: 394
        local workspace_CurrentCamera = workspace.CurrentCamera;

        return not workspace_CurrentCamera and 768 or workspace_CurrentCamera.ViewportSize.Y;
    end;

    local math_asin = math.asin;
    local math_atan22 = math.atan2;
    local math_floor = math.floor;
    local math_max = math.max;
    local Vector2_new = Vector2.new;
    local Vector3_new = Vector3.new;
    local CFrame_Angles = CFrame.Angles;
    local CFrame_new = CFrame.new;

    function u27.ScreenTranslationToAngle(p65, p66) -- Line: 414
        -- upvalues: u27 (copy), Vector2_new (copy)
        local v67 = u27:ViewSizeX();
        local v68 = u27:ViewSizeY();

        return Vector2_new(p66.x / v67, p66.y / v68);
    end;

    function u27.MouseTranslationToAngle(p69, p70) -- Line: 422
        -- upvalues: Vector2_new (copy)
        return Vector2_new(p70.x / 1920, p70.y / 1200);
    end;

    function u27.RotateVector(p71, p72, p73) -- Line: 428
        -- upvalues: CFrame_new (copy), CFrame_Angles (copy), Vector2_new (copy)
        local v74 = CFrame_new(Vector3.new(0, 0, 0), p72);

        return (CFrame_Angles(0, -p73.x, 0) * v74 * CFrame_Angles(-p73.y, 0, 0)).lookVector, Vector2_new(p73.x, p73.y);
    end;

    function u27.RotateCamera(p75, p76, p77) -- Line: 434
        -- upvalues: VRService (ref), Vector3_new (copy), math_asin (copy), Vector2_new (copy)
        if VRService.VREnabled then
            local v78, v79 = p75:RotateVector(p76, Vector2.new(p77.x, 0));

            return Vector3_new(v78.x, 0, v78.z).unit, v79;
        end;

        local v80 = math_asin(p76.y);
        local v81 = v80 + -1.3962634015954636;
        local v82 = v80 + 1.3962634015954636;
        local y = p77.y;

        if v82 < y and v82 then
            y = v82;
        elseif y < v81 then
            y = v81 or y;
        end;

        return p75:RotateVector(p76, Vector2_new(p77.x, y));
    end;

    function u27.IsInFirstPerson(p83) -- Line: 445
        -- upvalues: u37 (ref)
        return u37;
    end;

    function u27.UpdateMouseBehavior(p84) -- Line: 450
        -- upvalues: UserInputService (ref), u37 (ref), GameSettings (ref), u38 (ref), u39 (ref)
        if workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable then
            return;
        end;

        local _ = UserInputService.TouchEnabled;

        if u37 or p84:GetShiftLock() then
            pcall(function() -- Line: 475
                -- upvalues: GameSettings (ref)
                GameSettings.RotationType = Enum.RotationType.CameraRelative;
            end);

            if UserInputService.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
                UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
            end;
        else
            pcall(function() -- Line: 480
                -- upvalues: GameSettings (ref)
                GameSettings.RotationType = Enum.RotationType.MovementRelative;
            end);

            if u38 or u39 then
                UserInputService.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition;

                return;
            end;

            UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
        end;
    end;

    function u27.ZoomCamera(p85, p86) -- Line: 489
        -- upvalues: Players (ref), u27 (copy), u37 (ref), ShiftLockController (ref)
        local LocalPlayer2 = Players.LocalPlayer;

        if LocalPlayer2 then
            if LocalPlayer2.CameraMode == Enum.CameraMode.LockFirstPerson then
                u27.currentZoom = 0;
            else
                local CameraMinZoomDistance = LocalPlayer2.CameraMinZoomDistance;
                local CameraMaxZoomDistance = LocalPlayer2.CameraMaxZoomDistance;

                if CameraMaxZoomDistance < p86 and CameraMaxZoomDistance then
                    p86 = CameraMaxZoomDistance;
                elseif p86 < CameraMinZoomDistance then
                    p86 = CameraMinZoomDistance or p86;
                end;

                u27.currentZoom = p86;
            end;
        end;

        u37 = p85:GetCameraZoom() < 2;
        ShiftLockController:SetIsInFirstPerson(u37);
        p85:UpdateMouseBehavior();

        return p85:GetCameraZoom();
    end;

    function u27.rk4Integrator(p87, p88, p89, p90) -- Line: 509
        -- upvalues: math_max (copy)
        local u91 = p89 < 0 and -1 or 1;

        local function acceleration(p92, p93) -- Line: 511
            -- upvalues: u91 (copy), math_max (ref)
            return u91 * math_max(1, p92 / 3.3 + 0.5);
        end;

        local v94 = u91 * math_max(1, p88 / 3.3 + 0.5);
        local v95 = p89 + v94 * (p90 / 2);
        local v96 = u91 * math_max(1, (p88 + p89 * (p90 / 2)) / 3.3 + 0.5);
        local v97 = p89 + v96 * (p90 / 2);
        local v98 = u91 * math_max(1, (p88 + v95 * (p90 / 2)) / 3.3 + 0.5);
        local v99 = u91 * math_max(1, (p88 + v97 * p90) / 3.3 + 0.5);

        return p88 + (p89 + 2 * v95 + 2 * v97 + (p89 + v98 * p90)) * (p90 / 6), p89 + (v94 + 2 * v96 + 2 * v98 + v99) * (p90 / 6);
    end;

    function u27.ZoomCameraBy(p100, p101) -- Line: 534
        -- upvalues: u27 (copy)
        local CameraActualZoom = u27:GetCameraActualZoom();

        if CameraActualZoom then
            p100:ZoomCamera((p100:rk4Integrator(CameraActualZoom, p101, 1)));
        end;

        return p100:GetCameraZoom();
    end;

    function u27.ZoomCameraFixedBy(p102, p103) -- Line: 545
        return p102:ZoomCamera(p102:GetCameraZoom() + p103);
    end;

    function u27.Update(p104) -- Line: 549
    end;

    function u27.ApplyVRTransform(p105) -- Line: 554
        -- upvalues: VRService (ref), Players (ref), u27 (copy)
        if not VRService.VREnabled then
            return;
        end;

        local LocalPlayer2 = Players.LocalPlayer;

        if not (LocalPlayer2 and (LocalPlayer2.Character and (LocalPlayer2.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer2.Character.HumanoidRootPart:FindFirstChild("RootJoint")))) then
            return;
        end;

        local CameraSubject = workspace.CurrentCamera.CameraSubject;

        if CameraSubject then
            CameraSubject = CameraSubject:IsA("VehicleSeat");
        end;

        if not u27:IsInFirstPerson() or CameraSubject then
            LocalPlayer2.Character.HumanoidRootPart.RootJoint.C0 = CFrame.new(0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 1, 0);

            return;
        end;

        local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head);
        LocalPlayer2.Character.HumanoidRootPart.RootJoint.C0 = CFrame.new((UserCFrame - UserCFrame.p):vectorToObjectSpace(UserCFrame.p)) * CFrame.new(0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 1, 0);
    end;

    local u106 = true;
    local u107 = 0;

    function u27.ShouldUseVRRotation(p108) -- Line: 583
        -- upvalues: VRService (ref), u106 (ref), u107 (ref), StarterGui (ref)
        if not VRService.VREnabled then
            return false;
        end;

        if not u106 and tick() - u107 < 1 then
            return false;
        end;

        local success, result = pcall(function() -- Line: 589
            -- upvalues: StarterGui (ref)
            return StarterGui:GetCore("VRRotationIntensity");
        end);
        local v109;

        if success then
            v109 = result ~= nil;
        else
            v109 = success;
        end;

        u106 = v109;
        u107 = tick();

        if success then
            if result == nil then
                success = false;
            else
                success = result ~= "Smooth";
            end;
        end;

        return success;
    end;

    function u27.GetVRRotationInput(p110) -- Line: 596
        -- upvalues: Vector2_new_ret3 (ref), StarterGui (ref), u41 (ref), u42 (copy)
        local v111 = Vector2_new_ret3;
        local Core = StarterGui:GetCore("VRRotationIntensity");
        local v112 = p110.GamepadPanningCamera or Vector2_new_ret3;
        local v113 = tick() - u41 >= p110:GetRepeatDelayValue(Core);

        if math.abs(v112.x) >= p110:GetActivateValue() then
            if v113 or not u42[Enum.KeyCode.Thumbstick2] then
                local v114 = v112.x < 0 and -1 or 1;
                v111 = v111 + p110:GetRotateAmountValue(Core) * v114;
                u42[Enum.KeyCode.Thumbstick2] = true;
            end;
        elseif math.abs(v112.x) < p110:GetActivateValue() - 0.1 then
            u42[Enum.KeyCode.Thumbstick2] = nil;
        end;

        if p110.TurningLeft then
            if v113 or not u42[Enum.KeyCode.Left] then
                v111 = v111 - p110:GetRotateAmountValue(Core);
                u42[Enum.KeyCode.Left] = true;
            end;
        else
            u42[Enum.KeyCode.Left] = nil;
        end;

        if p110.TurningRight then
            if v113 or not u42[Enum.KeyCode.Right] then
                v111 = v111 + p110:GetRotateAmountValue(Core);
                u42[Enum.KeyCode.Right] = true;
            end;
        else
            u42[Enum.KeyCode.Right] = nil;
        end;

        if v111 ~= Vector2_new_ret3 then
            u41 = tick();
        end;

        return v111;
    end;

    local u115 = Vector3.new(1, 1, 1);
    local u116 = nil;
    local u117 = nil;
    local u118 = false;
    local u119 = nil;
    local u120 = nil;
    local u121 = nil;
    local u122 = nil;
    local u123 = nil;

    local function cancelCameraFreeze(p124) -- Line: 650
        -- upvalues: u115 (ref), u118 (ref), u117 (ref)
        if not p124 then
            u115 = Vector3.new(u115.x, 1, u115.z);
        end;

        if u118 then
            u117 = nil;
            u118 = false;
        end;
    end;

    local function startCameraFreeze(p125, p126) -- Line: 660
        -- upvalues: u118 (ref), u116 (ref), u117 (ref), u115 (ref)
        if not u118 then
            u116 = p125;
            u117 = p126;
            u115 = Vector3.new(u115.x, 0, u115.z);
            u118 = true;
        end;
    end;

    local function rescaleCameraOffset(p127) -- Line: 669
        -- upvalues: u28 (ref)
        u28 = Vector3.new(0, 2, 0) * p127;
    end;

    local function onHumanoidSubjectChildAdded(p128) -- Line: 673
        -- upvalues: rescaleCameraOffset (copy), u28 (ref)
        if p128.Name == "BodyHeightScale" and p128:IsA("NumberValue") then
            if heightScaleChangedConn then
                heightScaleChangedConn:disconnect();
            end;

            heightScaleChangedConn = p128.Changed:connect(rescaleCameraOffset);
            u28 = Vector3.new(0, 2, 0) * p128.Value;
        end;
    end;

    local function onHumanoidSubjectChildRemoved(p129) -- Line: 683
        -- upvalues: u28 (ref)
        if p129.Name == "BodyHeightScale" then
            u28 = Vector3.new(0, 2, 0);

            if heightScaleChangedConn then
                heightScaleChangedConn:disconnect();
                heightScaleChangedConn = nil;
            end;
        end;
    end;

    local function onNewCameraSubject() -- Line: 693
        -- upvalues: u119 (ref), u122 (ref), u123 (ref), u117 (ref), u115 (ref), u118 (ref), onHumanoidSubjectChildAdded (copy), onHumanoidSubjectChildRemoved (copy), rescaleCameraOffset (copy), u28 (ref), VRService (ref), u27 (copy), u116 (ref)
        if u119 then
            u119:disconnect();
            u119 = nil;
        end;

        if u122 then
            u122:disconnect();
            u122 = nil;
        end;

        if u123 then
            u123:disconnect();
            u123 = nil;
        end;

        if heightScaleChangedConn then
            heightScaleChangedConn:disconnect();
            heightScaleChangedConn = nil;
        end;

        local u130 = workspace.CurrentCamera and workspace.CurrentCamera.CameraSubject;

        if u117 ~= u130 then
            u115 = Vector3.new(u115.x, 1, u115.z);

            if u118 then
                u117 = nil;
                u118 = false;
            end;
        end;

        if u130 and u130:IsA("Humanoid") then
            u122 = u130.ChildAdded:connect(onHumanoidSubjectChildAdded);
            u123 = u130.ChildRemoved:connect(onHumanoidSubjectChildRemoved);

            for _, child in pairs(u130:GetChildren()) do
                if child.Name == "BodyHeightScale" and child:IsA("NumberValue") then
                    if heightScaleChangedConn then
                        heightScaleChangedConn:disconnect();
                    end;

                    heightScaleChangedConn = child.Changed:connect(rescaleCameraOffset);
                    u28 = Vector3.new(0, 2, 0) * child.Value;
                end;
            end;

            u119 = u130.StateChanged:connect(function(p131, p132) -- Line: 722
                -- upvalues: VRService (ref), u27 (ref), u130 (copy), u118 (ref), u116 (ref), u117 (ref), u115 (ref)
                if VRService.VREnabled and (p132 == Enum.HumanoidStateType.Jumping and not u27:IsInFirstPerson()) then
                    local SubjectPosition = u27:GetSubjectPosition();
                    local v133 = u130;

                    if not u118 then
                        u116 = SubjectPosition;
                        u117 = v133;
                        u115 = Vector3.new(u115.x, 0, u115.z);
                        u118 = true;
                    end;
                elseif p132 ~= Enum.HumanoidStateType.Jumping and (p132 ~= Enum.HumanoidStateType.Freefall and u118) then
                    u117 = nil;
                    u118 = false;
                end;
            end);
        end;
    end;

    local function onCurrentCameraChanged() -- Line: 732
        -- upvalues: u120 (ref), onNewCameraSubject (copy)
        if u120 then
            u120:disconnect();
            u120 = nil;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            u120 = workspace_CurrentCamera:GetPropertyChangedSignal("CameraSubject"):connect(onNewCameraSubject);
            onNewCameraSubject();
        end;
    end;

    function u27.GetVRFocus(p134, p135, p136) -- Line: 744
        -- upvalues: u118 (ref), u115 (ref), u116 (ref), u117 (ref)
        local _ = workspace.CurrentCamera;
        local v137 = p134.LastCameraFocus or p135;

        if not u118 then
            local x = u115.x;
            local math_min_ret = math.min(1, u115.y + 0.42 * p136);
            u115 = Vector3.new(x, math_min_ret, u115.z);
        end;

        local v138;

        if u118 and (u116 and u116.y > v137.y) then
            local CFrame_new2 = CFrame.new;
            local x = p135.x;
            local math_min_ret = math.min(u116.y, v137.y + 5 * p136);
            v138 = CFrame_new2((Vector3.new(x, math_min_ret, p135.z)));
        else
            v138 = CFrame.new(Vector3.new(p135.x, v137.y, p135.z):lerp(p135, u115.y));
        end;

        if u118 then
            if p134:IsInFirstPerson() then
                u115 = Vector3.new(u115.x, 1, u115.z);

                if u118 then
                    u117 = nil;
                    u118 = false;
                end;
            end;

            if u116 and p135.y < u116.y - 0.5 then
                u115 = Vector3.new(u115.x, 1, u115.z);

                if u118 then
                    u117 = nil;
                    u118 = false;
                end;
            end;
        end;

        return v138;
    end;

    local u139 = nil;
    local u140 = nil;
    local u141 = nil;
    local u142 = {};
    local u143 = 0;
    local u144 = {};
    local u145 = {};
    local u146 = nil;
    local u147 = nil;
    u27.ZoomEnabled = true;
    u27.PanEnabled = true;
    u27.KeyPanEnabled = true;

    local function OnTouchBegan(p148, p149) -- Line: 794
        -- upvalues: u44 (ref), u1 (ref), u43 (ref), script_Parent (ref), u142 (ref), u144 (copy), u145 (copy), u143 (ref)
        if not (u44 and u44:IsDescendantOf(game)) then
            local TouchGui = u1:FindFirstChild("TouchGui");
            local v150 = TouchGui and TouchGui:FindFirstChild("TouchControlFrame");

            if v150 then
                u44 = v150:FindFirstChild("DynamicThumbstickFrame");
            end;
        end;

        local v151 = false;

        if u43 then
            local ControlScript = script_Parent.Parent:FindFirstChild("ControlScript");

            if ControlScript then
                local MasterControl = ControlScript:FindFirstChild("MasterControl");

                if MasterControl then
                    local DynamicThumbstick = MasterControl:FindFirstChild("DynamicThumbstick");

                    if DynamicThumbstick then
                        v151 = require(DynamicThumbstick):GetInputObject() == p148;
                    end;
                end;
            end;
        end;

        if not v151 then
            u142[p148] = p149;

            if not p149 then
                u144[p148] = p148.Position;
                u145[p148] = tick();
                u143 = u143 + 1;
            end;
        end;
    end;

    local function OnTouchChanged(p152, p153) -- Line: 825
        -- upvalues: u142 (ref), u43 (ref), u143 (ref), u141 (ref), u27 (copy), u139 (ref), u140 (ref), GameSettings (ref), Vector2_new_ret4 (ref), u146 (ref), u147 (ref), math_max (copy)
        if u142[p152] == nil then
            if u43 then
                return;
            end;

            u142[p152] = p153;

            if not p153 then
                u143 = u143 + 1;
            end;
        end;

        if u143 == 1 then
            if u142[p152] == false then
                u141 = u141 or u27:GetCameraLook();
                u139 = u139 or p152.Position;
                u140 = u140 or u139;
                u27.UserPanningTheCamera = true;
                local v154 = p152.Position - u140;
                local Vector2_new_ret6 = Vector2.new(v154.X, v154.Y * GameSettings:GetCameraYInvertValue());

                if u27.PanEnabled then
                    local v155 = u27:ScreenTranslationToAngle(Vector2_new_ret6) * Vector2_new_ret4;
                    u27.RotateInput = u27.RotateInput + v155;
                end;

                u140 = p152.Position;
            end;
        else
            u141 = nil;
            u139 = nil;
            u140 = nil;
            u27.UserPanningTheCamera = false;
        end;

        if u143 == 2 then
            local v156 = {};

            for i, v in pairs(u142) do
                if not v then
                    table.insert(v156, i);
                end;
            end;

            if #v156 == 2 then
                local magnitude = (v156[1].Position - v156[2].Position).magnitude;

                if not (u146 and u147) then
                    u146 = magnitude;
                    u147 = u27:GetCameraActualZoom();

                    return;
                end;

                local v157 = magnitude / math_max(0.01, u146);
                local v158 = v157 > 10 and 10 or (v157 < 0.1 and 0.1 or v157);

                if u27.ZoomEnabled then
                    u27:ZoomCamera(u147 / v158);
                end;
            end;
        else
            u146 = nil;
            u147 = nil;
        end;
    end;

    local function calcLookBehindRotateInput(p159) -- Line: 887
        -- upvalues: u27 (copy), math_atan2 (ref)
        if not p159 then
            return nil;
        end;

        local lookVector = p159.CFrame.lookVector;
        local math_sin_ret = math.sin(0.4363323129985824, 0);
        local unit = (lookVector - Vector3.new(0, math_sin_ret)).unit;
        local CameraLook = u27:GetCameraLook();
        local v160 = math_atan2(CameraLook.X * unit.Z - CameraLook.Z * unit.X, CameraLook.X * unit.X + CameraLook.Z * unit.Z);
        local y = u27:GetCameraLook().y;
        local v161 = math.asin(y) - math.asin(unit.y);
        local v162;

        if v160 == v160 and v160 ~= (1 / 0) then
            v162 = v160 ~= (-1 / 0);
        else
            v162 = false;
        end;

        local v163;

        if v161 == v161 and v161 ~= (1 / 0) then
            v163 = v161 ~= (-1 / 0);
        else
            v163 = false;
        end;

        return Vector2.new(not v162 and 0 or v160, not v163 and 0 or v161);
    end;

    local function IsTouchTap(p164) -- Line: 904
        -- upvalues: u144 (copy), u145 (copy)
        return u144[p164] and ((u144[p164] - p164.Position).magnitude < 15 and u145[p164] - tick() < 0.75) and true or false;
    end;

    local function OnTouchEnded(p165, p166) -- Line: 919
        -- upvalues: u142 (ref), u143 (ref), u141 (ref), u139 (ref), u140 (ref), u27 (copy), u146 (ref), u147 (ref), u144 (copy), u145 (copy)
        if u142[p165] == false then
            if u143 == 1 then
                u141 = nil;
                u139 = nil;
                u140 = nil;
                u27.UserPanningTheCamera = false;
            elseif u143 == 2 then
                u146 = nil;
                u147 = nil;
            end;
        end;

        if u142[p165] ~= nil and u142[p165] == false then
            u143 = u143 - 1;
        end;

        u142[p165] = nil;
        u144[p165] = nil;
        u145[p165] = nil;
    end;

    local function OnMousePanButtonPressed(p167, p168) -- Line: 940
        -- upvalues: u27 (copy), u141 (ref), u139 (ref), u140 (ref)
        if p168 then
            return;
        end;

        u27:UpdateMouseBehavior();
        u141 = u141 or u27:GetCameraLook();
        u139 = u139 or p167.Position;
        u140 = u140 or u139;
        u27.UserPanningTheCamera = true;
    end;

    local function OnMousePanButtonReleased(p169, p170) -- Line: 949
        -- upvalues: u27 (copy), u38 (ref), u39 (ref), u141 (ref), u139 (ref), u140 (ref)
        u27:UpdateMouseBehavior();

        if not (u38 or u39) then
            u141 = nil;
            u139 = nil;
            u140 = nil;
            u27.UserPanningTheCamera = false;
        end;
    end;

    local function OnMouse2Down(p171, p172) -- Line: 959
        -- upvalues: u38 (ref), u27 (copy), u141 (ref), u139 (ref), u140 (ref)
        if p172 then
            return;
        end;

        u38 = true;

        if p172 then
            return;
        end;

        u27:UpdateMouseBehavior();
        u141 = u141 or u27:GetCameraLook();
        u139 = u139 or p171.Position;
        u140 = u140 or u139;
        u27.UserPanningTheCamera = true;
    end;

    local function OnMouse2Up(p173, p174) -- Line: 966
        -- upvalues: u38 (ref), u27 (copy), u39 (ref), u141 (ref), u139 (ref), u140 (ref)
        u38 = false;
        u27:UpdateMouseBehavior();

        if not (u38 or u39) then
            u141 = nil;
            u139 = nil;
            u140 = nil;
            u27.UserPanningTheCamera = false;
        end;
    end;

    local function OnMouse3Down(p175, p176) -- Line: 971
        -- upvalues: u39 (ref), u27 (copy), u141 (ref), u139 (ref), u140 (ref)
        if p176 then
            return;
        end;

        u39 = true;

        if p176 then
            return;
        end;

        u27:UpdateMouseBehavior();
        u141 = u141 or u27:GetCameraLook();
        u139 = u139 or p175.Position;
        u140 = u140 or u139;
        u27.UserPanningTheCamera = true;
    end;

    local function OnMouse3Up(p177, p178) -- Line: 978
        -- upvalues: u39 (ref), u27 (copy), u38 (ref), u141 (ref), u139 (ref), u140 (ref)
        u39 = false;
        u27:UpdateMouseBehavior();

        if not (u38 or u39) then
            u141 = nil;
            u139 = nil;
            u140 = nil;
            u27.UserPanningTheCamera = false;
        end;
    end;

    local function OnMouseMoved(p179, p180) -- Line: 983
        -- upvalues: u16 (ref), VRService (ref), GameSettings (ref), u139 (ref), u140 (ref), u141 (ref), u27 (copy), Vector2_new_ret5 (ref)
        if not u16 and VRService.VREnabled then
            return;
        end;

        local Delta = p179.Delta;
        local Vector2_new_ret6 = Vector2.new(Delta.X, Delta.Y * GameSettings:GetCameraYInvertValue());

        if not (u139 and (u140 and u141)) then
            if (u27:IsInFirstPerson() or u27:GetShiftLock()) and u27.PanEnabled then
                local v181 = u27:MouseTranslationToAngle(Vector2_new_ret6) * Vector2_new_ret5;
                u27.RotateInput = u27.RotateInput + v181;
            end;

            return;
        end;

        local v182 = u140 + p179.Delta;
        local _ = v182 - u139;

        if u27.PanEnabled then
            local v183 = u27:MouseTranslationToAngle(Vector2_new_ret6) * Vector2_new_ret5;
            u27.RotateInput = u27.RotateInput + v183;
        end;

        u140 = v182;
    end;

    local function OnMouseWheel(p184, p185) -- Line: 1007
        -- upvalues: u16 (ref), VRService (ref), u27 (copy)
        if not u16 and VRService.VREnabled then
            return;
        end;

        if not p185 and u27.ZoomEnabled then
            local v186 = -p184.Position.Z;
            u27:ZoomCameraBy((v186 > 1 and 1 or (v186 < -1 and -1 or v186)) * 1.4);
        end;
    end;

    local function round(p187) -- Line: 1018
        -- upvalues: math_floor (copy)
        return math_floor(p187 + 0.5);
    end;

    local function rotateVectorByAngleAndRound(p188, p189, p190) -- Line: 1024
        -- upvalues: math_atan22 (copy), math_floor (copy)
        if p188 == Vector3.new(0, 0, 0) then
            return 0;
        end;

        local unit = p188.unit;
        local v191 = math_atan22(unit.z, unit.x);

        return math_floor((math_atan22(unit.z, unit.x) + p189) / p190 + 0.5) * p190 - v191;
    end;

    local function OnKeyDown(p192, p193) -- Line: 1034
        -- upvalues: u16 (ref), VRService (ref), u27 (copy), u141 (ref), math_atan22 (copy), math_floor (copy)
        if not u16 and VRService.VREnabled then
            return;
        end;

        if p193 then
            return;
        end;

        if u27.ZoomEnabled then
            if p192.KeyCode == Enum.KeyCode.I then
                u27:ZoomCameraBy(-5);
            elseif p192.KeyCode == Enum.KeyCode.O then
                u27:ZoomCameraBy(5);
            end;
        end;

        if u141 == nil and u27.KeyPanEnabled then
            if p192.KeyCode == Enum.KeyCode.Left then
                u27.TurningLeft = true;

                return;
            end;

            if p192.KeyCode == Enum.KeyCode.Right then
                u27.TurningRight = true;

                return;
            end;

            if p192.KeyCode == Enum.KeyCode.Comma then
                local v194 = u27:GetCameraLook() * Vector3.new(1, 0, 1);
                local v195;

                if v194 == Vector3.new(0, 0, 0) then
                    v195 = 0;
                else
                    local unit = v194.unit;
                    local v196 = math_atan22(unit.z, unit.x);
                    v195 = math_floor((math_atan22(unit.z, unit.x) + -0.5890486225480862) / 0.7853981633974483 + 0.5) * 0.7853981633974483 - v196;
                end;

                if v195 ~= 0 then
                    u27.RotateInput = u27.RotateInput + Vector2.new(v195, 0);
                    u27.LastUserPanCamera = tick();
                    u27.LastCameraTransform = nil;
                end;
            elseif p192.KeyCode == Enum.KeyCode.Period then
                local v197 = u27:GetCameraLook() * Vector3.new(1, 0, 1);
                local v198;

                if v197 == Vector3.new(0, 0, 0) then
                    v198 = 0;
                else
                    local unit = v197.unit;
                    local v199 = math_atan22(unit.z, unit.x);
                    v198 = math_floor((math_atan22(unit.z, unit.x) + 0.5890486225480862) / 0.7853981633974483 + 0.5) * 0.7853981633974483 - v199;
                end;

                if v198 ~= 0 then
                    u27.RotateInput = u27.RotateInput + Vector2.new(v198, 0);
                    u27.LastUserPanCamera = tick();
                    u27.LastCameraTransform = nil;
                end;
            else
                if p192.KeyCode == Enum.KeyCode.PageUp then
                    u27.RotateInput = u27.RotateInput + Vector2.new(0, 0.2617993877991494);
                    u27.LastCameraTransform = nil;

                    return;
                end;

                if p192.KeyCode == Enum.KeyCode.PageDown then
                    u27.RotateInput = u27.RotateInput + Vector2.new(0, -0.2617993877991494);
                    u27.LastCameraTransform = nil;
                end;
            end;
        end;
    end;

    local function OnKeyUp(p200, p201) -- Line: 1077
        -- upvalues: u27 (copy)
        if p200.KeyCode == Enum.KeyCode.Left then
            u27.TurningLeft = false;

            return;
        end;

        if p200.KeyCode == Enum.KeyCode.Right then
            u27.TurningRight = false;
        end;
    end;

    local function onWindowFocusReleased() -- Line: 1085
        -- upvalues: u27 (copy)
        u27:ResetInputStates();
    end;

    local u202 = nil;
    local u203 = 0;
    local Vector2_new_ret6 = Vector2.new(0, 0);
    local u204 = nil;

    local function SCurveTranform(p205) -- Line: 1102
        local v206 = p205 > 1 and 1 or (p205 < -1 and -1 or p205);

        if v206 >= 0 then
            return 0.35 * v206 / (0.35 - v206 + 1);
        end;

        return -(0.8 * -v206 / (0.8 + v206 + 1));
    end;

    local function toSCurveSpace(p207) -- Line: 1112
        return (math.abs(p207) * 2 - 1) * 1.1 - 0.1;
    end;

    local function fromSCurveSpace(p208) -- Line: 1116
        return p208 / 2 + 0.5;
    end;

    local function gamepadLinearToCurve(p209) -- Line: 1120
        -- upvalues: Vector2_new (copy)
        local function onAxis(p210) -- Line: 1121
            local math_abs_ret = math.abs(p210);
            local v211 = (math.abs(math_abs_ret) * 2 - 1) * 1.1 - 0.1;
            local v212 = v211 > 1 and 1 or (v211 < -1 and -1 or v211);
            local v213;

            if v212 >= 0 then
                v213 = 0.35 * v212 / (0.35 - v212 + 1);
            else
                v213 = -(0.8 * -v212 / (0.8 + v212 + 1));
            end;

            local v214 = (v213 / 2 + 0.5) * (p210 < 0 and -1 or 1);

            return v214 > 1 and 1 or (v214 < -1 and -1 or v214);
        end;

        local x = p209.x;
        local math_abs_ret = math.abs(x);
        local v215 = (math.abs(math_abs_ret) * 2 - 1) * 1.1 - 0.1;
        local v216 = v215 > 1 and 1 or (v215 < -1 and -1 or v215);
        local v217;

        if v216 >= 0 then
            v217 = 0.35 * v216 / (0.35 - v216 + 1);
        else
            v217 = -(0.8 * -v216 / (0.8 + v216 + 1));
        end;

        local v218 = (v217 / 2 + 0.5) * (x < 0 and -1 or 1);
        local y = p209.y;
        local math_abs_ret2 = math.abs(y);
        local v219 = (math.abs(math_abs_ret2) * 2 - 1) * 1.1 - 0.1;
        local v220 = v219 > 1 and 1 or (v219 < -1 and -1 or v219);
        local v221;

        if v220 >= 0 then
            v221 = 0.35 * v220 / (0.35 - v220 + 1);
        else
            v221 = -(0.8 * -v220 / (0.8 + v220 + 1));
        end;

        local v222 = (v221 / 2 + 0.5) * (y < 0 and -1 or 1);

        return Vector2_new(v218 > 1 and 1 or (v218 < -1 and -1 or v218), v222 > 1 and 1 or (v222 < -1 and -1 or v222));
    end;

    function u27.UpdateGamepad(p223) -- Line: 1133
        -- upvalues: u27 (copy), u16 (ref), VRService (ref), Vector2_new (copy), Vector2_new_ret3 (ref), u202 (ref), Vector2_new_ret6 (ref), u203 (ref), u204 (ref), GameSettings (ref)
        local GamepadPanningCamera = u27.GamepadPanningCamera;

        if not (GamepadPanningCamera and (u16 or not VRService.VREnabled)) then
            return Vector2_new_ret3;
        end;

        local function _(p224) -- Line: 1121
            local math_abs_ret = math.abs(p224);
            local v225 = (math.abs(math_abs_ret) * 2 - 1) * 1.1 - 0.1;
            local v226 = v225 > 1 and 1 or (v225 < -1 and -1 or v225);
            local v227;

            if v226 >= 0 then
                v227 = 0.35 * v226 / (0.35 - v226 + 1);
            else
                v227 = -(0.8 * -v226 / (0.8 + v226 + 1));
            end;

            local v228 = (v227 / 2 + 0.5) * (p224 < 0 and -1 or 1);

            return v228 > 1 and 1 or (v228 < -1 and -1 or v228);
        end;

        local x = GamepadPanningCamera.x;
        local math_abs_ret = math.abs(x);
        local v229 = (math.abs(math_abs_ret) * 2 - 1) * 1.1 - 0.1;
        local v230 = v229 > 1 and 1 or (v229 < -1 and -1 or v229);
        local v231;

        if v230 >= 0 then
            v231 = 0.35 * v230 / (0.35 - v230 + 1);
        else
            v231 = -(0.8 * -v230 / (0.8 + v230 + 1));
        end;

        local v232 = (v231 / 2 + 0.5) * (x < 0 and -1 or 1);
        local y = GamepadPanningCamera.y;
        local math_abs_ret2 = math.abs(y);
        local v233 = (math.abs(math_abs_ret2) * 2 - 1) * 1.1 - 0.1;
        local v234 = v233 > 1 and 1 or (v233 < -1 and -1 or v233);
        local v235;

        if v234 >= 0 then
            v235 = 0.35 * v234 / (0.35 - v234 + 1);
        else
            v235 = -(0.8 * -v234 / (0.8 + v234 + 1));
        end;

        local v236 = (v235 / 2 + 0.5) * (y < 0 and -1 or 1);
        local v237 = Vector2_new(v232 > 1 and 1 or (v232 < -1 and -1 or v232), v236 > 1 and 1 or (v236 < -1 and -1 or v236));
        local v238 = tick();

        if v237.X == 0 and v237.Y == 0 then
            if v237 == Vector2_new_ret3 then
                u202 = nil;

                if Vector2_new_ret6 == Vector2_new_ret3 then
                    u203 = 0;
                end;
            end;
        else
            u27.userPanningTheCamera = true;
        end;

        local v239;

        if u202 then
            if VRService.VREnabled then
                u203 = 4;
            else
                local v240 = (v238 - u202) * 10;
                u203 = u203 + 6 * (v240 * v240 / 0.7);

                if u203 > 6 then
                    u203 = 6;
                end;

                if u204 then
                    local magnitude = ((v237 - Vector2_new_ret6) / (v238 - u202) - u204).magnitude;

                    if magnitude > 12 then
                        u203 = u203 * (20 / magnitude);

                        if u203 > 6 then
                            u203 = 6;
                        end;
                    end;
                end;
            end;

            local success, result = pcall(function() -- Line: 1169
                -- upvalues: GameSettings (ref)
                return GameSettings.GamepadCameraSensitivity;
            end);
            v239 = success and result * u203 or u203;
            u204 = (v237 - Vector2_new_ret6) / (v238 - u202);
        else
            v239 = 0;
        end;

        Vector2_new_ret6 = v237;
        u202 = v238;

        return Vector2_new(v237.X * v239, v237.Y * v239 * 0.65 * GameSettings:GetCameraYInvertValue());
    end;

    local u241 = nil;
    local u242 = nil;
    local u243 = nil;
    local u244 = nil;
    local u245 = nil;
    local u246 = nil;
    local u247 = nil;
    local u248 = nil;
    local u249 = nil;

    function u27.DisconnectInputEvents(p250) -- Line: 1185
        -- upvalues: u241 (ref), u242 (ref), u243 (ref), u244 (ref), u245 (ref), u246 (ref), u247 (ref), u248 (ref), u119 (ref), u121 (ref), u249 (ref), u27 (copy), u139 (ref), u140 (ref), u141 (ref), u38 (ref), u39 (ref), u142 (ref), u143 (ref), u146 (ref), u147 (ref), UserInputService (ref)
        if u241 then
            u241:disconnect();
            u241 = nil;
        end;

        if u242 then
            u242:disconnect();
            u242 = nil;
        end;

        if u243 then
            u243:disconnect();
            u243 = nil;
        end;

        if u244 then
            u244:disconnect();
            u244 = nil;
        end;

        if u245 then
            u245:disconnect();
            u245 = nil;
        end;

        if u246 then
            u246:disconnect();
            u246 = nil;
        end;

        if u247 then
            u247:disconnect();
            u247 = nil;
        end;

        if u248 then
            u248:disconnect();
            u248 = nil;
        end;

        if u119 then
            u119:disconnect();
            u119 = nil;
        end;

        if u121 then
            u121:disconnect();
            u121 = nil;
        end;

        if u249 then
            u249:disconnect();
            u249 = nil;
        end;

        u27.TurningLeft = false;
        u27.TurningRight = false;
        u27.LastCameraTransform = nil;
        p250.LastSubjectCFrame = nil;
        u27.UserPanningTheCamera = false;
        u27.RotateInput = Vector2.new();
        u27.GamepadPanningCamera = Vector2.new(0, 0);
        u139 = nil;
        u140 = nil;
        u141 = nil;
        u38 = false;
        u39 = false;
        u142 = {};
        u143 = 0;
        u146 = nil;
        u147 = nil;

        if UserInputService.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
        end;
    end;

    function u27.ResetInputStates(p251) -- Line: 1258
        -- upvalues: u38 (ref), u39 (ref), u27 (copy), u141 (ref), u139 (ref), u140 (ref), UserInputService (ref), u142 (ref), u146 (ref), u147 (ref), u143 (ref)
        u38 = false;
        u39 = false;
        u27.TurningRight = false;
        u27.TurningLeft = false;
        u27:UpdateMouseBehavior();

        if not (u38 or u39) then
            u141 = nil;
            u139 = nil;
            u140 = nil;
            u27.UserPanningTheCamera = false;
        end;

        if UserInputService.TouchEnabled then
            for i, _ in pairs(u142) do
                u142[i] = nil;
            end;

            u141 = nil;
            u139 = nil;
            u140 = nil;
            u27.UserPanningTheCamera = false;
            u146 = nil;
            u147 = nil;
            u143 = 0;
        end;
    end;

    function u27.getGamepadPan(p252, p253, p254) -- Line: 1282
        -- upvalues: u27 (copy), Vector2_new_ret3 (ref), Vector2_new (copy)
        if p253 == Enum.UserInputState.Cancel then
            u27.GamepadPanningCamera = Vector2_new_ret3;

            return;
        end;

        if p254.UserInputType == u27.activeGamepad and p254.KeyCode == Enum.KeyCode.Thumbstick2 then
            if Vector2.new(p254.Position.X, -p254.Position.Y).magnitude > 0.2 then
                u27.GamepadPanningCamera = Vector2_new(p254.Position.X, -p254.Position.Y);

                return;
            end;

            u27.GamepadPanningCamera = Vector2_new_ret3;
        end;
    end;

    local u255 = { 0, 60, 50, 40, 30, 20 };
    local u256 = 1;

    function u27.doGamepadZoom(p257, p258, p259) -- Line: 1303
        -- upvalues: u27 (copy), u256 (ref), u255 (copy)
        if p259.UserInputType == u27.activeGamepad and (p259.KeyCode == Enum.KeyCode.ButtonR3 and (p258 == Enum.UserInputState.Begin and u27.ZoomEnabled)) then
            u256 = u256 + 1;

            if u256 > #u255 then
                u256 = 1;
            end;

            u27:ZoomCamera(u255[u256]);
        end;
    end;

    function u27.BindGamepadInputActions(p260) -- Line: 1332
        -- upvalues: ContextActionService (ref), u27 (copy)
        ContextActionService:BindAction("RootCamGamepadPan", u27.getGamepadPan, false, Enum.KeyCode.Thumbstick2);
        ContextActionService:BindAction("RootCamGamepadZoom", u27.doGamepadZoom, false, Enum.KeyCode.ButtonR3);
    end;

    function u27.ConnectInputEvents(p261) -- Line: 1337
        -- upvalues: u241 (ref), UserInputService (ref), OnTouchBegan (copy), u38 (ref), u27 (copy), u141 (ref), u139 (ref), u140 (ref), u39 (ref), OnKeyDown (copy), u242 (ref), OnTouchChanged (copy), OnMouseMoved (copy), u16 (ref), VRService (ref), u243 (ref), u142 (ref), u143 (ref), u146 (ref), u147 (ref), u144 (copy), u145 (copy), u244 (ref), onWindowFocusReleased (copy), u245 (ref), GuiService (ref), u121 (ref), onCurrentCameraChanged (copy), u120 (ref), onNewCameraSubject (copy), u246 (ref), ShiftLockController (ref), u247 (ref), u248 (ref)
        u241 = UserInputService.InputBegan:connect(function(p262, p263) -- Line: 1338
            -- upvalues: OnTouchBegan (ref), u38 (ref), u27 (ref), u141 (ref), u139 (ref), u140 (ref), u39 (ref), OnKeyDown (ref)
            if p262.UserInputType == Enum.UserInputType.Touch then
                OnTouchBegan(p262, p263);
            elseif p262.UserInputType == Enum.UserInputType.MouseButton2 then
                if not p263 then
                    u38 = true;

                    if not p263 then
                        u27:UpdateMouseBehavior();
                        u141 = u141 or u27:GetCameraLook();
                        u139 = u139 or p262.Position;
                        u140 = u140 or u139;
                        u27.UserPanningTheCamera = true;
                    end;
                end;
            elseif p262.UserInputType == Enum.UserInputType.MouseButton3 and not p263 then
                u39 = true;

                if not p263 then
                    u27:UpdateMouseBehavior();
                    u141 = u141 or u27:GetCameraLook();
                    u139 = u139 or p262.Position;
                    u140 = u140 or u139;
                    u27.UserPanningTheCamera = true;
                end;
            end;

            if p262.UserInputType == Enum.UserInputType.Keyboard then
                OnKeyDown(p262, p263);
            end;
        end);
        u242 = UserInputService.InputChanged:connect(function(p264, p265) -- Line: 1352
            -- upvalues: OnTouchChanged (ref), OnMouseMoved (ref), u16 (ref), VRService (ref), u27 (ref)
            if p264.UserInputType == Enum.UserInputType.Touch then
                OnTouchChanged(p264, p265);

                return;
            end;

            if p264.UserInputType == Enum.UserInputType.MouseMovement then
                OnMouseMoved(p264, p265);

                return;
            end;

            if p264.UserInputType == Enum.UserInputType.MouseWheel then
                if not u16 and VRService.VREnabled then
                    return;
                end;

                if not p265 and u27.ZoomEnabled then
                    local v266 = -p264.Position.Z;
                    u27:ZoomCameraBy((v266 > 1 and 1 or (v266 < -1 and -1 or v266)) * 1.4);
                end;
            end;
        end);
        u243 = UserInputService.InputEnded:connect(function(p267, p268) -- Line: 1362
            -- upvalues: u142 (ref), u143 (ref), u141 (ref), u139 (ref), u140 (ref), u27 (ref), u146 (ref), u147 (ref), u144 (ref), u145 (ref), u38 (ref), u39 (ref)
            if p267.UserInputType == Enum.UserInputType.Touch then
                if u142[p267] == false then
                    if u143 == 1 then
                        u141 = nil;
                        u139 = nil;
                        u140 = nil;
                        u27.UserPanningTheCamera = false;
                    elseif u143 == 2 then
                        u146 = nil;
                        u147 = nil;
                    end;
                end;

                if u142[p267] ~= nil and u142[p267] == false then
                    u143 = u143 - 1;
                end;

                u142[p267] = nil;
                u144[p267] = nil;
                u145[p267] = nil;
            elseif p267.UserInputType == Enum.UserInputType.MouseButton2 then
                u38 = false;
                u27:UpdateMouseBehavior();

                if not (u38 or u39) then
                    u141 = nil;
                    u139 = nil;
                    u140 = nil;
                    u27.UserPanningTheCamera = false;
                end;
            elseif p267.UserInputType == Enum.UserInputType.MouseButton3 then
                u39 = false;
                u27:UpdateMouseBehavior();

                if not (u38 or u39) then
                    u141 = nil;
                    u139 = nil;
                    u140 = nil;
                    u27.UserPanningTheCamera = false;
                end;
            end;

            if p267.UserInputType == Enum.UserInputType.Keyboard then
                if p267.KeyCode == Enum.KeyCode.Left then
                    u27.TurningLeft = false;

                    return;
                end;

                if p267.KeyCode == Enum.KeyCode.Right then
                    u27.TurningRight = false;
                end;
            end;
        end);
        u244 = UserInputService.WindowFocusReleased:connect(onWindowFocusReleased);
        u245 = GuiService.MenuOpened:connect(function() -- Line: 1378
            -- upvalues: u27 (ref)
            u27:ResetInputStates();
        end);
        u121 = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(onCurrentCameraChanged);

        if workspace.CurrentCamera then
            if u120 then
                u120:disconnect();
                u120 = nil;
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                u120 = workspace_CurrentCamera:GetPropertyChangedSignal("CameraSubject"):connect(onNewCameraSubject);
                onNewCameraSubject();
            end;
        end;

        u246 = ShiftLockController.OnShiftLockToggled.Event:connect(function() -- Line: 1387
            -- upvalues: u27 (ref)
            u27:UpdateMouseBehavior();
        end);
        u27.RotateInput = Vector2.new();
        u27.activeGamepad = nil;

        local function assignActivateGamepad() -- Line: 1420
            -- upvalues: UserInputService (ref), u27 (ref)
            local ConnectedGamepads = UserInputService:GetConnectedGamepads();

            if #ConnectedGamepads > 0 then
                for i = 1, #ConnectedGamepads do
                    local v269;

                    if u27.activeGamepad == nil then
                        u27.activeGamepad = ConnectedGamepads[i];
                        v269 = i;
                    elseif ConnectedGamepads[i].Value < u27.activeGamepad.Value then
                        u27.activeGamepad = ConnectedGamepads[i];
                        v269 = i;
                    else
                        v269 = i;
                    end;
                end;
            end;

            if u27.activeGamepad == nil then
                u27.activeGamepad = Enum.UserInputType.Gamepad1;
            end;
        end;

        u247 = UserInputService.GamepadDisconnected:connect(function(p270) -- Line: 1437
            -- upvalues: u27 (ref), assignActivateGamepad (copy)
            if u27.activeGamepad ~= p270 then
                return;
            end;

            u27.activeGamepad = nil;
            assignActivateGamepad();
        end);
        u248 = UserInputService.GamepadConnected:connect(function(p271) -- Line: 1443
            -- upvalues: u27 (ref), assignActivateGamepad (copy)
            if u27.activeGamepad == nil then
                assignActivateGamepad();
            end;
        end);
        p261:BindGamepadInputActions();
        assignActivateGamepad();
        p261:UpdateMouseBehavior();
    end;

    function u27.ProcessTweens(p272) -- Line: 1459
        -- upvalues: u40 (copy)
        for i, v in pairs(u40) do
            local v273 = (tick() - v.start) / v.duration;
            local math_min_ret = math.min(1, v273);
            v.to = v.func(v.from, v.to, math_min_ret);

            if math.abs(1 - math_min_ret) < 0.0001 then
                u40[i] = nil;
            end;
        end;
    end;

    function u27.SetEnabled(p274, p275) -- Line: 1469
        if p275 ~= p274.Enabled then
            p274.Enabled = p275;

            if p274.Enabled then
                p274:ConnectInputEvents();
                p274.cframe = workspace.CurrentCamera.CFrame;

                return;
            end;

            p274:DisconnectInputEvents();
        end;
    end;

    local function OnPlayerAdded(u276) -- Line: 1481
        -- upvalues: u27 (copy), u10 (ref), math_atan2 (ref), u15 (ref)
        u276.Changed:connect(function(p277) -- Line: 1482
            -- upvalues: u27 (ref)
            if u27.Enabled and (p277 == "CameraMode" or (p277 == "CameraMaxZoomDistance" or p277 == "CameraMinZoomDistance")) then
                u27:ZoomCameraFixedBy(0);
            end;
        end);

        local function u289(p278) -- Line: 1490
            -- upvalues: u276 (copy), u10 (ref), u27 (ref), math_atan2 (ref)
            local v279 = u276;
            local v280;

            if v279 then
                v280 = v279.Character;
            else
                v280 = v279;
            end;

            local v281;

            if v280 then
                v281 = u10[v279];

                if not v281 or v281.Parent ~= v280 then
                    u10[v279] = nil;
                    v281 = v280:FindFirstChildOfClass("Humanoid");

                    if v281 then
                        u10[v279] = v281;
                    end;
                end;
            else
                v281 = nil;
            end;

            local v282 = tick();

            while tick() - v282 < 0.3 and (v281 == nil or v281.Torso == nil) do
                task.wait();
                local v283 = u276;
                local v284;

                if v283 then
                    v284 = v283.Character;
                else
                    v284 = v283;
                end;

                if v284 then
                    v281 = u10[v283];

                    if not v281 or v281.Parent ~= v284 then
                        u10[v283] = nil;
                        v281 = v284:FindFirstChildOfClass("Humanoid");

                        if v281 then
                            u10[v283] = v281;
                        end;
                    end;
                else
                    v281 = nil;
                end;
            end;

            if v281 and (v281.Torso and u276.Character == p278) then
                local unit = (v281.Torso.CFrame.lookVector - Vector3.new(0, 0.42261827, 0)).unit;
                local CameraLook = u27:GetCameraLook();
                local v285 = math_atan2(CameraLook.X * unit.Z - CameraLook.Z * unit.X, CameraLook.X * unit.X + CameraLook.Z * unit.Z);
                local y = u27:GetCameraLook().y;
                local v286 = math.asin(y) - math.asin(unit.y);
                local v287;

                if v285 == v285 and v285 ~= (1 / 0) then
                    v287 = v285 ~= (-1 / 0);
                else
                    v287 = false;
                end;

                local v288;

                if v286 == v286 and v286 ~= (1 / 0) then
                    v288 = v286 ~= (-1 / 0);
                else
                    v288 = false;
                end;

                u27.RotateInput = Vector2.new(not v287 and 0 or v285, not v288 and 0 or v286);
                u27.LastCameraTransform = nil;
            end;

            task.wait();
            u27:ZoomCamera(u27.DefaultZoom);
        end;

        u276.CharacterAdded:connect(function(p290) -- Line: 1521
            -- upvalues: u27 (ref), u15 (ref), u289 (copy)
            if u27.Enabled or u15 then
                u289(p290);
                u15 = false;
            end;
        end);

        if u276.Character then
            task.spawn(function() -- Line: 1528
                -- upvalues: u289 (copy), u276 (copy)
                task.wait();
                u289(u276.Character);
            end);
        end;
    end;

    if Players.LocalPlayer then
        OnPlayerAdded(Players.LocalPlayer);
    end;

    Players.ChildAdded:connect(function(p291) -- Line: 1538
        -- upvalues: Players (ref), OnPlayerAdded (copy)
        if p291 and Players.LocalPlayer == p291 then
            OnPlayerAdded(Players.LocalPlayer);
        end;
    end);

    local function OnGameLoaded() -- Line: 1544
        -- upvalues: u16 (ref)
        u16 = true;
    end;

    task.spawn(function() -- Line: 1548
        -- upvalues: u16 (ref)
        task.wait();

        if game:IsLoaded() then
            u16 = true;

            return;
        end;

        game.Loaded:wait();
        u16 = true;
    end);

    local function OnDynamicThumbstickEnabled() -- Line: 1559
        -- upvalues: UserInputService (ref), u43 (ref)
        if UserInputService.TouchEnabled then
            u43 = true;
        end;
    end;

    local function OnDynamicThumbstickDisabled() -- Line: 1565
        -- upvalues: u43 (ref)
        u43 = false;
    end;

    local function OnGameSettingsTouchMovementModeChanged() -- Line: 1569
        -- upvalues: LocalPlayer (ref), GameSettings (ref), UserInputService (ref), u43 (ref)
        if LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then
            if GameSettings.TouchMovementMode.Name == "DynamicThumbstick" then
                if UserInputService.TouchEnabled then
                    u43 = true;
                end;
            else
                u43 = false;
            end;
        end;
    end;

    local function OnDevTouchMovementModeChanged() -- Line: 1579
        -- upvalues: LocalPlayer (ref), UserInputService (ref), u43 (ref), GameSettings (ref)
        if LocalPlayer.DevTouchMovementMode.Name == "DynamicThumbstick" then
            if UserInputService.TouchEnabled then
                u43 = true;
            end;
        elseif LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then
            if GameSettings.TouchMovementMode.Name == "DynamicThumbstick" then
                if UserInputService.TouchEnabled then
                    u43 = true;
                end;
            else
                u43 = false;
            end;
        end;
    end;

    if Players.LocalPlayer then
        Players.LocalPlayer.Changed:Connect(function(p292) -- Line: 1588
            -- upvalues: LocalPlayer (ref), UserInputService (ref), u43 (ref), GameSettings (ref)
            if p292 == "DevTouchMovementMode" then
                if LocalPlayer.DevTouchMovementMode.Name == "DynamicThumbstick" then
                    if UserInputService.TouchEnabled then
                        u43 = true;
                    end;
                elseif LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then
                    if GameSettings.TouchMovementMode.Name == "DynamicThumbstick" then
                        if UserInputService.TouchEnabled then
                            u43 = true;
                        end;
                    else
                        u43 = false;
                    end;
                end;
            end;
        end);

        if LocalPlayer.DevTouchMovementMode.Name == "DynamicThumbstick" then
            u43 = UserInputService.TouchEnabled and true or u43;
        elseif LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then
            if GameSettings.TouchMovementMode.Name == "DynamicThumbstick" then
                u43 = UserInputService.TouchEnabled and true or u43;
            else
                u43 = false;
            end;
        end;
    end;

    GameSettings.Changed:Connect(function(p293) -- Line: 1596
        -- upvalues: LocalPlayer (ref), GameSettings (ref), UserInputService (ref), u43 (ref)
        if p293 == "TouchMovementMode" and LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then
            if GameSettings.TouchMovementMode.Name == "DynamicThumbstick" then
                if UserInputService.TouchEnabled then
                    u43 = true;
                end;
            else
                u43 = false;
            end;
        end;
    end);

    if LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then
        if GameSettings.TouchMovementMode.Name == "DynamicThumbstick" then
            if UserInputService.TouchEnabled then
                u43 = true;
            end;
        else
            u43 = false;
        end;
    end;

    GameSettings:SetCameraYInvertVisible();
    pcall(function() -- Line: 1603
        -- upvalues: GameSettings (ref)
        GameSettings:SetGamepadCameraSensitivityVisible();
    end);

    return u27;
end;