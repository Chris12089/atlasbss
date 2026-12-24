-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local PlayerTools = require(game.ServerStorage.PlayerTools);
    PlayerTools.GiveItem(p1, {
        Category = "Eggs",
        Type = "ClassicRocketLauncher",
        Amount = 1,
        Alert = true,
        OpenMenu = true
    });
    PlayerTools.AlertAll(p1.Name .. " bought the Rocket Launcher!");
end;