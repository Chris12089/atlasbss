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
    }
};