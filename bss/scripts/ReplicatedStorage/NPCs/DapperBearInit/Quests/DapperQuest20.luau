-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "Dapper Quest 20",
            Tasks = { {
                    Type = "Collect Nectar",
                    NectarType = "Comforting",
                    Amount = 129600
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 129600
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 129600
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 129600
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 129600
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "DBPurchases",
                    Amount = 10,
                    Description = "Purchase 10 Beequips from Dapper Bear\'s Shop."
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Clover Field",
                    Amount = 25
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Cactus Field",
                    Amount = 25
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Epic",
                    Zone = "Mountain Top Field",
                    Amount = 3
                }, {
                    Type = "Defeat Puffshrooms",
                    Level = 15,
                    Amount = 10
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Legendary",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000000000
                }, {
                    Category = "Eggs",
                    Type = "BeequipCaseSlot",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Turpentine",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SuperSmoothie",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlackBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Mythic",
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