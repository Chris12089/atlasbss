-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "More Than Myth",
            Tasks = {
                {
                    Type = "Collect Nectar",
                    NectarType = "Comforting",
                    Amount = 43200
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 43200
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 43200
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 43200
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 43200
                },
                {
                    Type = "Collect Items",
                    Item = "JellyBeans",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 20
                },
                {
                    Type = "Collect Items",
                    Item = "Whirligig",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 20
                },
                {
                    Type = "Collect Items",
                    Item = "RedExtract",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 10
                },
                {
                    Type = "Collect Items",
                    Item = "BlueExtract",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 10
                },
                {
                    Type = "Collect Items",
                    Item = "MoonCharm",
                    Source = "Meteor",
                    VisibleSource = "Meteors",
                    Amount = 5
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "NumBeeMutations",
                    Amount = 5,
                    Description = "Give a Bee a Mutation 5 Times."
                },
                {
                    Type = "Use Items",
                    Item = "FieldDice",
                    Amount = 100
                },
                {
                    Type = "Use Items",
                    Item = "SmoothDice",
                    Amount = 10
                },
                {
                    Type = "Use Items",
                    Item = "LoadedDice",
                    Amount = 1
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Epic",
                    Zone = "Bamboo Field",
                    Amount = 1
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Epic",
                    Zone = "Strawberry Field",
                    Amount = 1
                },
                {
                    Type = "Defeat Puffshrooms",
                    Level = 14,
                    Amount = 1
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1500000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SatisfyingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "LoadedDice",
                    Amount = 3,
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
                    Type = "SuperSmoothie",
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
            Say = { "Just about ready to expand my shop again. We\'re making incredible progress.", "So after this next quest, I\'ll reward you a [Mythic Egg].", "I don\'t know too much about bees, but I do know Mythic Bees are in a league of their own.", "I mean, they\'re so special we call them \"myths\".", "As if the legends of their powers are so unbelievable, we can\'t even be sure if they\'re real or not.", "When of course, they are. I see them all the time. So that\'s just some next level hyperbole.", "In any case, it wasn\'t easy getting my hands on this thing.", "So this next quest is going to require a bit of work.", "Like I said before, every 5th quest of mine is harder.", "That\'s because the bigger my shop gets, the harder it gets to stay inspired.", "Or maybe I just want to keep you around as long as possible.", "Wouldn\'t that be nice?" }
        },
        Ongoing = {
            Say = { "Here\'s some tips, in case the dice are giving you problems:", "The [Tacky Planter] is a reliable source for [Field Dice].", "The first time you fully grow it, about once every day, it should give at least 3.", "And any Planter in the Dandelion Field has a higher chance for [Field Dice] as well.", "Oh, and if you\'re wondering what Meteors are...", "Those are spawned by Mythic Meteor Showers, which require 3 Mythic Bees discovered to activate.", "Catching a Meteor has a chance to grant a [Moon Charm].", "You might need someone else\'s help for that.", "Good luck out there. The [Mythic Egg] is almost yours." }
        },
        Finish = {
            Say = { "Oh, hey. Didn\'t expect you back so fast.", "Guess I should know by now nothing slows you and your bees down for long.", "With all that work done, I can expand my shop to offer 5 Beequips at once.", "And as a reward, I\'ve got a plenty to give you. Including this [Mythic Egg].", "You know, while you were out there, I was thinking", "I may want to pivot, take the boutique in a different direction.", "Source some new products.", "Watching you complete quests is inspiring for sure, but I need to get out there myself for a bit.", "And more practically: I need to collect more things to reward you with.", "In any case, you deserve a rest. Can\'t thank you enough.", "Check in with you soon." }
        }
    };
end;