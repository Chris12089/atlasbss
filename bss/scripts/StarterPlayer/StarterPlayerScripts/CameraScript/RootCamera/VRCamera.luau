-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
game:GetService("UserInputService");
local VRService = game:GetService("VRService");
local ContextActionService = game:GetService("ContextActionService");
local LocalPlayer = Players.LocalPlayer;
local script_Parent = require(script.Parent);
local Vector2_new_ret = Vector2.new(0, 0);

return function() -- Line: 19, Name: CreateVRCamera
    -- upvalues: script_Parent (copy), VRService (copy), ContextActionService (copy), LocalPlayer (copy), Players (copy), Vector2_new_ret (copy)
    local v1 = script_Parent();
    v1.AllowOcclusion = false;
    local u2 = tick();
    local u3 = true;
    local u4 = nil;
    local u5 = Vector3.new(0, 0, -1);
    local u6 = nil;
    local u7 = 0;
    local u8 = false;
    local p = VRService:GetUserCFrame(Enum.UserCFrame.Head).p;
    local u9 = false;
    local u10 = false;
    local u11 = false;
    local u12 = nil;

    local function forceSnapTo(p13) -- Line: 41
        -- upvalues: u3 (ref), u4 (ref), u7 (ref), u8 (ref)
        u3 = true;
        u4 = p13;
        u7 = u7 + 1;
        u8 = false;
    end;

    local function onMovementUpdateEvent(p14, p15, u16) -- Line: 48
        -- upvalues: u12 (ref), u8 (ref), u7 (ref), u3 (ref), u4 (ref), u11 (ref), u10 (ref), u9 (ref)
        if p14 == "targetPoint" then
            u12 = p15;
        end;

        if p14 == "timing" then
            if u8 and p15 > (1 / 0) then
                u8 = false;
                u7 = u7 + 1;
            end;

            if p15 < 5 and p15 > 0.5 then
                u8 = true;
                u7 = u7 + 1;
                local u17 = u7;
                local u18 = p15 - 0.5;
                coroutine.wrap(function() -- Line: 68
                    -- upvalues: u18 (copy), u8 (ref), u7 (ref), u17 (copy), u3 (ref), u4 (ref), u16 (copy)
                    task.wait(u18);

                    if u8 and u7 == u17 then
                        u8 = false;
                        u3 = true;
                        u4 = u16;
                    end;
                end)();
            end;
        else
            if p14 == "shortPath" or (p14 == "pathFailure" or p14 == "offtrack" and not u11) then
                if u10 then
                    u9 = true;

                    return;
                end;

                u3 = true;
                u4 = p15;
                u7 = u7 + 1;
                u8 = false;

                return;
            end;

            if p14 == "force" then
                u9 = false;
                u10 = false;
                u3 = true;
                u4 = nil;
                u7 = u7 + 1;
                u8 = false;
            end;
        end;
    end;

    local function onResetCameraAction(p19, p20, p21) -- Line: 91
        -- upvalues: u11 (ref), u9 (ref), u10 (ref), u3 (ref), u4 (ref), u7 (ref), u8 (ref)
        if p20 ~= Enum.UserInputState.Begin then
            u11 = false;

            return;
        end;

        u11 = true;
        u9 = false;
        u10 = false;
        u3 = true;
        u4 = nil;
        u7 = u7 + 1;
        u8 = false;
    end;

    local function bindActions(p22) -- Line: 100
        -- upvalues: ContextActionService (ref), onResetCameraAction (copy), u11 (ref)
        if p22 then
            ContextActionService:BindActionAtPriority("ResetCameraVR", onResetCameraAction, false, Enum.ContextActionPriority.Low.Value, Enum.KeyCode.ButtonL2);

            return;
        end;

        u11 = false;
        ContextActionService:UnbindAction("ResetCameraVR");
    end;

    local Vector3_new_ret = Vector3.new();

    local function onCharacterAdded(p23) -- Line: 110
        -- upvalues: VRService (ref), u10 (ref), u9 (ref), u3 (ref), u4 (ref), u7 (ref), u8 (ref), Vector3_new_ret (ref)
        local Humanoid = p23:WaitForChild("Humanoid");
        Humanoid.StateChanged:connect(function(p24, p25) -- Line: 113
            -- upvalues: Humanoid (copy), VRService (ref), u10 (ref), u9 (ref), u3 (ref), u4 (ref), u7 (ref), u8 (ref)
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if not (workspace_CurrentCamera and (workspace_CurrentCamera.CameraSubject == Humanoid and VRService.VREnabled)) then
                return;
            end;

            if p25 == Enum.HumanoidStateType.Jumping then
                u10 = true;

                return;
            end;

            if p25 == Enum.HumanoidStateType.Landed then
                if u9 then
                    u3 = true;
                    u4 = nil;
                    u7 = u7 + 1;
                    u8 = false;
                    u9 = false;
                end;

                u10 = false;

                return;
            end;

            if p25 ~= Enum.HumanoidStateType.Dead then
                if p25 == Enum.HumanoidStateType.Swimming then
                    if u10 and u9 then
                        u3 = true;
                        u4 = nil;
                        u7 = u7 + 1;
                        u8 = false;
                        u9 = false;
                    end;

                    u10 = false;
                end;

                return;
            end;

            u3 = true;
            u4 = nil;
            u7 = u7 + 1;
            u8 = false;
        end);
        local Torso = Humanoid.Torso;
        Torso.Changed:connect(function(p26) -- Line: 139
            -- upvalues: Humanoid (copy), Torso (copy), Vector3_new_ret (ref), u3 (ref), u4 (ref), u7 (ref), u8 (ref)
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if (workspace_CurrentCamera and (workspace_CurrentCamera.CameraSubject == Humanoid and p26 == "CFrame") or p26 == "Position") and (Torso.Position - Vector3_new_ret).magnitude > 5 then
                u3 = true;
                u4 = nil;
                u7 = u7 + 1;
                u8 = false;
            end;
        end);
    end;

    if LocalPlayer.Character then
        onCharacterAdded(LocalPlayer.Character);
    end;

    LocalPlayer.CharacterAdded:connect(onCharacterAdded);
    task.spawn(function() -- Line: 155
        -- upvalues: u6 (ref), onMovementUpdateEvent (copy)
        task.wait();
        local script_Parent2 = script.Parent;

        if not script_Parent2 then
            return;
        end;

        local Parent = script_Parent2.Parent;

        if not Parent then
            return;
        end;

        local Parent2 = Parent.Parent;

        if not Parent2 then
            return;
        end;

        u6 = Parent2:WaitForChild("ControlScript"):WaitForChild("MasterControl"):WaitForChild("VRNavigation"):WaitForChild("MovementUpdate").Event:connect(onMovementUpdateEvent);
    end);
    local u27 = nil;

    local function onCameraSubjectChanged() -- Line: 175
        -- upvalues: u3 (ref)
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera and workspace_CurrentCamera.CameraSubject then
            delay(1, function() -- Line: 178
                -- upvalues: u3 (ref)
                u3 = true;
            end);
        end;
    end;

    local function onCurrentCameraChanged() -- Line: 182
        -- upvalues: u27 (ref), onCameraSubjectChanged (copy), u3 (ref)
        if u27 then
            u27:disconnect();
            u27 = nil;
        end;

        if workspace.CurrentCamera then
            u27 = workspace.CurrentCamera:GetPropertyChangedSignal("CameraSubject"):connect(onCameraSubjectChanged);
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera and workspace_CurrentCamera.CameraSubject then
                delay(1, function() -- Line: 178
                    -- upvalues: u3 (ref)
                    u3 = true;
                end);
            end;
        end;
    end;

    workspace:GetPropertyChangedSignal("CurrentCamera"):connect(onCurrentCameraChanged);

    if u27 then
        u27:disconnect();
        u27 = nil;
    end;

    if workspace.CurrentCamera then
        u27 = workspace.CurrentCamera:GetPropertyChangedSignal("CameraSubject"):connect(onCameraSubjectChanged);
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera and workspace_CurrentCamera.CameraSubject then
            delay(1, function() -- Line: 178
                -- upvalues: u3 (ref)
                u3 = true;
            end);
        end;
    end;

    local function onVREnabled() -- Line: 195
        -- upvalues: VRService (ref), ContextActionService (ref), onResetCameraAction (copy), u11 (ref)
        if VRService.VREnabled then
            ContextActionService:BindActionAtPriority("ResetCameraVR", onResetCameraAction, false, Enum.ContextActionPriority.Low.Value, Enum.KeyCode.ButtonL2);

            return;
        end;

        u11 = false;
        ContextActionService:UnbindAction("ResetCameraVR");
    end;

    VRService:GetPropertyChangedSignal("VREnabled"):connect(onVREnabled);

    function v1.Update(p28) -- Line: 200
        -- upvalues: u2 (ref), Players (ref), u12 (ref), u3 (ref), u4 (ref), Vector3_new_ret (ref), u5 (ref), p (ref), VRService (ref), Vector2_new_ret (ref)
        local v29 = tick();
        local _ = v29 - u2;
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v30;

        if workspace_CurrentCamera then
            v30 = workspace_CurrentCamera.CameraSubject;
        else
            v30 = workspace_CurrentCamera;
        end;

        local LocalPlayer2 = Players.LocalPlayer;
        p28:GetSubjectPosition();
        p28:GetCameraZoom();
        local SubjectPosition = p28:GetSubjectPosition();
        p28:UpdateGamepad();

        if SubjectPosition and (u12 and (u12 - SubjectPosition).magnitude < 10) then
            u3 = true;
            u4 = u12;
            u12 = nil;
        end;

        local v31 = v30 and (v30:IsA("Humanoid") and v30.RootPart);

        if v31 then
            Vector3_new_ret = v31.Position;
        end;

        local v32 = u5;

        if SubjectPosition and u3 then
            u3 = false;
            local v33;

            if u4 then
                v33 = Vector3.new(u4.X, SubjectPosition.Y, u4.Z);
            else
                v33 = SubjectPosition;
            end;

            workspace_CurrentCamera.Focus = CFrame.new(v33);
            u4 = nil;
            v32 = workspace_CurrentCamera:GetRenderCFrame().lookVector;
            p = VRService:GetUserCFrame(Enum.UserCFrame.Head).p;
        end;

        if SubjectPosition and (LocalPlayer2 and workspace_CurrentCamera) then
            local p2 = workspace_CurrentCamera.Focus.p;
            p28.RotateInput = Vector2_new_ret;
            v32 = (v32 * Vector3.new(1, 0, 1)).unit;
            workspace_CurrentCamera.CFrame = CFrame.new(p2 - v32 * 4) + Vector3.new(0, 3, 0) - p;
            p28.LastCameraTransform = workspace_CurrentCamera.CFrame;
            p28.LastCameraFocus = workspace_CurrentCamera.Focus;
        end;

        u5 = v32;
        u2 = v29;
    end;

    return v1;
end;