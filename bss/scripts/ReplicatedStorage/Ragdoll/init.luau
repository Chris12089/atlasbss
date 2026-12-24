-- Decompiled with Potassium's decompiler.

local v1 = {};
game:GetService("Players");
local RunService = game:GetService("RunService");
game:GetService("CollectionService");
game:GetService("StarterGui");
require(script:WaitForChild("RigTypes"));

if not RunService:IsServer() then
    script:WaitForChild("Event").OnClientEvent:Connect(function(p2, p3, p4) -- Line: 159
        local v5 = p2 and p3:FindFirstChild("Head");

        if v5 then
            workspace.CurrentCamera.CameraSubject = v5;
        end;

        p4:ChangeState(Enum.HumanoidStateType.Physics);
    end);

    function v1.Activate(p6) -- Line: 172
        error("Ragdoll::Activate cannot be used from the client", 2);
    end;

    function v1.SetPlayerDefault(p7) -- Line: 176
        error("Ragdoll::SetPlayerDefault cannot be used from the client", 2);
    end;

    return v1;
end;