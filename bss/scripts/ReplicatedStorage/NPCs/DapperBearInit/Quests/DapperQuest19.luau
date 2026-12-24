-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "Dapper Quest 19",
            Tasks = { {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 259200
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Comforting",
                    Amount = 172800
                }, {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 5000000000
                }, {
                    Type = "Make Honey",
                    Amount = 10000000000
                }, {
                    Type = "Use Items",
                    Item = "Strawberry",
                    Amount = 2000
                }, {
                    Type = "Use Items",
                    Item = "Blueberry",
                    Amount = 2000
                }, {
                    Type = "Use Items",
                    Item = "SunflowerSeed",
                    Amount = 2000
                }, {
                    Type = "Use Items",
                    Item = "Pineapple",
                    Amount = 2000
                }, {
                    Type = "Discard Beequips",
                    Amount = 10
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "NumBeeMutations",
                    Amount = 7,
                    Description = "Give a Bee a Mutation 7 Times."
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Epic",
                    Zone = "Rose Field",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 8000000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 2,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MotivatingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "ComfortingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 2500,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 50,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "LoadedDice",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SuperSmoothie",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlackBalloon",
                    Amount = 3,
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