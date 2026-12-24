-- Decompiled with Potassium's decompiler.

return function() -- Line: 3, Name: effect
    task.spawn(function() -- Line: 5
        task.wait();
        require(game.ReplicatedStorage.Gui.BlenderGui).Open();
    end);
end;