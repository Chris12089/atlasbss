-- Decompiled with Potassium's decompiler.

local IsServer = require(game.ReplicatedStorage.IsServer);

local function pushQuests(u1) -- Line: 6
    -- upvalues: IsServer (copy)
    local u2 = 0;

    local function pushQuest(p3) -- Line: 12
        -- upvalues: u1 (copy), u2 (ref), IsServer (ref)
        local Quest = p3.Quest;

        if not Quest then
            u1:AddEvent(p3);

            return;
        end;

        local v4 = u2 + 1;
        u2 = v4;
        Quest.Name = "DBQuest" .. v4;

        if IsServer then
            if u2 % 2 == 0 then
                local u5 = math.floor(u2 / 2 + 0.5) + 5;
                local Rewards = Quest.Rewards;

                function Quest.Rewards(p6) -- Line: 36
                    -- upvalues: Rewards (copy), u5 (copy)
                    if not p6 then
                        return Rewards;
                    end;

                    if p6.Beequips.CaseSize < u5 then
                        return Rewards;
                    end;

                    local v7 = {
                        Rewards[1],
                        {
                            Category = "Eggs",
                            Type = "TicketPlanter",
                            Amount = 1,
                            IgnoreCap = true
                        }
                    };

                    for i = 3, #Rewards do
                        table.insert(v7, Rewards[i]);
                        local _ = i;
                    end;

                    return v7;
                end;
            end;

            local function u9(p8) -- Line: 66
                require(game.ServerStorage.PlayerTools).IncrementTotal(p8, "DBQuests", 1, true);
            end;

            if Quest.OnComplete then
                local OnComplete = Quest.OnComplete;

                local function _(p10) -- Line: 74
                    -- upvalues: u9 (copy), OnComplete (copy)
                    u9(p10);
                    OnComplete(p10);
                end;
            end;
        end;

        u1:AddEvent(p3);
    end;

    pushQuest({
        Quest = {
            DisplayName = "Dapper Quest 1",
            Tasks = { {
                    Type = "Collect Nectar",
                    Amount = 3600
                }, {
                    Type = "Collect Tokens",
                    Tag = "Planter",
                    Amount = 25,
                    DisplayAsFrom = "Planters"
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 2000000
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
            Say = { "" }
        },
        Finish = {
            Say = { "Planter growth is slow, but steady and constant.", "Kinda like me, and my shop, and you... and your Beequip Case.", "Every time you complete 2 of my quests, I\'ll expand your case with a [Beequip Case Slot].", "Each one allows you equip an additional bee with a Beequip.", "Every time you complete 5 of my quests, my shop will expand to offer more Beequips at once.", "The Beequips I have in stock constantly cycle, so you ought to check in periodically.", "The ones I have in stock now aren\'t the best quality... and they aren\'t super rare.", "But as you complete more of my quests, my inventory will improve.", "For now, take this [Ticket Planter]. I do appreciate the help." }
        }
    });
    pushQuest({
        Quest = {
            DisplayName = "Dapper Quest 2",
            Tasks = { {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 7200
                }, {
                    Type = "Collect Tokens",
                    Tag = "Bitterberry",
                    Amount = 10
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
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 1500000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Spider Field",
                    Amount = 2500000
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
            Say = { "With all that Motivating Nectar, you must be feeling pretty inspired.", "What\'ll you do next? Join a book club? Paint a painting?", "Hit the gym? Heh.", "I\'m not sure Motivating Nectar works that way.", "But it might just give you the push you need to complete some more quests.", "Each one will require you to collect more Nectar.", "To do that, you need to know the nuances of Planters.", "For example, when you stand in the same field as a Planter,", "Your bees will sometimes sip Nectar from it.", "When they do, they speed up the growth of the Planter by a small amount.", "Basically, if you want a Planter to grow faster, standing near it will help.", "But for now, take this [Beequip Case Slot] as a token of my appreciation.", "It\'ll allow you equip an additional bee with a Beequip.", "When you\'re ready, come see me again and I\'ll have more work for you." }
        }
    });
    pushQuest({
        Quest = {
            DisplayName = "Dapper Quest 3",
            Tasks = { {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 10800
                }, {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 6000000
                }, {
                    Type = "Collect Items",
                    Item = "SoftWax",
                    Amount = 5
                }, {
                    Type = "Use Items",
                    Item = "Bitterberry",
                    Amount = 25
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
            Say = { "Hey there. Have you planted one of those [Ticket Planters] yet?", "If so, did you notice how the bulb started to smoke when it finished growing?", "Well, that \"smoke\" isn\'t actually smoke. It\'s the spores of a Puffshroom.", "Puffshrooms are a type of mushroom that sometimes infect fully grown Planters.", "But they\'re not a bad thing. They\'re, hm... a good type of infection.", "When you collect pollen near a Puffshroom, the Puffshroom fills up.", "When it\'s completely full, it\'ll pop and spawn some rewards, like [Bitterberries] and Wax.", "It may also spawn more spores, which can spread to different fields.", "If you find a Puffshroom, you should try popping it.", "It\'ll take you on a short adventure.", "For this next quest, you\'ll need to pop 25 Puffshrooms.", "If you don\'t have any [Ticket Planters] left, don\'t worry", "A Puffshroom spawns automatically on a random field twice every hour." }
        },
        Ongoing = {
            Say = { "You can collect Invigorating Nectar from the following fields:", "Clover Field, Cactus Field, Mountain Top Field, and the Pepper Patch.", "And if you\'re having trouble finding Puffshrooms, they spawn twice an hour.", "15 minutes past the hour, and 45 minutes past the hour, on a random field.", "And if you\'re looking for bubbles, well, try to find someone who has Bubble Bee or Tadpole Bees.", "You don\'t have to make the bubbles yourself - you just have to pop them." }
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
    });
    pushQuest({
        Quest = {
            DisplayName = "Dapper Quest 4",
            Tasks = { {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 9000
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 9000
                }, {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 7000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 7000000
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
                    Amount = 1,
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
                "Some people say I come off as a bit pretentious. A little full of myself.",
                "In some ways, I am. Can\'t deny it.",
                "But really, I\'ve always been a bit self-conscious. Even insecure.",
                "Cultivating myself, my tastes, and my appearance is how I tackle that insecurity.",
                "So much of who we are is what we\'re perceived to be.",
                "That\'s why how we look and what we wear is so important.",
                "Have you wondered how Beequips improve the stats of your bees?",
                "Well, my theory is that most of the effect is achieved through instilling confidence.",
                "A well-dressed bee can tell they\'re looking sharp. Maybe even a little, uh, intimidating.",
                "That bit of pizzazz helps them overcome their own self-doubt.",
                "Gives them an edge over the others.",
                "For this next quest, let\'s experiment with Beequips.",
                "It\'ll help inform the direction I\'ll steer my shop in.",
                "Find some Beequips you like, equip them to your bees, and try upgrading them with [Soft Waxes].",
                "Here are some tips before you go:",
                "For a bee to equip a Beequip, the bee\'s level must be greater than or equal to the Beequip\'s level.",
                "Some Beequips also have other equip requirements, like a certain bee color or type.",
                "A Beequips \"limit\" lets you know how many Beequips of that type you can equip to your hive at once.",
                "Hope that helps. Good luck out there."
            }
        },
        Ongoing = {
            Say = { "Hey there. Just as a reminder:", "Refreshing Nectar can be obtained from Planters in the following fields:", "Blue Flower Field, Strawberry Field, and Coconut Field.", "While Satisfying Nectar can be obtained in these fields:", "Sunflower Field, Pineapple Patch, and Pumpkin Patch." }
        },
        Finish = {
            Say = { "Your bees are looking pretty fresh! See what a little accessorizing can do?", "My theory is that nobody\'s actually ugly. They\'ve just got to find a look that works for them.", "For some bees, all it takes is a [Paperclip] taped to their head.", "Fashion is strange. Always 10 steps ahead of what you think is cool.", "Anyways, here\'s a [Beequip Case Slot] so you can spruce another bee up!", "Oh, and here\'s some Planter wisdom for you:", "If you notice the plant growing in one of your Planters is turning brown...", "That means the field has been depleted.", "A field becomes depleted if you grow too many Planters on it in a short time.", "Brown Planters grow way slower than green ones, and you don\'t want that.", "But don\'t worry, the field will naturally regenerate over a couple days.", "Until then, try placing your Planters in different fields.", "Just something to keep in mind going forward." }
        }
    });
    pushQuest({
        Quest = {
            DisplayName = "Dapper Quest 5",
            Tasks = { {
                    Type = "Collect Nectar",
                    Amount = 28800
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Comforting",
                    Amount = 3600
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 3600
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 3600
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 3600
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 3600
                }, {
                    Type = "Collect Items",
                    Item = "Neonberry",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 1
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "HoneysuckleUses",
                    Amount = 25,
                    Description = "Use 25 Honeysuckles"
                }, {
                    Type = "Use Items",
                    Item = "HardWax",
                    Amount = 3
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Amount = 5
                }, {
                    Type = "Defeat Puffshrooms",
                    Level = 8,
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 25000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 2,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PinkBalloon",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = {
                "You\'re quite observant. At least you come off that way.",
                "So I take it you\'re beginning understand how this all works,",
                "I\'ll always give you a quest that involves collecting Nectar, with a few other tasks thrown in.",
                "Often times I\'ll need you to pop Puffshrooms. Sometimes you gotta collect or use various items.",
                "I\'m living, uh, vicariously through you. Seeking inspiration through your perspective.",
                "And at the same time, well, the resources you collect are helping me expand my boutique.",
                "I\'ll always reward you with either a [Beequip Case Slot] or a [Ticket Planter]",
                "In addition to some other little things I have on hand.",
                "And here\'s where it gets interesting: every 5th quest, I\'ll have an advanced challenge for you.",
                "Completing these challenges will increase the number of Beequips I sell at once in my shop.",
                "And they\'ll also reward some, hm, special bonuses. For example,",
                "If you complete this next quest, I\'ll give you a [Star Jelly].",
                "It\'s a difficult is difficult, but I can tell you\'re cut out for it.",
                "I mean, just look at you - your eyes, full of determination."
            }
        },
        Ongoing = {
            Say = { "[Honeysuckles] are somewhat hard to come by.", "I\'m certain, however, that Planters in the Sunflower, Blue Flower, and Rose fields are more likely to give them.", "I\'ve also heard that the [Blue Clay Planter] sold in the Blue HQ grows more [Honeysuckles] than other planters.", "I don\'t actually have one, though, so I don\'t know for sure." }
        },
        Finish = {
            Say = {
                "This boutique is starting to come together.",
                "It\'s blossoming into a place with a particular yet distinguished character.",
                "And that\'s thanks primarily to you and your bees.",
                "When I first opened this place, I had some doubts.",
                "Um, I mean, I\'m always second guessing myself. But this was a big move for me.",
                "I\'ve lived around the world, from Toronto to Tokyo.",
                "But I wasn\'t sure if the residents of a smaller town like this would click with my sensibilities.",
                "Having someone like you around certainly helps, though.",
                "So... yeah. I\'d like you take this [Star Jelly], in addition to some other things.",
                "From now on, I\'ll also offer 2 Beequips at a time in my shop.",
                "We seem to share a vision. Minds in sync like that - they\'re hard to come by.",
                "I\'m hoping we can keep a good thing going.",
                "If you complete 5 more quests, I\'ll even give you a [Diamond Egg].",
                "Not that I\'m trying to buy your friendship or something like that.",
                "Well, unless that\'s how you want to see it.",
                "Check in with you soon."
            }
        }
    });
    pushQuest({
        Quest = {
            DisplayName = "Dapper Quest 6",
            Tasks = { {
                    Type = "Collect Nectar",
                    NectarType = "Comforting",
                    Amount = 28800
                }, {
                    Type = "Collect Tokens",
                    Tag = "Candy Planter",
                    Amount = 25,
                    DisplayAsFrom = "Candy Planters"
                }, {
                    Type = "Collect Goo",
                    Amount = 10000000
                }, {
                    Type = "Collect Items",
                    Item = "Gumdrops",
                    Amount = 100
                }, {
                    Type = "Collect Items",
                    Item = "Gumdrops",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 25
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
                    Amount = 25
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
                    Type = "Pineapple",
                    Amount = 100,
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
                "Running a shop is a lot of work. By the end of the day I\'m pretty pooped.",
                "And when you\'re worn out, it\'s tempting to crawl to the comforts of bad habits.",
                "Just laying around, snacking on candy, watching Youtube and TikTok for hours on end...",
                "Boy, it\'s hard to resist, isn\'t it?",
                "But you probably won\'t cultivate a unique perspective from such passive behavior.",
                "At least, not if that\'s all you do. Or if you do it, hm, uncritically.",
                "Basically you don\'t forge new things when you\'re too comfortable.",
                "So when I\'m stressed out, I try not to give in. I just use a little Comforting Nectar.",
                "Comforting Nectar increases your Convert Rate when you\'re back at the hive.",
                "It\'ll help you empty your backpack or hive balloon faster, but not while in a field.",
                "It doesn\'t affect abilities that scale with regular Convert Rate like Honey Marks or Coin Scatter.",
                "Next time you\'re feeling stressed, try working on this quest.",
                "While you\'re farming, maybe listen to some new music.",
                "Maybe play with friends. Consider the most optimal ways to complete the tasks.",
                "That type of active gameplay has to be better than mindlessly scrolling through social media.",
                "Not like I\'m a psychologist or anything. I\'m just thinking out loud."
            }
        },
        Ongoing = {
            Say = { "" }
        },
        Finish = {
            Say = { "At first, the rewards you get from Planters seem random.", "Once you\'ve gotten more familiar with them, however, there\'s some rhyme to their reason.", "Different Planters are more likely to grant different items", "And the types of items they grant are influenced by the fields you place them on.", "Some Planters, when grown on specific fields, grant better rewards.", "By playing around with different combinations, you can grow some good stuff.", "For now, here\'s another [Beequip Case Slot]!", "Use it to equip another bee with a Beequip, then check back in with me." }
        }
    });
    pushQuest({
        Quest = {
            DisplayName = "Dapper Quest 7",
            Tasks = {
                {
                    Type = "Collect Nectar",
                    NectarType = "Comforting",
                    Amount = 21600
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 21600
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Strawberry Field",
                    Amount = 20000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 20000000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Paper Planter",
                    Amount = 10,
                    DisplayAsFrom = "Paper Planters"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Plastic Planter",
                    Amount = 10,
                    DisplayAsFrom = "Plastic Planters"
                },
                {
                    Type = "Collect Items",
                    Item = "Blueberry",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 100
                },
                {
                    Type = "Collect Items",
                    Item = "Strawberry",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 100
                },
                {
                    Type = "Use Items",
                    Item = "Blueberry",
                    Amount = 500
                },
                {
                    Type = "Use Items",
                    Item = "Strawberry",
                    Amount = 500
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "DBPurchases",
                    Amount = 3,
                    Description = "Purchase 3 Beequips from Dapper Bear\'s Shop."
                },
                {
                    Type = "Defeat Puffshrooms",
                    Zone = "Strawberry Field",
                    Rarity = "Rare",
                    Amount = 1
                },
                {
                    Type = "Defeat Puffshrooms",
                    Zone = "Bamboo Field",
                    Rarity = "Rare",
                    Amount = 1
                }
            },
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
                    Type = "JellyBeans",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 15,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RedExtract",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlueExtract",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 5,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = {
                "At the start of spring in India they celebrate a festival called Holi.",
                "People throw around vibrantly colored powders while they celebrate and dance.",
                "When I visited India, it really struck me how colorful it was in general.",
                "I loved it. I\'m a huge proponent of keeping things colorful.",
                "I figure that by making my surrounding vibrant and chromatic",
                "Some of that vibrancy will seep into me. Maybe subconsciously.",
                "Then the things I do and create might also somehow become more vivid and varied.",
                "Different colors, different flavors, different sensations, etc.",
                "They provide the contrasts and the, uh, juxtapositions that keep life interesting.",
                "That\'s part of why I enjoy collecting a wide array of colorful Planters.",
                "Not only do they look different, they each help collect different types of Nectars.",
                "If I get tired of one, I just cycle out to another to keeps things fresh.",
                "But I rarely ever throw a Planter out. They all have their purposes.",
                "For example...",
                "The [Tacky Planter], when grown on the Pumpkin Patch, will give you a [Swirled Wax].",
                "When grown on the [Bamboo Field], it\'ll give you a [Caustic Wax].",
                "These drops are almost guaranteed to happen at least once a month. Additionally...",
                "There are certain Beequips that the [Tacky Planter] can reward that other Planters will not.",
                "So even if you\'ve upgraded to, say, the [Petal Planter]...",
                "It\'s still worthwhile to use a [Tacky Planter] every now and then.",
                "Just like with the colors I decorate with, and the things I wear,",
                "I always try to keep mixing things up. Let\'s work on that with this quest."
            }
        },
        Ongoing = {
            Say = { "" }
        },
        Finish = {
            Say = { "You have fun out there? Hmm...", "Getting Rare Puffshrooms to grow on specific fields can be a challenge, huh.", "Higher level Puffshrooms are more likely to be rare, so keep that in mind.", "Puffshrooms are more likely to level up when the spore travels to a different field.", "On the other hand, if it lands in the same field from the one you just popped", "The Puffshroom might lower in level.", "And when a Puffshroom spore is the first of it\'s line to land on a new field", "It should level up even more.", "Chase Puffshrooms to many different fields to level them up,", "After that, juggle them around the specific field you\'re targeting.", "But you\'re already starting to get the hang of it. You\'re smart.", "Well, here\'s some stuff to make up for all the things I just had you use.", "Hope you like it! Check in with you again soon." }
        }
    });
    pushQuest({
        Quest = {
            DisplayName = "Dapper Quest 8",
            Tasks = { {
                    Type = "Collect Nectar",
                    Amount = 57600
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 28800
                }, {
                    Type = "Collect Tokens",
                    Tag = "Planter In Stump Field",
                    Amount = 25,
                    DisplayAsFrom = "Planters in the Stump Field"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Planter In Rose Field",
                    Amount = 25,
                    DisplayAsFrom = "Planters in the Rose Field"
                }, {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 60000000
                }, {
                    Type = "Collect Items",
                    Item = "MoonCharm",
                    Amount = 100
                }, {
                    Type = "Collect Items",
                    Item = "Neonberry",
                    Amount = 25
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ticket",
                    Amount = 50
                }, {
                    Type = "Use Items",
                    Item = "FieldDice",
                    Amount = 10
                }, {
                    Type = "Spawn Flames",
                    Amount = 500
                }, {
                    Type = "Defeat Puffshrooms",
                    Amount = 500
                }, {
                    Type = "Defeat Puffshrooms",
                    Level = 9,
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 75000000
                }, {
                    Category = "Eggs",
                    Type = "BeequipCaseSlot",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Strawberry",
                    Amount = 100,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Honeysuckle",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 15,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = { "How do we broaden our minds? Is it just about learning new stuff?", "Hm, can you really expand your mind through obtaining knowledge alone?", "I think you\'ve got to experience new stuff - feel new feelings.", "To step out of your own shoes and into some shoes you never thought you\'d ever wear.", "But how do you do that, huh? Where do you even start?", "Throw a dart at a map and just go where it lands?", "Drop out of school? Quit your job? How far do you have to go?", "Questions like this have kept me wandering and searching", "Searching for what? I dunno...", "I just want to break free. I want to carve my own path.", "I want to do something truly new. Something great and grand.", "Hopefully setting up this shop is a just step in that journey." }
        },
        Ongoing = {
            Say = { "Here\'s a tip for farming [Neonberries]:", "Plant the [Pesticide Planter] on the and Stump Field, Mountain Top Field, and Coconut Field in that order.", "In general, the [Pesticide Planter] on those fields produces more [Neonberries].", "But once a week, if you collect it at full growth and in that specific order...", "It should yield at least 25 [Neonberries]." }
        },
        Finish = {
            Say = {}
        }
    });
    pushQuest({
        Quest = {
            DisplayName = "Dapper Quest 9",
            Tasks = { {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 36000
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 36000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Amount = 30000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pine Tree Forest",
                    Amount = 30000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 30000000
                }, {
                    Type = "Collect Items",
                    Item = "SoftWax",
                    Amount = 20
                }, {
                    Type = "Collect Items",
                    Item = "Whirligig",
                    Amount = 10
                }, {
                    Type = "Use Items",
                    Item = "SmoothDice",
                    Amount = 5
                }, {
                    Type = "Defeat Monsters",
                    Amount = 10,
                    MonsterType = "Vicious Bee",
                    MonsterTypes = { "Vicious Bee", "Gifted Vicious Bee" }
                }, {
                    Type = "Defeat Puffshrooms",
                    Zone = "Cactus Field",
                    Rarity = "Rare",
                    Amount = 6
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 120000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 1000,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Whirligig",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = { "" }
        },
        Ongoing = {
            Say = { "" }
        },
        Finish = {
            Say = {}
        }
    });
    pushQuest({
        Quest = {
            DisplayName = "Dapper Quest 10",
            Tasks = {
                {
                    Type = "Collect Nectar",
                    Amount = 129600
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Comforting",
                    Amount = 21600
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 21600
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 21600
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 21600
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 21600
                },
                {
                    Type = "Collect Items",
                    Item = "RedExtract",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 3
                },
                {
                    Type = "Collect Items",
                    Item = "BlueExtract",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 3
                },
                {
                    Type = "Collect Items",
                    Item = "Oil",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 3
                },
                {
                    Type = "Collect Items",
                    Item = "Enzymes",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 3
                },
                {
                    Type = "Use Items",
                    Item = "Bitterberry",
                    Amount = 250
                },
                {
                    Type = "Use Items",
                    Item = "HardWax",
                    Amount = 5
                },
                {
                    Type = "Defeat Puffshrooms",
                    Level = 10,
                    Amount = 25
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Epic",
                    Amount = 1
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 200000000
                }, {
                    Category = "Eggs",
                    Type = "BeequipCaseSlot",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Diamond",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SmoothWax",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "LoadedDice",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = { "" }
        },
        Ongoing = {
            Say = { "" }
        },
        Finish = {
            Say = { "" }
        }
    });
end;

return function(p11) -- Line: 1458, Name: init
    -- upvalues: pushQuests (copy)
    p11.DisplayName = "Dapper Bear";
    require(game.ReplicatedStorage.Quests.Beesmas2025Quests).InitDapperBear(p11);
    p11:AddOverrideEvent({
        Type = "Dialogue",
        StartReqs = { {
                Type = "Have Flags",
                Negate = true,
                Flags = { "MetDapper" }
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "MetDapper" }
            } },
        Start = {
            ActionTag = "MeetDapper",

            Say = function() -- Line: 1480, Name: Say
                local v12 = require(game.ReplicatedStorage.ClientStatCache):Get();

                if not v12 then
                    return "nil";
                end;

                local u13 = {};

                local function pushTxt(p14) -- Line: 1487
                    -- upvalues: u13 (copy)
                    if type(p14) == "string" then
                        table.insert(u13, p14);

                        return;
                    end;

                    for _, v in ipairs(p14) do
                        table.insert(u13, v);
                    end;
                end;

                local v15 = { "Hi, I like your hat, and your boots too.", "I guess you could call me snooty, but that\'s the only reason you got in.", "Appearances are everything, and our attire is more than skin deep.", "I take pride in how I present myself and my shop, in my own way.", "So much pride that you could call me Dapper Bear.", "I\'ve set up shop here in hopes of meeting creative bears, beekeepers, and bees", "Who aren\'t afraid to be a little bold, in a subtle sort of way...", "Tending towards an aesthetic sense to unlock our, hm, unique potentials.", "The mission is a little vague, but it should come together in time." };

                if type(v15) == "string" then
                    table.insert(u13, v15);
                else
                    for _, v in ipairs(v15) do
                        table.insert(u13, v);
                    end;
                end;

                if v12.Beequips and v12.Beequips.CaseSize > 0 then
                    local v16 = { "I see you\'ve already got a [Beequip Case]. Aren\'t you lucky!", "Well then you\'ll definitely be ready for my quests.", "I believe that every bee no matter how small or unassuming has the potential to stand out with the right Beequip.", "But I\'ll explain more later." };

                    if type(v16) == "string" then
                        table.insert(u13, v16);
                    else
                        for _, v in ipairs(v16) do
                            table.insert(u13, v);
                        end;
                    end;
                else
                    local v17 = { "For now, take this:", "A [Beequip Case]. With this, you can equip Beequips to your bees.", "Beequips are accessories your bees can wear to improve their stats, and even teach them new abilities.", "Every bee no matter how small or unassuming has the potential to stand out with the right Beequip.", "But I\'ll teach you all about that later." };

                    if type(v17) == "string" then
                        table.insert(u13, v17);
                    else
                        for _, v in ipairs(v17) do
                            table.insert(u13, v);
                        end;
                    end;
                end;

                local v18 = {
                    "For now, I need to finish setting things up.",
                    "Feel free to take a look at my Planters, I\'ll teach you more about those later as well.",
                    "Just know that the gist is, they\'re as helpful as they are neat looking.",
                    "Sort of like me, and I\'m guessing sort of like you.",
                    "Place Planters on flower fields and they\'ll automatically grow over playtime.",
                    "If you leave the game, the Planter will pause growing, but it will stay on the field and still be there when you return.",
                    "As Planters grow, they store Pollen, prizes like Treats and crafting materials like Waxes,",
                    "And of course, Nectar. Nectar is a special substance that grants temporary boosts to the honeymaking of your hive.",
                    "By standing on a field with a Planter, your bees can visit it to sip Nectar.",
                    "When they do, they gather a little bit of Nectar and help speed up the growth of the Planter.",
                    "Placing Planters on different fields is essential to gathering materials and Nectar.",
                    "But I\'ll have many quests to help explain it more in depth.",
                    "For now, I\'ll also give you some [Ticket Planters] for you to test this out.",
                    "Some Planters, like those [Ticket Planters] can only be harvested once",
                    "But all the Planters for sale in my shop can be reused endlessly.",
                    "Now if you\'ll excuse me, I\'ve got to keep prepping.",
                    "Check in with you soon."
                };

                if type(v18) == "string" then
                    table.insert(u13, v18);

                    return u13;
                end;

                for _, v in ipairs(v18) do
                    table.insert(u13, v);
                end;

                return u13;
            end,

            Requirements = { {
                    Type = "Have Flags",
                    Negate = true,
                    Flags = { "MetDapper" }
                } },

            Action = function(p19) -- Line: 1568, Name: Action
                local PlayerTools = require(game.ServerStorage.PlayerTools);
                local Stats = PlayerTools.GetStats(p19);

                if not Stats then
                    return;
                end;

                local StatTools = require(game.ReplicatedStorage.StatTools);

                if StatTools.HasFlag(Stats, "MetDapper") then
                    return;
                end;

                StatTools.SetFlag(Stats, "MetDapper");
                local v20 = {};

                if not Stats.Beequips or Stats.Beequips.CaseSize <= 0 then
                    table.insert(v20, {
                        Category = "Eggs",
                        Type = "BeequipCase",
                        Amount = 1
                    });
                end;

                table.insert(v20, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 3,
                    IgnoreCap = true
                });
                PlayerTools.GiveItems(p19, v20);
            end
        }
    });
    pushQuests(p11);
    p11:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "I\'m still setting up shop, but I\'ll have a lot more I want to talk with you about soon.", "For now, getting yourself aquainted with Beequips and Planters ought to be helpful.", "Here are a few pointers that ought to get you started:", "• Each Planter type is likely to give you a special reward the first time you harvest it, every once in a while", "• If you use [Glitter] on a field with a Planter, the Planter will grow 25% faster until you harvest it", "This lasts even after the field boost wears off.", "• Different types of Planters may give different rewards based on the Field you place them on.", "Feel free to browse my selection of Planters.", "I\'ll check in with you soon." }
        }
    });
end;