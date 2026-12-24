-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "Creative Comforts",
            Tasks = { {
                    Type = "Collect Nectar",
                    NectarType = "Comforting",
                    Amount = 36000
                }, {
                    Type = "Collect Goo",
                    Amount = 10000000
                }, {
                    Type = "Collect Items",
                    Item = "Gumdrops",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 25
                }, {
                    Type = "Collect Items",
                    Item = "Gumdrops",
                    Amount = 250
                }, {
                    Type = "Use Items",
                    Item = "FieldDice",
                    Amount = 10
                }, {
                    Type = "Use Items",
                    Item = "TropicalDrink",
                    Amount = 1
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Conversion Links",
                    Amount = 1000,
                    Description = "Complete 1,000 Honey Conversion Links"
                }, {
                    Type = "Defeat Puffshrooms",
                    Zone = "Clover Field",
                    Amount = 30
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 30000000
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
                    Type = "Treat",
                    Amount = 500,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RedBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = {
                "Running a shop is a lot of work. By the end of the day I get pretty pooped.",
                "And when you\'re worn out, it\'s tempting to crawl to the comforts of bad habits.",
                "Just laying around, snacking, scrolling through videos for hours on end...",
                "Boy, it\'s hard to resist, ain\'t it?",
                "But you probably won\'t cultivate a unique perspective from such passive behavior.",
                "At least, not if that\'s all you do. Or if you do it, uh, uncritically.",
                "Basically, you don\'t forge new things when you\'re too comfortable.",
                "So when I\'m stressed out, I try not to give in. Instead, I allow myself a little Comforting Nectar.",
                "Comforting Nectar increases your Convert Rate when you\'re back at the hive.",
                "It\'ll help you empty your backpack or hive balloon faster, but not while in a field.",
                "It doesn\'t affect abilities that scale with regular Convert Rate like Honey Marks or Coin Scatter.",
                "Next time you\'re feeling stressed, try working on this quest.",
                "While you\'re farming, maybe listen to some new music.",
                "You could play with friends. Consider the most optimal ways to complete the tasks.",
                "Hopefully that\'ll do more good than sinking into social media. Questionable, but maybe.",
                "I\'m not a psychologist or anything. Just thinking out loud."
            }
        },
        Ongoing = {
            Say = { "The [Candy Planter] is the most reliable source of [Gumdrops], as far as Planters go.", "It\'s a bit expensive, but it\'s worth the investment.", "Planting [Candy Planters] on the Blue Flower Field, Strawberry Field, and Pineapple Patch...", "Has a chance to grant extra [Gumdrops].", "And any type of Planter on the Stump Field\'s also got some increased [Gumdrops] odds." }
        },
        Finish = {
            Say = { "At first, the rewards you get from Planters seem random.", "Once you\'ve gotten more familiar with them, however, there\'s some rhyme to their reason.", "Different Planters are more likely to grant different items", "And the types of items they grant are influenced by the fields you place them on.", "Some Planters, when grown on specific fields, grant better rewards.", "By playing around with different combinations, you can grow some good stuff.", "For now, here\'s another [Beequip Case Slot]!", "Use it to equip another bee with a Beequip, then check back in with me." }
        }
    };
end;