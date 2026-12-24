-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 5
    local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p1);

    if not Stats then
        return false;
    end;

    require(game.ServerStorage.PlayerTools).AlertAll("🎉 " .. p1.Name .. " has tamed a Vicious Bee 🎉", "Gold");
    require(game.ReplicatedStorage.ItemPackages).Give({
        Category = "Eggs",
        Type = "ViciousBee",
        Amount = 1
    }, Stats, p1);
    script.Parent.Platform.OutroSound:Play();
end;