-- Decompiled with Potassium's decompiler.

return function() -- Line: 3, Name: run
    require(game.ReplicatedStorage.CameraTools);
    local CameraTarget = script.Parent.CameraTarget;
    local _ = CameraTarget.CameraStart.WorldPosition;
    CFrame.new(CameraTarget.CameraPos.WorldPosition, CameraTarget.Position);
end;