-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local VRService = game:GetService("VRService");
local script_Parent = require(script.Parent);
local Vector2_new_ret = Vector2.new(0, 0);
local Vector3_new = Vector3.new;
local CFrame_new = CFrame.new;
local math_min = math.min;
local _ = math.max;
local math_atan2 = math.atan2;
local math_rad = math.rad;
local math_abs = math.abs;

local function clamp(p1, p2, p3) -- Line: 21
    if p2 < p3 and p2 then
        p3 = p2;
    elseif p3 < p1 then
        p3 = p1 or p3;
    end;

    return p3;
end;

local function IsFinite(p4) -- Line: 25
    local v5;

    if p4 == p4 and p4 ~= (1 / 0) then
        v5 = p4 ~= (-1 / 0);
    else
        v5 = false;
    end;

    return v5;
end;

local function IsFiniteVector3(p6) -- Line: 29
    local x = p6.x;
    local v7;

    if x == x and x ~= (1 / 0) then
        v7 = x ~= (-1 / 0);
    else
        v7 = false;
    end;

    if v7 then
        local y = p6.y;

        if y == y and y ~= (1 / 0) then
            v7 = y ~= (-1 / 0);
        else
            v7 = false;
        end;

        if v7 then
            local z = p6.z;

            if z == z and z ~= (1 / 0) then
                v7 = z ~= (-1 / 0);
            else
                v7 = false;
            end;
        end;
    end;

    return v7;
end;

local function findAngleBetweenXZVectors(p8, p9) -- Line: 35
    -- upvalues: math_atan2 (copy)
    return math_atan2(p9.X * p8.Z - p9.Z * p8.X, p9.X * p8.X + p9.Z * p8.Z);
end;

return function() -- Line: 39, Name: CreateClassicCamera
    -- upvalues: script_Parent (copy), Players (copy), math_min (copy), Vector2_new_ret (copy), math_rad (copy), math_atan2 (copy), math_abs (copy), VRService (copy), CFrame_new (copy), Vector3_new (copy)
    local u10 = script_Parent();
    local u11 = 0;
    local u12 = tick();
    u10.LastUserPanCamera = tick();

    function u10.Update(p13) -- Line: 49
        -- upvalues: u10 (copy), u12 (ref), Players (ref), math_min (ref), Vector2_new_ret (ref), math_rad (ref), u11 (ref), math_atan2 (ref), math_abs (ref), VRService (ref), CFrame_new (ref), Vector3_new (ref)
        u10:ProcessTweens();
        local v14 = tick();
        local v15 = v14 - u12;
        local v16 = p13.UserPanningTheCamera == true;
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local LocalPlayer = Players.LocalPlayer;
        local Humanoid = p13:GetHumanoid();
        local v17;

        if workspace_CurrentCamera then
            v17 = workspace_CurrentCamera.CameraSubject;
        else
            v17 = workspace_CurrentCamera;
        end;

        local v18;

        if v17 then
            v18 = v17:IsA("VehicleSeat");
        else
            v18 = v17;
        end;

        local v19;

        if v17 then
            v19 = v17:IsA("SkateboardPlatform");
        else
            v19 = v17;
        end;

        if u12 == nil or v14 - u12 > 1 then
            u10:ResetCameraLook();
            p13.LastCameraTransform = nil;
        end;

        if u12 then
            local v20 = p13:UpdateGamepad();

            if p13:ShouldUseVRRotation() then
                p13.RotateInput = p13.RotateInput + p13:GetVRRotationInput();
            else
                local v21 = math_min(0.1, v14 - u12);

                if v20 ~= Vector2_new_ret then
                    p13.RotateInput = p13.RotateInput + v20 * v21;
                    v16 = true;
                end;

                local v22 = 0;

                if not (v18 or v19) then
                    v22 = v22 + (p13.TurningLeft and -120 or 0) + (p13.TurningRight and 120 or 0);
                end;

                if v22 ~= 0 then
                    p13.RotateInput = p13.RotateInput + Vector2.new(math_rad(v22 * v21), 0);
                    v16 = true;
                end;
            end;
        end;

        if v16 then
            u11 = 0;
            u10.LastUserPanCamera = tick();
        end;

        local v23 = v14 - u10.LastUserPanCamera < 2;
        local SubjectPosition = p13:GetSubjectPosition();

        if SubjectPosition and (LocalPlayer and workspace_CurrentCamera) then
            local CameraZoom = p13:GetCameraZoom();
            local v24 = CameraZoom < 0.5 and 0.5 or CameraZoom;

            if p13:GetShiftLock() and not p13:IsInFirstPerson() then
                local v25 = (p13:RotateCamera(p13:GetCameraLook(), p13.RotateInput) * Vector3.new(1, 0, 1)):Cross(Vector3.new(0, 1, 0)).unit * 1.75;
                local x = v25.x;
                local v26;

                if x == x and x ~= (1 / 0) then
                    v26 = x ~= (-1 / 0);
                else
                    v26 = false;
                end;

                if v26 then
                    local y = v25.y;

                    if y == y and y ~= (1 / 0) then
                        v26 = y ~= (-1 / 0);
                    else
                        v26 = false;
                    end;

                    if v26 then
                        local z = v25.z;

                        if z == z and z ~= (1 / 0) then
                            v26 = z ~= (-1 / 0);
                        else
                            v26 = false;
                        end;
                    end;
                end;

                if v26 then
                    SubjectPosition = SubjectPosition + v25;
                end;
            elseif not v16 and p13.LastCameraTransform then
                local v27 = p13:IsInFirstPerson();

                if (v18 or v19) and (u12 and (Humanoid and Humanoid.Torso)) then
                    if v27 then
                        if p13.LastSubjectCFrame and (v18 or v19) and v17:IsA("BasePart") then
                            local lookVector = p13.LastSubjectCFrame.lookVector;
                            local lookVector2 = v17.CFrame.lookVector;
                            local v28 = -math_atan2(lookVector2.X * lookVector.Z - lookVector2.Z * lookVector.X, lookVector2.X * lookVector.X + lookVector2.Z * lookVector.Z);
                            local v29;

                            if v28 == v28 and v28 ~= (1 / 0) then
                                v29 = v28 ~= (-1 / 0);
                            else
                                v29 = false;
                            end;

                            if v29 then
                                p13.RotateInput = p13.RotateInput + Vector2.new(v28, 0);
                            end;

                            u11 = 0;
                        end;
                    elseif not v23 then
                        local lookVector = Humanoid.Torso.CFrame.lookVector;

                        if v19 then
                            lookVector = v17.CFrame.lookVector;
                        end;

                        local v30 = u11 + 3.839724354387525 * v15;
                        u11 = v30 > 4.363323129985824 and 4.363323129985824 or (v30 < 0 and 0 or v30);
                        local v31 = u11 * v15;
                        local v32 = p13:IsInFirstPerson() and 1 or (v31 > 1 and 1 or (v31 < 0 and 0 or v31));
                        local CameraLook = p13:GetCameraLook();
                        local v33 = math_atan2(CameraLook.X * lookVector.Z - CameraLook.Z * lookVector.X, CameraLook.X * lookVector.X + CameraLook.Z * lookVector.Z);
                        local v34;

                        if v33 == v33 and v33 ~= (1 / 0) then
                            v34 = v33 ~= (-1 / 0);
                        else
                            v34 = false;
                        end;

                        if v34 and math_abs(v33) > 0.0001 then
                            p13.RotateInput = p13.RotateInput + Vector2.new(v33 * v32, 0);
                        end;
                    end;
                end;
            end;

            local VREnabled = VRService.VREnabled;
            workspace_CurrentCamera.Focus = VREnabled and p13:GetVRFocus(SubjectPosition, v15) or CFrame_new(SubjectPosition);
            local p = workspace_CurrentCamera.Focus.p;

            if VREnabled and not p13:IsInFirstPerson() then
                local CameraHeight = p13:GetCameraHeight();
                local v35 = SubjectPosition - workspace_CurrentCamera.CFrame.p;
                local magnitude = v35.magnitude;

                if v24 < magnitude or p13.RotateInput.x ~= 0 then
                    local v36 = math_min(magnitude, v24);
                    local v37 = p13:RotateCamera(v35.unit * Vector3.new(1, 0, 1), Vector2.new(p13.RotateInput.x, 0)) * v36;
                    local v38 = p - v37;
                    local lookVector = workspace_CurrentCamera.CFrame.lookVector;

                    if p13.RotateInput.x == 0 then
                        v37 = lookVector;
                    end;

                    local Vector3_new_ret = Vector3.new(v38.x + v37.x, v38.y, v38.z + v37.z);
                    p13.RotateInput = Vector2_new_ret;
                    workspace_CurrentCamera.CFrame = CFrame_new(v38, Vector3_new_ret) + Vector3_new(0, CameraHeight, 0);
                end;
            else
                local v39 = p13:RotateCamera(p13:GetCameraLook(), p13.RotateInput);
                p13.RotateInput = Vector2_new_ret;
                workspace_CurrentCamera.CFrame = CFrame_new(p - v24 * v39, p);
            end;

            p13.LastCameraTransform = workspace_CurrentCamera.CFrame;
            p13.LastCameraFocus = workspace_CurrentCamera.Focus;

            if (v18 or v19) and v17:IsA("BasePart") then
                p13.LastSubjectCFrame = v17.CFrame;
            else
                p13.LastSubjectCFrame = nil;
            end;
        end;

        u12 = v14;
    end;

    return u10;
end;