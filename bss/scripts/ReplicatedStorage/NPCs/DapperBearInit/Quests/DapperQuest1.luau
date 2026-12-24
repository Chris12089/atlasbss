-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "Planter Practice",
            Tasks = { {
                    Type = "Collect Nectar",
                    Amount = 3600
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 2000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Planter",
                    Amount = 25,
                    DisplayAsFrom = "Planters"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Honeysuckle",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Whirligig",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = { "Place a Planter in a field and it\'ll grow as you play.", "Once its done growing, you can harvest it to collect a variety of rewards.", "The rewards you get change depending on the Planter you used and the field you planted it in.", "But one of the rewards will always be a type of Nectar - special buffs that\'ll be a real help.", "When it comes to Planters, experimentation and patience are key.", "Try them out yourself and you\'ll see what I mean.", "Collect 1 hour of Nectar...", "Collect 25 tokens from Planters...", "And collect 2,000,000 pollen from the Pineapple Patch." }
        },
        Ongoing = {
            Say = { "Planters take a while, but that patience pays off." }
        },
        Finish = {
            Say = { "Planter growth is slow, but steady and constant.", "Kinda like me, and my shop, and you... and your Beequip Case.", "Every time you complete 2 of my quests, I\'ll expand your case with a [Beequip Case Slot].", "Each one allows you to equip an additional bee with a Beequip.", "Every time you complete 5 of my quests, my shop will expand to offer more Beequips at once.", "The Beequips I have in stock constantly cycle, so you ought to check in periodically.", "The ones I have in stock now aren\'t the best quality... and they aren\'t super rare.", "But as you complete more of my quests, my inventory will improve.", "For now, take this [Ticket Planter]. I do appreciate the help." }
        }
    };
end;