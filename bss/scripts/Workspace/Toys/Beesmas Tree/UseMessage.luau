-- Decompiled with Potassium's decompiler.

return function() -- Line: 2, Name: getMsg
    if require(game.ReplicatedStorage.LocalCameraTools).GetActiveCamState() == "XmasTree" then
        return "Exit Beesmas Tree", "Red";
    end;

    return "View Beesmas Tree";
end;