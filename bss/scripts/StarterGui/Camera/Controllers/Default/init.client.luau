-- Decompiled with Potassium's decompiler.

local CameraTools = require(game.ReplicatedStorage.CameraTools);
local Init = script:WaitForChild("Init");
local Update = script:WaitForChild("Update");

function Init.OnInvoke(p1, p2) -- Line: 6
    -- upvalues: CameraTools (copy)
    CameraTools.CameraType = "Custom";
end;

function Update.OnInvoke(p3, p4) -- Line: 11
    if not p3.Character then
        if script.Parent.Shop.ActiveShop.Value ~= nil then
            return "Shop";
        end;

        return;
    end;

    local Humanoid = p3.Character:FindFirstChild("Humanoid");

    if Humanoid ~= nil then
        p4.CameraSubject = Humanoid;
    end;
end;