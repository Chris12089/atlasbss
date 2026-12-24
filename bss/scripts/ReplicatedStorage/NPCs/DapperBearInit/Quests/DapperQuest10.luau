-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "The Long Haul",
            Tasks = {
                {
                    Type = "Collect Nectar",
                    NectarType = "Comforting",
                    Amount = 28800
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 28800
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 28800
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 28800
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 28800
                },
                {
                    Type = "Collect Items",
                    Item = "RedExtract",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 3
                },
                {
                    Type = "Collect Items",
                    Item = "BlueExtract",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 3
                },
                {
                    Type = "Collect Items",
                    Item = "Oil",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 3
                },
                {
                    Type = "Collect Items",
                    Item = "Enzymes",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 3
                },
                {
                    Type = "Use Items",
                    Item = "HardWax",
                    Amount = 10
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "NumBeeMutations",
                    Amount = 3,
                    Description = "Give a Bee a Mutation 3 Times."
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Epic",
                    Amount = 1
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 200000000
                }, {
                    Category = "Eggs",
                    Type = "BeequipCaseSlot",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "ComfortingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "LoadedDice",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "WhiteBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Diamond",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = { "Hi again. We\'ve come a long way already, huh?", "But we\'ve still got a long way to go.", "I\'m thinking you and I will be in this for a while.", "Case in point: this next quest ought to take you some time.", "But if you complete it, I\'ve got a [Diamond Egg] with your name on it.", "And if that\'s not enough to compel you, well, don\'t worry. It\'ll come with some other good stuff.", "Including a [Beequip Case Slot], and an expansion to my Beequip shop selection.", "Don\'t fret if it seems to hard. I\'m not in a rush.", "Things are going pretty well for my shop so far.", "But at the same time, you know...", "If it got done sooner, I wouldn\'t think less of you." }
        },
        Ongoing = {
            Say = { "In most cases, Puffshrooms only have a chance to be Epic at levels 8 or higher.", "The higher the level, the higher the chance.", "Getting Puffshrooms to high levels can be difficult if the first Puffshroom starts low.", "For that reason, Puffshrooms spawned by better Planters will be more useful.", "Better Planters spawn higher level Puffshrooms from the start.", "Wild Puffshrooms that spawn naturally always start at level 1." }
        },
        Finish = {
            Say = { "Finished already? Huh. You\'re something else.", "In a really good way. I\'d say your bees are lucky to have you as their keeper.", "So I know this [Diamond Egg] will be well off...", "That is, uh, you know. If you actually hatch it.", "For the record: I wouldn\'t really recommend that.", "You\'re far enough into your beekeeping career now that obtaining Legendary Bees shouldn\'t be a problem.", "Instead, why not use it to craft a [Diamond Mask]? Now that\'s an accessory that makes a statement.", "And if you\'ve already got one - lucky you - you could consider offering it to the Wind Shrine.", "I\'m not superstitious, but hey, it could be good luck somehow.", "Now that that\'s all done, I can expand my shop to offer 4 Beequips at once.", "I\'ve also got another [Beequip Case Slot] for you, if that wasn\'t enough.", "Thanks for all your help. I appreciate it, truly.", "Check in with you soon." }
        }
    };
end;