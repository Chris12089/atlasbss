-- Decompiled with Potassium's decompiler.

return {
    {
        Type = "Have Items",
        Items = {
            {
                Type = "Snowflake",
                Category = script.Parent:WaitForChild("CostCategory").Value,
                Amount = script.Parent:WaitForChild("CostAmount").Value
            }
        }
    },
    {
        Type = "Completed Quests",
        Quests = { "SpiritBearXmas26" }
    }
};