-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local script_Parent = require(script.Parent);
local Vector2_new_ret = Vector2.new(0, 0);
local CFrame_new = CFrame.new;
local math_min = math.min;

return function() -- Line: 9, Name: CreateFixedCamera
    -- upvalues: script_Parent (copy), Players (copy), math_min (copy), Vector2_new_ret (copy), CFrame_new (copy)
    local u1 = script_Parent();
    local u2 = tick();

    function u1.Update(p3) -- Line: 13
        -- upvalues: Players (ref), u2 (ref), u1 (copy), math_min (ref), Vector2_new_ret (ref), CFrame_new (ref)
        local v4 = tick();
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local LocalPlayer = Players.LocalPlayer;

        if u2 == nil or v4 - u2 > 1 then
            u1:ResetCameraLook();
            p3.LastCameraTransform = nil;
        end;

        if u2 then
            local v5 = math_min(0.1, v4 - u2);
            local v6 = p3:UpdateGamepad();
            p3.RotateInput = p3.RotateInput + v6 * v5;
        end;

        if p3:GetSubjectPosition() and (LocalPlayer and workspace_CurrentCamera) then
            local CameraZoom = p3:GetCameraZoom();
            local v7 = p3:RotateCamera(p3:GetCameraLook(), p3.RotateInput);
            p3.RotateInput = Vector2_new_ret;
            workspace_CurrentCamera.CFrame = CFrame_new(workspace_CurrentCamera.CFrame.p, workspace_CurrentCamera.CFrame.p + (CameraZoom <= 0 and 0.1 or CameraZoom) * v7);
            p3.LastCameraTransform = workspace_CurrentCamera.CFrame;
        end;

        u2 = v4;
    end;

    return u1;
end;