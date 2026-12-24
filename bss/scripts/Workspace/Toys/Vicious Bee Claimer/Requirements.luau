-- Decompiled with Potassium's decompiler.

local Value = script.Parent:WaitForChild("CostType").Value;

return {
    {
        Type = "Have Items",
        Items = {
            {
                Category = script.Parent:WaitForChild("CostCategory").Value,
                Type = Value,
                Amount = script.Parent:WaitForChild("CostAmount").Value
            }
        }
    },
    {
        Negate = true,
        Type = "Have Items",
        Items = { {
                Category = "Eggs",
                Type = "ViciousBee",
                Amount = 1
            } }
    },
    {
        Negate = true,
        Type = "Have Items",
        Items = { {
                Category = "Eggs",
                Type = "ViciousBeeJelly",
                Amount = 1
            } }
    }
};