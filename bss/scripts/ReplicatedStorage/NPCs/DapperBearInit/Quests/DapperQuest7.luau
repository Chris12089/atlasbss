-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "Keeping It Chromatic",
            Tasks = { {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 43200
                }, {
                    Type = "Collect Pollen",
                    Zone = "Strawberry Field",
                    Amount = 20000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 20000000
                }, {
                    Type = "Collect Items",
                    Item = "Blueberry",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 100
                }, {
                    Type = "Collect Items",
                    Item = "Strawberry",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 100
                }, {
                    Type = "Use Items",
                    Item = "Blueberry",
                    Amount = 500
                }, {
                    Type = "Use Items",
                    Item = "Strawberry",
                    Amount = 500
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "DBPurchases",
                    Amount = 3,
                    Description = "Purchase 3 Beequips from Dapper Bear\'s Shop."
                }, {
                    Type = "Defeat Puffshrooms",
                    Zone = "Strawberry Field",
                    Rarity = "Rare",
                    Amount = 1
                }, {
                    Type = "Defeat Puffshrooms",
                    Zone = "Bamboo Field",
                    Rarity = "Rare",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RefreshingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 15,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 15,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 3,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = {
                "At the start of spring in India they celebrate a festival called Holi.",
                "People throw around vibrantly colored powders while they celebrate and dance.",
                "When I visited, it really struck me how colorful the place was in general.",
                "Loved it. I\'m a huge proponent of keeping things colorful.",
                "I figure that by making my surroundings vibrant and chromatic",
                "Some of that vibrancy will seep into me. Maybe subconsciously.",
                "Then the things I do and create might also somehow become more vivid and varied.",
                "Different colors, different flavors, different sensations, etc.",
                "They provide the contrasts and the, hmm, juxtapositions that keep life interesting.",
                "That\'s part of why I enjoy collecting a wide array of colorful Planters.",
                "Not only do they look different, they each help collect different types of Nectar.",
                "If I get tired of one, I just cycle out to another to keeps things fresh.",
                "But I rarely ever throw a Planter out. They all have their purposes.",
                "For example...",
                "The [Tacky Planter], when grown on the Pumpkin Patch, will likely give you a [Swirled Wax].",
                "When grown on the [Bamboo Field], it\'s got a good chance to give you a [Caustic Wax].",
                "These drops are almost guaranteed to happen at least once a month. Additionally...",
                "There are certain Beequips that the [Tacky Planter] can reward that other Planters will not.",
                "So even if you\'ve upgraded to, say, the [Petal Planter]",
                "It\'s still worthwhile to use a [Tacky Planter] every now and then.",
                "Just like with the colors I decorate with, and the things I wear,",
                "I always try to keep mixing it up. Let\'s work on that with this quest."
            }
        },
        Ongoing = {
            Say = { "Making much progress?", "In case you\'ve forgotten, Refreshing Nectar can be obtained from the following fields:", "The Blue Flower Field, the Strawberry Field, and the Coconut Field." }
        },
        Finish = {
            Say = { "You have fun out there? Hmm...", "Getting Rare Puffshrooms to grow on specific fields can be a challenge, huh.", "Higher level Puffshrooms are more likely to be rare, so keep that in mind.", "Puffshrooms are more likely to level up when the spore travels to a different field.", "And when a Puffshroom spore is the first of it\'s lineage to land on a field", "It should level up even more.", "On the other hand, if it lands in the same field as the one you just popped", "The Puffshroom might reduce in level.", "Chase Puffshrooms to different fields to level them up,", "After that, juggle them around the specific field you\'re targeting.", "But you\'re already starting to get the hang of it. You\'re smart, right?", "Well, here\'s some stuff to make up for all the things I just had you use.", "Hope you enjoy! Check in with you again soon." }
        }
    };
end;