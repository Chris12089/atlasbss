-- Decompiled with Potassium's decompiler.

local function taskHelpBears(p1) -- Line: 3
    return {
        Type = "Have Items",
        Item = "Xmas2025Tracker",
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
        Item = "Xmas2024GiftBox",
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
    local Value = game.ReplicatedStorage.Xmas2024Deadline.Value;
    u5.DisplayName = "Bee Bear";
    u5.Expiration = Value;
    local u6 = 0;

    local function pushEvent(p7) -- Line: 57
        -- upvalues: u6 (ref), Value (copy), u5 (copy)
        if p7.Quest then
            u6 = u6 + 1;
            p7.Quest.Name = "BeeBear24_" .. u6;
            p7.Quest.Expiration = Value;
            p7.Quest.Theme = "Xmas";
        end;

        u5:AddEvent(p7);
    end;

    local v8 = {
        Quest = {
            DisplayName = "Beesmas Summer Starts",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 2500
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 500
                }, {
                    Type = "Collect Pollen",
                    Tag = "Rake",
                    Amount = 500,
                    Desc = "Collect 500 Pollen with the Rake."
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 1,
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
                "Ho ho hooo! Yes, it\'s me, the magical Bee Bear!",
                "Right on time for this year\'s Beesmas festivities.",
                "I\'ve arrived with Festive Bee, the Cub Buddies, and a metric ton of magical atmospheric coolant!",
                "By the magic of bees, it\'s snowing in July!!!",
                "And with the snow comes so much more...",
                "Like [Presents] to wrap, to give out to our friends.",
                "And decorations to put up, by helping other bears with their quests!",
                "And Hive Skins and Cub Buddies for you to earn through completing MY quests!",
                "Oh yes, ho hooo! Help Bee Bear spread Beesmas cheer, and you will be greatly rewarded!",
                "Every 2 quests you complete, we\'ll wrap up a [Present] for you to hand out.",
                "Exchange those [Presents] with NPCs for special Ornaments to decorate the Beesmas Tree!",
                "If you complete 5 quests, I\'ll also give you [Sticker Planter] and a [Star Jelly]!",
                "A [Sticker Planter] can be planted in flower fields to grow Stickers!!",
                "What\'s a Sticker, you ask? Ho hoo, you don\'t know? That\'s weird.",
                "Stickers are magical little pictures you can stick to your hive!",
                "You can earn them from all SORTS of things. Like gathering leaves, or slaughtering foes!",
                "You can trade them with friends and learn the harsh realities of the free market economy!",
                "Oh ho hooo they\'re as splendid as they are sticky! Stickers™: they\'re here to stay!",
                "Now, let\'s not get ahead of ourselves.",
                "We\'ve so much work to do, and so little time!",
                "To begin Beesmas off right, let\'s participate in a lil questing delight:",
                "Collect 2,500 Red Pollen...",
                "Collect 500 pollen from the Clover Field...",
                "Collect 500 pollen with the Rake (sold in the shop to your right)...",
                "And collect 10 [Snowflake] tokens!",
                "Should be easy. [Snowflakes] are falling all over the flower fields thanks to my coolant!"
            }
        },
        Ongoing = {
            Say = { "\"You can\'t celebrate Beesmas in JULY, are you serious?\"", "\"May as well wait and do it in December!\"", "\"This doesn\'t feel right. It\'s just sad at this point. Why do people even play this game?\"", "Quotes from nasty non-believers, going straight onto the naughty list." }
        },
        Finish = {
            Say = { "🎵 It\'s beginning to look a lot like Beesmas 🎵", "🎵 Summmmmer\'s got to goooo 🎵", "🎵 Even though the dates aren\'t right, 🎵", "🎵 We\'ll believe with all our might 🎵", "🎵 And maaaake itttt snooooow!! 🎵", "Ho ho ho! Yes, it\'s working!", "Climate change to churn out the cheer!", "Good work out there, little one.", "Complete 1 more quest, and I\'ll give you a wrapped-up [Present] to deliver to an NPC of your choice!", "Complete 4 more quests, and I\'ll give you a [Sticker Planter], and a [Star Jelly]!", "And after that, there\'s way better stuff to earn...", "Like the cute little Cub Buddies standing to your left. Or the Wavy Festive Hive Skin we\'re standing on now!", "Don\'t know what any of that stuff is? Don\'t worry!", "Beesmas has just begun - there\'s still time to learn! Ho ho ho!" }
        }
    };

    if v8.Quest then
        u6 = u6 + 1;
        v8.Quest.Name = "BeeBear24_" .. u6;
        v8.Quest.Expiration = Value;
        v8.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v8);
    local v9 = {
        Quest = {
            DisplayName = "Blueberries For Beesmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 10000
                }, {
                    Type = "Collect Pollen",
                    Tag = "Vacuum",
                    Amount = 2500,
                    Desc = "Collect 2,500 Pollen with the Vacuum."
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 5
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blueberry",
                    Amount = 10
                }, {
                    Type = "Use Items",
                    Item = "Blueberry",
                    Amount = 10
                }, {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Eggs",
                        Type = "Blueberry",
                        Amount = 10
                    }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 25000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 5,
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
            Say = { "There\'s no purer love than a bee\'s love for its keeper.", "That\'s why each year, during winter (or whatever other season we feel like)", "We celebrate the bees! Beesmas is a time for giving back to our buzzy buddies!", "BUT it\'s also a time for giving back to ourselves. With [Presents]!", "Complete this quest and I\'ll give you a [Present] to hand out to another character.", "Whoever you like! That\'s right, you\'ll have to pick favorites!", "And when you do, they\'ll give you an Ornament to hand on the Beesmas Tree!", "[Presents] are much too big to give to your bees. They\'re more suited for bears.", "Instead, why not gather some [Blueberries] for your bees? Something they can handle!", "You can find [Blueberries] when gathering in fields with mostly blue flowers.", "Find some and feed them to your bees to show them you care.", "That\'s what Beesmas is all about!" }
        },
        Ongoing = {
            Say = { "[Blueberries] can be found in fields with mostly blue flowers.", "Like the creatively named Blue Flower Field, or the Bamboo Field.", "They can spawn at any time as you\'re gathering, but usually show up when you collect Leaves." }
        },
        Finish = {
            Say = {
                "Oh! Your bees look so well fed!",
                "And what\'s that, you\'ve got 10 [Blueberries] left over? For Festive Bee?",
                "Ho ho ho - don\'t think so! Festive Bee hates [Blueberries].",
                "Oh, for Reindeer Puppy Bee? No way! He\'s already had 10 [Treats] today, don\'t let him fool you.",
                "All for me! Yummm! Much too good for Cub Buddies.",
                "Anyways, while you were out picking berries, Festive Bee was wrapping up this [Present]!",
                "Now that it\'s done, you can hand it out to another bear of your choice.",
                "When you do, they\'ll give you some gifts, including a special Ornament to put on the Beesmas Tree!",
                "Each Ornament hung on the Beesmas Tree will grant you a boost that\'ll last all Beesmas!",
                "Yes, the beauty of the Beesmas Tree will inspire your swarm to work ever harder and harder!",
                "So take this [Present], and deliver it with haste!",
                "Who knows how long this environmental coolant will last - We haven\'t time to waste!",
                "Complete 3 more quests, and I\'ll give you a [Sticker Planter] and [Star Jelly]!"
            }
        }
    };

    if v9.Quest then
        u6 = u6 + 1;
        v9.Quest.Name = "BeeBear24_" .. u6;
        v9.Quest.Expiration = Value;
        v9.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v9);
    local v10 = {
        Quest = {
            DisplayName = "Tis The Season For Stickers",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Spider Field",
                    Amount = 30000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 2
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 100
                }, {
                    Type = "Collect Items",
                    Item = "Snowflake",
                    Amount = 25
                }, {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 5
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "StickersPlaced",
                    Amount = 1,
                    Description = "Stick a Sticker to your Hive 1 time."
                }, {
                    Type = "Give Presents",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Whirligig",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1,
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
                "Festive Bees love nothing more than to prepare gifts for good beekeepers!",
                "My Festive Bees and I work all year long in my workshop to prepare for Beesmas.",
                "But nothing could have prepared us for the demand for Stickers.",
                "On every beekeeper\'s wish list - nothing but Stickers!",
                "But who can blame them, ho ho! They\'re jolly good fun.",
                "And there\'s sooo many kinds!",
                "Some are little drawings of bees and bears, so cute!",
                "Some look like little doodles and swirlies and geometric shapes!",
                "Others are obscure references you\'re probably too young to get.",
                "Yes, sooo many Stickers to collect! Each one special in its own way, ho ho!",
                "To see them, open up your Sticker Book located at the top of your Egg Menu.",
                "The Sticker Book is where you keep your Stickers.",
                "At the top of the Sticker Book is a button that opens the Sticker Index.",
                "The Sticker Index lists almost every Sticker in the game!",
                "Click on a Sticker in the Sticker Index to learn where to obtain it.",
                "How convenient! Ho ho ho!",
                "For this quest, you\'ll need at least 1 Sticker.",
                "Keep an eye out around the map - sometimes they\'re hidden on walls for you to collect!",
                "After you find a Sticker, you\'ll need to stick it to your hive.",
                "This is vital practice for all the Beesmas decorating to come!"
            }
        },
        Ongoing = {
            Say = { "Within each [Snowflake] is a special breeze...", "Activate a [Snowflake] to share that breeze with ALL players in the server!", "It\'ll give you all a brief bonus, a \"buff\", that\'ll slightly speed up your honeymaking.", "How joyfully generous, ho hooo!" }
        },
        Finish = {
            Say = {
                "🎵 Deck the hive with lots of Stickers 🎵",
                "🎵 Fa la la la laaa, la la, la, laaa 🎵",
                "🎵 They\'ll make it look so much sicker 🎵",
                "🎵 Fa la la la laaa, la la, la, laAA~ 🎵",
                "Splendid work! You stuck that Sticker on tight!",
                "But you might want to peel it off later. Why?",
                "Well, for the Sticker Stack, of course!",
                "The Sticker Stack is a special machine located in the 15 Bee Zone.",
                "You can stick 1 of each type of Sticker onto the Sticker Stack. Just 1 of each!",
                "Every time you do, the stacks grows a bit taller!",
                "And more importantly, it grants you a temporary boost that improves with every Sticker stuck to it!",
                "Each Sticker type has a different Stack Boost, which you can see in the Sticker Index.",
                "Every time you activate the Sticker Stack, you receive the Stack Boost of every Sticker you\'ve ever stacked.",
                "+2% Honey From Tokens here, +1% Red Pollen There... it all adds up!",
                "And the Sticker Stack boost lasts longer depending on how many Stickers you\'ve stacked, too!",
                "Ho ho ho. Sounds quite complicated, but it\'s simple, really:",
                "Collect 1 of every Sticker to add to the Sticker Stack and you\'ll be making more honey than ever!",
                "Now let\'s get back to Beesmas business.",
                "Complete 2 more quests, and I\'ll give you a [Sticker Planter] and a [Star Jelly]!",
                "And after that, another 5 quests for a [Wavy Festive Hive Skin]...",
                "And after THAT, another 5 quests for a Cub Buddy (or [Cub Buddy Voucher] if you already have a Cub Buddy)!",
                "So much to earn, and so little time!"
            }
        }
    };

    if v10.Quest then
        u6 = u6 + 1;
        v10.Quest.Name = "BeeBear24_" .. u6;
        v10.Quest.Expiration = Value;
        v10.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v10);
    local v11 = {
        Quest = {
            DisplayName = "Festive Fundraising",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 100000
                }, {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 100000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 50
                }, {
                    Type = "Collect Tokens",
                    Tag = "Moon Charm",
                    Amount = 10
                }, {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Eggs",
                        Type = "MoonCharm",
                        Amount = 20
                    }
                }, {
                    Type = "Use Toy",
                    Toy = "Honey Wreath",
                    Amount = 2,
                    DescriptionOverride = "Admire Black Bear\'s Honey Wreath 2 times."
                }, {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 500000
                }, {
                    Category = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 1,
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
            Say = {
                "July, August, December, January - What\'s the difference? Time is just a concept.",
                "Beesmas is a FEELING, a joy, a spirit! That can overcome us at any moment.",
                "Especially whenever little ol\' Bee Bear is running low on [Gingerbread Bears].",
                "That\'s why I\'ve brought back this: Bee Bear\'s Catalog!",
                "You can open it by clicking on the [Gingerbread Bear] timer on the right side of your screen.",
                "In there you will find a plethora of deals up for purchase. Truly magical offers!",
                "But you can\'t buy them with honey or Robux, silly. That wouldn\'t be very merry.",
                "In the land of Beesmas, we use [Gingerbread Bears] and [Snowflakes] as money!",
                "And Bee Bear is running low on funds. Spent a fortune on all that environmental coolant...",
                "And even more bribing away the EPA, ho hoo!",
                "So please, be a good helper and buy some stuff from my catalog.",
                "The deals are a steal! And it\'s for a good cause!",
                "Oh, and grab me some [Moon Charms] from Fireflies while you\'re at it.",
                "Pretty pleeease. Tis the season for giving after all."
            }
        },
        Ongoing = {
            Say = { "How do I do it? How do I offer such low low prices in my catalog?", "Through a bit of Beesmas magic, a dash of vertical integration, and a lot of economies of scale.", "Be sure to take advantage of my offers while they\'re there.", "Bee Swarm is an unforgiving grind, and the catalog is a sweet little shortcut!" }
        },
        Finish = {
            Say = { "That\'s the spirit! The spirit of spending!", "Every last [Gingerbread Bear] and [Snowflake] spent on my catalog", "Goes right back into funding Beesmas!", "And you may as well spend those [Snowflakes], because when Beesmas is over, they all melt anyways!", "Through the magic of bees, and the funding of you, ANYTHING is possible.", "Festive Bee, quickly, wrap up a [Present] for our new customer.", "You\'ve earned it! Give this to whomever you like to brighten their day.", "But return soon: just 1 more quest and you\'ll earn a [Sticker Planter] and [Star Jelly]!" }
        }
    };

    if v11.Quest then
        u6 = u6 + 1;
        v11.Quest.Name = "BeeBear24_" .. u6;
        v11.Quest.Expiration = Value;
        v11.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v11);
    local v12 = {
        Quest = {
            DisplayName = "Wrapping Up The Sticker Planter",
            Tasks = { {
                    Type = "Convert Pollen",
                    AtHive = true,
                    Amount = 500000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Strawberry Field",
                    Amount = 250000
                }, {
                    Type = "Collect Nectar",
                    Amount = 3600
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Rounds",
                    Amount = 10,
                    Description = "Complete 10 Rounds of the Retro Swarm Challenge.",
                    Tag = { "ClassicEvent", "RoundsCompleted" }
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Slime",
                    Amount = 50
                }, {
                    Type = "Collect Tokens",
                    Tag = "Brick",
                    Amount = 250
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 3,
                    Description = "Collect 3 Stickers (without Trading).",
                    Tag = { "Stickers", "AnyReceived" },
                    SubtractTag = { "Stickers", "ReceivedBySource", "Trade" }
                } },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "PaperPlanter",
                    Amount = 1,
                    IgnoreCap = true
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1000000
                }, {
                    Category = "Eggs",
                    Type = "StickerPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1
                } }
        },
        Start = {
            Say = {
                "A Planter is sort like a Beesmas gift. You unwrap them to reveal secret gifts inside!",
                "One of those gifts is always Nectar! Which grants a boost to your honeymaking for a while.",
                "But just like with Beesmas gifts, you have to be patient with Planters. They take a while to grow.",
                "But they\'re worth it, oh yes! Ho ho! Especially [Sticker Planters].",
                "They contain lots of goodies, including Stickers! You\'ll see.",
                "Your [Sticker Planter] is nearly done, but it\'s missing one key ingredient...",
                "[Bricks]! Yes, little plastic [Bricks]! A toybox staple.",
                "And there\'s only one place in all of Bee Swarm Simulator to get [Bricks]...",
                "The Retro Swarm Challenge! Ho ho hoo! That\'s right, there\'s even more stuff to learn about.",
                "This game\'s a merry little convoluted mess.",
                "To get to the Retro Swarm Challenge, take a trip through the purple portal made of bricks.",
                "You can find it past the Stump Field in the 10 Bee Zone, on the way to Dapper Bear\'s Shop.",
                "There\'s a suspicious R6 Robloxian sitting on top of it, probably naughty if I had to guess.",
                "Once inside the portal, you\'ll team up with up to 3 other beekeepers to play a special game!",
                "You\'ll defend your hives from waves of old-school Roblox enemies: Slimes and Zombies!",
                "And as you do, they\'ll drop some [Bricks] for you. How nostalgic!",
                "Those slippery Slimes think they can stop Beesmas. That\'s because they don\'t have a brain.",
                "Everyone knows the magic of Beesmas is the strongest force in the whole universe!",
                "Go knock some [Bricks] out of those baddies! Show them your merry might!",
                "And you\'ll earn yourself a [Sticker Planter] and [Star Jelly], alright!"
            }
        },
        Ongoing = {
            Say = { "[Bricks] are ONLY obtained through the Retro Swarm Challenge.", "Part of the Classic Event, but now it\'s here to stay. Hooray!", "It\'s a round-based wave defense minigame in which you slaughter Slimes and Zombies. How jolly!", "To get there, enter the purple portal, beyond the Stump Field in the 10 Bee Zone.", "Go on then, go spread some festively forceful cheer and get those [Bricks]!" }
        },
        Finish = {
            Say = {
                "🎵 Jingle [Bricks].. 🎵",
                "🎵 Jingle [Bricks]... 🎵",
                "🎵 Jingle all the way~ 🎵",
                "🎵 Oh what fun it is to cut up 🎵",
                "🎵 Slimes and make them pay, HEY! 🎵",
                "🎵 Jingle [Bricks].. 🎵",
                "🎵 Jingle [Bricks]... 🎵",
                "🎵 Jingle all the way 🎵",
                "🎵 Purchase the Illumina 🎵",
                "🎵 And get ready to slay! 🎵",
                "Ho ho ho hoo! You slashed those Slimes to smithereens!",
                "And for that, you\'ve earned 2 very special things...",
                "First, a [Sticker Planter]!",
                "Plant it in a field and let it grow. Then pop it open and let it snow!",
                "They ALWAYS spawn a Rare Puffshroom, or better, so maybe hold onto that thing for a future quest *wink*",
                "And for your second reward, a [Star Jelly]!!!",
                "Use it to transform one of your bees into a random Gifted Bee!",
                "Every bee is a gift, but Gifted Bees are the best gifts of all!",
                "They collect more, convert more, and grant a bonus to your entire hive!",
                "Ho ho ho, now you\'re really good to go!",
                "But this is just the beginning... the Honeydays are about to heat up big time.",
                "If you complete 5 more quests, I\'ll give you what\'s behind me",
                "The [Wavy Festive Hive Skin]!",
                "Hive Skins are special Stickers that can transform the look of your hive.",
                "Stick this one to your hive, and it\'ll look 100% more merry!",
                "Festive Bee designed it herself. And she\'s very sensitive, so act excited!"
            }
        }
    };

    if v12.Quest then
        u6 = u6 + 1;
        v12.Quest.Name = "BeeBear24_" .. u6;
        v12.Quest.Expiration = Value;
        v12.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v12);
    local v13 = {
        Quest = {
            DisplayName = "Beesmas Boosting",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 300000
                }, {
                    Type = "Collect Pollen",
                    Tag = "Bee Gather",
                    Amount = 300000,
                    Desc = "Collect 300,000 Pollen from Bee Gathering."
                }, {
                    Type = "Collect Tokens",
                    Tag = "Boost",
                    Amount = 300
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "FieldBoostStacks",
                    Amount = 10,
                    Description = "Apply 10 Stacks of Field Boosts."
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Times",
                    Tag = "StickerStackActivations",
                    Amount = 3,
                    Description = "Activate the Sticker Stack 3 Times."
                }, {
                    Type = "Give Presents",
                    Amount = 2
                }, {
                    Type = "Use Toy",
                    Toy = "Gingerbread House",
                    Amount = 1,
                    DescriptionOverride = "Check Mother Bear\'s Gingerbread House."
                }, {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Rubber Duck",
                        Amount = 1
                    }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1500000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 1,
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
                "Beesmas is the PERFECT time of year for boosting!",
                "Why? I\'m telling you why!",
                "As you help bears complete their Beesmas quests, you\'ll unlock many useful decorations.",
                "And once you unlock enough of them, you\'ll be able to open Gift Boxes around the map.",
                "Inside those Gift Boxes you\'ll find sooo many useful gizmos and gadgets to speed up your farming!",
                "Between all that, and Beesmas Tree Ornament buffs,",
                "Honeyday Honeymaking is much more efficient than the boring old regular grind.",
                "Now, why not try doing a boost?",
                "The recipe for a perfect boost has certain key ingredients...",
                "Obviously, you need to activate a Field Boost, which you get from the Field Booster machines, or [Field Dice].",
                "Then you activate your Sticker Stack, and charge up with magical Sticker power.",
                "Then, on top of that, use items like [Oils], [Enzymes], [Snowflakes] and Extracts.",
                "Oh, and you can\'t forget the Nectars! Harvest those Planters for even more buffs!",
                "Each buff you stack compounds together for magically insane multipliers! Ho ho hoo!",
                "THAT\'S the secret to speedy honeymaking.",
                "For this quest, you\'ll need to experience a Beesmas Boost yourself!",
                "Oh - and you\'ll need to find me a [Rubber Duck Sticker]. That\'s also essential."
            }
        },
        Ongoing = {
            Say = { "Field Boosts are 15 minute buffs that increase the pollen you collect in a specific field by 100% (or more!)", "You can obtain Field Boost stacks from using [Field Dice], which chooses a field at random.", "But [Field Dice] can be hard to find, and pricey to craft... That\'s where Field Boosters come in!", "Field Boosters are magic machines that grant Field Boosts to random fields for free, once every 45 minutes.", "If you want to make honey fast, you should use them as much as possible!", "You can find one in the 25 Bee Zone, one in the Red HQ, and one in the Blue HQ." }
        },
        Finish = {
            Say = { "That sensation you feel: that\'s the magical thrill of BOOSTING!", "Combining Field Boosts with the Sticker Stack, and Nectars, and Extracts, and so much more", "That\'s the secret to successful honeymaking, ho hooo!", "And the only way to make substantial progress in a reasonable amount of time.", "With your boosting complete, another [Present] is ready!", "Complete 4 more quests, and the [Wavy Festive Hive Skin] will be ready as well." }
        }
    };

    if v13.Quest then
        u6 = u6 + 1;
        v13.Quest.Name = "BeeBear24_" .. u6;
        v13.Quest.Expiration = Value;
        v13.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v13);
    local v14 = {
        Quest = {
            DisplayName = "Teamwork Makes The Dream Work",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 1000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 200000
                }, {
                    Type = "Collect Pollen",
                    Tag = "Movement Collection",
                    Amount = 100000,
                    Desc = "Collect 100,000 Pollen with your Boots."
                }, {
                    Type = "Match Pairs",
                    Amount = 10
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 10
                }, {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 3
                }, {
                    Type = "Use Toy",
                    Toy = "Honey Wreath",
                    Amount = 3,
                    DescriptionOverride = "Admire Black Bear\'s Honey Wreath 3 times."
                }, {
                    Type = "Collect Items",
                    Item = "SoftWax",
                    Amount = 3
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 1,
                    Description = "Discard a Sticker.",
                    Tag = { "Stickers", "Discarded", "All" }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Eggs",
                        Type = "SoftWax",
                        Amount = 5
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Simple Sun",
                        Amount = 1
                    }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Honeysuckle",
                    Amount = 20,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 2
                } }
        },
        Start = {
            Say = { "Being the magical Bee Bear is such a joy! But it\'s also a HUGE responsibility.", "It\'s my duty to make Beesmas truly special for every bee, bear and beekeeper in the entire world.", "And while my magic is potent: I can\'t do it all. That\'s why I\'m so thankful for you and your bees!", "For example, I can make it snow in the middle of summer, sure...", "But I can\'t collect pollen with my boots like you can. Ho ho, oh no.", "My precious paws need to breath. Can\'t stand wearing anything on my feet.", "And while I might able to able to fly at over 25,000 MPH...", "I could NEVER match pairs in the Memory Match minigame. That\'s some genius level stuff!", "And, sure, I\'m capable of telepathically communicating with the great Bubble Bee Man in the sky...", "But only YOU are capable of collecting Stickers and keeping them in a Sticker Book!", "That\'s why we NEED each other.", "Through the power of teamwork, we can make this Beesmas truly special!" }
        },
        Ongoing = {
            Say = { "Me, my bees, and the Cub Buddies. We work as a team to spread Honeyday joy!", "And you\'re part of that team too! Our newest recruit.", "Some might say, our weakest link. Not me, oh no, I\'d never.", "But Festive Bee tells it how it is, ho ho!", "Keep completing these quests, spread that cheer, and prove her wrong!" }
        },
        Finish = {
            Say = { "🎵 O come, all Beekeepers 🎵", "🎵 Joyful and triuumphant 🎵", "🎵 O come ye, o come yee, to Bee Swarm Siiim~ 🎵", "🎵 Come finish my quests, to wrap up those [Presents] 🎵", "🎵 O come let us wrap [Presents].. 🎵", "🎵 O come let us wrap [Presents]... 🎵", "🎵 O coOme let us wrap [Presents], 🎵", "🎵 Until we get bored!🎵", "(That won\'t be happening, ho hoo)", "Splendid work, little one!", "Just 3 more quests until the [Wavy Festive Hive Skin] is ready!", "And after that, sooo much more to earn!" }
        }
    };

    if v14.Quest then
        u6 = u6 + 1;
        v14.Quest.Name = "BeeBear24_" .. u6;
        v14.Quest.Expiration = Value;
        v14.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v14);
    local v15 = {
        Quest = {
            DisplayName = "The Scoop On Stickers",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Tag = "Super-Scooper",
                    Amount = 250000,
                    Desc = "Collect 250,000 Pollen with the Super-Scooper."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Scooper",
                    Amount = 25000,
                    Desc = "Collect 25,000 Pollen with the Scooper."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Haste BuffStacks",
                    Amount = 250,
                    Description = "Collect 250 Stacks of Haste."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 1,
                    Description = "Find a Sticker Hidden on Surfaces around the Map.",
                    Tag = { "Stickers", "HiddenFound", "All" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "StickerPrinterUses",
                    Amount = 1,
                    Description = "Use the Sticker Printer 1 Time."
                },
                {
                    Type = "Give Presents",
                    Amount = 3
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Stocking",
                    Amount = 5,
                    DisplayAsFrom = "Brown Bear\'s Stockings"
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Green Check Mark", "Green Plus Sign" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Standing Caterpillar", "Colorful Buttons" }
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 3,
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
            Say = { "Where did the Stickers come from? Not even I know, and I\'m magic!", "I think Doodle Cub Buddy knows, but it can\'t talk. So we\'ll never know.", "But Stickers are everywhere, obtained through so many things, and stuck on SO much stuff.", "Each collector tool has a chance to find a Sticker in it\'s image. Makes the ol\' Scooper more useful!", "And there\'s one way to get Stickers that\'s even more magical than the rest...", "The Sticker Printer! Oh yes, ho ho ho!", "Stick an egg in that bad boy and it\'ll spin, spin, spin.", "Then it\'ll print out a random sticker! You never know which one you\'ll get.", "It can be quite thrilling...", "Apparently it\'s limited to 1 egg per hour to \"temper gambling tendencies\". Booo! That\'s not very merry.", "Anyways, for this next [Present], I\'ll need you to give it a whirl!" }
        },
        Ongoing = {
            Say = { "Not everyone cares about decorating, and that\'s sad...", "But even if you don\'t care about that kind of stuff, Stickers will surely come in handy!", "They\'ll power up your Sticker Stack, and can be traded away for items with more utility.", "For example, for Beequips! Neat little accessories you can stick to your bees to increase their stats!", "And every good beekeeper cares about stats, ho ho! Min-maxxing is what this game is all about!" }
        },
        Finish = {
            Say = { "What\'d you get from the Sticker Printer???", "I know - you got the joy of spinning! It comes free with every use.", "Wonderous work, little one. This untimely Beesmas is truly coming together!", "Now give me those Stickers and I\'ll give you another [Present].", "Another [Present] means another happy NPC, and another Ornament!", "With each Ornament on the tree, your farming will get faster and faster.", "And that Beesmas Tree is truly starting to fill out now! Ho ho ho, how glorious.", "Just 2 more quests to go until your [Wavy Festive Hive Skin] is ready!" }
        }
    };

    if v15.Quest then
        u6 = u6 + 1;
        v15.Quest.Name = "BeeBear24_" .. u6;
        v15.Quest.Expiration = Value;
        v15.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v15);
    local v16 = {
        Quest = {
            DisplayName = "Beesmas Beat Em Up",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 2500000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 1000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Zombie",
                    Amount = 100,
                    DisplayAsFrom = "Zombies"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Mondo Chick",
                    Amount = 25,
                    DisplayAsFrom = "the Mondo Chick"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowbear",
                    Amount = 25,
                    DisplayAsFrom = "Snowbears"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Spider",
                    Amount = 25,
                    DisplayAsFrom = "Spiders"
                }, {
                    Type = "Collect Items",
                    Item = "Stinger",
                    Amount = 20
                }, {
                    Type = "Use Items",
                    Item = "Stinger",
                    Amount = 10
                }, {
                    Type = "Defeat Snowbear",
                    Amount = 5
                }, {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Cop And Robber", "Theatrical Intruder", "Interrobang Block", "Evil Pig", "Tough Potato" }
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Red X", "Doodle S" }
                    }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 2
                } }
        },
        Start = {
            Say = { "The bees are our most precious friends. And they\'re also our bodyguards.", "Without them, Beesmas would be ruined by naughty meanie-heads like Spiders and the Mondo Chick.", "Bees do the dirty work of subdueing mobs so that us bears can keep our hands clean for the festivities!", "Just one more reason why we celebrate the bees each Beesmas.", "Oh, have you seen?", "Our good friend Panda Bear has put up a Snowbear for the bees to beat up!", "A way to train them to take on even the grouchiest scrouges.", "For this next quest, why not put your bees\' battling skills to the test?", "Give them a wonderful workout! Toughen em up!", "I mean, just look at my bees. Festive and Puppy Bee, they\'re so puny.", "They\'re only good for looking cute and eating treats.", "It\'s up to YOUR macho bees to save Beesmas!" }
        },
        Ongoing = {
            Say = { "So many naughty critters, just slowing us down!", "We\'re simply trying to put up decorations and wrap [Presents] and they just keep physically assaulting us. WHY?", "Because they\'re sad little scrouges, who never saw the light... and never can...", "They don\'t believe in the magic of Beesmas. They are truly, eternally, lost." }
        },
        Finish = {
            Say = { "🎵 Frosty the Snowbear 🎵", "🎵 Is a very naughty bloke 🎵", "🎵 Wears a black top hat 🎵", "🎵 While his snowballs splat 🎵", "🎵 And freeze up all his foes! 🎵", "But your bees put a quick end to that, ho ho!", "Fantastic work. Beesmas is saved, for now.", "That means we can KEEP. ON. QUESTING! Ho ho Hooray!", "And your [Wavy Festive Hive Skin] is nearly finished! Just 1 more quest to go.", "Festive Bee\'s been working overtime on that one...", "Your bees defend us while my bees do manual labor. We all have our own Beesmas burdens." }
        }
    };

    if v16.Quest then
        u6 = u6 + 1;
        v16.Quest.Name = "BeeBear24_" .. u6;
        v16.Quest.Expiration = Value;
        v16.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v16);
    local v17 = {
        Quest = {
            DisplayName = "Walkin\' In A Wavy Wonderland",
            Xmas = true,
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 5000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Hub Field",
                    Amount = 500000
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 7200
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Conversion Links",
                    Amount = 1000,
                    Description = "Complete 1,000 Honey Conversion Links"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Sticker Sprout",
                    Amount = 5,
                    DisplayAsFrom = "Sticker Sprouts"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Festive Gift",
                    Amount = 50,
                    DisplayAsFrom = "Festive Gifts"
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 1,
                    Description = "Receive a Sticker through Trading.",
                    Tag = { "Stickers", "ReceivedBySource", "Trade" }
                },
                {
                    Type = "Craft Ingredients",
                    Amount = 25
                },
                {
                    Type = "Give Presents",
                    Amount = 5
                },
                {
                    Type = "Use Toy",
                    Toy = "Gingerbread House",
                    Amount = 2,
                    DescriptionOverride = "Check Mother Bear\'s Gingerbread House 2 times."
                },
                {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 8
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Desperate Booth", "Orphan Dog", "Pizza Delivery Man", "Built Ship", "Grey Shape Companion" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Baseball Swing", "Launching Rocket", "Giraffe" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Purple Pointed Critter", "Orange Leg Critter", "Round Green Critter", "Flying Magenta Critter", "Blue Triangle Critter" }
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000000
                }, {
                    Category = "Sticker",
                    Type = "Wavy Festive Hive Skin",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "We\'re on our 10th quest! And I\'m SOOO proud and thankful for your help so far.", "But Festive Bee isn\'t that impressed just yet.", "If you want that [Wavy Festive Hive Skin], you\'ve got to win her over.", "It\'s designed in her likeness, after all. She could DMCA you, ho ho! And she would.", "So I\'ve prepared an extra special, extra challenging quest just for you...", "One that will surely prove to Festive Bee that you\'re Bee Bear\'s worthiest helper!", "At least I hope so. She has incredibly high standards. That\'s why I trust her in my workshop!", "You\'ll probably be spending a good amount of time in the Hive Hub for this one.", "Trading for Stickers is practically the only way to complete these quests going forward!", "And you\'ll definitely need the Sticker Sprout that spawns once every 3 hours in the Hub Field.", "Good luck, little one! Put forth your best efforts!", "Remember that Festive Bee is watching you closely... judging your every move..." }
        },
        Ongoing = {
            Say = { "Can\'t find a specific Sticker? Just look it up in your Sticker Index!", "There\'s a button in your Sticker Book that\'ll show you each Sticker type, and explain where they\'re obtained.", "But it might not be that helpful, ho ho hoo. Cause most Stickers are obtained with a hefty amount of RNG!", "Trading - that\'s the way to go.", "Everyone needs different Stickers for these quests, so work together and swap Stickers to get them done!" }
        },
        Finish = {
            Say = { "By golly you\'ve done it! You\'ve blown us all away!", "Even Festive Bee was impressed by all the junk you just did!", "And now she\'s willing to give you this: the [Wavy Festive Hive Skin]!", "Stick this to your hive, and it\'ll miraculously transform...", "It\'ll look all wiggly and red and green. Not the most festive looking per se, but you get the gist!", "These are ONLY available during Beesmas, one per account, so they\'re quite valuable.", "Don\'t get tricked out there by a naughty scammer! Know what it\'s worth, and think before you trade it.", "Now, shall we continue? There\'s so many more [Presents] to wrap", "And, more importantly, a Cub Buddy (or market equivalent [Cub Buddy Voucher]) to earn!", "If you complete 5 more quests, it\'ll be all yours!", "Just look at these little fellas. They\'re too precious to pass up on." }
        }
    };

    if v17.Quest then
        u6 = u6 + 1;
        v17.Quest.Name = "BeeBear24_" .. u6;
        v17.Quest.Expiration = Value;
        v17.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v17);
    local v18 = {
        Quest = {
            DisplayName = "Festive Flower Fun",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 4000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Rose Field",
                    Amount = 4000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 2000000
                }, {
                    Type = "Collect Goo",
                    Zone = "Sunflower Field",
                    Amount = 250000
                }, {
                    Type = "Collect Pollen",
                    Tag = "Clippers",
                    Amount = 200000,
                    Desc = "Collect 200,000 Pollen with the Clippers."
                }, {
                    Type = "Collect Pollen",
                    Tag = "Scissors",
                    Amount = 400000,
                    Desc = "Collect 400,000 Pollen with the Scissors."
                }, {
                    Type = "Collect Tokens",
                    Tag = "Brick Bloom",
                    Amount = 1000,
                    DisplayAsFrom = "Brick Blooms"
                }, {
                    Type = "Collect Items",
                    Item = "Neonberry",
                    Amount = 10
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "HoneysuckleUses",
                    Amount = 10,
                    Description = "Use 10 Honeysuckles"
                }, {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 3,
                        Type = { "Small White Daisy", "Small Pink Tulip", "Small Dandelion", "Small Tickseed" }
                    }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 15000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                } }
        },
        Start = {
            Say = {
                "Normally at this time of year, the weather is warm, and the sun is bright.",
                "Flowers bloom naturally, and plants thrive in the heat!",
                "But by the magic of environmental coolants and chlorofluorocarbons, we\'ve altered the climate and made it SNOW!",
                "Snow in July!! Truly a Beesmas miracle!",
                "And yet, the flowers are still growing. Somehow they haven\'t frozen over and lost their petals...",
                "How can that be? Well, ho ho hoo, that\'s a Bee Bear\'s secret!",
                "Just be thankful that I\'m magical and I know what I\'m doing. This could have gone REALLY bad!",
                "For this next quest, you\'ll need to do a bunch of festively flower-themed tasks.",
                "Like using [Honeysuckles]!",
                "Turn them on in your Egg Menu and they\'ll automatically be used when your bag becomes full.",
                "They cause your bees to instantly convert Pollen into Honey! What a time saver!",
                "But they\'re kind of hard to get. Planters in flower-themed fields grant them, and you can win them in Memory Matches.",
                "They\'re also obtainable through the Retro Swarm Challenge",
                "And even the Robo Bear Challenge, if you\'re a no-lifer that far into the game.",
                "Now, are you ready to begin earning that Cub Buddy?",
                "Well ramp up that Beesmas spirit and get ready to spread obnoxious amounts of joy and cheer!",
                "Every quest from now on will require more and more effort. I hope you haven\'t begun losing faith!",
                "You can do it - that Cub Buddy is good as yours!",
                "You can do anything, so long as you bee-lieve!"
            }
        },
        Ongoing = {
            Say = { "\"Bee Bear, dear Bee Bear, will Beesmas always be this way?\"", "\"Will it return in December? Next summer? Will it ever return at all?", "Shhh, little one, there\'s no time for such questions!", "You\'ve got quests to do, Stickers to collect, and flowers to cut!", "Beesmas is about living in the magic of the moment, with your bees.", "It\'s here now, and that\'s all that matters!", "We\'ll think about next year when my magical chemical coolant starts running out and the snow starts melting." }
        },
        Finish = {
            Say = { "🎵 Have a Holly, Jolly, Beesmas! 🎵", "🎵 It\'s come \'round quick this year 🎵", "🎵 See the flowers grow 🎵", "🎵 Even though it snows 🎵", "🎵 In this changing atmosphere! 🎵", "Ho hoo! These are joyfully unprecedented times for sure.", "Great work collecting those flower Stickers. I\'ll be taking those now, thank you!", "Complete 4 more quests and that Cub Buddy is all yours!", "(Or a tradable [Cub Buddy Voucher] if you already have a Cub Buddy. One Cub per account.)" }
        }
    };

    if v18.Quest then
        u6 = u6 + 1;
        v18.Quest.Name = "BeeBear24_" .. u6;
        v18.Quest.Expiration = Value;
        v18.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v18);
    local v19 = {
        Quest = {
            DisplayName = "Beesmas Bee-leaf-er",
            Tasks = {
                {
                    Type = "Collect Goo",
                    Amount = 1000000
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Epic Bee",
                    Amount = 1000000,
                    Desc = "Collect 1,000,000 Pollen with Epic Bees."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Focus BuffStacks",
                    Amount = 400,
                    Description = "Collect 400 Stacks of Focus."
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Amount = 1
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Leaves",
                    Amount = 50,
                    DisplayAsFrom = true
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 200,
                    DisplayAsFrom = "Sprouts"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Stocking",
                    Amount = 5,
                    DisplayAsFrom = "Brown Bear\'s Stockings"
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 5,
                    Description = "Discard 5 Stickers.",
                    Tag = { "Stickers", "Discarded", "All" }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 5,
                        Type = { "Elliptic Leaf", "Cunate Leaf", "Lyrate Leaf", "Lanceolate Leaf", "Cordate Leaf", "Hastate Leaf", "Rhomboid Leaf", "Spatulate Leaf" }
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 20000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 3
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
            Say = { "Cub Buddies love frolicing in fields while you and your bees are busy collecting pollen.", "They do a little work, sure, but they aren\'t, like, essential or anything.", "But their cute little faces, and silly little dances, bring us so much joy that they\'re worth it!", "Plus, they never stop working, even if they work slowly. They\'re always ready to collect tokens!", "That comes in handy when collecting [Snowflakes] or from Sprouts.", "But they won\'t help you with collecting from Leaves.", "To collect a token from Leaves, you need to gather pollen near it.", "And Cub Buddies don\'t know how to use scoopers, or any tools.", "For this quest, YOU\'LL have to collect tokens from Leaves. And do other leaf-related things.", "Why? Ho hoo. Because it\'s Beesmas, and Beesmas is all about be-LEAF-ing in the magic of bees. Duh!" }
        },
        Ongoing = {
            Say = { "Did you hold onto that [Sticker Planter] I gave you a while back? Ho ho ho, I sure hope so.", "When you harvest a fully grown [Sticker Planter], it ALWAYS spawns a Rare Puffshroom, or rarer!", "That will surely come in handy for this quest.", "If you already used it, well, just find a friend who still has one!", "And if you have no friends who have one, then I guess you\'ll just have to find a Rare Puffshroom the old-fashioned way." }
        },
        Finish = {
            Say = { "Bee-leaf in the magic of Beesmas! That\'s what makes it REAL!", "If you stop believing in Beesmas, it all just fades away. Bee Bear too! Oh ho ho no!", "But I don\'t have to worry about that, because you\'re the truest believer of all.", "Splendid work. You believed so hard that you manefested this [Present]!", "Quickly, go give it to someone whose losing faith!", "Then complete just 3 more quests to earn that Cub Buddy / [Cub Buddy Voucher]." }
        }
    };

    if v19.Quest then
        u6 = u6 + 1;
        v19.Quest.Name = "BeeBear24_" .. u6;
        v19.Quest.Expiration = Value;
        v19.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v19);
    local v20 = {
        Quest = {
            DisplayName = "The Season for Giving",
            Tasks = { {
                    Type = "Make Honey",
                    Amount = 30000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mountain Top Field",
                    Amount = 5000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Hub Field",
                    Amount = 1000000
                }, {
                    Type = "Collect Pollen",
                    Tag = "Bee Gather",
                    Amount = 10000000,
                    Desc = "Collect 10,000,000 Pollen from Bee Gathering."
                }, {
                    Type = "Complete Quests",
                    Pool = "Polar Bear",
                    Amount = 5
                }, {
                    Type = "Share Jelly Beans",
                    Amount = 25
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 5,
                    Description = "Donate 5 Stickers to the Public Sticker Board.",
                    Tag = { "Stickers", "PublicBoardDonos", "All" }
                }, {
                    Type = "Use Toy",
                    Toy = "Beesmas Feast",
                    Amount = 3,
                    DescriptionOverride = "Dig in to Polar Bear\'s Beesmas Feast 3 times."
                }, {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Pyramid", "Tiny House", "Simple Mountain" },
                        Amount = { 3, 3, 5 }
                    }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 150
                }, {
                    Category = "Eggs",
                    Type = "LoadedDice",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RedExtract",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "BlueExtract",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                } }
        },
        Start = {
            Say = { "Tis the season for giving. That\'s why you\'ve been giving me so many Stickers.", "But you can\'t just give to one person, especially the mascot of the season himself...", "Say, for this quest, why not give something to my dear, sweet cousin Polar Bear?", "Magic runs in our family! I\'ve been gifted with immortality, and he\'s been gifted with cooking skills!", "Polar Bear slaves away on the stove 24/7, cooking magical meals for all you hungry beekeepers.", "The least we can do is complete his quests!", "And while you\'re at it, why not give back to the other, less fortunate beekeepers?", "Hop into the Hive Hub and stick some trash Stickers on the Public Sticker Board. They\'re not picky.", "And give them some Jelly Beans while you\'re at it, will ya? It\'s Beesmas for goodness sake!", "If the Cub Buddies can give out gifts all year, SURELY you can give some too." }
        },
        Ongoing = {
            Say = { "Reindeer Puppy Bee\'s Beequip grants him special powers!", "They cause his nose, and his tennis ball, to glow! And make his Fetch ability grants a Capacity bonus, ho ho!", "They also teach him the Focus ability. Wow!", "Truthfully, without the antlers, this un-gifted Puppy Bee\'s not very remarkable at all.", "Anyways, go spend some time with Polar Bear. He deserves it!" }
        },
        Finish = {
            Say = { "🎵 Here comes Polar Bear, here comes Polar Bear 🎵", "🎵 Turning up that flame 🎵", "🎵 Cooking up those bugs and stuff 🎵", "🎵 That you\'ve mercilessly slain ~ 🎵", "🎵 Choppin\', spicin\', stirrin\', slicin\', all throughout the night 🎵", "🎵 So get ready to eat that feast 🎵", "🎵 Cause Polar Bear cooks it up right! 🎵", "Ho hooo! He sure does, doesn\'t he?", "Marvelous work out there! What a grand show of generosity!", "Nearly as generous as a Cub Buddy... Which can be yours, if you complete just 2 more quests." }
        }
    };

    if v20.Quest then
        u6 = u6 + 1;
        v20.Quest.Name = "BeeBear24_" .. u6;
        v20.Quest.Expiration = Value;
        v20.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v20);
    local v21 = {
        Quest = {
            DisplayName = "Rain, Rain, Snow Away!",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 10000000
                },
                {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 10000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 10000000
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Rare Bee",
                    Amount = 10000000,
                    Desc = "Collect 10,000,000 Pollen with Rare Bees."
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Mondo Chick",
                    Amount = 100,
                    DisplayAsFrom = "Mondo Chick"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Honeystorm",
                    Amount = 100,
                    DisplayAsFrom = "Honeystorms"
                },
                {
                    Type = "Pop Bubbles",
                    Amount = 100
                },
                {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 11
                },
                {
                    Type = "Collect Items",
                    Item = "CloudVial",
                    Amount = 20
                },
                {
                    Type = "Use Toy",
                    Toy = "Samovar",
                    Amount = 2,
                    DescriptionOverride = "Use Dapper Bear\'s Samovar 2 times."
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Yellow Umbrella",
                        Amount = 3
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Simple Cloud", "Grey Raining Cloud" },
                        Amount = { 5, 1 }
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 75000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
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
                } }
        },
        Start = {
            Say = {
                "Snow in the summertime, rainbow Sprouts, and the offers in my catalog...",
                "All examples of incredible miracles brought to life by pure Honeyday Magic!",
                "They\'re evidence that anything is possible, as long as you bee-lieve...",
                "When times are rough and gloomy, and you\'re feeling like you want to give up",
                "Just remember the bees, and how they always persevere. Even when they\'re sad, they just keep working!",
                "No concept of work-life balance! Just constantly grinding away.",
                "Isn\'t that right, Reindeer Puppy Bee?",
                "...",
                "Not the best example. All he does is play. Spoiled pup.",
                "But you get the point. Bees never stop.",
                "Ho ho, yes, even when the skies are dreary. When it\'s pouring rain...",
                "When you\'re trying to get some peace and quiet and the Mondo Chick spawns and just won\'t shut up...",
                "When you\'re just trying to farm and Windy Bee flings you into the stratosphere...",
                "When you\'re tasked with collecting yet another obscure Sticker to give to some lazy NPC...",
                "When you\'re on your 3rd hour in the Hive Hub, desperately trying to trade that Red X for a Yellow Umbrella...",
                "When your quests seem impossible to complete, as if Onett didn\'t consider how long they\'d take at all...",
                "Just bee-lieve in the magic of Beesmas with all your might, and sure enough, they\'ll be done!"
            }
        },
        Ongoing = {
            Say = { "You think Beesmas quests are bad? Dapper Bear\'s quests are even HARDER!", "Ho ho hoo, popping Puffshrooms and harvesting Planters non-stop.", "But you\'ve got to do them if you want to unlock [Beequip Case Slots].", "Truthfully he could ask you to do anything at all cause he\'s got a monopoly on those things.", "Just let me know if he ever asks you to pop a Mythic Puffshroom...", "I\'ll put him straight on the naughty list!" }
        },
        Finish = {
            Say = { "Splendid, just splendid! Even though you had sooo much to do,", "You bee-lieved in your bees, and, by the great Bubble Bee Man in the sky, made it through!", "With all these [Gingerbread Bears], [Snowflakes], and Stickers you\'ve given me...", "My powers are ramping up to full capacity! And Beesmas is really getting into gear!", "Just 1 more quest to go, now, and I should have enough to bring your Cub Buddy to life!", "(Or [Cub Buddy Voucher], if you already have a Cub Buddy. Those take a lot of power to print too.)", "For now, take this [Present]! And get another Ornament up on that tree!" }
        }
    };

    if v21.Quest then
        u6 = u6 + 1;
        v21.Quest.Name = "BeeBear24_" .. u6;
        v21.Quest.Expiration = Value;
        v21.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v21);
    local v24 = {
        Quest = {
            DisplayName = "Here Comes Cub Buddy",
            Tasks = {
                {
                    Type = "Collect Goo",
                    Amount = 25000000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Hive Hub",
                    Amount = 500000
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "FieldBoostStacks",
                    Amount = 100,
                    Description = "Apply 100 Stacks of Field Boosts."
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 500
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Sticker Sprout",
                    Amount = 25,
                    DisplayAsFrom = "Sticker Sprouts"
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Rounds",
                    Amount = 25,
                    Description = "Complete 25 Rounds of the Retro Swarm Challenge.",
                    Tag = { "ClassicEvent", "RoundsCompleted" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 25,
                    Description = "Collect 25 Stickers (without Trading).",
                    Tag = { "Stickers", "AnyReceived" },
                    SubtractTag = { "Stickers", "ReceivedBySource", "Trade" }
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 9
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 2,
                        Type = { "Thumbs Up Hand", "Peace Sign Hand" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 2,
                        Type = { "Orange Swirled Marble", "Blue And Green Marble", "Yellow Swirled Marble" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Sitting Green Shirt Bear",
                        Amount = 1
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Diamond Cluster",
                        Amoun = 1
                    }
                }
            },

            Rewards = function(p22) -- Line: 1853, Name: Rewards
                local v23 = { {
                        Category = "Honey",
                        Amount = 100000000
                    }, {
                        Category = "Eggs",
                        Type = "Ticket",
                        Amount = 25
                    }, {
                        Category = "Eggs",
                        Type = "SuperSmoothie",
                        Amount = 1,
                        IgnoreCap = true
                    }, {
                        Category = "Eggs",
                        Type = "GingerbreadBear",
                        Amount = 5
                    } };

                if require(game.ReplicatedStorage.ItemPackages).PlayerHas({
                    Category = "CubBuddy",
                    Type = "Black"
                }, p22) then
                    table.insert(v23, {
                        Category = "Sticker",
                        Type = "Cub Buddy Voucher",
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
            Say = { "Do you want to know a secret?", "I\'m barely a bear at all! Genetically, I\'m 50% eternal divine spirit, 50% bee, and only, like, 7% bear.", "That\'s more than 100% but you get the point.", "And you want to know another secret?", "A Cub Buddy isn\'t even a baby bear at all... Ho ho, that\'s right. They\'re something more special.", "Cub Buddies are delightful automotons, robotic toys, built in my workshop!", "Festive Bee knows all about it. Her tiny wings assembled each and every last one.", "A Cub Buddy doesn\'t eat, and it doesn\'t run on batteries.", "Instead, they\'re powered by pure Honeyday MAGIC! And that\'s where you come in.", "Without you beekeepers completing my quests, and purchasing goods from my catalog", "There wouldn\'t be enough magic to keep the Cub Buddies alive! Noooooo!", "So nows your chance, little one, to bring one to life yourself!", "Complete this quest, and a Cub Buddy (or voucher) will be ready for you!!!" }
        },
        Ongoing = {
            Say = { "Vouchers are a splendid new invention!", "They replace the gamepasses of ol\', but have a similar function.", "They\'re special Stickers that can be redeemed once per account", "When redeemed, they grant a permanent perk. Like unlocking the Cub Buddy, or Bear Bee!", "There\'s also one that grants x2 Bee Gather Amount, and one that grants x2 Honeymaking Speed.", "These used to be paywalled, locked away by Robux!", "Now every girl and boy can obtain them freely, by trading away their hard earned Stickers.", "Just remember, time itself is a precious resource, ho ho ho. Trade wisely!" }
        },
        Finish = {
            Say = {
                "🎵 OooooOOooohh... 🎵",
                "🎵 I don\'t want a lot of Beesmas... 🎵",
                "🎵 Just a couple Stickers, please... 🎵",
                "🎵 I don\'t care about your honey 🎵",
                "🎵 You can give it to the bees... 🎵",
                "🎵 All I wants for it to SNOW 🎵",
                "🎵 Though winter passed long ago... 🎵",
                "🎵 Make my wish come trrrururuuruuuuuuue ~ 🎵",
                "🎵 All I want for Beesmas... 🎵",
                "🎵 Is YOUUU! Toooo, Beeee-lieve Baabbeyy! 🎵",
                "🎵 I might have you gathering pollen... 🎵",
                "🎵 Touching tokens endlessly 🎵",
                "🎵 I might have you catching [Snowflakes] 🎵",
                "🎵 Decorating Beesmas Trees... 🎵",
                "🎵 I know it might not feel right 🎵",
                "🎵 Beesmas as a summer plight (?) ... 🎵",
                "🎵 But at least it\'s stuff to doooOOoo 🎵",
                "🎵 All I want for Beesmas... 🎵",
                "Is for YOU to take this Cub Buddy!",
                "I may not be able to hit high notes like Mariah, but just like her I get what I want.",
                "And my Beesmas wish came true! Thanks to YOU!!",
                "You and your bees brought so much cheer and joy that a Cub Buddy has sprung to life!",
                "Fueled by the Honeyday magic that YOU manefested. It\'s a Beesmas miracle!",
                "From here on out, it\'ll be YOUR little helper (or the helper of whoever you trade it to).",
                "Grabbing Tokens, making gifts, and looking cute as a button.",
                "But wait. There\'s MORE!",
                "That\'s right, summertime Beesmas questing NEVER ends! It\'s like a sick joke, but merrier!",
                "It may be unseasonal, maybe even absurd, to continue on with the festivities well into September.",
                "Mere months before the rest of the world gets festive...",
                "But that\'s the magic of BEESMAS!!! It\'s ridiculous, inexcusable, and it is what it is!",
                "So when you\'re ready, come back for more.",
                "Cause there\'s a Limited Edition [Doodle Cub Buddy Skin™] in store!!!"
            }
        }
    };

    if v24.Quest then
        u6 = u6 + 1;
        v24.Quest.Name = "BeeBear24_" .. u6;
        v24.Quest.Expiration = Value;
        v24.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v24);
    local v25 = {
        Quest = {
            DisplayName = "Doodle Cub Creation (1/5)",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 250000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 25000000
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Pine Tree Forest Boost BuffStacks",
                    Amount = 5,
                    Description = "Apply 5 Stacks of Pine Tree Forest Boost."
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Cub Buddy",
                    Amount = 100,
                    DisplayAsFrom = "Cub Buddy"
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 5,
                    Description = "Find 5 Hidden Stickers on a Surfaces around the map.",
                    Tag = { "Stickers", "HiddenFound", "All" }
                },
                {
                    Type = "Give Presents",
                    Amount = 8
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 10
                },
                {
                    Type = "Use Toy",
                    Toy = "Gingerbread House",
                    Amount = 1,
                    DescriptionOverride = "Check Mother Bear\'s Gingerbread House."
                },
                {
                    Type = "Use Toy",
                    Toy = "Onett\'s Lid Art",
                    Amount = 2,
                    DescriptionOverride = "Gander at Onett\'s Lid Art 2 times."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 10,
                    Description = "Discard 10 Stickers.",
                    Tag = { "Stickers", "Discarded", "All" }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Yellow Hi", "Green SELL" },
                        Amount = { 3, 2 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Bomber Bee Bear", "Panicked Science Bear" },
                        Amount = { 2, 3 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Drooping Stubborn Bee", "Wobbly Looker Bee", "Round Rascal Bee" }
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1000000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 100,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "WhiteBalloon",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Cub Buddies are one of my proudest creations. Right behind waterproof stockings, and the [Beequip Case].", "But the Doodle Cub Buddy is my craftiest creation yet! It\'s entirely made of paper.", "Biodegradable, ho hoo! To offset the carbon footprint of all that coolant I\'ve been pumping into the air.", "And while most of materials are quite cheap, we\'ll need to make a MAGIC ink.", "And that requires a hefty dose of Beesmas spirit, and a ridiculous amount of Stickers.", "Yes, yes, we\'ll condense down those Stickers into a potent brew. Then scribble up your Doodle Cub to bring it to life!", "It won\'t be easy, oh no noo. But we all BELIEVE in you!", "For each remaining quest completed, I\'ll give you another [Present] to deliver!", "And if you complete all 5 quests, the Doodle Cub Buddy will spring to life!" }
        },
        Ongoing = {
            Say = { "Every year, I bring a new Cub Buddy Skin to this mountain!", "It\'s such a joy returning and seeing the Cub Skins of yesteryear stroll by.", "They\'re precious reminders of eras past. And also, incredibly good stores of value.", "You see, my Cub Buddy Skins are LIMITED. That means no new ones will ever be created!", "The laws of supply and demand dictate that their value can ONLY go up.", "...", "Maybe. I\'m not an economist. I\'m just a magical Bee Bear, ho hoo!" }
        },
        Finish = {
            Say = { "OOh there you are! And right on time.", "Not to alarm you, but... oh no...", "My coolant... it\'s running low! And my magic meter, it\'s running low too!", "We haven\'t much time left to finish your Doodle Cub Buddy!", "But by completing this quest you\'ve restored some of my strength, and bought Beesmas some time, for now.", "Phew!", "Just 4 more quests left, and the [Doodle Cub Buddy Skin] will be ready.", "Hurry, hurry! Before everything melts away!" }
        }
    };

    if v25.Quest then
        u6 = u6 + 1;
        v25.Quest.Name = "BeeBear24_" .. u6;
        v25.Quest.Expiration = Value;
        v25.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v25);
    local v26 = {
        Quest = {
            DisplayName = "Doodle Cub Creation (2/5)",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Tag = "Bomb",
                    Amount = 500000000,
                    Desc = "Collect 500,000,000 Pollen with Bombs."
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Mixed Brick Field",
                    Amount = 50000000,
                    Challenge = true
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Bomb",
                    Amount = 1000
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 14400
                },
                {
                    Type = "Use Items",
                    Item = "HardWax",
                    Amount = 5
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Snowbear",
                    Amount = 250,
                    DisplayAsFrom = true
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 10,
                    Description = "Donate 10 Stickers to the Public Sticker Board.",
                    Tag = { "Stickers", "PublicBoardDonos", "All" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 25,
                    Description = "Collect 25 Stickers (without Trading).",
                    Tag = { "Stickers", "AnyReceived" },
                    SubtractTag = { "Stickers", "ReceivedBySource", "Trade" }
                },
                {
                    Type = "Use Toy",
                    Toy = "Beesmas Feast",
                    Amount = 3,
                    DescriptionOverride = "Dig in to Polar Bear\'s Beesmas Feast 3 times."
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 4,
                        Type = { "Rake", "Scooper", "Vacuum", "Clippers", "Scissors" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Uplooking Bear",
                        Amount = 3
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 2,
                        Type = { "Round Green Critter", "Flying Magenta Critter", "Blue Triangle Critter", "Purple Pointed Critter", "Orange Leg Critter" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Atom Symbol",
                        Amount = 1
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 50
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Trading is easy! It\'s just like gifting, but more formal, and with fewer surprises.", "When you give a [Present] to a bear, they give you an Ornament. See - that\'s trading!", "And gifting is GIVING. And giving - that\'s what Beesmas is all about! Ho ho ho ho!", "You give me Stickers, and I give you stuff like [Tickets] and [Presents]. See - that\'s trading too!", "Beesmas IS ALL trading! Don\'t you see? Open your eyes!", "So fortunate are we that trading has been added to Bee Swarm Simulator.", "Now the Honeydays are even more special, more pure, more highly condensed with giving.", "And every time someone gives and spreads that cheer, I grow a little more powerful", "And with more power, I can make stronger and stronger Cub Buddies", "So keep on giving, keep on trading, and before you know it, your Doodle Cub Buddy will be ready!" }
        },
        Ongoing = {
            Say = { "My quests work a little differently this year, ho ho.", "I\'m asking every beekeeper for slightly different Stickers. Why?", "That\'s a Bee Bear\'s Secret! Ho ho ho!", "...", "Well actually, it\'s to force you all to trade.", "Because trading is giving, and giving is magic!" }
        },
        Finish = {
            Say = { "Marvelous work!!! You\'re a natural barterer.", "Every trade is an opportunity to spread cheer - the movement of goods", "The exchanging of capital - that\'s where the magic of Beesmas is born!", "That\'s why bees are always making honey. Honey is money and money is capital!", "They know what\'s up.", "And you know what else is up?", "OUR TIME! Oh ho ho nooo! Or, almost...", "I\'m using all my strength to fight off the summer! To keep this planet unnaturally cold!", "You can\'t tell, but I\'m flying around at the speed of light, faster than your eye can see", "Grabbing ice off meteors and dropping it into the ocean.", "But I can\'t do this forever! And we haven\'t finished your Doodle Cub Buddy!", "Quickly, make haste, we\'ve still got 3 more quests to do before summertime Beesmas is complete!" }
        }
    };

    if v26.Quest then
        u6 = u6 + 1;
        v26.Quest.Name = "BeeBear24_" .. u6;
        v26.Quest.Expiration = Value;
        v26.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v26);
    local v27 = {
        Quest = {
            DisplayName = "Doodle Cub Creation (3/5)",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Zone = "Mountain Top Field",
                    Amount = 1000000000
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Legendary Bee",
                    Amount = 750000000,
                    Desc = "Collect 750,000,000 Pollen with Legendary Bees."
                },
                {
                    Type = "Use Items",
                    Item = "SmoothDice",
                    Amount = 10
                },
                {
                    Type = "Catch Falling Beesmas Lights",
                    Amount = 25
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Tag = "StickerStackActivations",
                    Amount = 5,
                    Description = "Activate your Sticker Stack Boost 5 times."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 3,
                    Description = "Collect 3 Stickers found by one of your Bees while Gathering.",
                    Tag = { "Stickers", "ReceivedBySource", "Found By Bee" }
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 3
                },
                {
                    Type = "Use Toy",
                    Toy = "Samovar",
                    Amount = 3,
                    DescriptionOverride = "Use Dapper Bear\'s Samovar 3 times."
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Baseball Swing", "Red Palm Hand", "Orange Green Tri Deco", "Orange Step Array" },
                        Amount = { 5, 5, 2, 2 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Rhubarb",
                        Amount = 4
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 3,
                        Type = { "Yellow Right Arrow", "Yellow Left Arrow" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Eighth Note",
                        Amount = 2
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Diamond Cluster",
                        Amount = 1
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5000000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 75
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Doodle Cub Buddy is a little sloppy, a little imperfect. Just like you!", "Yes, we\'ve all got wiggly, scribbly lines about us in some way. That\'s what makes us special!", "The Honeydays are for spending time with those we love, and cherishing them despite their quirks.", "Even though Doodle Cub Buddy\'s eyes are all wonky, I still love it!", "Just as I love all the bees, with their messed up faces, looking like they were drawn by a 4 year old.", "And those Stickers you gather for me! Sloppy reminders that things don\'t have to look perfect", "To be valuable. As long as you believe...", "...", "In... keeping things messy?", "I\'ve lost my train of thought. Ho ho ho ho!", "The point is, we\'ve ALL got a little Doodle Cub Buddy in us.", "Finish 3 more quests, and unleash that Doodle Cub Buddy onto the world!" }
        },
        Ongoing = {
            Say = { "Bees have keen eyes and can see things we can\'t see.", "Well, I can see them, because I\'m part bee, but you can\'t see them.", "That\'s why certain Stickers can only be found by specific bees, when gathering in specific fields.", "Check the Sticker Index to find which ones.", "Sometimes a certain type of bee has to be feeling a certain way to find something.", "Spending time in fields the bees love, or hate, can change their moods.", "Pay attention to the little emotion bubbles they display when you enter a field.", "That will surely come in handy! Ho ho ho!" }
        },
        Finish = {
            Say = { "🎵 I\'mmmm dreamining 🎵", "🎵 Oh a whiiiiite Beesmas 🎵", "🎵 Though December passed long ago... 🎵", "🎵 It\'s a little tougher, to bee-lieve in Summer... 🎵", "🎵 But by Beesmas magic, make it so! 🎵", "Ho ho ho ho hooo! Look, everyone!", "The beekeeper somehow got all those Stickers I asked for! Now THAT\'S a real Beesmas miracle.", "I know it seems like a lot to ask for, but it\'s the only way to bring your Doodle Cub Buddy to life!", "And you can\'t take THIS Doodle Cub Buddy. That\'s mine. It\'s there for display.", "You\'ll need to earn yours the hard way!", "For now, take this [Present] we\'ve just finished wrapping.", "After that, just 2 more quests. They\'re a doozy though!" }
        }
    };

    if v27.Quest then
        u6 = u6 + 1;
        v27.Quest.Name = "BeeBear24_" .. u6;
        v27.Quest.Expiration = Value;
        v27.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v27);
    local v28 = {
        Quest = {
            DisplayName = "Doodle Cub Creation (4/5)",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Tag = "Epic Bee",
                    Amount = 1000000000,
                    Desc = "Collect 1,000,000,000 Pollen with Epic Bees."
                },
                {
                    Type = "Collect Goo",
                    Zone = "Rose Field",
                    Amount = 100000000
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Collect Red Pollen",
                    Amount = 1
                },
                {
                    Type = "Use Items",
                    Item = "RedExtract",
                    Amount = 10
                },
                {
                    Type = "Catch Mythic Meteors",
                    Amount = 50
                },
                {
                    Type = "Share Jelly Beans",
                    Amount = 50
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Scorpion",
                    Amount = 20
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Robo Party Blessing BuffStacks",
                    Amount = 100,
                    Description = "Collect 100 Stacks of Robo Party Blessing."
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Festive Gift",
                    Amount = 100,
                    DisplayAsFrom = "Festive Gifts"
                },
                {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 14
                },
                {
                    Type = "Use Toy",
                    Toy = "Gingerbread House",
                    Amount = 3,
                    DescriptionOverride = "Check Mother Bear\'s Gingerbread House 3 times."
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Doodle S", "Wishbone", "Shocked Hive Slot" },
                        Amount = { 4, 4, 1 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 2,
                        Type = { "Yellow Swirled Marble", "Orange Swirled Marble", "Blue And Green Marble" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 2,
                        Type = { "Satisfying Nectar Icon", "Refreshing Nectar Icon", "Motivating Nectar Icon", "Invigorating Nectar Icon", "Comforting Nectar Icon" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Hourglass",
                        Amount = 1
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 100
                }, {
                    Category = "Eggs",
                    Type = "StickerPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoboPass",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Oh dear! Oh golly! All my magical, climate altering chemicals have run out!", "My methane, my micro-plastics, my hydrofluorocarbons - ALL GONE!", "That means summertime Beesmas is running on pure Honeyday magic alone...", "And that\'s ONLY generated through your belief in me, and my quests!", "Oh no no no, it\'s too soon. TOO SOON!", "But we should have just enough time to scribble up your Doodle Cub.", "Festive Bee\'s already done all the papercrafting and glue-sticking.", "All that\'s left is for you to collect a ridiculous menagerie of random Stickers", "And to give them to me with haste!", "Oh, and to purchase more bundles from my insanely low-priced catalog!", "Yes yes, that\'s the ONLY way we can string this untimely Beesmas along any further.", "Bubble Bee Man in the sky, have mercy on us! Lend us your strength and push just a little longer!", "My little helper has just 2 quests to go!" }
        },
        Ongoing = {
            Say = { "Doodle Cub Buddies are a bit flimsy. Don\'t get them wet!", "We spent all our funding last Beesmas on those Peppermint Robo Cubs.", "[Cogs] and Candycanes are expensive, so now we have to cut back.", "Cardboard, cardstock, and glue sticks. That\'s all we can afford.", "But with enough magic, and Stickers, that\'s all we\'ll need! Ho hoo!" }
        },
        Finish = {
            Say = { "Just in time! The Beesmas Tree is starting to wilt!", "But by completing this quest, I think you\'ve bought it a bit more life.", "Now there\'s just 1 MORE quest to complete before summer Beesmas fully satisfies", "And your Doodle Cub Buddy will be ready to join your jolly little Bee Swarm family.", "Festive Bee, prepare those markers!", "Cub Buddies, get ready to scribble!", "Puppy Bee, don\'t bite those Stickers!", "Get ready, everyone, for the final quest!!!" }
        }
    };

    if v28.Quest then
        u6 = u6 + 1;
        v28.Quest.Name = "BeeBear24_" .. u6;
        v28.Quest.Expiration = Value;
        v28.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v28);
    local v29 = {
        Quest = {
            DisplayName = "Doodle Cub Creation (5/5)",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Tag = "Tool",
                    Amount = 5000000000,
                    Desc = "Collect 5,000,000,000 Pollen with your Collector."
                },
                {
                    Type = "Collect Goo",
                    Color = "Red",
                    Amount = 250000000
                },
                {
                    Type = "Collect Goo",
                    Color = "Blue",
                    Amount = 250000000
                },
                {
                    Type = "Collect Items",
                    Item = "GingerbreadBear",
                    Amount = 25
                },
                {
                    Type = "Collect Items",
                    Item = "StarJelly",
                    Amount = 5
                },
                {
                    Type = "Use Items",
                    Item = "BlueExtract",
                    Amount = 10
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "NectarCondenserUses",
                    Amount = 2,
                    Description = "Use the Nectar Condenser 2 times."
                },
                {
                    Type = "Craft Ingredients",
                    Amount = 50
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 50,
                    Description = "Collect 50 Stickers (without Trading).",
                    Tag = { "Stickers", "AnyReceived" },
                    SubtractTag = { "Stickers", "ReceivedBySource", "Trade" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 25,
                    Description = "Donate 25 Stickers to the Public Sticker Board.",
                    Tag = { "Stickers", "PublicBoardDonos", "All" }
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Party Mechsquito",
                    Amount = 50
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 1000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Brick Bloom",
                    Amount = 2500,
                    DisplayAsFrom = "Brick Blooms"
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Colorful Buttons",
                        Amount = 1
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Yellow Sticky Hand",
                        Amount = 1
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Diamond Trim", "Cyan Decorative Border" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Black Star", "Cyan Star", "Shining Star" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Shy Brown Bear", "Sitting Mother Bear" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Aries Star Sign", "Taurus Star Sign", "Gemini Star Sign", "Cancer Star Sign", "Leo Star Sign", "Virgo Star Sign", "Libra Star Sign", "Scorpio Star Sign", "Sagittarius Star Sign", "Capricorn Star Sign", "Aquarius Star Sign", "Pisces Star Sign" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Shining Halo",
                        Amount = 1
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 25000000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 100
                }, {
                    Category = "Eggs",
                    Type = "FestivePlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SuperSmoothie",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                }, {
                    Category = "Sticker",
                    Type = "Doodle Cub Skin",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "They said it couldn\'t happen. That is shouldn\'t happen.", "That Beesmas in July, August, and September, would be an affront to nature.", "That it would feel too weird, too out of place. Embarassing, really.", "And by golly, they may have had a point...", "But reasonable points mean NOTHING in the face of magic.", "Belief is innately illogical! And magical entities like myself can not be reasoned with.", "So here we are, at our FINAL quest, despite all odds.", "You\'ve spread so much joy and participated in so many festivities!", "And now it\'s time for it all to pay off.", "Complete this final quest, and the [Doodle Cub Buddy Skin] will be yours!", "It will be a challenge, but don\'t faulter or despair.", "By the sunk-cost-fallacy of all the Stickers you\'ve already given me, you\'re nearly there!" }
        },
        Ongoing = {
            Say = { "Half the Stickers you collect for me are shredded up and boiled down into magical ink.", "The other half, I send Festive Bee to trade them away in the Hive Hub.", "Where do you think I get all the stock for my catalog, silly??", "Beesmas is 50% magic and 50% capitalism. And 100% WORTH IT!", "Finish this final quest to obtain that Doodle Cub Buddy and see for yourself!" }
        },
        Finish = {
            Say = {
                "🎵 Ding dong, ding dong 🎵",
                "🎵 Ding dong ding dong ~ 🎵",
                "🎵 Ding dong 🎵",
                "🎵    Ding Dong 🎵",
                "🎵        ding dong.. 🎵",
                "🎵           Ding Dong... 🎵",
                "🎵 Joy to the bees 🎵",
                "🎵 It\'s finally doone 🎵",
                "🎵 All 20 quests completeee! 🎵",
                "🎵 Despite the summer suuuun 🎵",
                "🎵 We had our festive fuuun 🎵",
                "🎵 Collecting Stickers like these 🎵",
                "🎵 While spending time with our bees 🎵",
                "🎵 And doodling up our Cub Buddiesss ~ 🎵",
                "Ho ho hOOO HOOOOOOOOOO! Simply splendiferous!!!",
                "You\'ve saved summertime Beesmas and completed every last of my quests!",
                "You are, without a doubt, Bee Bear\'s specialest little helper!",
                "And you\'ve proven yourself worthy of this: the [Doodle Cub Buddy Skin]!",
                "This cardstock cub will be your loyal companion, from now until forever!",
                "That is, unless, you trade it away! Ho hoo!",
                "Which you might do, because they\'re EXTREMELY rare and valuable. Not many people are as dedicated as you!",
                "We\'ve held off the summer just long enough. My coolants are out, and my magic grows weak...",
                "Unfortunately Beesmas must come to an end, for now...",
                "And it probably won\'t return in December or January because, well, that\'s just a few months away.",
                "My Festive Bees and I need time to restock the workshop, ho ho.",
                "But we\'ll be back, someday, somehow. As long as beekeepers like you continue to BELIEVE.",
                "For now, have fun with the Doodle Cub!",
                "And if you\'re not quite burned out of Beesmas, there\'s still a bit more to do before the snow melts away...",
                "Keep helping other bears with their decorations, and decorating that Beesmas Tree.",
                "And when all that\'s done, look towards the sky...",
                "There\'s a magical man / bee up there who might be waiting for you!",
                "So for now, so long and farewell",
                "Thank you for all those Stickers, and for all the joy you\'ve spread!",
                "Until next time, stay festive!",
                "Merrrrrrry Beesmasssss! Gooodbyeeeee!"
            }
        }
    };

    if v29.Quest then
        u6 = u6 + 1;
        v29.Quest.Name = "BeeBear24_" .. u6;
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