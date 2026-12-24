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

local function taskPurchaseBundles(p4) -- Line: 31
    return {
        Type = "Purchase Bee Bear\'s Catalog Items",
        Amount = p4
    };
end;

return function(u5) -- Line: 44, Name: init
    local Value = game.ReplicatedStorage.Xmas2024BDeadline.Value;
    u5.DisplayName = "Bee Bear";
    u5.Expiration = Value;
    local u6 = 0;

    local function pushEvent(p7) -- Line: 56
        -- upvalues: u6 (ref), Value (copy), u5 (copy)
        if p7.Quest then
            u6 = u6 + 1;
            p7.Quest.Name = "BeeBear24B_" .. u6;
            p7.Quest.Expiration = Value;
            p7.Quest.Theme = "Xmas";
        end;

        u5:AddEvent(p7);
    end;

    local v8 = {
        Quest = {
            DisplayName = "Winter Spotlight (1/3): Let It Snow",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 150
                }, {
                    Type = "Convert Pollen",
                    AtHive = true,
                    Amount = 150
                }, {
                    Type = "Collect Items",
                    Item = "Snowflake",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1500
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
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
                "Ho ho ho ho! Look whose arrived with the snow.",
                "It\'s me, Bee Bear, the magical mascot of Beesmas! Along with my jolly crew.",
                "Each year, we come to this mountain to spread Honeyday Cheer.",
                "We give out gifts and celebrate bees in the festive tradition of Beesmas!",
                "We already celebrated Beesmas this summer, and I said we\'d skip it this winter...",
                "But by the magic of promotional spotlights, we\'re back! It\'s a Beesmas miracle!",
                "Now, there\'s nothing surprising about this Beesmas - just good old fashioned Honeyday grinding. No gimmicks.",
                "But, I HAVE brought something special with me. This beautiful blue spinning flame!",
                "What is it, you ask? Why, it\'s the [Roblox Winter Spotlight Standard Token]! Ooooh!",
                "If you help me spread some festive cheer, wrap up a present, and deliver it to a friend...",
                "This Standard Token will be all yours! It\'ll take just 3 simple quests.",
                "Let\'s get right into it! Beesmas day is approaching and we\'ve got so much preparation to do.",
                "Collect 150 Pollen from White Flowers...",
                "Convert 150 Pollen into Honey at your Hive...",
                "And collect 5 [Snowflakes]! Those occasionally fall from the sky onto flower fields. Keep an eye out!"
            }
        },
        Ongoing = {
            Say = { "We had not intended to celebrate Beesmas this winter.", "Not so soon after Summersmas, nuh uh.", "But when Roblox gave me this [Roblox Winter Spotlight Standard Token], what was I to do?", "It would only be right to hand them out to you! Ho ho." }
        },
        Finish = {
            Say = { "Splendid! You\'ve done it! You\'ve completed the easiest Beesmas quest of all!", "For that you\'ve earned some goodies...", "A [Micro-Converter], which will automatically convert all Pollen in your bag to Honey!", "A [Royal Jelly], which can transform a bee of yours into a different type!", "And a [Gingerbread Bear], which you can use to purchase special items in little ol\' Bee Bear\'s Catalog!", "I can feel a hint of jolly joy just beginning to bud up. But there\'s many more quests to do before it\'ll blossom!", "Complete just 2 more quests, and the [Roblox Winter Spotlight Standard Token] is all yours!" }
        }
    };

    if v8.Quest then
        u6 = u6 + 1;
        v8.Quest.Name = "BeeBear24B_" .. u6;
        v8.Quest.Expiration = Value;
        v8.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v8);
    local v9 = {
        Quest = {
            DisplayName = "Winter Spotlight (2/3): Preparing A Present",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 300
                }, {
                    Type = "Collect Pollen",
                    Tag = "Clippers",
                    Amount = 200,
                    Desc = "Collect 200 Pollen with Clippers."
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ladybug",
                    Amount = 5,
                    DisplayAsFrom = "Ladybugs"
                }, {
                    Type = "Collect Items",
                    Item = "Treat",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2000
                }, {
                    Category = "Eggs",
                    Type = "Present",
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
            Say = { "There\'s nothing more festive than a wrapped up [Present].", "Tis the season for giving, after all.", "But preparing a [Present] takes time, effort, and LOVE.", "Love expressed through completing quests!", "Complete this quest to wrap up a [Present] so that we can deliver some Honeyday cheer!", "Collect 300 Pollen from the Mushroom Field...", "Collect 200 Pollen with the Clippers you can purchase in the Shop to my left...", "Collect 5 Tokens from Ladybugs...", "And collect 1 [Treat]!" }
        },
        Ongoing = {
            Say = { "A [Present] is the perfect way to express your gratitude to those you love!", "But if you want to show ME your love, there\'s only one way. Completing my quests!" }
        },
        Finish = {
            Say = { "🎵 It\'s beginning to look a lot like Beesmas 🎵", "🎵 Everywhere you go ~ 🎵", "🎵 Wrapping [Presents] with our bees, placing stars atop the trees, 🎵", "🎵 And scooping pollen up like snow! 🎵", "Ho ho ho! And just like that, we\'ve finished wrapping a [Present]!", "I\'ll hand it over to you, but it is NOT for you to open!", "Talk to me again when you\'re ready to start the FINAL quest for the blue flame thing-a-ma-bob." }
        }
    };

    if v9.Quest then
        u6 = u6 + 1;
        v9.Quest.Name = "BeeBear24B_" .. u6;
        v9.Quest.Expiration = Value;
        v9.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v9);
    local v10 = {
        Quest = {
            DisplayName = "Winter Spotlight (3/3): The Gift of Giving",
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 2000
                }, {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 750
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 750
                }, {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 5
                }, {
                    Type = "Use Items",
                    Item = "GingerbreadBear",
                    Amount = 1
                }, {
                    Type = "Give Presents",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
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
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "HolidayEventToken",
                    Amount = 1,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "The love of a bee for it\'s keeper is pure magic!", "Bees give us their all all year long.", "We should learn a thing or two from them. It\'s time to give back to those we appreciate!", "Deliver the [Present] we wrapped to a different character to show them that you care!", "But more imporantly, so that they feel obliged to give you something back in return...", "Help me spread this little bit of cheer, and I\'ll gift YOU the [Roblox Winter Spotlight Standard Token]!", "Collect 2,000 Pollen...", "Collect 750 Pollen from Red Flowers...", "Collect 750 Pollen from the Clover Field...", "Use 5 [Snowflakes] to share a soothing breeze with all players in this server...", "Feed 1 [Gingerbread Bear] to a bee of yours, to demonstrate your gratitude...", "And deliver a [Present] to an NPC of your choice!" }
        },
        Ongoing = {
            Say = { "When you give a [Present] to a bear, they\'ll always give you something back!", "Which begs the question, is giving truly an altruistic act?", "Ho ho ho, who cares? Giving is giving, that\'s the magic of it!", "Our motivations mean nothing in the grand scheme of Beesmas." }
        },
        Finish = {
            Say = { "How jolly! You brought a bit of Beesmas magic to the otherwise mundane life of one of this game\'s NPCs!", "And, at the same time, spent some meaningful quality time with your bees!", "For that reason, I believe you\'ve earned this fair and square:", "The Bee Swarm Simulator [Roblox Winter Spotlight Standard Token], most rare!", "May it\'s icey bluish flame forever burn bright...", "Within the Badge section of your profile page - a lil\' BSS blight!", "And if what\'s described as \"Standard\"s not enough...", "Keep decorating the map with festive fluff!", "Then, eventually, you may aquire...", "A flame more elite that you likely desire.", "If you\'d like to keep questing, just talk to me again.", "There\'s so much more Beesmas preparation to do!" }
        }
    };

    if v10.Quest then
        u6 = u6 + 1;
        v10.Quest.Name = "BeeBear24B_" .. u6;
        v10.Quest.Expiration = Value;
        v10.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v10);
    local v11 = {
        Quest = {
            DisplayName = "Ability Token Tidings",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Spider Field",
                    Amount = 10000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Strawberry Field",
                    Amount = 10000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 100
                }, {
                    Type = "Collect Items",
                    Item = "Strawberry",
                    Amount = 25
                }, {
                    Type = "Collect Items",
                    Item = "Snowflake",
                    Amount = 25
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RedExtract",
                    Amount = 1,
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
            Say = {
                "The bees are un-bee-lievably talented. In fact, SO talented, that some call them...",
                "🧙 ~ M A G I C ~ 🪄",
                "Ho hoo, and they\'re right. Every bee is a little bit magical. Just like me!",
                "That\'s how they\'re able to produce Ability Tokens!",
                "Many bees drop coin-looking Ability Tokens on flowers for YOU to pick up.",
                "When you do, their ability will activate! And they have so many types of abilities!",
                "Festive Bee to my left, for example, has an ability that grants gifts to ALL players on your server!",
                "And Festive Bee\'s wearing the Festive Wreath unlock another ability, which spawns a totem that generates even MORE gifts.",
                "That\'s why Festive Bee and I make such a great pair. She makes many of the gifts that we put in those [Presents].",
                "Now, for every 2 quests you complete, I\'ll give you another one [Present] to hand out.",
                "And with each [Present] you hand out, the Beesmas Tree becomes ever more powerful!",
                "Finish this one with haste, because your next [Present] is nearly ready!"
            }
        },
        Ongoing = {
            Say = { "Basic Bee and Brave Bee are the only bees that can\'t produce Ability Tokens.", "Sadly, yes, that does in fact mean that they are the only bees who aren\'t magic.", "Poor little merely mortal bees. But at least they try!" }
        },
        Finish = {
            Say = { "🎵 On the 4th day of Beesmas, my bee swarm spawned for me: 🎵", "🎵 4 Focuses 🎵", "🎵 3 Blue Bombs 🎵", "🎵 2 Honey Marks 🎵", "🎵 And some other cool abilitiesss! 🎵", "Ho ho ho! Neat!", "Those Ability Tokens generated enough magic for us to complete the next [Present]!", "Who will you give it to, hmm? It\'s an important decision.", "Each bear will give you a different [Ornament] in return. And each [Ornament] has different powers that last all Beesmas long.", "I won\'t go into detail about them here, but a smart Beekeeper might look up in advanced which [Ornament] does what.", "Ok, here\'s your [Present]! Go deliver some cheer, then come back for another quest!" }
        }
    };

    if v11.Quest then
        u6 = u6 + 1;
        v11.Quest.Name = "BeeBear24B_" .. u6;
        v11.Quest.Expiration = Value;
        v11.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v11);
    local v12 = {
        Quest = {
            DisplayName = "Shopping In A Winter Wonderland",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 80000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 30000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 10000
                }, {
                    Type = "Collect Items",
                    Item = "Blueberry",
                    Amount = 25
                }, {
                    Type = "Collect Items",
                    Item = "Ticket",
                    Amount = 25
                }, {
                    Type = "Collect Items",
                    Item = "Basic",
                    Amount = 1
                }, {
                    Type = "Collect Items",
                    Item = "GingerbreadBear",
                    Amount = 3
                }, {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 200000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlueExtract",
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
            Say = { "During this most special time of year, we reflect on what really matters.", "Like family, and our bees, and the economy.", "It\'s tough out there for a struggling up-and-coming beekeeper, barely scraping by.", "That\'s why I\'ve put together something special: Bee Bear\'s Catalog!", "This convenient shop can be accessed by clicking on the Gingerbread Bear timer on the right of your screen.", "In it, I\'ve prepared a bunch of wonderful wares for you to purchase!", "So many useful tools and gadgets to help your honeymaking process. At bargain bin prices!", "But I don\'t accept honey as money - oh ho ho nooo!", "My wares can only be bought with magical [Gingerbread Bears] and [Snowflakes]!", "Lucky for you, those things are everywhere during Beesmas!", "For this next quest, let\'s celebrate something truly special...", "Capitalism! That\'s what Beesmas is REALLY about. And bees, of course." }
        },
        Ongoing = {
            Say = { "Astute beekeepers might notice that many quests this Beesmas require you to collect specific items.", "And they may notice that, with a little planning, my catalog can be a convenient way to fulfill those tasks fast!", "And, if you let other beekeepers be your guinea pig first...", "You might be able to time your quest completions, and [Present] deliveries, in a way that\'ll help too!", "It\'s all part of the jolly jigsaw puzzle that is Beesmas!" }
        },
        Finish = {
            Say = { "Splendid work little one!", "Your funding goes to a good cause. It subsidizes the rewards I hand out for my quests!", "It also helps me level up my Festive Bee and Puppy Bee.", "And, if there\'s anything left over, I put the profits into a jolly ol\' investment portfolio.", "The dividends will secure the Beesmas festivies for centuries to come!", "But funding\'s not enough: Beesmas magic only comes to life through hard work!", "We\'ve many more quests to go, and [Presents] to deliver." }
        }
    };

    if v12.Quest then
        u6 = u6 + 1;
        v12.Quest.Name = "BeeBear24B_" .. u6;
        v12.Quest.Expiration = Value;
        v12.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v12);
    local v13 = {
        Quest = {
            DisplayName = "Present From A Planter",
            Tasks = { {
                    Type = "Make Honey",
                    Farmed = true,
                    Amount = 500000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Boost",
                    Amount = 100
                }, {
                    Type = "Collect Tokens",
                    Tag = "Planter",
                    Amount = 25,
                    DisplayAsFrom = "Planters"
                }, {
                    Type = "Collect Items",
                    Item = "Pineapple",
                    Amount = 50
                }, {
                    Type = "Collect Items",
                    Item = "Bitterberry",
                    Amount = 10
                }, {
                    Type = "Collect Items",
                    Item = "SoftWax",
                    Amount = 3
                }, {
                    Type = "Collect Nectar",
                    Amount = 3600
                }, {
                    Type = "Use Toy",
                    Toy = "Honey Wreath",
                    Amount = 1,
                    DescriptionOverride = "Admire Black Bear\'s Honey Wreath."
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 2,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 2,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Have you ever used a Planter? Ho ho ho! I hope so!", "Because Planters make collecting pollen and materials a breeze!", "You plant one in a field, and it\'ll magically grow all on it\'s own over time.", "Once it\'s done, you can harvest it to instantly collect pollen and many other goodies!", "But most importantly, Planters give you special boosts called Nectar.", "Different fields produce different Nectars, and different Nectars power up different things!", "It sounds complicated, because it is. But you don\'t need to understand all the details.", "The important thing is to bee-lieve in the magic of Planters. And to use them to complete this quest!", "You can purchase single-use Paper Planters in the yellow shop in the 10 Bee Zone.", "Dapper Bear also sells many reusable planters in his boutique beyond the Stump Field.", "Now go collect that Nectar! Your next [Present] is nearly complete." }
        },
        Ongoing = {
            Say = { "Planters don\'t grow when you\'re not in the game. Why?", "Because Planters thrive off the joy of a keeper!", "When you\'re gone, your poor planters fall into a listless stasis...", "No pain, but no joy. No decay, but no growth...", "Those poor poor Planters! I would that electric bills not exist so they need never be alone." }
        },
        Finish = {
            Say = { "🎵 Deck the fields with lots of Planters 🎵", "🎵 Fa la la la laaa, la laa, la, laaaa 🎵", "🎵 That is how you get that Nectar 🎵", "🎵 Fa la la la laaa, la laa, la, laaaa 🎵", "🎵 Harvest them for stuff to consume 🎵", "🎵 Fa la laa, la la laaa, laa, laa, laaaa 🎵", "🎵 You might even find a Puffshroom 🎵", "🎵 Fa la la la laaaa, la laaa, laaa, laaaaa 🎵", "Oh yes! Planters sometimes spawn Puffshrooms when harvested at full growth.", "Puffshrooms are like mushrooms, but much more jolly and fun.", "But more about Puffshrooms later. For now, your next [Present] is complete!", "And the magic of Beesmas is truly taking hold now! I can feel it in the air!", "Honeyday cheer is beginning to festively flood over every inch of this map!", "But we\'re not done yet, oh no no no. Beesmas day is approaching, and we\'ve got so much to do to make it truly special." }
        }
    };

    if v13.Quest then
        u6 = u6 + 1;
        v13.Quest.Name = "BeeBear24B_" .. u6;
        v13.Quest.Expiration = Value;
        v13.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v13);
    local v14 = {
        Quest = {
            DisplayName = "Sprout Time For Scrooge Sleighing",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 900000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 400000
                }, {
                    Type = "Collect Pollen",
                    Tag = "Scissors",
                    Amount = 200000,
                    Desc = "Collect 200,000 Pollen with Scissors."
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 300,
                    DisplayAsFrom = true
                }, {
                    Type = "Use Items",
                    Item = "Pineapple",
                    Amount = 100
                }, {
                    Type = "Defeat Puffshrooms",
                    Level = 4,
                    Amount = 1
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Zombie",
                    Amount = 20
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 10
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 3
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowbear",
                    Amount = 50,
                    DisplayAsFrom = "Snowbears"
                }, {
                    Type = "Defeat Snowbear",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 4000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RedBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 2,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Beesmas is for lovers. Not for fighters.", "But sometimes, lovers gotta fight. Fight for what\'s right. Fight to save Beesmas!", "And sometimes, you gotta do a little cleaning up here and there. Oh yes.", "You\'ve gotta weed out the unjolly blemishes that would seek to bring down the vibes.", "That\'s the thing about magic - it survives on vibes! And scrooges are the scorge of vibes.", "Werewolves, zombies, and, worst of all, Snowbears. All naughty buzz kills.", "Let\'s knock out some of the non-beelievers and restore the glee that sustains Beesmas so magically." }
        },
        Ongoing = {
            Say = { "Zombies live, er, well, UNlive within the Retro Swarm Challenge.", "You can access it through the purple brick portal set up by some naughty hacker near the Stump Field.", "Zombies don\'t know the joy of Beesmas. They don\'t even know love or friendship.", "They don\'t want companionship or anything jolly. All they want is brains. Gross!" }
        },
        Finish = {
            Say = { "That\'s the spirit! Scrooges begone!", "With those pests at bay, Beesmas can truly get underway!", "Say, have you been keeping up with the Gift Boxes around the map?", "Festive Bee and I put them there just for you!", "But then we also placed a spell on them, a cursed seal of sorts.", "The only way to break the seal is to continue decorating the mountain with the many NPC friends who live here!", "Just between you and me, there\'s some good stuff in those Gift Boxes...", "Keep completing those decoration quests so you can open them! Your bees deserve it, ho ho ho!" }
        }
    };

    if v14.Quest then
        u6 = u6 + 1;
        v14.Quest.Name = "BeeBear24B_" .. u6;
        v14.Quest.Expiration = Value;
        v14.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v14);
    local v15 = {
        Quest = {
            DisplayName = "O Thorny Night",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 2500000
                }, {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 2500000
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Rose Field Boost BuffStacks",
                    Amount = 1,
                    Description = "Boost the Rose Field 1 Time."
                }, {
                    Type = "Pop Bubbles",
                    Amount = 250
                }, {
                    Type = "Collect Tokens",
                    Tag = "Battle",
                    Amount = 250
                }, {
                    Type = "Collect Items",
                    Item = "MoonCharm",
                    Amount = 10
                }, {
                    Type = "Collect Items",
                    Item = "Stinger",
                    Amount = 10
                }, {
                    Type = "Collect Items",
                    Item = "GingerbreadBear",
                    Amount = 1
                }, {
                    Type = "Collect Items",
                    Item = "Glitter",
                    Amount = 1
                }, {
                    Type = "Use Items",
                    Item = "FieldDice",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 100,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 2,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "I can fly around the world in under 48 seconds...", "I can remember the name of nearly every boy, girl, bear, bee, and everyone else...", "I can lift a sack of gifts that weighs over 70,000 tons, telepathically!", "But even I have a weakness, an Achilles heel of sorts...", "My paws are so delicate! One prick from a rose and I may just faint.", "Ho ho, yes, that\'s why I don\'t mess around in the fields myself. There are so many pokey things out there.", "I stick to doing what I do best while you beekeepers work the fields, all day and all night.", "So wear your calluses with pride knowing that it was YOU who let BEE BEAR bring magic to the world!", "With each new callus, your next [Present] draws nearer!" }
        },
        Ongoing = {
            Say = { "Beesmas is all about boosting! But just what IS boosting?", "It\'s magic. But it\'s also math!", "Combine Field Boosts, consumables like extracts, and other power-ups like the Sticker Stack for crazy multipliers!", "Each multiplier gives more value to the others. You can make hours worth of honey in mere minutes! Miraculous!" }
        },
        Finish = {
            Say = { "🎵 O Honey Night 🎵", "🎵 The Fireflies are shiiining 🎵", "🎵 It is the night, of your next [Present]\'s birthhh 🎵", "Ho ho ho! That\'s right, your next [Present] is ready for delivery!", "We\'ve made 4 [Presents] so far, with no signs of slowing down!", "Before you know it, every last bear and bee on this mountain will be materially satisfied.", "And, more importantly, the Beesmas Tree will be completely decked out in [Ornaments]!", "What a sight that would be, a fully decked out tree. It could bring a Bee Bear to tears!", "And just imagine the buffs such a tree would bring. The power! Unimaginable honeymaking power!", "Let us continue to cultivate this Beesmas cheer.", "Through our celebration, we\'ll grow the Beesmas Tree into a jolly little violation of the Geneva convention!" }
        }
    };

    if v15.Quest then
        u6 = u6 + 1;
        v15.Quest.Name = "BeeBear24B_" .. u6;
        v15.Quest.Expiration = Value;
        v15.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v15);
    local v16 = {
        Quest = {
            DisplayName = "Hark! The Honey Tokens Sing",
            Tasks = { {
                    Type = "Collect Goo",
                    Amount = 1000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pine Tree Forest",
                    Amount = 7000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 500
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sparkles",
                    Amount = 100,
                    DisplayAsFrom = true
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowbear",
                    Amount = 50,
                    DisplayAsFrom = "Snowbears"
                }, {
                    Type = "Collect Items",
                    Item = "Blueberry",
                    Amount = 100
                }, {
                    Type = "Collect Items",
                    Item = "Honeysuckle",
                    Amount = 3
                }, {
                    Type = "Collect Items",
                    Item = "Oil",
                    Amount = 3
                }, {
                    Type = "Share Jelly Beans",
                    Amount = 10
                }, {
                    Type = "Use Toy",
                    Toy = "Honey Wreath",
                    Amount = 2,
                    DescriptionOverride = "Admire Black Bear\'s Honey Wreath 2 times."
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 25000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "LoadedDice",
                    Amount = 2,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 2,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Farming out in the snow...", "Blissfully ignoring the looming end of winter break...", "Just completely zonked out with your bees, eyes locked to those tokens...", "Merry, mindless, magical moments. That\'s the joy of Beesmas!", "We\'ve no time for school. It\'s Beesmas, fool!", "Get back to work? Buzz off, you jerk! It\'s Beesmas.", "Play ANOTHER game? What are you, lame? It\'s Beesmas.", "You sayin\' it\'s time to sleep? I don\'t want to hear another peep it\'s Beesmas.", "Let\'s go celebrate Beesmas and collect honey tokens to prove the haters wrong." }
        },
        Ongoing = {
            Say = { "Sharing is giving, and giving is magic. And magic is Beesmas. That\'s why we share!", "If you can\'t find anyone to take your [Jelly Beans], just hop over to the Hive Hub.", "There\'s so many people in one field there that it\'s impossible for them NOT to accept your sharing." }
        },
        Finish = {
            Say = { "Marvelous! Splendiforous! Truly, truly, nice!", "By the power of the Honeydays, we\'ve overcome all vice!", "Farming pollen, making honey, that\'s what it\'s all about...", "Whatever\'s happening in real life - it can wait, no doubt." }
        }
    };

    if v16.Quest then
        u6 = u6 + 1;
        v16.Quest.Name = "BeeBear24B_" .. u6;
        v16.Quest.Expiration = Value;
        v16.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v16);
    local v17 = {
        Quest = {
            DisplayName = "Festive Planter Prep",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 25000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 5000000
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 10800
                }, {
                    Type = "Collect Tokens",
                    Tag = "Event Bee Ability",
                    Amount = 300
                }, {
                    Type = "Collect Tokens",
                    Tag = "Mark",
                    Amount = 300
                }, {
                    Type = "Collect Tokens",
                    Tag = "Festive Gift",
                    Amount = 100,
                    DisplayAsFrom = "Festive Gifts"
                }, {
                    Type = "Collect Items",
                    Item = "Snowflake",
                    Amount = 200
                }, {
                    Type = "Collect Items",
                    Item = "Bitterberry",
                    Amount = 50
                }, {
                    Type = "Collect Items",
                    Item = "GingerbreadBear",
                    Amount = 5
                }, {
                    Type = "Collect Items",
                    Item = "HardWax",
                    Amount = 5
                }, {
                    Type = "Collect Tokens",
                    Tag = "Stocking",
                    Amount = 6,
                    DisplayAsFrom = "Brown Bear\'s Stockings"
                }, {
                    Type = "Defeat Snowbear",
                    Amount = 5
                }, {
                    Type = "Give Presents",
                    Amount = 4
                }, {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "FestivePlanter",
                    Amount = 1,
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
            Say = { "Puppy Bee! Festive Bee! Look at the time!", "The beekeeper is already on our 10th quest! Ho ho ho ho! Miraculous!", "You are quickly proving yourself to be one of Bee Bear\'s most valuable little helpers.", "And so, if you complete this quest, I\'ve got something extra special in store for you, in addition to your next [Present].", "A [Festive Planter]! The most magical single-use Planter of all!", "They\'re jam packed with jolly junk and festive funk! Surely worth the wait.", "And they require a LOT of magical effort to make. Poor Festive Bee is wearing herself out!", "But she told me, seeing you and your bees out on the fields spreading cheer makes it all worth it.", "Can you make it worth it for her? Can you?", "Can you ACTUALLY spread such copious amounts of cheer?", "Because if you can, we\'ll make it worth it for you!" }
        },
        Ongoing = {
            Say = { "Festive Bees are teamwork bees! Back in my workshop I have dozens of them constantly working together.", "All consensual volunteers, of course!", "For this quest, the more Festive Bees, the merrier.", "Try to find servers with as many of them as possible for faster Festive Gift Token collection." }
        },
        Finish = {
            Say = { "🎵 Oh Festive Bee, o Festive Bee 🎵", "🎵 Making gifts is your duty🎵", "🎵 Oh Festive Bee, oh Festive Bee 🎵", "🎵 So hurry up you cutie! 🎵", "Ho ho ho! How wonderful!", "A genuine display of yuletide yearning!", "You\'ve invigorated me and Festive Bee, alike.", "And we are compelled to give you this: the [Festive Planter]!", "And a fifth [Present], of course!", "Yes, Beesmas is coming along so nicely. You\'ve made such timely progress!", "You\'re working so fast, that Bee Bear\'s run out of quests for you!", "But don\'t worry, little one. There are many more quests to go, more presents to wrap...", "And much more special gifts for you to earn. Including a Cub Buddy!" }
        }
    };

    if v17.Quest then
        u6 = u6 + 1;
        v17.Quest.Name = "BeeBear24B_" .. u6;
        v17.Quest.Expiration = Value;
        v17.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v17);
    local v18 = {
        Quest = {
            DisplayName = "Boostin\' For A Buddy",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 25000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 25000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 10000000
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Bamboo Field Boost BuffStacks",
                    Amount = 3,
                    Description = "Boost the Bamboo Field 3 times."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Blue Flower Field Boost BuffStacks",
                    Amount = 3,
                    Description = "Boost the Blue Flower Field 3 times."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Mondo Chick Blessing BuffStacks",
                    Amount = 25,
                    Description = "Collect 25 Stacks of Mondo Chick Blessing."
                },
                {
                    Type = "Collect Items",
                    Item = "BlueExtract",
                    Amount = 10
                },
                {
                    Type = "Collect Items",
                    Item = "SmoothDice",
                    Amount = 5
                },
                {
                    Type = "Use Items",
                    Item = "SmoothDice",
                    Amount = 5
                },
                {
                    Type = "Use Toy",
                    Toy = "Samovar",
                    Amount = 2,
                    DescriptionOverride = "Use Dapper Bear\'s Samovar 2 times."
                },
                {
                    Type = "Use Items",
                    Item = "CloudVial",
                    Amount = 1
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 75000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlueExtract",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 50,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "The Honeydays, enjoyed alone - are they really enjoyed at all?", "The magic of Beesmas only comes to life when we share special moments with family and friends!", "And, sure, you\'ve got your bees. You\'ve got some pals. You\'re doing alright.", "But to make Beesmas truly special, you\'ll need a Cub Buddy to enjoy it with!", "A Cub Buddy is a special little bear who follows you around, collecting tokens and granting gifts.", "They\'re little robots animated by pure Beesmas spirit! They\'re basically pure joy incarnate.", "Well, except for Gloomy Cub. Who is somewhat miserable to be around if I\'m honest.", "If you complete 5 more quests, I\'ll give you a Cub Buddy of your very own.", "Or, if you already have one, I\'ll give you a voucher that\'ll let you grant a Cub Buddy to someone else! More giving!" }
        },
        Ongoing = {
            Say = { "It\'s easy to boost fields, ho ho oh yes.", "Just use the Field Booster in the Blue HQ. Or [Field Dice]. Or [Glitter]!", "You should ALWAYS be boosting your fields. Or else you\'re just wasting time!" }
        },
        Finish = {
            Say = { "Ho ho! Marvelous work!", "Black Cub says you\'re clearly a talented keeper and to keep up the good work!", "Gloomy Cub says this quest was nothing compared to the ones coming up so you may as well give up now.", "I say we ignore Gloomy Cub\'s whining and keep spreading Honeyday happiness!", "Just 4 more quests until the Cub Buddy (or Voucher) is yours." }
        }
    };

    if v18.Quest then
        u6 = u6 + 1;
        v18.Quest.Name = "BeeBear24B_" .. u6;
        v18.Quest.Expiration = Value;
        v18.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v18);
    local v19 = {
        Quest = {
            DisplayName = "The Sweetest Season",
            Tasks = {
                {
                    Type = "Make Honey",
                    Farmed = true,
                    Amount = 100000000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Strawberry Field",
                    Amount = 1000000
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Conversion Links",
                    Amount = 1000,
                    Description = "Complete 1,000 Honey Conversion Links"
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 28800
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Giant Ant",
                    Amount = 10
                },
                {
                    Type = "Collect Items",
                    Item = "Gumdrops",
                    Amount = 100
                },
                {
                    Type = "Collect Items",
                    Item = "Snowflake",
                    Amount = 100
                },
                {
                    Type = "Collect Items",
                    Item = "JellyBeans",
                    Amount = 10
                },
                {
                    Type = "Use Items",
                    Item = "Treat",
                    Amount = 5000
                },
                {
                    Type = "Use Items",
                    Item = "Strawberry",
                    Amount = 200
                },
                {
                    Type = "Use Toy",
                    Toy = "Beesmas Feast",
                    Amount = 1,
                    DescriptionOverride = "Dig in to Polar Bear\'s Beesmas Feast."
                },
                {
                    Type = "Use Toy",
                    Toy = "Gingerbread House",
                    Amount = 3,
                    DescriptionOverride = "Check Mother Bear\'s Gingerbread House 3 times."
                },
                {
                    Type = "Use Items",
                    Item = "CloudVial",
                    Amount = 2
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 150000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 3,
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
            Say = { "Beesmas is the sweetest season of the year!", "What better place to spend it than at this very mountain, overflowing with honey and other sugary stuff.", "[Gumdrops], Nectar, [Treats], and more! So many sweet goodies the mountain has in store.", "And all those sweet things help you collect MORE pollen and make MORE honey!", "So go on then, treat yourself! It\'s Beesmas after all.", "Just make sure you\'re doing your cardio to keep that Honeyday bloat at bay." }
        },
        Ongoing = {
            Say = { "How do I stay so slim and svelte despite my sweettooth, you ask?", "Well, that\'s a Bee Bear\'s secret ~", "...", "(Here\'s a hint: a whole lot of magic and a lil bit of beezempic)" }
        },
        Finish = {
            Say = { "🎵 Have yourself a tasty little Beesmas 🎵", "🎵 Feast on sweet deliiiights 🎵", "🎵 Eat until your belly blocks your toes from siiiiiight 🎵", "Ho ho hoo! That was yummy. Now your bees have fully satiated tummies!", "And with that, we\'ve also wrapped up another [Present] for you to deliver!", "Complete 3 more quests and we\'ll wrap up your new Cub Buddy as well." }
        }
    };

    if v19.Quest then
        u6 = u6 + 1;
        v19.Quest.Name = "BeeBear24B_" .. u6;
        v19.Quest.Expiration = Value;
        v19.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v19);
    local v20 = {
        Quest = {
            DisplayName = "Retro Ho Ho",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 50000000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Pumpkin Patch",
                    Amount = 2500000
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 100000,
                    Description = "Deal 100,000 Damage with the Firebrand.",
                    Tag = { "DamageDealtBySource", "ClassicFirebrand" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 25,
                    Description = "Complete 25 Rounds of the Retro Swarm Challenge.",
                    Tag = { "ClassicEvent", "RoundsCompleted" }
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Brick",
                    Amount = 1000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Leaves",
                    Amount = 50,
                    DisplayAsFrom = true
                },
                {
                    Type = "Collect Items",
                    Item = "Whirligig",
                    Amount = 10
                },
                {
                    Type = "Collect Items",
                    Item = "Micro-Converter",
                    Amount = 10
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Bloxiade BuffStacks",
                    Amount = 2,
                    Description = "Drink Bloxiade in the Retro Swarm Challenge 2 times."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Bloxy Cola BuffStacks",
                    Amount = 2,
                    Description = "Drink Bloxy Cola in the Retro Swarm Challenge 2 times."
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Stocking",
                    Amount = 8,
                    DisplayAsFrom = "Brown Bear\'s Stockings"
                },
                {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 5
                },
                {
                    Type = "Use Items",
                    Item = "CloudVial",
                    Amount = 3
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 200000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RedExtract",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "AtomicTreat",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RedBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Cub Buddies are precious and delicate creatures, oh yes.", "They require constant defending, so their owners must be tough!", "And there\'s no better way to build up backbone than to test yourself in the Retro Swarm Challenge.", "Put you and your bees to the test. Complete as many waves as you can!", "I\'ll be watching from high in the sky, judging your combat prowess", "Just as the Bubble Bee Man watches your every move, judging your moral character." }
        },
        Ongoing = {
            Say = { "Purchasing the junk food in the Retro Swarm Challenge is key towards advancing to later rounds.", "The magical rush from all the sugar and additives grants temporary superhuman strength!" }
        },
        Finish = {
            Say = { "You sliced and diced and collected [Bricks] so nice!", "Theres no doubt you\'re tough enough to defend a Cub Buddy.", "Festive Bee has been hard at work crafting one just for you...", "Complete just 2 more quests and we\'ll hand it over!" }
        }
    };

    if v20.Quest then
        u6 = u6 + 1;
        v20.Quest.Name = "BeeBear24B_" .. u6;
        v20.Quest.Expiration = Value;
        v20.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v20);
    local v21 = {
        Quest = {
            DisplayName = "Make Haste On The Honeydays",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Amount = 100000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Sunflower Field",
                    Amount = 50000000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Windy Bee",
                    Amount = 200,
                    DisplayAsFrom = "Wild Windy Bee"
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Haste BuffStacks",
                    Amount = 1000,
                    Description = "Collect 1,000 Stacks of Haste."
                },
                {
                    Type = "Collect Items",
                    Item = "SunflowerSeed",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 100
                },
                {
                    Type = "Collect Items",
                    Item = "Oil",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 5
                },
                {
                    Type = "Collect Items",
                    Item = "SunflowerSeed",
                    Amount = 500
                },
                {
                    Type = "Collect Items",
                    Item = "Oil",
                    Amount = 25
                },
                {
                    Type = "Collect Items",
                    Item = "SwirledWax",
                    Amount = 1
                },
                {
                    Type = "Collect Items",
                    Item = "Snowflake",
                    Amount = 500
                },
                {
                    Type = "Use Items",
                    Item = "Oil",
                    Amount = 10
                },
                {
                    Type = "Use Toy",
                    Toy = "Royal Jelly Dispenser",
                    Amount = 1,
                    DescriptionOverride = "Use the Royal Jelly Dispenser 1 time."
                },
                {
                    Type = "Use Toy",
                    Toy = "Beesmas Feast",
                    Amount = 3,
                    DescriptionOverride = "Dig in to Polar Bear\'s Beesmas Feast 3 times."
                },
                {
                    Type = "Have Items",
                    Amount = 5,
                    Item = "Xmas2024GiftBox",
                    DescriptionOverride = "Open " .. 5 .. " Gift Boxes around the map."
                },
                {
                    Type = "Use Items",
                    Item = "CloudVial",
                    Amount = 4
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 300000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Honeysuckle",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "TropicalDrink",
                    Amount = 3,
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
            Say = { "The end of Beesmas looms near, yet we\'ve still gotta spread that cheer!", "Let\'s do everything in our power to speed things up.", "If you want that Cub Buddy, you\'ll need to hustle, hustle, hustle!", "Collect some Haste tokens and lather up your bees with [Oil] to really get things moving.", "Hurry up now! We haven\'t got all year... Unless Onett keeps extending. Fingers crossed!" }
        },
        Ongoing = {
            Say = { "You can only have one Cub Buddy. Any more would result in a fatal overdose of love.", "If you already have a Cub Buddy, I\'ll give you a [Cub Buddy Voucher] instead.", "That is, once you complete this quest, and the next one.", "[Cub Buddy Vouchers] can be traded to others to grant them the joy of a Cub Buddy! They\'re quite valuable, ho ho." }
        },
        Finish = {
            Say = { "🎵 O Windy Bee, oh Windy Bee... 🎵", "🎵 You are a proper menace 🎵", "🎵 O Windy Bee, o Windy Bee 🎵", "🎵 You blow away our progress 🎵", "🎵 Though we may try to run away 🎵", "🎵 You terrorize us anyway 🎵", "🎵 O Windy Bee, ooh Windy Beeee 🎵", "🎵 You are a proper menace 🎵", "Ho ho! That\'s right, you naughty naughty cloud monster.", "Keep those [Cloud Vials] coming cause we\'ll be needing many more!", "Anyways, your timely completion of this quest has resulted in another wrapped [Present]!", "If you complete just 1 more quest, there\'s also a special little bear in store for you." }
        }
    };

    if v21.Quest then
        u6 = u6 + 1;
        v21.Quest.Name = "BeeBear24B_" .. u6;
        v21.Quest.Expiration = Value;
        v21.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v21);
    local v24 = {
        Quest = {
            DisplayName = "Crafting A Cub Buddy",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Tag = "Bee Gather",
                    Amount = 100000000,
                    Desc = "Collect 100,000,000 Pollen from Bee Gathering."
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Pine Tree Forest",
                    Amount = 100000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Pepper Patch",
                    Amount = 100000000
                },
                {
                    Type = "Collect Goo",
                    Color = "White",
                    Amount = 10000000
                },
                {
                    Type = "Collect Items",
                    Item = "GingerbreadBear",
                    Amount = 25
                },
                {
                    Type = "Collect Items",
                    Item = "Glue",
                    Amount = 10
                },
                {
                    Type = "Collect Items",
                    Item = "HardWax",
                    Amount = 10
                },
                {
                    Type = "Craft Ingredients",
                    Amount = 100
                },
                {
                    Type = "Discard Beequips",
                    Amount = 10
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 10,
                    Description = "Donate 10 Stickers to the Public Sticker Board.",
                    Tag = { "Stickers", "PublicBoardDonos", "All" }
                },
                {
                    Type = "Catch Falling Beesmas Lights",
                    Amount = 25
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Green Check Mark", "Green Plus Sign", "Red X", "Yellow Right Arrow", "Yellow Left Arrow", "Simple Sun" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Bee Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Blue Triangle Critter", "Purple Pointed Critter", "Orange Leg Critter", "Round Green Critter", "Flying Magenta Critter" }
                    }
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Tunnel Bear",
                    Amount = 1
                },
                {
                    Type = "Use Toy",
                    Toy = "Honey Wreath",
                    Amount = 4,
                    DescriptionOverride = "Admire Black Bear\'s Honey Wreath 4 times."
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 9
                },
                {
                    Type = "Use Items",
                    Item = "CloudVial",
                    Amount = 5
                }
            },

            Rewards = function(p22) -- Line: 1162, Name: Rewards
                local v23 = { {
                        Category = "Honey",
                        Amount = 600000000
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
            Say = { "While you\'ve been questing, we\'ve been hard at work putting together your Cub Buddy!", "Festive Bee\'s been sewing, gluing, and stuffing non-stop.", "Puppy Bee\'s been providing the moral support.", "And I\'ve been performing secret chants and mantras, conjuring up enough Beesmas spirit to make a full-blown soul!", "We\'re nearly finished, but we still need YOUR help.", "Through the hard work and sacrifice of you and your bees, we can finally finish your Cub Buddy! Or [Cub Buddy Voucher], if you already have one.", "Go fetch some gear and spread that cheer and before you know it, we\'ll be done!" }
        },
        Ongoing = {
            Say = { "A Cub Buddy follows you around sort of like a bee!", "But unlike bees, Cub Buddies don\'t collect any pollen. They only collect tokens. And they\'re not even that good at that.", "But they\'re sooOooOOoo cute!", "Say, here\'s a hint:", "Since you\'ll be opening [Cloud Vials] for all of these quests, you may as well do it in the Clover Field.", "They have a 1/250 chance of giving a [Grey Raining Cloud Sticker] when opened there. And that might come in handy later..." }
        },
        Finish = {
            Say = { "Quickly, give me those Stickers.", "I\'ll just place them right here...", "...", "Oh!", "What\'s this? Can it be?", "Oooh ho hoo! Yes, that did it! Beesmas is saved! And your Cub Buddy is complete!", "Now you\'ll have a little helper of your own!", "Cub Buddy will follow you faithfully wherever you go, snatching up tokens and granting occasionally valuable gifts!", "You\'ve earned it by spreading so much joy!", "Every bee, bear and keeper on this mountain is feeling the festive spirit thanks to you. EVERY SINGLE ONE...", "...", "Well, except one...", "That\'s right. The Gloomy Cub Buddy. It\'s still sad, without a drop of joy in its heart.", "Cheering that debbie downer up will be a WHOLE lot more work...", "If you\'re up for it, well, just talk to me again. And we\'ll try our best..." }
        }
    };

    if v24.Quest then
        u6 = u6 + 1;
        v24.Quest.Name = "BeeBear24B_" .. u6;
        v24.Quest.Expiration = Value;
        v24.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v24);
    local v25 = {
        Quest = {
            DisplayName = "Cheering Up Gloomy Cub (1/5): Tools?",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Tag = "Vacuum",
                    Amount = 25000000,
                    Desc = "Collect 25,000,000 Pollen with the Vacuum."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Honey Dipper",
                    Amount = 25000000,
                    Desc = "Collect 25,000,000 Pollen with the Honey Dipper."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Scythe",
                    Amount = 25000000,
                    Desc = "Collect 25,000,000 Pollen with the Scythe."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Bubble Wand",
                    Amount = 25000000,
                    Desc = "Collect 25,000,000 Pollen with the Bubble Wand."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Golden Rake",
                    Amount = 25000000,
                    Desc = "Collect 25,000,000 Pollen with the Golden Rake."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Sticker-Seeker",
                    Amount = 25000000,
                    Desc = "Collect 25,000,000 Pollen with the Sticker-Seeker."
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 1000
                },
                {
                    Type = "Defeat Monsters",
                    Amount = 25,
                    MonsterType = "Vicious Bee",
                    MonsterTypes = { "Vicious Bee", "Gifted Vicious Bee" }
                },
                {
                    Type = "Give Presents",
                    Amount = 8
                },
                {
                    Type = "Use Items",
                    Item = "CloudVial",
                    Amount = 6
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1000000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Honeysuckle",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StickerPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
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
            Say = { "Gloomy Cub Buddy, what is your problem?", "Your bad attitude drains the joy away from everyone around you.", "My jolliness wanes at the mere sight of your dreary little cloud!", "We live in a world of flowers and honey. Happiness and love! The joy of bees!", "And yet you slouch there, crying. Ugh. It\'s sort of pathetic.", "Say, beekeeper. If anyone can cheer up Gloomy Cub, it\'s you and your bees.", "If you complete 5 more really hard quests, I think Gloomy might just smile for the first time ever!", "And if that happens, you can take it with you. Clearly Gloomy Cub Buddy is NOT happy here with me.", "Now, what could POSSIBLY cheer it up? Maybe there\'s some tool, some collector, that it likes.", "Let\'s give everything a try..." }
        },
        Ongoing = {
            Say = { "Ho ho! That\'s a lot of pollen to collect with the Vacuum.", "And there isn\'t really much you can do to speed it up. Using [Glues] and Field Boosts, I guess.", "I bet Gloomy Cub will cheer right up after watching you spend hours trying to collect pollen with terrible tools." }
        },
        Finish = {
            Say = { "🎵 Here comes Gloomy Cub, here comes Gloomy Cub 🎵", "🎵 Right down Gloomy Cub lane 🎵", "🎵 From the sight of all those tears 🎵", "🎵 You\'d think it was in pain! 🎵", "Ho ho, but it\'s not! It\'s never known any hardships whatsoever.", "Apparently all those random tools did nothing to cheer Gloomy Cub up. Rats!", "Well, let\'s keep trying. I believe with all my might we can cheer it up somehow.", "Complete 4 more quests and Gloomy Cub is yours." }
        }
    };

    if v25.Quest then
        u6 = u6 + 1;
        v25.Quest.Name = "BeeBear24B_" .. u6;
        v25.Quest.Expiration = Value;
        v25.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v25);
    local v26 = {
        Quest = {
            DisplayName = "Cheering Up Gloomy Cub (2/5): Puffshrooms?",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 1000000000
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "DamageToPuffshrooms",
                    Amount = 500000000,
                    Description = "Deal 500,000,000 Damage to Puffshrooms."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Puffshroom Blessing BuffStacks",
                    Amount = 250,
                    Description = "Collect 250 Stacks of Puffshroom Blessing."
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Dandelion Field",
                    Amount = 1
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Clover Field",
                    Amount = 1
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Pineapple Patch",
                    Amount = 1
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Pumpkin Patch",
                    Amount = 1
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Rose Field",
                    Amount = 1
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Mountain Top Field",
                    Amount = 1
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Epic",
                    Amount = 1
                },
                {
                    Type = "Defeat Puffshrooms",
                    Level = 14,
                    Amount = 1
                },
                {
                    Type = "Use Toy",
                    Toy = "Samovar",
                    Amount = 2,
                    DescriptionOverride = "Use Dapper Bear\'s Samovar 2 times."
                },
                {
                    Type = "Use Items",
                    Item = "CloudVial",
                    Amount = 7
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5000000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 50,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "TropicalDrink",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "WhiteBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Sticker",
                    Type = "Festive Pufferfish",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "You know what brought me joy as a wee cub? Chasing Puffshrooms!!", "Those splendid spores with loads of loot are an endless source of fun.", "Oh yes. I remember when Puffshrooms first arrived on this mountain.", "Every one of my quests that year involved them. And every beekeeper was SO, so happy about that.", "The only tears I saw back then were tears of joy, as people shouted out for more and more Puffshroom quests!", "So let\'s give them a shot!", "If Gloomy Cub doesn\'t like Puffshrooms, then perhaps all hope is lost." }
        },
        Ongoing = {
            Say = { "Beesmas is about spreading cheer and joy, like an infectious festive mold.", "Yes, just as the Puffshrooms spread from field to field, our joy spreads from bee to bee and bear to bear." }
        },
        Finish = {
            Say = { "Gloomy Cub, did you see all those Puffshrooms popping?", "Wasn\'t that a sight to behold? Why are you still crying??", "Oooh... I just can\'t take it...", "I\'m... *sniff*... I\'m about to cry too!", "But.. but I can\'t cry! I\'m the jolly spirit of Beesmas incarnate!", "*sniff sniff*", "Keep it together, Bee Bear. Don\'t let sadness win.", "Please, complete 3 more quests so you can take Gloomy Cub far away from me." }
        }
    };

    if v26.Quest then
        u6 = u6 + 1;
        v26.Quest.Name = "BeeBear24B_" .. u6;
        v26.Quest.Expiration = Value;
        v26.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v26);
    local v27 = {
        Quest = {
            DisplayName = "Cheering Up Gloomy Cub (3/5): Shiny Stuff?",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 2500000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 2000000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Sunflower Field",
                    Amount = 1500000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 1000000000
                },
                {
                    Type = "Collect Items",
                    Item = "Glitter",
                    Amount = 25
                },
                {
                    Type = "Collect Items",
                    Item = "StarJelly",
                    Amount = 10
                },
                {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 250
                },
                {
                    Type = "Use Items",
                    Item = "Glitter",
                    Amount = 5
                },
                {
                    Type = "Use Items",
                    Item = "StarJelly",
                    Amount = 1
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Inspire BuffStacks",
                    Amount = 500,
                    Description = "Collect 500 Stacks of Inspire."
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Honey Gift",
                    Amount = 50
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Buzz Bomb",
                    Amount = 2500
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Sparkles",
                    Amount = 1000,
                    DisplayAsFrom = true
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "MeteorsCaughtRank4",
                    Amount = 5,
                    Description = "Catch 5 Tiny Mythic Meteors."
                },
                {
                    Type = "Use Toy",
                    Toy = "Moon Amulet Generator",
                    Amount = 5
                },
                {
                    Type = "Use Toy",
                    Toy = "Onett\'s Lid Art",
                    Amount = 2,
                    DescriptionOverride = "Gander at Onett\'s Lid Art 2 times."
                },
                {
                    Type = "Use Items",
                    Item = "CloudVial",
                    Amount = 8
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 25000000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 75,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 15,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "LoadedDice",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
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
            Say = { "All that glitters is gold... when you wish upon a star. Or something like that.", "Ho ho ho hoo, nothing brings more joy than seeing something sparkle!", "In fact, it\'s the glistening of [Snowflakes] that makes the wintertime the happiest by default!", "A kiss on the paw may be quite continental. But [GLITTER] is a bear\'s best friend.", "So let\'s try brightening Gloomy Cub\'s day with stuff that twinkle and shines!", "Please, Gloomy Cub, just try to enjoy this. You are single handedly buzz-killing Beesmas right now." }
        },
        Ongoing = {
            Say = { "Sparkles are the dark, shimmering flower patches that appear when a weird face spits a bubble at it.", "Such jolly faces occasionally appear on Pumpkins, Pineapples, Sunflowers, and the Bubble Wand on the Blue HQ.", "Fireflies also leave Sparkles on flowers when you chase them.", "Kind of gross. But also kind of pretty! Ho ho ho hooo" }
        },
        Finish = {
            Say = { "🎵 A kiss on the paw may be quite continental 🎵", "🎵 But [Glitter] is a bear\'s best friend ~ 🎵", "🎵 A kiss may be grand, but it\'s not implemental...  🎵", "🎵 Towards your field boost stack 🎵", "🎵 Which really is a pollen hack! 🎵", "🎵 Love goes cold as friends grow old 🎵", "🎵 And we all lose our charms in the end... 🎵", "🎵 But shining and twinkling\'s eternally pleasing  🎵", "🎵 [GLITTER] is a bear\'s best friend! 🎵", "Ho ho ho. Spirit Bear\'s favorite song.", "But who could have guessed. Gloomy Cub is not impressed!", "Probably couldn\'t even see the sparkling with those tears in its eyes.", "Bah humbug. Well, we\'ve only got 2 more quests to go.", "If those don\'t cheer you up, then you\'ll just have to be sad forever...", "And that stupid cloud will never go away... permanently blocking Puppy Bee\'s view..." }
        }
    };

    if v27.Quest then
        u6 = u6 + 1;
        v27.Quest.Name = "BeeBear24B_" .. u6;
        v27.Quest.Expiration = Value;
        v27.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v27);
    local v28 = {
        Quest = {
            DisplayName = "Cheering Up Gloomy Cub (4/5): Material Things?",
            Tasks = {
                {
                    Type = "Collect Goo",
                    Amount = 10000000000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Clover Field",
                    Amount = 1000000000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Cactus Field",
                    Amount = 1000000000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Hub Field",
                    Amount = 500000000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Festive Gift",
                    Amount = 250,
                    DisplayAsFrom = "Festive Gifts"
                },
                {
                    Type = "Share Jelly Beans",
                    Amount = 100
                },
                {
                    Type = "Collect Items",
                    Item = "Ticket",
                    Amount = 250
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Eggs",
                        Type = "Strawberry",
                        Amount = 500
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Eggs",
                        Type = "Blueberry",
                        Amount = 500
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Eggs",
                        Type = "Pineapple",
                        Amount = 500
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Eggs",
                        Type = "SunflowerSeed",
                        Amount = 500
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Eggs",
                        Type = "Honeysuckle",
                        Amount = 50
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Eggs",
                        Type = "Neonberry",
                        Amount = 50
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Eggs",
                        Type = "AntPass",
                        Amount = 5
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Eggs",
                        Type = "RoboPass",
                        Amount = 5
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Eggs",
                        Type = "SatisfyingVial",
                        Amount = 1
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Eggs",
                        Type = "ComfortingVial",
                        Amount = 1
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Eggs",
                        Type = "RefreshingVial",
                        Amount = 1
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Eggs",
                        Type = "InvigoratingVial",
                        Amount = 1
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Eggs",
                        Type = "MotivatingVial",
                        Amount = 1
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Eggs",
                        Type = "Basic",
                        Amount = 100
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Eggs",
                        Type = "Silver",
                        Amount = 1
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Eggs",
                        Type = "Gold",
                        Amount = 1
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Eggs",
                        Type = "Diamond",
                        Amount = 1
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Rubber Duck", "Yellow Coffee Mug", "Yellow Umbrella" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Yellow Hi", "Blowing Leaf", "Wishbone" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Diamond Cluster", "Black Star", "Cyan Star", "Shining Star", "Orange Swirled Marble", "Blue And Green Marble", "Yellow Swirled Marble" }
                    }
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Stocking",
                    Amount = 10,
                    DisplayAsFrom = "Brown Bear\'s Stockings"
                },
                {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 8
                },
                {
                    Type = "Use Items",
                    Item = "CloudVial",
                    Amount = 9
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 100,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GiftedGold",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "FestiveBean",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "NectarShowerVial",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Box-O-Frogs",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlackBalloon",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 15
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "If experiences and spectacles don\'t bring Gloomy Cub joy, then there\'s only one explaination...", "Gloomy Cub is incredibly materialistic, and can only find satisfaction through possessions.", "Sort of sad. Arguably nihilistic. But hey, it works for late-stage capitalism!", "Heck, I spread so much cheer each year by giving out cheap plastic junk to girls and boys worldwide.", "So why don\'t we try collecting a bunch of random junk to give to Gloomy Cub!", "There\'s got to be something out there that will cheer this cub up." }
        },
        Ongoing = {
            Say = { "Bet you had a lot of that stuff already sitting in your Egg Menu, didn\'t you?", "Lucky for you! This quest is basically free!", "May as well give all that extra stuff to Gloomy Cub. Tis the season for giving, you know that!" }
        },
        Finish = {
            Say = { "Here Gloomy Cub, take all this random stuff the nice beekeeper just brought you.", "...", "Fun, yes? You like those things, right?", "...", "Of course you don\'t. Oh bother. Well at least Gloomy Cub\'s not as materialistic as we thought.", "But that means we\'ve got just one more quest to go to make this miserable being happy.", "If it doesn\'t work, then I\'m afraid Gloomy Cub will never, ever know the joy of Beesmas..." }
        }
    };

    if v28.Quest then
        u6 = u6 + 1;
        v28.Quest.Name = "BeeBear24B_" .. u6;
        v28.Quest.Expiration = Value;
        v28.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v28);
    local v29 = {
        Quest = {
            DisplayName = "Cheering Up Gloomy Cub (5/5): Anything???",
            Tasks = {
                {
                    Type = "Make Honey",
                    Farmed = true,
                    Amount = 100000000000
                },
                {
                    Type = "Use Items",
                    Item = "FieldDice",
                    Amount = 100
                },
                {
                    Type = "Use Items",
                    Item = "Whirligig",
                    Amount = 25
                },
                {
                    Type = "Use Items",
                    Item = "CausticWax",
                    Amount = 5
                },
                {
                    Type = "Collect Items",
                    Item = "Treat",
                    Source = "Fetch Combo",
                    VisibleSource = "Puppy Bee\'s Fetch",
                    Amount = 500
                },
                {
                    Type = "Collect Items",
                    Item = "Cog",
                    Amount = 250
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Slime",
                    Amount = 1000,
                    DisplayAsFrom = "Slimes"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Stick Bug",
                    Amount = 250,
                    DisplayAsFrom = "Stick Bug"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 250,
                    DisplayAsFrom = "Sprouts"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Bean Bug",
                    Amount = 10,
                    DisplayAsFrom = "Bean Bugs"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Sticker Sprout",
                    Amount = 5,
                    DisplayAsFrom = "Sticker Sprouts"
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 100000,
                    Description = "Deal 100,000 Damage with the Slingshot in Retro Swarm Challenge.",
                    Tag = { "DamageDealtBySource", "ClassicSlingshot" }
                },
                {
                    Type = "Catch Falling Coconuts",
                    Amount = 100
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 50,
                    Description = "Chase 50 Fireflies.",
                    Tag = { "Happenings", "ChasedFireflies" }
                },
                {
                    Type = "Catch Falling Beesmas Lights",
                    Amount = 50
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Mondo Chick Blessing BuffStacks",
                    Amount = 50,
                    Description = "Collect 50 Stacks of Mondo Chick Blessing."
                },
                {
                    Type = "Match Pairs",
                    Amount = 50
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Puffshroom Blessing BuffStacks",
                    Amount = 250,
                    Description = "Collect 250 Stacks of Puffshroom Blessing."
                },
                {
                    Type = "Pop Bubbles",
                    Amount = 250
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 10,
                    Description = "Pop 10 Gold Bubbles.",
                    Tag = { "Happenings", "PoppedGoldBubbles" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 10,
                    Description = "Find 10 Hidden Stickers on a Surfaces around the map.",
                    Tag = { "Stickers", "HiddenFound", "All" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RoboPartiesCompleted",
                    Amount = 50,
                    Description = "Help Complete 50 Robo Parties."
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Army Ant",
                    Amount = 25
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Coconut Crab",
                    Amount = 1
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "StickerPrinterUses",
                    Amount = 5,
                    Description = "Use the Sticker Printer 5 times."
                },
                {
                    Type = "Use Toy",
                    Toy = "Honeyday Candles",
                    Amount = 3,
                    DescriptionOverride = "Admire Riley Bee\'s Honeyday Candles 3 times."
                },
                {
                    Type = "Use Toy",
                    Toy = "Snow Machine",
                    Amount = 3,
                    DescriptionOverride = "Use Bucko Bee\'s Snow Machine 3 times."
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gloomy Cub",
                    Pack = {
                        Category = "Sticker",
                        Type = "Grey Raining Cloud",
                        Amount = 1
                    }
                },
                {
                    Type = "Complete Robo Party Rank",
                    Amount = 20
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 13
                },
                {
                    Type = "Give Presents",
                    Amount = 10
                },
                {
                    Type = "Use Items",
                    Item = "CloudVial",
                    Amount = 10
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 250000000000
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
                    Type = "Gloomy Cub Skin",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Beesmas is saved! For all but one...", "Oh, dear Gloomy Cub. What ever can we do with you?", "Look around, at all the festivities!", "See all the beautiful decorations, and the splendor of the Beesmas Tree!", "Does none of that move you? It brings you not even a tinge of joy?", "Well then. We\'ll give it one more shot.", "We\'re going to make SOOOO much honey, and we\'ll play every single game I can think of!", "While you complete this quest, I\'ll try channeling all my magical powers into forcing a smile out of that scrooge.", "By the power of Beesmas, we CAN cheer this cub up!", "We\'ve just got to believe hard enough! Belieeeve!!!!" }
        },
        Ongoing = {
            Say = { "Let\'s turn that frown upside down once and for all.", "By the power of bees and all that is merry, let this young bear know the JOY of life!", "If this doesn\'t work then I doubt anyone could cheer this thing up.", "Not even the great B.B.M. in the sky... The all-powerful, and all-knowing..." }
        },
        Finish = {
            Say = {
                "🎵 I don\'t want a lot for Beesmas... 🎵",
                "🎵 I\'ve already got it all... 🎵",
                "🎵 I don\'t care about the [Presents] 🎵",
                "🎵 Just let all the [Ornaments] fall... 🎵",
                "*sniff sniff*",
                "🎵 I j-just wish we\'d made it so 🎵",
                "🎵 More than you could ever know 🎵",
                "🎵 M-make my wish come true... 🎵",
                "*sniff*",
                "🎵 All I want for Beesmas... 🎵",
                "Is for Gloomy Cub to know what it means to be happy.",
                "But unfortunately, I failed. WE failed.",
                "Gloomy Cub is as miserable as ever.",
                "Downtrodden. Drenched. A miserable sight.",
                "But you know what, at least we tried our best!",
                "And while we were at it, we made this Beesmas the best Beesmas ever! For everyone except Gloomy Cub.",
                "So I thank you, dear beekeeper. You and your bees have brought so much joy to this world!",
                "I know I said you\'d earn Gloomy Cub by cheering it up, but now we see that is actually impossible.",
                "So please, take the [Gloomy Cub Skin] anyways. Get it out of my sight.",
                "It\'s giving me seasonal depression. In the jolliest season of the year somehow.",
                "Maybe by following you around it will finally know joy.",
                "But that\'s your problem now, not mine! Ho hooooooo",
                "Thanks again for all your help! Merry Beeesmassssss!!!!"
            }
        }
    };

    if v29.Quest then
        u6 = u6 + 1;
        v29.Quest.Name = "BeeBear24B_" .. u6;
        v29.Quest.Expiration = Value;
        v29.Quest.Theme = "Xmas";
    end;

    u5:AddEvent(v29);
    u5:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "My Festive Bee and I can move so fast, that it appears like we\'re still standing here when we\'re actually not.", "We\'re just popping in every other millisecond to keep things looking festive!", "Ho ho ho! I\'m delivering thousands of gifts as we speak.", "That\'s the power of Beesmas! As long as you beelieve." }
        }
    });
end;