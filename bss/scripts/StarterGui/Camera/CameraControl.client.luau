-- Decompiled with Potassium's decompiler.

local CameraTools = require(game.ReplicatedStorage.CameraTools);
local ContextActionService = game:GetService("ContextActionService");
local script_Parent = script.Parent;
local u1 = "Default";
local Controllers = script_Parent:WaitForChild("Controllers");
local u2 = false;

local function setPlayerFrozen(p3) -- Line: 17
    -- upvalues: u2 (ref), ContextActionService (copy)
    if u2 == p3 then
        return;
    end;

    u2 = p3;

    if p3 then
        ContextActionService:BindAction("freezeMovement", function() -- Line: 40
            return Enum.ContextActionResult.Sink;
        end, false, unpack(Enum.PlayerActions:GetEnumItems()));

        return;
    end;

    ContextActionService:UnbindAction("freezeMovement");
end;

local function updateCameraController() -- Line: 61
    -- upvalues: script_Parent (copy), u1 (ref), Controllers (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local LocalPlayer = game.Players.LocalPlayer;

    if LocalPlayer == nil then
        return;
    end;

    local Value = script_Parent.CamState.Value;
    local v4;

    if Value == u1 then
        v4 = "Update";
    else
        local v5 = Controllers:FindFirstChild(u1);

        if v5 ~= nil then
            local Close = v5:FindFirstChild("Close");

            if Close ~= nil then
                Close:Invoke(LocalPlayer, workspace_CurrentCamera);
            end;
        end;

        u1 = Value;
        v4 = "Init";
    end;

    local v6 = Controllers:FindFirstChild(u1);

    if v6 == nil then
        script_Parent.CamState.Value = "Default";

        return;
    end;

    local v7 = v6:FindFirstChild(v4);

    if v7 == nil then
        return;
    end;

    local v8 = v7:Invoke(LocalPlayer, workspace_CurrentCamera);

    if v8 ~= nil then
        script_Parent.CamState.Value = v8;
    end;
end;

local function updateCameraCFrame() -- Line: 107
    -- upvalues: CameraTools (copy), u2 (ref), ContextActionService (copy), setPlayerFrozen (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v9 = CameraTools.Cutscenes.Update();

    if not v9 then
        workspace_CurrentCamera.CameraType = CameraTools.CameraType;

        if CameraTools.CameraType == "Scriptable" and CameraTools.CFrame then
            workspace_CurrentCamera.CoordinateFrame = CameraTools.CFrame;
        end;

        setPlayerFrozen(CameraTools.PlayerFrozen);

        return;
    end;

    workspace_CurrentCamera.CameraType = "Scriptable";
    workspace_CurrentCamera.CoordinateFrame = v9;

    if u2 == true then
        return;
    end;

    u2 = true;
    ContextActionService:BindAction("freezeMovement", function() -- Line: 40
        return Enum.ContextActionResult.Sink;
    end, false, unpack(Enum.PlayerActions:GetEnumItems()));
end;

require(game.ReplicatedStorage.LocalCameraTools).Init(script);

while task.wait() do
    updateCameraController();
    updateCameraCFrame();
end;