-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local ContextActionService = game:GetService("ContextActionService");
local LocalPlayer = Players.LocalPlayer;
local v1 = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait();
local HumanoidRootPart = v1:WaitForChild("HumanoidRootPart");
local Humanoid = v1.Humanoid;
local workspace_CurrentCamera = workspace.CurrentCamera;
local script_Parent = script.Parent;
uis = game:GetService("UserInputService");
ismobile = uis.TouchEnabled;
script_Parent.Visible = ismobile;
local u2 = {
    OFF = "rbxasset://textures/ui/mouseLock_off@2x.png",
    ON = "rbxasset://textures/ui/mouseLock_on@2x.png"
};
local u3 = false;
local CFrame_new_ret = CFrame.new(1.7, 0, 0);
local CFrame_new_ret2 = CFrame.new(-1.7, 0, 0);

local function UpdateImage(p4) -- Line: 27
    -- upvalues: script_Parent (copy), u2 (copy)
    script_Parent.Image = u2[p4];
end;

local function UpdateAutoRotate(p5) -- Line: 30
    -- upvalues: Humanoid (copy)
    Humanoid.AutoRotate = p5;
end;

local function GetUpdatedCameraCFrame(p6, p7) -- Line: 33
    -- upvalues: HumanoidRootPart (copy)
    return CFrame.new(HumanoidRootPart.Position, (Vector3.new(p7.CFrame.LookVector.X * 900000, HumanoidRootPart.Position.Y, p7.CFrame.LookVector.Z * 900000)));
end;

local function EnableShiftlock() -- Line: 37
    -- upvalues: Humanoid (copy), script_Parent (copy), u2 (copy), HumanoidRootPart (copy), workspace_CurrentCamera (copy), CFrame_new_ret (copy)
    Humanoid.AutoRotate = false;
    script_Parent.Image = u2.ON;
    local v8 = workspace_CurrentCamera;
    HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position, (Vector3.new(v8.CFrame.LookVector.X * 900000, HumanoidRootPart.Position.Y, v8.CFrame.LookVector.Z * 900000)));
    workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * CFrame_new_ret;
end;

local function DisableShiftlock() -- Line: 43
    -- upvalues: Humanoid (copy), script_Parent (copy), u2 (copy), workspace_CurrentCamera (copy), CFrame_new_ret2 (copy), u3 (ref)
    Humanoid.AutoRotate = true;
    script_Parent.Image = u2.OFF;
    workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * CFrame_new_ret2;
    pcall(function() -- Line: 47
        -- upvalues: u3 (ref)
        u3:Disconnect();
        u3 = nil;
    end);
end;

script_Parent.Image = u2.OFF;
u3 = false;

function ShiftLock()
    -- upvalues: u3 (ref), RunService (copy), Humanoid (copy), script_Parent (copy), u2 (copy), HumanoidRootPart (copy), workspace_CurrentCamera (copy), CFrame_new_ret (copy), CFrame_new_ret2 (copy)
    if not u3 then
        u3 = RunService.RenderStepped:Connect(function() -- Line: 56
            -- upvalues: Humanoid (ref), script_Parent (ref), u2 (ref), HumanoidRootPart (ref), workspace_CurrentCamera (ref), CFrame_new_ret (ref)
            Humanoid.AutoRotate = false;
            script_Parent.Image = u2.ON;
            local v9 = workspace_CurrentCamera;
            HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position, (Vector3.new(v9.CFrame.LookVector.X * 900000, HumanoidRootPart.Position.Y, v9.CFrame.LookVector.Z * 900000)));
            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * CFrame_new_ret;
        end);

        return;
    end;

    Humanoid.AutoRotate = true;
    script_Parent.Image = u2.OFF;
    workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * CFrame_new_ret2;
    pcall(function() -- Line: 47
        -- upvalues: u3 (ref)
        u3:Disconnect();
        u3 = nil;
    end);
end;

ContextActionService:BindAction("ShiftLOCK", ShiftLock, false, "On");
ContextActionService:SetPosition("ShiftLOCK", UDim2.new(0.8, 0, 0.8, 0));
script_Parent.MouseButton1Click:Connect(function() -- Line: 65
    -- upvalues: u3 (ref), RunService (copy), Humanoid (copy), script_Parent (copy), u2 (copy), HumanoidRootPart (copy), workspace_CurrentCamera (copy), CFrame_new_ret (copy), CFrame_new_ret2 (copy)
    if not u3 then
        u3 = RunService.RenderStepped:Connect(function() -- Line: 67
            -- upvalues: Humanoid (ref), script_Parent (ref), u2 (ref), HumanoidRootPart (ref), workspace_CurrentCamera (ref), CFrame_new_ret (ref)
            Humanoid.AutoRotate = false;
            script_Parent.Image = u2.ON;
            local v10 = workspace_CurrentCamera;
            HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position, (Vector3.new(v10.CFrame.LookVector.X * 900000, HumanoidRootPart.Position.Y, v10.CFrame.LookVector.Z * 900000)));
            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * CFrame_new_ret;
        end);

        return;
    end;

    Humanoid.AutoRotate = true;
    script_Parent.Image = u2.OFF;
    workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * CFrame_new_ret2;
    pcall(function() -- Line: 47
        -- upvalues: u3 (ref)
        u3:Disconnect();
        u3 = nil;
    end);
end);

return {};