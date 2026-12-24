-- Decompiled with Potassium's decompiler.

local u1 = {};
local UserInputService = game:GetService("UserInputService");
local LocalPlayer = game:GetService("Players").LocalPlayer;
local workspace_CurrentCamera = workspace.CurrentCamera;
u1.EquippedTool = nil;
u1.RayLength = 1000;
u1.DowncastGamepad = nil;
u1.FireFunction = nil;
local u2 = nil;
local u3 = nil;

function u1.UpdateRayCache(p4) -- Line: 21
    -- upvalues: LocalPlayer (copy), u2 (ref), u3 (ref), workspace_CurrentCamera (copy)
    if p4.UserInputType == Enum.UserInputType.MouseButton1 then
        local Mouse = LocalPlayer:GetMouse();
        u2 = Mouse.UnitRay.Origin;
        u3 = Mouse.UnitRay.Direction;

        return;
    end;

    if p4.UserInputType ~= Enum.UserInputType.Touch then
        if p4.UserInputType == Enum.UserInputType.Gamepad1 then
            local workspace_CurrentCamera2 = workspace.CurrentCamera;
            u2 = workspace_CurrentCamera2.CFrame.Position;
            u3 = workspace_CurrentCamera2.CFrame.LookVector;
        end;

        return;
    end;

    local Position = p4.Position;
    local v5 = workspace_CurrentCamera:ScreenPointToRay(Position.X, Position.Y);
    u2 = v5.Origin;
    u3 = v5.Direction;
end;

UserInputService.InputBegan:Connect(function(p6, p7) -- Line: 40
    -- upvalues: u1 (copy)
    if p7 then
        return;
    end;

    if p6.UserInputType == Enum.UserInputType.MouseButton1 or (p6.UserInputType == Enum.UserInputType.Touch or p6.UserInputType == Enum.UserInputType.Gamepad1) then
        u1.UpdateRayCache(p6);

        if not u1.EquippedTool or u1.EquippedTool.Parent == nil then
            u1.EquippedTool = nil;
            u1.FireFunction = nil;
            u1.RayLength = 1000;

            return;
        end;

        local v8 = u1.FireFunction and u1.ToolRaycast(u1.RayLength);

        if v8 then
            u1.FireFunction(v8.Position);
        end;
    end;
end);

function u1.ToolRaycast(p9) -- Line: 70
    -- upvalues: u2 (ref), u3 (ref)
    if not (u2 and u3) then
        return nil;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    local v10 = { workspace.ClassicMinigame, workspace.Monsters };
    local TrowelBrickFolder = workspace:FindFirstChild("TrowelBrickFolder");

    if TrowelBrickFolder then
        table.insert(v10, TrowelBrickFolder);
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v10;

    return workspace:Raycast(u2, u3 * p9, RaycastParams_new_ret);
end;

return u1;