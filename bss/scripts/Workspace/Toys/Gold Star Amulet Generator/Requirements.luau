-- Decompiled with Potassium's decompiler.

return {
    {
        Type = "Have Items",
        Items = {
            {
                Category = script.Parent:WaitForChild("CostCategory").Value,
                Amount = script.Parent:WaitForChild("CostAmount").Value
            }
        }
    },
    {
        Type = "Discover Gifted Types",
        Amount = script.Parent:WaitForChild("GiftedReq").Value
    }
};