-- Decompiled with Potassium's decompiler.

return {
    {
        Type = "Have Bees",
        Amount = 20
    },
    {
        Type = "Have Items",
        Negate = true,
        Items = {
            {
                Category = "Eggs",
                Type = "AntPass",
                Amount = require(game.ReplicatedStorage.EggTypes).Get("AntPass").Capacity
            }
        }
    }
};