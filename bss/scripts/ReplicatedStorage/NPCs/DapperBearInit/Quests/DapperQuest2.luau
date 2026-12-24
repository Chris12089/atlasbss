-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "Liquid Motivation",
            Tasks = { {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 7200
                }, {
                    Type = "Collect Pollen",
                    Zone = "Spider Field",
                    Amount = 4000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Planter In Mushroom Field",
                    Amount = 25,
                    DisplayAsFrom = "Planters in the Mushroom Field"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Planter In Spider Field",
                    Amount = 25,
                    DisplayAsFrom = "Planters in the Spider Field"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Bitterberry",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 3000000
                }, {
                    Category = "Eggs",
                    Type = "BeequipCaseSlot",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SoftWax",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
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
            Say = { "My shop is a reflection of myself, full of stuff that\'s swayed me. Caught my eye.", "Whenever I feel stagnant, like I\'m just roaming around without direction,", "I try to seek motivation in unexpected places.", "Over the years, I\'ve found it in all kinds of things:", "Like little knick knacks from around the world, outdated Planter pots...", "Stuff other people might overlook or even toss into the trash.", "With an open mind and observant eye, the most peculiar things can inspire you.", "But when I\'m really stuck in a rut, there\'s always Motivating Nectar.", "Motivating Nectar grants bonus Blue Pollen, Convert Rate, and Bee Ability Rate.", "Bee Ability Rate makes your bees spawn their ability tokens more often.", "You can collect Motivating Nectar from Planters in the Mushroom, Spider, Stump, and Rose Fields.", "For this next quest, give Motivating Nectar a try for yourself.", "It\'ll perk you and your bees right up." }
        },
        Ongoing = {
            Say = { "Ever wake up feeling like you don\'t even want to get out of bed?", "Well, before you brew a cup of coffee, why not give Motivating Nectar a try?", "I love coffee, but Nectar is way healthier for your bees.", "Collect Motivating Nectar from Planters in the Mushroom, Spider, Stump, and Rose Fields." }
        },
        Finish = {
            Say = { "With all that Motivating Nectar, you must be feeling pretty inspired.", "What\'ll you do next? Join a book club? Paint a painting?", "Hit the gym? Heh.", "I don\'t think Motivating Nectar works that way.", "But it might just give you the push you need to complete more of my quests.", "Each one will require you collect even more Nectar.", "To do that, you need to know the nuances of Planters.", "For example, when you stand in the same field as a Planter,", "Your bees will sometimes sip Nectar from it.", "When they do, they speed up the growth of the Planter by a small amount.", "Basically, if you want a Planter to grow faster, standing near it will help.", "But for now, take this [Beequip Case Slot] as a token of my appreciation.", "It\'ll allow you to equip an additional bee with a Beequip.", "When you\'re ready, feel free to stop by again.", "I\'ve have more work for you, if you\'re willing." }
        }
    };
end;