-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 6
    local v2 = { {
            Type = "Mushroom Field",
            Amount = 3
        }, {
            Type = "Strawberry Field",
            Amount = 1
        }, {
            Type = "Rose Field",
            Amount = 1
        } };

    if require(game.ServerStorage.PlayerTools).CountBees(p1) >= 35 then
        table.insert(v2, {
            Type = "Pepper Patch",
            Amount = 1
        });
    end;

    require(game.ServerStorage.ToyUtils.FieldBoosterUtil).Run(script.Parent, v2, p1);
end;