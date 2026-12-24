-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "The Trick To Tickets",
            Tasks = { {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 115200
                }, {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 150000000
                }, {
                    Type = "Collect Items",
                    Item = "Glue",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 3
                }, {
                    Type = "Collect Items",
                    Item = "Ticket",
                    Amount = 250
                }, {
                    Type = "Collect Items",
                    Item = "Ticket",
                    Source = "Memory Match",
                    Amount = 10
                }, {
                    Type = "Collect Items",
                    Item = "Ticket",
                    Source = "Puffshroom",
                    VisibleSource = "Puffshrooms",
                    Amount = 10
                }, {
                    Type = "Collect Items",
                    Item = "Ticket",
                    Source = "Werewolf",
                    VisibleSource = "Werewolves",
                    Amount = 10
                }, {
                    Type = "Collect Items",
                    Item = "Ticket",
                    Source = "Honeystorm",
                    VisibleSource = "Honeystorms",
                    Amount = 10
                }, {
                    Type = "Collect Items",
                    Item = "Ticket",
                    Source = "Windy Bee",
                    VisibleSource = "Wild Windy Bees",
                    Amount = 25
                }, {
                    Type = "Defeat Puffshrooms",
                    Zone = "Pineapple Patch",
                    Amount = 200
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 250000000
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
                    Type = "Honeysuckle",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 15,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SoftWax",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = { "On this mountain, honey is money.", "That\'s cute, no doubt. And convenient for a beekeeper like you.", "But honey isn\'t quite enough for me...", "To craft more intricate things, like my Planters, I require stuff that can\'t be bought with honey.", "That makes earning those things more special somehow. They make you go out of your way a bit.", "And going out of your way, well, that\'s where the unexpected can happen.", "Although I admit there is a currency that makes pretty much everything easier around here.", "And that\'s [Tickets]. Surely you\'ve noticed by now how useful those are.", "And while you can purchase [Tickets] for honey, the cost gets out of hand pretty fast.", "Thankfully there are lots of other ways to obtain them.", "For this next quest, I\'ll need you to test some of those out.", "Oh, I should mention. If you complete 5 more quests, I\'ve got a [Mythic Egg] for you.", "Other stuff too, but that\'s the stand-out." }
        },
        Ongoing = {
            Say = { "[Glue] is most reliably obtained from the [Candy Planter].", "If you fully grow it 3 times in a row within the Stump Field, it should give you 10 [Glues].", "That can happen about once a week.", "But you probably won\'t need to do that, as it can give [Glue] any time it\'s fully grown.", "Oh, and collecting [Tickets] from Windy Bees will take at least 2 days.", "This is because you can only obtain up to 20 [Tickets] from Windy Bees per day." }
        },
        Finish = {
            Say = { "Hi. You know, over the years as shopkeeper, I\'ve developed an interest in economics.", "That stuff was never my forte in school. But it\'s still intriguing.", "How do we decide what something is worth?", "Seems, hm... arbitrary, so much of the time.", "How value channels between objects, markets, changes hands between demographics", "But it\'s all kind of elegant, and automatic.", "Huh.", "Anyways, those [Tickets] will be useful for purchasing Beequips from my shop.", "They can also be used to expand your Beequip Storage.", "And there\'s always a chance, I suppose, that additional uses for [Tickets] will come in the future.", "So they\'re good to stockpile.", "Complete 1 more quest and I\'ll give you an additional [Beequip Case Slot].", "Complete 4 more, and the [Mythic Egg] will be yours as well.", "Thanks for you help! Check back in when you\'re ready for more." }
        }
    };
end;