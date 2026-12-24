-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 3
    local v2 = { {
            Type = "Blue Flower Field",
            Amount = 3
        }, {
            Type = "Bamboo Field",
            Amount = 1
        }, {
            Type = "Pine Tree Forest",
            Amount = 1
        } };

    if require(game.ServerStorage.PlayerTools).CheckReqs(p1, {
        Type = "Spawner Cooldown",
        Spawner = "StumpSnail"
    }) then
        table.insert(v2, {
            Type = "Stump Field",
            Amount = 1
        });
    end;

    require(game.ServerStorage.ToyUtils.FieldBoosterUtil).Run(script.Parent, v2, p1);
end;