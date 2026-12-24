-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2
    local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p1);

    if not Stats then
        return false;
    end;

    require(game.ReplicatedStorage.ItemPackages).Give({
        Category = "Eggs",
        Type = "RoboPass",
        Amount = 1
    }, Stats, p1);
    script.Parent.DispenserModel.Screen.Sound:Play();
end;