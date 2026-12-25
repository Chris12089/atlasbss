-- Decompiled with Potassium's decompiler.

local Value = script.Parent.DecoCount.Value;

return {
    {
        Type = "Have Items",
        Items = {
            {
                Category = "Eggs",
                Type = "Xmas2026Tracker",
                Amount = Value
            }
        },
        Amount = Value,
        DescriptionOverride = "Help " .. Value .. " Characters Decorate for Beesmas.\n"
    },
    {
        Type = "Use Toy",
        Amount = 1,
        Negate = true,
        Toy = script.Parent.Name
    }
};