-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "All About Appearances",
            Tasks = { {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 21600
                }, {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Amount = 13000000
                }, {
                    Type = "Collect Items",
                    Item = "Strawberry",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 25
                }, {
                    Type = "Use Items",
                    Item = "SoftWax",
                    Amount = 5
                }, {
                    Type = "Use Items",
                    Item = "HardWax",
                    Amount = 1
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "DBPurchases",
                    Amount = 1,
                    Description = "Purchase 1 Beequip from Dapper Bear\'s Shop."
                }, {
                    Type = "Equip Beequips",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000000
                }, {
                    Category = "Eggs",
                    Type = "BeequipCaseSlot",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Whirligig",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 3,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = {
                "I might come off as a bit pretentious compared to other bears.",
                "Maybe that\'s just my self-consciousness coming across. Could be a defense mechanism, who knows.",
                "Cultivating myself, my tastes, and my appearance is how I tackle my insecurities.",
                "So much of who you are is what you\'re perceived to be.",
                "That\'s why how we look and what we wear is so important.",
                "Have you wondered how Beequips improve the stats of your bees?",
                "My theory\'s that it\'s pretty much all in their heads.",
                "A well-dressed bee can tell they\'re looking sharp. Maybe even a little, intimidating.",
                "That bit of pizzazz helps them overcome their own self-doubt.",
                "Gives them an edge over the others. Buuut on the other hand, bees do seem pretty simple.",
                "For this next quest, let\'s experiment with Beequips.",
                "It\'ll help inform the direction I\'ll steer my shop.",
                "Find some Beequips you like, equip them to your bees, and try upgrading them with [Soft Waxes].",
                "Here are some tips before you go:",
                "For a bee to equip a Beequip, the bee\'s level must be greater than or equal to the Beequip\'s level.",
                "Some Beequips also have other equip requirements, like a certain bee color or type.",
                "A Beequips \"limit\" lets you know how many Beequips of that type you can equip to your hive at once.",
                "Hope that helps. Good luck out there."
            }
        },
        Ongoing = {
            Say = { "Hey there. Just a reminder:", "Satisfying Nectar can be obtained in the Sunflower Field, Pineapple Patch, and Pumpkin Patch.", "And if you\'re having trouble finding Waxes, try popping some Puffshrooms." }
        },
        Finish = {
            Say = { "Your bees are looking pretty fresh! See what a little accessorizing can do?", "I don\'t think anyone actually looks bad by nature. They\'ve just got to find a look that works for them.", "For some bees, all it takes is a [Paperclip] taped to their head.", "Fashion is strange. Always 10 steps ahead of what you\'d think people\'d like.", "Anyways, here\'s a [Beequip Case Slot] so you can spruce up yet another bee.", "Oh, and how about some Planter wisdom for you before you go:", "If you notice the plant growing in one of your Planters is turning brown...", "That means the field has been depleted.", "A field becomes depleted if you grow too many Planters on it in a short time.", "Brown Planters grow way slower than green ones, and you don\'t want that.", "But don\'t worry, the field will naturally regenerate over a couple days.", "Until then, try placing your Planters in different fields.", "Just something to keep in mind going forward." }
        }
    };
end;