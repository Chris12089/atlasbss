-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 14, Name: init
    require(game.ReplicatedStorage.Quests.Beesmas2026Quests).InitMotherBear(p1);
    local Value = game.ReplicatedStorage.EggHunt2020Deadline.Value;
    p1:AddOverrideEvent({
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "Search For A Spotted Chick",
            Theme = "EggHunt",
            Tasks = { {
                    Type = "Use Items",
                    Item = "MoonCharm",
                    Amount = 1
                }, {
                    Type = "Have Bees",
                    Amount = 2,
                    Level = 4
                }, {
                    Type = "Capture Chicks",
                    MonsterType = "Spotted Chick",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 7500
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MoonCharm",
                    Amount = 5
                } },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "MoonCharm",
                    Amount = 1,
                    VisibleSource = "Mother Bear"
                } },

            OnComplete = function(p2) -- Line: 52, Name: OnComplete
                require(game.ServerStorage.PlayerTools).IncrementTotal(p2, "ChickQuests", 1, true);
            end,

            Expiration = Value
        },
        Start = {
            Say = { "The Chicks 🐣 are getting everywhere - even in the stores!", "These poor creatures are lost and scared. We\'ve got to get them home.", "Spotted Chicks dislike the sun, and tend to hide indoors...", "They\'re also difficult to capture due to their high levels.", "To catch them, you\'ll need to level up your bees so their attack don\'t miss!", "Feed [Treats] to your bees to increase their bond with you and raise their level.", "Test it out with this [Moon Charm] - a treat that increases bond by 250!", "Take the [Moon Charm] to your hive and drag it to the slot of a bee you\'d like to feed.", "Feed 1 [Moon Charm] to a bee, raise 2 bees to level 4, then capture a Spotted Chick 🐣!" }
        },
        Ongoing = {
            Say = { "Spotted Chicks are higher level than ordinary Chicks.", "To capture them, you\'ll need to level up your bees.", "You can do that by feeding them [Treats]! You can purchase some from the vending machine to your left.", "To feed the treat to a bee, go to your hive and drag it to a bee\'s hive slot.", "Once your bees are leveled up, look for a Spotted Chick indoors." }
        },
        Finish = {
            Say = { "That poor Spotted Chick 🐣! I hope we didn\'t scare it too much.", "Thank you so much for your help! Maybe there\'s still time to save this Egg Hunt!", "Once you\'ve helped 3 bears capture Chicks 🐣, be sure to talk to Sun Bear.", "For now, I\'ve got some special rewards for you!" }
        }
    });
    local Value2 = game.ReplicatedStorage.Xmas2019Deadline.Value;
    p1:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value2
            }
        },
        Quest = {
            Name = "Mother Bear\'s Ornament",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 5000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Leaves",
                    Amount = 10,
                    DisplayAsFrom = true
                }, {
                    Type = "Use Items",
                    Item = "Treat",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Strawberry",
                    Amount = 25
                }, {
                    Category = "Ornament",
                    Type = "Stuffed Heart"
                } },
            Expiration = Value2
        },
        Start = {
            Say = { "During the holidays, nothing brings us closer together than decorating the Beesmas Tree!", "Family traditions like that build life long memories we cherish together.", "Here on the mountain, we\'re all a family - the bears, beekeepers, and bees!", "And I\'ve got an idea for an [Ornament] that will perfectly reflect that.", "To make it, here\'s what we\'ll need to do:", "Collect 5,000 Pollen from red flowers...", "Feed 10 Treats to your bees...", "Collect 10 Tokens from Leaves!", "To do that keep an eye out on the flowers, sometimes you\'ll see Leaves popping out.", "Collect from where the Leaves are coming to find a hidden item." }
        },
        Finish = {
            Say = { "Great work! Don\'t you feel more festive already?", "Now give me just a moment to put the [Ornament] together...", "...(Snip snip snip)...", "...(Sew sew sew)...", "Oh, it\'s beautiful! A [Stuffed Heart Ornament]!", "This heart represents the eternal love within the Bee Swarm community.", "With this on the Beesmas Tree, you\'ll receive the following boosts:", "+10% Capacity", "+10% Pollen from Bees", "And x1.25 Pollen from the Strawberry Field!", "Beesmas warms my heart, but I can\'t help but feel a little down...", "Why? Oh, well Bee Bear\'s toy Cub Buddies remind me so much of my own cubs.", "They\'re enrolled in an exclusive Winter Cub Camp...", "It\'s a great opportunity for them, but it\'s certainly no fun for me!" }
        }
    });
    local Value3 = game.ReplicatedStorage.EggHuntDeadline.Value;
    p1:AddOverrideEvent({
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value3
            }
        },
        Quest = {
            Name = "Egg Hunt: Mother Bear",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Sunflower Seed",
                    Amount = 3
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blueberry",
                    Amount = 3
                }, {
                    Type = "Collect Tokens",
                    Tag = "Strawberry",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2000
                }, {
                    Category = "Eggs",
                    Type = "MarshmallowBee",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 3
                } },
            Expiration = Value3
        },
        Start = {
            Say = {
                "The Egg Hunt holds a special place in my heart.",
                "My cubs absolutely love hunting for the treats I hide for them in the flowers.",
                "Oh, and let\'s not forget all the candy I put together in their baskets!",
                "It\'s not the healthiest holiday, but it\'s ooooh so sweet.",
                "Let\'s not pass up on the fun just because my cubs are at camp!",
                "I\'ve hidden some goodies for you and your bees to find in the fields.",
                "Keep an eye out as you collect pollen - one of them just might pop out as a token for you to collect!",
                "Collect 3 Sunflower Seed Tokens, 3 Blueberry Tokens, and 3 Strawberry Tokens.",
                "Sunflower Seed Tokens can be found right here, in the Sunflower Field of course.",
                "Blueberry Tokens can be found in any flower field with mostly blue flowers.",
                "And Strawberry Tokens can be found in fields with mostly red flowers...",
                "But they\'re much more common in the Strawberry Field!",
                "If you see leaves popping up out of the flowers, you may want to check them out (wink wink).",
                "Ok, go on now! Hunt hunt hunt!"
            }
        },
        Ongoing = {
            Say = { "Psst, here\'s a few tips:", "I\'ve also hidden some treats in the beetles around here.", "Ladybugs may contain Strawberry Tokens, and Rhino Beetles may contain Blueberry Tokens!", "If that doesn\'t work, make sure you keep an eye out for leaves popping out of the flowers.", "If you collect pollen where the leaves are coming from, a token may just pop out!", "You can find Sunflower Seed Tokens in the Sunflower Field...", "Strawberry Tokens in the Mushroom Field...", "And Blueberry Tokens in the Blue Flower Field.", "Hehe, don\'t tell the others.", "Collect 3 Sunflower Seed, Strawberry and Blueberry Tokens then report back for a special treat!" }
        },
        Finish = {
            Say = { "Oh nice! You found them! Your little bees have some keen senses!", "Guess I\'ve got to be a little sneakier next year, heh.", "Well then, time for some candy!", "Here\'s a [Marshmallow Bee] - my cubs go crazy for these things.", "Remember, you need to trade in 3 of those for the Egg Hunt Egg.", "So if you eat it, you\'ll need to find another.", "Oh, and why not try some of these [Jelly Beans]!", "Activate them to scatter a variety of jelly beans around a field.", "Each one grants a unique bonus when collected!", "If you have someone else collect the beans, BOTH of you get the buffss!", "And you even get an extra buff for sharing, isn\'t that sweet?" }
        }
    });
    p1:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = { {
                Type = "Completed Quests",
                Quests = { "SunBearWait1" }
            } },
        Quest = {
            DisplayName = "⌛ Waiting With Sun Bear (2/6): And Mother Bear",
            Theme = "TheGames",
            Name = "SunBearWait2",
            Expiration = 0,
            Tasks = { {
                    Type = "Earn Badges",
                    Set = "Strawberry",
                    Amount = 3
                }, {
                    Type = "Collect Tokens",
                    Tag = "Planter In Strawberry Field",
                    Amount = 25,
                    DisplayAsFrom = "Planters in the Strawberry Field"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Moon Charm",
                    Amount = 5
                }, {
                    Type = "Collect Tokens",
                    Tag = "Strawberry",
                    Amount = 100
                }, {
                    Type = "Use Items",
                    Item = "MoonCharm",
                    Amount = 25
                }, {
                    Type = "Use Items",
                    Item = "Strawberry",
                    Amount = 500
                }, {
                    Type = "Obtain To Give",
                    NPC = "Mother Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Sprout", "Rhubarb", "Doodle S", "Waxing Crescent Moon", "Cyan Decorative Border", "Thumbs Up Hand", "Peace Sign Hand", "Standing Caterpillar", "Shrugging Heart", "Tiny House", "Yellow Hi", "Eighth Note", "Diamond Trim" },
                        Amount = { 4, 2, 3, 3, 1, 3, 3, 4, 2, 2, 5, 2, 1 }
                    }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 15,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PinkBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 10,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = { "Oh! Uh, did Sun Bear send you?", "I started to think he moved here permanently. But he\'s just waiting for Onett to add more golfing quests.", "Well alright! I\'ll help distract you. This will be fun!", "Let\'s gather up some special treats to feed to your bees.", "And gather up stickers to give to me!" }
        },
        Finish = {
            Say = { "See, distractions can be fun! Maybe a little TOO fun sometimes...", "Good job! Unfortunately, Sun Bear\'s golfing quests still aren\'t ready.", "There\'s 4 more quests to go before Sun Bear will give you that [Stranded Sun Bear Sticker].", "Why not check in with Brown Bear? He\'ll keep you company!" }
        }
    });
    p1:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = { {
                Type = "Completed Quests",
                Quests = { "SunBearWait4" }
            } },
        Quest = {
            DisplayName = "⌛ Waiting With Sun Bear (5/6): And Mother Bear, Again",
            Theme = "TheGames",
            Name = "SunBearWait5",
            Expiration = 0,
            Tasks = {
                {
                    Type = "Earn Badges",
                    Set = "Honey",
                    Amount = 4
                },
                {
                    Type = "Have Flags",
                    Flag = "OnettSaidMother",
                    Description = "Ask Onett in the 30 Bee Zone What is Taking so Long."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Gifted Bee",
                    Amount = 50000000,
                    Desc = "Collect 50,000,000 Pollen with Gifted Bees."
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Mountain Top Field",
                    Amount = 80000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Sunflower Field",
                    Amount = 40000000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Planter In Sunflower Field",
                    Amount = 50,
                    DisplayAsFrom = "Planters in the Sunflower Field"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Treat",
                    Amount = 1000
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "NumBeeMutations",
                    Amount = 5,
                    Description = "Give a Bee a Mutation 5 Times."
                },
                {
                    Type = "Collect Items",
                    Item = "Neonberry",
                    Amount = 25
                },
                {
                    Type = "Use Items",
                    Item = "Neonberry",
                    Amount = 25
                },
                {
                    Type = "Use Items",
                    Item = "CloudVial",
                    Amount = 10
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Mother Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Basic Red Hive Skin", "Basic Blue Hive Skin", "Basic Pink Hive Skin", "Basic Green Hive Skin" },
                        Amount = { 2, 2, 1, 1 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Mother Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Orange Swirled Marble", "Blue And Green Marble", "Yellow Swirled Marble", "Orange Step Array", "Flying Rad Bee", "Flying Ninja Bee", "Flying Brave Bee", "Orange Green Tri Deco", "Classic Killroy", "Atom Symbol", "Pink Chair" },
                        Amount = { 1, 1, 1, 1, 1, 1, 1, 1, 4, 3, 1 }
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 250000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 50,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MarshmallowBee",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PinkBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 1,
                    IgnoreCap = true
                } },

            OnStart = function(p3) -- Line: 363, Name: OnStart
                require(game.ServerStorage.PlayerTools).SetFlag(p3, "MotherAskOnett");
            end
        },
        Start = {
            Say = { "What? We\'re still doing this?", "OK, well, I don\'t mind keeping you company again if everyone else is busy. You\'re a friend of mine!", "But this is getting ridiculous.", "Here, I\'ll give you this quest, but I also want you to go up and talk with Onett.", "I mean, how long can Sun Bear wait?", "At this rate, my cubs will come back home before these golfing quests are done!" }
        },
        Finish = {
            Say = { "Fantastic work! And what did Onett have to say?", "...", "Mmhmm. He\'s always got an excuse!", "Oh well! Guess you\'re ready to talk to Sun Bear again.", "Just one more quest and he\'ll give you that [Stranded Sun Bear Sticker]!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Treat Tutorial",
            Tasks = { {
                    Type = "Have Bees",
                    Amount = 1,
                    Level = 2
                }, {
                    Type = "Use Items",
                    Item = "Treat",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 250
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                } },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 1
                } }
        },
        Start = {
            Say = {
                "Hello there new beekeeper!",
                "I\'m Mother Bear, pleased to meet you.",
                "My cubs are away at camp, but I still can\'t help but feel a need to nurture!",
                "I\'ve taken to caring for the bees of this mountain as if they were my own children.",
                "I\'m going to teach you all about Bee Leveling, and the bond you share with your bees.",
                "Your bees are more than just honey-making tools you know.",
                "They have emotions too!",
                "As they grow closer to you, they become better workers.",
                "As their bond with you increases, they level up.",
                "Higher level bees gather more pollen and produce more honey.",
                "They also have more energy, move faster, and can defend you from higher level monsters!",
                "You can increase your bond with a bee by gathering pollen from fields they like...",
                "From defeating bugs and monsters...",
                "And from giving them [Treats]!",
                "Here\'s a [Treat] so you can test it out.",
                "Go to your hive and drag the [Treat] from the Egg menu to the slot of the bee you\'d like to feed it to.",
                "Their bond with you will immediately increase by 10!",
                "Click on a bee\'s slot in the hive to see information about that bee.",
                "You can see how much bond you need to level it up to the next level!",
                "When you\'ve done that, come back and I\'ll have a reward for you!"
            }
        },
        Ongoing = {
            Say = { "To feed a [Treat] to a bee, first go to your hive.", "Open your Egg menu, and drag the [Treat] to the slot of the bee you\'d like to feed it to.", "When you\'ve done that, come back to me for a reward!" }
        },
        Finish = {
            Say = { "Yes! Exactly like that!", "Just look how happy that made your little bee.", "It\'s begun to warm up to you. It even advanced to level 2!", "Each level increases the stats of your bees.", "If you want more treats, you can purchase them with honey from the machine to your left.", "Keep working to increase your bond with your bees and you could become a Top Honeymaker!", "Come talk to me again when you\'re ready for another lesson on caring for bees." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Bonding With Bees",
            Tasks = { {
                    Type = "Have Bees",
                    Amount = 1,
                    Level = 3
                }, {
                    Type = "Have Bees",
                    Amount = 2,
                    Level = 2
                }, {
                    Type = "Use Items",
                    Item = "Treat",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1000
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "Different types of bees have different tastes.", "They have fields they like, and also fields they dislike.", "When gathering pollen from a field they like, they are more likely to increase their bond with you!", "You can see when a bee\'s bond increases - look for small pink numbers that pop up by your bees.", "Gathering from fields a bee likes and giving it treats will make it happier.", "Happier bees move and grow faster!", "Your next quest is to raise 1 bee to level 3...", "Raise 2 bees to level 2...", "And feed 5 [Treats] to your bees!" }
        },
        Ongoing = {
            Say = { "When bees become happier or sadder, they\'ll show it to you.", "They express their emotions with little smiley face bubbles!", "You can\'t please all your bees all the time, so don\'t worry too much if some are sad.", "They\'ll cheer up when you move around.", "Come back when you\'ve raised 1 bee to level 3...", "Raised 2 bees to level 2...", "And fed 3 [Treats] to your bees." }
        },
        Finish = {
            Say = { "Your bees are really becoming attached to you!", "They care about you so much they even fight to defend you.", "Raising the level of your bees will become more important as you move up the mountain.", "If your bees are lower level than the bugs and monsters, their attacks may miss!", "Keeping your bees appropriately leveled will allow them to defend you.", "Come talk to me again when you\'re ready for another lesson on caring for bees." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Search For A Sunflower Seed",
            Tasks = { {
                    Type = "Have Bees",
                    Amount = 3,
                    Level = 3
                }, {
                    Type = "Use Items",
                    Item = "Treat",
                    Amount = 10
                }, {
                    Type = "Use Items",
                    Item = "SunflowerSeed",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2000
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 2
                } }
        },
        Start = {
            Say = { "Some treats are more special than others.", "If you\'re lucky, you may find rare treats hidden in the fields.", "You may even receive them from a bug you defeat!", "For your next lesson, I want you to find a [Sunflower Seed] and feed it to a bee!", "You can find [Sunflower Seeds] right here in the Sunflower Field.", "They\'ll ocassionally pop out of the flowers as you collect pollen.", "They are quite rare, so it could take a while!" }
        },
        Ongoing = {
            Say = { "There\'s no telling exactly how long it can take you to find [Sunflower Seed].", "But when you do, it\'ll look like a light blue token.", "Come back when you\'ve raised 3 Bees to level 3 and fed 1 [Sunflower Seed] to a bee." }
        },
        Finish = {
            Say = { "Oh, wonderful! How long did that take?", "Each type of bee prefers a different special treat.", "Basic, Bomber, Looker, Demo, Commander, and Ninja Bee all love [Sunflower Seeds] the most.", "Feed one to them, and they\'ll gain twice as much bond!", "Come talk to me again when you\'re ready for another lesson on caring for bees." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "The Gist Of Jellies",
            Tasks = { {
                    Type = "Have Bees",
                    Amount = 3,
                    Level = 4
                }, {
                    Type = "Use Items",
                    Item = "Treat",
                    Amount = 15
                }, {
                    Type = "Use Items",
                    Item = "RoyalJelly",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5000
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 2
                } },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "There are many different types of bees you know!", "Each type has it\'s own traits, abilities and personality.", "One way to obtain bees of different types is to transform them with [Royal Jelly]!", "When you transform a bee, they retain their level and bond, but their other stats change.", "Why don\'t you give it a try? You can find [Royal Jellies] around the map.", "You can also receive them as rewards for Brown Bear\'s quests.", "But I\'ll give you one to get you started!", "Come back when you\'ve raised 3 bees to level 4,", "Fed 15 [Treats] to your bees, and used 1 [Royal Jelly]." }
        },
        Ongoing = {
            Say = { "Brown Bear lives near the Clover Field.", "Once a day, he can give you 1 quest that\'ll reward you with a [Royal Jelly]!", "Come back when you\'ve raised 2 bees to level 4...", "Fed 10 [Treats] to your bees...", "And used 1 [Royal Jelly]." }
        },
        Finish = {
            Say = { "Exciting, isn\'t it!", "You never know what your bee will transform into when you give it a [Royal Jelly].", "But keep in mind that you might not always like the result!", "Come talk to me again when you\'re ready for another lesson on raising bees." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Search For Strawberries",
            Tasks = { {
                    Type = "Have Bees",
                    Amount = 1,
                    Level = 5
                }, {
                    Type = "Have Bees",
                    Amount = 5,
                    Level = 4
                }, {
                    Type = "Use Items",
                    Item = "Treat",
                    Amount = 20
                }, {
                    Type = "Use Items",
                    Item = "Strawberry",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                } }
        },
        Start = {
            Say = { "Let\'s talk about my personal favorite treat: [Strawberries]!", "They\'re not only delicious and sweet - they\'re also healthy and raise your bond with a bee by 25.", "[Strawberries] can be found in the Strawberry Field.", "Also, if you\'re lucky, Ladybugs sometimes drop a [Strawberry] when you defeat them.", "I know many types of bees love [Strawberries] as much as I do...", "Rascal, Rad, Rage, Riley, Baby, and Shy Bee all love [Strawberries] more than any other treat!", "When you feed one to them, they gain twice as much bond, and even have a tiny chance to become Gifted!", "For this lesson, I want you to feed 20 [Treats] and 5 [Strawberries] to your bees.", "In addition, raise 1 bee to level 5 and 5 bees to level 4." }
        },
        Ongoing = {
            Say = { "You can find [Strawberries] in the Strawberry Field or from defeating Ladybugs.", "They\'re the favorite treat of Rascal, Rad, Rage, Riley, Baby, and Shy Bee!", "Come back when you\'ve fed 20 [Treats] and 5 [Strawberries] to your bees...", "And raised 1 bee to level 5 and 5 bees to level 4." }
        },
        Finish = {
            Say = { "The [Strawberries] around here are always ripe and delicious!", "In fact, this whole mountain is rich and full of life!", "I attribute that to all the wonderful bees and their caring beekeepers like you.", "Remember, try to feed your [Strawberries] to a bee who really appreciates them.", "Rascal, Rad, Rage, Riley, Baby, and Shy Bee all get twice as much bond out of [Strawberries]!", "Come talk to me again when you\'re ready for another lesson on raising bees." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Binging On Blueberries",
            Tasks = { {
                    Type = "Have Bees",
                    Amount = 3,
                    Level = 5
                }, {
                    Type = "Use Items",
                    Item = "Treat",
                    Amount = 30
                }, {
                    Type = "Use Items",
                    Item = "Blueberry",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 20000
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                } }
        },
        Start = {
            Say = { "[Blueberries] are a little harder to find, but they grow in more places.", "If you\'re lucky, you can find them in any field that has mostly blue flowers.", "Rhino Beetles may also drop [Blueberries].", "[Blueberries] are definitely worth the hassle, though.", "They\'re the favorite treat of Bumble, Cool, Bubble, Frosty, Bucko, Diamond, and Music Bee!", "For this lesson, raise 3 bees to level 5 and feed 10 [Blueberries] and 30 [Treats] to your bees." }
        },
        Ongoing = {
            Say = { "[Blueberries] can be found in the Blue Flower Field, Bamboo Field, and Pine Tree Forest.", "You can also sometimes obtain them from defeating Rhino Beetles.", "They\'re the favorite treat of Bumble, Cool, Bubble, Frosty, Bucko, Diamond, and Music Bee!", "For this lesson, raise 3 bees to level 5 and feed 10 [Blueberries] and 30 [Treats] to your bees." }
        },
        Finish = {
            Say = { "Very well done!", "You bees look so pleased, I bet they loved those juicy [Blueberries]!", "Remember, try to feed your [Blueberries] to the bees who really love them.", "Bumble, Cool, Bubble, Frosty, Bucko, Diamond, and Music Bee all get x2 bond out of [Blueberries]!", "Come talk to me again when you\'re ready for another lesson on raising bees." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Royal Jelly Jamboree",
            Tasks = { {
                    Type = "Have Bees",
                    Amount = 1,
                    Level = 6
                }, {
                    Type = "Have Bees",
                    Amount = 5,
                    Level = 5
                }, {
                    Type = "Use Items",
                    Item = "Treat",
                    Amount = 50
                }, {
                    Type = "Use Items",
                    Item = "RoyalJelly",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 20
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 4
                } }
        },
        Start = {
            Say = { "Have you heard of Gifted Bees?", "They\'re very rare, and incredibly useful!", "They look similar to ordinary bees, but they\'ve got beautiful star patterns on them!", "They also come in unique colors that make them stand out!", "They collect 50% more pollen, make honey 50% faster, and deal 50% more damage than ordinary bees.", "And most importantly, they offer Hive Bonuses that enhance the power of your entire swarm!", "For example, a gifted Cool Bee increases all blue pollen you receive by 10%.", "That\'s a big deal!", "You can receive Gifted Bees when hatching or transforming bees.", "A bee also has a small chance to become gifted if you feed it its favorite treat!", "There are even special eggs and items that guarantee a Gifted Bee.", "But we\'ll talk more about those later...", "Here\'s your next lesson:", "Feed 50 [Treats] to your bees...", "Raise 1 bee to level 6 and 5 bees to level 5...", "And use 3 [Royal Jellies]!" }
        },
        Ongoing = {
            Say = { "Are you a member of the Bee Swarm Simulator Club?", "If you are, there is a special Treat Dispenser near the Pro Bear\'s shop that\'s very helpful!", "Once and hour, it can give you [Treats] free of charge.", "The more bees you have, the more [Treats] you get!", "They may be useful for this lesson:", "Feed 50 [Treats] to your bees...", "Raise 1 bee to level 6...", "And use 3 [Royal Jellies]!" }
        },
        Finish = {
            Say = { "Your bees are absolutely enamored with you!", "I\'m convinced you\'re one of the most caring beekeepers I\'ve met yet...", "And believe me I\'ve met a lot!", "If you can complete my next 3 lessons, I\'ll give you something special!", "Here\'s a hint: it has to do with Gifted Bees." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Search For Sunflower Seeds",
            Tasks = { {
                    Type = "Have Bees",
                    Amount = 6,
                    Level = 6
                }, {
                    Type = "Use Items",
                    Item = "Treat",
                    Amount = 100
                }, {
                    Type = "Use Items",
                    Item = "SunflowerSeed",
                    Amount = 25
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 30
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 4
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "As you progress up the mountain, you\'ll need higher level bees to defend you!", "Higher level monsters are able to avoid the attacks of lower level bees.", "If you see the word \"MISS\" hover above a monsters head, that means your bees are underleveled.", "Keep this in mind before venturing beyond the 15 Bee gate!", "For your next lesson, I want you to raise 3 bees to level 6.", "This will help them defend you from the level 7 Werewolf who defends that area.", "I\'d also like you to feed 25 [Sunflower Seeds] to your bees.", "I\'ve heard Werewolves tend to drop those!" }
        },
        Ongoing = {
            Say = { "You can see how much damage your bees are dealing to enemies as red numbers over the target\'s head.", "If you see the word \"MISS\", that means your bee is lower level than the enemy!", "The higher a monster\'s level, the more likely a lower level bee\'s attack will miss.", "This means it\'s very important to keep your bees leveled up as you venture to more dangerous areas!", "For this lesson, I want you to level 6 bees to level 6 and feed 25 [Sunflower Seeds] to your bees." }
        },
        Finish = {
            Say = { "Your bees radiate pure joy - you can tell they are truly loved!", "They love you so much that they fight extra hard to defend you!", "I feel like you\'ve proven yourself to be a truly caring beekeeper.", "From now on, I\'ll give you [Royal Jellies] every time you complete one of my lessons!", "Come talk to me again when you\'re ready for the next." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Picking Out Pineapples",
            Tasks = { {
                    Type = "Have Bees",
                    Amount = 1,
                    Level = 7
                }, {
                    Type = "Have Bees",
                    Amount = 8,
                    Level = 6
                }, {
                    Type = "Have Bees",
                    Amount = 12,
                    Level = 5
                }, {
                    Type = "Use Items",
                    Item = "Treat",
                    Amount = 250
                }, {
                    Type = "Use Items",
                    Item = "Pineapple",
                    Amount = 25
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 250000
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 40
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "[Pineapple] is one of the most popular treats around!", "Brave, Hasty, Shocked, Exhausted, Honey, Fire, Lion, and Demon Bee all love it the most!", "That makes sense when you consider it\'s as sweet has honey!", "You can obtain it from the Pineapple Field, but also as a rare drop from a variety of monsters:", "Scorpions, Mantis, and Spiders have all been known to ocassionally drop [Pineapple].", "Which is odd because I don\'t think they eat it...", "Here\'s your next lesson:", "Raise 1 bee to level 7, 8 bees to level 6, and 12 bees to level 5...", "And feed 250 [Treats] and 25 [Pineapples] to your bees!" }
        },
        Ongoing = {
            Say = { "Oh, I forgot to mention!", "The Treat Dispenser by the Pro Bear\'s shop also gives 1 Pineapple every time you use it.", "That may come in handy with completing this lesson:", "Raise 1 bee to level 7, 8 bees to level 6, and 12 bees to level 5...", "And feed 250 [Treats] and 25 [Pineapples] to your bees!" }
        },
        Finish = {
            Say = { "Oh good, you\'ve finished! How did your bees like those [Pineapples]?", "They\'ve got a strong flavor so they\'re not for everyone!", "Hopefully you\'ve been feeding the special treats to the right bees.", "Brave, Hasty, Shocked, Exhausted, Honey, Fire, Lion, and Demon Bee all LOVE [Pineapple]!", "You get twice as much bond out of a treat if you feed it to a bee who loves it!", "You can tell they\'re appreciating the treat if it gives you an alert after feeding like this:", "\"☺️ Brave bee loves Pineapple ☺️\"", "It really speeds up the leveling process.", "Come talk to me again when you\'re ready for another lesson on raising bees." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Seven To Seven",
            Tasks = { {
                    Type = "Have Bees",
                    Amount = 7,
                    Level = 7
                }, {
                    Type = "Use Items",
                    Item = "Treat",
                    Amount = 500
                }, {
                    Type = "Use Items",
                    Item = "Blueberry",
                    Amount = 25
                }, {
                    Type = "Use Items",
                    Item = "Strawberry",
                    Amount = 25
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Star",
                    Amount = 1
                }, {
                    Category = "Honey",
                    Amount = 500000
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 50
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 6
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "Your bees are growing up beautifully! Your love for them really shows!", "As a reward, I\'ve got something special in store for you...", "A [Star Egg]!", "It\'s a special egg that always hatches into a Gifted Bee.", "Gifted Bees are special versions of other bees with increased stats.", "They also come in beautiful colors that really set them apart!", "The first Gifted Bee of each type increases the performance of your entire hive.", "If you can finish this quest, I\'ll gladly give you this [Star Egg].", "Feed 25 [Blueberries], 25 [Strawberries], and 500 [Treats] to your bees...", "And raise 7 bees to level 7!" }
        },
        Ongoing = {
            Say = { "Gifted Bees are the hardest working bees out there!", "They\'ve been touched with inspiration, and that inspires all other bees to work harder as well!", "We\'re truly lucky to have them on this mountain!", "Come back when you\'ve fed 25 [Blueberries], 25 [Strawberries], and 500 [Treats] to your bees...", "And raised 7 bees to level 7.", "After that I\'ll give you a [Star Egg]!" }
        },
        Finish = {
            Say = { "Oooh! I knew you could do it!", "I\'m so thrilled - now I can give you this [Star Egg].", "A [Star Egg] always hatches into a Gifted Bee you don\'t already have.", "Don\'t underestimate the power of Gifted Bees!", "They offer much more than just their unique looks.", "The first gifted bee you obtain of each type grants you a Hive Bonus.", "This is a special perk that applies to your ENTIRE swarm, and in some cases, even to you!", "For example, a Gifted Basic Bee increases ALL pollen you gain by 20%!", "That makes it one of the most useful bees in the world!", "It\'s definitely worth the hassle to obtain Gifted Bees.", "I\'m so excited to see which one this [Star Egg] hatches into!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Mother Bear\'s Midterm",
            Tasks = { {
                    Type = "Have Bees",
                    Amount = 3,
                    Level = 8
                }, {
                    Type = "Have Bees",
                    Amount = 9,
                    Level = 7
                }, {
                    Type = "Have Bees",
                    Amount = 15,
                    Level = 6
                }, {
                    Type = "Use Items",
                    Item = "Treat",
                    Amount = 1000
                }, {
                    Type = "Use Items",
                    Item = "SunflowerSeed",
                    Amount = 30
                }, {
                    Type = "Use Items",
                    Item = "Pineapple",
                    Amount = 30
                }, {
                    Type = "Use Items",
                    Item = "Strawberry",
                    Amount = 30
                }, {
                    Type = "Use Items",
                    Item = "Blueberry",
                    Amount = 30
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1000000
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 100
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 7
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 2
                } }
        },
        Start = {
            Say = { "You and your bees already share an unbreakable bond!", "But there is always room for more love.", "If you\'re willing to go the extra mile and complete these next 4 lessons...", "I\'ll reward you with a [Star Treat]!", "[Star Treats] are the most delicious treat known to beekind.", "Feed one to a bee, and it immediately becomes a Gifted Bee!", "This is incredibly useful because it lets you choose a Gifted Bee you really want.", "Here\'s the first of 4 lessons:", "Raise 3 bees to level 8, 9 bees to level 7, and 15 bees to level 6...", "Feed 30 [Sunflower Seeds], [Pineapples], [Strawberries], and [Blueberries] to your bees...", "And feed 1000 [Treats] to your bees!" }
        },
        Ongoing = {
            Say = { "[Star Treats] are one of the most valuable things in the world!", "In the Ticket Tent, they are a whopping 1000 Tickets!!!", "But there are 3 [Star Treats] that you can obtain for free, as far as I know:", "The 1st, of course, is my [Star Treat]!", "The 2nd belongs to Panda Bear. He tries to hide it, but I know he\'s got one hidden away...", "The 3rd and final [Star Treat] can be received from Onett, the developer of this game!", "I\'ve heard he\'s working on something beyond the 30 Bee Gate...", "If you want my [Star Treat], first I\'ll need you to do the following:", "Raise 3 bees to level 8, 9 bees to level 7, and 15 bees to level 6...", "Feed 30 [Sunflower Seeds], [Pineapples], [Strawberries], and [Blueberries] to your bees...", "And feed 1000 [Treats] to your bees!" }
        },
        Finish = {
            Say = { "Fantasic job!", "Oh, by the way, I forgot to mention...", "Now that you have a Gifted Bee, you should check out the Star Hall!", "It\'s a special place dedicated to Gifted Bees located above the Noob Bear\'s shop.", "The easiest way to get there is to use a Glider from the top of the mountain.", "Inside, you\'ll find a free Royal Jelly dispenser!", "Once a day, you can claim a Royal Jelly for every Gifted Bee type you have.", "If you fill your hive with Gifted Bees of many types, you\'ll get tons of jellies that way!", "3 more quests and I\'ll give you my [Star Treat]...", "Which you can use to increase the number of Royal Jellies you get in the Star Hall!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Eight To Eight",
            Tasks = { {
                    Type = "Have Bees",
                    Amount = 8,
                    Level = 8
                }, {
                    Type = "Use Items",
                    Item = "Treat",
                    Amount = 2500
                }, {
                    Type = "Use Items",
                    Item = "SunflowerSeed",
                    Amount = 100
                }, {
                    Type = "Use Items",
                    Item = "RoyalJelly",
                    Amount = 8
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500000
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 250
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 8
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 3
                } }
        },
        Start = {
            Say = { "There are different ways to obtain special treats.", "The most obvious way is to search for them in the appropriate flower fields.", "In addition, bugs and monsters have a small chance of dropping special treats when they\'re defeated.", "But one of the most reliable ways to obtain special treats is to participate in challenges.", "The Ant Challenge grants many special treats - the higher you score, the more you get!", "This will be useful for completing the remainder of my lessons.", "Raise 8 bees to level 8, feed 2500 [Treats] and 100 [Sunflower Seeds] to your bees...", "And transform your bees 8 times with [Royal Jelly]!" }
        },
        Ongoing = {
            Say = { "Special treats are one of the most reliable ways to obtain new Gifted Bee types.", "Although the chance of them converting a bee to Gifted is small...", "It can still be more reliable than simply transforming many bees with Royal Jellies.", "Always try to feed your special treats to bees that truly appreciate them!", "Here\'s your next lesson:", "Raise 8 bees to level 8, feed 2500 [Treats] and 100 [Sunflower Seeds] to your bees...", "And transform your bees 8 times with [Royal Jelly]!" }
        },
        Finish = {
            Say = { "As you\'ve seen, if you love and care for your bees, they\'ll reward you.", "As you grow closer to your bees, they\'ll be motivated to work harder and faster!", "As you transition into a Top Honeymaker, this becomes more and more important.", "Just 2 more lessons and I\'ll give you a [Star Treat]!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Sights On The Stars",
            Tasks = { {
                    Type = "Have Bees",
                    Amount = 3,
                    Level = 9
                }, {
                    Type = "Use Items",
                    Item = "Treat",
                    Amount = 5000
                }, {
                    Type = "Use Items",
                    Item = "Strawberry",
                    Amount = 200
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5000000
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 1000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 9
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 4
                } }
        },
        Start = {
            Say = { "There\'s another benefit to Gifted Bees I\'ve yet to mention!", "And this might be my favorite thing about them...", "As you collect more types of Gifted Bees, you can generate [Star Amulets]!", "[Star Amulets] are gorgeous trinkets that grant a variety of perks.", "But no matter what, they always multiply the space of your backpack!", "At 5 Gifted Bee Types, you can generate a [Bronze Star Amulet].", "At 10 Gifted Bee Types, you can generate a [Silver Star Amulet].", "At 20 Gifted Bee Types, you can generate a [Gold Star Amulet].", "And at 30 Gifted Bee Types, you can generate a [Diamond Star Amulet]!", "You can find these amulets in the Star Hall above the Noob Bear\'s shop.", "Complete just 2 more of my lessons and I\'ll give you my [Star Treat]!", "Up next, raise 3 bees to level 9 and feed 5000 [Treats] and 200 [Strawberries] to your bees." }
        },
        Ongoing = {
            Say = { "Amulets are so interesting!", "Although they may look alike, most amulets are completely unique!", "You never know which bonuses a [Star Amulet] will give you.", "For that reason, it\'s worth generating many [Star Amulets] to find the perfect one for you!", "Up next, raise 3 bees to level 9 and feed 5000 [Treats] and 200 [Strawberries] to your bees." }
        },
        Finish = {
            Say = { "That was my hardest lesson yet, but the bond between you and your bees can overcome anything!", "Have you checked out the Star Hall above the Noob Bear\'s shop yet? Isn\'t it neat?", "Ever time you generate a [Star Amulet] in there, it has randomized perks!", "The only guarantee is that collecting more Gifted Bee types tends to increase the value of the perks.", "Just 1 more quest and I\'ll give you a [Star Treat]!", "With that you\'ll be one step closer to obtaining a [Star Amulet] of your own!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "The Family Final",
            Tasks = { {
                    Type = "Have Bees",
                    Amount = 1,
                    Level = 10
                }, {
                    Type = "Have Bees",
                    Amount = 5,
                    Level = 9
                }, {
                    Type = "Have Bees",
                    Amount = 15,
                    Level = 8
                }, {
                    Type = "Use Items",
                    Item = "Treat",
                    Amount = 10000
                }, {
                    Type = "Use Items",
                    Item = "SunflowerSeed",
                    Amount = 250
                }, {
                    Type = "Use Items",
                    Item = "Pineapple",
                    Amount = 250
                }, {
                    Type = "Use Items",
                    Item = "Strawberry",
                    Amount = 250
                }, {
                    Type = "Use Items",
                    Item = "Blueberry",
                    Amount = 250
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "StarTreat",
                    Amount = 1
                }, {
                    Category = "Honey",
                    Amount = 10000000
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 2500
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 5
                } }
        },
        Start = {
            Say = { "You truly love your bees, don\'t you?", "Well, one things for sure: they really love you!", "You and your swarm have been through a lot together!", "After all that, you\'ve fostered an unbreakable bond with your entire hive.", "It might seem like your journey here is coming to a close...", "But don\'t be fooled, theres a lot more for you and your bees to do!", "Here\'s my dream: To see a hive of every Gifted Bee there is!", "All at level 10 - proof of the ultimate bond between a bee and it\'s keeper.", "I believe you\'ll be the first one to make my dream come true!", "That\'s why I want to give you my one and only [Star Treat]!", "Complete this final lesson, and you\'ll be able to use this treat to turn any bee Gifted:", "Raise 15 bees to level 8, 5 bees to level 9, and 1 bee to level 10...", "Feed 10,000 [Treats]...", "And 250 [Sunflower Seeds], [Pineapples], [Strawberries], and [Blueberries] to your bees!" }
        },
        Ongoing = {
            Say = { "You\'re nearly there!", "You and your bees have just one more quest to complete before I\'ll give you a [Star Treat]!", "Raise 15 bees to level 8, 5 bees to level 9, and 1 bee to level 10...", "Feed 10,000 [Treats]...", "And 250 [Sunflower Seeds], [Pineapples], [Strawberries], and [Blueberries] to your bees!" }
        },
        Finish = {
            Say = { "You and your bees make such a beautiful family!", "Bet you never thought, when you first came here, that you\'d fall for a bunch on bugs!", "But that\'s what makes this place so special! It\'s not just our flowers...", "The honey from this mountain is the best because of the bond the beekeepers share with their hive!", "Nobody demonstates this more than you, thats why I want you to take this...", "My [Star Treat]!", "Feed it to a bee and it will immediately become gifted.", "Use this to obtain a new Gifted type to unlock a new Hive Bonus.", "You\'ll also receive an additional Royal Jelly every day in the Star Hall!", "While my lessons are done for now, I\'ll leave you a final quest (in spirit)...", "Keep searching for Gifted Bees to earn yourself a [Star Amulet]!", "In the future, I may have more to give.", "For now, I\'ll keep sharing lessons with new beekeepers so they can grow into Top Honeymakers like you!" }
        }
    });
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "The bond you share with your bees reminds me so much of me and my cubs.", "They\'re only away at camp for a short while, but I miss them every day!", "At least I have wonderful creatures like you and your bees to keep me company.", "I hope your [Star Amulet] journey is going well!" }
        }
    });
end;