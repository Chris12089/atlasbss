-- Decompiled with Potassium's decompiler.

local function taskHelpBears(p1) -- Line: 3
    return {
        Type = "Have Items",
        Item = "Xmas2020Tracker",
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
        Item = "Xmas2020GiftBox",
        Amount = p2,
        DescriptionOverride = "Open " .. p2 .. " " .. v3 .. " around the map."
    };
end;

local function taskPurchaseBundles(p4) -- Line: 31
    return {
        Type = "Purchase Bee Bear\'s Catalog Items",
        Amount = p4
    };
end;

return function(u5) -- Line: 52, Name: init
    local Value = game.ReplicatedStorage.Xmas2020Deadline.Value;
    u5.DisplayName = "Bee Bear";
    u5.Expiration = Value;

    local function pushEvent(p6) -- Line: 64
        -- upvalues: u5 (copy)
        if p6.Quest then
            p6.Quest.Theme = "Xmas";
        end;

        u5:AddEvent(p6);
    end;

    local v7 = {
        Quest = {
            Name = "Beesmas Beequips",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 1000
                }, {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 1000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BeequipCase",
                    Amount = 1
                }, {
                    Category = "Beequip",
                    Type = "Elf Cap",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Ho ho ho! Yes, it\'s time!", "It\'s Beesmas! The most magical honeyday of the year!", "It\'s a time for appreciating our bees, and everything they do for us!", "A time for giving gifts, and receiving gifts too.", "This year, I\'ve got the perfect gift for you and your bees!", "The [Beequip Case]! Oh ho ho ho! What\'s that, you ask? Well..", "As a beekeeper, you wear all sorts of equipment. Hats, bags, and more. Why shouldn\'t your BEES do the same?", "Well, this year they CAN! Just look at Puppy Bee, with that red nose! So festively fashionable!", "With the [Beequip Case], you can give BEEs EQUIPment to hold - or as I like to call it, Beequipment! Ho ho!", "And if you help me prepare for Beesmas, I\'ve got a special [Beequip Case] just for you.", "There\'s so much to do, and Beesmas is approaching fast!", "So let\'s not delay: Collect 1000 Red Pollen, 1000 White Pollen...", "And collect 5 [Snowflake] Tokens! It\'s winter, so [Snowflakes] are falling all over the flower fields!" }
        },
        Ongoing = {
            Say = { "Hurry, hurry! Your bees have been so good this year, they deserve Beequips.", "Complete my quest, and it\'ll be time to dress them up!" }
        },
        Finish = {
            Say = { "Ho ho! You\'ve done it!", "Quickly, Festive Bee - fetch that [Beequip Case]. The beekeeper has earned it!", "With this [Beequip Case], you\'ll be able to equip certain items to your bees.", "Beequips can have many effects: they can chance a bee\'s stats, grant bonuses to your entire hive...", "And even teach your bees new abilities!", "To get you started, I\'ll give you an [Elf Cap] to test out.", "Currently, your [Beequip Case] can only hold 5 Beequips at a time.", "That means you can only equip 5 Beequips to your bees at once!", "But if you find extra Beequips that can\'t fit in your case, just check the Beequip Storage to your right.", "Now, let\'s make haste! There\'s more to do and so little time!", "And so, so many more special rewards for you to earn! Ho ho ho ho!" }
        }
    };

    if v7.Quest then
        v7.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v7);
    local v8 = {
        Quest = {
            Name = "Bee Bear 2020 2",
            DisplayName = "Bee Bear\'s Catalog",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 5000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 5000
                }, {
                    Type = "Use Toy",
                    Toy = "Honey Wreath",
                    Amount = 2,
                    DescriptionOverride = "Admire Black Bear\'s Honey Wreath 2 times."
                }, {
                    Type = "Equip Beequips",
                    Amount = 1
                }, {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 15000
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
            Say = {
                "Beesmas is about the joy bees bring to our lives!",
                "It\'s also about the healthy stimulation of cash into our economy, generated by people purchasing gifts!",
                "That\'s why this year, I\'ve brought along something special: Bee Bear\'s Catalog!",
                "In here, you can purchase a variety of useful items. But not with Honey!",
                "Oh ho ho oh no, I only accept the most merry of currencies: [Gingerbread Bears] and [Snowflakes]!",
                "See, Gingerbread Cub here isn\'t just standing around to be cute!",
                "His job is to entice you into purchasing the Gingerbread Cub Pack from my catalog! I pay him by the hour, ho ho!",
                "By completing my quests, and by helping other Bears around the map prepare for Beesmas...",
                "You can earn yourself enough [Gingerbread Bears] to purchase a Gingerbread Cub Buddy of your own! And more!",
                "First, why not help Black Bear with his Honey Wreath? Oh ho... poor Black Bear just can\'t seem to get it right.",
                "If you do, I\'ve got some special rewards for you...",
                "Now, collect 5000 White pollen, 5000 pollen from the Clover Field.",
                "Admire Black Bear\'s Honey Wreath 2 times.",
                "Equip 1 Beequip to your bee - the [Elf Cap] I gave you should do!",
                "And purchase 1 offer in my Catalog! Just click the little [Gingerbread Bear] icon on the right of your screen."
            }
        },
        Ongoing = {
            Say = { "Black Bear has been such a good, good bear this year.", "But being well behaved doesn\'t mean you\'ve got talent, ho ho ho!" }
        },
        Finish = {
            Say = { "🎵 Deck the Bees with hats and trinkets 🎵", "🎵 Fa la la la laaa, la laa laa laa 🎵", "🎵 Collect snow to purchase Beequips 🎵", "🎵 Fa la la la laaa, la laa laa laa 🎵", "Good work, little one! Now you\'re getting into the groove of Beesmas!", "Whats that? How does Bee Bear keep his catalog prices so so low, you ask?", "Ho ho! With Beesmas Magic of course!", "And the loving labor of my hive of Festive Bees. All work and no pay, ho ho!", "If you complete just 13 more of my quests, I\'ll give you a [Festive Bee] of your own!", "(Or 500 Tickets if you already have one, ho ho)", "But that\'s for later: For now, here\'s your reward:", "A [Present]! Ho ho, but it\'s not for you - not really!", "Deliver this [Present] to a bear of your choice to make their Beesmas truly magical.", "If you do, I\'m sure they\'ll have something in return to give to you.", "Now go, go! Deliver the [Present], then return to Bee Bear for more winter wonder work!" }
        }
    };

    if v8.Quest then
        v8.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v8);
    local v9 = {
        Quest = {
            Name = "Bee Bear 2020 3",
            DisplayName = "Beesmas Unboxing Begins",
            Xmas = true,
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 2000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 10
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 3
                },
                {
                    Type = "Give Presents",
                    Amount = 1
                },
                {
                    Type = "Have Items",
                    Amount = 1,
                    Item = "Xmas2020GiftBox",
                    DescriptionOverride = "Open " .. 1 .. " Gift Box around the map."
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 30000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Delivering [Presents] is all fine and good. But opening presents is even better!", "And if you help enough bears decorate the map for Beesmas...", "You\'ll be able to open Gift Boxes I\'ve hidden just for you all around the map!", "Ho ho ho. But you better not open them until you help those bears!", "Bee Bear is always watching, and so is you know who...", "You wouldn\'t want to end up on his naughty list! Ho ho!", "Collect 2000 Blue pollen...", "Collect 10 [Snowflake] tokens...", "Defeat 3 Spiders...", "Deliver 1 [Present] to a character of your choice...", "And open 1 Gift Box - AFTER you help 3 bears prepare for Beesmas." }
        },
        Ongoing = {
            Say = { "Oh, we\'re so, so far behind...", "The bears will all need your help if we\'re going to save Beesmas this year.", "Quickly, go talk to each one and see what they need." }
        },
        Finish = {
            Say = { "Oh, how magical! You\'ve brought joy to so many bears already - and you\'ve gotten some joy in return!", "But you know what would bring you even more joy? A bigger [Beequip Case]!", "Complete just 2 more of my quests, and I\'ll double the size from 5 slots to 8!", "And complete 12 more of my quests, and you\'ll earn yourself that Festive Bee / market equivalent ticket reward!" }
        }
    };

    if v9.Quest then
        v9.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v9);
    local v10 = {
        Quest = {
            Name = "Bee Bear 2020 4",
            DisplayName = "Search In The Stockings",
            Xmas = true,
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 50000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 30000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Strawberry Field",
                    Amount = 30000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Stocking",
                    Amount = 8,
                    DisplayAsFrom = "Brown Bear\'s Stockings"
                },
                {
                    Type = "Equip Beequips",
                    Amount = 3
                },
                {
                    Type = "Have Items",
                    Amount = 2,
                    Item = "Xmas2020GiftBox",
                    DescriptionOverride = "Open " .. 2 .. " Gift Boxes around the map."
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 75000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 25,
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
            Say = { "Little cubs and bees all around the world wait patiently all year for Beesmas...", "But especially for Beesmas Stockings! Stuffed to the brim with the jolliest of junk!", "So many trinkets, so many toys - so many [Beequips] can be found in Stockings!", "Don\'t believe me? Ho ho! Just ask Brown Bear.", "Collect 50,000 White pollen...", "Collect 30,000 pollen from the Bamboo Field...", "Collect 30,000 pollen from the Strawberry Field...", "Collect 8 tokens from Brown Bear\'s Stockings...", "And open 2 Gift Boxes around the map!" }
        },
        Ongoing = {
            Say = { "Gingerbread Cub was born in a Stocking!", "Ho ho ho. That\'s right! Stuffing stockings with cookies, thats how Cub Buddies are made!" }
        },
        Finish = {
            Say = { "🎵 Puppy the red-nosed Event Bee 🎵", "🎵 Had a very shiny nose 🎵", "🎵 He loves collecting pollen 🎵", "🎵 With his tennis ball that glows! 🎵", "Ho ho! Puppy Bee loves it when I sing.", "Marvelous work, little one! Keep the ball rolling!", "Complete 1 more quest, and I\'ll double the size of your [Beequip Case]!", "And complete 11 more quests and you\'ll earn your Festive Bee!" }
        }
    };

    if v10.Quest then
        v10.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v10);
    local v11 = {
        Quest = {
            Name = "Bee Bear 2020 5",
            DisplayName = "Subdue The Snowbear",
            Xmas = true,
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Amount = 120000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Sunflower Field",
                    Amount = 40000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Amount = 40000
                },
                {
                    Type = "Use Items",
                    Item = "SunflowerSeed",
                    Amount = 25
                },
                {
                    Type = "Use Toy",
                    Toy = "Gingerbread House",
                    Amount = 2,
                    DescriptionOverride = "Check Mother Bear\'s Gingerbread House 2 times."
                },
                {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 2
                },
                {
                    Type = "Have Items",
                    Amount = 3,
                    Item = "Xmas2020GiftBox",
                    DescriptionOverride = "Open " .. 3 .. " Gift Boxes around the map."
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 5
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 200000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1
                }, {
                    Category = "Beequip",
                    Type = "Warm Scarf",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "BeequipCaseSlot",
                    Amount = 3
                } },
            Expiration = Value
        },
        Start = {
            Say = { "To be a good Bee Bear helper, your bees will need to be disciplined.", "Oh yes. Just look at my precious Festive Bee. Obeys my every command!", "And is willing to get down and dirty when things get rough!", "Beesmas battles are a perfect way to keep your bees disciplined and in shape!", "Thankfully Panda Bear\'s here to help us with that...", "For your next quest, you\'ll need to take down a Level 5 Snowbear!", "Those naughty bears need someone to keep them in check. Ho ho ho ho ho." }
        },
        Ongoing = {
            Say = { "Mother Bear\'s Gingerbread House is magic, just like me!", "It generates [Gingerbread Bears] out of thin air!", "All it costs is the electricity needed to run your device! Hopefully you don\'t pay the bills.", "Ho ho ho ho!" }
        },
        Finish = {
            Say = { "Ho ho! You took down the Snowbear, I bet you\'re feeling quite jolly!", "But don\'t get too jolly, or that\'ll be your folly.", "Each time you defeat the Snowbear, it comes back bigger and badder.", "But that\'s a problem for another day. For now, your reward:", "3 [Beequip Case Slots]! And a Warm Scarf to test them out.", "Now you can equip Beequips to up to 8 bees at a time! Magnificent!", "But we aren\'t done yet, not even close! Beesmas day approaches fast and we still have so much preparing to do!" }
        }
    };

    if v11.Quest then
        v11.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v11);
    local v12 = {
        Quest = {
            Name = "Bee Bear 2020 6",
            DisplayName = "Snowflake Feast",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 250000
                }, {
                    Type = "Use Items",
                    Item = "Pineapple",
                    Amount = 25
                }, {
                    Type = "Use Items",
                    Item = "Strawberry",
                    Amount = 25
                }, {
                    Type = "Use Items",
                    Item = "Blueberry",
                    Amount = 25
                }, {
                    Type = "Match Pairs",
                    Amount = 3
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 100
                }, {
                    Type = "Equip Beequips",
                    Amount = 4
                }, {
                    Type = "Give Presents",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 500000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 2
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Giving gifts is one of the selfless ways you can prove you\'re a good person!", "Yes, every time you do a good deed, it doesn\'t go unseen!", "The great Bubble Bee Man in the sky is always watching, especially around Beesmas!", "Everything good you do gives you +1 point on his Good Beekeeper list.", "But everything bad you do... oh ho ho ho... thats +60 points on the Naughty list.", "So, whats your score? Have you been a naughty or nice?", "If you\'re worried, I have an offer for you:", "Complete this quest, and I\'ll put in a good word with Bubble Bee Man for you directly!" }
        },
        Ongoing = {
            Say = { "Bubble Bee Man is the one who originally blessed us with this most fabulous of honeydays!", "His splendor and beauty is unmatched by any bee or man. And he\'s so gracious, too!", "How did I first gain all my festively magical powers?", "By worshiping Bubble Bee Man! Even when my parents said it was unhealthy! Ho ho!" }
        },
        Finish = {
            Say = { "🎵 Oh the numbers of quests are frightful... 🎵", "🎵 But these prizes are so delightful 🎵", "🎵 So if you wanna make that dough 🎵", "🎵 Catch the snow, catch the snow, catch the snow! 🎵", "Ho ho ho! You\'ve done it! You caught those flakes!", "And look, my Festive Bee has another [Present] for you to deliver!", "Beesmas is coming along splendidly! But we can\'t rest until all the decorations are done.", "Just 10 more quests until you get a Festive Bee (or 500 Tickets) of your own!" }
        }
    };

    if v12.Quest then
        v12.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v12);
    local v13 = {
        Quest = {
            Name = "Bee Bear 2020 7",
            DisplayName = "Naughty Knock-Out",
            Xmas = true,
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 500000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Amount = 200000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Battle",
                    Amount = 250
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Snowbear",
                    Amount = 50,
                    DisplayAsFrom = "Snowbears"
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 5
                },
                {
                    Type = "Defeat Monsters",
                    Amount = 3,
                    MonsterType = "Vicious Bee",
                    MonsterTypes = { "Vicious Bee", "Gifted Vicious Bee" }
                },
                {
                    Type = "Have Items",
                    Amount = 4,
                    Item = "Xmas2020GiftBox",
                    DescriptionOverride = "Open " .. 4 .. " Gift Boxes around the map."
                },
                {
                    Type = "Catch Falling Beesmas Lights",
                    Amount = 10
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 750000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 2
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "The Beesmas Lights twinkle and glow, and fill us all with wonder.", "They also cause stray lightbults to fall from the sky into the fields, quite violently!", "If one hits you, it\'ll fill you with Beesmas Inspiration! Granting x2 Pollen for 5 seconds!", "Yes! It\'s magical. But you want to know what\'s not magical?", "The baddies around the map! Spiders, Snowbears, and even Vicious Bees. Naughty naughty creatures!", "They want to destroy the festivities. They\'re waging a war against Beesmas!", "Beesmas of all things! Oh ho oh no no no.", "Let us put an end to those who would seek to destroy Beesmas!", "Gingerbread Cub says to do it now, switfly, in an overwhelming show of force, ho ho!" }
        },
        Ongoing = {
            Say = { "Vicious Bee has never been on Bubble Bee Mans nice list. Not once in years and years!", "That arrogant bee doesn\'t even try to be nice! It WANTS to be naughty!", "Well, there\'s no place for creatures like that in this winter wonderland.", "Show Vicious Bee we mean Beesmas Business!" }
        },
        Finish = {
            Say = { "Ho ho! You did it! You gave them a brilliant Beesmas beatdown!", "With those nasty Vicious Bees out of the way, we can get back to what really matters.", "Purchasing things from Bee Bear\'s Catalog! And completing more of my quests!", "Complete 3 more, and I\'ll give you 3 additional [Beequip Case Slots].", "And complete 9 more for a Festive Bee or 500 Tickets of your own!" }
        }
    };

    if v13.Quest then
        v13.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v13);
    local v14 = {
        Quest = {
            Name = "Bee Bear 2020 8",
            DisplayName = "Beesmas Bundles And Bean Bugs",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 750000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 250000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 250000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Bean Bug",
                    Amount = 10,
                    DisplayAsFrom = "Bean Bugs"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 1000
                }, {
                    Type = "Use Toy",
                    Toy = "Honey Wreath",
                    Amount = 4,
                    DescriptionOverride = "Admire Black Bear\'s Honey Wreath 4 times."
                }, {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1200000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 2
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Reindeer Puppy Bee is oh so adorable, and Gingerbread Cub too!", "All those adorable things and more in Bee Bear\'s jolly ol\' Catalog!", "You won\'t find better prices anywhere - this I can guarantee!", "Bee Bear has all the best sources. Because Bee Bear is magic!", "Purchase a little piece of that magic for yourself to hold dear year round", "Only from 1 place: Bee Bear\'s Catalog!", "So bring your [Gingerbread Bears], bring your [Snowflakes]!", "Bring your Festive Bee, if you have one. If you don\'t, well bring a Basic Bee, it doesn\'t matter.", "There something for all bees of all types and rarities in Bee Bear\'s Catalog!", "But you won\'t find Bean Bugs in there. Although you\'ll need to find some for this quest!", "Just wait around, and sure enough they\'ll come." }
        },
        Ongoing = {
            Say = { "Bean Bugs aren\'t naughty or nice. Their brains are too small to comprehend such things!", "Oh ho ho. To be blissfully unaware of the moral implications of your own actions!", "That would be a Beesmas blessing!" }
        },
        Finish = {
            Say = { "🎵 Oh Festive Bee, oh Festive Bee 🎵", "🎵 Your ribbon is so pretty 🎵", "🎵 Oh Festive Bee, oh Festive Bee 🎵", "🎵 I\'m happy that you\'re with me 🎵", "Ho ho ho. Yes, a song for Festive Bee too!", "All the bees deserve their own songs, because they bring us so much joy!", "And you know who else brings us joy? The bears, here on the mountain!", "So take this [Present] and deliver it to one of them right now, to show you care.", "Then hurry back, you know the drill! Ho ho!" }
        }
    };

    if v14.Quest then
        v14.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v14);
    local v15 = {
        Quest = {
            Name = "Bee Bear 2020 9",
            DisplayName = "Presents To Polar Bear",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 2000000
                }, {
                    Type = "Use Items",
                    Item = "Micro-Converter",
                    Amount = 3
                }, {
                    Type = "Use Items",
                    Item = "FieldDice",
                    Amount = 3
                }, {
                    Type = "Catch Falling Beesmas Lights",
                    Amount = 50
                }, {
                    Type = "Collect Tokens",
                    Tag = "Stocking",
                    Amount = 15,
                    DisplayAsFrom = "Brown Bear\'s Stockings"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 100,
                    DisplayAsFrom = "Sprouts"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 200
                }, {
                    Type = "Complete Quests",
                    Pool = "Polar Bear",
                    Amount = 3
                }, {
                    Type = "Equip Beequips",
                    Amount = 6
                }, {
                    Type = "Give Presents",
                    Amount = 4
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 2
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 3
                } },
            Expiration = Value
        },
        Start = {
            Say = { "The Honeydays are a time for being with family.", "That\'s why I brought Festive Bee, Puppy Bee, and Gingerbread Cub!", "But the reason I\'m here in the first place, is because I have family who live here.", "Can you guess who? Ho ho ho! I bet you know!", "My dear, dear cousin Polar Bear! The greatest chef in all the land.", "He\'s been having a tough year, sad to say. But we can fix that!", "Why don\'t you complete a few of his quests, while we continue our work on preparing for Beesmas?" }
        },
        Ongoing = {
            Say = { "Polar Bear is my baby cousin.", "Can you believe it, ho ho? I know what you\'re thinking.", "Why do I look so much younger, and more jubilent?", "It\'s because I\'m never stressed! I\'m always filled with pure joy and it keeps me young!" }
        },
        Finish = {
            Say = { "Look, Festive Bee! The beekeeper completed its latest quest!", "By golly, think of the boundless Beesmas joy they\'ve already spread!", "Decorations all around us - coming together so splendidly. Ho ho ho.", "Just 1 more quest, and I\'ve got 3 special [Beequip Case Slots] for you!", "And just 7 more quests until you earn a Festive Bee of your own! Or [Tickets]! Both are good." }
        }
    };

    if v15.Quest then
        v15.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v15);
    local v16 = {
        Quest = {
            Name = "Bee Bear 2020 10",
            DisplayName = "Festive Feast With the Whole Family",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 2500000
                }, {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 2500000
                }, {
                    Type = "Use Items",
                    Item = "Neonberry",
                    Amount = 1
                }, {
                    Type = "Share Jelly Beans",
                    Amount = 10
                }, {
                    Type = "Collect Tokens",
                    Tag = "Moon Charm",
                    Amount = 25
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 3
                }, {
                    Type = "Use Toy",
                    Toy = "Beesmas Feast",
                    Amount = 3,
                    DescriptionOverride = "Dig in to Polar Bear\'s Beesmas Feast 3 times."
                }, {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 4
                }, {
                    Type = "Give Presents",
                    Amount = 5
                }, {
                    Type = "Defeat Snowbear",
                    Amount = 6
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 7500000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 2
                }, {
                    Category = "Beequip",
                    Type = "Peppermint Antennas",
                    Amount = 1,
                    Quality = 1
                }, {
                    Category = "Eggs",
                    Type = "BeequipCaseSlot",
                    Amount = 3
                } },
            Expiration = Value
        },
        Start = {
            Say = {
                "On Beesmas Day, we take time to appreciate what really matters.",
                "We sit down with our loved ones, and we eat an obscene amount of honey.",
                "We don\'t judge eachother, because we LOVE one another. It doesn\'t matter how much we eat.",
                "Puppy Bee eats non-stop but I don\'t judge his, isn\'t that right Festive Bee?",
                "Puppy Bee will eat ANYTHING, ho ho ho! The veterinarian bills can vouch for that.",
                "And that\'s good because it means he appreciates everything he\'s given.",
                "I appreciate all your help! And I appreciate the Beesmas Feast my cousin made!",
                "I can smell it all the way from down here! Oh how I wish I could just have 1 taste.",
                "But I can\'t, oh no. If I move, new beekeepers won\'t be able to start their quests.",
                "But YOU can do it for me! Oh yes! Do have a taste, and then come tell Bee Bear everything about it.",
                "Ho ho ho ho. I want a description so detailed I can taste it.",
                "But that\'s not all, theres so much more to do!",
                "Be sure to take down that naughty Snowbear as well. It\'s back for more!"
            }
        },
        Ongoing = {
            Say = { "Sharing [Jelly Beans] is just one of the ways you can show you care!", "Another way you can show you care is by completing my quest." }
        },
        Finish = {
            Say = { "🎵 Siiiilent night.. 🎵", "🎵 Hooooney night... 🎵", "🎵 Beesmas Feast is quite a sight 🎵 ", "🎵 Stuff our faces, so morbid and wild 🎵 ", "🎵 [Treats] and Honey so tasty yet mild 🎵", "🎵 Our hungers never ceeeeAAsse 🎵", "🎵 While digging in to Beesmas Feast 🎵", "Oh ho ho ho! You look so satisfied that I can practically taste the meal!", "Your dedication, and boundless hunger, has earned you this:", "3 additional [Beequip Cast Slots]! Now you can equip Beequips to up to 11 Bees at a time!", "Oh, and take these [Peppermint Antennas]! Your bees are bound to love those!", "Now, let your stomache settle and then return back for more Honeyday chores.", "Just 5 more quests to go until you\'ve earned a Festive Bee, maybe! Or [Tickets]!" }
        }
    };

    if v16.Quest then
        v16.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v16);
    local v17 = {
        Quest = {
            Name = "Bee Bear 2020 11",
            DisplayName = "Holly Jolly Tokens",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pine Tree Forest",
                    Amount = 4000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Rose Field",
                    Amount = 4000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 4000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Haste",
                    Amount = 400
                }, {
                    Type = "Collect Tokens",
                    Tag = "Focus",
                    Amount = 400
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 400
                }, {
                    Type = "Use Toy",
                    Toy = "Gingerbread House",
                    Amount = 3,
                    DescriptionOverride = "Check Mother Bear\'s Gingerbread House 3 times."
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 15000000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "The powers of Bees never cease to amaze me!", "Not only can they pick up pollen with their tiny, square bodies...", "They can turn it into honey through centrifugal force alone! Ho ho ho how?", "And that\'s not all - they can spawn Ability Tokens! I can\'t even spawn a regular Token!", "But I CAN spawn amazing deals, in Bee Bear\'s wonderful winter Catalog!", "All you need to do, is collect [Gingerbread Bears] and [Snowflakes] and those deals can be YOURS!", "And with a hive of magical, stupendous bees as great as YOUR bees that should be EASY!", "Ho ho ho! Yes, your bees are much better than my bees!", "Look at Puppy Bee - no numbers on its wings. That\'s a Level 1 Puppy Bee. Sad! Ho ho ho.", "Oh, don\'t take it so personally Puppy Bee. At least you\'ve got those Reindeer Horns." }
        },
        Ongoing = {
            Say = { "Haste is great, for mortal beekeepers like yourself.", "Me, I can fly faster than the speed of light! Propelled by pure Beesmas bliss!", "That\'s how I deliever presents to all the cubs all around the world! Yes, I really do it!" }
        },
        Finish = {
            Say = { "Ability Tokens are like a little gift from your bees to you.", "And this [Present] is like a literal gift, from you to someone else!", "Quickly, deliver it at once and let us continue these jolly jobs which bring us so much joy.", "There are only 4 more to go until your Festive Bee!!" }
        }
    };

    if v17.Quest then
        v17.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v17);
    local v18 = {
        Quest = {
            Name = "Bee Bear 2020 12",
            DisplayName = "Walking in a Windy Wonderland",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 20000000
                }, {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 50
                }, {
                    Type = "Use Items",
                    Item = "CloudVial",
                    Amount = 10
                }, {
                    Type = "Collect Tokens",
                    Tag = "Windy Bee",
                    Amount = 50,
                    DisplayAsFrom = "Wild Windy Bee"
                }, {
                    Type = "Use Toy",
                    Toy = "Honey Wreath",
                    Amount = 5,
                    DescriptionOverride = "Admire Black Bear\'s Honey Wreath 5 times."
                }, {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 5
                }, {
                    Type = "Equip Beequips",
                    Amount = 8
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 30000000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 1,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "In the cool, cold depths of winter...", "High above the trees...", "There lives a special little bee...", "Who you\'ve met, in a breeze...", "Even Bubble Bee Man cannot see,", "The movements of the Windy Bee! Ho ho ho!", "That\'s a little poem I made up just now!", "That\'s one of my many magical talents I have as a Honeyday deity.", "Anyhow, I need you to you find that pretty little bee and, YOU KNOW.", "Deliver it just a pinch of Beesmas brutality!", "Don\'t ask me why! That\'s a Bee Bear\'s secret! Ho ho ho ho." }
        },
        Ongoing = {
            Say = { "If Bubble Bee Man could see Windy Bee, I guarantee it would be on the Naughty List.", "Dare I say theres no bee naughtier. Not even Vicious Bee!", "So do teach it a lesson! And do the other things I asked, do it for Bee Bear\'s sake." }
        },
        Finish = {
            Say = { "🎵 Falling Lights, they\'re a glistnin\' 🎵", "🎵 Honey Wreath, we ain\'t missin\' 🎵", "🎵 A beautiful sight, that Windy Bee fight 🎵", "🎵 Questing in a Beesmas Wonderlannnnd 🎵", "Wonderful! But what\'s most wonderful of all...", "Is how many items you\'ve purchased from Bee Bear\'s very great value Catalog!", "With all the [Gingerbread Bears] and [Snowflakes] you\'ve spent, I\'ll be able to do Beesmas again", "That\'s right. If you don\'t buy stuff from my catalog, Beesmas is canceled next year! Ho ho!", "All of your bees will be so sad, and it\'ll be all your fault. And I\'ll tell that too!", "And Bubble Bee Man, oh he won\'t go easy on you at all, not like me!", "You\'ll be working in the coal mines for the rest of your life!", "But these are all hypotheticals, ho ho! Because you DO buy stuff from my Catalog!", "And you\'re only 3 quests away from your Festive Bee / 500 Ticket BONUS! Ho ho hurraaaaaaah!" }
        }
    };

    if v18.Quest then
        v18.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v18);
    local v19 = {
        Quest = {
            Name = "Bee Bear 2020 13",
            DisplayName = "Twinkling Tinsel Token Treck",
            Xmas = true,
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Amount = 40000000
                },
                {
                    Type = "Pop Bubbles",
                    Amount = 25
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 250,
                    DisplayAsFrom = "Sprouts"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Sparkles",
                    Amount = 25,
                    DisplayAsFrom = "Sparkles"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Gumdrops",
                    Amount = 25
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Stocking",
                    Amount = 15,
                    DisplayAsFrom = "Brown Bear\'s Stockings"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Ticket",
                    Amount = 10
                },
                {
                    Type = "Catch Falling Beesmas Lights",
                    Amount = 75
                },
                {
                    Type = "Have Items",
                    Amount = 5,
                    Item = "Xmas2020GiftBox",
                    DescriptionOverride = "Open " .. 5 .. " Gift Boxes around the map."
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 50
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "The mountain is practically shimmering with Honeyday splendor thanks to you and your bees!", "But Festive Bee is still not satisfied! I\'m satisfied, and I tried to reason with Festive Bee.", "I said to her, \"Hasn\'t the Beekeeper done enough? It\'s Beesmas they should be with their family\"", "\"Their real life family, not their bees. They\'ve worked so hard and everyone is already so happy\"", "But Festive Bee will not budge! She says \"It could be more festive. More magical.\"", "HOW Festive Bee? LOOK AROUND! Oh you silly bee oh ho ho ho. But it\'s the boss, not me.", "Your work is not done, little one. I mean, to me it\'s done. But Festive Bee says no.", "Festive Bee says you don\'t get to spend any time with your real family.", "Only the bees matter to Festive Bee. Even I think she\'s going too far, me the Bee Bear", "The bear whose dedicated his life to celebrating the bees. But it is what it is! HO ho!" }
        },
        Ongoing = {
            Say = { "Gingerbread Cub Buddy thinks you\'ve done an exceptional job.", "If it were up to Gingerbread Cub Buddy, you\'d already be done with my quests." }
        },
        Finish = {
            Say = { "Look, Festive Bee. The beekeeper collected all those ridiculous shiny things you asked for.", "Are you satisfied now? Is Beesmas saved??", "No? Ooooh no oh ho ho ho ho Ok well then I guess you better take this [Present].", "I\'m sure someone could use it. And maybe, just maybe, that\'ll be enough to satisfy Festive Bee.", "Just 2 more quests to go. And you\'ll get not only Festive Bee, but 3 additional [Beequip Case Slots]!" }
        }
    };

    if v19.Quest then
        v19.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v19);
    local v20 = {
        Quest = {
            Name = "Bee Bear 2020 14",
            DisplayName = "Beequips and Berries Make Me So Merry",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Mountain Top Field",
                    Amount = 50000000
                }, {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 50000000
                }, {
                    Type = "Use Items",
                    Item = "SunflowerSeed",
                    Amount = 200
                }, {
                    Type = "Use Items",
                    Item = "Blueberry",
                    Amount = 200
                }, {
                    Type = "Use Items",
                    Item = "Bitterberry",
                    Amount = 100
                }, {
                    Type = "Use Items",
                    Item = "MoonCharm",
                    Amount = 50
                }, {
                    Type = "Use Items",
                    Item = "GingerbreadBear",
                    Amount = 1
                }, {
                    Type = "Use Toy",
                    Toy = "Beesmas Feast",
                    Amount = 4,
                    DescriptionOverride = "Dig in to Polar Bear\'s Beesmas Feast 4 times."
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 500
                }, {
                    Type = "Equip Beequips",
                    Amount = 9
                }, {
                    Type = "Give Presents",
                    Amount = 6
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 75000000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 2
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "TropicalDrink",
                    Amount = 1,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = {
                "Ho ho ho. Your Beequip collection is coming along nicely, isn\'t it, little one?",
                "But it\'s a little small if I\'m honest. Size isn\'t everything, but still.",
                "Wouldn\'t you like 3 more [Beequip Case Slots]? Oh yes, I can tell.",
                "Your bees would certainly like 3 more slots. But to earn them, you\'ll need to complete 2 more quests.",
                "This quest won\'t give you [Beequip Case Slots]. Nor the Festive Bee. This is basically a filler quest, ho ho!",
                "But it\'s also the 2nd to last quest before my FIRST questline is complete! And Beesmas will be saved!",
                "This one\'s all about giving back to your bees. The bees who made this all possible!",
                "The bees! The bees! YES the bees! Puppy Bee, Festive Bee - YOU Are the stars!",
                "Look - all those decorations on the Beesmas Tree: they\'re not for the bears, they\'re for the BEES.",
                "POLLEN collection. Bears don\'t collect pollen. CONVERT RATE. Bears only convert honey to fat.",
                "Ho ho ho. This is BEE Swarm Simulator, not Bear Swarm Simulator.",
                "And it was all gifted to us by the Bubble BEE Man not the Bubble BEAR Man or the Bubble MAN Man.",
                "So give your bees everything they want, don\'t ask any questions and never think twice",
                "The Honeydays are a time for GIVING and not for thinking",
                "Not for reflecting on your priorities, or for evaluating what you\'re doing",
                "You just DO IT. You just complete the quests, for the sake of the bees.",
                "Your homework - your family. Your affiliations. The other games on ROBLOX...",
                "What do they matter, compared to the BEES. Look at them! They are pure.",
                "They are unadultarated JOY of SWEET HONEY MAKING AND GIVING AND THAT IS ALL THAT MATTERS!",
                "SO BLESSEDLY DOTH SAYETH THE BUBBLE BEE MAN, AND BEE BEAR",
                "Can I get a A-BEE. NOT an Amen."
            }
        },
        Ongoing = {
            Say = { "Ho ho ho ho ho ho ho ho HO ho ho ho ho.", "Don\'t forget the [Snowflakes]!" }
        },
        Finish = {
            Say = {
                "🎵 I don\'t want a lot for Beesmas 🎵",
                "🎵 Alls I want is for the bees 🎵",
                "🎵 Nothing on my list is destined 🎵",
                "🎵 For me to use personally 🎵",
                "🎵 I just want the bees to know 🎵",
                "🎵 They\'re the ones that I love soo 🎵",
                "🎵 Nothing else is truuUUUUUUUUUUe 🎵",
                "🎵 Bees are more important 🎵",
                "🎵 Than YOUUUUUUUUU. Oooouu 🎵",
                "OOOOOooOOO YES YES YES YES It is true, it is.",
                "And you\'ve pulled through, little one, you\'ve done it!",
                "Even though we aren\'t as important as the bees, we still deserve respect for our accomplishments",
                "And you\'ve brough Beesmas Joy to this entire mountain. And you\'ve equipped SO many Bees with Beequips!",
                "It\'s all coming together! The Honeydays are in FULL HONEY SWING. Like a whole honey playground.",
                "And you\'ve almost gotten your FESTIVE BEE!!!!",
                "As Beesmas Day approaches ever closer, I get filled with even more untamable amounts of Honeyday bliss",
                "And my own Bee Bear self dissolves away, into a holly jolly wholistic oneness with all of the Bees",
                "And you, and the bears, and Bubble Bee Man, musn\'t forget him, ho ho!",
                "And oh it is awesome and terrifying at the same time, but that\'s the MAGIC of it!",
                "So let go, tune out, dive right into this honey heaven I\'m in with Festive Bee and Puppy Bee right now!",
                "Just 1 more quest and you\'re there too!"
            }
        }
    };

    if v20.Quest then
        v20.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v20);
    local v23 = {
        Quest = {
            Name = "Bee Bear 2020 15",
            DisplayName = "Festive Fight Finale",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 100000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pine Tree Forest",
                    Amount = 30000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Amount = 30000000
                }, {
                    Type = "Collect Goo",
                    Amount = 10000000
                }, {
                    Type = "Complete Quests",
                    Pool = "Polar Bear",
                    Amount = 5
                }, {
                    Type = "Use Toy",
                    Toy = "Gingerbread House",
                    Amount = 4,
                    DescriptionOverride = "Check Mother Bear\'s Gingerbread House 4 times."
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 5
                }, {
                    Type = "Defeat Monsters",
                    Amount = 1,
                    MonsterType = "Vicious Bee",
                    MonsterTypes = { "Vicious Bee", "Gifted Vicious Bee" }
                }, {
                    Type = "Give Presents",
                    Amount = 7
                }, {
                    Type = "Defeat Snowbear",
                    Amount = 8
                } },

            Rewards = function(p21) -- Line: 1163, Name: Rewards
                local v22 = { {
                        Category = "Honey",
                        Amount = 100000000
                    }, {
                        Category = "Eggs",
                        Type = "GingerbreadBear",
                        Amount = 3
                    }, {
                        Category = "Eggs",
                        Type = "BeequipCaseSlot",
                        Amount = 3
                    } };

                if require(game.ReplicatedStorage.StatTools).HasEventBee(p21, "Festive") then
                    table.insert(v22, {
                        Category = "Eggs",
                        Type = "Ticket",
                        Amount = 500
                    });

                    return v22;
                end;

                table.insert(v22, {
                    Category = "Eggs",
                    Type = "FestiveBee",
                    Amount = 1
                });

                return v22;
            end,

            Expiration = Value
        },
        Start = {
            Say = {
                "Oh ho ho ho. Look around! Bee proud, dear beekeeper, of all you\'ve brought to this mountain!",
                "Beesmas decorations operational, all around us! All the bears are happy. Even Panda Bear!",
                "And the bees look so blissful in their merry little get-ups. The Beequips have done their job!",
                "We have been truly blessed by you know who, and by our bees this year.",
                "What better way to celebrate that fact, than to expand your [Beequip Case Slot] another time.",
                "AND to give you a Festive Bee or Market Price of your own! FINALLY! YES! HO HO HO!",
                "But don\'t get ahead of yourself - this one won\'t be easy!",
                "But nothing in life that\'s worth having, is easy to have. Except for family. But that\'s beside the point.",
                "Puppy Bee, Festive Bee, fetch me the 15th quest\'s tasks. Hurry, now, hurry!",
                "Gingerbread Cub Buddy don\'t just stand there dancing get ready for the big one, the BIG quest",
                "Because Beesmas is so close, yet so far. Can this beekeeper pull through?",
                "I believe they can! And anything is possible, as long as you believe!"
            }
        },
        Ongoing = {
            Say = { "BELIEVE in your bees. BELIEVE in me! And BELIEVE in BBM as well.", "3 EASY steps to a life of JOLLY JOYOUS SATISFACTION eternally. Ho ho!" }
        },
        Finish = {
            Say = {
                "Ding dong ding dong ding dong ding dong!",
                "🎵 Joy to the bees, the quest is done 🎵",
                "🎵 Let you, receive, your BEE 🎵",
                "🎵 Your Festive Bee is ready 🎵",
                "🎵 Prepare to view 🎵",
                "🎵 How many things Festive Bee 🎵",
                "🎵 Will offer to you, you\'ll see 🎵",
                "🎵 There isn\'t a better bee than Festive Bee 🎵",
                "Or is there! There is. Festive Bee with [Festive Wreath]!",
                "If you complete 10 more quests, I\'ll give you a very special Beequip just for Festive Bee.",
                "But the remaining quests are extra magical!",
                "And by magical, I mean beyond tedious. Beyond excruciating.",
                "They will test your sanity! If you\'ve got any left, ho ho ho!",
                "But anyhow! Festive Bee says you\'ve saved Beesmas sufficiently now!",
                "The [Festive Bee Egg] or [500 Tickets] - they\'re a gift from Festive Bee to you!",
                "And my gift is 3 additional [Beequip Case Slots].",
                "Your hive will be completely obscured by Beesmas trinkets it\'ll be difficult to see which bees you have!",
                "So thank you, little one! Thank you for saving this Beesmas and spreading so much joy.",
                "Thank you for taking so good care of your bees!",
                "Thank you for BELIEVING in the magic of Beesmas,",
                "Go spend some time with your family, and when you\'re ready...",
                "Come back and we\'ll get started on the REAL Beesmas work!"
            }
        }
    };

    if v23.Quest then
        v23.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v23);
    local v24 = {
        Quest = {
            Name = "Bee Bear 2020 16",
            DisplayName = "Festive Wreath Workshop 1",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 200000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 60000000
                }, {
                    Type = "Use Items",
                    Item = "Neonberry",
                    Amount = 5
                }, {
                    Type = "Use Items",
                    Item = "MoonCharm",
                    Amount = 50
                }, {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 50
                }, {
                    Type = "Collect Tokens",
                    Tag = "Festive Gift",
                    Amount = 100,
                    DisplayAsFrom = "Festive Gifts"
                }, {
                    Type = "Craft Ingredients",
                    Amount = 50
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 15
                }, {
                    Type = "Equip Beequips",
                    Amount = 11
                }, {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 7
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 150000000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "BeequipStorageSlot",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = {
                "Ho ho ho! Beesmas is saved, thanks to you and your bees!",
                "Yes, everything is merry! Joy to the world! Or so it seems...",
                "Alas, it isn\'t so. Sadly there are many naughty folk who believe Beesmas must end.",
                "\"It\'s gone on for too long\", they say. They\'re a bunch of scrooges! Tsk tsk tsk.",
                "If you help me extend Beesmas into the foreseeable future, I\'ve got a splendid gift for you:",
                "The [Festive Wreath]! Ho ho!",
                "Complete 10 more quests, and I\'ll help you make one of these most magical Beequips as well.",
                "They\'re made specially for Festive Bee, and they grant new powers!",
                "Take a look at my Festive Bee, smooshed right into that wreath like a thumb in a plum! Adorable!",
                "Your Festive Bee can have one too - but the quests won\'t be easy, oh no no no.",
                "Everyone wants Beesmas to end except for us. It\'ll be us against the world!",
                "When they say \"It\'s February, just stop already\" we\'ll just sing our carols louder and louder!",
                "We\'ll just defiantly make you a [Festive Wreath], and then the festive fun never, ever has to end!"
            }
        },
        Ongoing = {
            Say = { "If one day of Beesmas is nice, then 365 days of Beesmas is thrice-sextuply-quince as nice!", "Festive Bee, Puppy Bee, get comfy! We\'re here forever now! Ho ho ho." }
        },
        Finish = {
            Say = { "Splendid work! With your help, Beesmas has only just begun!", "Your Festive Bee excitedly awaits its [Festive Wreath] - only 9 quests to go!", "But for now, how about we make some more room in the Beequip Storage chest for you?", "With each remaining quest, I\'ll add 1 more storage slot. You know what they say - the more the merrier!", "And why not take this [Present] as well.", "What a surprise it\'ll be for the NPC who receives it this late! Ho ho!" }
        }
    };

    if v24.Quest then
        v24.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v24);
    local v25 = {
        Quest = {
            Name = "Bee Bear 2020 17",
            DisplayName = "Festive Wreath Workshop 2",
            Xmas = true,
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Amount = 500000000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Pine Tree Forest",
                    Amount = 15000000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Rose Field",
                    Amount = 15000000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Spider Field",
                    Amount = 15000000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Gumdrops",
                    Amount = 100
                },
                {
                    Type = "Spawn Flames",
                    Amount = 150
                },
                {
                    Type = "Pop Bubbles",
                    Amount = 150
                },
                {
                    Type = "Use Toy",
                    Toy = "Onett\'s Lid Art",
                    Amount = 1,
                    DescriptionOverride = "Gander at Onett\'s Lid Art 1 time."
                },
                {
                    Type = "Have Items",
                    Amount = 6,
                    Item = "Xmas2020GiftBox",
                    DescriptionOverride = "Open " .. 6 .. " Gift Boxes around the map."
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 250000000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "BeequipStorageSlot",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Each and every one of us must do our part to keep the magic of Beesmas alive!", "Some of us do it by sharing gifts, some of us do that through song", "And some of us do it by refusing to take down our decorations even when the HOA starts getting fussy.", "Onett\'s makeshift yard art is a perfect example of someone boldly presenting their love of Beesmas through art", "Even when they probably shouldn\'t, because they aren\'t very talented. That\'s real dedication!", "Go check out his yard art while we continue our work on your [Festive Wreath]!", "A little bit of bubbles, a little bit of flames - it\'ll all come together to make a truly magical Beequip." }
        },
        Ongoing = {
            Say = { "Your [Festive Wreath] won\'t make itself!", "Yes, I\'m magical, but my magic has it\'s limits.", "[Festive Wreaths] are so powerful, they can only be forged with require blood, sweat and tears! Ho ho!" }
        },
        Finish = {
            Say = { "🎵 Iiii\'m dreaming... 🎵", "🎵 Of a loooooong, Beesmas... 🎵", "🎵 Just like the one we\'re having now 🎵", "🎵 Where the quests continue 🎵", "🎵 And the works never through... 🎵", "🎵 And it just keeps going on some how! 🎵", "Ho ho ho! That\'s right! It just goes on and on and on and on.", "Good work! Your [Festive Wreath] is starting to come along now.", "8 more quests and it\'ll be ready for action!" }
        }
    };

    if v25.Quest then
        v25.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v25);
    local v26 = {
        Quest = {
            Name = "Bee Bear 2020 18",
            DisplayName = "Festive Wreath Workshop 3",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 500000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 140000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 110000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 80000000
                }, {
                    Type = "Collect Goo",
                    Color = "Red",
                    Amount = 40000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Pineapple",
                    Amount = 250
                }, {
                    Type = "Collect Tokens",
                    Tag = "Fireflies",
                    Amount = 50,
                    DisplayAsFrom = true
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 150
                }, {
                    Type = "Collect Tokens",
                    Tag = "Windy Bee",
                    Amount = 100,
                    DisplayAsFrom = "Wild Windy Bee"
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 5
                }, {
                    Type = "Use Toy",
                    Toy = "Gingerbread House",
                    Amount = 1,
                    DescriptionOverride = "Check Mother Bear\'s Gingerbread House 1 time."
                }, {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 9
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 500000000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "BeequipStorageSlot",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 100
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "There are many other Honeydays throughout the year. Yes it\'s true!", "But none as magical as Beesmas, ho ho ho - not even close.", "Compared to Beesmas, the other Honeydays are like tiny little sleighbells", "And Beesmas is like the Liberty Bell in Philadelphia! SOOO much bigger and more important!", "Now, every Honeyday is special in its own way. But Beesmas is more special.", "So if the other Honeydays have to step aside for even more Beesmas, that\'s quite all right, ho ho!" }
        },
        Ongoing = {
            Say = { "Gingerbread Cub threw a fit when I said we\'re skipping Easter this year.", "It has a nasty, nasty sweet tooth, and it wants some [Marshmallow Bees].", "Weren\'t those 250 [Gingerbread Bears] enough??" }
        },
        Finish = {
            Say = { "Yes, yes! You and your bees are working quite efficiently, like fantastic little elves!", "Your [Festive Wreath] is taking shape. It looks a bit like a moldy donut at this point!", "And more importantly, you\'re doing a splendid job bankrolling my effort to make Beesmas a year-long thing", "by purchasing an inordinately generous amount of quality goods from my catalog!", "Everything\'s proceeding quite nicely! But we can\'t stop now. So much more to do!", "7 more quests and it\'ll be ready for you.", "But first, take this [Present] to a very special friend!" }
        }
    };

    if v26.Quest then
        v26.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v26);
    local v27 = {
        Quest = {
            Name = "Bee Bear 2020 19",
            DisplayName = "Festive Wreath Workshop 4",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 1000000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pepper Patch",
                    Amount = 300000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 300000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Sunflower Field",
                    Amount = 300000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Red Boost",
                    Amount = 1000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sunflower Seed",
                    Amount = 500
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowbear",
                    Amount = 250,
                    DisplayAsFrom = "Snowbears"
                }, {
                    Type = "Craft Ingredients",
                    Amount = 75
                }, {
                    Type = "Equip Beequips",
                    Amount = 14
                }, {
                    Type = "Collect Tokens",
                    Tag = "Stocking",
                    Amount = 10,
                    DisplayAsFrom = "Brown Bear\'s Stockings"
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1000000000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "BeequipStorageSlot",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 5
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Building a [Festive Wreath] is a daunting task. It\'s difficult even for the best of us!", "If you feel like you\'re about to give up, just close your eyes, and make a little wish...", "Just whisper: \"Give me the will and determination to power through these tedious trials\"", "And he may answer your call for help, with a second wind of festive vigor!", "Yes, Bubble Bee Man is always listening. He\'s listening to us right now. Ho ho ho...", "For example, he heard what you said about Puppy Bee, Festive Bee.", "He heard it and then he told it to me. It wasn\'t very nice at all.", "Maybe I should take your [Festive Wreath] and give it to the beekeeper.", "Oh ho ho, no I couldn\'t do that. The beekeeper must forge their [Festive Wreath] themselves." }
        },
        Ongoing = {
            Say = { "Festive Bee said Puppy Bee is useless without it\'s Gifted Hive Bonus!", "Can you believe that? And I thought Festive was supposed to be a jolly, joyous bee." }
        },
        Finish = {
            Say = { "🎵 We\'re making a wreath, and it\'s turning out nice 🎵", "🎵 Any old wreath would never suffice 🎵", "🎵 [Festive Wreaths] are coming, to town! 🎵", "Ho ho ho. Not my best lyrical work.", "Spectacular work, little one!", "If I didn\'t know better, I\'d say you\'ve got a little magic in your as well!", "Just 6 more quests to go until your [Festive Wreath] is finished!" }
        }
    };

    if v27.Quest then
        v27.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v27);
    local v28 = {
        Quest = {
            Name = "Bee Bear 2020 20",
            DisplayName = "Festive Wreath Workshop 5",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 1000000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Amount = 1000000000
                }, {
                    Type = "Collect Goo",
                    Zone = "Sunflower Field",
                    Amount = 50000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Mark",
                    Amount = 1000
                }, {
                    Type = "Catch Falling Coconuts",
                    Amount = 50
                }, {
                    Type = "Catch Falling Beesmas Lights",
                    Amount = 100
                }, {
                    Type = "Use Toy",
                    Toy = "Gingerbread House",
                    Amount = 2,
                    DescriptionOverride = "Check Mother Bear\'s Gingerbread House 2 times."
                }, {
                    Type = "Use Toy",
                    Toy = "Honey Wreath",
                    Amount = 5,
                    DescriptionOverride = "Admire Black Bear\'s Honey Wreath 5 times."
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 5
                }, {
                    Type = "Defeat Snowbear",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1500000000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "BeequipStorageSlot",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "BeequipCaseSlot",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 100
                } },
            Expiration = Value
        },
        Start = {
            Say = { "They said it couldn\'t be done. They said it wouldn\'t make any sense.", "And yet, here we are, dragging Beesmas deep into the new year! With no sign of stopping, ho ho!", "Haters will say Beesmas takes place in December.", "To them we say \"Bah humbug\"!", "Once we\'ve finished your [Festive Wreath], there will be no getting rid of Beesmas!", "It\'ll be with you all year long. And the Festive Marks it produces are so big...", "That nobody will be able to ignore it!", "You and your bees just need to keep collecting those ingredients", "And my Festive Bee will keep slaving away constructing your [Festive Wreath].", "And Gingerbread Cub Buddy will prepare the tasks for your next quest,", "While Puppy Bee will continues to provide the moral support.", "Next up, you\'ll need to harvest the soul of a level 10 Snowbear!", "It\'s the secret ingredient that makes a [Festive Wreath] truly special." }
        },
        Ongoing = {
            Say = { "Back in my workshop, I\'ve got a hive full of level 20 Gifted Festive Bees! Ho ho ho!", "The Festive Bee I brought with me isn\'t quite on their level yet.", "She\'s getting there though! Slowly but surely." }
        },
        Finish = {
            Say = { "Ho ho hoorah! You\'ve done it again!", "Through hard work and the magic of Beesmas, you\'ve prevailed through 5 exceptionally difficult quests!", "And now your [Festive Wreath] is halfway complete. Just 5 more quests to go!", "To celebrate your progress, I\'ve prepared a slightly-better-than-usual reward just for you:", "100 [Tickets] and a [Beequip Case Slot]! Ho ho ho!", "Now your Beequip case has a nice and even 15 slots. 14 slots just looked sloppy!", "You\'re doing a spectacular job dragging Beesmas on and on and on!", "Hopefully you maintain that merry determination through the remaining quests.", "They\'re merrilly merciless to say the least! Ho ho ho ho!" }
        }
    };

    if v28.Quest then
        v28.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v28);
    local v29 = {
        Quest = {
            Name = "Bee Bear 2020 21",
            DisplayName = "Festive Wreath Workshop 6",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Mountain Top Field",
                    Amount = 1500000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Strawberry Field",
                    Amount = 1200000000
                }, {
                    Type = "Collect Goo",
                    Amount = 250000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Festive Gift",
                    Amount = 250,
                    DisplayAsFrom = "Festive Gifts"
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
                }, {
                    Type = "Use Items",
                    Item = "Bitterberry",
                    Amount = 250
                }, {
                    Type = "Collect Tokens",
                    Tag = "Mondo Chick",
                    Amount = 250,
                    DisplayAsFrom = "Mondo Chick"
                }, {
                    Type = "Use Toy",
                    Toy = "Beesmas Feast",
                    Amount = 4,
                    DescriptionOverride = "Dig in to Polar Bear\'s Beesmas Feast 4 times."
                }, {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2000000000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "BeequipStorageSlot",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 5,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = {
                "Gather round, little ones. Let\'s have a little chat.",
                "Puppy Bee, Gingerbread Cub, you listen up too.",
                "During all the festivities, we sometimes forget to appreciate the moment",
                "We\'re so busy opening [Presents] and constructing [Festive Wreaths] that we forget what\'s truly important.",
                "Like being thankful for our loved ones, and the precious bond between a beekeeper and their bees...",
                "And becoming overwhelemed with spiritual awe at the glory of the Bubble Bee Man, and all he\'s given us...",
                "Or being blessed with deals so good they\'re practically a steal in Bee Bear\'s always-low-prices Catalog...",
                "And of course, getting really fat so that we may endure the cold, cool winter.",
                "All those things are what Beesmas is REALLY about. We musn\'t forget it!",
                "So next time you\'re frolicing through a snowstorm, or beating up a Snowbear...",
                "Just remember... you\'ve also got to do those other things too!",
                "And that\'s the way it\'s going to be forever, from here on out.",
                "Forever and ever, in this neverending Beesmas wonder land, from which there\'s no escape."
            }
        },
        Ongoing = {
            Say = { "Eat up, bees! Stuff those precious little faces full of [Treats] as fast as you can!", "Quickly, now, quickly! Fatten up before you freeze to death!" }
        },
        Finish = {
            Say = { "🎵 O come, all beekeepers 🎵", "🎵 Joyful and triumphant 🎵", "🎵 O come ye, o cooome ye to Beesmas Mountain 🎵", "🎵 Thaat\'s what I call it. The name is a biiig hit. 🎵", "🎵 We call it \"Beesmas Mountain\" 🎵", "🎵 We all say Beesmas Moountain... 🎵", "🎵 So come to Beesmas MooUntain... 🎵", "🎵 To earn quest awards! 🎵", "Ho ho ho! Yes, \"Beesmas Mountain\" is the perfect name for this place!", "Especially now that you\'ve transformed it into a jovial utopia with all these decorations!", "All Beesmas Mountain needs now is a [Festive Wreath] for your Festive Bee.", "Just 4 more quests to go, and we can wrap it up!" }
        }
    };

    if v29.Quest then
        v29.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v29);
    local v30 = {
        Quest = {
            Name = "Bee Bear 2020 22",
            DisplayName = "Festive Wreath Workshop 7",
            Xmas = true,
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 4000000000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Strawberry",
                    Amount = 1000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Ticket",
                    Amount = 50
                },
                {
                    Type = "Use Items",
                    Item = "Neonberry",
                    Amount = 25
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Stocking",
                    Amount = 20,
                    DisplayAsFrom = "Brown Bear\'s Stockings"
                },
                {
                    Type = "Use Toy",
                    Toy = "Gingerbread House",
                    Amount = 2,
                    DescriptionOverride = "Check Mother Bear\'s Gingerbread House 2 times."
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 20
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 1
                },
                {
                    Type = "Catch Mythic Meteors",
                    Amount = 10
                },
                {
                    Type = "Have Items",
                    Amount = 7,
                    Item = "Xmas2020GiftBox",
                    DescriptionOverride = "Open " .. 7 .. " Gift Boxes around the map."
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 3000000000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "BeequipStorageSlot",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RedExtract",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Ho ho ho. I\'ve seen many, many Beesmases in my time, but never one quite as nice as this!", "And that\'s saying a lot - I do this every year, and I\'m over 250 year olds!", "How, you ask? Ho ho ho haven\'t you learned? I\'m MAGIC!", "Every little thing I do is magic!", "Like bringing Gingerbread Cub Buddy to life - that\'s pure magic.", "And getting fitting my chubby little Festive Bee into that [Festive Wreath] - that took some REAL magic!", "But even with all my magic, I\'ve never been able to acomplish what YOU\'VE accomplished.", "You\'ve kept last year\'s Beesmas joy alive MONTHS into the next year.", "Yes, through your determination, and the joy of your bees, this Beesmas simply refuses to end!", "And when your [Festive Wreath] is complete - it never has to!", "These remaining quests will add the finishing touches to your wreath.", "But don\'t let your guard down - they\'re the most tedious ones yet by far!" }
        },
        Ongoing = {
            Say = { "Ho ho ho, are you as excited for Summertime Beesmas as I am?", "We\'ll be hosting Beesmas barbeques, soaking in those festive Beesmas sunbeams.", "This neverending Beesmas just keeps getting better and better!" }
        },
        Finish = {
            Say = { "Fantastic work! Seeing you catch those meteors sure made ME merry, at least!", "Oooh, everying is going so spendidly that it almost feels like a dream...", "Except this is a dream we\'ll NEVER wake up from!", "When your [Festive Wreath] is complete, it\'ll be a jolly Beesmas-dream filled slumber party for the rest of our lives!", "Ho ho ho ho! Whoever said a good thing can\'t last certainly looks silly now.", "Just 3 more quests until the wreath is complete!" }
        }
    };

    if v30.Quest then
        v30.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v30);
    local v31 = {
        Quest = {
            Name = "Bee Bear 2020 23",
            DisplayName = "Festive Wreath Workshop 8",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pine Tree Forest",
                    Amount = 5000000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 1000000000
                }, {
                    Type = "Collect Goo",
                    Color = "Red",
                    Amount = 250000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Moon Charm",
                    Amount = 250
                }, {
                    Type = "Use Items",
                    Item = "Micro-Converter",
                    Amount = 10
                }, {
                    Type = "Use Items",
                    Item = "FieldDice",
                    Amount = 10
                }, {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 200
                }, {
                    Type = "Share Jelly Beans",
                    Amount = 100
                }, {
                    Type = "Use Toy",
                    Toy = "Honeystorm",
                    Amount = 4,
                    DescriptionOverride = "Activate 4 Honeystorms."
                }, {
                    Type = "Use Toy",
                    Toy = "Snow Machine",
                    Amount = 4,
                    DescriptionOverride = "Use Bucko Bee\'s Snow Machine 4 times."
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Scorpion",
                    Amount = 25
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Tunnel Bear",
                    Amount = 1
                }, {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 11
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5000000000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "BeequipStorageSlot",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Box-O-Frogs",
                    Amount = 3,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Delivering [Presents] is certainly one of the greatest joys of Beesmas", "But making enough [Presents] for everyone is a challenge, even for a magical Bee Bear like myself!", "Thankfully there are other methods of giving back to your family and friends", "Like sharing your [Jelly Beans] to grant them amazing boosts!", "Or activating Bucko Bee\'s Snow Machine to share [Snowflakes] to all players on the map/", "In order to charge your [Festive Wreath]\'s magical powers, you\'ll need to share such gifts with countless friends!", "Yes, the pure joy of giving itself is the secret ingredient in a quality [Festive Wreath].", "So go, go! Go spread joy to others in the most efficient ways possible! It\'s the only way we\'ll finish in time!" }
        },
        Ongoing = {
            Say = { "Have you ever seen Monsters Inc? The Pixar movie?", "Well, you know how the monsters charge up batteries by scaring children?", "Ho ho ho, well what we\'re doing is basically that, but the opposite!", "We charge up our festive powers through spreading pure joy!", "...", "Festive Bee has just informed me that the monsters end up charging their batteries through laughter.", "So basically the same thing we\'re doing. Please don\'t sue us Pixar! Ho ho ho ho!" }
        },
        Finish = {
            Say = { "🎵 Iiii saw Cool Bee kissing Black Bear\'s paws 🎵", "🎵 Underneath the Honey Wreath last niiight 🎵", "🎵 Why it did that sure beats me 🎵", "🎵 But what an awkward thing to see 🎵", "🎵 Cool Bee kissing Black Bear\'s paaawsss laaast NIIIGHT 🎵", "Ho ho ho! Cool Bee can be pretty weird.", "Anyways, you did it! You charged up your [Festive Wreath] with the pure joy of others!", "Now there\'s only 2 more steps to go before it\'s ready for your Festive Bee!" }
        }
    };

    if v31.Quest then
        v31.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v31);
    local v32 = {
        Quest = {
            Name = "Bee Bear 2020 24",
            DisplayName = "Festive Wreath Workshop 9",
            Xmas = true,
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 10000000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Rose Field",
                    Amount = 5000000000
                },
                {
                    Type = "Collect Goo",
                    Amount = 1000000000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Pineapple",
                    Amount = 1000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Stick Nymph",
                    Amount = 1000,
                    DisplayAsFrom = "Stick Nymph"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Bomb",
                    Amount = 1000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Melody",
                    Amount = 100
                },
                {
                    Type = "Complete Quests",
                    Pool = "Polar Bear",
                    Amount = 10
                },
                {
                    Type = "Catch Mythic Meteors",
                    Amount = 50
                },
                {
                    Type = "Craft Ingredients",
                    Amount = 100
                },
                {
                    Type = "Use Toy",
                    Toy = "Honeyday Candles",
                    Amount = 3,
                    DescriptionOverride = "Admire Riley Bee\'s Honeyday Candles 3 times."
                },
                {
                    Type = "Have Items",
                    Amount = 8,
                    Item = "Xmas2020GiftBox",
                    DescriptionOverride = "Open " .. 8 .. " Gift Boxes around the map."
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000000000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "BeequipStorageSlot",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "This Beesmas has been the best one yet! And there\'s no signs of it stopping!", "My Festive Bee is getting a little concerned, ho ho ho!", "What\'s the matter, Festive Bee? Isn\'t this what you wanted?", "Non-stop winter wonderland holly jolly magical merriment everwhere you look!", "What\'s that? You couldn\'t possibly be getting TIRED of Beesmas?", "Not you too, Festive Bee! You\'re supposed to be my #1 supporter!", "Could it be that maybe, just maybe, this neverending Beesmas plan wasn\'t a good idea?", "Has Bee Bear made a folly by being just a little TOO jolly?", "...No. What would BBM think he he could hear me right now?", "And he CAN hear me! Oh ho ho oh no.", "If I don\'t believe in the magic of Beesmas, then WHO WILL?", "Just snap out of it Festive Bee, this Beesmas is just getting started!", "The beekeeper just needs to finish 2 more quests, and their [Festive Wreath] will be complete.", "Maybe that will cheer you up..." }
        },
        Ongoing = {
            Say = { "This is what I get for letting Festive Bee skip BBM Sunday school.", "My own bees, starting to lose their belief in Beesmas!", "What kind of Honeyday deity lets their OWN BEES stray in such a way!", "Ho ho oh no no no..." }
        },
        Finish = {
            Say = { "Oh, wonderful!", "Watching you complete that exceptionally hard quest has snapped Festive Bee out of her scroogy stupor!", "We\'re back in action! And Beesmas 2020/2021/2XXX has been saved once more!", "And it can be saved forever, if you complete just 1 more quest.", "It\'ll be a true challenge, a test of faith...", "But you can do it! As long as you BELIEVE." }
        }
    };

    if v32.Quest then
        v32.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v32);
    local v33 = {
        Quest = {
            Name = "Bee Bear 2020 25",
            DisplayName = "Festive Wreath Workshop 10",
            Xmas = true,
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Amount = 25000000000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Festive Gift",
                    Amount = 500,
                    DisplayAsFrom = "Festive Gifts"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Mark",
                    Amount = 2500
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 1000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Ticket",
                    Amount = 50
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Gumdrops",
                    Amount = 200
                },
                {
                    Type = "Catch Falling Beesmas Lights",
                    Amount = 150
                },
                {
                    Type = "Give Presents",
                    Amount = 12
                },
                {
                    Type = "Defeat Monsters",
                    Amount = 5,
                    MonsterType = "Vicious Bee",
                    MonsterTypes = { "Vicious Bee", "Gifted Vicious Bee" }
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 1
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Tunnel Bear",
                    Amount = 1
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 12
                },
                {
                    Type = "Use Toy",
                    Toy = "Honey Wreath",
                    Amount = 2,
                    DescriptionOverride = "Admire Black Bear\'s Honey Wreath 2 times."
                },
                {
                    Type = "Use Toy",
                    Toy = "Beesmas Feast",
                    Amount = 2,
                    DescriptionOverride = "Dig in to Polar Bear\'s Beesmas Feast 2 times."
                },
                {
                    Type = "Use Toy",
                    Toy = "Gingerbread House",
                    Amount = 2,
                    DescriptionOverride = "Check Mother Bear\'s Gingerbread House 2 times."
                },
                {
                    Type = "Use Toy",
                    Toy = "Onett\'s Lid Art",
                    Amount = 2,
                    DescriptionOverride = "Gander at Onett\'s Lid Art 2 times."
                },
                {
                    Type = "Use Toy",
                    Toy = "Honeyday Candles",
                    Amount = 2,
                    DescriptionOverride = "Admire Riley Bee\'s Honeyday Candles 2 times."
                },
                {
                    Type = "Use Toy",
                    Toy = "Snow Machine",
                    Amount = 2,
                    DescriptionOverride = "Use Bucko Bee\'s Snow Machine 2 times."
                },
                {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 13
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 15000000000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "BeequipStorageSlot",
                    Amount = 1
                }, {
                    Category = "Beequip",
                    Type = "Festive Wreath",
                    Amount = 1,
                    Quality = 0.5
                } },
            Expiration = Value
        },
        Start = {
            Say = {
                "Looking around at each and every one of your bees...",
                "It\'s clear to see that this Beesmas has been an undeniable success! Oh yes!",
                "They\'re all full of cheer, decked out in Beequips, and stuffed full of delicious Beesmas [Treats]!",
                "Our merry mission was a success! What more could I ask for?",
                "You know... I\'m beginning to think that maybe the best way to celebrate Beesmas forever...",
                "Is to keep the joy of our bees alive in our hearts, and to cherish the memories we\'ve made, always.",
                "Ho ho! Yes, it\'s true. After a chat with my bees and Gingerbread Cub, we\'ve made a decision.",
                "After your [Festive Wreath] is done, we\'ll return to my workshop to prepare for next winters festivities.",
                "It\'ll be up to you and YOUR Festive Bee, decked out in its [Festive Wreath], to keep the memories of Beesmas alive here.",
                "How does that sound, little ones? Are we all ready to move on with our lives?",
                "Ho ho ho ho! Not so fast! Not until the beekeeper\'s [Festive Wreath] is complete!",
                "So buckle up and brace yourself for the most daunting Beesmas quest yet.",
                "This is the moment of truth! Remember, Bubble Bee Man is watching!",
                "Let\'s fire up the festivities to 110% and finish up your [Festive Wreath]!"
            }
        },
        Ongoing = {
            Say = { "Yes, I did say this Beesmas would go on forever...", "Why the sudden change of heart?", "Ho ho ho, to be honest, it wasn\'t my idea!", "We held a vote. My bees and Gingerbread Cub Buddy all voted to go home!", "Even though my vote counts double, I was overruled, 3 to 2..." }
        },
        Finish = {
            Say = {
                "Oh ho ho ho oh oh Oh yeaaah!! You\'ve done it, little helper! You\'ve done it all!",
                "You\'ve spread inordinate amounts of Beesmas joy to every bear and bee on this mountain!",
                "You\'ve extended this traditionally December-centric holiday well into the new year!",
                "You\'ve purchased enough goods in my catalog to kickstart next year\'s Beesmas planning!",
                "And most importantly of all, you\'ve finished constructing your [Festive Wreath]!",
                "With this equipped to your Festive Bee, the magic of Beesmas will stay with you all year long!",
                "It\'ll be a constant reminder of all you accomplished this magical Honeyday season.",
                "And now my bees and I can get ready to return to my workshop, to prepare new gifts for next winter!",
                "Ho ho ho, don\'t be sad! Remember...",
                "Beesmas can be a year long thing, as long as you keep the magic alive in your heart!",
                "All you have to do is believe in your bees, believe in Bubble Bee Man,",
                "And always keep that [Festive Wreath] equipped to your Festive Bee from here on out!",
                "Never remove it, ever, or all your memories of this year\'s Beesmas will be lost!",
                "It\'ll be like it never happened - everyone will forget all the joy you spread.",
                "Also your Festive Bee will lose 5 levels, and it\'ll become ungifted.",
                "So go, go enjoy that [Festive Wreath] and keep spreading Beesmas cheer year round!",
                "Be a good beekeeper, stay out of trouble!",
                "Puppy Bee, pack up your ball. We\'re heading out!",
                "Farewell, dear beekeeper! And Merrrrrry Beesmaasssss!"
            }
        }
    };

    if v33.Quest then
        v33.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v33);
    u5:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "My Festive Bee and I can move so fast, that it appears like we\'re still standing here when we\'re actually not.", "We\'re just popping in every other millisecond to keep things looking festive!", "Ho ho ho! I\'m delivering thousands of gifts as we speak.", "That\'s the power of Beesmas! As long as you beelieve." }
        }
    });
end;