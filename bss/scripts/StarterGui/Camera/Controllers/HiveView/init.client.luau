-- Decompiled with Potassium's decompiler.

local HiveView = require(game.ReplicatedStorage.HiveView);
local Init = script:WaitForChild("Init");
local Update = script:WaitForChild("Update");
local Close = script:WaitForChild("Close");

local function guarded(p1, p2, p3) -- Line: 16
    local success, result = pcall(p1, p2, p3);

    if success then
        return result;
    end;

    warn("HiveView camera errored: " .. tostring(result));

    return "Default";
end;

function Init.OnInvoke(p4, p5) -- Line: 25
    -- upvalues: HiveView (copy)
    local success, result = pcall(HiveView.CameraInit, p4, p5);

    if success then
        return result;
    end;

    warn("HiveView camera errored: " .. tostring(result));

    return "Default";
end;

function Update.OnInvoke(p6, p7) -- Line: 29
    -- upvalues: HiveView (copy)
    local success, result = pcall(HiveView.CameraUpdate, p6, p7);

    if success then
        return result;
    end;

    warn("HiveView camera errored: " .. tostring(result));

    return "Default";
end;

function Close.OnInvoke(p8, p9) -- Line: 33
    -- upvalues: HiveView (copy)
    local success, result = pcall(HiveView.CameraClose, p8, p9);

    if success then
        return;
    end;

    warn("HiveView camera errored: " .. tostring(result));
end;

HiveView.CameraReady();