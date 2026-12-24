-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "Dapper Quest 18",
            Tasks = { {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 216000
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 129600
                }, {
                    Type = "Collect Goo",
                    Amount = 1000000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Candy Planter",
                    Amount = 150,
                    DisplayAsFrom = "Candy Planters"
                }, {
                    Type = "Collect Items",
                    Item = "Gumdrops",
                    Amount = 2500
                }, {
                    Type = "Collect Tokens",
                    Tag = "Gumdrops",
                    Amount = 500
                }, {
                    Type = "Collect Items",
                    Item = "Gumdrops",
                    Source = "Memory Match",
                    Amount = 10
                }, {
                    Type = "Collect Items",
                    Item = "JellyBeans",
                    Amount = 100
                }, {
                    Type = "Collect Tokens",
                    Tag = "Jelly Beans",
                    Amount = 10
                }, {
                    Type = "Collect Items",
                    Item = "JellyBeans",
                    Source = "Memory Match",
                    Amount = 5
                }, {
                    Type = "Craft Ingredients",
                    Amount = 250
                }, {
                    Type = "Defeat Puffshrooms",
                    Amount = 10000
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 7000000000
                }, {
                    Category = "Eggs",
                    Type = "BeequipCaseSlot",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "InvigoratingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Honeysuckle",
                    Amount = 100,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "WhiteBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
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