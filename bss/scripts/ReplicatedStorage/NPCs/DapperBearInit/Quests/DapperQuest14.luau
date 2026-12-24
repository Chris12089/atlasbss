-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "Solitarily Steadfast",
            Tasks = { {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 172800
                }, {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 500000000
                }, {
                    Type = "Collect Items",
                    Item = "SunflowerSeed",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 250
                }, {
                    Type = "Collect Items",
                    Item = "Pineapple",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 250
                }, {
                    Type = "Collect Items",
                    Item = "SunflowerSeed",
                    Amount = 2500
                }, {
                    Type = "Collect Items",
                    Item = "Pineapple",
                    Amount = 2500
                }, {
                    Type = "Use Items",
                    Item = "SunflowerSeed",
                    Amount = 1000
                }, {
                    Type = "Use Items",
                    Item = "Pineapple",
                    Amount = 1000
                }, {
                    Type = "Collect Items",
                    Item = "Neonberry",
                    Amount = 100
                }, {
                    Type = "Collect Tokens",
                    Tag = "Stick Bug",
                    Amount = 250,
                    DisplayAsFrom = "Stick Bug"
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "DBPurchases",
                    Amount = 5,
                    Description = "Purchase 5 Beequips from Dapper Bear\'s Shop."
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Epic",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1000000000
                }, {
                    Category = "Eggs",
                    Type = "BeequipCaseSlot",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RefreshingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "WhiteBalloon",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Honeysuckle",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = {
                "Hey, got a moment? Let me ask you something",
                "Whats it mean to you to be cool?",
                "Like, what makes you see someone and think: \"Whose that? They seem cool.\"?",
                "It can\'t be as simple as what they\'re wearing. Although thats gotta be a part of it.",
                "I feel like it all comes down to attitude, right?",
                "How we look and how we talk - that\'s all a reflection of our attitude.",
                "And what I\'m finding in all \"cool\" attitudes is a sort of a.. uh... steadfastness.",
                "Staying commited to a certain goal, or ideal, or sensibility, or something else at all times.",
                "Those people are playing their own game, essentially.",
                "On their own journeys. Not easily swayed by whatever\'s going on around them.",
                "And I think everyone else can sense that. At least I think I can.",
                "Those are the type of people who can actually teach you something. Show you new things.",
                "And that\'s cool. Does that make sense?",
                "Ehhh. Maybe the mystery of coolness is what makes it cool.",
                "But I know one thing for sure. I know you\'re pretty cool.",
                "You\'ve got a goal with these quests and you just keep on truckin.",
                "So let\'s just keep at it.",
                "I\'ll have another [Beequip Case Slot] for you after this one\'s done."
            }
        },
        Ongoing = {
            Say = { "There isn\'t anything very tricky about this quest. It just takes time.", "A practice in that steadfastness we were talking about, huh.", "The Epic Puffshrooms are probably the hardest part.", "There are strategies, though, that make getting them easier.", "Consider farming Puffshrooms in the 15 bee zone, with a few friends.", "One of you standing on each field. Those fields are close to each other.", "That reduces the time it takes for the spores to hop fields, increasing the number of Puffshrooms.", "But ultimately, it all comes down to chance." }
        },
        Finish = {
            Say = { "Nice job out there.", "Stick Bug is pretty cool too, huh?", "Say, have you noticed with Puffshrooms that the loot seems to decrease the more your do them?", "That\'s because there are daily cooldowns to their rewards.", "Basically, the more loot you get in a day, the less likely that same loot becomes.", "But it all resets around midnight CST. Just something to keep in mind.", "Thanks for the help. With all that complete, I\'ve got another [Beequip Case Slot] for you.", "And after the next quest that [Mythic Egg] should be ready too." }
        }
    };
end;