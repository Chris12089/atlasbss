-- Decompiled with Potassium's decompiler.

return function() -- Line: 3, Name: run
    script.Parent.DinnerPlate.FoodSound:Play();
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    local CameraTarget = script.Parent.CameraTarget;
    local Position = CameraTarget.Position;
    local _ = CameraTarget.CameraEat.WorldPosition;
    local CFrame_new_ret = CFrame.new(CameraTarget.CameraEat.WorldPosition, Position);
    local CFrame_new_ret2 = CFrame.new(CameraTarget.CameraEat2.WorldPosition, Position);
    local CFrame_new_ret3 = CFrame.new(CameraTarget.CameraEat3.WorldPosition, Position);
    task.spawn(function() -- Line: 14
        -- upvalues: CameraTools (copy), CFrame_new_ret (copy), CFrame_new_ret2 (copy), CFrame_new_ret3 (copy)
        CameraTools.Cutscenes.ZoomDisplay(nil, CFrame_new_ret, 0, 1, true);
        task.wait(0.27);
        CameraTools.Cutscenes.ZoomDisplay(nil, CFrame_new_ret2, 0, 0.7, true);
        task.wait(0.27);
        CameraTools.Cutscenes.ZoomDisplay(nil, CFrame_new_ret3, 0, 0.41, true);
    end);
end;