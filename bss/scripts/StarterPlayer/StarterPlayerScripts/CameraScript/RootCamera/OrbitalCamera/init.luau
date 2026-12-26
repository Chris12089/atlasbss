-- Decompiled with Potassium's decompiler.

local u1 = {
    InitialDistance = 25,
    MinDistance = 10,
    MaxDistance = 100,
    InitialElevation = 35,
    MinElevation = 35,
    MaxElevation = 35,
    ReferenceAzimuth = -45,
    CWAzimuthTravel = 90,
    CCWAzimuthTravel = 90,
    UseAzimuthLimits = false
};
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = nil;
local u10 = nil;
local u11 = nil;
local u12 = {};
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
local u13 = false;
local u14 = false;
local u15 = 1;

local function clamp(p16, p17, p18) -- Line: 73
    if p18 < p17 then
        p18 = p17;
    end;

    return math.clamp(p16, p17, p18);
end;

local function IsFinite(p19) -- Line: 80
    local v20;

    if p19 == p19 and p19 ~= (1 / 0) then
        v20 = p19 ~= (-1 / 0);
    else
        v20 = false;
    end;

    return v20;
end;

local function IsFiniteVector3(p21) -- Line: 84
    local x = p21.x;
    local v22;

    if x == x and x ~= (1 / 0) then
        v22 = x ~= (-1 / 0);
    else
        v22 = false;
    end;

    if v22 then
        local y = p21.y;

        if y == y and y ~= (1 / 0) then
            v22 = y ~= (-1 / 0);
        else
            v22 = false;
        end;

        if v22 then
            local z = p21.z;

            if z == z and z ~= (1 / 0) then
                v22 = z ~= (-1 / 0);
            else
                v22 = false;
            end;
        end;
    end;

    return v22;
end;

local function findAngleBetweenXZVectors(p23, p24) -- Line: 90
    -- upvalues: math_atan2 (copy)
    return math_atan2(p24.X * p23.Z - p24.Z * p23.X, p24.X * p23.X + p24.Z * p23.Z);
end;

local function GetValueObject(p25, p26) -- Line: 94
    local v27 = script:FindFirstChild(p25);

    if v27 then
        return v27.Value;
    end;

    return p26;
end;

local function LoadOrCreateNumberValueParameter(u28, p29, u30) -- Line: 102
    -- upvalues: u1 (copy), u12 (copy)
    local v31 = script:FindFirstChild(u28);

    if v31 and v31:isA(p29) then
        u1[u28] = v31.Value;
    else
        if u1[u28] == nil then
            print("externalProperties table has no entry for ", u28);

            return;
        end;

        v31 = Instance.new(p29);
        v31.Name = u28;
        v31.Parent = script;
        v31.Value = u1[u28];
    end;

    if u30 then
        if u12[u28] then
            u12[u28]:disconnect();
        end;

        u12[u28] = v31.Changed:connect(function(p32) -- Line: 123
            -- upvalues: u1 (ref), u28 (copy), u30 (copy)
            u1[u28] = p32;
            u30();
        end);
    end;
end;

local function SetAndBoundsCheckAzimuthValues() -- Line: 130
    -- upvalues: u3 (ref), u1 (copy), u4 (ref), u5 (ref), u2 (ref)
    local math_rad_ret = math.rad(u1.ReferenceAzimuth);
    local math_rad_ret2 = math.rad(u1.CWAzimuthTravel);
    u3 = math_rad_ret - math.abs(math_rad_ret2);
    local math_rad_ret3 = math.rad(u1.ReferenceAzimuth);
    local math_rad_ret4 = math.rad(u1.CCWAzimuthTravel);
    u4 = math_rad_ret3 + math.abs(math_rad_ret4);
    u5 = u1.UseAzimuthLimits;

    if u5 then
        u2 = math.max(u2, u3);
        u2 = math.min(u2, u4);
    end;
end;

local function SetAndBoundsCheckElevationValues() -- Line: 140
    -- upvalues: u1 (copy), u7 (ref), u8 (ref), u6 (ref)
    local math_max_ret = math.max(u1.MinElevation, -80);
    local math_min_ret = math.min(u1.MaxElevation, 80);
    local math_min_ret2 = math.min(math_max_ret, math_min_ret);
    u7 = math.rad(math_min_ret2);
    local math_max_ret2 = math.max(math_max_ret, math_min_ret);
    u8 = math.rad(math_max_ret2);
    u6 = math.max(u6, u7);
    u6 = math.min(u6, u8);
end;

local function SetAndBoundsCheckDistanceValues() -- Line: 156
    -- upvalues: u10 (ref), u1 (copy), u11 (ref), u9 (ref)
    u10 = u1.MinDistance;
    u11 = u1.MaxDistance;
    u9 = math.max(u9, u10);
    u9 = math.min(u9, u11);
end;

local function LoadNumberValueParameters() -- Line: 164
    -- upvalues: u1 (copy), LoadOrCreateNumberValueParameter (copy), SetAndBoundsCheckAzimuthValues (copy), SetAndBoundsCheckElevationValues (copy), SetAndBoundsCheckDistanceValues (copy), u2 (ref), u6 (ref), u9 (ref), u3 (ref), u4 (ref), u5 (ref), u7 (ref), u8 (ref), u10 (ref), u11 (ref)
    local InitialElevation = script:FindFirstChild("InitialElevation");

    if InitialElevation and InitialElevation:isA("NumberValue") then
        u1.InitialElevation = InitialElevation.Value;
    elseif u1.InitialElevation == nil then
        print("externalProperties table has no entry for ", "InitialElevation");
    else
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Name = "InitialElevation";
        NumberValue.Parent = script;
        NumberValue.Value = u1.InitialElevation;
    end;

    local InitialDistance = script:FindFirstChild("InitialDistance");

    if InitialDistance and InitialDistance:isA("NumberValue") then
        u1.InitialDistance = InitialDistance.Value;
    elseif u1.InitialDistance == nil then
        print("externalProperties table has no entry for ", "InitialDistance");
    else
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Name = "InitialDistance";
        NumberValue.Parent = script;
        NumberValue.Value = u1.InitialDistance;
    end;

    LoadOrCreateNumberValueParameter("ReferenceAzimuth", "NumberValue", SetAndBoundsCheckAzimuthValues);
    LoadOrCreateNumberValueParameter("CWAzimuthTravel", "NumberValue", SetAndBoundsCheckAzimuthValues);
    LoadOrCreateNumberValueParameter("CCWAzimuthTravel", "NumberValue", SetAndBoundsCheckAzimuthValues);
    LoadOrCreateNumberValueParameter("MinElevation", "NumberValue", SetAndBoundsCheckElevationValues);
    LoadOrCreateNumberValueParameter("MaxElevation", "NumberValue", SetAndBoundsCheckElevationValues);
    LoadOrCreateNumberValueParameter("MinDistance", "NumberValue", SetAndBoundsCheckDistanceValues);
    LoadOrCreateNumberValueParameter("MaxDistance", "NumberValue", SetAndBoundsCheckDistanceValues);
    LoadOrCreateNumberValueParameter("UseAzimuthLimits", "BoolValue", SetAndBoundsCheckAzimuthValues);
    u2 = math.rad(u1.ReferenceAzimuth);
    u6 = math.rad(u1.InitialElevation);
    u9 = u1.InitialDistance;
    local math_rad_ret = math.rad(u1.ReferenceAzimuth);
    local math_rad_ret2 = math.rad(u1.CWAzimuthTravel);
    u3 = math_rad_ret - math.abs(math_rad_ret2);
    local math_rad_ret3 = math.rad(u1.ReferenceAzimuth);
    local math_rad_ret4 = math.rad(u1.CCWAzimuthTravel);
    u4 = math_rad_ret3 + math.abs(math_rad_ret4);
    u5 = u1.UseAzimuthLimits;

    if u5 then
        u2 = math.max(u2, u3);
        u2 = math.min(u2, u4);
    end;

    local math_max_ret = math.max(u1.MinElevation, -80);
    local math_min_ret = math.min(u1.MaxElevation, 80);
    local math_min_ret2 = math.min(math_max_ret, math_min_ret);
    u7 = math.rad(math_min_ret2);
    local math_max_ret2 = math.max(math_max_ret, math_min_ret);
    u8 = math.rad(math_max_ret2);
    u6 = math.max(u6, u7);
    u6 = math.min(u6, u8);
    u10 = u1.MinDistance;
    u11 = u1.MaxDistance;
    u9 = math.max(u9, u10);
    u9 = math.min(u9, u11);
end;

return function() -- Line: 189, Name: CreateOrbitalCamera
    -- upvalues: script_Parent (copy), LoadNumberValueParameters (copy), u9 (ref), Players (copy), math_min (copy), Vector2_new_ret (copy), math_rad (copy), u15 (ref), math_atan2 (copy), math_abs (copy), VRService (copy), CFrame_new (copy), Vector3_new (copy), u2 (ref), u5 (ref), u3 (ref), u4 (ref), u10 (ref), u11 (ref), u6 (ref), u7 (ref), u8 (ref), u13 (ref), u14 (ref)
    local u33 = script_Parent();
    LoadNumberValueParameters();
    u33.DefaultZoom = u9;
    local u34 = 0;
    local u35 = tick();
    u33.LastUserPanCamera = tick();

    function u33.Update(p36) -- Line: 204
        -- upvalues: u33 (copy), u35 (ref), Players (ref), math_min (ref), Vector2_new_ret (ref), math_rad (ref), u34 (ref), u9 (ref), u15 (ref), math_atan2 (ref), math_abs (ref), VRService (ref), CFrame_new (ref), Vector3_new (ref), u2 (ref), u5 (ref), u3 (ref), u4 (ref), u10 (ref), u11 (ref), u6 (ref), u7 (ref), u8 (ref)
        u33:ProcessTweens();
        local v37 = tick();
        local v38 = v37 - u35;
        local v39 = p36.UserPanningTheCamera == true;
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local LocalPlayer = Players.LocalPlayer;
        local Humanoid = p36:GetHumanoid();
        local v40;

        if workspace_CurrentCamera then
            v40 = workspace_CurrentCamera.CameraSubject;
        else
            v40 = workspace_CurrentCamera;
        end;

        local v41;

        if v40 then
            v41 = v40:IsA("VehicleSeat");
        else
            v41 = v40;
        end;

        local v42;

        if v40 then
            v42 = v40:IsA("SkateboardPlatform");
        else
            v42 = v40;
        end;

        if u35 == nil or v37 - u35 > 1 then
            u33:ResetCameraLook();
            p36.LastCameraTransform = nil;
        end;

        if u35 then
            local v43 = p36:UpdateGamepad();

            if p36:ShouldUseVRRotation() then
                p36.RotateInput = p36.RotateInput + p36:GetVRRotationInput();
            else
                local v44 = math_min(0.1, v37 - u35);

                if v43 ~= Vector2_new_ret then
                    p36.RotateInput = p36.RotateInput + v43 * v44;
                    v39 = true;
                end;

                local v45 = 0;

                if not (v41 or v42) then
                    v45 = v45 + (p36.TurningLeft and -120 or 0) + (p36.TurningRight and 120 or 0);
                end;

                if v45 ~= 0 then
                    p36.RotateInput = p36.RotateInput + Vector2.new(math_rad(v45 * v44), 0);
                    v39 = true;
                end;
            end;
        end;

        if v39 then
            u34 = 0;
            u33.LastUserPanCamera = tick();
        end;

        local v46 = v37 - u33.LastUserPanCamera < 2;
        local SubjectPosition = p36:GetSubjectPosition();

        if SubjectPosition and (LocalPlayer and workspace_CurrentCamera) then
            local v47 = p36:ZoomCamera(u9 * u15);

            if not v39 and p36.LastCameraTransform then
                local v48 = p36:IsInFirstPerson();

                if (v41 or v42) and (u35 and (Humanoid and Humanoid.Torso)) then
                    if v48 then
                        if p36.LastSubjectCFrame and (v41 or v42) and v40:IsA("BasePart") then
                            local lookVector = p36.LastSubjectCFrame.lookVector;
                            local lookVector2 = v40.CFrame.lookVector;
                            local v49 = -math_atan2(lookVector2.X * lookVector.Z - lookVector2.Z * lookVector.X, lookVector2.X * lookVector.X + lookVector2.Z * lookVector.Z);
                            local v50;

                            if v49 == v49 and v49 ~= (1 / 0) then
                                v50 = v49 ~= (-1 / 0);
                            else
                                v50 = false;
                            end;

                            if v50 then
                                p36.RotateInput = p36.RotateInput + Vector2.new(v49, 0);
                            end;

                            u34 = 0;
                        end;
                    elseif not v46 then
                        local lookVector = Humanoid.Torso.CFrame.lookVector;

                        if v42 then
                            lookVector = v40.CFrame.lookVector;
                        end;

                        local v51 = u34 + 3.839724354387525 * v38;
                        u34 = math.clamp(0, 4.363323129985824, v51 < 4.363323129985824 and 4.363323129985824 or v51);
                        local v52 = u34 * v38;
                        local math_clamp_ret = math.clamp(0, 1, v52 < 1 and 1 or v52);
                        local v53 = p36:IsInFirstPerson() and 1 or math_clamp_ret;
                        local CameraLook = p36:GetCameraLook();
                        local v54 = math_atan2(CameraLook.X * lookVector.Z - CameraLook.Z * lookVector.X, CameraLook.X * lookVector.X + CameraLook.Z * lookVector.Z);
                        local v55;

                        if v54 == v54 and v54 ~= (1 / 0) then
                            v55 = v54 ~= (-1 / 0);
                        else
                            v55 = false;
                        end;

                        if v55 and math_abs(v54) > 0.0001 then
                            p36.RotateInput = p36.RotateInput + Vector2.new(v54 * v53, 0);
                        end;
                    end;
                end;
            end;

            local VREnabled = VRService.VREnabled;
            workspace_CurrentCamera.Focus = VREnabled and p36:GetVRFocus(SubjectPosition, v38) or CFrame_new(SubjectPosition);
            local p = workspace_CurrentCamera.Focus.p;

            if VREnabled and not p36:IsInFirstPerson() then
                local CameraHeight = p36:GetCameraHeight();
                local v56 = SubjectPosition - workspace_CurrentCamera.CFrame.p;
                local magnitude = v56.magnitude;

                if v47 < magnitude or p36.RotateInput.x ~= 0 then
                    local v57 = math_min(magnitude, v47);
                    local v58 = p36:RotateCamera(v56.unit * Vector3.new(1, 0, 1), Vector2.new(p36.RotateInput.x, 0)) * v57;
                    local v59 = p - v58;
                    local lookVector = workspace_CurrentCamera.CFrame.lookVector;

                    if p36.RotateInput.x == 0 then
                        v58 = lookVector;
                    end;

                    local Vector3_new_ret = Vector3.new(v59.x + v58.x, v59.y, v59.z + v58.z);
                    p36.RotateInput = Vector2_new_ret;
                    workspace_CurrentCamera.CFrame = CFrame_new(v59, Vector3_new_ret) + Vector3_new(0, CameraHeight, 0);
                end;
            else
                u2 = u2 - p36.RotateInput.x;

                if u5 then
                    local v60 = u3;
                    local v61 = u4;

                    if v61 < v60 then
                        v61 = v60;
                    end;

                    u2 = math.clamp(u2, v60, v61);
                else
                    u2 = u2 == 0 and 0 or (math.sign(u2) * (math.abs(u2) % 6.283185307179586) or 0);
                end;

                local v62 = u10;
                local v63 = u11;

                if v63 < v62 then
                    v63 = v62;
                end;

                u9 = math.clamp(v47, v62, v63);
                local v64 = u7;
                local v65 = u8;

                if v65 < v64 then
                    v65 = v64;
                end;

                u6 = math.clamp(u6 + p36.RotateInput.y, v64, v65);
                local v66 = SubjectPosition + u9 * (CFrame.fromEulerAnglesYXZ(-u6, u2, 0) * Vector3.new(0, 0, 1));
                workspace_CurrentCamera.CFrame = CFrame.new(v66, SubjectPosition);
                p36.RotateInput = Vector2_new_ret;
            end;

            p36.LastCameraTransform = workspace_CurrentCamera.CFrame;
            p36.LastCameraFocus = workspace_CurrentCamera.Focus;

            if (v41 or v42) and v40:IsA("BasePart") then
                p36.LastSubjectCFrame = v40.CFrame;
            else
                p36.LastSubjectCFrame = nil;
            end;
        end;

        u35 = v37;
    end;

    function u33.GetCameraZoom(p67) -- Line: 352
        -- upvalues: u9 (ref)
        return u9;
    end;

    function u33.ZoomCamera(p68, p69) -- Line: 356
        -- upvalues: Players (ref), u9 (ref), u10 (ref), u11 (ref)
        if Players.LocalPlayer then
            local v70 = u10;
            local v71 = u11;

            if v71 < v70 then
                v71 = v70;
            end;

            u9 = math.clamp(p69, v70, v71);
        end;

        local _ = p68:GetCameraZoom() < 2;
        p68:UpdateMouseBehavior();

        return p68:GetCameraZoom();
    end;

    function u33.ZoomCameraBy(p72, p73) -- Line: 370
        -- upvalues: u9 (ref)
        p72:ZoomCamera((p72:rk4Integrator(u9, p73, 1)));

        return p72:GetCameraZoom();
    end;

    function u33.ZoomCameraFixedBy(p74, p75) -- Line: 378
        return p74:ZoomCamera(p74:GetCameraZoom() + p75);
    end;

    function u33.SetInitialOrientation(p76, p77) -- Line: 382
        -- upvalues: math_atan2 (ref)
        local unit = (p77.Torso.CFrame.lookVector - Vector3.new(0, 0.23, 0)).unit;
        local CameraLook = p76:GetCameraLook();
        local v78 = math_atan2(CameraLook.X * unit.Z - CameraLook.Z * unit.X, CameraLook.X * unit.X + CameraLook.Z * unit.Z);
        local y = p76:GetCameraLook().y;
        local v79 = math.asin(y) - math.asin(unit.y);
        local v80;

        if v78 == v78 and v78 ~= (1 / 0) then
            v80 = v78 ~= (-1 / 0);
        else
            v80 = false;
        end;

        local v81;

        if v79 == v79 and v79 ~= (1 / 0) then
            v81 = v79 ~= (-1 / 0);
        else
            v81 = false;
        end;

        p76.RotateInput = Vector2.new(not v80 and 0 or v78, not v81 and 0 or v79);
    end;

    function u33.getGamepadPan(p82, p83, p84) -- Line: 395
        -- upvalues: u33 (copy), u13 (ref), u14 (ref), u15 (ref), Vector2_new_ret (ref)
        if p84.UserInputType == u33.activeGamepad and p84.KeyCode == Enum.KeyCode.Thumbstick2 then
            if u13 or u14 then
                if p84.Position.Y > 0.2 then
                    u15 = 0.96;

                    return;
                end;

                if p84.Position.Y < -0.2 then
                    u15 = 1.04;

                    return;
                end;

                u15 = 1;

                return;
            end;

            if p83 == Enum.UserInputState.Cancel then
                u33.GamepadPanningCamera = Vector2_new_ret;

                return;
            end;

            if Vector2.new(p84.Position.X, -p84.Position.Y).magnitude > 0.2 then
                u33.GamepadPanningCamera = Vector2.new(p84.Position.X, -p84.Position.Y);

                return;
            end;

            u33.GamepadPanningCamera = Vector2_new_ret;
        end;
    end;

    function u33.doGamepadZoom(p85, p86, p87) -- Line: 422
        -- upvalues: u33 (copy), u13 (ref), u14 (ref), u15 (ref)
        if p87.UserInputType == u33.activeGamepad and (p87.KeyCode == Enum.KeyCode.ButtonR3 or p87.KeyCode == Enum.KeyCode.ButtonL3) then
            if p86 == Enum.UserInputState.Begin then
                u13 = p87.KeyCode == Enum.KeyCode.ButtonR3;
                u14 = p87.KeyCode == Enum.KeyCode.ButtonL3;

                return;
            end;

            if p86 == Enum.UserInputState.End then
                if p87.KeyCode == Enum.KeyCode.ButtonR3 then
                    u13 = false;
                elseif p87.KeyCode == Enum.KeyCode.ButtonL3 then
                    u14 = false;
                end;

                if not (u13 or u14) then
                    u15 = 1;
                end;
            end;
        end;
    end;

    function u33.BindGamepadInputActions(p88) -- Line: 440
        -- upvalues: u33 (copy)
        local ContextActionService = game:GetService("ContextActionService");
        ContextActionService:BindAction("OrbitalCamGamepadPan", u33.getGamepadPan, false, Enum.KeyCode.Thumbstick2);
        ContextActionService:BindAction("OrbitalCamGamepadZoom", u33.doGamepadZoom, false, Enum.KeyCode.ButtonR3);
        ContextActionService:BindAction("OrbitalCamGamepadZoomAlt", u33.doGamepadZoom, false, Enum.KeyCode.ButtonL3);
    end;

    return u33;
end;