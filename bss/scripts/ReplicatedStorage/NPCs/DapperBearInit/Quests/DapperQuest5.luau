-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "Means Of Mutation",
            Tasks = { {
                    Type = "Collect Nectar",
                    NectarType = "Comforting",
                    Amount = 7200
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 7200
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 7200
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 7200
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 7200
                }, {
                    Type = "Collect Items",
                    Item = "Neonberry",
                    Amount = 10
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "NumBeeMutations",
                    Amount = 1,
                    Description = "Give a Bee a Mutation 1 Time."
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Amount = 5
                }, {
                    Type = "Defeat Puffshrooms",
                    Level = 8,
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 25000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SatisfyingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Honeysuckle",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PinkBalloon",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = {
                "You\'re quite observant. At least you come off that way.",
                "So I take it you\'re beginning understand how this all works,",
                "I\'ll always give you a quest that involves collecting Nectar, with a few other tasks thrown in.",
                "Often times I\'ll need you to pop Puffshrooms. Sometimes you gotta collect or use various items.",
                "I\'m sort of living vicariously through you. Seeking inspiration through your perspective.",
                "I\'m not a beekeeper, but I like what you all do.",
                "And at the same time, well, the resources you collect are helping me expand my shop.",
                "After every quest, I\'ll reward you with either a [Beequip Case Slot] or a [Ticket Planter]",
                "In addition to some other little things I have on hand.",
                "And here\'s where it gets interesting: every 5th quest, I\'ll have an advanced challenge for you.",
                "Completing these challenges will increase the number of Beequips I sell at once in my shop.",
                "And they\'ll also reward some, hmmm, special bonuses. For example,",
                "If you complete this next quest, I\'ll give you a [Star Jelly].",
                "It\'s definitely difficult, but I can tell you\'re cut out for it.",
                "I mean, just look at you. Those eyes are full of determination.",
                "Or something else, who knows.",
                "Now, before you go: this quest requires you to give a bee a Muatation.",
                "You can do that by feeding [Bitterberries] to your bees.",
                "But it\'s not very likely unless you make them radioactive first.",
                "Feeding a [Neonberry] to a bee turns it radioactive for a short while,",
                "Which greatly increases the chance of mutations."
            }
        },
        Ongoing = {
            Say = { "[Neonberries] are pretty hard to come by, but Puffshrooms are a pretty reliable source.", "This entire quest is a doozy, though. You\'ll work it out." }
        },
        Finish = {
            Say = { "This boutique is starting to come together.", "It\'s blossoming into a place with a particular yet distinguished character.", "And that\'s primarily thanks to you and your bees.", "When I first opened, I had some doubts.", "I mean, I second guess myself a lot. But this was a big move for me.", "I\'ve lived around the world, from Toronto to Tokyo.", "But I wasn\'t sure if the residents of a smaller place like this would click with my sensibilities.", "Having someone like you around does help.", "So thanks. I\'d like you to take this [Star Jelly], in addition to some other things.", "From now on, I\'ll also offer 3 Beequips at a time in my shop.", "We seem to share a vision. Minds in sync like that - they\'re hard to come by.", "I\'m hoping we can keep a good thing going.", "If you complete 5 more quests, I\'ll even give you a [Diamond Egg].", "Not that I\'m trying to buy your friendship with eggs.", "Well, you can see it that way if you want to.", "Check in with you soon." }
        }
    };
end;