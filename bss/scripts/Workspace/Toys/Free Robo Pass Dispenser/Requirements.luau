-- Decompiled with Potassium's decompiler.

return {
    {
        Type = "Have Bees",
        Amount = 30
    },
    {
        Type = "Have Items",
        Negate = true,
        Items = {
            {
                Category = "Eggs",
                Type = "RoboPass",
                Amount = require(game.ReplicatedStorage.EggTypes).Get("AntPass").Capacity
            }
        }
    }
};