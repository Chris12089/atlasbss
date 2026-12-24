-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "A Good Infection",
            Tasks = { {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 14400
                }, {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 8000000
                }, {
                    Type = "Collect Items",
                    Item = "SoftWax",
                    Amount = 10
                }, {
                    Type = "Pop Bubbles",
                    Amount = 100
                }, {
                    Type = "Defeat Puffshrooms",
                    Amount = 25
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 100,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Honeysuckle",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 3,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = { "Hi. Have you happened to plant one of those [Ticket Planters] yet?", "If so, did you notice how the bulb started to smoke when it finished growing?", "Well, that \"smoke\" isn\'t actually smoke. It\'s the spores of a Puffshroom.", "Puffshrooms are a type of mushroom that sometimes infect fully grown Planters.", "But they\'re not a bad thing. They\'re, hm... a good type of infection.", "When you collect pollen near a Puffshroom, the Puffshroom fills up.", "When it\'s completely full, it\'ll pop and spawns some rewards, like [Bitterberries] and Wax.", "It may also spawn more spores, which can spread to different fields.", "If you find a Puffshroom, you should try popping it.", "It\'ll take you on a short adventure.", "For this next quest, you\'ll need to pop 25 Puffshrooms.", "If you don\'t have any [Ticket Planters] left, don\'t worry", "A Puffshroom spawns automatically on a random field twice every hour." }
        },
        Ongoing = {
            Say = { "You can collect Invigorating Nectar from the following fields:", "Clover Field, Cactus Field, Mountain Top Field, and the Pepper Patch.", "And if you\'re having trouble finding Puffshrooms, they spawn twice an hour.", "15 minutes past the hour, and 45 minutes past the hour, on a random field.", "And if you\'re looking for bubbles, well, try to find someone who has Bubble Bee or Tadpole Bee.", "You don\'t have to make the bubbles yourself - you just have to pop them." }
        },
        Finish = {
            Say = {
                "Puffshrooms spread like crazy. It can get a bit chaotic.",
                "But they won\'t last for long. Around 5 minutes at most.",
                "They\'re the best source for Waxes, which are useful for upgrading Beequips. To use a Wax:",
                "Just drag it from your Eggs Menu to the hive slot of the bee holding the Beequip you want to upgrade.",
                "But keep in mind, it may not always work out in your favor.",
                "[Soft Wax] will always provide a minor buff to a Beequip.",
                "But [Hard Wax] will only work 60% of the time.",
                "When it does though, it provides about twice as much of a buff as [Soft Wax].",
                "[Caustic Wax] is the flakiest wax of all...",
                "It only works 25% of the time, and if it fails, it destroys your Beequip.",
                "Why would you ever use [Caustic Wax], huh?",
                "Well, because it grants the best bonuses.",
                "Some stats, hive bonuses, and even abilities can only be unlocked by using a [Caustic Wax].",
                "Just something to keep in mind.",
                "For now, you\'ll probably want to use your Waxes to purchase other things, like the Planters I\'m selling.",
                "Upgrading Beequips can come later."
            }
        }
    };
end;