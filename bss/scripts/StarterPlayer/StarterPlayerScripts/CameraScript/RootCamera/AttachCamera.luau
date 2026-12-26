-- Decompiled with Potassium's decompiler.

game:GetService("Players");
local script_Parent = require(script.Parent);
local Vector2_new_ret = Vector2.new(0, 0);
local Vector2_new = Vector2.new;
local CFrame_new = CFrame.new;
local math_atan2 = math.atan2;
local math_min = math.min;

local function IsFinite(p1) -- Line: 12
    local v2;

    if p1 == p1 and p1 ~= (1 / 0) then
        v2 = p1 ~= (-1 / 0);
    else
        v2 = false;
    end;

    return v2;
end;

local function findAngleBetweenXZVectors(p3, p4) -- Line: 18
    -- upvalues: math_atan2 (copy)
    return math_atan2(p4.X * p3.Z - p4.Z * p3.X, p4.X * p3.X + p4.Z * p3.Z);
end;

return function() -- Line: 22, Name: CreateAttachCamera
    -- upvalues: script_Parent (copy), math_min (copy), math_atan2 (copy), Vector2_new (copy), Vector2_new_ret (copy), CFrame_new (copy)
    local u5 = script_Parent();
    local u6 = tick();

    function u5.Update(p7) -- Line: 26
        -- upvalues: u6 (ref), u5 (copy), math_min (ref), math_atan2 (ref), Vector2_new (ref), Vector2_new_ret (ref), CFrame_new (ref)
        local v8 = tick();
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if u6 == nil or v8 - u6 > 1 then
            u5:ResetCameraLook();
            p7.LastCameraTransform = nil;
        end;

        local SubjectPosition = p7:GetSubjectPosition();

        if SubjectPosition and workspace_CurrentCamera then
            local CameraZoom = p7:GetCameraZoom();
            local Humanoid = p7:GetHumanoid();

            if u6 and (Humanoid and Humanoid.Torso) then
                local v9 = math_min(0.1, v8 - u6);
                local v10 = p7:UpdateGamepad();
                p7.RotateInput = p7.RotateInput + v10 * v9;
                local lookVector = Humanoid.Torso.CFrame.lookVector;
                local CameraLook = p7:GetCameraLook();
                local v11 = math_atan2(CameraLook.X * lookVector.Z - CameraLook.Z * lookVector.X, CameraLook.X * lookVector.X + CameraLook.Z * lookVector.Z);
                local v12;

                if v11 == v11 and v11 ~= (1 / 0) then
                    v12 = v11 ~= (-1 / 0);
                else
                    v12 = false;
                end;

                if v12 then
                    p7.RotateInput = Vector2_new(v11, p7.RotateInput.Y);
                end;
            end;

            local v13 = p7:RotateCamera(p7:GetCameraLook(), p7.RotateInput);
            p7.RotateInput = Vector2_new_ret;
            workspace_CurrentCamera.Focus = CFrame_new(SubjectPosition);
            local v14 = CFrame_new(SubjectPosition - (CameraZoom <= 0 and 0.1 or CameraZoom) * v13, SubjectPosition);
            workspace_CurrentCamera.CFrame = v14;
            p7.LastCameraTransform = v14;
        end;

        u6 = v8;
    end;

    return u5;
end;