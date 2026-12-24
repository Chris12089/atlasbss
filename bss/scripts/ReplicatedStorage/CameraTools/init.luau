-- Decompiled with Potassium's decompiler.

local u1 = {
    Cutscenes = require(script.CameraCutScenes),
    CameraType = "Custom",
    CFrame = nil,
    PlayerFrozen = false
};
local u2 = {};

function u1.Init(p3) -- Line: 18
    -- upvalues: u2 (copy)
    local Children = p3.Parent:WaitForChild("Controllers"):GetChildren();

    for _, v in ipairs(Children) do
        local v4 = {};

        for _, child in ipairs(v:GetChildren()) do
            if child:IsA("BindableFunction") then
                local workspace_CurrentCamera = workspace.CurrentCamera;
                local LocalPlayer = game.Players.LocalPlayer;

                v4[child.Name] = function(p5) -- Line: 34
                    -- upvalues: child (copy), LocalPlayer (copy), workspace_CurrentCamera (copy)
                    child:Invoke(LocalPlayer, workspace_CurrentCamera, p5);
                end;
            end;
        end;

        u2[v.Name] = v4;
    end;
end;

function u1.GetActiveCamState() -- Line: 48
    local LocalPlayer = game:GetService("Players").LocalPlayer;

    if LocalPlayer then
        return LocalPlayer.PlayerGui.Camera.CamState.Value;
    end;

    return nil;
end;

function u1.SetActiveCamState(p6) -- Line: 59
    local LocalPlayer = game:GetService("Players").LocalPlayer;

    if not LocalPlayer then
        return nil;
    end;

    LocalPlayer.PlayerGui.Camera.CamState.Value = p6;
end;

local u7 = 0;

function u1.DisablePlayerMovement() -- Line: 76
    -- upvalues: u7 (ref), u1 (copy)
    u7 = u7 + 1;

    if u7 > 0 then
        if u7 == 1 then
            local LocalPlayer = game:GetService("Players").LocalPlayer;
            local v8 = LocalPlayer and LocalPlayer.PlayerScripts:FindFirstChild("ControlScript");

            if v8 then
                require(v8.MasterControl):Disable();
            end;
        end;

        u1.PlayerFrozen = true;
    end;
end;

function u1.EnablePlayerMovement() -- Line: 163
    -- upvalues: u7 (ref), u1 (copy)
    u7 = u7 - 1;

    if u7 <= 0 then
        u1.PlayerFrozen = false;
        local LocalPlayer = game:GetService("Players").LocalPlayer;
        local v9 = LocalPlayer and LocalPlayer.PlayerScripts:FindFirstChild("ControlScript");

        if v9 then
            require(v9.MasterControl):Enable();
        end;
    end;
end;

function u1.EnableBlur(p10, u11) -- Line: 209
    local CameraBlur = require(game.ReplicatedStorage.CameraBlur);
    local u12 = u11 and function() -- Line: 215
        -- upvalues: u11 (copy), CameraBlur (copy), u12 (ref)
        u11();
        CameraBlur.RemoveCloseCallback(u12);
    end or nil;
    CameraBlur.Enable(p10, u12);
end;

function u1.DisableBlur(p13) -- Line: 226
    require(game.ReplicatedStorage.CameraBlur).Disable(p13);
end;

function u1.Call(p14, p15, p16) -- Line: 233
    -- upvalues: u2 (copy)
    local v17 = u2[p14];

    if not v17 then
        return nil;
    end;

    local v18 = v17[p15];

    if v18 then
        return v18(p16);
    end;

    return nil;
end;

function u1.UpdateCutscenes() -- Line: 246
    -- upvalues: u1 (copy)
    return u1.Cutscenes.Update();
end;

function u1.GetActiveCamera() -- Line: 252
    return workspace.Camera;
end;

function u1.GetActiveCFrame() -- Line: 256
    return workspace.CurrentCamera.CFrame;
end;

return u1;