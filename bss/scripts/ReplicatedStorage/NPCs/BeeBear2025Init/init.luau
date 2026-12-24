-- Decompiled with Potassium's decompiler.

local function taskHelpBears(p1) -- Line: 1
    return {
        Type = "Have Items",
        Item = "Xmas2025Tracker",
        Amount = p1,
        DescriptionOverride = "Help " .. p1 .. " Characters Prepare for Beesmas.\n"
    };
end;

local function taskOpenGifts(p2) -- Line: 11
    local v3 = "Gift Box";

    if p2 ~= 1 then
        v3 = v3 .. "es";
    end;

    return {
        Type = "Have Items",
        Item = "Xmas2025GiftBox",
        Amount = p2,
        DescriptionOverride = "Open " .. p2 .. " " .. v3 .. " around the map."
    };
end;

local function taskPurchaseBundles(p4) -- Line: 29
    return {
        Type = "Purchase Bee Bear\'s Catalog Items",
        Amount = p4
    };
end;

local function getCutscene(u5, u6, u7, p8) -- Line: 43
    return function() -- Line: 44
        -- upvalues: u5 (copy), u6 (copy), u7 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local Value = script:FindFirstChild(u5).Value;

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, Value, u6 or 1, u7 or 9999999999999);
    end;
end;

return function(u9) -- Line: 55, Name: init
    local Value = game.ReplicatedStorage.Xmas2025Deadline.Value;
    u9.DisplayName = "Bee Bear";
    u9.Expiration = Value;
    local u10 = 0;

    local function pushEvent(p11) -- Line: 67
        -- upvalues: u10 (ref), Value (copy), u9 (copy)
        if p11.Quest then
            u10 = u10 + 1;
            p11.Quest.Name = "BeeBear25_" .. u10;
            p11.Quest.Expiration = Value;
            p11.Quest.Theme = "Xmas";
            p11.Quest.DisplayName = p11.Quest.DisplayName;
        end;

        u9:AddEvent(p11);
    end;

    local v12 = {
        Quest = {
            DisplayName = "Beesmas Begins",
            Tasks = { {
                    Type = "Convert Pollen",
                    AtHive = true,
                    Amount = 400
                }, {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Amount = 200
                }, {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 200
                }, {
                    Type = "Collect Items",
                    Item = "Snowflake",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2000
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
                    Type = "CloudVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1,
                    IgnoreCap = true
                } },
            Expiration = Value
        }
    };
    local v13 = {};
    local v14 = {};
    local v15 = {
        Text = "Including [Presents] you can give to the bears around the map for [Ornaments] to hang on the Beesmas Tree!",
        DelayPresses = 1
    };
    local u16 = "XmasTreeCamera";
    local u17 = 1;
    local u18 = nil;

    function v15.Cutscene() -- Line: 44
        -- upvalues: u16 (copy), u17 (copy), u18 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local Value2 = script:FindFirstChild(u16).Value;

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, Value2, u17 or 1, u18 or 9999999999999);
    end;

    v14[1], v14[2], v14[3], v14[4], v14[5], v14[6], v14[7], v14[8], v14[9], v14[10], v14[11], v14[12], v14[13], v14[14], v14[15], v14[16] = "Ho ho ho hoo! Merry Beesmas!!", "Happy Honeydays!!!", "It\'s me, Bee Bear! The magical half-bee, half-bear winter mascot of Beesmas.", "Here to spread festive cheer with my jolly crew: Festive Bee, Reindeer Puppy Bee, and Cub Buddy too!", "Yes, it\'s Beesmas, the most wonderful time of the year.", "A time to celebrate our bees. A time for making honey. And a time for handing out [Presents]!", "If you help me complete my quests, I\'ve got many surprises in store for you.", v15, "Each [Ornament] on the tree grants special boosts to you and your bees, all winter long!", "With all the boosts Beesmas has in store, it\'s never been a better time to play Bee Swarm Simulator!", {
    Text = "Ho ho! So lets get to the festivities! We\'ve so much to do.",
    EndCutscene = true
}, "The joy of all the bears and bees on the mountain depends on me and YOU!", "Convert 400 Pollen into Honey at your hive...", "Collect 200 Pollen in the Dandelion Field behind me...", "Collect 200 Pollen from Red Flowers...", "And collect 5 [Snowflakes], which you\'ll see fall onto the fields every now and then.";
    v13.Say = v14;
    v12.Start = v13;
    v12.Ongoing = {
        Say = { "Beesmas is a blessing to every bear, bee and beekeeper.", "With all the buffs the Beesmas tree provides, honey flows abundantly! NOONE has to go lacking!", "But to get those buffs, we\'ve got to spread some cheer with these quests.", "That\'s how we make the [Presents]!" }
    };
    v12.Finish = {
        Say = { "🎵 We wish you a merry Beesmas 🎵", "🎵 We Wish you a merry Beesmas.. 🎵", "🎵 We WISH you a merry Beesmas... 🎵", "🎵 Full of honey and cheer! 🎵", "Splendid work, little one! We\'re off to a good start.", "I\'ve got a few rewards for you:", "A [Royal Jelly], which you can use to transform a bee in your hive into a random type...", "And a [Gingerbread Bear], which you can use to purchase goods from my extremely generously priced Catalog!", "Have a look for yourself. To open my catalog Gingerbread Bear icon on the right of the screen.", "In there, you can spend [Snowflakes] and [Gingerbread Bears] on all sorts of goodies!", "I\'ve got everything a beekeeper needs to start making serious moolah.", "Now let\'s continue! Complete 1 more quest, and we\'ll wrap up the first [Present] for you to hand out." }
    };

    if v12.Quest then
        u10 = u10 + 1;
        v12.Quest.Name = "BeeBear25_" .. u10;
        v12.Quest.Expiration = Value;
        v12.Quest.Theme = "Xmas";
        v12.Quest.DisplayName = v12.Quest.DisplayName;
    end;

    u9:AddEvent(v12);
    local v19 = {
        Quest = {
            DisplayName = "Blooms For Beesmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 2500
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 25
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 50,
                    Description = "Catch 50 Bloom Petals.",
                    Tag = { "Petals", "Caught", "Any" }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 20000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Collecting Pollen can be quite a chore if you aren\'t smart about it!", "But there are so many magical things that really speed things up.", "Like the Ability Tokens of your Bees! Boosts, Bombs, and so much more.", "And there\'s something new and extra useful this year: Blooms!", "Blooms are big flowers that sometimes pop up on the field. Collect pollen near them to pop them!", "When they do, their petals will fly into the air. Catch them for honey and special, powerful buffs!", "Ho ho hoo. Collecting petals is yet another joyful activity that will make this Beesmas truly special.", "Go test them out to complete your first [Present]:", "Collect 2,500 Pollen from Blue Flowers...", "Collect 25 Ability Tokens spawned by your bees...", "And catch 50 Petals from Blooms!" }
        },
        Ongoing = {
            Say = { "Catching Blooms of the same color in a short duration increases their power.", "They reach their maximum potential at 100 stacks. Ho ho! That\'s a lot of Blooms to catch." }
        },
        Finish = {
            Say = { "Ho hoooo! I saw you catch those! You\'re quick!", "But not as quick as me and my Festive Bee. Each Beesmas night, we fly around the world at 10,000MPH, delivering gifts to every cub and keeper.", "I don\'t mean to brag. Just saying though - we\'re fast!", "And we\'ve just completed wrapping up the first [Present]!", "Take this and deliver it to a bear of your choice.", "You\'ll bring them so much Beesmas joy! And they\'ll give you something very special in return..." }
        }
    };

    if v19.Quest then
        u10 = u10 + 1;
        v19.Quest.Name = "BeeBear25_" .. u10;
        v19.Quest.Expiration = Value;
        v19.Quest.Theme = "Xmas";
        v19.Quest.DisplayName = v19.Quest.DisplayName;
    end;

    u9:AddEvent(v19);
    local v20 = {
        Quest = {
            DisplayName = "Time To Decorate",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 20000
                }, {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 10000
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 10,
                    Description = "Pop 10 Level 3+ Blooms.",
                    Tag = { "Blooms", "DefeatedByLvl", "3" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 10,
                    Description = "Catch 10 Green Bloom Petals.",
                    Tag = { "Petals", "Caught", "Green" }
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 1
                }, {
                    Type = "Give Presents",
                    Amount = 1
                }, {
                    Type = "Have Items",
                    Amount = 1,
                    Item = "Xmas2025Tracker",
                    DescriptionOverride = "Help a Character Decorate for Beesmas."
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Whirligig",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PaperPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1,
                    IgnoreCap = true
                } },
            Expiration = Value
        }
    };
    local v21 = {};
    local v22 = {};
    local v23 = {
        Text = "The more decorations you help set up, the more honey you\'ll be able to make!",
        DelayPresses = 1
    };
    local u24 = "BlackBearCameraCF";
    local u25 = 1;
    local u26 = nil;

    function v23.Cutscene() -- Line: 44
        -- upvalues: u24 (copy), u25 (copy), u26 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local Value2 = script:FindFirstChild(u24).Value;

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, Value2, u25 or 1, u26 or 9999999999999);
    end;

    v22[1], v22[2], v22[3], v22[4], v22[5], v22[6], v22[7], v22[8], v22[9], v22[10], v22[11], v22[12], v22[13] = "During Beesmas, the bears all work to set up seasonal decorations, which are as useful as they are pretty!", "But they need YOUR help to complete them. Beesmas is about teamwork, after all!", "So for my next quest, you\'ll need to complete someone ELSES quest, too.", v23, "Because each decoration offers special powerful perks and abilities.", {
    Text = "Now let\'s get out there and start sprucing this place up!",
    EndCutscene = true
}, "Collect 20,000 pollen from the Clover Field...", "Collect 10,000 Pollen from White Flowers...", "Pop 10 Level 3 Blooms, or higher. Blooms increase in level each time you pop them!", "Catch 5 Green Bloom Petals, which you\'ll probably see on the Clover Field...", "Defeat 1 Spider...", "Deliver 1 [Present] to a character of your choosing...", "And complete one other character\'s Beesmas quest, to set up a special decoration.";
    v21.Say = v22;
    v20.Start = v21;
    v20.Ongoing = {
        Say = { "Green Blooms grant Critical Chance. Which is absolutely splendiforous!", "Critical Chance grants your pollen collection and attacks a chance to be doubled in power." }
    };
    v20.Finish = {
        Say = { "🎵 Oh Beesmas tree.. Oh Beesmas treeee... 🎵", "🎵 Your Beesmas buffs are growing 🎵", "🎵 Oh Beesmas tree, oh Beesmas tree... 🎵", "🎵 To get the honey flowing! 🎵", "Ho ho! Oh yes, that [Ornament] looks so nice up there.", "It\'s inspired awe in little Cub Buddy here.", "And if you continue completing these quests, I think a Cub Buddy may just want to join you!", "But we\'re still a ways from there...", "Complete 1 more quest, and I\'ll have another [Present] for you to give out." }
    };

    if v20.Quest then
        u10 = u10 + 1;
        v20.Quest.Name = "BeeBear25_" .. u10;
        v20.Quest.Expiration = Value;
        v20.Quest.Theme = "Xmas";
        v20.Quest.DisplayName = v20.Quest.DisplayName;
    end;

    u9:AddEvent(v20);
    local v27 = {
        Quest = {
            DisplayName = "A Season For Stickers",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 100000
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 250,
                    Description = "Catch 250 Bloom Petals.",
                    Tag = { "Petals", "Caught", "Any" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 50,
                    Description = "Catch 50 Pink Bloom Petals.",
                    Tag = { "Petals", "Caught", "Pink" }
                }, {
                    Type = "Collect Tokens",
                    Tag = "Bomb",
                    Amount = 100
                }, {
                    Type = "Collect Items",
                    Item = "Strawberry",
                    Amount = 50
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 1,
                    Description = "Collect a Sticker (without Trading).",
                    Tag = { "Stickers", "AnyReceived" },
                    SubtractTag = { "Stickers", "ReceivedBySource", "Trade" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "StickersPlaced",
                    Amount = 1,
                    Description = "Stick a Sticker to your Hive."
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 500000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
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
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Beesmas is blooming with decorations and joy!", "The whole map is getting more pretty. So lets make your hive more pretty, too!", "Let\'s find a Sticker, somewhere around the map. You might see them stuck walls.", "Collect them to stick on your hive. They purely cosmetic, but that stuff is important too!", "Why? Because nobody wants to look at a boring old basic bland hive, silly.", "Not during Beesmas! That wouldn\'t be right!", "We\'re all trying to look our best out here, for this most wonderful time of the year.", "Collect 100,000 Pollen from Red Flowers...", "Catch 50 Bloom Petals...", "Collect 10 Pink Bloom petals, often found on the Strawberry Field...", "Collect 100 Bomb Ability Tokens...", "Collect 50 [Strawberries]...", "Collect a Sticker...", "And stick a Sticker onto your hive." }
        },
        Ongoing = {
            Say = { "If you find a Sticker, be sure to look it up in the Sticker Index.", "And try to learn the worth of each one of your Stickers.", "Some are quite valuable - if you find one used in quests, you could trade it for some cool stuff!" }
        },
        Finish = {
            Say = { "Oh ho ho. That\'s a nice [Sticker] you stuck up there.", "I think you deserve another [Present]!", "Go hand this out, and stick another [Ornament] on the Beesmas tree.", "Then come back for another quest. Make haste, the success of Beesmas depends on it!" }
        }
    };

    if v27.Quest then
        u10 = u10 + 1;
        v27.Quest.Name = "BeeBear25_" .. u10;
        v27.Quest.Expiration = Value;
        v27.Quest.Theme = "Xmas";
        v27.Quest.DisplayName = v27.Quest.DisplayName;
    end;

    u9:AddEvent(v27);
    local v28 = {
        Quest = {
            DisplayName = "Searching For Snowflakes",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 100000
                }, {
                    Type = "Collect Goo",
                    Amount = 5000
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 10,
                    Description = "Pop 10 Level 4+ Blooms.",
                    Tag = { "Blooms", "DefeatedByLvl", "4" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 50,
                    Description = "Catch 50 Petals in the Spider Field.",
                    Tag = { "Petals", "Caught", "In", "Spider Field" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 50,
                    Description = "Catch 50 Petals in the Pineapple Patch.",
                    Tag = { "Petals", "Caught", "In", "Pineapple Patch" }
                }, {
                    Type = "Collect Items",
                    Item = "Snowflake",
                    Amount = 100
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 3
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
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "AtomicTreat",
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
            Say = { "[Snowflakes] are so special, and they only appear at this time of year.", "You can use them to give temporary blessings to all players in your server!", "They\'ll be very thankful, because those blessings speed up honeymaking.", "But think before you use them - because you might want to spend them in my catalog.", "It\'s quite a conundrum. Do you save them up for the catalog, or do you use them?", "I\'ll let you choose... but you should probably save them. Just saying.", "Collect 100,000 Pollen from White Flowers...", "Collect 5,000 Goo by using [Gumdrops] on a field...", "Catch 50 Bloom Petals in the Spider Field...", "Catch 50 Bloom Petals in the Pineapple Patch...", "Pop 10 Level 4+ Blooms...", "Collect 100 [Snowflakes]...", "Defeat 3 Mantises, which you can find on the Pineapple Patch and in the Pine Tree Forest...", "Use Black Bear\'s Honey Wreath decoration...", "And purchase 1 offer from Bee Bear\'s Catalog!" }
        },
        Ongoing = {
            Say = { "Every bundle in my catalog was meticulously assembled by hand, by one of my many Festive Bees back at my workshop.", "There they work all day, 24/7, without even a peep of complaining. Because they live purely to spread the joy of others!", "Isn\'t that right Festive Bee?", "...", "That\'s what I thought. Ho hoo!" }
        },
        Finish = {
            Say = { "🎵 Siilent niight... 🎵", "🎵 Hooney night... 🎵", "🎵 Beesmas quests are quite alright 🎵", "🎵 Making honey, so sweet and so and mild 🎵", "🎵 Spreading joy to each bee, bear, and child 🎵", "🎵 [Snowflakes] make things a bree-eeze... 🎵", "🎵 [Snowflakes] make it a breeze! 🎵", "Ho ho ho ho. [Snowflakes]!", "Great work out there! Here, Festive Bee prepared something special just for you.", "It\'s a [Ticket Planter]! Place this on a field, and it\'ll grow over time.", "Once its fully grown, you can collect it for lots of special goodies and Nectar, which is extremely important.", "Complete 1 more quest, and your next [Present] will be ready." }
        }
    };

    if v28.Quest then
        u10 = u10 + 1;
        v28.Quest.Name = "BeeBear25_" .. u10;
        v28.Quest.Expiration = Value;
        v28.Quest.Theme = "Xmas";
        v28.Quest.DisplayName = v28.Quest.DisplayName;
    end;

    u9:AddEvent(v28);
    local v29 = {
        Quest = {
            DisplayName = "Let Beesmas Joy Sprout",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Sunflower Field",
                    Amount = 250000
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 300,
                    Description = "Catch 300 Yellow Bloom Petals.",
                    Tag = { "Petals", "Caught", "Yellow" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 50,
                    Description = "Catch 50 Violet Bloom Petals.",
                    Tag = { "Petals", "Caught", "Violet" }
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 50,
                    DisplayAsFrom = true
                }, {
                    Type = "Collect Items",
                    Item = "Gumdrops",
                    Amount = 10
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 3
                }, {
                    Type = "Defeat Snowbear",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1500000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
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
            Say = { "Want to know the best way to collect lots and lots of [Treats] and fruits?", "From Sprouts, of course! They\'re magical plants that spread gifts all around the field when popped.", "These spawn every once in a while in the middle of fields. They\'ve got huge spotlights on them, so you can\'t miss them.", "They can be quite difficult to pop, so it\'s best to work as a team!", "I\'m sure other players will just love having you there to collect tokens from their Sprouts.", "Because Beesmas is about sharing. And who wouldn\'t want to share with other players???", "Collect 250,000 Pollen from the Sunflower Field...", "Collect 300 Yellow Bloom Petals...", "Collect 50 Violet Bloom Petals, which are quite rare, but you can sometimes find them on Mushroom, Clover, and Blue Flower field and more.", "Collect 50 Tokens from Sprouts...", "Collect 10 Gumdrops...", "Defeat 3 Spiders...", "And defeat a level 5 Snowbear! Talk to Panda Bear to learn more about that." }
        },
        Ongoing = {
            Say = { "Violet Petals are a little tricky, but they show up most often in the Clover Field.", "They grant Super Crit Chance! It\'s like critical hits for critical hits!", "And Super Crits even instantly convert! Sounds like magic to me." }
        },
        Finish = {
            Say = { "Wonderful! Your work out there has helped spread enough joy to manifest yet another [Present]!", "Deliver it to another NPC to make them really happy, and to make the Beesmas Tree even more powerful." }
        }
    };

    if v29.Quest then
        u10 = u10 + 1;
        v29.Quest.Name = "BeeBear25_" .. u10;
        v29.Quest.Expiration = Value;
        v29.Quest.Theme = "Xmas";
        v29.Quest.DisplayName = v29.Quest.DisplayName;
    end;

    u9:AddEvent(v29);
    local v30 = {
        Quest = {
            DisplayName = "The Presents of Planters",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 800000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 500000
                }, {
                    Type = "Collect Nectar",
                    Amount = 7200
                }, {
                    Type = "Collect Tokens",
                    Tag = "Planter In Bamboo Field",
                    Amount = 25,
                    DisplayAsFrom = "Planters in the Bamboo Field"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Planter In Mushroom Field",
                    Amount = 25,
                    DisplayAsFrom = "Planters in the Mushroom Field"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sparkles",
                    Amount = 200,
                    DisplayAsFrom = true
                }, {
                    Type = "Collect Items",
                    Item = "Snowflake",
                    Amount = 50
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Pop a Level 7+ Bloom.",
                    Tag = { "Blooms", "DefeatedByLvl", "7" }
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 2
                }, {
                    Type = "Use Toy",
                    Toy = "Honey Wreath",
                    Amount = 3,
                    DescriptionOverride = "Admire Black Bear\'s Honey Wreath 3 times."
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
                    Type = "SoftWax",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Box-O-Frogs",
                    Amount = 1,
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
            Say = { "What ARE Planters????", "Do you know? Not many do. I gave you some earlier, but do you know how they work?", "Well, I know! Because I\'m magic. And also because I read up on them on the wiki.", "Listen closely, little one. If you\'re serious about honeymaking, you NEED to use your Planters.", "They are the best source of Nectar - special buffs which grant insane multipliers to your pollen and more!", "Farming without Nectar is like shoveling snow with your hands instead of with a shovel.", "Or like writing a book with a pencil, instead of with a computer...", "Like, you COULD do it, but why would you?? Unless you just like taking 100 times longer to do stuff. Ho ho!", "Nectar is magic, and magic is joy, and joy is love and love is what Beesmas is all about.", "Plus, Planters give lots of materials you will need for crafting serious gear.", "That\'s where Festive Bee gets all the fruits for her Festive Gifts, you know.", "So for this next quest, go plant some Planters!" }
        },
        Ongoing = {
            Say = { "Want to know a jolly little tip for collecting Planter tokens fast?", "Ho ho! Well, just use a [Paper Planter]!", "[Paper Planters] may not give great Nectar, but they give plenty of Tokens, and they grow extra fast.", "Don\'t forget, you can buy them in the shop near the Pineapple Patch." }
        },
        Finish = {
            Say = { "🎵 Planter pot, planter pot, planter pot rock 🎵", "🎵 They\'re gonna bring you so many things  🎵", "🎵 Wax and Nectar and even a [Treat] 🎵", "🎵 That\'s the Planter pot rocckk ~ 🎵", "Ho hoooo! Did you get anything good in those things?", "Maybe some [Soft Wax]? That stuff is great for crafting even BETTER planters!", "Now, let\'s keep spreading that cheer to each and every field.", "Complete my next quest, and I\'ll have another [Present] ready for you!" }
        }
    };

    if v30.Quest then
        u10 = u10 + 1;
        v30.Quest.Name = "BeeBear25_" .. u10;
        v30.Quest.Expiration = Value;
        v30.Quest.Theme = "Xmas";
        v30.Quest.DisplayName = v30.Quest.DisplayName;
    end;

    u9:AddEvent(v30);
    local v31 = {
        Quest = {
            DisplayName = "Slaying The Slimey Scrooges",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 2000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Blue Brick Field",
                    Amount = 300000,
                    Challenge = true
                }, {
                    Type = "Collect Tokens",
                    Tag = "Brick Bloom",
                    Amount = 100,
                    DisplayAsFrom = "Brick Blooms"
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 10000,
                    Description = "Deal 10,000 Damage with the Slingshot.",
                    Tag = { "DamageDealtBySource", "ClassicSlingshot" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Bloxiade BuffStacks",
                    Amount = 1,
                    Description = "Drink 1 Bloxiade in the Retro Swarm Challenge."
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Complete Round 8 in the Retro Swarm Challenge.",
                    Tag = { "ClassicEvent", "RoundsCompletions", "8" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 50,
                    Description = "Catch 50 Cyan Petals.",
                    Tag = { "Petals", "Caught", "Cyan" }
                }, {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 2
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
                    Type = "Enzymes",
                    Amount = 3,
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
            Say = { "The mountain is really starting to look merry, thanks to you and your bees!", "But the mountain isn\'t the ONLY place we need to worry about. Every inch of the universe needs to know Beesmas cheer!", "And there\'s one inch which is straight up un-jolly, overrun with nasty scrooges.", "The Retro Swarm Challenge! A forsaken land, forgotten to time.", "In there, nasty Zombies and Slimes from the year 2010 are terrorizing the hives, and RUINING Beesmas!", "They come from a time before Bee Swarm even existed. A time before the world knew proper JOY! Sad!", "And now they\'ve come to destroy our fun in the present. Oh ho no no no, not on our watch.", "Quickly, take yourself to the purple portal and go clean that place up.", "Teach that naughty 1x1x1x1 the meaning of Beesmas, by obliterating his forces.", "If you don\'t, Beesmas will be ruined, and this [Present] we\'re working on for you may as well go in the trash!" }
        },
        Ongoing = {
            Say = { "Reindeer Puppy Bee LOVES the Retro Swarm Challenge. Why?", "Well, I think it thinks all the Slimes are just giant tennis balls!", "A world full of smelly rotting Zombies and giant tennis balls?? That\'s like puppy heaven!" }
        },
        Finish = {
            Say = { "Ho hooo! We\'re saved! Cub Buddy was so worried, but you saved the day!", "Not just for destroying those Slimes. But for helping to fund this whole operation through my catalog!", "Every [Snowflake] and [Gingerbread Bear] spent there goes straight to my quest reward fund for next year", "With a small percentage kept to fund my jolly lifestyle, of course.", "But that means it\'s actually YOU who is bringing Beesmas joy to all the Bee Swarm players!", "And for that, you deserve the next [Present].", "Go get yourself another [Ornament], and keep pumping up that Beesmas Tree!", "I want it to glow bright and gaudy so that the naughty mobs might know its might." }
        }
    };

    if v31.Quest then
        u10 = u10 + 1;
        v31.Quest.Name = "BeeBear25_" .. u10;
        v31.Quest.Expiration = Value;
        v31.Quest.Theme = "Xmas";
        v31.Quest.DisplayName = v31.Quest.DisplayName;
    end;

    u9:AddEvent(v31);
    local v32 = {
        Quest = {
            DisplayName = "Festive Fetching Frolic",
            Tasks = { {
                    Type = "Make Honey",
                    Amount = 25000000
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 250,
                    Description = "Catch 250 Petals in the Hub Field.",
                    Tag = { "Petals", "Caught", "In", "Hub Field" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 50,
                    Description = "Catch 50 Merigold Bloom Petals.",
                    Tag = { "Petals", "Caught", "Merigold" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 25,
                    Description = "Catch 25 Periwinkle Bloom Petals.",
                    Tag = { "Petals", "Caught", "Periwinkle" }
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 100
                }, {
                    Type = "Collect Items",
                    Item = "SunflowerSeed",
                    Amount = 100
                }, {
                    Type = "Collect Items",
                    Item = "MagicBean",
                    Amount = 10
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Giant Ant",
                    Amount = 5
                }, {
                    Type = "Use Toy",
                    Toy = "Gingerbread House",
                    Amount = 2,
                    DescriptionOverride = "Check Mother Bear\'s Gingerbread House 2 times."
                }, {
                    Type = "Catch Falling Beesmas Lights",
                    Amount = 10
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
                    Type = "Micro-Converter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BloomShaker",
                    Amount = 1,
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
            Say = { "This Reindeer Puppy Bee is useless in the fields nowadays. Why so?", "Well, with all the falling Petals, [Snowflakes], and Beesmas Lights...", "He just can\'t stay focused! He loses track of his ball, and keeps chasing random stuff around.", "But maybe he\'s got the right idea. You see, those jolly things are great for honeymaking!", "Blooms, especially, can amplify your boosting to an incredibly degree! You might even call it magic!", "The Instant Conversion they provide can prevent your backpack from filling up too quickly.", "Especially helpful when you have field boosts and other effects multiplying your pollen", "Such as the Inspire stacks you obtain from the Falling Beesmas Lights.", "So go make like a Puppy Bee and try to catch all the stuff you can!" }
        },
        Ongoing = {
            Say = { "Marigold Petals look like a dark, orangish yellow.", "Sunflower Field is your best bet for finding them. Although they show up in lots of fields, like Clover and Blue Flower." }
        },
        Finish = {
            Say = { "🎵 Jingle Blooms, Jingle Blooms, Jingle all the wayyy 🎵", "🎵 Oh what fun it is to catch those Petals as they sway!🎵", "🎵 Jingle Blooms, Jingle Blooms, Jingle all the wayyyy 🎵", "🎵 Unique instant converting will help to save the day! 🎵", "Yaaaay! That looked like so much fun.", "But we don\'t have time to frolic around forever...", "We\'ve got many more [Presents] to wrap. So let\'s get right back into it!" }
        }
    };

    if v32.Quest then
        u10 = u10 + 1;
        v32.Quest.Name = "BeeBear25_" .. u10;
        v32.Quest.Expiration = Value;
        v32.Quest.Theme = "Xmas";
        v32.Quest.DisplayName = v32.Quest.DisplayName;
    end;

    u9:AddEvent(v32);
    local v33 = {
        Quest = {
            DisplayName = "An Extra Merry Mission",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 15000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Strawberry Field",
                    Amount = 10000000
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Pop a Level 7+ Bloom.",
                    Tag = { "Blooms", "DefeatedByLvl", "7" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Catch 500 Red Bloom Petals.",
                    Tag = { "Petals", "Caught", "Red" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 100,
                    Description = "Catch 100 Scarlet Bloom Petals.",
                    Tag = { "Petals", "Caught", "Scarlet" }
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Festive Gift",
                    Amount = 100,
                    DisplayAsFrom = "Festive Gifts"
                },
                {
                    Type = "Collect Items",
                    Item = "Snowflake",
                    Amount = 250
                },
                {
                    Type = "Collect Items",
                    Item = "Honeysuckle",
                    Amount = 10
                },
                {
                    Type = "Use Items",
                    Item = "Treat",
                    Amount = 100
                },
                {
                    Type = "Use Items",
                    Item = "Pineapple",
                    Amount = 50
                },
                {
                    Type = "Use Items",
                    Item = "SoftWax",
                    Amount = 10
                },
                {
                    Type = "Use Items",
                    Item = "GingerbreadBear",
                    Amount = 1
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 5,
                    Description = "Collect 5 Stickers (without Trading).",
                    Tag = { "Stickers", "AnyReceived" },
                    SubtractTag = { "Stickers", "ReceivedBySource", "Trade" }
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Stocking",
                    Amount = 10,
                    DisplayAsFrom = "Brown Bear\'s Stockings"
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 7
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000000
                }, {
                    Category = "Sticker",
                    Type = "Ticket Voucher",
                    Amount = 1,
                    OpenMenu = true
                }, {
                    Category = "Eggs",
                    Type = "FestivePlanter",
                    Amount = 1,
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
            Say = { "As a magical half-bee myself, I know how it can be for bees sometimes out there.", "It\'s a hard life, digging around in flowers. Shooting lasers out your butt at ladybugs.", "A thankless life, often. All that work for what? A couple hundred thousand [Treats]??", "How is a poor little bee supposed to even fit those in its square little body?", "But it\'s times like Beesmas that makes it all worth it.", "Times when the WHOLE world comes together to celebrate these little troopers.", "Their precious, wobbly little wings. Their derpy, low-resolution faces.", "They bring us such joy! And they make us a LOT of honey!", "Let\'s celebrate them extra hard with this next, more challenging quest.", "Complete it, and I\'ll have another [Present], as well as a few more extra special things for you." }
        },
        Ongoing = {
            Say = { "Scarlet Petals are quite tricky to spot. They\'re basically just slightly darker Red Petals.", "You can find a LOT of them in the Pepper Patch, if you\'re not a little noobie who can\'t even go there.", "But for everyone else, the Rose Field\'s not a bad option, too. Ho ho!" }
        },
        Finish = {
            Say = { "Ho ho ho! That was faster than I expected!", "Your bees seem so exhausted! But also fulfilled. That\'s exactly where they want to be - a day well lived!", "And with that, Festive Bee and I have finished a few extra special rewards for you.", "Cub Buddy helped wrap a little bit too. It\'s not very good at it but we try to keep it busy.", "Heres what you\'ve earned: a [Present], of course...", "But also a [Festive Planter]! This is the most special type of single-use Planter of all.", "It grants TONS of Nectar and crafting goodies. You never know what you might get!", "And you\'ve also earned this: a [Ticket Voucher]!", "You can redeem 1 [Ticket Voucher] per day for 100 [Tickets]!", "A pretty decent chunk, if you need it. But you could also trade it.", "Now, go enjoy your gifts, but return soon.", "Because I think it might be time for you to start earning a Cub Buddy of your own..." }
        }
    };

    if v33.Quest then
        u10 = u10 + 1;
        v33.Quest.Name = "BeeBear25_" .. u10;
        v33.Quest.Expiration = Value;
        v33.Quest.Theme = "Xmas";
        v33.Quest.DisplayName = v33.Quest.DisplayName;
    end;

    u9:AddEvent(v33);
    local v34 = {
        Quest = {
            DisplayName = "The Night Before Beesmas",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 25000000
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 10800
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Pop 500 Level 5+ Blooms.",
                    Tag = { "Blooms", "DefeatedByLvl", "5" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 50,
                    Description = "Catch 50 Grey Bloom Petals in the Rose Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Rose Field", "Grey" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 5,
                    Description = "Catch 5 Violet Bloom Petals in the Strawberry Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Strawberry Field", "Violet" }
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 150,
                    DisplayAsFrom = "Sprouts"
                },
                {
                    Type = "Collect Items",
                    Item = "MoonCharm",
                    Amount = 100
                },
                {
                    Type = "Collect Items",
                    Item = "GingerbreadBear",
                    Amount = 5
                },
                {
                    Type = "Use Toy",
                    Toy = "Moon Amulet Generator",
                    Amount = 3
                },
                {
                    Type = "Defeat Monsters",
                    Amount = 4,
                    MonsterType = "Scorpion"
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 2
                },
                {
                    Type = "Defeat Monsters",
                    Amount = 8,
                    MonsterType = "Vicious Bee",
                    MonsterTypes = { "Vicious Bee", "Gifted Vicious Bee" }
                },
                {
                    Type = "Give Presents",
                    Amount = 5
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
                    Type = "RedExtract",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RedBalloon",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 3,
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
            Say = { "Twas the night before Beesmas, and all through the flowers...", "There were beekeepers farming, for hours and hours.", "Catching those petals, and popping those Sprouts...", "Spreading Honeyday cheer, without fear or doubts.", "Until all of a sudden, oh ho ho, what a fright:", "The Vicious Bee appeared to ruin the night!", "And it killed every beekeeper, bee, cub and bear...", "And Beesmas was ruined. Despair. Despair. Despair.", "...", "We can\'t let that happen. We still have [Presents] to hand out!", "And we\'ve even got a Cub Buddy just for you. If you complete these next 5 quests.", "So get out there and save Beesmas! Put that naughty spikey scrooge in its place!" }
        },
        Ongoing = {
            Say = { "Violet Petals in the Strawberry Field and Grey Petals in the Rose Field are super rare!", "But don\'t lose hope - they spawn with small chances. It might take 10, 50, or 100 Blooms but you\'ll find them!", "They\'ll show up eventually, as long as you bee-lieve." }
        },
        Finish = {
            Say = { "🎵 It\'s beginning to look a lot like Beesmas 🎵", "🎵 Everywhere you gooo 🎵", "🎵 There\'s a spirit in the air, jolly junk is everywhere 🎵", "🎵 And there\'s soooo muuuch snoowww ~ 🎵", "Ho ho ho ho hooo! I like snow.", "Splendid work! Showed that Vicious Bee who\'s boss!", "Oh, and that Petal catching - now that was impressive.", "Your honeymaking moves make even the scroogiest non-beeliever feel the spirit of the Honeydays!", "Complete 1 more quest, and we\'ll have another [Present] for you!", "And complete 4 more quests, and I think this Cub Buddy might want to ditch little ol Bee Bear and hang out with someone cooler." }
        }
    };

    if v34.Quest then
        u10 = u10 + 1;
        v34.Quest.Name = "BeeBear25_" .. u10;
        v34.Quest.Expiration = Value;
        v34.Quest.Theme = "Xmas";
        v34.Quest.DisplayName = v34.Quest.DisplayName;
    end;

    u9:AddEvent(v34);
    local v35 = {
        Quest = {
            DisplayName = "Family Festivities",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 40000000
                }, {
                    Type = "Collect Pollen",
                    Tag = "Bomb",
                    Amount = 40000000
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 750,
                    Description = "Catch 750 Yellow Bloom Petals.",
                    Tag = { "Petals", "Caught", "Yellow" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Pumpkin Patch Boost BuffStacks",
                    Amount = 3,
                    Description = "Boost the Pumpkin Patch 3 times."
                }, {
                    Type = "Collect Items",
                    Item = "SunflowerSeed",
                    Source = "Planter",
                    VisibleSource = "Planters",
                    Amount = 100
                }, {
                    Type = "Collect Tokens",
                    Tag = "Focus",
                    Amount = 500
                }, {
                    Type = "Share Jelly Beans",
                    Amount = 100
                }, {
                    Type = "Defeat Puffshrooms",
                    Zone = "Pumpkin Patch",
                    Amount = 10
                }, {
                    Type = "Complete Quests",
                    Pool = "Polar Bear",
                    Amount = 6
                }, {
                    Type = "Use Toy",
                    Toy = "Beesmas Feast",
                    Amount = 3,
                    DescriptionOverride = "Dig in to Polar Bear\'s Beesmas Feast 3 times."
                } },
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
                    Type = "StarJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Oil",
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
            Say = { "Beesmas is about celebrating the ones we love most - OUR BEES.", "But also, we mustn\'t forget our dear families. Ho ho.", "That\'s why every winter I come to this mountain to spend quality time with my dear dear cousin, Polar Bear.", "But with all the [Present] packing and quest giving and catalog stocking I\'m tasked to do, I haven\'t been able to spend much time with him.", "Say, why don\'t you and your bees go pay a visit to my culinarily gifted cousin?", "Keep him company while Festive Bee and I wrap up your next [Present].", "You know, completing his quests for Polar Power is one of the greatest gifts you can give to your bees.", "Each Polar Power stack permanently increases the maximum energy of your bees.", "So if you\'re sick of your lazy bees leaving you hung out to dry, you\'ll need to whip up some dishes with Polar Bear!", "And remember, if you complete 4 more quests, there\'s a Cub Buddy waiting for you!" }
        },
        Ongoing = {
            Say = { "Advanced beekeepers will have hundreds, even THOUSANDS of stacks of Polar Power!", "With that much bee energy, your bees will hardly ever have to sleep at all!", "Considering that bees spend energy every time they gather from flowers or attack an enemy, that\'s a big help.", "So do make sure you\'re spending time with dear Polar Bear. Those Scorpion Salads aren\'t going to toss themselves!" }
        },
        Finish = {
            Say = { "How is dear Polar Bear doing? He still up there cooking stuff?", "Ho ho hoo! You could say whipping up magical recipes runs in the family.", "Except while he\'s busy baking bloring old potatoes and turkeys, I\'m cooking up merrily magical [Presents]!", "Like this one! It\'s the 6th [Present] I\'ve given you so far.", "Deliver it with haste, and return for your next quest. The joy of the Honeydays is at stake!" }
        }
    };

    if v35.Quest then
        u10 = u10 + 1;
        v35.Quest.Name = "BeeBear25_" .. u10;
        v35.Quest.Expiration = Value;
        v35.Quest.Theme = "Xmas";
        v35.Quest.DisplayName = v35.Quest.DisplayName;
    end;

    u9:AddEvent(v35);
    local v36 = {
        Quest = {
            DisplayName = "Black Beesmas",
            Tasks = {
                {
                    Type = "Convert Pollen",
                    AtHive = true,
                    Amount = 50000000
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1500,
                    Description = "Catch 1,500 Black Bloom Petals.",
                    Tag = { "Petals", "Caught", "Black" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 20,
                    Description = "Catch 20 Black Bloom Petals in the Dandelion Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Dandelion Field", "Black" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 15,
                    Description = "Catch 15 Black Bloom Petals in the Bamboo Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Bamboo Field", "Black" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 10,
                    Description = "Catch 10 Black Bloom Petals in the Mushroom Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Mushroom Field", "Black" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 5,
                    Description = "Catch 5 Black Bloom Petals in the Pine Tree Forest.",
                    Tag = { "Petals", "Caught", "InByColor", "Pine Tree Forest", "Black" }
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 5
                },
                {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 4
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
                    Type = "BlackBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BloomShaker",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 3,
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
            Say = {
                "Sometimes I wonder, what would the world look like without Beesmas?",
                "Oooohh... I shudder at the thought! A dark, dark world, without the splendorous glow of the Beesmas Tree.",
                "No Gift Boxes to open, no [Presents] to hand out. OOOOhhh, cover your ears, Festive Bee! Don\'t even imagine such horrors!",
                "A world without a Cub Buddy, or equivalently valued voucher, to look forward too...",
                "A world without the ridiculously cheap offerings in my generous catalog. A world without value!",
                "A dark, dark world, which we shall NOT let happen.",
                "By the merry might of questing and petal catching, we will preserve Beesmas for all eternity!",
                "We will pluck out every petal of sadness, and cast them into oblivion!",
                "As the world shifts and shakes and melts away in the inevitable flux of time - BEESMAS will remain.",
                "For as long as there is a spark of consciousness in this universe, Festive Bee and I will work diligently in my workshop!",
                "For the ONLY thing eternal is the relentless merry might of BEESMAS.",
                "By the great Bubble Bee Man in the sky - SO LET IT BE! HO HOOOO!!"
            }
        },
        Ongoing = {
            Say = { "Black Petals double the pollen you receive from Bomb abilities!", "Which sounds like a blessing - although too much Pollen can become a bag-filling curse.", "But Petals also grant UNIQUE INSTANT CONVERSION! What does that even mean?", "Well, think of it this way. Before your Pollen even has a chance to go into your bag, the Petal converts 40% of it into Honey immediately!", "And each type of Petal will perform this independently.", "If you catch 3 different colored Petals, that means around 78% of all Pollen you collect will be instantly converted for the duration of their buffs.", "Too confusing? That\'s alright. Just think of it as MAGIC!" }
        },
        Finish = {
            Say = { "🎵 I\'m dreammming, of a Blaaaack Beesmas ~ 🎵", "🎵 Where we have finally met our dooom 🎵", "🎵 Where the mobs, so scary 🎵", "🎵 Destroy everything merry 🎵", "🎵 And all that remains, is a singular.. sad and lonely... black bloom 🎵", "... Ugh!", "Enough of all that doom and gloom!", "We\'ve got [Presents] to wrap, and a Cub Buddy to build!", "Good work out there, little one! Just 2 more quests until your Cub Buddy is done." }
        }
    };

    if v36.Quest then
        u10 = u10 + 1;
        v36.Quest.Name = "BeeBear25_" .. u10;
        v36.Quest.Expiration = Value;
        v36.Quest.Theme = "Xmas";
        v36.Quest.DisplayName = v36.Quest.DisplayName;
    end;

    u9:AddEvent(v36);
    local v37 = {};
    local v38 = {};

    for i, v in pairs({}) do
        v37[i] = v[1];
        v38[i] = v[2];
    end;

    local v39 = {
        Quest = {
            DisplayName = "Stocking Up On Stickers",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 100000000
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1000,
                    Description = "Catch 1,000 Pink Bloom Petals.",
                    Tag = { "Petals", "Caught", "Pink" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 50,
                    Description = "Catch 50 Green Bloom Petals in the Hub Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Hub Field", "Green" }
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Sticker Sprout",
                    Amount = 5,
                    DisplayAsFrom = "Sticker Sprouts"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Stocking",
                    Amount = 5,
                    DisplayAsFrom = "Brown Bear\'s Stockings"
                },
                {
                    Type = "Collect Items",
                    Item = "Snowflake",
                    Amount = 400
                },
                {
                    Type = "Collect Items",
                    Item = "SoftWax",
                    Amount = 20
                },
                {
                    Type = "Collect Items",
                    Item = "Glue",
                    Amount = 10
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 20,
                    Description = "Collect 20 Stickers (without Trading).",
                    Tag = { "Stickers", "AnyReceived" },
                    SubtractTag = { "Stickers", "ReceivedBySource", "Trade" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 3,
                    Description = "Donate 3 Stickers to the Public Sticker Board.",
                    Tag = { "Stickers", "PublicBoardDonos", "All" }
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
                        Amount = 1,
                        Type = { "Flying Brave Bee", "Flying Ninja Bee", "Wobbly Looker Bee", "Shocked Hive Slot", "Round Rascal Bee", "Flying Rad Bee", "Blob Bumble Bee" }
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 300000000
                }, {
                    Category = "Sticker",
                    Type = "Ticket",
                    Amount = 10,
                    OpenMenu = true
                }, {
                    Category = "Eggs",
                    Type = "StickerPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BloomShaker",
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
            Say = {
                "Pollen is splendid, and honey\'s oh so sweet...",
                "But there\'s something else, extra magical, which makes Beesmas complete.",
                "Something everyone asked for. And everyone loves!",
                "Ho ho! Oh yes, something sticky, and scrappy, and doodly, and just so jolly I can barely stand to look at them.",
                "I\'m talking about STICKERS! The real reason everyone plays this beekeeping themed game.",
                "Stick them to your hive to express yourself, in a very limited fashion.",
                "Trade them for Beequips to maximize your profits.",
                "Heck, the Cub Buddies themselves are just elaborate stickers brought to life by honeyday magic! Stickers are everywhere!",
                "They\'re stuck to walls, stuffed into Sticker Sprouts, and even given in exchange for eggs at the Sticker Printer.",
                "And most importantly, they\'re sometimes required for quests. Like this one.",
                "Don\'t worry, though. I\'ll keep it simple. Just a dash of sticker magic to spruce the season up.",
                "And in exchange, we\'ll be able to wrap up yet another [Present] for you to deliver! Ho hoo, sounds fair??"
            }
        },
        Ongoing = {
            Say = { "Some stickers are super valuable, worth a bunch of \"signs\"!", "What are signs? They\'re Star Signs! The stickers representing the astrological symbols.", "Why do Bee Swarm players assign values in signs? Are they weirdly obsessed with semiotics?", "Ho ho hoo! No, I don\'t think so. It just happened. Nobody really knows why!", "Just roll with it!" }
        },
        Finish = {
            Say = { "Marvelous! Merry! I can feel it - the magic of Beesmas emanating off that Sticker you got for me!", "Now - we\'ll just extract that magic very carefully...", "...(clip clip)...", "...(krumple krumple)...", "Now we have to feed the scraps to Puppy Bee...", "...(nom nom nom)...", "Watch as his nose begins to GLOW! Cool!", "And what\'s that, hidden behind his reindeer horns???", "It\'s a [Present]!!! Ho ho! Wow!", "Here, you take it and give it to someone special. You\'ll make their day.", "Then return for an extra special quest... Cause it\'s time to make your CUB BUDDY!" }
        }
    };

    if v39.Quest then
        u10 = u10 + 1;
        v39.Quest.Name = "BeeBear25_" .. u10;
        v39.Quest.Expiration = Value;
        v39.Quest.Theme = "Xmas";
        v39.Quest.DisplayName = v39.Quest.DisplayName;
    end;

    u9:AddEvent(v39);
    local v42 = {
        Quest = {
            DisplayName = "Festive Bee\'s Trial",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 150000000
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "HoneyFromPetals",
                    Amount = 25000000,
                    Description = "Collect 25,000,000 Honey from Bloom Petals."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 100,
                    Description = "Pop 100 Level 8+ Blooms.",
                    Tag = { "Blooms", "DefeatedByLvl", "8" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 250,
                    Description = "Catch 250 Periwinkle Bloom Petals.",
                    Tag = { "Petals", "Caught", "Periwinkle" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 25,
                    Description = "Catch 25 Periwinkle Bloom Petals in the Stump Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Stump Field", "Periwinkle" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 25,
                    Description = "Catch 25 Red Bloom Petals in the Spider Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Spider Field", "Red" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 5,
                    Description = "Catch 5 Merigold Bloom Petals in the Mountain Top Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Mountain Top Field", "Merigold" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Complete Round 15 in the Retro Swarm Challenge.",
                    Tag = { "ClassicEvent", "RoundsCompletions", "15" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 100000,
                    Description = "Deal 100,000 Damage with the Illumina.",
                    Tag = { "DamageDealtBySource", "ClassicIllumina" }
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Red Bomb",
                    Amount = 1000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Festive Gift",
                    Amount = 100,
                    DisplayAsFrom = "Festive Gifts"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Snowbear",
                    Amount = 250,
                    DisplayAsFrom = true
                },
                {
                    Type = "Collect Items",
                    Item = "Micro-Converter",
                    Amount = 10
                },
                {
                    Type = "Collect Items",
                    Item = "Glitter",
                    Amount = 10
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "MeteorsCaught",
                    Amount = 40,
                    Description = "Catch 40 Mythic Meteors."
                },
                {
                    Type = "Catch Falling Beesmas Lights",
                    Amount = 25
                },
                {
                    Type = "Use Toy",
                    Toy = "Honey Wreath",
                    Amount = 3,
                    DescriptionOverride = "Admire Black Bear\'s Honey Wreath 3 times."
                },
                {
                    Type = "Use Toy",
                    Toy = "Gingerbread House",
                    Amount = 3,
                    DescriptionOverride = "Check Mother Bear\'s Gingerbread House 3 times."
                },
                {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 5
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 9
                }
            },

            Rewards = function(p40) -- Line: 1231, Name: Rewards
                local v41 = { {
                        Category = "Honey",
                        Amount = 500000000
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
                        Type = "BloomShaker",
                        Amount = 3,
                        IgnoreCap = true
                    }, {
                        Category = "Eggs",
                        Type = "GingerbreadBear",
                        Amount = 5
                    } };

                if require(game.ReplicatedStorage.ItemPackages).PlayerHas({
                    Category = "CubBuddy",
                    Type = "Black"
                }, p40) then
                    table.insert(v41, {
                        Category = "Sticker",
                        Type = "Cub Buddy Voucher",
                        Amount = 1,
                        OpenMenu = true
                    });

                    return v41;
                end;

                table.insert(v41, {
                    Category = "CubBuddy",
                    Type = "Black",
                    Amount = 1
                });

                return v41;
            end,

            Expiration = Value
        },
        Start = {
            Say = {
                "Look around, little ones! Look at all the cheer we\'ve already spread!",
                "And it\'s all thanks to YOU and your merry bee crew! Ho hooo!",
                "In fact, I think you may have proven yourself worthy for a CUB BUDDY!",
                "...",
                "Oh? What\'s that, Festive Bee?",
                "...(she\'s buzzing in his ear)...",
                "Hmm. You make a good point.",
                "Festive Bee says she\'s just about convinced. But not quite.",
                "You see, she pours hundreds of hours of jolly, joyful labor into each and every one of these cubs.",
                "She stuffs them with fluff, fills them with cogs, and then performs the secret ritual which brings them to life!",
                "It\'s a lot of work! And she doesn\'t want all that to go to waste on just any old beekeeper.",
                "Each Cub Buddy should only be given to one of the chosen HEROES of Beesmas.",
                "And right now, you\'re more of a sidekick. You\'ve spread a lot of cheer, sure. But not, you know, a magically HEROIC amount.",
                "But if you complete this final trial, Festive Bee agrees you will have proven yourself worthy!",
                "Are you ready to complete this ridiculous quest to prove Festive Bee wrong once and for all?",
                "We all want to see you do it! We\'re all rooting for you! And Beesmas itself depends on it.",
                "So go, get out there and make us proud! Or else Festive Bee might just give this Cub Buddy to someone a bit more worthy.",
                "You can live up to our expectations!!! As long as you bee-lieve..."
            }
        },
        Ongoing = {
            Say = { "This Festive Bee is the most magical one of all. That\'s why she gets to wear a Festive Wreath!", "It\'s a special Beequip which teaches her the Festive Mark ability, which grants boosts and gifts to all players!", "If you want a Festive Wreath for YOUR Festive Bee, well, you\'ll need to make this Beesmas truly special.", "We\'ve hidden one in the Festive Gift Box behind Onett\'s Lid Art... But you\'ll need to complete 13 Beesmas decoration quests to unwrap it!", "And no, my quests don\'t count. Keep up, silly! Ho ho ho" }
        },
        Finish = {
            Say = {
                "🎵 Joy to the world! 🎵",
                "🎵 The quest is done! 🎵",
                "🎵 You earned, a Cub, Buddyyyy ~ 🎵",
                "🎵 You caught that stuff, and popped those blooooms 🎵",
                "🎵 And proved yourself finally 🎵",
                "🎵 As worthy to Festive Bee 🎵",
                "🎵 And earned yoursellllf, a Cub Buddy!!! 🎵",
                "Ho ho hooo! Yes, you did it!",
                "Festive Bee is truly impressed, and has deemed you a true hero of Beesmas!",
                "So take this little cub, and add it to your jolly crew!",
                "Cub Buddy will stick with you through thick and thin, trying its best to collect tokens. But don\'t expect too much, it\'s a baby after all.",
                "It\'s mostly there for moral support! Its cuteness will inspire joy year round.",
                "Thank you! You have proven yourself to be Bee Bear\'s most valuable helper.",
                "Keep spreading that cheer! And completing those decoration quests!",
                "And then return to me in a while - when the timing feels right - and we\'ll have some even harder quests for you...",
                "Quests that will reward this year\'s yet-to-be-revealed and exclusive Cub Buddy skin!",
                "What could it be? Ho hooo! That\'s a Bee Bear\'s secret ~"
            }
        }
    };

    if v42.Quest then
        u10 = u10 + 1;
        v42.Quest.Name = "BeeBear25_" .. u10;
        v42.Quest.Expiration = Value;
        v42.Quest.Theme = "Xmas";
        v42.Quest.DisplayName = v42.Quest.DisplayName;
    end;

    u9:AddEvent(v42);
    local v43 = {
        Quest = {
            DisplayName = "Presents For Petal Cub (1/5): Daisies",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Amount = 250000000
                },
                {
                    Type = "Collect Goo",
                    Amount = 50000000
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 14400
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 3000,
                    Description = "Catch 3,000 White Bloom Petals.",
                    Tag = { "Petals", "Caught", "White" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Catch 500 Grey Bloom Petals.",
                    Tag = { "Petals", "Caught", "Grey" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Catch a White Bloom Petal in the Sunflower Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Sunflower Field", "White" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Catch a White Bloom Petal in the Clover Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Clover Field", "White" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Catch a White Bloom Petal in the Strawberry Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Strawberry Field", "White" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Catch a White Bloom Petal in the Mountain Top Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Mountain Top Field", "White" }
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Mark",
                    Amount = 1000
                },
                {
                    Type = "Collect Items",
                    Item = "GingerbreadBear",
                    Amount = 10
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Mondo Chick Blessing BuffStacks",
                    Amount = 50,
                    Description = "Collect 50 Stacks of Mondo Chick Blessing."
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Cub Buddy",
                    Amount = 250,
                    DisplayAsFrom = "Cub Buddy"
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Dandelion Field",
                    Amount = 1
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Cool Breeze BuffStacks",
                    Amount = 1080,
                    Description = "Collect 3 Hours of Cool Breeze from Snowflakes."
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Petal Cub",
                    Pack = {
                        Category = "Sticker",
                        Type = "Small White Daisy",
                        Amount = 1
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1000000000
                }, {
                    Category = "Sticker",
                    Type = "Ticket Voucher",
                    Amount = 1,
                    OpenMenu = true
                }, {
                    Category = "Eggs",
                    Type = "BloomShaker",
                    Amount = 2,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "TropicalDrink",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "WhiteBalloon",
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
            Say = { "Ho ho! You did it, you earned a plain old Cub Buddy!", "Sure, it\'s cute. But what if it could be BEAUTIFUL?", "As beautiful as a blooming flower... Ooooh, wouldn\'t that be splendid?", "Well it can! Through the power of Beesmas, we can yassify your Cub Buddy with pretty pretty petals!", "But it won\'t be easy. If you want this year\'s exclusive [Petal Cub Skin], you\'ll have to complete 5 brutally bloom-centric quests.", "Are you ready to catch even MORE petals? I hope so, because Beesmas depends on it.", "And all the other Honeydays depend on it too. It\'s April, so let\'s save Beester while we\'re at it!", "Catch petals to save Beester and we\'ll give you another [Present] to deliver!", "On your mark, get set, GO!!!!" }
        },
        Ongoing = {
            Say = { "Petal Cub flower fact: A single daisy is actually made of a bunch of tiny flowers called flourets bunched together.", "Every petal is it\'s own flower, and every yellow thingy in the middle is too.", "It\'s like an entire flower swarm - how appropriate! Ho ho ho!" }
        },
        Finish = {
            Say = { "Petal Cub Buddy sure is sweet, but also a bit hard to please.", "We\'ll have to hope these gifts of flower themed stickers will win it over.", "Wonderful work catching all those white petals, by the way!", "Each one you catch spawns 100 [Snowflakes] in a different server. In fact, that\'s where all [Snowflakes] come from.", "If you stopped catching white petals, it would stop snowing altogether, and Beesmas would be impossible to complete.", "Complete 4 more quests, and the [Petal Cub Skin] will be yours!" }
        }
    };

    if v43.Quest then
        u10 = u10 + 1;
        v43.Quest.Name = "BeeBear25_" .. u10;
        v43.Quest.Expiration = Value;
        v43.Quest.Theme = "Xmas";
        v43.Quest.DisplayName = v43.Quest.DisplayName;
    end;

    u9:AddEvent(v43);
    local v44 = {
        Quest = {
            DisplayName = "Presents For Petal Cub (2/5): Forget-Me-Nots",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Amount = 1000000000
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Comforting",
                    Amount = 28800
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 4000,
                    Description = "Catch 4,000 Blue Bloom Petals.",
                    Tag = { "Petals", "Caught", "Blue" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 50,
                    Description = "Catch 50 Cyan Bloom Petals in the Blue Flower Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Blue Flower Field", "Cyan" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Catch a Blue Bloom Petal in the Cactus Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Cactus Field", "Blue" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Catch a Blue Bloom Petal in the Coconut Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Coconut Field", "Blue" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Catch a Blue Bloom Petal in the Stump Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Stump Field", "Blue" }
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Sparkles",
                    Amount = 500,
                    DisplayAsFrom = true
                },
                {
                    Type = "Pop Bubbles",
                    Amount = 2500
                },
                {
                    Type = "Match Pairs",
                    Amount = 50
                },
                {
                    Type = "Collect Items",
                    Item = "BlueExtract",
                    Amount = 50
                },
                {
                    Type = "Collect Items",
                    Item = "Enzymes",
                    Amount = 25
                },
                {
                    Type = "Collect Items",
                    Item = "Whirligig",
                    Amount = 10
                },
                {
                    Type = "Use Toy",
                    Toy = "Snow Machine",
                    Amount = 4,
                    DescriptionOverride = "Use Bucko Bee\'s Snow Machine 4 times."
                },
                {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 7
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Petal Cub",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Waving Townsperson", "Blue Square", "Blowing Leaf", "Small Dandelion" }
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5000000000
                }, {
                    Category = "Sticker",
                    Type = "Ticket Voucher",
                    Amount = 1,
                    OpenMenu = true
                }, {
                    Category = "Eggs",
                    Type = "BloomShaker",
                    Amount = 4,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "LoadedDice",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlackBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Petal Cub is a botany expert. It knows more about flowers than any bee, and flowers are all bees think about.", "Heck, Petal Cub knows more about botany than I do! And I\'m magic!", "Petal Cub taught me that flowers are made of 4 main parts: petals, sepals, pistils, and stamens.", "Petal Cub also taught me that there are sooo many different types of flowers. Daisies, Sunflowers, Roses and, uh...", "This one other type of flower that\'s blue... What\'s it called again?", "Hmm. I forget, ho ho hoo! Why don\'t you go pluck a bunch of Blue petals while I try to remember." }
        },
        Ongoing = {
            Say = { "Petal Cub flower fact: In real life, blue petals are super super rare.", "The blue color actually comes from chemically altering red pigments.", "In fact, they\'re almost as rare as blue petals are in the Coconut Field.", "I\'d guess it\'ll take around 200 Blooms to find a single blue petal in there." }
        },
        Finish = {
            Say = { "🎵 Sending you forget-me-nots 🎵", "🎵 To help you to remember 🎵", "🎵 Baby Bee, forget-me-not 🎵", "🎵 I want you to remember 🎵", "🎵 Sending you forget-me-nots 🎵", "🎵 To help you to remember 🎵", "🎵 Cub Buddy, forget-me-not 🎵", "🎵 I want you to rememberrr ~ 🎵", "Ho hoo! What a great song, thank you Patrice Rushen. Circa 1982. Post-disco.", "OH! And that\'s what the flower was called: Forget-Me-Not!", "Fantastic work out there, little one. You\'re winning over Petal Cub slowly but surely.", "And you\'re making the world more merry while you\'re at it.", "Complete just 3 more quests, and your [Petal Cub Skin] will be ready!" }
        }
    };

    if v44.Quest then
        u10 = u10 + 1;
        v44.Quest.Name = "BeeBear25_" .. u10;
        v44.Quest.Expiration = Value;
        v44.Quest.Theme = "Xmas";
        v44.Quest.DisplayName = v44.Quest.DisplayName;
    end;

    u9:AddEvent(v44);
    local v45 = {
        Quest = {
            DisplayName = "Presents For Petal Cub (3/5): Tulips",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Amount = 5000000000
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 43200
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 3000,
                    Description = "Catch 3,000 Yellow Bloom Petals.",
                    Tag = { "Petals", "Caught", "Yellow" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Catch 500 Pink Bloom Petals.",
                    Tag = { "Petals", "Caught", "Pink" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Catch a Pink Bloom Petal in the Mountain Top Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Mountain Top Field", "Pink" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Catch a Pink Bloom Petal in the Coconut Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Coconut Field", "Pink" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Catch a Pink Bloom Petal in the Pepper Patch.",
                    Tag = { "Petals", "Caught", "InByColor", "Pepper Patch", "Pink" }
                },
                {
                    Type = "Collect Items",
                    Item = "RedExtract",
                    Amount = 50
                },
                {
                    Type = "Collect Items",
                    Item = "Oil",
                    Amount = 50
                },
                {
                    Type = "Collect Items",
                    Item = "Honeysuckle",
                    Amount = 50
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Puffshroom Blessing BuffStacks",
                    Amount = 50,
                    Description = "Collect 50 Stacks of Puffshroom Blessing."
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Sunflower Field",
                    Amount = 1
                },
                {
                    Type = "Catch Falling Beesmas Lights",
                    Amount = 50
                },
                {
                    Type = "Use Toy",
                    Toy = "Honeyday Candles",
                    Amount = 3,
                    DescriptionOverride = "Admire Riley Bee\'s Honeyday Candles 3 times."
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Petal Cub",
                    Pack = {
                        Category = "Sticker",
                        Type = "Small Pink Tulip",
                        Amount = 1
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 25000000000
                }, {
                    Category = "Sticker",
                    Type = "Ticket Voucher",
                    Amount = 1,
                    OpenMenu = true
                }, {
                    Category = "Eggs",
                    Type = "BloomShaker",
                    Amount = 6,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "NectarShowerVial",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PinkBalloon",
                    Amount = 10,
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
            Say = { "I remember the day I first met Petal Cub.", "Reindeer Puppy Bee and I were playing fetch in the Tulip Field when all of a sudden, it popped out of a Bloom!", "I remember Petal Cub\'s first words: \"Flowers use visual, olfactory, and tactile cues to guide pollinator species. Cues we perceive as emergent beauty!\"", "It was a Beesmas miracle!! But ever since, I\'ve been trying to find a home for Petal Cub. My crew is already too big...", "But this delicate cub requires special care. It can\'t be overwatered, and it requires plenty of sunlight.", "That\'s why we\'re training you with these extra challenging Petal-themed quests.", "Complete just 3 more, and I\'ll feel good rehoming Petal Cub with you and your bees." }
        },
        Ongoing = {
            Say = { "Petal Cub flower fact: In the 1600s, a single tulip bulb could cost more than an entire house!", "Instead of crypto or stocks, people were investing in flowers!", "Tulips were truly the Cub Buddy skins of their time." }
        },
        Finish = {
            Say = { "Marvelous! You tip-toed through the tulips and caught thousands of Petals without even losing your mind!", "For that, you\'ve earned a very special gift. No, not the [Petal Cub Skin]...", "It\'s another [Present]! You know the drill - deliver this to an NPC to make their Beesmas/Beester extra special!", "After that, return for the last 2 of my quests. The [Petal Cub Skin] is nearly yours!" }
        }
    };

    if v45.Quest then
        u10 = u10 + 1;
        v45.Quest.Name = "BeeBear25_" .. u10;
        v45.Quest.Expiration = Value;
        v45.Quest.Theme = "Xmas";
        v45.Quest.DisplayName = v45.Quest.DisplayName;
    end;

    u9:AddEvent(v45);
    local v46 = {
        Quest = {
            DisplayName = "Presents For Petal Cub (4/5): Lilacs",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Amount = 10000000000
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "HoneyFromPetals",
                    Amount = 500000000,
                    Description = "Collect 500,000,000 Honey from Bloom Petals."
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 57600
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 2000,
                    Description = "Catch 2,000 Violet Bloom Petals.",
                    Tag = { "Petals", "Caught", "Violet" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Catch 500 Green Bloom Petals.",
                    Tag = { "Petals", "Caught", "Green" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Catch a Violet Bloom Petal in the Bamboo Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Bamboo Field", "Violet" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Catch a Violet Bloom Petal in the Pineapple Patch.",
                    Tag = { "Petals", "Caught", "InByColor", "Pineapple Patch", "Violet" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Catch a Violet Bloom Petal in the Stump Field.",
                    Tag = { "Petals", "Caught", "InByColor", "Stump Field", "Violet" }
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Melody",
                    Amount = 250
                },
                {
                    Type = "Catch Falling Coconuts",
                    Amount = 250
                },
                {
                    Type = "Collect Items",
                    Item = "Neonberry",
                    Amount = 50
                },
                {
                    Type = "Collect Items",
                    Item = "PurplePotion",
                    Amount = 25
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 25
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RoboPartiesCompleted",
                    Amount = 25,
                    Description = "Help Complete 25 Robo Parties."
                },
                {
                    Type = "Use Toy",
                    Toy = "Onett\'s Lid Art",
                    Amount = 2,
                    DescriptionOverride = "Gander at Onett\'s Lid Art 2 times."
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Petal Cub",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Purple 4-Point Flower", "Precise Eye", "Purple Fleuron", "Prism Painting", "Banana Painting" }
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000000000
                }, {
                    Category = "Sticker",
                    Type = "Ticket Voucher",
                    Amount = 1,
                    OpenMenu = true
                }, {
                    Category = "Eggs",
                    Type = "BloomShaker",
                    Amount = 8,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "FestiveBean",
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
            Say = {
                "Beesmas is all about celebrating bees, obviously. But when you really think about it, it\'s about celebrating flowers too!",
                "Ho hoo, oh yes! The bees and the flowers go hand in hand. They are an inseperable duo!",
                "Flowers attract the bees and grant them the special presents of nectar and pollen.",
                "In return, the bees grant the flowering plants the greatest gift of alll: the magic of pollination - OF REPRODUCTION ITSELF!",
                "It\'s the perfect exchange of gifts. And giving gifts is what the honeydays are all about!",
                "Do you get it now?? Do you see why petals are so important this Beesmas?",
                "It\'s because without PETALS, the BEES wouldn\'t even know where to go. They\'d be lost. We\'d all be lost.",
                "This entire mountain, this entire game, can only exist thanks to the magical guidance of FLOWERS and their PETALS.",
                "So we need MORE petals. MOOOOORE PETALS!!!",
                "Festive Bee, tell the factory to ramp up [Bloom Shaker] production to maximum overdrive!",
                "And you, beekeeper - get back out there and start catching if you ever want that [Petal Cub Skin]!"
            }
        },
        Ongoing = {
            Say = { "Petal Cub flower fact: A lilac bush can live for HUNDREDS of years.", "Some lilac bushes are nearly as old as I am! Now that\'s magic!!!" }
        },
        Finish = {
            Say = { "🎵 I don\'t want a lot of Beesmas...🎵", "🎵 There is just one thing I need 🎵", "🎵 I don\'t care about the [Ornaments] 🎵", "🎵 Hanging on the Beesmas Tree... 🎵", "🎵 Pollen quests are quite alright 🎵", "🎵 But they just don\'t hit as right 🎵", "🎵 As catching petals dOOoo... 🎵", "🎵 All I want for Beesmas, is BLOOMS!!  🎵", "And I got them, ho hoo! Thanks to the work of you and your bees!", "Your work out there was simply MAGICAL! There\'s no other way to explain it.", "And that magic inspired Festive Bee to finish this: a [Present]!", "That\'s the last [Present] my jolly crew and I will grant you this Beesmas...", "But we\'ve one more gift to give you, the most wonderful gift of all. The [Petal Cub Skin]!", "Complete just one more quest to save Beesmas and earn the most precious Cub Skin we\'ve concocted yet." }
        }
    };

    if v46.Quest then
        u10 = u10 + 1;
        v46.Quest.Name = "BeeBear25_" .. u10;
        v46.Quest.Expiration = Value;
        v46.Quest.Theme = "Xmas";
        v46.Quest.DisplayName = v46.Quest.DisplayName;
    end;

    u9:AddEvent(v46);
    local v47 = {
        Quest = {
            DisplayName = "Presents For Petal Cub (5/5): The Final Bouquet",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Amount = 25000000000
                },
                {
                    Type = "Collect Nectar",
                    Amount = 172800
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "FlowersPollinated",
                    Amount = 2500,
                    Description = "Pollinate 2,500 Flowers."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Pop 500 Level 10+ Blooms.",
                    Tag = { "Blooms", "DefeatedByLvl", "10" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1000,
                    Description = "Catch 1,000 Petals in the Hub Field.",
                    Tag = { "Petals", "Caught", "In", "Hub Field" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Catch 500 Red Bloom Petals.",
                    Tag = { "Petals", "Caught", "Red" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Catch 500 White Bloom Petals.",
                    Tag = { "Petals", "Caught", "White" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Catch 500 Blue Bloom Petals.",
                    Tag = { "Petals", "Caught", "Blue" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Catch 500 Yellow Bloom Petals.",
                    Tag = { "Petals", "Caught", "Yellow" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Catch 500 Merigold Bloom Petals.",
                    Tag = { "Petals", "Caught", "Merigold" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Catch 500 Green Bloom Petals.",
                    Tag = { "Petals", "Caught", "Green" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Catch 500 Pink Bloom Petals.",
                    Tag = { "Petals", "Caught", "Pink" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Catch 500 Violet Bloom Petals.",
                    Tag = { "Petals", "Caught", "Violet" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Catch 500 Cyan Bloom Petals.",
                    Tag = { "Petals", "Caught", "Cyan" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Catch 500 Periwinkle Bloom Petals.",
                    Tag = { "Petals", "Caught", "Periwinkle" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Catch 500 Scarlet Bloom Petals.",
                    Tag = { "Petals", "Caught", "Scarlet" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Catch 500 Grey Bloom Petals.",
                    Tag = { "Petals", "Caught", "Grey" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Catch 500 Black Bloom Petals.",
                    Tag = { "Petals", "Caught", "Black" }
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Brick Bloom",
                    Amount = 1000,
                    DisplayAsFrom = "Brick Blooms"
                },
                {
                    Type = "Share Jelly Beans",
                    Amount = 250
                },
                {
                    Type = "Collect Items",
                    Item = "Bitterberry",
                    Amount = 250
                },
                {
                    Type = "Collect Items",
                    Item = "HardWax",
                    Amount = 50
                },
                {
                    Type = "Collect Items",
                    Item = "GingerbreadBear",
                    Amount = 25
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "FieldBoostStacks",
                    Amount = 500,
                    Description = "Apply 500 Stacks of Field Boosts."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Mountain Top Field Boost BuffStacks",
                    Amount = 10,
                    Description = "Boost the Mountain Top Field 10 times."
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Epic",
                    Zone = "Rose Field",
                    Amount = 1
                },
                {
                    Type = "Purchase Bee Bear\'s Catalog Items",
                    Amount = 9
                },
                {
                    Type = "Complete Robo Party Rank",
                    Amount = 18
                },
                {
                    Type = "Use Toy",
                    Toy = "Samovar",
                    Amount = 4,
                    DescriptionOverride = "Use Dapper Bear\'s Samovar 4 times."
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 12
                },
                {
                    Type = "Give Presents",
                    Amount = 10
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Petal Cub",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Diamond Trim", "Cyan Decorative Border", "Diamond Cluster", "Yellow Swirled Marble", "Blue And Green Marble", "Orange Swirled Marble" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Petal Cub",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Small Tickseed" }
                    }
                }
            },

            OnComplete = function() -- Line: 1691, Name: OnComplete
                return require(game.ServerStorage.GameEffectsServer).Run({
                    Type = "NightBell",
                    PlayerName = "Bee Bear"
                });
            end,

            Rewards = { {
                    Category = "Honey",
                    Amount = 250000000000
                }, {
                    Category = "Sticker",
                    Type = "Ticket Voucher",
                    Amount = 1,
                    OpenMenu = true
                }, {
                    Category = "Eggs",
                    Type = "BloomShaker",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Sticker",
                    Type = "Ticket",
                    Amount = 250,
                    OpenMenu = true
                }, {
                    Category = "Eggs",
                    Type = "FestivePlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "FestiveBean",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SuperSmoothie",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Sticker",
                    Type = "Petal Cub Skin",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Look around us, little ones! Look at how fantastically festive every inch of the map has become!", "Ho hoo! Yes, we\'ve really outdone ourselves this very long Beesmas.", "And that\'s all thanks to YOU and your petal catching dedication!", "In fact, I think you\'ve nearly proven yourself as worthy of caring for a Petal Cub.", "But not just yet.", "It\'s time for our last quest... the merriest mission of all...", "Let\'s assemble a grand Beesmas bouquet, by catching a bunch of EVERY type of petal!", "Only then will you earn your [Petal Cub Skin], and Beesmas will be saved!!", "We\'re so so close, don\'t lose hope now!", "Let\'s finalize the festivities, and move on with our year!", "Goood luuck little one!" }
        },
        Ongoing = {
            Say = { "Petal Cub flower fact: Bees can see super secret hidden patterns on flowers that us bears and beekeepers are blind to.", "These patterns are only visible through ultraviolet light. They help guide the bees to the sweet stuff in the middle.", "That\'s why we\'d never be able to collect as much nectar or pollen as our precious bees can.", "All the more reason to celebrate them! Ho ho!" }
        },
        Finish = {
            Say = { "GATHER ROUND FESTIVE BEE, PUPPY BEE, CUB BUDDIES TOO!", "Take a look at all those PETALS! Our Beesmas dreams have come true!", "Every bee, bear, and buddy is brimming with cheer.", "Because the end of our questing is finally here!", "So thank you, little one, for all you have done.", "You and your bees sure know festive fun!", "You funded my magic, through catalog spend.", "And popped every bloom needed until the very end.", "So take this dear Petal Cub, and treat it just right.", "Merry Beesmas to ALL, and to ALL a good night!" }
        }
    };

    if v47.Quest then
        u10 = u10 + 1;
        v47.Quest.Name = "BeeBear25_" .. u10;
        v47.Quest.Expiration = Value;
        v47.Quest.Theme = "Xmas";
        v47.Quest.DisplayName = v47.Quest.DisplayName;
    end;

    u9:AddEvent(v47);
    u9:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "My Festive Bee and I can move so fast, that it appears like we\'re still standing here when we\'re actually not.", "We\'re just popping in every other millisecond to keep things looking festive!", "Ho ho ho! I\'m delivering thousands of gifts as we speak.", "That\'s the power of Beesmas! As long as you beelieve." }
        }
    });
end;