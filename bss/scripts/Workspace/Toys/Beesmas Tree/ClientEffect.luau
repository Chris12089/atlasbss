-- Decompiled with Potassium's decompiler.

return function() -- Line: 3
    if not game:GetService("Players").LocalPlayer then
        return;
    end;

    local LocalCameraTools = require(game.ReplicatedStorage.LocalCameraTools);
    local ActiveCamState = LocalCameraTools.GetActiveCamState();
    local Activatables = require(game.ReplicatedStorage.Activatables);

    if ActiveCamState == "XmasTree" then
        LocalCameraTools.SetActiveCamState("Default");
        Activatables.SetTargetOverride(nil);

        return;
    end;

    LocalCameraTools.SetActiveCamState("XmasTree");
    Activatables.SetTargetOverride(script.Parent, "Toys");
end;