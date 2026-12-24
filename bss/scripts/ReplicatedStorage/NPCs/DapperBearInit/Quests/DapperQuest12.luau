-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "Invigorating View",
            Tasks = { {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 129600
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mountain Top Field",
                    Amount = 200000000
                }, {
                    Type = "Collect Goo",
                    Amount = 50000000
                }, {
                    Type = "Collect Items",
                    Item = "JellyBeans",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 10
                }, {
                    Type = "Collect Items",
                    Item = "Stinger",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 10
                }, {
                    Type = "Collect Items",
                    Item = "Honeysuckle",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 10
                }, {
                    Type = "Collect Tokens",
                    Amount = 5000,
                    Tag = "Focus"
                }, {
                    Type = "Collect Tokens",
                    Amount = 5000,
                    Tag = "Haste"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Mondo Chick",
                    Amount = 400,
                    DisplayAsFrom = "Mondo Chick"
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Tunnel Bear",
                    Amount = 1
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Mountain Top Field",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 300000000
                }, {
                    Category = "Eggs",
                    Type = "BeequipCaseSlot",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "InvigoratingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 100,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Whirligig",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlackBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = { "I travel a lot.", "Seeking inspiration. Per usual.", "Typically I seek it out in urban places. I enjoy people watching.", "And hey, I kinda like being seen too.", "But sometimes it\'s best just to get away.", "If you want to clear your mind and put things in perspective...", "I find it\'s best to seek out scenic places, with vast expansive views.", "Mountains and stuff. Valleys.", "Places that make you feel small, but in a good way.", "There\'s a mountain named Denali in Alaska that\'s absolutely breathtaking. Specifically because of its prominence.", "From visible base to tip, it\'s the tallest thing you\'ll see on Earth.", "It\'s not the highest peak if we\'re talking distance above sea level. That\'d be Mount Everest.", "But like I say, it\'s all about appearances, right?", "The mountain we\'re on now might not be Denali, but it\'s not too shabby.", "For this next quest, try to take in it\'s views. Jot them down, help me come up with ideas." }
        },
        Ongoing = {
            Say = { "Having trouble finding the items for this quest? Heres some tips.", "Planters placed in the Dandelion Field, Blue Flower Field, and Rose Field have a chance to give [Honeysuckles].", "Planters in the Cactus Field have a chance to give [Stingers].", "And if you fully grow the [Red Clay Planter] in the Clover Field, Spider Field, and Cactus Field, in that order", "It should grant 10 [Stingers], about once every 2 weeks." }
        },
        Finish = {
            Say = { "How\'s it looking out there? Feeling invigorated from those views?", "Eh, maybe we\'re just too used to it up here.", "Speaking of the mountain:", "Did you know a [Candy Planter] on the Mountain Top Field is almost guaranteed to give a [Caustic Wax] once per month?", "Similarly, a [Tacky Planter] up there should give a [Loaded Dice] once a month.", "Anyways, great work out there. I think it\'s time I gave you another [Beequip Case Slot]!", "And if you complete 3 more, I\'ll be able to expand my shop.", "On top of giving you a [Mythic Egg], of course." }
        }
    };
end;