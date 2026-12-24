-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2, Name: init
    p1.DisplayName = "Green Bear";
    p1:AddEvent({
        Quest = {
            Name = "testgreen1",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Coconut",
                    Amount = 250
                }, {
                    Type = "Collect Pollen",
                    Zone = "Coconut Field",
                    Amount = 30000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 10000000
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "MoonCharm",
                    Amount = 20
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 10
                }, {
                    Category = "Honey",
                    Amount = 10000000
                } }
        },
        Start = {
            Say = { "Test" }
        },
        Ongoing = {
            Say = { "Test" }
        },
        Finish = {
            Say = { "Test" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "testgreen2",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Blueberry",
                    Amount = 250
                }, {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 40000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 20000000
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 10
                }, {
                    Category = "Honey",
                    Amount = 12000000
                } }
        },
        Start = {
            Say = { "Test" }
        },
        Ongoing = {
            Say = { "Test" }
        },
        Finish = {
            Say = { "Test" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "testgreen3",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Strawberry",
                    Amount = 250
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 1000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Rose Field",
                    Amount = 100000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Spider Field",
                    Amount = 30000000
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 15
                }, {
                    Category = "Honey",
                    Amount = 18000000
                } }
        },
        Start = {
            Say = { "Test" }
        },
        Ongoing = {
            Say = { "Test" }
        },
        Finish = {
            Say = { "Test" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "testgreen4",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "SunflowerSeed",
                    Amount = 300
                }, {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 100000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 50000000
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 20
                }, {
                    Category = "Honey",
                    Amount = 22000000
                } }
        },
        Start = {
            Say = { "Test" }
        },
        Ongoing = {
            Say = { "Test" }
        },
        Finish = {
            Say = { "Test" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "testgreen5",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "MoonCharm",
                    Amount = 100
                }, {
                    Type = "Collect Tokens",
                    Tag = "Aphid",
                    Amount = 100
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mountain Top Field",
                    Amount = 140000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Amount = 50000000
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "CloudVial",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 30
                }, {
                    Category = "Honey",
                    Amount = 28000000
                } }
        },
        Start = {
            Say = { "Test" }
        },
        Ongoing = {
            Say = { "Test" }
        },
        Finish = {
            Say = { "Test" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "testgreen6",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 2000
                }, {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 200000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 100000000
                }, {
                    Type = "Collect Goo",
                    Amount = 40000000
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 50
                }, {
                    Category = "Honey",
                    Amount = 40000000
                } }
        },
        Start = {
            Say = { "Test" }
        },
        Ongoing = {
            Say = { "Test" }
        },
        Finish = {
            Say = { "Test" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "testgreen7",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Pineapple",
                    Amount = 500
                }, {
                    Type = "Collect Pollen",
                    Amount = 400000000
                }, {
                    Type = "Collect Goo",
                    Zone = "Pineapple Patch",
                    Amount = 50000000
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 60
                }, {
                    Category = "Honey",
                    Amount = 50000000
                } }
        },
        Start = {
            Say = { "Test" }
        },
        Ongoing = {
            Say = { "Test" }
        },
        Finish = {
            Say = { "Test" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "testgreen8",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "SunflowerSeed",
                    Amount = 600
                }, {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Anount = 300000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Strawberry Field",
                    Anount = 150000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Sunflower Field",
                    Amount = 60000000
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 80
                }, {
                    Category = "Honey",
                    Amount = 60000000
                } }
        },
        Start = {
            Say = { "Test" }
        },
        Ongoing = {
            Say = { "Test" }
        },
        Finish = {
            Say = { "Test" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "testgreen8",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Treat",
                    Amount = 1100
                }, {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Amount = 300000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Anount = 100000000
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 100
                }, {
                    Category = "Honey",
                    Amount = 70000000
                } }
        },
        Start = {
            Say = { "Test" }
        },
        Ongoing = {
            Say = { "Test" }
        },
        Finish = {
            Say = { "Test" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "testgreen9",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "RoyalJelly",
                    Amount = 50
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pine Tree Forest",
                    Anount = 380000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Anount = 120000000
                }, {
                    Type = "Collect Goo",
                    Color = "White",
                    Amount = 50000000
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 130
                }, {
                    Category = "Honey",
                    Amount = 80000000
                } }
        },
        Start = {
            Say = { "Test" }
        },
        Ongoing = {
            Say = { "Test" }
        },
        Finish = {
            Say = { "Test" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "testgreen10",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Gumdrops",
                    Amount = 200
                }, {
                    Type = "Collect Pollen",
                    Zone = "Stump Field",
                    Anount = 500000000
                }, {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Anount = 400000000
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "NightBell",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 200
                }, {
                    Category = "Honey",
                    Amount = 100000000
                } }
        },
        Start = {
            Say = { "Test" }
        },
        Ongoing = {
            Say = { "Test" }
        },
        Finish = {
            Say = { "Test" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "testgreen11",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 4000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Pineapple",
                    Amount = 200
                }, {
                    Type = "Collect Tokens",
                    Tag = "MoonCharm",
                    Amount = 100
                }, {
                    Type = "Collect Pollen",
                    Zone = "Coconut Field",
                    Anount = 500000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Rose Field",
                    Anount = 400000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Anount = 300000000
                }, {
                    Type = "Collect Goo",
                    Anount = 100000000
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 250
                }, {
                    Category = "Honey",
                    Amount = 250000000
                } }
        },
        Start = {
            Say = { "Test" }
        },
        Ongoing = {
            Say = { "Test" }
        },
        Finish = {
            Say = { "Test" }
        }
    });
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "Test Test" }
        }
    });
end;