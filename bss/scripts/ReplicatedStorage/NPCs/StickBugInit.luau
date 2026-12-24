-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 4, Name: init
    require(game.ReplicatedStorage.Quests.Beesmas2026Quests).InitStickBug(p1);
    local Value = game.ReplicatedStorage.Xmas2019Deadline.Value;
    p1:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value
            },
            {
                Type = "Have Flags",
                Flags = { "StickBugTranslated" }
            }
        },
        Quest = {
            Name = "Stick Bug\'s Ornament",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 11111111111
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pepper Patch",
                    Amount = 1111111111
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 1111111111
                }, {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 1111111111
                }, {
                    Type = "Collect Pollen",
                    Zone = "Sunflower Field",
                    Amount = 111111111
                }, {
                    Type = "Collect Tokens",
                    Tag = "Stick Nymph",
                    Amount = 1111,
                    DisplayAsFrom = "Stick Nymphs"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Stick Bug",
                    Amount = 111,
                    DisplayAsFrom = "Stick Bug"
                }, {
                    Type = "Catch Falling Coconuts",
                    Amount = 111
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 11
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Coconut Crab",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5000000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "TropicalDrink",
                    Amount = 10
                }, {
                    Category = "Ornament",
                    Type = "Partridge In A Stick Bug"
                } },

            OnStart = function(p2) -- Line: 46, Name: OnStart
                local StickBugChallenge = require(game.ServerStorage.StickBugChallenge);

                if not StickBugChallenge.IsRunning() then
                    StickBugChallenge.Run(p2);
                end;
            end,

            Expiration = Value
        },
        Start = {
            Say = { "Hey there flesh bug.", "Feeling festive?", "I can get down with that.", "Beesmas - doesn\'t mean much to me.", "But it brings a jolly energy to the mountain that I can certainly vibe with.", "Been watching you all put [Ornaments] up on that tree.", "Gave me an idea for an [Ornament] of my own.", "I\'ll tell you more about it later." }
        },
        Finish = {
            Say = { "So, my [Ornament]", "Theres this Beesmas song, \"The 12 Days of Beesmas\"", "It lists days 12 days, and the first is this:", "A Partridge in a Pear Tree", "I figure since I look sort of like a tree, my ornament could represent that.", "Here, I made it while we were doing a challenge:", "The [Partridge In A Stick Bug Ornament].", "With this on the Beesmas Tree, you\'ll receive the following boosts:", "+10% Capacity", "+10% Pollen", "x1.25 Pollen from the Cactus Field", "And x1.25 Pollen from the Pepper Patch.", "It\'s a little rough, but I never claimed to be good at arts and crafts.", "Dance is my art. Happy holidays." }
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
                Type = "Have Flags",
                Flags = { "StickBugTranslated" }
            }
        },
        Quest = {
            Name = "Egg Hunt: Stick Bug",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 50000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Stick Nymph",
                    Amount = 2500,
                    DisplayAsFrom = "Stick Nymphs"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 25000000
                }, {
                    Category = "Eggs",
                    Type = "MarshmallowBee",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 5
                } },

            OnStart = function(p3) -- Line: 126, Name: OnStart
                print("in on start for stickbug");
                local StickBugChallenge = require(game.ServerStorage.StickBugChallenge);

                if not StickBugChallenge.IsRunning() then
                    StickBugChallenge.Run(p3);
                end;

                task.spawn(function() -- Line: 135
                    task.wait();
                    local SproutManager = require(game.ServerStorage.Happenings.SproutManager);
                    task.wait(5);
                    local v4 = {
                        Name = "Stick Bug"
                    };

                    for i = 1, 10 do
                        SproutManager.GenerateRandomSprout(v4);
                        task.wait(60);
                        local _ = i;
                    end;
                end);
            end,

            OnComplete = function(p5) -- Line: 150, Name: OnComplete
                task.spawn(function() -- Line: 153
                    task.wait();
                    local SproutManager = require(game.ServerStorage.Happenings.SproutManager);
                    task.wait(6 + math.random() * 5);
                    SproutManager.GenerateRandomSprout({
                        Name = "Stick Bug"
                    }, nil, "Epic");
                    task.wait(5 + math.random() * 5);
                    SproutManager.GenerateRandomSprout({
                        Name = "Stick Bug"
                    }, nil, "Legendary");
                    task.wait(10 + math.random() * 5);
                    SproutManager.GenerateRandomSprout({
                        Name = "Stick Bug"
                    }, nil, "Mythical");
                end);
            end,

            Expiration = Value2
        },
        Start = {
            Say = { "Hunting for Eggs, we do it all the time.", "You\'ve been hunting for eggs since you got here.", "Those secrets tucked away, with playful intention.", "They keep us on our toes - remind us that we don\'t have it all figured out.", "Easter eggs are everywhere if you know how to look for them.", "Here\'s one that\'s obvious." }
        },
        Finish = {
            Say = { "I\'ve been around so long that not much surprises me.", "I\'ve got to keep things interesting myself.", "How about you, flesh bug?" }
        }
    });
    p1:AddEvent({
        Type = "Options",
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "StickBugTranslated" }
            } },
        Start = {
            Say = { "Tsk tsk tsk tsk.", "T tuh tsk TSKK VRZz tsk tsk!", "(Stick Bug is speaking in bug noises)" }
        },
        Unready = {
            Say = { "Tsk tsk tsk tsk." }
        },
        Options = {
            {
                Text = "Give Translator to Stick Bug.",
                ActionTag = "GiveTranslatorToStickBug",
                Requirements = { {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "Translator",
                                Amount = 1
                            } }
                    } },

                Action = function(p6) -- Line: 235, Name: Action
                    require(game.ServerStorage.PlayerTools).GiveTranslator(p6, "StickBugTranslated");
                end,

                Response = {
                    Say = { "Hey there flesh-bug.", "I am Stick Bug.", "I move, I jump, I step to my own beat!", "I was here before the bees and honey.", "Jump into my world...", "You think you and your bees can take on me?", "Think you can match my stide?", "You\'ll be in over your head. But I\'d like to see you try.", "Come back if you\'re brave." }
                }
            },
            {
                Text = "Leave",
                Response = {
                    Say = { "VRRZZZ. Tsk tsk." }
                }
            }
        }
    });
    p1:AddEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "StickBugTranslated" }
            } },
        Start = {
            Say = { "Hey there flesh-bug.", "Feeling brave?", "How about you and your friends join in my dance?", "Once it starts, I\'ll hop into the fields.", "Deal as much damage as you can to me in 10 minutes to earn rewards.", "The higher your score, the better they\'ll be.", "Ready to get down?" }
        },
        Unready = {
            Say = { "Tsk tsk tsk tsk 1." }
        },
        Finish = {
            Say = { "Tsk tsk tsk tsk." }
        },
        Options = {
            {
                ActionTag = "StartFreeStickBugEvent",

                Text = function() -- Line: 370, Name: Text
                    local v7 = require(game.ReplicatedStorage.ClientStatCache):Get();
                    local LastCooldownTime = require(game.ReplicatedStorage.StatTools).GetLastCooldownTime(v7, "StickBugFreeEntry");
                    local v8 = require(game.ReplicatedStorage.OsTime)() - LastCooldownTime;

                    return v8 >= 129600 and "Use free entry to start the challenge." or "Use free entry to start the challenge. (" .. require(game.ReplicatedStorage.TimeString)(129600 - v8) .. ")";
                end,

                Requirements = { {
                        Type = "System Cooldown",
                        Tag = "StickBugFreeEntry",
                        Length = 129600
                    } },

                Action = function(p9) -- Line: 403, Name: Action
                    local StickBugChallenge = require(game.ServerStorage.StickBugChallenge);

                    if StickBugChallenge.IsRunning() then
                        return;
                    end;

                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local v10 = game.ReplicatedFirst.IsBeesmas.Value and PlayerTools.CheckStatReqs(p9, { {
                            Type = "Completed Quests",
                            Quests = { "StickBugXmas26" }
                        } }) and {
                        Festive = true
                    } or nil;
                    StickBugChallenge.Run(p9, v10);
                    PlayerTools.SetCooldown(p9, "StickBugFreeEntry");
                end,

                Response = {
                    Say = { "Ok then - You\'re on flesh-bug!!" }
                }
            },
            {
                ActionTag = "StartPaidStickBugEvent",
                Text = "Pay " .. 50 .. " Tickets to start the challenge.",
                SafeSelectionText = "Pay " .. 50 .. " Tickets?",
                Requirements = { {
                        Negate = true,
                        Type = "System Cooldown",
                        Tag = "StickBugFreeEntry",
                        Length = 129600
                    }, {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "Ticket",
                                Amount = 50
                            } }
                    } },

                Action = function(p11) -- Line: 466, Name: Action
                    local StickBugChallenge = require(game.ServerStorage.StickBugChallenge);

                    if StickBugChallenge.IsRunning() then
                        return;
                    end;

                    local Stats = require(game.ServerStorage.PlayerTools).GetStats(p11);

                    if not Stats then
                        return;
                    end;

                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local v12 = game.ReplicatedFirst.IsBeesmas.Value and PlayerTools.CheckStatReqs(p11, { {
                            Type = "Completed Quests",
                            Quests = { "StickBugXmas26" }
                        } }) and {
                        Festive = true
                    } or nil;
                    StickBugChallenge.Run(p11, v12);
                    require(game.ReplicatedStorage.ItemPackages).Take({
                        Category = "Eggs",
                        Type = "Ticket",
                        Amount = 50
                    }, Stats, p11);
                end,

                Response = {
                    Say = { "Ok then. Let\'s groove." }
                }
            },
            {
                Text = "Cancel",
                Response = {
                    Say = { "Cold feet? I\'ll wait." }
                }
            }
        }
    });
end;