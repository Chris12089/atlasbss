-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "Dapper Quest 17",
            Tasks = { {
                    Type = "Collect Nectar",
                    Amount = 345600
                }, {
                    Type = "Collect Pollen",
                    Amount = 10000000000
                }, {
                    Type = "Convert Pollen",
                    AtHive = true,
                    Amount = 2500000000
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Conversion Links",
                    Amount = 10000,
                    Description = "Complete 10,000 Honey Conversion Links."
                }, {
                    Type = "Collect Tokens",
                    Tag = "Plastic Planter",
                    Amount = 100,
                    DisplayAsFrom = "Plastic Planters"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Paper Planter",
                    Amount = 100,
                    DisplayAsFrom = "Paper Planters"
                }, {
                    Type = "Catch Mythic Meteors",
                    Amount = 100
                }, {
                    Type = "Use Items",
                    Item = "HardWax",
                    Amount = 25
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Dandelion Field",
                    Amount = 10
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Sunflower Field",
                    Amount = 10
                }, {
                    Type = "Defeat Puffshrooms",
                    Level = 15,
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5000000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 2,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 100000,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RefreshingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Whirligig",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "TropicalDrink",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = { "" }
        },
        Ongoing = {
            Say = { "" }
        },
        Finish = {
            Say = { "" }
        }
    };
end;