-- Decompiled with Potassium's decompiler.

local function taskHelpBears(p1) -- Line: 3
    return {
        Type = "Have Items",
        Item = "Xmas2021Tracker",
        Amount = p1,
        DescriptionOverride = "Help " .. p1 .. " Characters Prepare for Beesmas.\n"
    };
end;

local function taskOpenGifts(p2) -- Line: 13
    local v3 = "Gift Box";

    if p2 ~= 1 then
        v3 = v3 .. "es";
    end;

    return {
        Type = "Have Items",
        Item = "Xmas2021GiftBox",
        Amount = p2,
        DescriptionOverride = "Open " .. p2 .. " " .. v3 .. " around the map."
    };
end;

local function taskPurchaseBundles(p4) -- Line: 32
    return {
        Type = "Purchase Bee Bear\'s Catalog Items",
        Amount = p4
    };
end;

return function(u5) -- Line: 45, Name: init
    local Value = game.ReplicatedStorage.Xmas2021Deadline.Value;
    u5.DisplayName = "Bee Bear";
    u5.Expiration = Value;
    local u6 = 0;

    local function pushEvent(p7) -- Line: 57
        -- upvalues: u6 (ref), Value (copy), u5 (copy)
        if p7.Quest then
            u6 = u6 + 1;
            p7.Quest.Name = "BeeBear21_" .. u6;
            p7.Quest.Expiration = Value;
            p7.Quest.Theme = "Xmas";
        end;

        u5:AddEvent(p7);
    end;

    local v8 = {
        Quest = {
            DisplayName = "Bringing On Beesmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 1000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 500
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 500
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 3000
                }, {
                    Category = "Eggs",
                    Type = "PaperPlanter",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Whirligig",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = {
                "Ho ho ho ho! Well wouldn\'t you know!",
                "It\'s me, Bee Bear! The magical gift-giving Honeyday bear.",
                "Here to celebrate the most wonderful time of the year...",
                "Beesmas! A joyous season of snow, gifts, and most of all: bees.",
                "I\'ve brought along my Festive Bee, my Reindeer Puppy Bee...",
                "And of course, my Cub Buddies! Ho ho!",
                "Say, will you help us jolly up this map? Let\'s make it merry!",
                "If you complete 5 quests, I\'ll give you a [Star Jelly]...",
                "If you complete 10 quests, I\'ll give you some goodies including a [Festive Planter] and 3 [Super Smoothies]...",
                "And if you help me complete 15 quests, I\'ll give you a [Cub Buddy] of your own!",
                "(Or a Star Treat if you\'ve already got one, 1 cub helper per person, ho ho)",
                "And that\'s not all, oh no, ho ho! I have even more gifts for you hidden around the map.",
                "If you help the other bears around the map decorate for Beesmas, you can open!",
                "What do you say? Are you ready to get festive?",
                "Your bees look ready! Let\'s not make them wait any longer!",
                "Collect 1000 Red pollen and 500 pollen from the Mushroom Field and Clover Field"
            }
        },
        Ongoing = {
            Say = { "Without the bees, the world would be a drab and scroogie place.", "That\'s why we honor them each Beesmas. They deserve it!", "Help me celebrate our most loyal of friends, the bees. First:", "Collect 1000 Red pollen and 500 pollen from the Mushroom Field and Clover Field" }
        },
        Finish = {
            Say = { "Ooohoo! That\'s what I\'m talking about!", "You and your bees make a fantastic additions to my team of Honeyday helpers.", "We\'ve got much more to do, but here\'s some rewards...", "Including 3 [Paper Planters]!", "Set a Planter in a flower field, and it will automatically grow over time (while you\'re in game).", "Your bees will sip Nectar from it, which grants you special boosts!", "Every time they sip from the Planter, it speeds up the growth.", "Once the Planter is fully grown, it\'s ready to harvest!", "When harvested, Planters grant you Pollen, Nectar, and random rewards!", "The rewards change based on the field you plant it in. How exciting!", "Oh ho ho, please do try one out! Then talk to me again when you\'re ready for your next quest.", "Just 4 more for a [Star Jelly], and 14 more for a [Cub Buddy] (Or [Star Treat], if you already have one)!" }
        }
    };

    if v8.Quest then
        u6 = u6 + 1;
        v8.Quest.Name = "BeeBear21_" .. u6;
        v8.Quest.Expiration = Value;
        v8.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v8);
    local v9 = {
        Quest = {
            DisplayName = "Let It Snow",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 5000
                }, {
                    Type = "Collect Goo",
                    Amount = 100
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 10
                }, {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 1
                }, {
                    Type = "Collect Nectar",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 12000
                }, {
                    Category = "Eggs",
                    Type = "PinkBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MoonCharm",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Ho ho ho! Just check out all that snow!", "Falling [Snowflakes] are one of the purest simple joys of Beesmas!", "Pristing fields of snow hide all the nasty things nobody wants to see anyway.", "And if you use a [Snowflake], it grants a short but special boost to all players in the server!", "Spreading free gifts to everyone? Sounds like something jolly ol Bee Bear would do, ho ho!", "Don\'t you want to be like Bee Bear? Then catch that snow!", "And don\'t forget to try your [Paper Planters].", "Place one in a field, and let it grow.", "Stand nearby and your bees will collect some Nectar from it, which boosts your Honeymaking for a little while.", "Why don\'t you give it a try?" }
        },
        Ongoing = {
            Say = { "Place a [Paper Planter] in a flower field, and soon enough you\'ll get rewards!", "Standing near a Planter will let your bees gather Nectar from it.", "While you wait for that, why not catch some [Snowflakes]? They\'re falling all around on the fields.", "These simple tasks unlock worlds of joy!", "Go on now, try them. Then report back for more Beesmas business!" }
        },
        Finish = {
            Say = {
                "🎵 Oh the weather outside is frightful... 🎵",
                "🎵 Our Planters don\'t seem to mind though 🎵",
                "🎵 So even though it\'s so cold 🎵",
                "🎵 Let em grow, let em grow, let em grow! 🎵",
                "Great work little one! You and your bees make collecting [Snowflakes] look like a breeze!",
                "Here are some jolly rewards, including a [Pink Balloon]!",
                "Collecting pollen under a [Pink Balloon] fills it up.",
                "After a while, it floats back to your hive!",
                "Converting the pollen from the [Pink Balloon] at your hive grants you special boosts!",
                "How bubbly, how bouyant, how brilliantly Beesmas is that?",
                "And I have something even better for you:",
                "A [Present]! Exchange this with one of the other questgiving characters around the map.",
                "They\'ll give you a special [Ornament] that you can place on the Beesmas tree!",
                "Every [Ornament] on the Beesmas Tree boosts your honeymaking powers throughout all of Beesmas!",
                "Go on, pick your favorite bear and give them that [Present], then report back.",
                "Complete 3 more quests and I\'ll give you a [Star Jelly].",
                "And complete 13 more quests for your [Cub Buddy] (or [Star Treat] if you already have one)!"
            }
        }
    };

    if v9.Quest then
        u6 = u6 + 1;
        v9.Quest.Name = "BeeBear21_" .. u6;
        v9.Quest.Expiration = Value;
        v9.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v9);
    local v10 = {
        Quest = {
            DisplayName = "Happy Honeydays",
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 15000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 50
                }, {
                    Type = "Use Toy",
                    Toy = "Honey Wreath",
                    Amount = 2,
                    DescriptionOverride = "Admire Black Bear\'s Honey Wreath 2 times."
                }, {
                    Type = "Give Presents",
                    Amount = 1
                }, {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 2
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 40000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Honeysuckle",
                    Amount = 15,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = {
                "At my workshop, I\'ve got a whole hive of merry little Festive Bees!",
                "They work all year long to make this Honeyday magic a reality.",
                "Most of them stay home while I travel the world, but the one to my right insist on joining me.",
                "She loves coming to the mountain of Bee Swarm Simulator because she ADORES honey!",
                "Ho ho, can you believe it? A bee that loves honey??",
                "You know who else loves honey? Black Bear!",
                "Why not help Black Bear decorate for Beesmas. He\'s been a good bear all year!",
                "And while your at it, why not browse a bit within...",
                "⭐ Bee Bear\'s So Wonderful Great Deals of Winter Catalogue!!! ⭐",
                "That\'s right: Bee Bear has some special offers for you.",
                "Click on the [Gingerbread Bear] icon on the right of your screen to open my exclusive, limited time shop!",
                "Spend your [Snowflakes] and your [Gingerbread Bears] for special rewards.",
                "All proceeds go to me, Bee Bear, one of the most important and magical mascots of Beesmas!",
                "Your generous funding is what makes all this possible! Ho ho ho!"
            }
        },
        Ongoing = {
            Say = { "Helping the quest-giving characters prepare for Beesmas unlocks special decorations around the map.", "Each one provides you a useful power, so they\'re definitely worth it!", "Delivering [Presents] and helping bears decorate - those are the traditions of Beesmas.", "But neither is as important as the main tradition of buying things from my catalogue.", "Click on the [Gingerbread Bear] countdown icon on the right of your screen to learn more!" }
        },
        Finish = {
            Say = { "🎵 Oh Beesmas tree, oh Beesmas tree... 🎵", "🎵 So tall never bending 🎵", "🎵 Oh Beesmas tree, oh Beesmas tree... 🎵", "🎵 You grant us boosts unending! 🎵", "Ho ho ho! You\'ve adorned the tree with your first [Ornament]!", "Can you feel its power? Your bees can! They\'re buzzing mad with power!", "But that\'s just the start of it. Imagine how powerful you\'ll be with a full tree of [Ornaments]?", "Unlimited power, ho ho! No one will be able to stop your honeymaking!", "Complete 2 more quests and I\'ll give you a [Star Jelly].", "And complete 12 more quests for your [Cub Buddy] (or [Star Treat] if you already have one)!" }
        }
    };

    if v10.Quest then
        u6 = u6 + 1;
        v10.Quest.Name = "BeeBear21_" .. u6;
        v10.Quest.Expiration = Value;
        v10.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v10);
    local v11 = {
        Quest = {
            DisplayName = "The Wonders Of Unwrapping",
            Tasks = {
                {
                    Type = "Collect Tokens",
                    Tag = "Bomb",
                    Amount = 50
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 4
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 4
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 2
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Stocking",
                    Amount = 6,
                    DisplayAsFrom = "Brown Bear\'s Stockings"
                },
                {
                    Type = "Have Items",
                    Amount = 2,
                    Item = "Xmas2021GiftBox",
                    DescriptionOverride = "Open " .. 2 .. " Gift Boxes around the map."
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RedBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = { "Cub Buddies love standing on gift boxes because they\'re very short, and it makes them feel less short.", "Puppy Bee loves gift boxes because they might contain a [Treat] or two!", "All bees love gift boxes because they contain so many marvelous trinkets for speeding up your honeymaking.", "I love gift boxes because they incentivize you to help the bears decorate for Beesmas.", "And YOU love gift boxes, because you just like to unwrap things! Isn\'t that right, ho ho ho?", "Busting things open just to see what they\'ve got inside. That\'s the meaning of Beesmas.", "So why don\'t you go unwrap some gifts? And while your at it, unwrap some bad bugs around the map!", "When you think about it, beetles and Spiders are also kind of gift boxes.", "You pop them open and get random rewards! How jolly!" }
        },
        Ongoing = {
            Say = { "To open [Gift Boxes], you must first help other characters decorate for Beesmas.", "Not all gifts are free! Ho ho ho ho, no no. You\'ve got to work for them!" }
        },
        Finish = {
            Say = { "Marvelous! You unwrapped those boxes, beat up those naughty bugs, and got some rewards!", "What did you get? Was it something festive? Something jolly?", "Oooh ho ho ho! I bet it was both! It is Beesmas, after all.", "But theres far more gifts left to open, and so much more work to be done!", "Take this [Present] and let someone else unwrap it, then talk to me again.", "Complete just 1 more quest and I\'ll give you a [Star Jelly]!", "And complete 11 more quests for your [Cub Buddy] (or [Star Treat] if you already have one)!" }
        }
    };

    if v11.Quest then
        u6 = u6 + 1;
        v11.Quest.Name = "BeeBear21_" .. u6;
        v11.Quest.Expiration = Value;
        v11.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v11);
    local v12 = {
        Quest = {
            DisplayName = "Snowbear Showdown",
            Tasks = { {
                    Type = "Collect Nectar",
                    Amount = 3600
                }, {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 100000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 100
                }, {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 4
                }, {
                    Type = "Defeat Snowbear",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 250000
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 2,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1
                } }
        },
        Start = {
            Say = {
                "The magic of Beesmas manifests itself from the bond between beekeepers and their bees.",
                "It\'s a pure and merry magic. Somewhat like love! Somewhat like friendship.",
                "But sometimes, it goes wrong.",
                "Ho ho ho ho ho",
                "In his foolish hubris, by creating a living Snowbear,",
                "Panda Bear has unleashed an EVIL Beesmas magic on this mountain!",
                "The cold hearted Snowbear now terrorizes the Spider Field,",
                "Interupting innocent beekeepers who are just trying to farm.",
                "Hurling snowballs at them, stun-locking them in a devilish display of poorly considered game design!",
                "Won\'t you help restore balance to the magic of Beesmas, and bring this bad bear down a notch?",
                "Beat down that Snowbear so that we may continue spreading joy and not fear!",
                "But it won\'t be easy! If you\'re having difficulty, ask others for help.",
                "Anyone can help you defeat your Snowbear! Even those cool people with Gummy Masks and Demon Masks.",
                "Why not try asking them for help? They\'ll surely cherish the opportunity to help a random stranger.",
                "Gather up some strong looking Beekeepers and defeat a level 5 Snowbear!",
                "And while you\'re at it, collect some Nectar from Planters!",
                "Invigorating Nectar gathered from the Clover, Cactus, or Mountain Top Field boosts your bee\'s attack!",
                "Complete these daunting tasks, and I\'ll give you a [Star Jelly], and more!"
            }
        },
        Ongoing = {
            Say = { "Collecting Nectar is as easy as placing a Planter in a flower field, and waiting!", "Standing near a Planter allows your bees to sip from it, granting a few seconds of Nectar at a time.", "When you harvest the Planter after its done growing, you get a whole bunch of Nectar!", "There are 5 different types of Nectar, which each grant different bonuses.", "Discovering which fields give which Nectars is a joy! Ho ho ho!", "But not as joyful as begging others to defeat your Snowbear for you.", "Nothing is more merry than a free lunch." }
        },
        Finish = {
            Say = { "🎵 Frosty the Snowbear 🎵", "🎵 Is a very naughty soul 🎵", "🎵 With a black top hat and a snowball attack 🎵", "🎵 He is just downright awful! 🎵", "Ho ho ho! Bet you showed him!", "And now I\'ll show you something:", "A [Star Jelly]! AND 2 [Ticket Planters]!", "[Star Jellies] transform a bee into a random Gifted bee, which grants your entire hive a special boost.", "And [Ticket Planters] are like [Paper Planters], but a million times merrier!", "They grant much more Nectar, at least 10 Tickets, and a bunch of other random items! Marvelous!", "You have done a Bee Bear proud. But there\'s always room for more pride!", "When you\'re ready to keep up the festivities, talk to me again for more quests.", "Complete 5 more quest and I\'ll give you 3 [Super Smoothies] and [Festive Planter]!", "And complete 10 more quests for your [Cub Buddy] (or [Star Treat] if you already have one)!" }
        }
    };

    if v12.Quest then
        u6 = u6 + 1;
        v12.Quest.Name = "BeeBear21_" .. u6;
        v12.Quest.Expiration = Value;
        v12.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v12);
    local v13 = {
        Quest = {
            DisplayName = "Puffshrooms For Presents",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 160000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 160000
                }, {
                    Type = "Defeat Puffshrooms",
                    Amount = 5
                }, {
                    Type = "Use Toy",
                    Toy = "Gingerbread House",
                    Amount = 2,
                    DescriptionOverride = "Check Mother Bear\'s Gingerbread House 2 times."
                }, {
                    Type = "Give Presents",
                    Amount = 2
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 500000
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SoftWax",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Honeysuckle",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 2
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } }
        },
        Start = {
            Say = {
                "High up in the sky, watching us all... He knows if we\'ve been naughty or nice.",
                "A very special entity. A magical entity. An iconic entity, that\'s both bee and man.",
                "Yes, I\'m speaking of Bubble Bee Man. He\'s the reason Bee Bear became Bee Bear!",
                "Bubble Bee Man is the spirit of Beesmas itself! He\'s everywhere, and watching us now.",
                "How did I meet Bubble Bee Man? Why do I praise him now and forever?",
                "I met Bubble Bee Man while chasing Puffshroooooms!",
                "What are Puffshrooms? Well, they\'re a nasty fungus that infects our Planters.",
                "Sometimes you\'ll notice, when your Planter is full grown, it\'ll be covered in smoke.",
                "That smoke is actually Puffshroom spores! Ho ho ho ho",
                "When you harvest a Planter covered in spores, it\'ll spawn a Puffshroom!",
                "You have 5 minutes to collect pollen near Puffshrooms to pop them and gain rewards.",
                "Every time you pop a Puffshroom, it sends out spores to spawn another one!",
                "Just like Bubble Bee Man\'s gaze, Puffshroom spores go all over the place!",
                "Work with other beekeepers to defeat Puffshrooms at higher levels for better rewards.",
                "Just like how I worked with Bubble Bee Man to defeat the Festive Puffshroom and gain my magical powers.",
                "All Planters have a chance of spawning a Puffshroom, but the [Ticket Planter] always spawns one!",
                "Remember, you can use up to 3 different types of Planters at a time in 3 different fields.",
                "Go hunt down some Puffshrooms and give out some Presents, then report back!"
            }
        },
        Ongoing = {
            Say = { "The [Ticket Planter] I gave you will always spawn a Puffshroom once it reaches 100% growth!", "If you need more Puffshrooms, why not ask around? Maybe others have a Planter ready with a Puffshroom." }
        },
        Finish = {
            Say = { "Ho ho! Fantastic! You and your bees make pretty good Puffshroom poppers!", "Nothing brings us together more than trying to stop a highly prolific invasive species of fungus.", "And bringing everyone together is what Beesmas is all about! Ho ho ho", "Here\'s a [Present] to bring yet another character together, onto your Beesmas Tree that is.", "Complete 4 more quests and I\'ll give you 3 [Super Smoothies] and [Festive Planter] - oooh fancy.", "And complete 9 more quests for your [Cub Buddy] (or [Star Treat] if you already have one)!" }
        }
    };

    if v13.Quest then
        u6 = u6 + 1;
        v13.Quest.Name = "BeeBear21_" .. u6;
        v13.Quest.Expiration = Value;
        v13.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v13);
    local v14 = {
        Quest = {
            DisplayName = "Very Merry Berries",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Zone = "Strawberry Field",
                    Amount = 300000
                },
                {
                    Type = "Use Items",
                    Item = "Strawberry",
                    Amount = 50
                },
                {
                    Type = "Use Items",
                    Item = "Bitterberry",
                    Amount = 1
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 3600
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Blueberry",
                    Amount = 50
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 100,
                    DisplayAsFrom = true
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Stocking",
                    Amount = 6,
                    DisplayAsFrom = "Brown Bear\'s Stockings"
                },
                {
                    Type = "Have Items",
                    Amount = 3,
                    Item = "Xmas2021GiftBox",
                    DescriptionOverride = "Open " .. 3 .. " Gift Boxes around the map."
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 750000
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PinkBalloon",
                    Amount = 4,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Whirligig",
                    Amount = 2,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 2
                } }
        },
        Start = {
            Say = {
                "Nice bees get sweet treats, like [Strawberries] and [Blueberries].",
                "Naughty bees get yucky, gross [Bitterberries] and [Neonberries]!",
                "But those Naughty bees have a chance of gaining a beneficial mutation from those [Bitterberries].",
                "The nice bees, at best, gain a tiny tiny chance to become Gifted from their [Strawberries].",
                "What does this teach us? That being naughty always wins, and no good deed goes unpunished.",
                "But that\'s not the point, because being nice is a reward in itself!!!",
                "So be nice and go collect some berries. Go on, ho ho!",
                "...",
                "Wait, Festive Bee says it wants some Refreshing Nectar as well. I think that\'s a jolly idea!",
                "Festive Bee says you can gather Refreshing Nectar in the Blue Flower, Strawberry, and Coconut Fields.",
                "Refreshing Nectar grants bonus Blue bee convert rate, Red pollen,",
                "And even extra pollen from your bee\'s special abilities! Those do most of the work, you know.",
                "Go make Bee Bear proud, but most importantly, go make my Festive Bee proud.",
                "Beesmas is about pleasing the BEES after all! Not me! Ho ho hoo"
            }
        },
        Ongoing = {
            Say = { "Nectar is the key to speeding up your honeymaking.", "Ho ho, yes yes. If you aren\'t using Nectar, you\'re wasting time and honey!", "And Beesmas doesn\'t last forever! We need to squeeze in as much joy as we can, as efficiently as possible.", "To do that, make sure you\'ve always got a Planter gaterhing you nectar.", "Dont forget, you can get Refreshing Nectar in the Blue Flower, Strawberry, and Coconut Fields." }
        },
        Finish = {
            Say = {
                "🎵 On the fifth day of Beesmas I got from Festive Bee 🎵",
                "🎵 Fiiiive [Neonberrriiies] 🎵",
                "🎵 Four [Pink Balloons]🎵",
                "🎵 Three [Field Dice] 🎵",
                "🎵 Twooo [Whirligigs] 🎵",
                "🎵 And an [Oil] to speed up my Bees 🎵",
                "Ho ho ho! And I\'m giving all of those to you!",
                "Collecting Nectar is easy if you use multiple types of Planters at once.",
                "You can use 3 different types of Planters at a time, in 3 different fields!",
                "There are [Paper Planters] for sale in Pro Bear\'s shop in the 10 bee zone for 10,000 Honey and 1 [Sunflower Seed].",
                "There are [Ticket Planters] and [Festive Planters] for sale in my generous catalogue.",
                "And there are other planters for sale in Dapper Bear\'s shop,",
                "Although you will need a nice hat and some cool boots to enter.",
                "A Propeller Hat and Hiking Boots ought to work, but anything nicer is fine too, he\'s not that picky! Ho ho!",
                "Complete 3 more quests and I\'ll also give you 3 [Super Smoothies] and [Festive Planter].",
                "And complete 8 more quests for your [Cub Buddy] (or [Star Treat] if you already have one)!"
            }
        }
    };

    if v14.Quest then
        u6 = u6 + 1;
        v14.Quest.Name = "BeeBear21_" .. u6;
        v14.Quest.Expiration = Value;
        v14.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v14);
    local v15 = {
        Quest = {
            DisplayName = "Twinkle Up The Night",
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 1000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Fireflies",
                    Amount = 5,
                    DisplayAsFrom = "Fireflies"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Moon Charm",
                    Amount = 10
                }, {
                    Type = "Collect Tokens",
                    Tag = "Inspire",
                    Amount = 10
                }, {
                    Type = "Catch Falling Beesmas Lights",
                    Amount = 10
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 250
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Comforting",
                    Amount = 3600
                }, {
                    Type = "Defeat Monsters",
                    Amount = 3,
                    MonsterType = "Vicious Bee",
                    MonsterTypes = { "Vicious Bee", "Gifted Vicious Bee" }
                }, {
                    Type = "Use Toy",
                    Toy = "Gingerbread House",
                    Amount = 1,
                    DescriptionOverride = "Check Mother Bear\'s Gingerbread House 1 time."
                }, {
                    Type = "Give Presents",
                    Amount = 3
                }, {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1500000
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "SunflowerSeed",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 2
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "Gathering around the Beesmas tree at night with the ones you love most (your bees)", "That\'s where the magic of the Honeydays really happens.", "The lights twinkling against a pitch black sky...", "The Fireflies glowing and moving around very slowly...", "Trying desperately to get hit by Science Bear\'s Falling Beesmas Lights on your laggy device...", "These things, and so many more, make Beesmas nights truly special.", "But you can make it even more special with a bit of Comforting Nectar!", "You can gather Comforting Nectar from Planters in the Dandelion Field, Bamboo Field, and Pine Tree Forest.", "So head out into the night and experience some of that magic! You really must feel it first hand.", "Just like you\'ve got to experience the DEALS in my catalogue to believe them!", "Ho ho ho ho! Yes, even more beautiful than the Beesmas Tree are the steals I\'m offering to you." }
        },
        Ongoing = {
            Say = { "My deals are beyond unreal - they\'re magical, they\'re metaphysical. They\'re beyond reason.", "How can Bee Bear supply such great offers to SO many beekeepers for just [Snowflakes] and [Gingerbread Bears]?", "That\'s a Bee Bear\'s secret, ho ho ho ho!", "Dont forget, you can get Comforting Nectar in the Dandelion Field, Bamboo Field, and Pine Tree Forest." }
        },
        Finish = {
            Say = { "Wasn\'t all that nonsense calmingly beautiful? Ho ho! I think so.", "So beautiful, that we should celebrate with a [Present].", "Each present makes the Beesmas Tree even MORE beautiful.", "It\'s getting even more beautiful than Puppy Bee, who is a very beautiful puppy.", "With a very cute nose that glows just like the Beesmas Lights, thanks to its Beequip", "(Available exclusively in Bee Bear\'s Catalogue for the low low price of many [Gingerbread Bears] and [Snowflakes])", "To use a Beequip that you find, you\'ll need a [Beequip Case] from the darling Dapper Bear.", "You can find him in the pink building in the 10 bee zone.", "Complete 2 more quests and I\'ll also give you 3 [Super Smoothies] and [Festive Planter].", "And complete 7 more quests for your [Cub Buddy] (or [Star Treat] if you already have one)!" }
        }
    };

    if v15.Quest then
        u6 = u6 + 1;
        v15.Quest.Name = "BeeBear21_" .. u6;
        v15.Quest.Expiration = Value;
        v15.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v15);
    local v16 = {
        Quest = {
            DisplayName = "By Golly, Get Jolly",
            Tasks = {
                {
                    Type = "Share Jelly Beans",
                    Amount = 10
                },
                {
                    Type = "Match Pairs",
                    Amount = 10
                },
                {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 1000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 1500000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 1000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Haste",
                    Amount = 250
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Ticket",
                    Amount = 10
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 3600
                },
                {
                    Type = "Use Toy",
                    Toy = "Honey Wreath",
                    Amount = 4,
                    DescriptionOverride = "Admire Black Bear\'s Honey Wreath 4 times."
                },
                {
                    Type = "Have Items",
                    Amount = 4,
                    Item = "Xmas2021GiftBox",
                    DescriptionOverride = "Open " .. 4 .. " Gift Boxes around the map."
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500000
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Whirligig",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "TropicalDrink",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 2
                } }
        },
        Start = {
            Say = { "This time of year is full of endless joy! But also endless stress...", "My Festive Bees know all about that! Ho ho ho! No breaks for the bees!", "So many [Presents] to wrap and Beequips to build...", "Sooo much labor demanded of sweet little bees to make all this magic happen!", "But they don\'t let it bring them down. They are pure, unadulterated joy, always!", "Ho ho! And if they can do it, so can you. Don\'t let stress bring you down, just be like the bees!", "If you need some motivation, why not try Motivating Nectar?", "You can gather Motivating Nectar from Planters in the Mushroom, Spider, Rose, and Mountain Top fields.", "It grants bonus Blue Pollen, Convert Rate, and Bee Ability Rate to help the bees work even more!", "And if that\'s not enough, why not open some more Gift Boxes?", "You go get jolly out there then come back for more work, ho ho!" }
        },
        Ongoing = {
            Say = { "Cub Buddies are always jolly, because I didn\'t add an un-jolly chip to their little brains.", "That\'s right. Cub Buddies are physically incapable of sadness, pain, grief, and more!", "That means they wouldn\'t miss you if you were gone. Sounds sad but its not! Ho ho!", "Don\'t forget, you can get Motivating Nectar in the Mushroom, Spider, Rose, and Stump fields." }
        },
        Finish = {
            Say = { "🎵 Have a Holly, Jolly, Beesmas 🎵", "🎵 It\'s the best time of the yeaaarr 🎵", "🎵 When honey flows, and planters grow 🎵", "🎵 And Nectar make us cheer! 🎵", "Ho ho! That\'s Cub Buddy\'s favorite song! I can tell because it wiggles a little when I sing it.", "I wonder what your Cub Buddy\'s favorite song will be?", "And if you already have a Cub Buddy, I wonder what your [Star Treat]\'s favorite song will be? Hmmm?", "Complete 1 more quests and I\'ll also give you 3 [Super Smoothies] and [Festive Planter].", "And complete 6 more quests for your [Cub Buddy] (or [Star Treat] if you already have one)!" }
        }
    };

    if v16.Quest then
        u6 = u6 + 1;
        v16.Quest.Name = "BeeBear21_" .. u6;
        v16.Quest.Expiration = Value;
        v16.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v16);
    local v17 = {
        Quest = {
            DisplayName = "Quality Cousin Time",
            Xmas = true,
            Tasks = { {
                    Type = "Complete Quests",
                    Pool = "Polar Bear",
                    Amount = 6
                }, {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 2500000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Amount = 2500000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 2500000
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 7200
                }, {
                    Type = "Give Presents",
                    Amount = 4
                }, {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 7
                }, {
                    Type = "Defeat Puffshrooms",
                    Level = 6,
                    Amount = 10
                }, {
                    Type = "Defeat Snowbear",
                    Amount = 6
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5000000
                }, {
                    Category = "Eggs",
                    Type = "SuperSmoothie",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "FestivePlanter",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "As you know, I\'m Bee Bear", "The magical spirit responsible for spreading gifts to bees and bears all around the world.", "I\'ve been doing my jolly ol job for hundreds, maybe thousands of years.", "I don\'t keep track, ho ho! But I still have a family you know.", "And I\'m not just talking about Festive Bee, who is more of a very close acquaintance.", "I\'m talking about Polar Bear!", "My dear, dear little cousin, and the greatest chef in the whole wide world!", "My next rewards for you are super special. The [Festive Planter] grants tons of items and Nectar!", "Each [Festive Planter] takes my Festive Bees over 3 months to prepare.", "1 Festive Bee may only live long enough to make a couple of them. So I don\'t give them out willie nillie!", "That\'s why I have a very special quest for you: Make Polar Bear\'s Beesmas truly magical! He deserves it!", "And make my Beesmas truly magical, buy purchasing things in my Catalogue! Maybe even a [Festive Planter]!" }
        },
        Ongoing = {
            Say = { "Polar Bear may be my cousin, but he didn\'t inherit any of my magical genes.", "Ho ho ho, yes I do admit he\'s a genie in the kitchen. But I have TRUE magic.", "I can travel around the world in the blink of an eye and touch my elbow to my nose." }
        },
        Finish = {
            Say = { "Ho ho ho yes! Polar Bear is practically bursting with Beesmas joy now!", "You make me as proud as Puppy Bee after a grooming in which he was very brave and didn\'t even bite nobody!", "The joy of the Honeydays is really setting in thick now,", "Like a fantastical fog of pure bee-appreciating bliss!", "And that\'s why I want to give you this [Festive Planter] and 3 [Super Smoothies]!", "[Festive Planters] are like [Ticket Planters] except a billion trillion times more jolly.", "And a [Super Smoothie] is the ultimate boost granting beverage! Very hard to come by, oh yes.", "But honestly probably most important of all, is this [Present]! They just keep on coming! Ho ho ho ho!", "If you complete just 5 more quests, I\'ll give you a [Cub Buddy] (or [Star Treat] if you already have one)!", "But you\'ll need to come back in a few days, as I\'m still ramping up my Honeyday heaters.", "For now, why not continue helping the other characters prepare for Beesmas?" }
        }
    };

    if v17.Quest then
        u6 = u6 + 1;
        v17.Quest.Name = "BeeBear21_" .. u6;
        v17.Quest.Expiration = Value;
        v17.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v17);
    local v18 = {
        Quest = {
            DisplayName = "Warming Up For Winter",
            Xmas = true,
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 7500000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Red Boost",
                    Amount = 250
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 14400
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Fire Ant",
                    Amount = 10
                },
                {
                    Type = "Catch Falling Beesmas Lights",
                    Amount = 25
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Stocking",
                    Amount = 4,
                    DisplayAsFrom = "Brown Bear\'s Stockings"
                },
                {
                    Type = "Use Toy",
                    Toy = "Samovar",
                    Amount = 1,
                    DescriptionOverride = "Use Dapper Bear\'s Samovar 1 time."
                },
                {
                    Type = "Give Presents",
                    Amount = 6
                },
                {
                    Type = "Have Items",
                    Amount = 5,
                    Item = "Xmas2021GiftBox",
                    DescriptionOverride = "Open " .. 5 .. " Gift Boxes around the map."
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 7500000
                }, {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RedBalloon",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RedExtract",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Bitterberry",
                    Amount = 50
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                } }
        },
        Start = {
            Say = { "Ooooh ho ho hooh ho hoh oh ho! I\'m cold!", "Festive Bee stays toasty hot in that skin-tight Festive Wreath.", "Puppy Bee, well he\'s too dumb to even realize how cold he is. Poor thing, can\'t be helped!", "And Cub Buddy, well, Cub Buddy is a robot, constructed in my wonderful workshop.", "But I didn\'t raise enough funding through last year\'s Catalog to afford cold-detecting sensors...", "That\'s right, little ones. The Cub Buddies can\'t even tell if they\'re freezing", "And it\'s all because the beekeepers didn\'t believe enough in Beesmas magic to purchase ALL", "And I do mean ALL of my generous offers. Oh ho ho hooowhoa is Bee Bear.", "You can repay me though, by warming me up through completing this quest.", "If you do that, I\'ll forgive you. And you\'ll get a free pass from Naughty to Nice.", "On my list, at least. Ho ho! But probably not on Bubble Bee Mans!" }
        },
        Ongoing = {
            Say = { "Dapper Bear\'s Samovar brews up random Nectar using winter powers from Russia", "Where Father Frost Bear roams, and I dare not set foot.", "We have an arrangment, oh yes! Ho ho!", "He gets to give gifts to the bees of Russia and I get everywhere else. And parts of Russia too.", "Remember, you can collect Invigorating nectar from the Clover, Cactus, and Mountain Top Fields.", "And the hot hot Pepper Patch! If you can get there, that would warm me up fast! Ho ho!" }
        },
        Finish = {
            Say = { "🎵 Planters growing near an open fire... 🎵", "🎵 Aphids nipping at your toeees.... 🎵", "🎵 Although it\'s been said, many times, many waaays 🎵", "🎵 Merry Beesmassssss, Guangzhouuu 🎵", "Ho ho ho. It\'s hard to rhyme with \"toes\"!", "Marvelous! I\'m all warmed up now.", "No more shivering and whining from Bee Bear. Back to the festivities!", "Just 4 more quests, and I\'ll give you your Cub Buddy (or [Star Treat] if you\'ve already got one)!" }
        }
    };

    if v18.Quest then
        u6 = u6 + 1;
        v18.Quest.Name = "BeeBear21_" .. u6;
        v18.Quest.Expiration = Value;
        v18.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v18);
    local v19 = {
        Quest = {
            DisplayName = "Merry Mushroom Mania",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 13500000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 5000000
                }, {
                    Type = "Collect Nectar",
                    Amount = 21600
                }, {
                    Type = "Defeat Puffshrooms",
                    Level = 6,
                    Amount = 25
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Amount = 3
                }, {
                    Type = "Use Toy",
                    Toy = "Beesmas Feast",
                    Amount = 3,
                    DescriptionOverride = "Dig in to Polar Bear\'s Beesmas Feast 3 times."
                }, {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 8
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 15000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Whirligig",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } }
        },
        Start = {
            Say = {
                "Pretty pretty puffshroom, on pristine fields of snow!",
                "Watch them pop, and watch them grow!",
                "Ho ho ho ho ho ho hoo",
                "Your bees sure do like Puffshrooms.",
                "(I can read their minds, because I\'m magic)",
                "They\'re all thinking the same thing:",
                "\"Please Bee Bear, more Puffshroom quests\"",
                "\"We want quests where fate is out of our hands, and RNG takes the wheel!\"",
                "\"We\'re tired of grinding and ready for waiting and praying for RARE PUFFSHROOOMS!\"",
                "Well you\'re in luck little bees! For our next Beesmas festivity, we\'re hunting for Rare Puffshrooms!",
                "Also the boring brown normal ones. But Rare ones too! Ho ho! I wish I could join in.",
                "But I\'ve been banned from foraging by the game warden.",
                "My magic is an \"existential threat to innumerable native species\" according to the so called government.",
                "If Puffshrooms weren\'t meant to be picked by a magical half bee half bear,",
                "Who can fly at over 75% the speed of light,",
                "Then the great Bubble Bee Man wouldn\'t have made them so weak and slow! Ho ho!"
            }
        },
        Ongoing = {
            Say = { "Puffshrooms spawn from Planters, but not all the time!", "It depends on the Planter you\'re using. Oh yes!", "Better Planters are more likely to spawn Puffshrooms, and at higher levels!", "Ho ho how helpful! With a Petal Planter, gone are the days of chasing around level 2s and 3s." }
        },
        Finish = {
            Say = { "Jovially done little ones! That Puffshroom slaughter was magically morbid!", "And that enthusiasm with which you purchased my generous deals!", "Oh ho ho ho! It\'s enough to bring a Bee Bear pure Beesmas bliss!", "I knew you would be worthy little helper. But I didn\'t realize just HOW worthy you would be!", "You\'re so smart you even noticed that 1 Puffshroom spawns on a random flower field, twice an hour.", "Once at 15 minutes passed, and another at 45 minutes passed the hour.", "You used your elf-like helper magic to intuit that important fact all on your own!", "Now that\'s what I call merry ol-fashioned holly golly jolly folly lolly dolly MAGIC!!", "Now go use that magic to deliver this [Present].", "Just 3 more quests, and I\'ll give you your Cub Buddy (or [Star Treat] if you\'ve already got one)!" }
        }
    };

    if v19.Quest then
        u6 = u6 + 1;
        v19.Quest.Name = "BeeBear21_" .. u6;
        v19.Quest.Expiration = Value;
        v19.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v19);
    local v20 = {
        Quest = {
            DisplayName = "Blue Beesmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 25000000
                }, {
                    Type = "Collect Goo",
                    Amount = 500000
                }, {
                    Type = "Pop Bubbles",
                    Amount = 50
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Comforting",
                    Amount = 10800
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 5400
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blueberry",
                    Amount = 100
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 500
                }, {
                    Type = "Use Items",
                    Item = "BlueExtract",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 30000000
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "BlueExtract",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Pineapple",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                } }
        },
        Start = {
            Say = { "Every Cub Buddy deserves a true-blue Beekeeper to lead them down the path to a life full of honey", "That\'s why I can\'t just hand one over, oh ho ho oh no.", "We\'ve got to run you through the ringer! To prove that you\'re a true jolly jack!", "What\'s a jolly jack? You\'d know if only you were jolly enough to own a Cub Buddy.", "There\'s still time to prove yourself, to me at least.", "Festive Bee says she\'s seen enough. Lets move on to another beekeeper.", "Someone a little bit faster, a little bit merrier, a little fresher", "I said now wait a minute, this beekeepers done a decent job", "She said: Decent doesn\'t make 7.9 billion presents in time for Beesmas each year", "We need extraordinary beekeepers! Cub Buddies deserve extraordinary beekeepers!", "And she\'s right! So you\'ve got just 3 more quests to prove yourself.", "Get yourself in good favor with Festive", "Or your Cub Buddy (or Star Treat) will have to wait for next year! Ho ho ho ho, pressures on!" }
        },
        Ongoing = {
            Say = { "Festive Bee looks so jolly and joyful all the time, right?", "Kind of hard to believe she\'s so stern and demanding...", "You just have to take my word for it, ho ho ho ho!", "And as you know, I cannot tell a lie!" }
        },
        Finish = {
            Say = { "🎵 I\'ll have a bluuuuuue, Beeesmaaas, without you 🎵", "🎵 I\'ll be so bluuuuue, waiting, for that goo 🎵", "🎵 I\'ll be waiting all night, with no [Gumdrops] in sight 🎵", "🎵 Oh yes I\'ll have a blue goo-less Beesmaaas 🎵", "Ho ho! Or that\'s what I would have said, if you had let me down.", "Even Festive Bee is impressed with all you did out there.", "But lets not get ahead of ourselves...", "Just 2 more quests, and I\'ll give you your Cub Buddy (or [Star Treat] if you\'ve already got one)!" }
        }
    };

    if v20.Quest then
        u6 = u6 + 1;
        v20.Quest.Name = "BeeBear21_" .. u6;
        v20.Quest.Expiration = Value;
        v20.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v20);
    local v21 = {
        Quest = {
            DisplayName = "Beesmas Bouquet",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 50000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Rose Field",
                    Amount = 25000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 12500000
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "HoneysuckleUses",
                    Amount = 100,
                    Description = "Use 100 Honeysuckles"
                }, {
                    Type = "Use Items",
                    Item = "Strawberry",
                    Amount = 100
                }, {
                    Type = "Use Items",
                    Item = "Blueberry",
                    Amount = 100
                }, {
                    Type = "Use Items",
                    Item = "Neonberry",
                    Amount = 1
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 21600
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 10800
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sunflower Seed",
                    Amount = 250
                }, {
                    Type = "Use Toy",
                    Toy = "Honey Wreath",
                    Amount = 4,
                    DescriptionOverride = "Admire Black Bear\'s Honey Wreath 4 times."
                }, {
                    Type = "Use Toy",
                    Toy = "Samovar",
                    Amount = 2,
                    DescriptionOverride = "Use Dapper Bear\'s Samovar 2 times."
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 75000000
                }, {
                    Category = "Eggs",
                    Type = "WhiteBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SoftWax",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 15,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "During the Honeydays, we take time out of our hectic schedules to appreciate the little things.", "To savor each moment with the ones we love, like Puppy Bee, and Festive Bee.", "We stop and smell the roses, and the sunflowers, and the [Honeysuckles]", "And that\'s what makes the Honeydays truly magical. They remind us about what life\'s all about!", "Flowers and pollen, and the honey can make from it!", "Let\'s sloooow down and put together a little Beesmas Bouquet", "Your bees would truly love it. And Beesmas is all about keeping them happy.", "Before you know it, you\'ll have a Cub Buddy, or [Star Treat], and you won\'t have time for your bees anymore...", "So just appreciate them in the meantime, and show them they\'re special!" }
        },
        Ongoing = {
            Say = { "There\'s a bit of Beesmas magic hidden in every field...", "Only Bee Bear can see it...", "But so can your Planters!", "Make sure to move your Planters around to different fields. You might find hidden rewards!" }
        },
        Finish = {
            Say = { "Oh ho ho! Now your bees know!", "They know you love them and aren\'t just waiting to move onto something better, like a Cub Buddy.", "Well that\'s why Bee Bear\'s here! I live to spread love and cheer!", "And soon you\'ll be the most cheerful one of all!", "Just 1 more quest, and I\'ll give you your Cub Buddy (or [Star Treat] if you\'ve already got one)!" }
        }
    };

    if v21.Quest then
        u6 = u6 + 1;
        v21.Quest.Name = "BeeBear21_" .. u6;
        v21.Quest.Expiration = Value;
        v21.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v21);
    local v24 = {
        Quest = {
            DisplayName = "Cub Buddy Beckoning",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Amount = 100000000
                },
                {
                    Type = "Collect Goo",
                    Amount = 5000000
                },
                {
                    Type = "Collect Nectar",
                    Amount = 43200
                },
                {
                    Type = "Defeat Puffshrooms",
                    Level = 7,
                    Amount = 10
                },
                {
                    Type = "Defeat Puffshrooms",
                    Level = 10,
                    Amount = 1
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Amount = 10
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Dandelion Field",
                    Amount = 1
                },
                {
                    Type = "Give Presents",
                    Amount = 8
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Candy Planter",
                    Amount = 20,
                    DisplayAsFrom = "Candy Planters"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Fireflies",
                    Amount = 50,
                    DisplayAsFrom = true
                },
                {
                    Type = "Use Toy",
                    Toy = "Gingerbread House",
                    Amount = 3,
                    DescriptionOverride = "Check Mother Bear\'s Gingerbread House 3 times."
                },
                {
                    Type = "Use Toy",
                    Toy = "Beesmas Feast",
                    Amount = 3,
                    DescriptionOverride = "Dig in to Polar Bear\'s Beesmas Feast 3 times."
                },
                {
                    Type = "Have Items",
                    Amount = 6,
                    Item = "Xmas2021GiftBox",
                    DescriptionOverride = "Open " .. 6 .. " Gift Boxes around the map."
                },
                {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 9
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 8
                }
            },

            Rewards = function(p22) -- Line: 1181, Name: Rewards
                local v23 = { {
                        Category = "Honey",
                        Amount = 100000000
                    }, {
                        Category = "Eggs",
                        Type = "GingerbreadBear",
                        Amount = 5
                    }, {
                        Category = "Eggs",
                        Type = "Honeysuckle",
                        Amount = 25,
                        IgnoreCap = true
                    }, {
                        Category = "Eggs",
                        Type = "FieldDice",
                        Amount = 10,
                        IgnoreCap = true
                    }, {
                        Category = "Eggs",
                        Type = "Whirligig",
                        Amount = 5,
                        IgnoreCap = true
                    } };

                if require(game.ReplicatedStorage.ItemPackages).PlayerHas({
                    Category = "CubBuddy",
                    Type = "Black"
                }, p22) then
                    table.insert(v23, {
                        Category = "Eggs",
                        Type = "StarTreat",
                        Amount = 1
                    });

                    return v23;
                end;

                table.insert(v23, {
                    Category = "CubBuddy",
                    Type = "Black",
                    Amount = 1
                });

                return v23;
            end,

            Expiration = Value
        },
        Start = {
            Say = { "🎵 It\'s beginning to look a lot like Beeeeesmaaaaas 🎵", "🎵 Eveeeerryyywhere we goooooo🎵", "🎵 Take a look at the quests you\'ve done 🎵", "🎵 All that decorating fun 🎵", "🎵 Has maaade itttt soooo 🎵", "Yes! You\'ve done it, you and your jolly little bees!", "Bee Swarm Simulator, decked out in convivial crafts, holiday-themed just in time for January!!!", "Who doesn\'t love seeing Beesmas stuff well passed the new year, far into February!", "It\'s jolly. It\'s chippy. And by golly it\'s timely!", "But we\'re not done yet! You\'ve still got to get you Cub Buddy, or [Star Treat]!", "Both will add immensely to the festive vibe we\'ve already got flowing so hard! Ho ho ho ho!", "Complete this final, maybe-just-a-little-bit-more-difficult-than-the-others quest", "And I\'ll happily wrap it up and send it off with you and your swarm!", "Yes yes! Goooo! True Beesmas joy awaits you at the end of this technically navigable tunnel!" }
        },
        Ongoing = {
            Say = { "Didn\'t nectar seem so scary at first? Ho ho ho", "Not so scary when you\'ve got 3 Planter growing at once, and you start to understand the multipliers", "Yes yes. Everything easy when you have unlimited time to just grind away on ROBLOX", "Without a care in the world, as free as a dang Windy Bee! Ho ho ho ho hooooh ho" }
        },
        Finish = {
            Say = {
                "Look Festive! Look Puppy!",
                "Look little black Cubby!",
                "The beekeeper, they\'ve done it! By golly jolly they\'ve done it!",
                "🎵 Ding dong ding dong 🎵",
                "🎵 .. Ding 🔔 dong ding dong 🔔 🎵",
                "🎵 Joooy to the woooorld 🎵",
                "🎵 This questlines done 🎵",
                "🎵 It\'s tiiime, for Cuuub 🎵",
                "🎵 Buuuudddyyyyyyyy 🎵",
                "Oh yes it is indeed!",
                "You and your bees have been the greatest Beesmas helper a Bee Bear could ever ask for!",
                "And I\'m saying that right in front of Festive Bee, with a straight face.",
                "You\'ve certainly earned this:",
                "A Cub Buddy! Or a [Star Treat]!!! Not certain exactly!",
                "Either one is truly magical, and will make this Honeyday even sweeter.",
                "Ho ho ho hoooo ho!",
                "Yeeeeeehhhaaaaaawwwwwwwwwww!",
                "Not sure where that came from! Ho ho!",
                "Cub Buddy loves nothing more than to pick up tokens and give you gifts.",
                "It will pay for itself in due time, all this questing labor",
                "It\'ll be nothing compared to the hours Cub Buddy puts in for you!",
                "So go now and be jolly together as a new family!",
                "But don\'t get too cozy just yet...",
                "If you\'re up for a challenge, I\'ve got 5 more EXTREME quests.",
                "And another Cub Buddy whose a little more feisty..."
            }
        }
    };

    if v24.Quest then
        u6 = u6 + 1;
        v24.Quest.Name = "BeeBear21_" .. u6;
        v24.Quest.Expiration = Value;
        v24.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v24);
    local v25 = {
        Quest = {
            DisplayName = "Snow Cub Reformation (1/5)",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 250000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Mountain Top Field",
                    Amount = 150000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Spider Field",
                    Amount = 75000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Amount = 50000000
                },
                {
                    Type = "Collect Goo",
                    Color = "White",
                    Amount = 25000000
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 43200
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 21600
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Planter In Spider Field",
                    Amount = 25,
                    DisplayAsFrom = "Planters in the Spider Field"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Red Boost",
                    Amount = 300
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Blue Boost",
                    Amount = 300
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Cub Buddy",
                    Amount = 100,
                    DisplayAsFrom = "Cub Buddy"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Windy Bee",
                    Amount = 200,
                    DisplayAsFrom = "Wild Windy Bee"
                },
                {
                    Type = "Use Items",
                    Item = "FieldDice",
                    Amount = 25
                },
                {
                    Type = "Spawn Flames",
                    Amount = 500
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 5
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Snowbear",
                    Amount = 100,
                    DisplayAsFrom = "Snowbears"
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 10
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 500000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "TropicalDrink",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MoonCharm",
                    Amount = 50,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Honeysuckle",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Beequip",
                    Type = "Electric Candle",
                    Amount = 1,
                    Quality = 0.5
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = {
                "Ho ho ho ho! Aren\'t Cub Buddies just the jolliest?",
                "They\'re pure hearted creatures brought to life by 100% pure Beesmas magic, after all!",
                "Ho ho, oh yes! Or so you\'d think...",
                "Not all cubbies are nice. There is one who is naughty... VERY naughty...",
                "This one right here: the Snow Cub Buddy!",
                "It refuses to help you beekeepers, says you should all eat snow.",
                "Mean little thing keeps pushing Black Cub Buddy off that present box. SO RUDE.",
                "It even threw Puppy Bee\'s tennis ball into the 35 bee zone...",
                "I only have 2 bees, we can\'t get in there. The balls as good as lost. Why is Snow Cub so cruel?",
                "There\'s only one way to get a naughty cub in check:",
                "Strike FEAR into it\'s cold heart through displays of pure force and domination! Ho ho!",
                "Yes, by completing these 5 ridiculously daunting quests, and beating down some Snowbears",
                "I believe we can teach Snow Cub Buddy the joy of Honeyday kindness yet.",
                "Complete this quest to intimidate Snow Cub buddy through a show of pure beekeeping force",
                "Let\'s teach this delinquent what Beesmas is all about!"
            }
        },
        Ongoing = {
            Say = { "Snow Cub Buddy was carved by chance from a Snowbear\'s snowball.", "That very same snowball was responsible for the death of 6 BEEKEEPERS!", "The tears from their bees accidentally formed the ball into a wretched little cub.", "And then I accidentally dropped a magical hat on it when I was flying over the mountain!", "Oooh ho ho it was a incredibly unlikely series of unfortunate events", "And now we have to deal with this mean little punk!", "We need to reform Snow Cub and save Beesmas once and for all!" }
        },
        Finish = {
            Say = { "Ho hooo! That was some marvelous work all around.", "Your Cub Buddy was sooo brave out there, standing up to Werewolves and Windy Bee!", "Do you see that, Snow Cub? See how their Cub Buddy was a brave little helper?", "See how they got so much loot and honey and had an all around jolly time?", "See how wonderfully fun the world can be when you stop being a bratty bully??", "Of course you don\'t you naughty lump of snow. Never should have given you that magic hat, ho no no!", "Well I\'m still convinced that after 4 more quests, this Snow Cub will wise up!" }
        }
    };

    if v25.Quest then
        u6 = u6 + 1;
        v25.Quest.Name = "BeeBear21_" .. u6;
        v25.Quest.Expiration = Value;
        v25.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v25);
    local v26 = {
        Quest = {
            DisplayName = "Snow Cub Reformation (2/5)",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 1000000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Amount = 600000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 600000000
                },
                {
                    Type = "Collect Goo",
                    Color = "Red",
                    Amount = 100000000
                },
                {
                    Type = "Collect Nectar",
                    Amount = 57600
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 43200
                },
                {
                    Type = "Use Items",
                    Item = "Pineapple",
                    Amount = 500
                },
                {
                    Type = "Use Items",
                    Item = "Bitterberry",
                    Amount = 250
                },
                {
                    Type = "Use Items",
                    Item = "Neonberry",
                    Amount = 20
                },
                {
                    Type = "Use Items",
                    Item = "GingerbreadBear",
                    Amount = 1
                },
                {
                    Type = "Defeat Puffshrooms",
                    Level = 7,
                    Amount = 30
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Candy Planter",
                    Amount = 50,
                    DisplayAsFrom = "Candy Planters"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Planter In Rose Field",
                    Amount = 40,
                    DisplayAsFrom = "Planters in the Rose Field"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Bomb",
                    Amount = 750
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 500,
                    DisplayAsFrom = "Sprouts"
                },
                {
                    Type = "Use Toy",
                    Toy = "Honey Wreath",
                    Amount = 6,
                    DescriptionOverride = "Admire Black Bear\'s Honey Wreath 6 times."
                },
                {
                    Type = "Use Toy",
                    Toy = "Onett\'s Lid Art",
                    Amount = 2,
                    DescriptionOverride = "Gander at Onett\'s Lid Art 2 times."
                },
                {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 12
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 1
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Snowbear",
                    Amount = 200,
                    DisplayAsFrom = "Snowbears"
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 11
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1500000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 50
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RedBalloon",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MarshmallowBee",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Snow Cub HATES planters. How could anyone hate something so full of jolly gifts?", "Snow Cub throws snowballs at them and knocks them over.", "I had a Festive Planter at full growth, Puffshroom spores and everything, ready to open.", "Snow Cub smashed it with snowballs then called me a baby for crying about it.", "Well it hurt! I don\'t get Festive Planters for free!", "I have to buy them from my own catalogue, with my own hard earned [Gingerbread Bears].", "It took me ages, and then I had to wait for it to grow and everything. All for nothing!", "Oh no... oh no no no no, I\'ll never let it go.", "That\'s why we need to ramp up our Beesmas cheer spreading to unprecedented levels!", "We need to complete quests so very jolly that even the scroogiests cubs will come around.", "We\'ll show Snow Cub that life is sooOO much better when you let joy into your heart and stop being a jerk." }
        },
        Ongoing = {
            Say = { "Close your ears little bees, for I am about to say a truly horrible fact:", "Snow Cub Buddy\'s favorite treats are... [Basic Eggs]!", "Oh it\'s just terrible to think about! Who eats bee eggs?", "There are even legends of a super evil GIFTED Snow Cub who ate over 25,000 of them.", "Now that\'s ho ho horrifying! We\'ll need a naughtier-than-naughty list for that monster." }
        },
        Finish = {
            Say = { "🎵 Deck Snowbear with rounds and volleys 🎵", "🎵 Fa-la-la-la-laaa, la la, la laaaa 🎵", "🎵 Make it pay for being naughty 🎵", "🎵 Fa-la-la-la-laaa, la la, la laaa 🎵", "🎵 Striking fear into Snow Cubby... 🎵", "🎵 Fa-la-la, la-la-la, laa laa laaaaa 🎵", "🎵 Maybe then he\'ll be your buddy! 🎵", "🎵 Fa-la-la-la-laaaa, la la, la laaaaaaaaa!! 🎵", "We\'ll just see about that...", "Ho ho ho ho ho! Just 3 more excruciating quests to go!" }
        }
    };

    if v26.Quest then
        u6 = u6 + 1;
        v26.Quest.Name = "BeeBear21_" .. u6;
        v26.Quest.Expiration = Value;
        v26.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v26);
    local v27 = {
        Quest = {
            DisplayName = "Snow Cub Reformation (3/5)",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 5000000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 2000000000
                },
                {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Zone = "Clover Field",
                    Amount = 1000000000
                },
                {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Zone = "Sunflower Field",
                    Amount = 50000000
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 72000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Blue Clay Planter",
                    Amount = 60,
                    DisplayAsFrom = "Blue Clay Planters"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Planter In Sunflower Field",
                    Amount = 40,
                    DisplayAsFrom = "Planters in the Sunflower Field"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Blueberry",
                    Amount = 1000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 500
                },
                {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 300
                },
                {
                    Type = "Catch Falling Beesmas Lights",
                    Amount = 100
                },
                {
                    Type = "Craft Ingredients",
                    Amount = 50
                },
                {
                    Type = "Share Jelly Beans",
                    Amount = 100
                },
                {
                    Type = "Pop Bubbles",
                    Amount = 1000
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Epic",
                    Amount = 1
                },
                {
                    Type = "Use Toy",
                    Toy = "Beesmas Feast",
                    Amount = 3,
                    DescriptionOverride = "Dig in to Polar Bear\'s Beesmas Feast 3 times."
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 20
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Snowbear",
                    Amount = 300,
                    DisplayAsFrom = "Snowbears"
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 12
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 3000000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RedBalloon",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 3,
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
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Beequip",
                    Type = "Toy Drum",
                    Amount = 1,
                    Quality = 0.5
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Honeyday joy should NEVER stop, no matter what people say...", "\"It\'s March, take down that Beesmas tree, stop singing carols and get back to work\"", "Just tell them firmly: NO! This magic will not go!", "Life without Beesmas is barely worth living! When the snow melts, so does my will to get up each morning.", "The only thing that keeps me going are my precious Festive Bees", "And even they barely hang on in those dark summer days... That\'s why this year we\'re just not leaving. ", "We\'re extending that countdown, pretending like it was never going to end at all.", "What deadline? What do you mean Beesmas is a temporary, seasonal event?", "I think you\'ve gone a little loony, ho ho!", "Now you\'ve got plenty of time to complete this next mercilessly merry quest!" }
        },
        Ongoing = {
            Say = { "I\'ve seen Snow Cub Buddy terrorize beekeepers in the middle of huge boosts!", "Yes, when they\'ve spent all their saved up resources, used a [Super Smoothie],", "And even donated a Mythic Egg to the Wind Shrine. Then BAM", "Snow Cub Buddy out of nowhere starts bombarding them with snowballs.", "WHYYYY Snow Cub WHY? Think of all the honey that could have been made!", "You\'re the scroogiest of scrooges!" }
        },
        Finish = {
            Say = { "Ho ho ho ho!! Splendid work little one!", "With your help, Beesmas joy will finally last year round!", "And eventually this nasty little Snow Cub will have to join in on the festivities", "Or be ostracized by literally everyone else!", "Do you hear that, Snow Cub? We\'ve got no room for grinches in this new land of eternal jolliness!", "If you don\'t change your attitude after these remaining 2 quests, we\'re sending you outside of the map.", "Ho hoo, you won\'t have anyone to terrorize out there! Except yourself." }
        }
    };

    if v27.Quest then
        u6 = u6 + 1;
        v27.Quest.Name = "BeeBear21_" .. u6;
        v27.Quest.Expiration = Value;
        v27.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v27);
    local v28 = {
        Quest = {
            DisplayName = "Snow Cub Reformation (4/5)",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Amount = 20000000000
                },
                {
                    Type = "Collect Goo",
                    Color = "White",
                    Amount = 1000000000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Pepper Patch",
                    Amount = 100000000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Pine Tree Forest",
                    Amount = 100000000
                },
                {
                    Type = "Collect Nectar",
                    Amount = 86400
                },
                {
                    Type = "Use Toy",
                    Toy = "Moon Amulet Generator",
                    Amount = 5
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "HoneysuckleUses",
                    Amount = 250,
                    Description = "Use 250 Honeysuckles"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Plastic Planter",
                    Amount = 75,
                    DisplayAsFrom = "Plastic Planters"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Planter In Clover Field",
                    Amount = 75,
                    DisplayAsFrom = "Planters in the Clover Field"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Bitterberry",
                    Amount = 100
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 2500
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Mondo Chick",
                    Amount = 500,
                    DisplayAsFrom = "Mondo Chick"
                },
                {
                    Type = "Defeat Puffshrooms",
                    Zone = "Pepper Patch",
                    Amount = 25
                },
                {
                    Type = "Defeat Puffshrooms",
                    Zone = "Pine Tree Forest",
                    Amount = 25
                },
                {
                    Type = "Catch Mythic Meteors",
                    Amount = 50
                },
                {
                    Type = "Use Toy",
                    Toy = "Gingerbread House",
                    Amount = 4,
                    DescriptionOverride = "Check Mother Bear\'s Gingerbread House 4 times."
                },
                {
                    Type = "Use Toy",
                    Toy = "Samovar",
                    Amount = 4,
                    DescriptionOverride = "Use Dapper Bear\'s Samovar 4 times."
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 50
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Snowbear",
                    Amount = 400,
                    DisplayAsFrom = "Snowbears"
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 14
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "WhiteBalloon",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Magical moments are hard earned! Yes indeed.", "Honeyday magic is fueled by the arduous yet always-enthusiastic labor provided by you and your bees.", "Every planter you harvest, every Puffshroom you pop, every Mythic Meteor you catch...", "Provides a little more gusto, a little more pep, a little more JOY to everyone around you!", "So every time you think to yourself, \"I can\'t finish this quest. Has Onett lost his mind?\"", "\"Does he know how ridiculously long these take to complete? Does he even care?\"", "Just remember that when it\'s all over, that special Beesmas magic makes it all worth it.", "Or at least I think so. Ho hoo ho ho hooo ho ho ho hoooooooo ho!", "Hopefully you do too because otherwise I don\'t think you\'ll complete this next quest!" }
        },
        Ongoing = {
            Say = { "Snow Cub Buddy uses its snowballs to steal loot from Sprouts.", "When it finds a Vicious Bee\'s spike, it 1 shots it with a snowball before anyone else can get a hit.", "There is no end to the downright cruel tomfoolery Snow Cub gets into.", "Oh ho ho hoo. Why can\'t you just be nice like the other cubs???" }
        },
        Finish = {
            Say = {
                "🎵 Up on the mountain, bears with paws 🎵",
                "🎵 Give beekeepers quest because 🎵",
                "🎵 Making honey\'s what they enjoy 🎵",
                "🎵 Enough of it for every girl and boy! 🎵",
                "🎵 Ho ho hoo! These quests are slow! 🎵",
                "🎵 Ho ho hoooo, they\'re worth it thooUgh 🎵",
                "🎵 Up on the mountain, click click click 🎵",
                "🎵 Make enough honey to get us sick! 🎵",
                "Yaaaaaay! How merrily indulgent!",
                "That was my rendition of \"Up On The Housetop\". I hope you could tell!",
                "I\'m running out of songs. Good thing we\'re almost done, ho ho!",
                "You have certainly made a Bee Bear proud.",
                "Everyone is so thankful for all the Beesmas joy you\'ve spread throughout this mountain.",
                "Puppy Bee gets so excited now, whenever you and your bees come around.",
                "Black Cub Buddy says it hopes one day it\'ll be adopted by a beekeeper even half as good as you!",
                "Even Festive Bee says you\'ve exceeded her wildest expectations, which are already insanely high!",
                "Yes, EVERYBODY is SOOO thankful, and we ALL agree you\'re simply wonderful! Everyone, except...",
                "Snow Cub Buddy, boooo! But I think it\'s starting to come around...",
                "Yesterday I gave a Blue Backpacker a quest, and Snow Cub Buddy didn\'t even throw a snowball at them.",
                "Snow Cub Buddy HATES Blue Backpackers, whats changed?",
                "Could it be that Snow Cub Buddy is beginning to beelieve in the power of Beesmas?",
                "If you complete one final quest, one totally completable quest,",
                "I think Snow Cub Buddy may change its ways once and for all!"
            }
        }
    };

    if v28.Quest then
        u6 = u6 + 1;
        v28.Quest.Name = "BeeBear21_" .. u6;
        v28.Quest.Expiration = Value;
        v28.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v28);
    local v29 = {
        Quest = {
            DisplayName = "Snow Cub Reformation (5/5)",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 25000000000
                },
                {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 25000000000
                },
                {
                    Type = "Collect Goo",
                    Amount = 2500000000
                },
                {
                    Type = "Collect Goo",
                    Color = "Red",
                    Amount = 750000000
                },
                {
                    Type = "Collect Goo",
                    Color = "Blue",
                    Amount = 750000000
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Conversion Links",
                    Amount = 25000,
                    Description = "Complete 25,000 Honey Conversion Links"
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 64800
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 64800
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 64800
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Planter",
                    Amount = 300,
                    DisplayAsFrom = "Planters"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Candy Planter",
                    Amount = 100,
                    DisplayAsFrom = "Candy Planters"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Tacky Planter",
                    Amount = 100,
                    DisplayAsFrom = "Tacky Planters"
                },
                {
                    Type = "Defeat Puffshrooms",
                    Amount = 1000
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Legendary",
                    Amount = 1
                },
                {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 2500
                },
                {
                    Type = "Use Items",
                    Item = "FieldDice",
                    Amount = 25
                },
                {
                    Type = "Use Items",
                    Item = "SmoothDice",
                    Amount = 10
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Stick Nymph",
                    Amount = 500,
                    DisplayAsFrom = "Stick Nymphs"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Stocking",
                    Amount = 10,
                    DisplayAsFrom = "Brown Bear\'s Stockings"
                },
                {
                    Type = "Use Toy",
                    Toy = "Honeyday Candles",
                    Amount = 5,
                    DescriptionOverride = "Admire Riley Bee\'s Honeyday Candles 5 times."
                },
                {
                    Type = "Use Toy",
                    Toy = "Snow Machine",
                    Amount = 5,
                    DescriptionOverride = "Use Bucko Bee\'s Snow Machine 5 times."
                },
                {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 15
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 1
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Coconut Crab",
                    Amount = 1
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Snowbear",
                    Amount = 500,
                    DisplayAsFrom = "Snowbears"
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 16
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000000000
                }, {
                    Category = "Eggs",
                    Type = "FestivePlanter",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "AtomicTreat",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "BlackBalloon",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Beequip",
                    Type = "Beesmas Tree Hat",
                    Amount = 1,
                    Quality = 0.5
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                }, {
                    Category = "CubBuddy",
                    Type = "Snow",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Ho ho! This is it, everybody. The moment we\'ve all been waiting for!", "The big one, the jolliest job of them all!", "The quest SO BIG that it should finally transform Snow Cub Buddy into a nice cub!!", "It\'s got a little bit of everything festive wrapped up in it.", "It\'ll take a TON of perseverance, and just a hint of Beesmas magic, to complete it", "But I know you can do it! You\'re Bee Bear\'s greatest helper yet!", "So go out there and spread some joy, collect a simply unreasonable amount of stuff", "Purchase a few more quality goods from my generous catalogue", "Wait a ridiculously long time for a whole variety of Planters to grow", "Beat down the biggest Snowbear yet, use those [Snowflakes]", "And save Beesmas once and for all!!! From Snow Cub\'s terrible attitude!" }
        },
        Ongoing = {
            Say = { "There\'s still hope for you, Snow Cub Buddy,", "And for every other lost scoundrel soul out there in this magical world.", "Let the light and love and joy of BEES into your heart, little cub", "And check your self before you wreck yourself!", "Watch as this wonderful beekeeper completes this final ridiculous quest", "Be in awe of their extreme determination in the face of incredible monotony and unending time-sinks", "And change your ways before it\'s too late! OR BEESMAS IS CANCELED FOREVER!" }
        },
        Finish = {
            Say = {
                "Oooh HO HO! Splendid, simply splendid!!",
                "That was a show of beekeeping so talented and determined I could just cry!",
                "You\'ve moved us all with all that pollen and token collecting.",
                "All of us, including Snow Cub Buddy!!!",
                "That\'s right, through a mixture of inducing fear by defeating Snowbears",
                "And inspiring awe through the bond between you and your bees...",
                "Snow Cub Buddy finally believes in the magic of Beesmas and wants to help you spread it even more!",
                "Ignore the suspiciously unnearving smile on it\'s face, that\'s just how it looks.",
                "With Snow Cub Buddy at your side, Beesmas will literally follow you around wherever you go",
                "And everyone will see your Snow Cub and think, \"Wow, that person plays a lot of Bee Swarm Simulator\"",
                "Nice! And with that, I suppose my time here is coming to a close.",
                "I\'ll just hang around until the timer runs out,",
                "Then I\'m off to spread honeyday cheer and great catalogue deals to a different mountain.",
                "I could never thank you enough for all the festive joy you\'ve helped me spread this year!",
                "So thank you, thank you, a thousand million times thank you!!",
                "And keep the magic of Beesmas alive in your heart year-round. Before you know it I\'ll be back!",
                "Keep Snow Cub Buddy in check while I\'m away,",
                "Don\'t let it sense your weakness - remember, YOU\'RE in charge.",
                "Now so long to you and your wonderful bees!",
                "🎄 Farewell, and Merrrrrry MEEERRRYY BEEEEEESMAS!!!!!! 🎄"
            }
        }
    };

    if v29.Quest then
        u6 = u6 + 1;
        v29.Quest.Name = "BeeBear21_" .. u6;
        v29.Quest.Expiration = Value;
        v29.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v29);
    u5:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "Festive Bee and I can move so fast, that it appears like we\'re still standing here when we\'re actually not.", "We\'re just popping in every other millisecond to keep things looking festive!", "Ho ho ho! I\'m delivering thousands of gifts as we speak.", "That\'s the power of Beesmas! As long as you beelieve." }
        }
    });
end;