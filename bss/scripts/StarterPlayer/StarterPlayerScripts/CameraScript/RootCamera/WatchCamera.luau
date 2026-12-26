-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local script_Parent = require(script.Parent);
local Vector2_new_ret = Vector2.new(0, 0);
local CFrame_new = CFrame.new;

return function() -- Line: 8, Name: CreateWatchCamera
    -- upvalues: script_Parent (copy), Players (copy), Vector2_new_ret (copy), CFrame_new (copy)
    local u1 = script_Parent();
    u1.PanEnabled = false;
    local u2 = tick();

    function u1.Update(p3) -- Line: 13
        -- upvalues: Players (ref), u2 (ref), u1 (copy), Vector2_new_ret (ref), CFrame_new (ref)
        local v4 = tick();
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local LocalPlayer = Players.LocalPlayer;

        if u2 == nil or v4 - u2 > 1 then
            u1:ResetCameraLook();
            p3.LastZoom = nil;
        end;

        local SubjectPosition = p3:GetSubjectPosition();

        if SubjectPosition and (LocalPlayer and workspace_CurrentCamera) then
            local Humanoid = p3:GetHumanoid();
            local v5;

            if Humanoid and Humanoid.Torso then
                local v6 = SubjectPosition - workspace_CurrentCamera.CFrame.p;
                v5 = v6.unit;

                if p3.LastZoom and p3.LastZoom == p3:GetCameraZoom() then
                    p3:ZoomCamera(v6.magnitude);
                end;
            else
                v5 = nil;
            end;

            local CameraZoom = p3:GetCameraZoom();
            local v7 = CameraZoom <= 0 and 0.1 or CameraZoom;
            local v8 = p3:RotateVector(v5 or p3:GetCameraLook(), p3.RotateInput);
            p3.RotateInput = Vector2_new_ret;
            local v9 = CFrame_new(SubjectPosition);
            local v10 = CFrame_new(v9.p - v7 * v8, SubjectPosition);
            workspace_CurrentCamera.Focus = v9;
            workspace_CurrentCamera.CFrame = v10;
            p3.LastZoom = v7;
        end;

        u2 = v4;
    end;

    return u1;
end;