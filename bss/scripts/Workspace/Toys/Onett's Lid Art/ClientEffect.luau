-- Decompiled with Potassium's decompiler.

return function() -- Line: 3, Name: run
    script.Parent.CameraTarget.SoundAhh:Play();
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    local CameraTarget = script.Parent.CameraTarget;
    local _ = CameraTarget.CameraStart.WorldPosition;
    local CFrame_new_ret = CFrame.new(CameraTarget.CameraPosClose.WorldPosition, CameraTarget.Position);
    CameraTools.Cutscenes.ZoomDisplay(nil, CFrame_new_ret, 1, 1.5, true);
end;