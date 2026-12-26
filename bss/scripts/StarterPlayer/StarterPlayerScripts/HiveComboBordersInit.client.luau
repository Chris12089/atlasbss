-- Decompiled with Potassium's decompiler.

local HiveComboBorders = require(game.ReplicatedStorage.HiveComboBorders);
task.spawn(function() -- Line: 7
    local success, result = pcall(function() -- Line: 9
        require(game.ReplicatedStorage.Gui.HiveComboPopUp).Init();
    end);

    if not success then
        warn("Hive Combos: the pop-up didn\'t start: " .. tostring(result));
    end;
end);
HiveComboBorders.Init();