-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 2, Name: init
    require(game.ReplicatedStorage.Quests.Beesmas2026Quests).InitScienceBear(u1);
    u1:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "BrokenDrive",
                        Amount = 1
                    } }
            } },
        Quest = {
            Name = "GetWhiteDrive",
            DisplayName = "Repairing The White Drive",
            Tasks = { {
                    Type = "Have Total",
                    Amount = 268435456,
                    Description = "Reach 268,435,456 Total White Pollen Collected.",
                    Tag = { "Pollen", "Colors", "White" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 16777216,
                    Description = "Collect 16,777,216 Pollen with the Spark Staff.",
                    Tag = { "Pollen", "ByTag", "Spark Staff" }
                }, {
                    Type = "Collect Tokens",
                    Tag = "Mark",
                    Amount = 512
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 256,
                    Description = "Chase 256 Fireflies.",
                    Tag = { "Happenings", "ChasedFireflies" }
                }, {
                    Type = "Use Toy",
                    Toy = "Field Booster",
                    Amount = 4
                }, {
                    Type = "Have Items",
                    Item = "SoftWax",
                    Amount = 12
                }, {
                    Type = "Have Items",
                    Item = "Micro-Converter",
                    Amount = 4
                }, {
                    Type = "Have Items",
                    Item = "Glue",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 67108864
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "AtomicTreat",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "WhiteBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "WhiteDrive",
                    Amount = 1,
                    IgnoreCap = true
                } },

            OnComplete = function(p2) -- Line: 38, Name: OnComplete
                require(game.ServerStorage.PlayerTools).TakeItems(p2, { {
                        Category = "Eggs",
                        Type = "BrokenDrive",
                        Amount = 1,
                        Alert = true
                    }, {
                        Category = "Eggs",
                        Type = "SoftWax",
                        Amount = 12,
                        Alert = true
                    }, {
                        Category = "Eggs",
                        Type = "Micro-Converter",
                        Amount = 4,
                        Alert = true
                    }, {
                        Category = "Eggs",
                        Type = "Glue",
                        Amount = 1,
                        Alert = true
                    } });
            end
        },
        Start = {
            Say = { "A [Broken Drive]? Peculiar...", "I\'ve been doing research on the strange Robo Bear near the Rose Field.", "It seems to be a machine designed to challenge beekeepers with advanced challenges.", "If my findings are correct, that [Broken Drive] might be essential for its operation!", "And with your help, I think I can repair the drive into a [White Drive]!", "I\'ll need you to gather some resources, and charge it up with a few activities.", "If we fix the [White Drive], we\'ll be one step closer to activating the Robo Bear!", "I\'m curious to see what kind of intelligence an artificial bear could possess..." }
        },
        Finish = {
            Say = { "This is everything I need to repair the [Broken Drive]!", "Just a moment...", "...(clink clank)...", "Success! We\'ve restored the [Broken Drive] into a [White Drive]!", "With this, we\'re one step closer to repairing the Robo Bear.", "But there are 3 other Drives necessary for its operation...", "And unfortunately, I don\'t have any leads. Perhaps try talking to the other bears?", "They may have clues regarding the location of the other Drives.", "Imagine: a mechanical bear with all the capabilities of a biological one.", "A robot that can think... Could such a thing really be possible?", "If so, the limits of technology are pushing beyond our wildest imagination." }
        }
    });
    u1:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = { {
                Type = "Completed Quests",
                Quests = { "GetWhiteDrive", "GetRedDrive", "GetBlueDrive" }
            } },
        Quest = {
            Name = "GetGlitchedDrive",
            DisplayName = "Corrupting The Glitched Drive",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Duped Ability",
                    Amount = 1024
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 134217728,
                    Description = "Collect 134,217,728 Pollen with Bombs.",
                    Tag = { "Pollen", "ByTag", "Bomb" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 67108864,
                    Description = "Collect 67,108,864 Pollen with Porcelain Dipper Beams.",
                    Tag = { "Pollen", "ByTag", "Porcelain Dipper Ability" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 33554432,
                    Description = "Collect 33,554,432 Pollen with the Spark Staff.",
                    Tag = { "Pollen", "ByTag", "Spark Staff" }
                }, {
                    Type = "Craft Ingredients",
                    Amount = 128
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Tunnel Bear",
                    Amount = 2
                }, {
                    Type = "Have Items",
                    Item = "HardWax",
                    Amount = 12
                }, {
                    Type = "Have Items",
                    Item = "Micro-Converter",
                    Amount = 8
                }, {
                    Type = "Have Items",
                    Item = "Glue",
                    Amount = 4
                } },

            OnComplete = function(p3) -- Line: 115, Name: OnComplete
                require(game.ServerStorage.PlayerTools).TakeItems(p3, { {
                        Category = "Eggs",
                        Type = "HardWax",
                        Amount = 12,
                        Alert = true
                    }, {
                        Category = "Eggs",
                        Type = "Micro-Converter",
                        Amount = 8,
                        Alert = true
                    }, {
                        Category = "Eggs",
                        Type = "Glue",
                        Amount = 4,
                        Alert = true
                    } });
            end,

            Rewards = { {
                    Category = "Honey",
                    Amount = 268435456
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 50
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "SuperSmoothie",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "GlitchedDrive",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = {
                "Ah, I see you\'ve aquired the [Red Drive] and [Blue Drive]!",
                "With these, we\'re almost ready to repair the Robo Bear.",
                "But if my calculations are correct, there\'s still one more drive to go:",
                "The [Glitched Drive]!",
                "While you were busy, I\'ve been researching how we might be able to construct one.",
                "I\'ve rigged together a device that produces strange effects on random flower fields...",
                "It seems to corrupt their data somehow, in a way that could be very beneficial to honeymaking.",
                "You see, when you collect an ability token on a field that\'s glitching out or corrupting...",
                "There is a chance that the token might duplicate!",
                "The duplicated tokens will hover over the field.",
                "Unlike regular ability tokens, these must be collected by standing beneath them for 1 second.",
                "For this quest, I\'ll try to glitch out and corrupt the fields.",
                "When I do, I\'ll let you know which field has been affected.",
                "It\'ll be your job to collect duplicated ability tokens on those fields.",
                "With enough duped tokens and a few other materials, I believe I\'ll be able to construct a [Glitched Drive]!",
                "Let\'s get to work."
            }
        },
        Finish = {
            Say = { "Fantastic! This is all I need to construct the [Glitched Drive].", "And just in time too, my field corrupting device seems to be giving out...", "Let me solder this all together. Just a moment.", "...(zzzzip zap)...", "...(clink clank)...", "Success! The [Glitched Drive] is complete!", "And with that, we\'ve obtained all 4 drives necessary to repair Robo Bear.", "I\'m incredibly curious to see what such a seemingly sophisticated device has in store for us.", "Is it a new virtual companion? An automated quest line generator? Maybe even an artifical general intelligence!", "Take these drives to Robo Bear and lets find out. The assembly process shouldn\'t be too complicated." }
        }
    });
    local Value = game.ReplicatedStorage.Xmas2019Deadline.Value;
    u1:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "Science Bear\'s Ornament",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 150000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 25,
                    DisplayAsFrom = true
                }, {
                    Type = "Match Pairs",
                    Amount = 1
                }, {
                    Type = "Earn Badges",
                    Set = "Playtime",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 122519
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 1
                }, {
                    Category = "Ornament",
                    Type = "Conical Flask"
                } },
            Expiration = Value
        },
        Start = {
            Say = { "It\'s my responsibilty to string up the lights each Beesmas.", "This year I went a little extra. I programmed them to twinkle!", "Another great example of technology brightening up our lives.", "Anyways, it\'s also my responsibility to make an [Ornament] for the tree.", "Well, our responsibility. Here\'s what you\'ll need to do:", "Collect 150,000 Pollen from white flowers...", "Collect 25 Tokens from Sprouts...", "Match 1 Pair in Memory Match...", "And earn the 1st Playtime Badge!" }
        },
        Finish = {
            Say = { "Fascinating! So there are at leas-", "Wait a second. You\'re not here for science.", "You\'re ready to complete the [Ornament]! One moment.", "...(Snip snip snip)...", "...(Knock knock knock)...", "Eureka! The [Conical Flask Ornament]!", "It represents all the science that makes Beesmas possible,", "From lighting up the trees, to creating consumer-safe materials for toys.", "With this on the Beesmas Tree, you\'ll receive the following boosts:", "+10% Capacity", "+50% Convert Rate while at the Hive", "And x1.25 Pollen from the Pineapple Patch.", "Now if you\'ll excuse me, I\'ve got to get back to my research.", "I\'m trying to figure out how Bee Bear is animating those Cub Buddies...", "They\'re just robots, you know. But they\'re so lifelike, it\'s uncanny!" }
        }
    });
    local Value2 = game.ReplicatedStorage.EggHuntDeadline.Value;
    u1:AddOverrideEvent({
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value2
            }
        },
        Quest = {
            Name = "Egg Hunt: Science Bear",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 8000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Spider Field",
                    Amount = 4000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 2000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 100
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 16000
                }, {
                    Category = "Eggs",
                    Type = "MarshmallowBee",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 50
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5
                } },
            Expiration = Value2
        },
        Start = {
            Say = { "The tradition of hunting eggs in ROBLOX has a long history.", "It started all the way back in the distant year of 2008.", "Back then, eggs would drop from the sky and players would scramble to collect them.", "Over time, the Egg Hunt became a more structured event, far more fleshed out.", "Last year, for example, there was an elaborate exploration based platforming game...", "With pretty complex movement controls, and many intricate worlds to explore!", "This year, we have the pleasure of being a part of a collective Egg Hunt effort,", "In which different games across ROBLOX provide small challenges, each rewarding a unique egg!", "Here on the mountain, we\'re giving ours away in exchange for 3 [Marshmallow Bees].", "And if you complete this simple quest, I\'ve got one for you!", "Collect 8,000 pollen from the Pineapple Patch...", "Collect 4,000 pollen from the Spider Field...", "Collect 2,000 pollen from the Clover Field...", "And collect 100 Honey Tokens!" }
        },
        Ongoing = {
            Say = { "ROBLOX is unique in all that it combines.", "It\'s at once a game engine, game platform, and social media network.", "It\'s this unique combination that makes events like this year\'s Egg Hunt possible.", "Collect 8,000 pollen from the Pineapple Patch...", "Collect 4,000 pollen from the Spider Field...", "Collect 2,000 pollen from the Clover Field...", "And collect 100 Honey Tokens!" }
        },
        Finish = {
            Say = { "The history of ROBLOX\'s Egg Hunts is fascinating,", "And reflects this history of ROBLOX as a whole.", "As it evolved from a simpler sandbox building game with a focus on physics simulation,", "Into the prominent gaming and social media platform we know today,", "The Egg Hunts became more polished and larger in scope as well!", "This year\'s collective Egg Hunt highlights many different player made games,", "Reinforcing the idea of ROBLOX as a versatile engine, with a diverse community of developers.", "In theory at least, heh! Good work. These are for you." }
        }
    });
    local Quests = require(game.ReplicatedStorage.Quests);
    local u4 = 0;

    local function addScienceQuest(p5) -- Line: 340
        -- upvalues: u4 (ref), Quests (copy), u1 (copy)
        local Honey = p5.Honey;
        p5.Honey = nil;
        local Tickets = p5.Tickets;
        p5.Tickets = nil;

        if p5.Ongoing == nil then
            p5.Ongoing = { "Each new experiment I do becomes more complex.", "As a result, they\'ll require more research from you!", "Here\'s the research I need from you this time:" };
        end;

        p5.Start = {
            Say = p5.Start
        };
        p5.Ongoing = {
            Say = p5.Ongoing
        };
        local Quest = p5.Quest;
        local v6 = u4 + 5;
        u4 = u4 + 1;

        for _, v in ipairs(Quest.Tasks) do
            local v7 = Quests:GetTaskTypes()[v.Type];

            if not v7 then
                error("no task type: " .. v.Type);
            end;

            local v8 = v7.Description(v) .. "..";
            table.insert(p5.Start.Say, v8);
            table.insert(p5.Ongoing.Say, v8);
        end;

        table.insert(Quest.Tasks, 1, {
            Type = "Discover Bees",
            Amount = v6
        });
        table.insert(p5.Start.Say, "And, most importantly...");
        table.insert(p5.Start.Say, "Discover " .. v6 .. " types of bees!");
        table.insert(p5.Start.Say, "Report back when your research is complete.");
        table.insert(p5.Ongoing.Say, "And discover " .. v6 .. " types of bees!");
        local v9 = {
            "Fascinating! So there are at least " .. v6 .. " types of bees!",
            "By studying these, I believe I can unlock some potential in your swarm!",
            "Hmm...",
            "...(thinking)...",
            "AH HA! There we go!",
            "From here on out, your bees will be able to convert 25% more pollen to honey at a time.",
            "That brings the conversion efficiency bonus to " .. u4 * 25 + 100 - 100 .. "%!"
        };

        if p5.EndBlurb then
            table.insert(v9, 2, p5.EndBlurb);
        end;

        if p5.EndText then
            for _, v in ipairs(p5.EndText) do
                table.insert(v9, v);
            end;

            p5.EndText = nil;
        else
            table.insert(v9, "Report back to me when you\'re ready to do more research.");
        end;

        p5.Finish = {
            Say = v9
        };
        p5.EndBlurb = nil;
        Quest.Rewards = {
            {
                Category = "Honey",
                Amount = Honey
            },
            {
                Category = "Buff",
                Type = "Science Enhancement"
            }
        };

        if Tickets then
            table.insert(Quest.Rewards, {
                Category = "Eggs",
                Type = "Ticket",
                Amount = Tickets
            });
        end;

        if p5.BonusRewards then
            for _, v in ipairs(p5.BonusRewards) do
                table.insert(Quest.Rewards, v);
            end;

            p5.BonusRewards = nil;
        end;

        u1:AddEvent(p5);
    end;

    addScienceQuest({
        EndBlurb = "And each one seems to work and behave a bit differently.",
        Honey = 31415,
        Quest = {
            Name = "Preliminary Research",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 20000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Strawberry Field",
                    Amount = 10000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 10000
                } }
        },
        Start = { "Science.", "What\'s so great about science?", "Science gives us techonology.", "Technology leads to efficiency.", "And efficiency means more honey faster!", "By studying different types of bees...", "I believe we can gain insights into how they work,", "And use those insights to increase their productivity!", "If you help me by doing some research, I\'ll enhance your bee swarm!", "Here\'s what you\'ll need to do:" },
        Ongoing = { "There are two ways to discover new bees:", "1) Hatching eggs.", "Basic Eggs have a small chance of hatching into special types.", "But Silver, Gold, and Diamond Eggs ALWAYS hatch into special types.", "2) Royal Jelly.", "Jelly transforms your existing bees into different Rare, Epic, or Legendary types.", "Here\'s what I\'ll need to enhance your bees:" }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some very interesting notes on the behaviors of beetles.",
        Honey = 47807,
        Quest = {
            Name = "Biology Study",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 30000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 20000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 8
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 8
                } }
        },
        Start = { "Biology is the science that studies life.", "It helps us understand how all living things work!", "That includes bees, bears, and even flowers.", "Zoology is a branch of biology that studies animals...", "Entomology is a branch of zoology that studies insects...", "And melittology is a branch of entomology that studies bees!", "I use many branches of biology in my studies.", "But they all relate to honey making somehow!", "Here\'s what I need for my next experiment:" },
        Ongoing = { "Each new experiment I do becomes more complex.", "As a result, they\'ll require more research from you!", "Here\'s what I need:" }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some nice notes on the symbiosis between Mantises and Rhino Beetles.",
        Honey = 57721,
        Quest = {
            Name = "Proving The Hypothesis",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 35000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 35000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 3
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 9
                } }
        },
        Start = { "Scientific method allows us to realiably test things.", "By systematically observing and measuring things...", "We can see if my hypothesis is correct.", "My hypothosis is that if you do the following,", "I can enhance your bees!" }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some valuable notes on how bees pollinate different types of flowers.",
        Honey = 79861,
        Quest = {
            Name = "Bear Botany",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Amount = 25000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Sunflower Field",
                    Amount = 25000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 25000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 2
                } }
        },
        Start = { "Bees and flowers go hand in hand.", "The flowers provide bees with nectar and the bees pollinate the flowers.", "Without bees, the flowers wouldn\'t be able to reproduce...", "And without flowers, the bees wouldn\'t be able to make honey!", "For our next project, we\'ll be doing some botany.", "Botany is the science of plants.", "I believe if we learn more about the flowers themselves,", "I\'ll be able to unlock more potential in your bees!", "Here\'s what we\'ll need:" },
        Ongoing = { "In the real world, a single bee can visit up to 5,000 flowers in a single day!", "There\'s a reason for the saying \"Busy as a bee\".", "You should be pretty busy yourself, taking care of all this:" }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some interesting notes comparing animal, plant, and fungi cells.",
        Honey = 90107,
        Quest = {
            Name = "Kingdom Collection",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 75000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 35000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 2
                } }
        },
        Start = { "Bears aren\'t so different from bees.", "We\'re related as members of the animal kingdom.", "That also includes you!", "Flowers and trees, well those are obviously plants.", "But mushrooms, those are fungi, an entirely different kingdom.", "The biological classifications of things are not always obvious.", "To get a true understanding, we need to look closer!", "Our next project involves collecting samples from all three of those kingdoms." },
        Ongoing = { "Animals, plants, fungi...", "Bateria and protists...", "Each kingdom evolved differently, but they\'re all successful in their own ways.", "Here\'s what I need:" }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some fascinating notes on different defensive adaptations.",
        Honey = 104693,
        Quest = {
            Name = "Defensive Adaptations",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Amount = 60000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Rose Field",
                    Amount = 60000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Scorpion",
                    Amount = 4
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 6
                } }
        },
        Start = { "When the hive\'s threatened, bees are quick to attack.", "Swarming and stinging intruders, that\'s their means of defense.", "All living things have had to adapt to survive.", "Us bears, we grew big and strong.", "Or intelligent in my case.", "All the creatures on this mountain took a different approach!", "Even the plants... let\'s take a closer look:" },
        Ongoing = { "Self-preservation isn\'t always about being strong.", "Being fast or smart can work just as well!", "Here\'s what we\'ll need for the next enhancement:" }
    });
    addScienceQuest({
        EndBlurb = "And some interesting notes on the benefits of multitasking.",
        Honey = 141421,
        Quest = {
            Name = "Benefits of Technology",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 75000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pine Tree Forest",
                    Amount = 75000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 2
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 1
                } }
        },
        Start = { "What was life like before science?", "In some ways, slow and predictable...", "And in others, dangerous and cruel!", "Without efficient scoopers, a single drought could wipe out our entire honey supply.", "Without advanced pollen containers, we spent all day walking between the field and the hive.", "Without cannons and slingshots,", "We had to fight our way through the fields just to go to the store!", "It\'s thanks to technology that we no longer live at the mercy of nature.", "Contribute to science and make life easier!" }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some invaluable notes on the properties of spider silk.",
        Honey = 153623,
        Quest = {
            Name = "Spider Study",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 120000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 4
                } }
        },
        Start = { "There\'s invaluable information to be obtained by observing nature.", "Many of the problems we face in the fields of science and technology...", "Have already been solved by plants and animals!", "Today, I\'m curious about spiders.", "I believe by observing how they move and build those complex webs...", "I\'ll be able to enhance your bee swarm!", "But I\'m too busy to go down there myself, I\'ll need your help:" },
        Ongoing = { "The silk spiders build their webs with is remarkable.", "It\'s lightweight, but strong - able to trap very large bugs!", "I suspect we could engineer an even better pollen container using it.", "Anyways, hows the research coming along? This is what I need:" }
    });
    addScienceQuest({
        EndBlurb = "Ah, and a deeper comparison between roses and dandelions.",
        Honey = 160669,
        Quest = {
            Name = "Roses And Weeds",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Rose Field",
                    Amount = 100000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Amount = 30000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 10
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 1
                } }
        },
        Start = { "I consider myself to be a practical and rational bear.", "In line with that, I\'ve always found some things funny...", "For example, how roses are considered so beautiful,", "While dandelions are considered unsightly weeds.", "Do you think if dandelions were as hard to grow as roses,", "And roses grew as easily as dandelions, it would be the other way around?", "Let\'s take a closer look at both:" },
        Ongoing = { "Things like tastes and what people find pretty are not easy to explain with science.", "But it\'s possible! Here\'s what we\'ll need:" }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some detailed notes on common traits shared by blue stuff.",
        Honey = 161803,
        Quest = {
            Name = "Blue Review",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pine Tree Forest",
                    Amount = 115000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 35000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 12
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 8
                } }
        },
        Start = { "Are there innate properties uniting all things blue?", "We know that blue bees work more efficiently in fields of blue flowers...", "And that blue Rhino Beetles tend to thrive in blue fields...", "Our intuition tells us that they must be bound by some underlying property.", "Something special about blue!", "But we can\'t just trust our intuition, we have to investigate scientifically.", "There might just be something special about blue that can enhance your bees!" }
    });
    addScienceQuest({
        Honey = 173205,
        Quest = {
            Name = "Ongoing Progress",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 125000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Strawberry Field",
                    Amount = 65000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Amount = 65000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Scorpion",
                    Amount = 3
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 3
                } }
        },
        Start = { "As technology becomes more advanced, we\'re able to learn more in ever shorter periods of time.", "Each scientific breakthrough leads to countless others.", "But no matter how advanced our tools get, it\'s up to us to utilize them.", "And to do that, we\'ve got to stay curious and continue to ask questions.", "There\'s no end to science, because we\'ve always got more to learn!", "More specifically, we can always discover new ways to enhance your bees!", "Ready for the next experiment?" }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some intriguing notes comparing and contrasting red and blue specimens.",
        Honey = 229558,
        Tickets = 1,
        Quest = {
            Name = "Red / Blue Duality",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 240000
                }, {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 240000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 240000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Red Boost",
                    Amount = 100
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blue Boost",
                    Amount = 100
                } }
        },
        Start = { "Many things on this mountain are divided into groups, one red and one blue.", "They may look different, but they\'re actually quite similar.", "There are red and blue flowers, red and blue bees,", "And red and blue varieties of both \"Bomb\" and \"Boost\" Ability Tokens.", "What could have led to this parallelism?", "Are red and blue diametrically opposed? Perhaps they depend on each other?", "Let\'s tackle these questions with our next experiment:" }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some important notes on the computational limitations of your bees.",
        Honey = 271828,
        Tickets = 2,
        Quest = {
            Name = "Costs Of Computation",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 422000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Spider Field",
                    Amount = 244000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 16
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Scorpion",
                    Amount = 8
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 2
                } }
        },
        Start = { "In the real world, hives can contain tens of thousands of bees!", "Simulating that many bees, however, would probably crash the servers...", "Each bee requires processing power to allow it to think and move.", "That\'s why theres a limit to maximum size of hives in this game!", "But that number is plenty big enough for us to do some serious research.", "Let\'s get back to it:" }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some interesting notes on the mechanics behind plant pollination.",
        Honey = 335988,
        Tickets = 3,
        Quest = {
            Name = "Pollination Practice",
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 870000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 435000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 13
                } }
        },
        Start = { "Speaking of the real world, out there bees produce honey out of nectar instead of pollen.", "But real bees still collect pollen! And that plays a vital role in plant reproduction.", "As bees travel from flower to flower, they collect pollen on their bodies and transfer it between plants.", "This pollinates the plants, allowing them to produce fruits and seeds.", "Many plants depend on bees specifically to pollinate them.", "Because of this, bees are vital for the survival of entire ecosystems!", "This includes your bees. Let\'s put them back to work." }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some revealing notes on the optimal ratio of different Ability Token producing bees.",
        Honey = 453236,
        Tickets = 4,
        Quest = {
            Name = "Optimizing Abilities",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 820020
                }, {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 720020
                }, {
                    Type = "Collect Pollen",
                    Zone = "Sunflower Field",
                    Amount = 320020
                }, {
                    Type = "Collect Tokens",
                    Tag = "Haste",
                    Amount = 100
                }, {
                    Type = "Collect Tokens",
                    Tag = "Focus",
                    Amount = 100
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 3
                } }
        },
        Start = { "A successful hive typically contains a variety of bees that play different roles.", "The bees on this mountain can be categorized into different groups based on the abilities they produce.", "Bees that produce \"Haste\" Ability Tokens help you move faster.", "Bees that produce \"Focus\" Ability Tokens help you collect more pollen by enabling critical hits!", "To best determine the optimal ratio of each type of bee, we\'ll need to employ scientific method.", "Let\'s give it a shot:" }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some enlightening measurements on the reflection of infrared radition by visibly red objects.",
        Honey = 524411,
        Tickets = 5,
        Quest = {
            Name = "Ready For Infrared",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 1818181
                }, {
                    Type = "Collect Pollen",
                    Zone = "Strawberry Field",
                    Amount = 636363
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 424242
                }, {
                    Type = "Collect Tokens",
                    Tag = "Red Boost",
                    Amount = 313
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 16
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Scorpion",
                    Amount = 10
                } }
        },
        Start = { "The colors we see are determined by the frequency and wavelength of electromagnetic radiation.", "Red has the longest wavelength and lowest frequency of all colors on the visible spectrum.", "If the wavelength were any longer, it would become infrared radiation, and we wouldn\'t be able to see it at all!", "But I suspect there are some flowers and bees out there that would look brilliant if we could.", "Why don\'t we investigate red a bit further:" }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some insightful statistics on the gains yielded from Badge bonuses.",
        Honey = 700127,
        Tickets = 6,
        Quest = {
            Name = "Breaking Down Badges",
            Tasks = { {
                    Type = "Earn Badges",
                    Set = "Sunflower",
                    Amount = 1
                }, {
                    Type = "Earn Badges",
                    Set = "Battle",
                    Amount = 2
                }, {
                    Type = "Earn Badges",
                    Set = "Bamboo",
                    Amount = 2
                }, {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 2525252
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blue Boost",
                    Amount = 524
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 24
                } }
        },
        Start = { "The math behind honeymaking becomes increasingly complex as you become a more proficient beekeeper.", "As you progress, you gain a wide variety of multipliers that combine to speed up the grind!", "For example, consider the \"Honey Per Pollen\" statistic.", "It determines how much honey you get for each pollen you convert into honey.", "It starts at 100%, which equates to 1 honey per pollen, but can be increased...", "Through equipment, Gifted Bee hive bonuses, and Badges.", "Badges are awarded to beekeepers who reach certain milestone. Each one provides a permanent stat boost.", "For example, obtaining the Goo Cadet Badge increases your Honey Per Pollen by 1%!", "As you obtain more Goo Badges, that bonus gets higher.", "You can see all the obtainable Badges and the bonuses they grant you in the Badge Menu.", "For our next experiment, let\'s take a closer look at Badges." },
        BonusRewards = { {
                Category = "Eggs",
                Type = "Enzymes",
                Amount = 1
            } },
        EndText = { "As a bonus, I\'d like you to have this: some [Enzymes].", "Using those will allow you to instantly convert 10% of pollen to honey for 10 minutes.", "It also speeds up convert rate by x1.25!", "Report back to me when you\'re ready to do more research." }
    });
    addScienceQuest({
        EndBlurb = "Ah, and a finely detailed breakdown on the mechanics behind Sprout growth!",
        Honey = 870588,
        Tickets = 7,
        Quest = {
            Name = "Subsidized Agriculture",
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                } },
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 150
                }, {
                    Type = "Collect Tokens",
                    Tag = "Strawberry",
                    Amount = 100
                }, {
                    Type = "Collect Tokens",
                    Tag = "Pineapple",
                    Amount = 100
                } }
        },
        Start = {
            "I may be a technologically savvy bear...",
            "But I\'m no stranger to working the land.",
            "Here on the mountain we live in a predominantly agrarian society.",
            "Our primary export is honey, but we\'re also known for the quality of our fruits and seeds.",
            "While it\'s certainly possible to harvest berries and seeds from fields with old fashioned gathering...",
            "It\'s much faster to tend to the magical Sprouts that sometimes pop up.",
            "Collecting pollen from fields containing Sprouts will cause the Sprouts to grow.",
            "When they reach their maximum size, they pop - scattering treats and other rewards all around the field.",
            "Working with others is essential to growing Sprouts, especially the rarer ones.",
            "Be sure to split up when the Sprouts pop so you can most optimally share the rewards.",
            "For our next experiment, I want to investigate Sprout growth more closely.",
            "To start you off, I\'m giving you a [Magic Bean].",
            "Activate the [Magic Bean] while standing in a field, and a Sprout will immediately grow.",
            "I\'m aware of the irony of a Science Bear dealing with magical items, by the way.",
            "They\'re not really magic, you know.",
            "Here\'s the full list of what I\'ll need:"
        },
        Ongoing = { "Sprouts spawn naturally fairly frequently, about once every 20 minutes.", "In addition, you can obtain [Magic Beans] as rare drops from monsters, or as rare rewards from quests.", "To complete this experiment faster, it may be wise to team up with others.", "Here\'s the list of everything I\'ll need to complete the experiment:" },
        BonusRewards = { {
                Category = "Eggs",
                Type = "Oil",
                Amount = 1
            } },
        EndText = { "As an extra reward, I\'d like you have one of these: a bottle of [Oil].", "Using this will reduce friction on you and your bees...", "Allowing both you and your swarm to move 20% faster for 10 minutes!", "Report back to me when you\'re ready to do more research." }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some tell-tale signs of some down-and-dirty crafting all over you and your bees!",
        Honey = 1131988,
        Tickets = 8,
        Quest = {
            Name = "Meticulously Crafted",
            Tasks = { {
                    Type = "Earn Badges",
                    Amount = 15
                }, {
                    Type = "Craft Ingredients",
                    Amount = 10
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 3333333
                }, {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Amount = 3333333
                } }
        },
        Start = {
            "Did you know that the device you\'re playing this game on...",
            "Is actually nothing more than a clever combination of plastics, metals and rock?",
            "By precisely arranging simple materials in certain ways...",
            "We can create amazing tools that seem to work like magic!",
            "That process is similar to the crafting we do on this mountain.",
            "By combining ingredients we harvest from the fields and monsters...",
            "We\'re capable of creating more advanced and helpful items and tools.",
            "Inside the Badge Bearer\'s Guild beyond the 15 Bee Gate, you\'ll find a large blender.",
            "Using that, you can combine items like [Royal Jelly] and [Treats]...",
            "Into more advanced items like [Extracts], [Oil], [Enzymes] and [Glue]!",
            "[Extracts] increase pollen gathered of a certain color by 25%...",
            "[Oil] increases the movement speed of your collector and bees by 20%...",
            "[Enzymes] increases instant conversion by 10%, and conversion rate by 25%...",
            "[Glue] increases the pollen gathered by you and your bees by 25%...",
            "And they all last 10 minutes.",
            "Perhaps the easiest ingredient to craft is [Gumdrops].",
            "Each one requires just 3 [Strawberries], 3 [Blueberries], and 3 [Pineapples].",
            "Let\'s experiment with crafting."
        },
        Ongoing = { "To get inside the Badge Bearer\'s Guild, you\'ll need to obtain 15 Badges.", "You can see all obtainable badges in the Badge Menu.", "Once you\'re in there, you\'re free to use the Blender...", "Which allows you to combine ingredients into valuable items like [Extracts], [Oil], [Enzymes], and [Glue]!", "The cheapest items to craft, however, are [Gumdrops].", "I\'d suggest crafting those for the purpose of this experiment.", "Here\'s a rundown of what I need:" },
        BonusRewards = { {
                Category = "Eggs",
                Type = "RedExtract",
                Amount = 1
            }, {
                Category = "Eggs",
                Type = "BlueExtract",
                Amount = 1
            } },
        EndText = { "As a bonus, I\'d also like you to take these: a [Red Extract] and a [Blue Extract].", "Using those will boost pollen of the matching color by 25% for 10 minutes!", "They\'re also used as materials for crafting certain accessories, like [Red and Blue Guards].", "Report back to me when you\'re ready to do more research." }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some revealing notes on the inner workings of Field Boosters.",
        Honey = 1451369,
        Tickets = 9,
        Quest = {
            Name = "Smart, Not Hard",
            Tasks = { {
                    Type = "Use Toy",
                    Toy = "Field Booster",
                    Amount = 1
                }, {
                    Type = "Use Toy",
                    Toy = "Red Field Booster",
                    Amount = 1
                }, {
                    Type = "Use Toy",
                    Toy = "Blue Field Booster",
                    Amount = 1
                }, {
                    Type = "Craft Ingredients",
                    Amount = 14
                }, {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 4444444
                }, {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 4444444
                }, {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 4444444
                } }
        },
        Start = { "Working harder doesn\'t necessarily yield better results.", "In most cases, working smarter is far more valuable than simply exerting more effort.", "Technology itself is the manifestation of this philosophy.", "By using our minds to create tools to help us out...", "Jobs that used to take days can be finished in just a matter of minutes!", "Field Boosters are a perfect example of this.", "These machines enhance specific fields for 15 minutes.", "During that time, you can gather over double the amount of pollen you usually would.", "You can find the Red Field Booster in the Red HQ...", "The Blue Field Booster in the Blue HQ...", "And the general Field Booster beyond the 25 Bee Gate.", "I believe by taking a closer look at how they work, I may be able to enhance your swarm." },
        EndText = { "I\'d also like you to have one of these: a pouch of [Glitter].", "This substance is a potent fertalizer.", "By sprinkling it on a field of your choice, you can instantly give it a boost!", "It\'s also used as a material for crafting various accessories.", "Report back to me when you\'re ready to do more research." },
        BonusRewards = { {
                Category = "Eggs",
                Type = "Glitter",
                Amount = 1
            } }
    });
    addScienceQuest({
        EndBlurb = "Ah, and an insightful breakdown of the non-verbal communication methods of ants.",
        Honey = 2502907,
        Tickets = 10,
        Quest = {
            Name = "Limits of Language",
            Tasks = { {
                    Type = "Earn Badges",
                    Tier = 2,
                    Amount = 10
                }, {
                    Type = "Collect Tokens",
                    Tag = "Token Link",
                    Amount = 250
                }, {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Amount = 5000000
                }, {
                    Type = "Craft Ingredients",
                    Amount = 50
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ant",
                    Amount = 50
                } }
        },
        Start = { "Understanding people is way more complicated than understanding machines.", "For one thing, different people speak different languages...", "And even among those who speak the same language, words can have different meanings!", "As a scientist, this poses a fascinating problem.", "Could it be possible to create a device that could elimate this barrier once and for all?", "I\'m talking about a universal [Translator]!", "Working to create such a device has been a private hobby of mine for years...", "And recently I believe I\'ve made a breakthrough!", "If you help me finish this experiment, I\'ll be able to finish an early prototype.", "With that [Translator], you may be able to communicate with someone new.", "Here\'s what I\'ll need to make this device a reality:" },
        EndText = { "And, more importantly, I believe I now know just what I need to complete this...", "My first working [Translator]!", "With this device, you may be able to communicate with new creatures!", "But keep in mind, once you give it to someone, the decision is permanent.", "If you complete 5 more quests, I may be able to create another.", "Please give it a test! I\'m anxious to see how it performs." },
        Ongoing = { "There is structure to all languages.", "It differs between each one, but the function of each structure is the same:", "It allows what we say to have meaning that we can express to others.", "I believe it may be possible to illuminate the struture beneath those structures...", "And use that to create a device capable of translating every language imaginable!", "Here\'s the list of what I\'ll need to help make this a reality:" },
        BonusRewards = { {
                Category = "Eggs",
                Type = "Translator",
                Amount = 1
            } }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some informative graphs on the frequency of natural events.",
        Honey = 2685452,
        Tickets = 11,
        Quest = {
            Name = "Patterns and Probability",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Sparkles",
                    Amount = 77,
                    DisplayAsFrom = "Sparkles"
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 7777777
                }, {
                    Type = "Defeat Monsters",
                    Amount = 7,
                    MonsterType = "Vicious Bee",
                    MonsterTypes = { "Vicious Bee", "Gifted Vicious Bee" }
                }, {
                    Type = "Craft Ingredients",
                    Amount = 7
                }, {
                    Type = "Use Items",
                    Item = "RoyalJelly",
                    Amount = 7
                } }
        },
        Start = {
            "How often do bees transform into Legendary types?",
            "When\'s the next time we can expect Vicious Bee to attack?",
            "Many things in the world seem random at first...",
            "But over time a pattern can reveal the order behind almost all seemingly random occurrences.",
            "For example, you may have noticed that certain objects on the mountain seem to come to life...",
            "And blow bubbles at the fields every once in a while.",
            "The bubbles they blow create Sparkles on flowers, and collecting from those flowers...",
            "Can give you Sparkle Tokens containing honey, treats, and other special rewards.",
            "It may seem like they do it completely at random, but the truth is they\'re somewhat predictable.",
            "After one appears, they will never appear again for at least 10 minutes.",
            "And the odds of them not appearing at all within a single hour is incredibly small.",
            "The same can be said for Vicious Bee\'s attacks.",
            "Measuring the frequency of these events helps us predict when they\'ll occur again in the future.",
            "And recording the results of things like [Royal Jelly] transformations and monster drops...",
            "Helps us create a clear picture of the probabilites.",
            "For my next experiment, I\'d like you to track statistics on some seemingly random events."
        },
        Ongoing = { "If you see dark patch of flowers that seems to shine...", "Be sure to collect from those flowers. You\'ll likely find something special", "That phenomenon is known as Sparkles, and it can be produced in 2 ways.", "First, various plants and objects on this map, such as the Bubble Blower to my right...", "And the Pineapple to my left, sometimes reveal their face.", "When they do, they\'ll blow bubbles towards the flowers, covering them in Sparkles.", "Second, when night falls, a swarm of Fireflies roams the map.", "When they land on flowers, they cause them to Sparkle as well.", "You\'ll need to collect tokens from Sparkles for this experiment.", "Here\'s the full rundown:" },
        BonusRewards = { {
                Category = "Eggs",
                Type = "RoyalJelly",
                Amount = 13
            } }
    });
    addScienceQuest({
        EndBlurb = "Ah, and an illuminating breakdown of the chemical composition of Goo.",
        Honey = 3275822,
        Tickets = 12,
        Quest = {
            Name = "Chemical Analysis",
            Tasks = { {
                    Type = "Collect Goo",
                    Amount = 270000,
                    Color = "White"
                }, {
                    Type = "Collect Goo",
                    Amount = 270000,
                    Color = "Red"
                }, {
                    Type = "Collect Goo",
                    Amount = 270000,
                    Color = "Blue"
                }, {
                    Type = "Collect Goo",
                    Amount = 270000,
                    Zone = "Sunflower Field"
                }, {
                    Type = "Collect Pollen",
                    Amount = 2700000,
                    Zone = "Sunflower Field"
                }, {
                    Type = "Collect Pollen",
                    Amount = 2700000,
                    Zone = "Blue Flower Field"
                }, {
                    Type = "Craft Ingredients",
                    Amount = 27
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 27
                } },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 10
                } }
        },
        Start = { "Through years of diligent experimentation...", "We\'ve made countless advancements in honeymaking technology.", "But the discovery that\'s most surprising, and least well understood...", "Is the use of [Gumdrops] to immediately gain honey from the flowers themselves!", "Scatter [Gumdrops] on a field, and it will become covered in puddles.", "Collect from those puddles to gain bonus honey.", "We call the honey gained in this way \"Goo\", and it has some seemingly other-worldly properties...", "For my next experiment, I want to demystify goo and better understand how it works.", "Using that knowledge, I believe I\'ll be able to unlock even more potential in your swarm!", "Take these [Gumdrops] and share them with others to complete these tasks.", "Using them on boosted fields will yield much more Goo per [Gumdrop].", "Here\'s what I\'ll need:" },
        Ongoing = { "[Gumdrops] were introduced to this mountain by Gummy Bear.", "Ever since, we\'ve continued to use [Gumdrops] to increase our honey yields.", "As an alien technology, we don\'t yet understand the mechanism behind how it works...", "I\'m hoping to demystify them once and for all, but I\'ll need you\'re help." },
        EndText = { "As a bonus, I\'d like you to take this bottle of [Glue].", "It\'s created out of [Gumdrops], and using it increases pollen from bees and tools by 25% for 10 minutes!", "Report back to me when you\'re ready to do more research." },
        BonusRewards = { {
                Category = "Eggs",
                Type = "RoyalJelly",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Glue",
                Amount = 1
            } }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some well documented notes on the uses of a variety of pheromones.",
        Honey = 4669201,
        Tickets = 13,
        Quest = {
            Name = "Mark Mechanics",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Mark",
                    Amount = 282
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pine Tree Forest",
                    Amount = 28282828
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 2828282
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Fire Ant",
                    Amount = 28
                }, {
                    Type = "Craft Ingredients",
                    Amount = 28
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 2
                } }
        },
        Start = {
            "Bees and many other creatures use chemicals called pheromones...",
            "To communicate with each other chemically, through scent.",
            "They release a certain pheromone to alert other bees about threats...",
            "Another to keep track of where they\'ve been, another to tell others where to go...",
            "And many more for all sorts of situations!",
            "Pheromones are simulated in this game through the \"Mark\" bee abilities.",
            "These produce signs on random areas of the field that grant boosts when you stand in their proximity.",
            "It\'s the visual representation of a bee using pheremones to tell you where to go.",
            "If the circles surrounding two Marks overlap, you gain the boosts of both by standing near either.",
            "Having many Marks active and overlapping on the field increases their effectiveness...",
            "And makes it much easier to activate many of them at a time.",
            "Stubborn Bee, Honey Bee, Carpenter Bee, Vector Bee, and Festive Bee all produce Marks.",
            "Let\'s take a closer look at pheromone and Mark abilities.",
            "By better understanding how bees communicate, I believe I\'ll be able to enhance your swarm"
        },
        BonusRewards = { {
                Category = "Eggs",
                Type = "Treat",
                Amount = 3000
            }, {
                Category = "Eggs",
                Type = "MagicBean",
                Amount = 1
            } }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some frustrating notes on the elusive measurability of human experience.",
        Honey = 14142135,
        Tickets = 14,
        Quest = {
            Name = "Meditating On Phenomenon",
            Tasks = {
                {
                    Type = "Collect Tokens",
                    Tag = "Red Ability",
                    Amount = 2000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Blue Ability",
                    Amount = 2000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Red Boost",
                    Amount = 200
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Blue Boost",
                    Amount = 200
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 2000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Spider Field",
                    Amount = 2000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 2000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Strawberry Field",
                    Amount = 2000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 2000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 2000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Amount = 2000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Rose Field",
                    Amount = 2000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Pine Tree Forest",
                    Amount = 2000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Mountain Top Field",
                    Amount = 2000000
                },
                {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 20000000
                },
                {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 20000000
                },
                {
                    Type = "Craft Ingredients",
                    Amount = 20
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 20
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 20
                }
            }
        },
        Start = {
            "Many things appear different, but when you take a closer look, they\'re actually the same.",
            "Or at least, very closely related.",
            "Some examples of this are obvious, like ice and water.",
            "And others are harder to understand, like space and time.",
            "It may seem crazy to suggest that space and time are the same thing...",
            "But there\'s evidence supporting it, although it\'s difficult to grasp.",
            "The theory unifying space and time can predict some things more accuractly...",
            "Than theories that suggest that they\'re separate.",
            "For that practical reason, we disregard our intuition and believe seemingly strange things to be true.",
            "But there\'s something to be said about our intuitions and impressions.",
            "Things that, by all scientific accounts, are the same...",
            "Can produce distinctly different feelings in our minds when we experience them.",
            "We can understand feelings, to a certain degree, using neuroscience...",
            "But from a more holistic standpoint, they seem to escape scientific explaination.",
            "This starts to seem like a philosophical problem, rather than scientific.",
            "But, as a bear of science, that won\'t stop me from trying to understand them methodically!",
            "Perform these seemingly similar tasks, and reflect on both the distinct feelings you experience...",
            "And the ways in which they are essentially the same.",
            "Report back what you find, and I believe I\'ll be able to use those observations...",
            "To greater understand the nature of conscious experience - perhaps existence itself...",
            "And most importantly, enhance the honeymaking efficiency of your bees."
        },
        BonusRewards = { {
                Category = "Eggs",
                Type = "Oil",
                Amount = 1
            }, {
                Category = "Eggs",
                Type = "Enzymes",
                Amount = 1
            }, {
                Category = "Eggs",
                Type = "Glitter",
                Amount = 1
            } }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some clever construction methods learned from Carpenter Bee.",
        Honey = 25600000,
        Tickets = 15,
        Quest = {
            Name = "Beesperanto",
            Tasks = { {
                    Type = "Have Bees",
                    BeeType = "Carpenter",
                    Amount = 1
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sunflower Seed",
                    Amount = 200
                }, {
                    Type = "Collect Tokens",
                    Tag = "Pineapple",
                    Amount = 400
                }, {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 40000000
                }, {
                    Type = "Collect Goo",
                    Zone = "Strawberry Field",
                    Amount = 800000
                }, {
                    Type = "Collect Goo",
                    Zone = "Bamboo Field",
                    Amount = 800000
                }, {
                    Type = "Collect Goo",
                    Zone = "Pineapple Patch",
                    Amount = 800000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 16000
                }, {
                    Type = "Use Items",
                    Item = "RoyalJelly",
                    Amount = 32
                }, {
                    Type = "Craft Ingredients",
                    Amount = 64
                }, {
                    Type = "Collect Tokens",
                    Tag = "Focus",
                    Amount = 1280
                } }
        },
        Start = { "I\'m making further progress in my quest to answer the problem of language once and for all!", "And the implications of my findings will make shockwaves in all fields imaginable.", "Without the barrier of language...", "We\'ll be able to directly communicate our exact demands to the bees...", "And the bees may even have secrets of their own that could help us in return!", "The economy of the mountain will likely grow astronomically...", "Once we\'re able to better communicate honey export deals with bears far and wide.", "Perhaps one day there may even be peace between the bears, monsters and bugs...", "If we\'re able to talk with each other and understand each others motivations!", "This is yet another example of the benefits of science and technology.", "Every seemingly impossible struggle can be overcome with the use of our minds.", "Help me complete this experiment, and I\'ll be able to finish my second [Translator].", "Our findings may shape the course of history:" },
        Ongoing = { "The importance of language can\'t be overstated.", "There\'s some evidence to suggest that thought itself...", "Is completely reliant on language.", "That means that we may all experience the world in different ways...", "Depending on the structures and emphasis of the language we use.", "There\'s arguably some good that comes from that difference.", "It allows us to have different perspectives...", "Which helps us reveal and teach each other new things.", "But it arguably leads to more problems.", "Especially regarding maintaining peace and communicating efficiently.", "That\'s why I\'m passionate about my [Translator] project!", "Here\'s what I need from you to progress:" },
        EndText = { "And, more importantly, I believe I now know just what I need to complete this...", "A second [Translator]!", "With this device, you may be able to communicate with new creatures!", "But keep in mind, once you give it to someone, the decision is permanent.", "Complete 5 more experiments, and I may be able to make a third." },
        BonusRewards = { {
                Category = "Eggs",
                Type = "StarJelly",
                Amount = 1
            }, {
                Category = "Eggs",
                Type = "Translator",
                Amount = 1
            } }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some inspiring journal entries on the stimulation resulting from new experiences!",
        Honey = 44444453,
        Tickets = 16,
        Quest = {
            Name = "Hive Minded Bias",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Amount = 44444444
                }, {
                    Type = "Collect Pollen",
                    Zone = "Spider Field",
                    Amount = 44444444
                }, {
                    Type = "Collect Pollen",
                    Zone = "Ant Field",
                    Amount = 444444
                }, {
                    Type = "Use Items",
                    Item = "MoonCharm",
                    Amount = 44
                }, {
                    Type = "Use Items",
                    Item = "Stinger",
                    Amount = 4
                }, {
                    Type = "Use Items",
                    Item = "Enzymes",
                    Amount = 1
                }, {
                    Type = "Use Items",
                    Item = "Oil",
                    Amount = 1
                }, {
                    Type = "Collect Tokens",
                    Tag = "Inspire",
                    Amount = 44
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Fire Ant",
                    Amount = 44
                }, {
                    Type = "Craft Ingredients",
                    Amount = 44
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 1
                } }
        },
        Start = { "Did you know that not all bees live in hives?", "In fact, most species of bees live solitary lives!", "Instead of communal hives, some bees live alone in hollow sticks.", "Others live in holes burrowed into trees, and others even live in the ground!", "Often, we become so used to seeing the same types of specimens...", "And we forget just how varied life on this planet is!", "By fixating on just what\'s directly in front of us...", "We tend to make false assumptions about the whole picture.", "That\'s why it\'s important to expose yourself to new ideas, sights and places.", "It\'s our only defense against preconceptions that are biased and misguided.", "For our next experiment, let\'s get out of our element!" },
        BonusRewards = { {
                Category = "Eggs",
                Type = "Glitter",
                Amount = 3
            } }
    });
    addScienceQuest({
        EndBlurb = "Ah, and some unsurprising measurements on the negligible effect of mushrooms on the pollen of nearby flowers.",
        Honey = 51000041,
        Tickets = 17,
        Quest = {
            Name = "Mushroom Measurement Monotony",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 150000000
                } }
        },
        Start = { "Science isn\'t always exciting.", "For every revolutionary finding, there are countless experiments that revealed nothing remarkable at all.", "Much of the labor of science is just collecting samples, tracking numbers...", "That describes the mundane but essential bulk of our work.", "It\'s not all about fancy technology and explosive chemical reactions!", "And for this next experiment, all I need is a lot of data on mushrooms and their effect on the pollen of nearby flowers." },
        Ongoing = { "How could collecting pollen from the Mushroom Field be boring?", "You\'re surrounded by a bunch of fun guys! Heh heh.", "(It\'s a pun. Mushrooms are classified in the kingdom of life known as fungi, remember?)" },
        BonusRewards = { {
                Category = "Eggs",
                Type = "RedExtract",
                Amount = 3
            } }
    });
    addScienceQuest({
        EndBlurb = "Ah, and over 800 gigabytes of ambiguously powerful data.",
        Honey = 101101111,
        Tickets = 18,
        Quest = {
            Name = "The Power Of Information",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 330000000
                }, {
                    Type = "Collect Goo",
                    Amount = 11000000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Army Ant",
                    Amount = 110
                }, {
                    Type = "Collect Tokens",
                    Tag = "Bomb",
                    Amount = 5500
                }, {
                    Type = "Collect Tokens",
                    Tag = "Token Link",
                    Amount = 3300
                }, {
                    Type = "Collect Tokens",
                    Tag = "Mark",
                    Amount = 880
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sparkles",
                    Amount = 440,
                    DisplayAsFrom = "Sparkles"
                }, {
                    Type = "Use Toy",
                    Toy = "Strawberry Dispenser",
                    Amount = 3
                }, {
                    Type = "Use Toy",
                    Toy = "Blueberry Dispenser",
                    Amount = 3
                }, {
                    Type = "Use Toy",
                    Toy = "Glue Dispenser",
                    Amount = 1
                }, {
                    Type = "Craft Ingredients",
                    Amount = 22
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Vicious Bee",
                    Amount = 5,
                    MonsterTypes = { "Vicious Bee", "Gifted Vicious Bee" }
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Tunnel Bear",
                    Amount = 1
                } }
        },
        Start = {
            "Information is power.",
            "When you\'re more informed, you\'re better capable of making accurate predictions.",
            "The implications of that fact spread across all aspects of our lives.",
            "Complex tools are only made possible by the sum of information regarding the mechanics behind how they work,",
            "Collected and passed down through time in books and documents, from teacher to student.",
            "Advertisers who have amassed huge quantities of data on the habits of potential consumers,",
            "Are much more likely to successfully tune and target their products to the masses, resulting in more sales.",
            "More sales results in more money, and we all know money is power!",
            "In times of conflict, spies and informants quite literally seek information regarding their enemies,",
            "Which can be used to undermine their plans, and change the tides of war.",
            "All great movements throughout the history of civilization can be traced back...",
            "To the accumulation of information, and it\'s employment in making accurate predictions.",
            "Let\'s amass heaps of information to help power your hive into the next epoch of honeymaking efficiency!"
        },
        Ongoing = { "Many large companies deal with information as their primary product.", "Even seemingly insignificant collections of data regarding the mundane behaviors and habits of people like yourself", "Can be worth millions of dollars! Why?", "Because there\'s nearly an infinite number of ways to obtain useful information from that data,", "when collected in large enough quantities!", "Trends in tastes, attitudes, and behaviors...", "Can be tracked and spotted early using statistics to analyze that pool of data.", "For anyone who seeks to influence other people, being able to predict and understand them is key.", "And information is what makes accurate predictions possible!", "Let\'s collect collect some now:" },
        BonusRewards = { {
                Category = "Eggs",
                Type = "Enzymes",
                Amount = 3
            } }
    });
    addScienceQuest({
        EndBlurb = "Ah, and even more evidence demonstrating the efficiency gains offered by teamwork.",
        Honey = 132471795,
        Tickets = 19,
        Quest = {
            Name = "Testing Teamwork",
            Tasks = { {
                    Type = "Collect Goo",
                    Amount = 50000000,
                    Zone = "Clover Field"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 500
                }, {
                    Type = "Collect Tokens",
                    Tag = "Stick Nymph",
                    Amount = 500,
                    DisplayAsFrom = "Stick Nymphs"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Defense Totem",
                    Amount = 50,
                    DisplayAsFrom = "Stick Bug Defense Totems"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Festive Gift",
                    Amount = 500,
                    DisplayAsFrom = "Festive Gifts"
                } }
        },
        GiveOnStart = { {
                Category = "Eggs",
                Type = "MagicBean",
                Amount = 1
            }, {
                Category = "Eggs",
                Type = "Gumdrops",
                Amount = 10
            } },
        Start = { "Each member of your bee swarm wouldn\'t be able to accomplish much on its own...", "But when combined with the rest of your bees, they\'re capable of making millions of honey a day!", "People aren\'t so different from bees in that way.", "Alone, we\'d be constantly working just to keep alive. Together, we\'re able to shape the entire world!", "Just think of all we\'ve been able to accomplish so far...", "By pairing my intelligence with the diligent work ethic of you and your bees.", "Well, this next experiment will require more coordination and teamwork than any we\'ve attempted yet!", "You\'ll need to share [Magic Beans] and [Gumdrops] with your fellow beekeepers,", "And to seek out those with Festive Bees for Festive Gifts.", "By analyzing the mechanics behind teamwork and collective work efforts,", "I believe I\'ll be able to unlock even more potential in your swarm:" },
        Ongoing = { "Goo spread on a field by one beekeeper benefits others as well.", "To get the most effect from [Gumdrops],", "Try sharing them other players, in fields equipped with sprinklers.", "You can use the code \"GumdropsForScience\" to help you get started." },
        BonusRewards = { {
                Category = "Eggs",
                Type = "MagicBean",
                Amount = 3
            } }
    });
    addScienceQuest({
        EndBlurb = "Ah, and the truth behind truth itself - the key to a universal language!",
        Honey = 314159265,
        Tickets = 20,
        Quest = {
            Name = "Epistemological Endeavor",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Zone = "Sunflower Field",
                    Amount = 268435456
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 268435456
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 268435456
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 4096
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Boost",
                    Amount = 4096
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Focus",
                    Amount = 4096
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Melody",
                    Amount = 512
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Rage",
                    Amount = 512
                },
                {
                    Type = "Use Items",
                    Item = "MoonCharm",
                    Amount = 101
                },
                {
                    Type = "Use Items",
                    Item = "Glue",
                    Amount = 10
                },
                {
                    Type = "Use Items",
                    Item = "BlueExtract",
                    Amount = 10
                },
                {
                    Type = "Use Items",
                    Item = "RedExtract",
                    Amount = 10
                },
                {
                    Type = "Craft Ingredients",
                    Amount = 101
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 101
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 10
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Tunnel Bear",
                    Amount = 1
                }
            }
        },
        Start = {
            "What does it mean for something to have meaning?",
            "Does the word \"bee\" only have meaning insofar as it evokes the image of an actual bee in the mind",
            "Of the one who reads or hears it?",
            "Are the emotions that words evoke also part of the meaning? When I hear \"bee\", I feel happy, since they make me honey.",
            "But others may associate the word \"bee\" with panic - the fear of being stung!",
            "And what happens when, over time, a word begins to refer to something other than what was originally intended?",
            "The bees you see in this game only loosely reflect the bees that exist in the real world,",
            "But there may be children around the world who, due to their familiarity with Bee Swarm Simulator,",
            "May first picture Basic Bee in their mind before an actual, living bee!",
            "These ambiguities surrounding language make it difficult to comprehend through traditional scienctific means.",
            "It seems that those ambiguities may arise...",
            "...from language underlying and supporting the stucture of knowledge itself.",
            "Is it even possible to comprehend, let alone measure, something that seems to lie \"beneath\" comprehension?",
            "It is for me! That\'s why I\'ve been able to make so much progress on my third [Translator]!",
            "All I need now is for you to complete the following tasks:"
        },
        EndText = { "And, more importantly, that was all I needed to finally complete this...", "A third [Translator]!", "With this device, you may be able to communicate with new creatures!", "But keep in mind, once you give it to someone, the decision is permanent." },
        BonusRewards = { {
                Category = "Eggs",
                Type = "Translator",
                Amount = 1
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 10000
            }, {
                Category = "Eggs",
                Type = "StarJelly",
                Amount = 2
            }, {
                Category = "Eggs",
                Type = "Glitter",
                Amount = 4
            }, {
                Category = "Eggs",
                Type = "Enzymes",
                Amount = 4
            }, {
                Category = "Eggs",
                Type = "Glue",
                Amount = 4
            } }
    });
    u1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "That\'s all the experiments I can perform for now.", "Check back with me after the game updates." }
        }
    });
end;