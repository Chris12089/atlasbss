-- Decompiled with Potassium's decompiler.

local CameraTools = require(game.ReplicatedStorage.CameraTools);
local Init = script:WaitForChild("Init");
local Update = script:WaitForChild("Update");

function Init.OnInvoke(p1, p2) -- Line: 6
    -- upvalues: CameraTools (copy)
    CameraTools.CameraType = "Custom";
end;

function Update.OnInvoke(p3, p4) -- Line: 12
end;

function Init.OnInvoke(p5, p6) -- Line: 16
    require(game.ReplicatedStorage.LocalCameraTools).DisablePlayerMovement();
end;

function script.Close.OnInvoke(p7, p8) -- Line: 25
    require(game.ReplicatedStorage.LocalCameraTools).EnablePlayerMovement();
end;