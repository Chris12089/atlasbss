-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2, Name: init
    require(game.ReplicatedStorage.Quests.Beesmas2026Quests).InitPolarBear(p1);
    p1:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = { {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "Pumpkin Pest Control",
            Theme = "EggHunt",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Goo",
                    Amount = 100000,
                    Zone = "Pumpkin Patch"
                }, {
                    Type = "Capture Chicks",
                    MonsterType = "Chick",
                    Amount = 10,
                    Zone = "Pumpkin Patch"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 500000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Pineapple",
                    Amount = 25
                } },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 15
                } },

            OnStart = function(p2) -- Line: 41, Name: OnStart
                require(game.ServerStorage.PlayerAbilitiesManager).Add(p2, "PolarBearEH2020");
            end,

            OnComplete = function(p3) -- Line: 47, Name: OnComplete
                require(game.ServerStorage.PlayerAbilitiesManager).Remove(p3, "PolarBearEH2020");
                require(game.ServerStorage.PlayerTools).IncrementTotal(p3, "ChickQuests", 1, true);
            end
        },
        Start = {
            Say = { "Ugh! These hungry Chicks 🐣 are devistating our crops.", "Without crops, I won\'t have the ingredients I need to cook with!", "Just look - they\'re pecking up our pumpkins! And they\'re too fast to catch...", "But I\'ve got a plan: let\'s lure them out and trap them with sticky goo!", "I\'ll give you some [Gumdrops]. Spread these on the Pumpkin Patch to collect goo.", "Once you collect enough goo, a Chick 🐣 should pop out of the field!", "You may want to share your [Gumdrops] with others to get the maximum effect.", "Collect 50,000 goo in the Pumpkin Patch...", "And capture 10 Chicks 🐣 from the Pumpkin Patch" }
        },
        Finish = {
            Say = { "Placeholder" }
        }
    });
    local Value = game.ReplicatedStorage.Xmas2019Deadline.Value;
    p1:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "Polar Bear\'s Ornament",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 500000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 200000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Treat",
                    Amount = 25
                }, {
                    Type = "Defeat Monsters",
                    Amount = 3,
                    MonsterType = "Vicious Bee",
                    MonsterTypes = { "Vicious Bee", "Gifted Vicious Bee" }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 500000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 2
                }, {
                    Category = "Ornament",
                    Type = "Cast Iron Skillet"
                } },
            Expiration = Value
        },
        Start = {
            Say = { "My cousin Bee Bear outdoes himself each Beesmas.", "He may be a little looney, but there\'s no denying that he\'s smart.", "I mean, he says the [Cub Buddies] are animated by the magic of Beesmas...", "But in reality Bee Bear had to build and program them himself.", "To be honest, I\'m jealous! He\'s a bear of many talents.", "He can sing, act, and even make robots!", "My talents are limited to the kitchen. At least I\'m great in there!", "Here\'s what you\'ll need to do for my [Ornament]:", "Collect 300,000 Pollen from the Pumpkin Patch...", "Collect 150,000 Pollen from the Blue Flower Field...", "Collect 25 Treat Tokens...", "And defeat 3 Vicious Bees!", "You can find Vicious Bees in the following fields:", "Clover, Spider, Cactus, Rose, Mountain Top, and Pepper.", "They usually spawn at night.", "Just keep an eye out for one of their stingers sticking out of the flowers." }
        },
        Finish = {
            Say = { "That\'s all the ingredients I need to whip up this [Ornament]!", "Ok, give me a second.", "...(Snip snip snip)...", "...(Knock knock knock)...", "All done! It\'s the [Cast Iron Skillet Ornament]!", "A well seasoned cast iron skillet has a naturally non-stick surface.", "I\'m also a fan of how it distributes and retains heat.", "It\'s a must have for any serious chef.", "With this on the Beesmas Tree, you\'ll receive the following boosts:", "+10% Capacity", "x1.1 White Pollen", "And x1.25 Pollen from the Pumpkin Patch!", "Anyways, here\'s a secret. Don\'t tell Bee Bear!", "I saw him setting up the gift boxes around the map.", "The one that requires 8 [Ornaments] contains a [Festive Bee Egg], I think.", "And the one that requires 9 [Ornaments] definitely has a [Mythic Egg] in it!", "Bee Bear\'s pretty generous this year. I wonder how he affords all that stuff?" }
        }
    });
    local Value2 = game.ReplicatedStorage.EggHuntDeadline.Value;
    p1:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value2
            },
            {
                Type = "Talked To NPC",
                NPC = "Polar Bear"
            }
        },
        Quest = {
            Name = "Egg Hunt: Polar Bear",
            Tasks = { {
                    Type = "Collect Goo",
                    Amount = 10000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sparkles",
                    Amount = 25,
                    DisplayAsFrom = "Sparkles"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 25000
                }, {
                    Category = "Eggs",
                    Type = "MarshmallowBee",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 5
                }, {
                    Category = "Buff",
                    Type = "Polar Power",
                    Amount = 5
                } },
            Expiration = Value2
        },
        Start = {
            Say = { "Just the thought of the Egg Hunt makes my stomach grumble.", "I don\'t care about hunting eggs, but I adore the related confectionaries.", "[Marshmallow Bees] are so simple - mostly just whipped up goo dusted with sparkles...", "But boy are they addicting!", "If you help me whip up a batch, I\'ll share them with you.", "Collect 10,000 Goo...", "And collect 5 tokens from Sparkles.", "To collect Goo, you\'ll need to use some [Gumdrops] while standing in a flower field.", "To collect tokens from Sparkles, keep your eye out for dark sparkly patches of flowers.", "These occur whenever a Firefly lands on a flower at night.", "And ocassionally, certain decorative objects on the map come to life and blow sparkly bubbles!", "Hurry up now, I\'m starving!" }
        },
        Finish = {
            Say = { "Finally! Ah yes, this is just what I\'ll need.", "Let me just whip it all together...", "...(whisk whisk whisk)...", "Just a light dusting of sparkles...", "...(shake shake)...", "All done! Oh yeah!", "Try a few. You\'re gonna love them.", "Oh, and how about some [Jelly Beans] as a side dish! Mmm!" }
        }
    });
    p1:AddEvent({
        Type = "Dialogue",
        Ongoing = {
            Say = { "Whoa! Haven\'t seen you before.", "I\'m Polar Bear.", "Would you mind helping me out?", "I don\'t get many visitors this high up the mountain...", "You see, I love to cook.", "But it\'s hard for me to collect ingredients...", "I can\'t go down there, it\'s just too hot!", "If you get the ingredients, I\'ll share my dishes with you and your bees.", "My food\'s so good it gives you Polar Power!", "Polar Power permanently increases the energy of your bees by 5%.", "More energy lets them work longer before they need to return to the hive to sleep.", "I\'ll even throw in some honey for dessert!", "Sounds like a win-win to me! What do you say?", "Come talk to me again whenever you\'re ready to start cooking." }
        }
    });
    p1:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = { {
                Type = "Completed Quests",
                Quests = { "SunBearWait3" }
            } },
        Quest = {
            DisplayName = "⌛ Waiting With Sun Bear (4/6): And Polar Bear",
            Theme = "TheGames",
            Name = "SunBearWait4",
            Expiration = 0,
            Tasks = {
                {
                    Type = "Earn Badges",
                    Set = "Quest",
                    Amount = 3
                },
                {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 60000000
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Puffshroom Blessing BuffStacks",
                    Amount = 100,
                    Description = "Collect 100 Stacks of Puffshroom Blessing."
                },
                {
                    Type = "Collect Items",
                    Item = "Pineapple",
                    Amount = 200
                },
                {
                    Type = "Collect Items",
                    Item = "Gumdrops",
                    Amount = 100
                },
                {
                    Type = "Collect Items",
                    Item = "JellyBeans",
                    Amount = 10
                },
                {
                    Type = "Defeat Puffshrooms",
                    Zone = "Pumpkin Patch",
                    Amount = 10
                },
                {
                    Type = "Defeat Puffshrooms",
                    Zone = "Pineapple Patch",
                    Amount = 1
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Scorpion",
                    Amount = 12
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Polar Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Small Blue Chick", "Giraffe", "White Button Mushroom", "Porcini Mushroom", "Morel Mushroom", "Wishbone", "Jack-O-Lantern", "Forward Facing Aphid", "Tough Potato", "Spore Covered Puffshroom", "Fork And Knife" },
                        Amount = { 3, 4, 2, 2, 1, 4, 1, 4, 2, 3, 2 }
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "WhiteBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Buff",
                    Type = "Polar Power"
                } }
        },
        Start = {
            Say = { "Wow.", "When Sun Bear explained the situation to me, I never thought you\'d actually get to my quest before Onett finished.", "Actually... it\'s not surprising at all.", "Here\'s my plan: lets cook up a meal so complex and elaborate...", "That it could NEVER be finished before Onett completes whatever he\'s doing!", "I\'ll put the recipe right in your Quest menu.", "Oh, and speaking of quests, you\'ll need to have 250 total completed to claim the Quest Ace badge." }
        },
        Finish = {
            Say = { "Unfortunately for Onett, that\'s all the ingredients I need!", "Ok, let me whip this up...", "...(chop)...(chop)...", "...(sizzle)...", "A dash of honey...", "...(stir)...", "All done! Enjoy!", "Well, looks like the golfing quests are still nowhere to be seen.", "And there\'s 2 more quest to go to earn the [Stranded Sun Bear Sticker].", "But I can\'t remember who you were supposed to talk to next...", "Maybe try talking to the other bears?", "Asking around will help kill more time!" }
        }
    });
    p1:AddEvent({
        Type = "Repeat Quest",
        QuestPool = "Polar Bear",
        Unready = {
            Say = { "Hmm..." }
        },
        Cooldown = {
            Say = { "How\'d you like that dish? Tasty, huh?", "That\'s all the cooking I can handle for now.", "Come back later and we\'ll try another dish." }
        },
        Start = {
            Say = { "Hey there! You hungry?", "If you collect the ingredients, I\'ll cook us up something good.", "So good it\'ll permanently increase the maximum energy of your bees by 5%!", "I\'ll even throw in some honey for dessert!", "Check the Quest menu to see our next recipe." }
        },
        Ongoing = {
            Say = { "I\'m starving! How are the ingredients coming along?", "Hurry up so we can eat.", "If I get too hungry, I just might have to eat YOU!", "Hahaa, just kidding..." }
        },
        Finish = {
            Say = { "That\'s all the ingredients I need!", "Ok, let me whip something up...", "...(chop)...(chop)...", "...(sizzle)...", "A dash of honey...", "...(stir)...", "All done! Enjoy!", "Well, I\'m always ready to eat.", "I\'ll be waiting when you\'re ready for more cooking!" }
        }
    });
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "I\'m out of quests.", "Try again after the next update." }
        }
    });
end;