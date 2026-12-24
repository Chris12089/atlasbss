-- Decompiled with Potassium's decompiler.

local u1 = {
    ["Wide View"] = {
        Camera = Vector3.new(-196.661, 59.763, 327.385),
        Target = Vector3.new(-161.4, 15.488, 251.54)
    },
    ["Dandelion Field"] = {
        Camera = Vector3.new(-99.851, 36.344, 184.016),
        Target = Vector3.new(-48.437, 1.725, 225.316)
    },
    ["Blue Flower Field"] = {
        Camera = Vector3.new(150.104, 32.107, 115.042),
        Target = Vector3.new(118.363, 3.135, 86.545)
    },
    ["Sunflower Field"] = {
        Camera = Vector3.new(-153.826, 49.692, 223.547),
        Target = Vector3.new(-199.84, 5.613, 186.96)
    },
    ["Noob Shop"] = {
        Camera = Vector3.new(6.434, 37.905, 276.128),
        Target = Vector3.new(57.892, 27.591, 292.618)
    }
};

local function getCutscene(u2, u3, u4, p5) -- Line: 34
    -- upvalues: u1 (copy)
    return function() -- Line: 35
        -- upvalues: u1 (ref), u2 (copy), u3 (copy), u4 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);
        local v6 = u1[u2];
        local Camera = v6.Camera;
        local Target = v6.Target;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(Camera, Target);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u3 or 1, u4 or 9999999999999);
    end;
end;

return function(p7) -- Line: 50, Name: init
    -- upvalues: u1 (copy)
    require(game.ReplicatedStorage.Quests.Beesmas2025Quests).InitSunBear(p7);
    p7.DisplayName = "Sun Bear";
    p7.Expiration = 0;
    local v8 = {
        Quest = {
            DisplayName = "⛳ Golfing With Sun Bear (1/3): Let The Golf Begin",
            Name = "SunBearGolf1",
            Theme = "TheGames",
            Expiration = 0,
            Tasks = { {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Hit a Golf Ball into the Hole on the Dandelion Field.",
                    Tag = { "BoostBalls", "Zones", "Dandelion Field", "Scores" }
                }, {
                    Type = "Collect Pollen",
                    Amount = 200
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 1,
                    IgnoreCap = true
                } }
        }
    };
    local v9 = {};
    local v10 = {};
    local v11 = {
        Text = "I\'ve also set up Golf Balls and Holes around the flower fields.",
        DelayPresses = 1
    };
    local u12 = "Wide View";
    local u13 = 1;
    local u14 = nil;

    function v11.Cutscene() -- Line: 35
        -- upvalues: u1 (ref), u12 (copy), u13 (copy), u14 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);
        local v15 = u1[u12];
        local Camera = v15.Camera;
        local Target = v15.Target;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(Camera, Target);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u13 or 1, u14 or 9999999999999);
    end;

    local v16 = {
        Text = "Find a Golf Ball in a flower field, and click or tap to scoop up pollen with your shovel.",
        DelayPresses = 1
    };
    local u17 = "Dandelion Field";
    local u18 = 2;
    local u19 = nil;

    function v16.Cutscene() -- Line: 35
        -- upvalues: u1 (ref), u17 (copy), u18 (copy), u19 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);
        local v20 = u1[u17];
        local Camera = v20.Camera;
        local Target = v20.Target;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(Camera, Target);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u18 or 1, u19 or 9999999999999);
    end;

    v10[1], v10[2], v10[3], v10[4], v10[5], v10[6], v10[7], v10[8], v10[9], v10[10], v10[11], v10[12], v10[13], v10[14], v10[15], v10[16] = "Hey, the name\'s Sun Bear. Pulled in a while ago in my RV.", "I\'ve been sent to this quaint mountain town to introduce you to a new sport!", "As you can see, I\'ve got a golf club in my hand.", v11, "That\'s right - we\'re playing golf in Bee Swarm Simulator!", "Hopefully this snow won\'t make things too tricky...", {
    Text = "I\'ve got some exclusive loot to give out. That is, if you can impress me with these golfing quests...",
    EndCutscene = true
}, "Sound good? Awesome! To start, let me give you some golfing pointers:", "To hit a Golf Ball, you first need to fill its pollen meter by collecting pollen from flowers near the ball.", v16, "Once the ball\'s meter is full, launch it by scooping while facing the ball.", "The further you stand from the ball when you launch it, the stronger the launch will be. You can do precise putts, or hard swings!", "Anyone who contributes to the pollen meter of a Golf Ball gets credit if it makes it to the hole. No need to fight over them.", "Oh, and watch out for Mud Traps. Dark brown patches of flowers. If a ball lands in one of those, it\'ll sink!", {
    Text = "You get all that? I hope so, cause it\'s time to get golfing!",
    EndCutscene = true
}, "Here\'s what you\'ll need to do for this first quest:";
    v10[17], v10[18], v10[19] = "Collect 200 pollen from flowers...", "And hit 1 Golf Ball into the hole on the Dandelion Field to your right.", "Get out there and hit those balls!";
    v9.Say = v10;
    v8.Start = v9;
    v8.Ongoing = {
        Say = { "To hit a Golf Ball, you\'ll need to fill its pollen meter by collecting pollen from flowers around the ball.", "Once the meter is full, launch it by scooping with your collector while facing the ball.", "The closer you stand to the ball, the softer the launch will be. Pretty cool, huh?" }
    };
    v8.Finish = {
        Say = { "Pretty good work out there! You\'re a natural on the green... er, or white?", "Here\'s 5 [Tickets] for your good form! Save those up to buy special things in the tent behind you.", "Talk to me again when you\'re ready to tackle the next hole!" }
    };
    p7:AddEvent(v8);
    local v21 = {
        Quest = {
            DisplayName = "⛳ Golfing With Sun Bear (2/3): Right On Target",
            Name = "SunBearGolf2",
            Theme = "TheGames",
            Expiration = 0,
            Tasks = { {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 2,
                    Description = "Hit 2 Golf Balls into the Hole on the Blue Flower Field.",
                    Tag = { "BoostBalls", "Zones", "Blue Flower Field", "Scores" }
                }, {
                    Type = "Have Total",
                    Amount = 2,
                    Description = "Activate 2 Targets with Golf Balls.",
                    Tag = { "BoostBalls", "TargetsActivated" }
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 2
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 3,
                    IgnoreCap = true
                } }
        }
    };
    local v22 = {};
    local v23 = {};
    local v24 = {
        Text = "You may have noticed some 🎯 Targets placed around the fields.",
        DelayPresses = 1
    };
    local u25 = "Blue Flower Field";
    local u26 = 2;
    local u27 = nil;

    function v24.Cutscene() -- Line: 35
        -- upvalues: u1 (ref), u25 (copy), u26 (copy), u27 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);
        local v28 = u1[u25];
        local Camera = v28.Camera;
        local Target = v28.Target;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(Camera, Target);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u26 or 1, u27 or 9999999999999);
    end;

    v23[1], v23[2], v23[3], v23[4], v23[5], v23[6], v23[7], v23[8], v23[9], v23[10] = "Honestly, golf isn\'t the most exciting sport. That\'s why I\'m trying to re-invent it. Make it hip.", v24, "If you hit those with a Golf Ball, you\'ll get some sweet rewards!", "Takes some precision, but you\'ve got it in you, right?", "Once a 🎯 Target has been hit, it\'ll turn green to show that it\'s been activated.", "🎯 Targets only reward items the first time you hit them.", {
    Text = "If you want this next [\"The Games\" Silver], you\'ll need to impress me with your accuracy!",
    EndCutscene = true
}, "Hit 2 Golf Balls into the hole on the Blue Flower Field...", "Activate 2 different 🎯 Targets by hitting them with Golf Balls...", "And defeat 2 Rhino Beetles, which will probably try to interrupt your flow anyhow.";
    v22.Say = v23;
    v21.Start = v22;
    v21.Ongoing = {
        Say = { "To hit a Golf Ball, you\'ll need to fill its pollen meter by collecting pollen from flowers around the ball.", "Once the meter is full, launch it by scooping with your collector while facing the ball.", "The closer you stand to the ball, the softer the launch will be.", "And remember, there\'s no downside to teamwork. Everyone who helps hit the ball gets credit." }
    };
    v21.Finish = {
        Say = { "Wow, that was some good aim! Not the best I\'ve seen, but still good.", "Good enough to earn these: 5 [Tickets] and 3 [Field Dice]!", "Oh, and a [Royal Jelly]. Just a little something extra from yours truly.", "Drag that [Royal Jelly] onto a bee\'s hive slot to transform it into a random special type of bee!", "Don\'t use it on the same one you used your [Star Jelly] on, though. It\'ll get rid of the Gifted status.", "OK, one more hole to go, for now. And this one will be the trickiest yet.", "Talk to me again when you\'re ready to attempt it." }
    };
    p7:AddEvent(v21);
    local v29 = {
        Quest = {
            DisplayName = "⛳ Golfing With Sun Bear (3/3): Hole In One",
            Name = "SunBearGolf3",
            Theme = "TheGames",
            Expiration = 0,
            Tasks = { {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 3,
                    Description = "Hit 3 Golf Balls into the Hole on the Sunflower Field.",
                    Tag = { "BoostBalls", "Zones", "Sunflower Field", "Scores" }
                }, {
                    Type = "Have Total",
                    Amount = 3,
                    Description = "Activate 3 Targets with Golf Balls.",
                    Tag = { "BoostBalls", "TargetsActivated" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Get a Hole in One on any Field.",
                    Tag = { "BoostBalls", "Pars", "1" }
                }, {
                    Type = "Convert Pollen",
                    AtHive = true,
                    Amount = 2500
                }, {
                    Type = "Have Bees",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 1,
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
                } }
        }
    };
    local v30 = {};
    local v31 = {};
    local v32 = {
        Text = "You\'ll also need to play a round on the Sunflower Field.",
        DelayPresses = 1
    };
    local u33 = "Sunflower Field";
    local u34 = 1;
    local u35 = nil;

    function v32.Cutscene() -- Line: 35
        -- upvalues: u1 (ref), u33 (copy), u34 (copy), u35 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);
        local v36 = u1[u33];
        local Camera = v36.Camera;
        local Target = v36.Target;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(Camera, Target);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u34 or 1, u35 or 9999999999999);
    end;

    local v37 = {
        Text = "And if other players aren\'t enough, you should try buying new tools in the shop past Bee Bear.",
        DelayPresses = 1
    };
    local u38 = "Noob Shop";
    local u39 = 1;
    local u40 = nil;

    function v37.Cutscene() -- Line: 35
        -- upvalues: u1 (ref), u38 (copy), u39 (copy), u40 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);
        local v41 = u1[u38];
        local Camera = v41.Camera;
        local Target = v41.Target;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(Camera, Target);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u39 or 1, u40 or 9999999999999);
    end;

    v31[1], v31[2], v31[3], v31[4], v31[5], v31[6], v31[7], v31[8], v31[9], v31[10], v31[11], v31[12], v31[13], v31[14], v31[15], v31[16] = "This is it, the last hole! At least, that\'s set up for now.", "If you finish this one, I\'ll give you some rare loot, like an [Atomic Treat]!", "These are pretty valuable, so I\'m not handing this out willy-nilly. I\'m putting your golfing skills to the test.", "For this quest, you\'ll need to hit a Hole in One!", "That means you\'ll have to get a Golf Ball into a Hole in just a single launch.", "Sounds tricky, huh? Not to tricky for you, though, am I right?", v32, "The Golf Balls there require way more pollen to activate. If it\'s taking too long, try working as a team with other players,", "Remember, all players who help fill the meter get credit when the ball goes in the hole!", v37, "A [Rake] or some [Clippers] will really speed up the pollen-collection process. And a new [Backpack] can increase the amount of pollen you can hold before having to return to the hive.", {
    Text = "Get ready to give your all! If you want this last Silver, you\'ll need to wow me.",
    EndCutscene = true
}, "Have at least 3 bees in your hive...", "Convert 2,500 Pollen into Honey at your hive...", "Hit 3 Golf Balls into the hole on the Sunflower Field...", "Activate another 🎯 Target by hitting it with a Golf Ball...";
    v31[17] = "And get a Hole in One on ANY flower field!";
    v30.Say = v31;
    v29.Start = v30;
    v29.Ongoing = {
        Say = { "To hit a Golf Ball, you\'ll need to fill its pollen meter by collecting pollen from flowers around the ball.", "Once the meter is full, launch it by scooping with your collector while facing the ball.", "The closer you stand to the ball, the softer the launch will be.", "If you\'re having trouble aiming, it might help to reflect the Balls off the boundaries of the flower fields.", "I\'ve been to a few tournaments. Seen the real pros pull that stuff." }
    };
    v29.Finish = {
        Say = { "Now that was a sight to see! A Hole in One!", "You\'ve earned an [Atomic Treat]! Feed it to a bee to give them a beneficial upgrade to one of their stats.", "And I\'ll also throw in a [Ticket Planter]!", "Plop this down on a field and let it grow. When it\'s done, it\'ll reward you with [Tickets] and Nectar.", "Impressive stuff! You beekeepers have a bunch of talents up your sleeves.", "There\'s more golfing to come, if your up for it -", "Wait...", "Uhh..." }
    };
    p7:AddEvent(v29);
    p7:AddEvent({
        Quest = {
            DisplayName = "⌛ Waiting With Sun Bear (1/6)",
            Name = "SunBearWait1",
            Theme = "TheGames",
            Expiration = 0,
            Tasks = { {
                    Type = "Earn Badges",
                    Set = "Ability",
                    Amount = 2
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
                    Tag = "Bean Bug",
                    Amount = 50,
                    DisplayAsFrom = "Bean Bugs"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = {
                "Soo... SOMEONE was supposed to set up more golf courses a few months ago.",
                "Should be here any day now. I mean, I hope so. I got places to be.",
                "I talked with some of the other bears. Nobody has a clue what\'s happening.",
                "But we\'ll just give you some filler quests to do for now, I guess.",
                "If you complete all 7 of these quests before Onett finishes whatever he was working on...",
                "You\'ll earn the Limited Edition [Stranded Sun Bear Sticker] featuring yours truly!",
                "Who wouldn\'t want a drawing of me on their hive?",
                "Oh, and we\'ll also give you 250 [Tickets], and a uh, a [Super Smoothie]!",
                "Us bears pitched it together to gather those prizes. That stuff ain\'t cheap!",
                "Sooo... how about them Ability Tokens?",
                "Some types of bees create Ability Tokens while gathering from flowers.",
                "Pick them up to activate cool effects, like making you walk faster, or unlocking critical hits!",
                "I want to see those tokens action!",
                "Earn the Ability Ace Badge by collecting a lifetime total of 25,000 Ability Tokens...",
                "Collect 400 Haste Tokens...",
                "And collect 400 Focus Tokens.",
                "...",
                "Hmm, that might not keep you busy long enough.",
                "How about you also collect 50 tokens created by Bean Bugs?",
                "What\'s a Bean Bug? Basically a weird purple critter shaped like a walking jelly bean.",
                "They pop up in flower fields every now and then, you can\'t miss them.",
                "Keep yourself busy with that quest while we keep waiting..."
            }
        },
        Ongoing = {
            Say = { "Guess I didn\'t get to put an ornament on the Beesmas Tree this year after all...", "Way to make a traveling bear feel at home, Onett." }
        },
        Finish = {
            Say = { "Those Ability Tokens were pretty cool, not gonna lie!", "Unfortunately, Onett\'s still not done with whatever he\'s doing.", "So Mother Bear\'s agreed to keep you busy for a while.", "Why don\'t you check in with her next?" }
        }
    });
    p7:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = { {
                Type = "Completed Quests",
                Quests = { "SunBearWait5" }
            } },
        Quest = {
            DisplayName = "⌛ Waiting With Sun Bear (6/6): Still Stranded",
            Theme = "TheGames",
            Name = "SunBearWait6",
            Expiration = 0,
            Tasks = {
                {
                    Type = "Earn Badges",
                    Set = "Ability",
                    Amount = 3
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Boost",
                    Amount = 4000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Mark",
                    Amount = 2000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Token Link",
                    Amount = 2000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Rage",
                    Amount = 500
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 300000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Amount = 150000000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Bean Bug",
                    Amount = 100,
                    DisplayAsFrom = "Bean Bugs"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Brick Bloom",
                    Amount = 500,
                    DisplayAsFrom = "Brick Blooms"
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Rounds",
                    Amount = 20,
                    Description = "Complete 20 Rounds of the Retro Swarm Challenge.",
                    Tag = { "ClassicEvent", "RoundsCompleted" }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Sun Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Satisfying Nectar Icon", "Refreshing Nectar Icon", "Motivating Nectar Icon", "Invigorating Nectar Icon", "Comforting Nectar Icon", "Traffic Light", "Red Beesmas Light", "Blue Beesmas Light", "Yellow Beesmas Light", "Green Beesmas Light" },
                        Amount = { 1, 1, 1, 1, 1, 5, 1, 1, 1, 1 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Sun Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = { "AFK", "Standing Beekeeper", "Hourglass" },
                        Amount = { 6, 3, 1 }
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 250,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SuperSmoothie",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlackBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Sticker",
                    Type = "Stranded Sun Bear",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "Man, you did ALL that and the rest of the golf courses still ain\'t done?", "Amazing how this game still has players when it takes this long to update!", "I can\'t wait around forever - I have places to be! And I\'m not even sure if my RV will start up at this point.", "Anyways, we\'ll go ahead with this one last quest.", "Finish this, and the Limited Edition [Stranded Sun Bear Sticker] is all yours!", "With that, you\'ll get to stare at my cool sunglasses even when I\'m gone.", "Go out there and impress me! Uh, but don\'t finish it too fast.", "We\'re still waiting here, after all..." }
        },
        Finish = {
            Say = { "Hot diggity! You and your bees put on an impressive show.", "At least you\'ve kept me entertained while I\'ve been stuck here waiting on Onett.", "You\'ve really earned this: the [Stranded Sun Bear Sticker]!", "It\'s cool, handsome, rare, and will probably be worth a fortune some day.", "Great stuff.", "...", "Welp.", "That was fun. But, uh.", "Back to waiting..." }
        }
    });
    p7:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "There were supposed to be more golf courses...", "I set up the first three, and SOMEONE never set up the others.", "I\'ve missed 4 other stops on my roadtrip because of the delay.", "Guess people just work slower in a sleepy mountain town like this.", "I\'ll wait a little longer, but I won\'t stick around forever." }
        }
    });
end;