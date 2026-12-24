-- Decompiled with Potassium's decompiler.

return {
    {
        Type = "Have Items",
        Items = {
            {
                Category = "Eggs",
                Type = "Ticket",
                Amount = script.Parent:WaitForChild("CostAmount").Value
            }
        }
    },
    {
        Type = "Have Items",
        Negate = true,
        Items = {
            {
                Category = "Eggs",
                Type = "RoboPass",
                Amount = require(game.ReplicatedStorage.EggTypes).Get("RoboPass").Capacity
            }
        }
    }
};