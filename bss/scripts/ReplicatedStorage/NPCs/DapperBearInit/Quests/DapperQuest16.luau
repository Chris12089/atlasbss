-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "Sticker Style",
            Tasks = {
                {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 216000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Stump Field",
                    Amount = 300000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Hub Field",
                    Amount = 100000000
                },
                {
                    Type = "Collect Goo",
                    Color = "Blue",
                    Amount = 100000000
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 30,
                    Description = "Collect 30 Stickers (without Trading).",
                    Tag = { "Stickers", "AnyReceived" },
                    SubtractTag = { "Stickers", "ReceivedBySource", "Trade" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 3,
                    Description = "Collect 3 Stickers from Planters.",
                    Tag = { "Stickers", "ReceivedBySource", "Planter" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 3,
                    Description = "Collect 3 Stickers from Sprouts.",
                    Tag = { "Stickers", "ReceivedBySource", "Sprout" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 1,
                    Description = "Collect a Sticker from a Puffshroom.",
                    Tag = { "Stickers", "ReceivedBySource", "Puffshroom" }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Dapper Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 3,
                        Type = { "Blue Triangle Critter", "Round Green Critter", "Flying Magenta Critter", "Purple Pointed Critter", "Orange Leg Critter" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Dapper Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 3,
                        Type = { "Little Scorpion", "Left Facing Ant", "Standing Caterpillar", "Menacing Mantis", "Small Blue Chick", "Coiled Snake" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Dapper Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Sprout", "Colorful Buttons", "Blowing Leaf", "Spore Covered Puffshroom" },
                        Amount = { 3, 3, 3, 2 }
                    }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "DamageToPuffshrooms",
                    Amount = 400000000,
                    Description = "Deal 400,000,000 Damage to Puffshrooms."
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500000000
                }, {
                    Category = "Eggs",
                    Type = "BeequipCaseSlot",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "NectarShowerVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StickerPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BloomShaker",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 2,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = { "As you well know by now, I\'m an advocate for self-expression. I celebrate it, really.", "Of decoration for the sake of it - the superfluous charms which set us apart.", "And while I\'m all about Beequips and Planters, there\'s something else I\'m enamored with.", "And that\'s Stickers. Those silly doodles people stick to their hives.", "They can tell you a lot about someone, you know? How they choose to express themselves within fairly limited constraints.", "Some people get really creative. While others treat them as an afterthought. Or ignore them altogether.", "In any case, how a hive is decorated with Stickers reveals a lot about their character.", "If I had a hive, I\'d try my best to get weird with it.", "I\'ve actually got a pretty sizable collection of Stickers myself, and I\'d like to keep expanding it.", "If you help me with that, I think I\'ll be able to expand your [Beequip Case] again." }
        },
        Ongoing = {
            Say = { "Obtaining specific Stickers straight from their natural source can be quite tedious.", "But miscellaneous ones, like the kind I ask for, are often quite common within the overall economy.", "And because I tend to ask different people for different Stickers, your best bet, quite frankly, is to trade for them.", "You can hop around Hive Hub servers to get an idea of values, and perhaps find what you\'re looking for.", "But there are also other markets, if you go looking for them.", "You could even consider trading Beequips from my shop for Stickers. I certainly wouldn\'t complain." }
        },
        Finish = {
            Say = {
                "Hi. How\'d the Sticker hunt go?",
                "You ready to hand those over? Cause I\'m ready to give you this: a [Beequip Case Slot].",
                "So, I\'m sure you\'ve realized this by now, but just in case:",
                "The Sticker Sprout in the Hive Hub spawns once every 3 hours, across all Hive Hub servers at the same time.",
                "A message is sent out globally shortly before they spawn.",
                "Sticker Sprouts are guaranteed to drop 3 [Sticker Planters], which are one of the best sources for Stickers. Including some really rare ones.",
                "On top of that, they\'ve got a pretty decent Nectar multiplier as well.",
                "An entire planter dedicated to Stickers. Now that\'s right up my alley, heh.",
                "Now, for your extraordinary effort, and your generous donation...",
                "I\'ve got something else quite special for you this time: A [Nectar Shower Vial].",
                "This ain\'t no ordinary Nectar Vial. In fact, it\'s pretty much all 5 of them in 1.",
                "But wait, there\'s more. When you use this, it won\'t just give the Nectar to you - it\'ll give it to every player in the server.",
                "That\'s right. 20 hours of Nectar, to you and any one of your buddies you might like enough to share with.",
                "May be able to maneuver some favors out of that, right? Just a thought.",
                "Personally, as a generous bear myself, I try to use them in the Hive Hub so more players can benefit.",
                "Up to you, of course. Thanks for your help. I\'ll check in with you again soon."
            }
        }
    };
end;