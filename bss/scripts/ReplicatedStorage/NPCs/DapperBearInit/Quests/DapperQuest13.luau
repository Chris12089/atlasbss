-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "Ongoing Maintenance",
            Tasks = { {
                    Type = "Collect Nectar",
                    NectarType = "Comforting",
                    Amount = 172800
                }, {
                    Type = "Convert Pollen",
                    AtHive = true,
                    Amount = 800000000
                }, {
                    Type = "Collect Items",
                    Item = "Cog",
                    Amount = 600
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCRareUpgradesPurchased",
                    Amount = 20,
                    Description = "Purchase 20 Rare Upgrades in Robo Bear\'s Challenge."
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCEpicUpgradesPurchased",
                    Amount = 10,
                    Description = "Purchase 10 Epic Upgrades in Robo Bear\'s Challenge."
                }, {
                    Type = "Use Items",
                    Item = "SoftWax",
                    Amount = 50
                }, {
                    Type = "Defeat Puffshrooms",
                    Level = 13,
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 700000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "ComfortingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Whirligig",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 15,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 15,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = {
                "Business has been pretty good for my boutique.",
                "But I can\'t let that lull me into complacency.",
                "My customers expect something new every time they step through that door.",
                "They come here because they trust that I\'m constantly seeking new styles.",
                "It\'s a never ending process, maintaining an eye for design.",
                "I wouldn\'t say my tastes become more refined...",
                "It\'s more of a, hm.. maintanence of dispositions.",
                "In the constant reflecting and responding to trends themselves,",
                "I maintain a disposition that my customers find valuable. Presumably.",
                "Sounds like a bunch of frou frou non-sense when I put it that way.",
                "Not that that\'s a bad thing.",
                "The point is: I can never stop trying to improve my products.",
                "To do that, I\'ve got to constantly endeavor to upgrade myself.",
                "So lets play around with upgrades.",
                "You know the Robo Bear, right?",
                "That thing is incredibly cool.",
                "For this quest, let\'s seek out inspiration in it.",
                "That whole techno-mechanical aesthetic it\'s got going on,",
                "It\'s what I\'m feeling right now."
            }
        },
        Ongoing = {
            Say = { "I haven\'t attempted Robo Bear\'s Challenge myself. I don\'t have any bees, obviously.", "But I\'ve been told there are certain upgrades that help collect [Cogs] faster.", "Upgrades like Credit, which increase Cogs Per Round, are your best bet.", "Other upgrades that do that include RAM and Subscribe.", "Oh, and if you\'ve forgotten where to get Comforting Nectar...", "It can be obtained on the Dandelion Field, Bamboo Field, and Pine Tree Forest." }
        },
        Finish = {
            Say = { "Hi there. How\'d the Robo Bear Challenges go?", "Find any interesting upgrades?", "The cool thing about them is, they aren\'t always objectively beneficial.", "Forces you to be selective.", "When it comes to upgrading Beequips with Waxes, they\'re pretty much all useful.", "But you\'re forced to be selective with which Beequips you use, and invest Waxes into.", "If you find a rare Beequip with high potential, you might not want to just fill it up with 5 [Soft Waxes].", "That\'s because they have a higher chance for rare upgrades, especially through [Caustic Waxes].", "There\'s an opportunity in those that you could argue is wasted through [Soft Waxes].", "But [Soft Wax] definitely has its place, especially earlier in your beekeeping career.", "Anyways, thanks again for the help. Gotta keep moving though.", "2 more quests to go until that [Mythic Egg]\'s all yours." }
        }
    };
end;