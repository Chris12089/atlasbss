-- Decompiled with Potassium's decompiler.

local v1 = {};
local BeesmasDecorations2020 = require(game.ReplicatedStorage.BeesmasDecorations2020);

local function getToyCutscene(u2, u3, u4, u5, u6) -- Line: 9
    return function() -- Line: 10
        -- upvalues: u2 (copy), u6 (ref), u5 (ref), u3 (copy), u4 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u6 then
            u6 = "CameraTarget";
        end;

        local v7 = game.Workspace.Toys[u2]:FindFirstChild(u6);
        local Position = v7.Position;

        if not u5 then
            u5 = "CameraPos";
        end;

        local WorldPosition = v7:FindFirstChild(u5).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u3 or 1, u4 or 9999999999999);
    end;
end;

function v1.InitMotherBear(p8) -- Line: 37
    p8:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Mother BearXmas2021" }
            } },
        Start = {
            Say = { "The Honeydays bring the bees so much joy!" }
        },
        Options = {
            {
                Text = "Give Present to Mother Bear.",
                ActionTag = "GivePresentMother BearXmas2021",
                Requirements = { {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "Present",
                                Amount = 1
                            } }
                    }, {
                        Type = "Have Flags",
                        Negate = true,
                        Flags = { "Mother BearXmas2021" }
                    } },

                Action = function(p9) -- Line: 73, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p9);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p9, "Mother BearXmas2021");
                    PlayerTools.Alert(p9, "🎁 Mother Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "Oil",
                            Amount = 1
                        }, {
                            Category = "Ornament",
                            Type = "Stuffed Heart"
                        }, {
                            Category = "Buff",
                            Type = "Dandelion Field Boost",
                            Amount = 3
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p9) then
                            ItemPackages.Give(v, Stats, p9);
                        end;
                    end;
                end,

                Response = {
                    Say = { "Oh! For me?", "You shouldn\'t have! Let\'s see what it is.", "...(krumple krumple)...", "Oh my gosh, a precious Cub Buddy salt shaker set!", "Look, Black Cub for Pepper and Polar Cub for salt. I love it!", "They remind me of my own cubs. Thank you so much!", "Now for your gifts! A [Gingerbread Bear], a jar of [Oil]...", "And the [Stuffed Heart Ornament]!", "With this on the tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Strawberry Field", "And +10% Pollen from Bees!", "Now if you\'ll excuse me, I\'m going to go fill these up!" }
                }
            },
            {
                Text = "Talk to Mother Bear."
            }
        }
    });
    local v10 = {
        StartReqs = { {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "MotherBearXmas21",
            DisplayName = "Mother Bear\'s Gingerbread House",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Amount = 2000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 2000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Treat",
                    Amount = 5
                }, {
                    Type = "Collect Tokens",
                    Tag = "Strawberry",
                    Amount = 5
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blueberry",
                    Amount = 5
                }, {
                    Type = "Use Items",
                    Item = "FieldDice",
                    Amount = 1
                }, {
                    Type = "Use Items",
                    Item = "Micro-Converter",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 7500
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "Honeysuckle",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2021Tracker",
                    Amount = 1
                } }
        }
    };
    local v11 = {};
    local v12 = {};
    local v13 = {
        Text = "But I\'m struggling a little bit this year. I\'m not the craftiest, but I try!",
        DelayPresses = 1
    };
    local u14 = nil;
    local u15 = nil;
    local u16 = "Gingerbread House";
    local u17 = nil;
    local u18 = nil;

    function v13.Cutscene() -- Line: 10
        -- upvalues: u16 (copy), u15 (ref), u14 (ref), u17 (copy), u18 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u15 then
            u15 = "CameraTarget";
        end;

        local v19 = game.Workspace.Toys[u16]:FindFirstChild(u15);
        local Position = v19.Position;

        if not u14 then
            u14 = "CameraPos";
        end;

        local WorldPosition = v19:FindFirstChild(u14).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u17 or 1, u18 or 9999999999999);
    end;

    v12[1], v12[2], v12[3], v12[4], v12[5], v12[6], v12[7], v12[8], v12[9], v12[10], v12[11] = "Sweets are great for eating, but also for decorating and having some fun!", "My favorite Beesmas activity has to be building Gingerbread Houses", v13, "Say, would you and your bees be willing to help me complete this year\'s house?", "If we work as a team, I think we can still salvage it!", "I\'ll need you to collect some pollen, and a few different types Tokens.", "We\'ll also need to use a few tools here and there to tie it all together.", "Collect 2,000 pollen in the Dandelion Field...", "Collect 2,000 pollen in the Mushroom Field...", "Collect 5 Strawberry, Blueberry, and Treat Tokens...", "And use 1 Field Dice and 1 Micro-Converter!";
    v11.Say = v12;
    v10.Start = v11;
    local v20 = {};
    local v21 = {};
    local v22 = {
        Text = "Let\'s just stack it all together and...",
        DelayPresses = 1
    };
    local u23 = nil;
    local u24 = nil;
    local u25 = "Gingerbread House";
    local u26 = nil;
    local u27 = nil;

    function v22.Cutscene() -- Line: 10
        -- upvalues: u25 (copy), u24 (ref), u23 (ref), u26 (copy), u27 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u24 then
            u24 = "CameraTarget";
        end;

        local v28 = game.Workspace.Toys[u25]:FindFirstChild(u24);
        local Position = v28.Position;

        if not u23 then
            u23 = "CameraPos";
        end;

        local WorldPosition = v28:FindFirstChild(u23).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u26 or 1, u27 or 9999999999999);
    end;

    function v22.Action() -- Line: 206
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateAnticipation("MotherBearXmas21");
    end;

    v21[1], v21[2], v21[3], v21[4], v21[5], v21[6], v21[7], v21[8], v21[9], v21[10] = "Perfect! This ought to do!", v22, {
    Text = "There! Looks adorable! And a bit tasty.",

    Action = function() -- Line: 214, Name: Action
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateCompletion("MotherBearXmas21");
    end
}, "Now that it\'s complete, the Gingerbread House will generate [Gingerbread Bears] for you!", "For every 2 hours you spend in game, it will generate 1 [Gingerbread Bear].", "The [Gingerbread Bears] generate even if you forget to check the house.", "Whenever you do check it, it\'ll give all the stored [Gingerbread Bears] to you!", "[Gingerbread Bears] are beloved by bees, and even have a chance to turn them Gifted!", "In addition, you can also use them to purchase special things in Bee Bear\'s Catalog.", "They\'re only here during this time of year, so be sure to stock up!";
    v20.Say = v21;
    v10.Finish = v20;
    p8:AddOverrideEvent(v10);
end;

function v1.InitBlackBear(p29) -- Line: 235
    -- upvalues: BeesmasDecorations2020 (copy)
    p29:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Black BearXmas2021" }
            } },
        Start = {
            Say = { "Oh, hello there!" }
        },
        Options = {
            {
                Text = "Give Present to Black Bear.",
                ActionTag = "GivePresentBlack BearXmas2021",
                Requirements = { {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "Present",
                                Amount = 1
                            } }
                    }, {
                        Type = "Have Flags",
                        Negate = true,
                        Flags = { "Black BearXmas2021" }
                    } },

                Action = function(p30) -- Line: 271, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p30);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p30, "Black BearXmas2021");
                    PlayerTools.Alert(p30, "🎁 Black Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Glitter",
                            Amount = 1,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "RoyalJelly",
                            Amount = 1
                        }, {
                            Category = "Ornament",
                            Type = "Honey Jar"
                        }, {
                            Category = "Buff",
                            Type = "Sunflower Field Boost",
                            Amount = 3
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p30) then
                            ItemPackages.Give(v, Stats, p30);
                        end;
                    end;
                end,

                Response = {
                    Say = { "A present for me? Well thank you!", "I can\'t wait to find out what it is...", "...(krumple krumple)...", "Oh, it\'s a honey decanter!", "Most people don\'t know this, but letting your honey air out a bit improves the taste.", "I\'m preaching to the choir though. Because you have good taste too!", "Now let me give you some gifts! Including the [Honey Jar Ornament]!", "With this on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Sunflower Field", "and +5% Honey Per Pollen!", "Hope you like it! Happy Honeydays!" }
                }
            },
            {
                Text = "Talk to Black Bear."
            }
        }
    });
    local v31 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "BlackBearXmas21",
            DisplayName = "Black Bear\'s Honey Wreath",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 750
                }, {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 750
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 10
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Xmas2021Tracker",
                    Amount = 1
                } }
        }
    };
    local v32 = {};
    local v33 = {};
    local v34 = {
        Text = "But as you can see, it\'s looking a bit generic.",
        DelayPresses = 1
    };
    local u35 = nil;
    local u36 = nil;
    local u37 = "Honey Wreath";
    local u38 = nil;
    local u39 = nil;

    function v34.Cutscene() -- Line: 10
        -- upvalues: u37 (copy), u36 (ref), u35 (ref), u38 (copy), u39 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u36 then
            u36 = "CameraTarget";
        end;

        local v40 = game.Workspace.Toys[u37]:FindFirstChild(u36);
        local Position = v40.Position;

        if not u35 then
            u35 = "CameraPos";
        end;

        local WorldPosition = v40:FindFirstChild(u35).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u38 or 1, u39 or 9999999999999);
    end;

    v33[1], v33[2], v33[3], v33[4], v33[5], v33[6], v33[7], v33[8], v33[9], v33[10], v33[11], v33[12] = "Winter in Bee Swarm Simulator is the best time for honeymaking!", "That\'s because of all the helpful decorations us bears put up around the map.", "They aren\'t just for looks: they help the beekeepers make more honey!", "Every year, I put up a Wreath to motivate everyone,", v34, "If you and your bees help me decorate it, we\'ll all be able to admire it.", {
    Text = "Once it\'s done, you\'ll see why it\'s so helpful!",
    EndCutscene = true
}, "Collect 750 Red pollen...", "Collect 750 White pollen...", "Collect 10 Honey Tokens...", "And collect 3 [Snowflake] Tokens!", "You can find [Snowflakes] falling in the flower fields.";
    v32.Say = v33;
    v31.Start = v32;
    local v41 = {};
    local v42 = {};
    local v43 = {
        Text = "...(cut cut)...(snip snip)...",
        DelayPresses = 1
    };
    local u44 = nil;
    local u45 = nil;
    local u46 = "Honey Wreath";
    local u47 = nil;
    local u48 = nil;

    function v43.Cutscene() -- Line: 10
        -- upvalues: u46 (copy), u45 (ref), u44 (ref), u47 (copy), u48 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u45 then
            u45 = "CameraTarget";
        end;

        local v49 = game.Workspace.Toys[u46]:FindFirstChild(u45);
        local Position = v49.Position;

        if not u44 then
            u44 = "CameraPos";
        end;

        local WorldPosition = v49:FindFirstChild(u44).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u47 or 1, u48 or 9999999999999);
    end;

    function v43.Action() -- Line: 414
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BlackBearXmas21");
    end;

    v42[1], v42[2], v42[3], v42[4], v42[5], v42[6], v42[7], v42[8], v42[9], v42[10] = "You gathered the ingredients, now I\'ll do the hard work.", v43, {
    Text = "Ta-dah! The Honey Wreath!",

    Action = function() -- Line: 421, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BlackBearXmas21");
    end
}, "It looks even better than I imagined.", "Now that it\'s done, you may admire it once every 30 minutes.", "When you do, its splendor will instantly convert all pollen in your bag into Honey Tokens!", {
    Text = "That\'ll certainly speed up your honeymaking.",
    EndCutscene = true
}, "Things are starting to look festive around here!", "If you talk to the other bears, I\'m sure they\'ll have other Beesmas decorations to work on.", "Merry Beesmas!";
    v41.Say = v42;
    v31.Finish = v41;
    p29:AddOverrideEvent(v31);
end;

function v1.InitBrownBear(p50) -- Line: 445
    -- upvalues: BeesmasDecorations2020 (copy)
    p50:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Brown BearXmas2021" }
            } },
        Start = {
            Say = { "Man, it\'s cold!" }
        },
        Options = {
            {
                Text = "Give Present to Brown Bear.",
                ActionTag = "GivePresentBrown BearXmas2021",
                Requirements = { {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "Present",
                                Amount = 1
                            } }
                    }, {
                        Type = "Have Flags",
                        Negate = true,
                        Flags = { "Brown BearXmas2021" }
                    } },

                Action = function(p51) -- Line: 483, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p51);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p51, "Brown BearXmas2021");
                    PlayerTools.Alert(p51, "🎁 Brown Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Ticket",
                            Amount = 5
                        }, {
                            Category = "Eggs",
                            Type = "RoyalJelly",
                            Amount = 1
                        }, {
                            Category = "Ornament",
                            Type = "Royal Jelly"
                        }, {
                            Category = "Buff",
                            Type = "Clover Field Boost",
                            Amount = 3
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p51) then
                            ItemPackages.Give(v, Stats, p51);
                        end;
                    end;
                end,

                Response = {
                    Say = { "But not too cold for us to exchange gifts!", "So what is it, huh? What\'d you get ol\' Brown Bear?", "Whoa! A 1 year subscription to Bearmazon Prime!", "I\'ll get so much out of this, you have NO idea!", "Thanks bud. Now look at what I got you, including the [Royal Jelly Ornament]!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Clover Field", "And +20% Pollen from \"Bomb\" abilities!", "Happy Beesmas!" }
                }
            },
            {
                Text = "Talk to Brown Bear."
            }
        }
    });
    local v52 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "BrownBearXmas21",
            DisplayName = "Brown Bear\'s Stockings",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 10000
                }, {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 7500
                }, {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 7500
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 3
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 3
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 25
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 30000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Xmas2021Tracker",
                    Amount = 1
                } }
        }
    };
    local v53 = {};
    local v54 = {};
    local v55 = {
        Text = "But I\'m falling a bit behind, heh.",
        DelayPresses = 1
    };
    local u56 = nil;
    local u57 = nil;
    local u58 = "Stockings";
    local u59 = nil;
    local u60 = nil;

    function v55.Cutscene() -- Line: 10
        -- upvalues: u58 (copy), u57 (ref), u56 (ref), u59 (copy), u60 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u57 then
            u57 = "CameraTarget";
        end;

        local v61 = game.Workspace.Toys[u58]:FindFirstChild(u57);
        local Position = v61.Position;

        if not u56 then
            u56 = "CameraPos";
        end;

        local WorldPosition = v61:FindFirstChild(u56).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u59 or 1, u60 or 9999999999999);
    end;

    v54[1], v54[2], v54[3], v54[4], v54[5], v54[6], v54[7], v54[8], v54[9], v54[10], v54[11], v54[12] = "Hey there bud! Merry Beesmas!", "I\'ve been working overtime to try to put together something special for you beekeepers...", v55, "See, those hooks are made for Stockings, and that\'s just what we\'ll do.", "Help me stuff those Stockings, and some [Royal Jelly] I\'ll give to you.", "Here\'s what we\'ll need:", {
    Text = "Collect 10,000 pollen from the Blue Flower Field...",
    EndCutscene = true
}, "Collect 10,000 pollen from the Clover Field...", "Collect 7,500 Red pollen...", "Collect 7,500 Blue pollen...", "Defeat 3 Ladybugs and 3 Rhino Beetles...", "And collect 25 Ability Tokens!";
    v53.Say = v54;
    v52.Start = v53;
    local v62 = {};
    local v63 = {};
    local v64 = {
        Text = "We\'re putting a little bit of everything in these...",
        DelayPresses = 1
    };
    local u65 = nil;
    local u66 = nil;
    local u67 = "Stockings";
    local u68 = nil;
    local u69 = nil;

    function v64.Cutscene() -- Line: 10
        -- upvalues: u67 (copy), u66 (ref), u65 (ref), u68 (copy), u69 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u66 then
            u66 = "CameraTarget";
        end;

        local v70 = game.Workspace.Toys[u67]:FindFirstChild(u66);
        local Position = v70.Position;

        if not u65 then
            u65 = "CameraPos";
        end;

        local WorldPosition = v70:FindFirstChild(u65).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u68 or 1, u69 or 9999999999999);
    end;

    function v64.Action() -- Line: 619
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BrownBearXmas21");
    end;

    v63[1], v63[2], v63[3], v63[4], v63[5], v63[6], v63[7], v63[8] = "That\'s all we need. Lets just stuff em right up!", v64, {
    Text = "Alright!",

    Action = function() -- Line: 626, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BrownBearXmas21");
    end
}, "Those are some well-stuffed Stockings! Double-stuffed with Beesmas fluff!", "Now that there up there, you can use the Stockings once every hour.", "You\'ll get 3 suprises each time, and you never know what they\'ll be!", "But I can guarantee at least 1 will be a Beequip for your bees to enjoy.", {
    Text = "Thanks for the help bud! Happy Honeydays!",
    EndCutscene = true
};
    v62.Say = v63;
    v52.Finish = v62;
    p50:AddOverrideEvent(v52);
end;

function v1.InitPandaBear(p71) -- Line: 647
    -- upvalues: BeesmasDecorations2020 (copy)
    p71:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Bees",
                Amount = 5
            }, {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Panda BearXmas2021" }
            } },
        Start = {
            Say = { "Hmm..." }
        },
        Options = {
            {
                Text = "Give Present to Panda Bear.",
                ActionTag = "GivePresentPanda BearXmas2021",
                Requirements = { {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "Present",
                                Amount = 1
                            } }
                    }, {
                        Type = "Have Flags",
                        Negate = true,
                        Flags = { "Panda BearXmas2021" }
                    } },

                Action = function(p72) -- Line: 686, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p72);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p72, "Panda BearXmas2021");
                    PlayerTools.Alert(p72, "🎁 Panda Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "BlueExtract",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "AntPass",
                            Amount = 1
                        }, {
                            Category = "Ornament",
                            Type = "Boxing Glove"
                        }, {
                            Category = "Buff",
                            Type = "Bamboo Field Boost",
                            Amount = 3
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p72) then
                            ItemPackages.Give(v, Stats, p72);
                        end;
                    end;
                end,

                Response = {
                    Say = { "A gift? Oh, that\'s kind of you. I\'ll open it now.", "...(krumple krumple)...", "WHOA! A bamboo pull-up bar!", "This\'ll help me work on my back muscles.", "Well, I can\'t take something without giving you something too.", "I got you a few gifts, including the [Boxing Glove Ornament].", "With that on the tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Bamboo Field", "And +5% Bee Attack Power!", "Stay safe out there, and Merry Beesmas." }
                }
            },
            {
                Text = "Talk to Panda Bear."
            }
        }
    });
    local v73 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Bees",
                Amount = 5
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "PandaBearXmas21",
            DisplayName = "Panda Bear\'s Snowbear",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 75000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 50000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 3
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 25
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 150000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Xmas2021Tracker",
                    Amount = 1
                } }
        }
    };
    local v74 = {};
    local v75 = {};
    local v76 = {
        Text = "That\'s why this Beesmas, I\'m putting together a Snowbear that\'ll help you hone your combat skills.",
        DelayPresses = 1
    };
    local u77 = nil;
    local u78 = nil;
    local u79 = "Snowbear";
    local u80 = nil;
    local u81 = nil;

    function v76.Cutscene() -- Line: 10
        -- upvalues: u79 (copy), u78 (ref), u77 (ref), u80 (copy), u81 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u78 then
            u78 = "CameraTarget";
        end;

        local v82 = game.Workspace.Toys[u79]:FindFirstChild(u78);
        local Position = v82.Position;

        if not u77 then
            u77 = "CameraPos";
        end;

        local WorldPosition = v82:FindFirstChild(u77).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u80 or 1, u81 or 9999999999999);
    end;

    v75[1], v75[2], v75[3], v75[4], v75[5], v75[6], v75[7], v75[8], v75[9], v75[10], v75[11], v75[12] = "While everyone else is busy dreaming of a White Beesmas...", "I\'m here dreaming of a world where you beekeepers can actually defend yourselves.", "Danger doesn\'t take time off for the Honeydays. Neither should we!", v76, "So far, it\'s not looking all that tough...", "But if you help me finish it, you\'ll be in for a real challenge.", {
    Text = "Let\'s hustle. Here\'s what I need:",
    EndCutscene = true
}, "Collect 75,000 White pollen...", "Collect 75,000 pollen from the Bamboo Field...", "Defeat 3 Spiders...", "And collect 25 [Snowflake] Tokens.", "That shouldn\'t be hard. It\'s the middle of winter - [Snowflake] are falling all over the fields.";
    v74.Say = v75;
    v73.Start = v74;
    local v83 = {};
    local v84 = {};
    local v85 = {
        Text = "Now we can wrap this up.",
        DelayPresses = 1
    };
    local u86 = nil;
    local u87 = nil;
    local u88 = "Snowbear";
    local u89 = nil;
    local u90 = nil;

    function v85.Cutscene() -- Line: 10
        -- upvalues: u88 (copy), u87 (ref), u86 (ref), u89 (copy), u90 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u87 then
            u87 = "CameraTarget";
        end;

        local v91 = game.Workspace.Toys[u88]:FindFirstChild(u87);
        local Position = v91.Position;

        if not u86 then
            u86 = "CameraPos";
        end;

        local WorldPosition = v91:FindFirstChild(u86).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u89 or 1, u90 or 9999999999999);
    end;

    function v85.Action() -- Line: 820
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("PandaBearXmas21");
    end;

    v84[1], v84[2], v84[3], v84[4], v84[5], v84[6], v84[7], v84[8], v84[9], v84[10], v84[11], v84[12], v84[13] = "Good work catching all those [Snowflakes].", v85, "A few buttons here... a few sticks there... annnnd", {
    Text = "BAM! The Snowbear\'s ready for action.",

    Action = function() -- Line: 828, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("PandaBearXmas21");
    end
}, "Now you\'ll be able to summon a Snowbear in the Spider Field once every 90 minutes.", "You\'ll have 60 seconds to defeat it before it melts, so be prepared.", "They\'re as TOUGH as they are cold. You may even need some friends to back you up.", "Each time you defeat a Snowbear you summoned, the next one you summon will be bigger.", "They\'ll just keep growing, leveling up, and getting stronger.", "That makes them the perfect punching bags for putting your bees to the test.", "Oh, and they\'re also a great source of [Snowflakes]", "The higher level your Snowbear, the more [Snowflakes] you\'ll get by defeating it.", {
    Text = "Thanks for the help. Stay safe, keep getting stronger, and have a Happy Honeydays.",
    EndCutscene = true
};
    v83.Say = v84;
    v73.Finish = v83;
    p71:AddOverrideEvent(v73);
end;

function v1.InitScienceBear(p92) -- Line: 854
    -- upvalues: BeesmasDecorations2020 (copy)
    p92:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Bees",
                Amount = 10
            }, {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Science BearXmas2021" }
            } },
        Start = {
            Say = { "Beesmas is amazing! But it sure keeps us busy." }
        },
        Options = {
            {
                Text = "Give Present to Science Bear.",
                ActionTag = "GivePresentScience BearXmas2021",
                Requirements = { {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "Present",
                                Amount = 1
                            } }
                    }, {
                        Type = "Have Flags",
                        Negate = true,
                        Flags = { "Science BearXmas2021" }
                    } },

                Action = function(p93) -- Line: 894, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p93);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p93, "Science BearXmas2021");
                    PlayerTools.Alert(p93, "🎁 Science Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Gumdrops",
                            Amount = 25
                        }, {
                            Category = "Eggs",
                            Type = "Neonberry",
                            Amount = 10
                        }, {
                            Category = "Ornament",
                            Type = "Conical Flask"
                        }, {
                            Category = "Buff",
                            Type = "Pineapple Patch Boost",
                            Amount = 3
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p93) then
                            ItemPackages.Give(v, Stats, p93);
                        end;
                    end;
                end,

                Response = {
                    Say = { "Oh, of course! Time to exchange our gifts.", "Let\'s see what you\'ve brought me...", "Fascinating! A BI-84 scientific calculator!", "These reliable devices are the standard for universities.", "Despite being unchanged for over 15 years, they still sell for their original price!", "Anyways, now for your gifts!", "Some [Gumdrops], [Neonberries]...", "And the [Conical Flask] ornament!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Pineapple Patch", "And +25% Convert Rate at the Hive!", "That ought to help make this Beesmas productive.", "Thanks again for all your help. Happy Honeydays!" }
                }
            },
            {
                Text = "Talk to Science Bear."
            }
        }
    });
    local v95 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Bees",
                Amount = 10
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "ScienceBearXmas21",
            DisplayName = "Science Bear\'s Beesmas Lights",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 654321
                }, {
                    Type = "Use Items",
                    Item = "Micro-Converter",
                    Amount = 3
                }, {
                    Type = "Collect Tokens",
                    Tag = "Boost",
                    Amount = 123
                }, {
                    Type = "Collect Tokens",
                    Tag = "Fireflies",
                    Amount = 12,
                    DisplayAsFrom = true
                }, {
                    Type = "Collect Nectar",
                    Amount = 3600
                } },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "PaperPlanter",
                    Amount = 1,
                    IgnoreCap = true
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 567143
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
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
                    Type = "Oil",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Xmas2021Tracker",
                    Amount = 1
                } },

            OnComplete = function(p94) -- Line: 1008, Name: OnComplete
                require(game.ServerStorage.PlayerAbilitiesManager).Add(p94, "Beesmas Lights");
            end
        }
    };
    local v96 = {};
    local v97 = {};
    local v98 = {
        Text = "I\'m having some technical difficulties with the Beesmas Lights I recently strung up. They won\'t turn on.",
        DelayPresses = 1
    };
    local u99 = nil;
    local u100 = nil;
    local u101 = "Beesmas Lights Switch";
    local u102 = nil;
    local u103 = nil;

    function v98.Cutscene() -- Line: 10
        -- upvalues: u101 (copy), u100 (ref), u99 (ref), u102 (copy), u103 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u100 then
            u100 = "CameraTarget";
        end;

        local v104 = game.Workspace.Toys[u101]:FindFirstChild(u100);
        local Position = v104.Position;

        if not u99 then
            u99 = "CameraPos";
        end;

        local WorldPosition = v104:FindFirstChild(u99).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u102 or 1, u103 or 9999999999999);
    end;

    v97[1], v97[2], v97[3], v97[4], v97[5], v97[6], v97[7], v97[8], v97[9], v97[10], v97[11], v97[12], v97[13], v97[14], v97[15], v97[16] = "Oh, good thing you\'re here! I\'ll need your help.", v98, "I\'ve investigated their circuitry and believe I\'ve identified the problem.", "But in order to solve it, I\'ll need you and your bees to gather some resources.", "These lights are important! Beesmas decorations have been shown to increase the happiness", "And thus the work yield of bees in many peer-reviewed studies.", "Twinkling Beesmas Lights may inspire a sense of magic...", "But the psychological effects they have on us, inclding their capacity to reduce stress levels,", "Aren\'t just magic - they\'re scientifically verifiable!", {
    Text = "Ok. Here\'s what we\'ll need to get the lights working:",
    EndCutscene = true
}, "Collect 654,321 pollen...", "Use 3 Micro-Converters...", "Collect 123 \"Boost\" Ability Tokens...", "Collect 12 tokens from Fireflies...", "And collect 1 hour of Nectar!", "You can collect Nectar from Planters placed in flower fields.";
    v97[17], v97[18], v97[19], v97[20], v97[21], v97[22] = "Placing a Planter on a flower field allows it to grow while you\'re in game.", "As it grows, it collects pollen, random items, and Nectar.", "Nectar is a boost that improves your honeymaking. There are 5 types of Nectar, and each field gives a different type.", "Standing near a Planter allows your bees to sip Nectar from it.", "You also gain a good amount of Nectar when you harvest a planter. Be sure to let it grow first!", "To get started, here\'s a [Paper Planter]. You can purchase more in Pro Bear\'s shop.";
    v96.Say = v97;
    v95.Start = v96;
    local v105 = {};
    local v106 = {};
    local v107 = {
        Text = "Just a moment ...(twist twist)...(click clack)...",
        DelayPresses = 1
    };
    local u108 = nil;
    local u109 = nil;
    local u110 = "Beesmas Lights Switch";
    local u111 = nil;
    local u112 = nil;

    function v107.Cutscene() -- Line: 10
        -- upvalues: u110 (copy), u109 (ref), u108 (ref), u111 (copy), u112 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u109 then
            u109 = "CameraTarget";
        end;

        local v113 = game.Workspace.Toys[u110]:FindFirstChild(u109);
        local Position = v113.Position;

        if not u108 then
            u108 = "CameraPos";
        end;

        local WorldPosition = v113:FindFirstChild(u108).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u111 or 1, u112 or 9999999999999);
    end;

    function v107.Action() -- Line: 1063
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("ScienceBearXmas21");
    end;

    v106[1], v106[2], v106[3], v106[4], v106[5], v106[6], v106[7], v106[8], v106[9] = "Fantastic! With these, I believe I should be able to get the lights working.", v107, {
    Text = "There they go!",

    Action = function() -- Line: 1070, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("ScienceBearXmas21");
    end
}, "With the Beesmas Lights working, they can occasionally spawn 🌟 Falling Beesmas Lights 🌟 as you gather!", "You can see where they\'re going to fall marked as glowing green disks.", "If you catch them, they\'ll convert pollen in your bag to honey, and give you a short x2 pollen boost!", {
    Text = "See, decorations aren\'t just for looks - they\'re great for productivity as well.",
    EndCutscene = true
}, "Oh, and you may even need to catch Falling Beesmas Lights in certain quests. So start practicing!", "Anyways, thank you for the help. Happy Honeydays!";
    v105.Say = v106;
    v95.Finish = v105;
    p92:AddOverrideEvent(v95);
end;

function v1.InitPolarBear(p114) -- Line: 1094
    -- upvalues: BeesmasDecorations2020 (copy)
    p114:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Bees",
                Amount = 15
            }, {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Polar BearXmas2021" }
            } },
        Start = {
            Say = { "I\'m just happy it\'s Winter." }
        },
        Options = {
            {
                Text = "Give Present to Polar Bear.",
                ActionTag = "GivePresentPolar BearXmas2021",
                Requirements = { {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "Present",
                                Amount = 1
                            } }
                    }, {
                        Type = "Have Flags",
                        Negate = true,
                        Flags = { "Polar BearXmas2021" }
                    } },

                Action = function(p115) -- Line: 1134, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p115);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p115, "Polar BearXmas2021");
                    PlayerTools.Alert(p115, "🎁 Polar Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 2
                        }, {
                            Category = "Eggs",
                            Type = "Enzymes",
                            Amount = 1
                        }, {
                            Category = "Ornament",
                            Type = "Cast Iron Skillet"
                        }, {
                            Category = "Buff",
                            Type = "Pumpkin Patch Boost",
                            Amount = 3
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p115) then
                            ItemPackages.Give(v, Stats, p115);
                        end;
                    end;
                end,

                Response = {
                    Say = { "My cousin Bee Bear\'s entire identity is centered around Beesmas.", "At first our family thought it was weird, but we\'ve become supportive over the years.", "Beesmas brings Bee Bear joy and gives him a sense of purpose.", "Who are we to judge? We all have our quirks.", "Me, I\'m obsessed with cooking. So I hope you brought a cooking related gift!", "Come on, let me see what you brought.", "...(krumple krumple)...", "Niiiice! A pressure cooker! I\'ve been wanting one of these for ages.", "For some dishes, this can cut cooking times in half.", "Now for your gift! Some [Enzymes], [Gingerbread Bears]...", "And the [Cast Iron Skillet] Ornament!", "With this on the tree, you\'ll receive these boosts:", "+25% Convert Rate", "+25% Capacity in the Pumpkin Patch", "And +10% White Field Capacity!", "Well, good luck on the rest of your Bee Bear quests.", "Happy honeydays!" }
                }
            },
            {
                Text = "Talk to Polar Bear."
            }
        }
    });
    local v116 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Bees",
                Amount = 15
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "PolarBearXmas21",
            DisplayName = "Polar Bear\'s Beesmas Feast",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 1000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 500000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Treat",
                    Amount = 25
                }, {
                    Type = "Collect Tokens",
                    Tag = "Pineapple",
                    Amount = 25
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sunflower Seed",
                    Amount = 25
                }, {
                    Type = "Collect Tokens",
                    Tag = "Planter",
                    Amount = 25,
                    DisplayAsFrom = "Planters"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Honeysuckle",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "Bitterberry",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "Xmas2021Tracker",
                    Amount = 1
                } }
        }
    };
    local v117 = {};
    local v118 = {};
    local v119 = {
        Text = "As you can see, I haven\'t even started. I don\'t have all the ingredients.",
        DelayPresses = 1
    };
    local u120 = nil;
    local u121 = nil;
    local u122 = "Beesmas Feast";
    local u123 = nil;
    local u124 = nil;

    function v119.Cutscene() -- Line: 10
        -- upvalues: u122 (copy), u121 (ref), u120 (ref), u123 (copy), u124 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u121 then
            u121 = "CameraTarget";
        end;

        local v125 = game.Workspace.Toys[u122]:FindFirstChild(u121);
        local Position = v125.Position;

        if not u120 then
            u120 = "CameraPos";
        end;

        local WorldPosition = v125:FindFirstChild(u120).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u123 or 1, u124 or 9999999999999);
    end;

    v118[1], v118[2], v118[3], v118[4], v118[5], v118[6], v118[7], v118[8], v118[9], v118[10], v118[11] = "I\'m running behind on Beesmas big time.", "And everyone\'s depending on me for the most important part of all: the feast!", v119, "It\'s supposed to be the most special meal of the year!", "If I don\'t whip up something delicious, I\'ll never be able to live it down.", "With your help, I think we\'ll still be down for a delicious dinner.", {
    Text = "While I prepare the hors d\'oeuvres, you collect ingredients for the main course:",
    EndCutscene = true
}, "Collect 1,000,000 White pollen...", "Collect 500,000 pollen from the Pumpkin patch...", "Collect 25 [Treat], [Pineapple], and [Sunflower Seed] Tokens...", "And collect 10 Tokens from Planters.";
    v117.Say = v118;
    v116.Start = v117;
    local v126 = {};
    local v127 = {};
    local v128 = {
        Text = "...(chop)...(chop)...",
        DelayPresses = 1
    };
    local u129 = nil;
    local u130 = nil;
    local u131 = "Beesmas Feast";
    local u132 = nil;
    local u133 = nil;

    function v128.Cutscene() -- Line: 10
        -- upvalues: u131 (copy), u130 (ref), u129 (ref), u132 (copy), u133 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u130 then
            u130 = "CameraTarget";
        end;

        local v134 = game.Workspace.Toys[u131]:FindFirstChild(u130);
        local Position = v134.Position;

        if not u129 then
            u129 = "CameraPos";
        end;

        local WorldPosition = v134:FindFirstChild(u129).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u132 or 1, u133 or 9999999999999);
    end;

    function v128.Action() -- Line: 1284
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("PolarBearXmas21");
    end;

    v127[1], v127[2], v127[3], v127[4], v127[5], v127[6], v127[7], v127[8], v127[9], v127[10], v127[11], v127[12], v127[13], v127[14], v127[15], v127[16] = "Oh, finally! My hors d\'oeuvres have been done for ages. Now, for the main event...", v128, "...(sizzle)...", "Hmm, needs a little honey...", "...(dash dash)...", "...(stir)...", "No! Too much honey!", "...(splash splash)...", "...(chop)...", "You can\'t rush culinary perfection.", "...(stir)...", "...(stir stir)...", "...(chop)...(stir)...", {
    Text = "(ding!) All done!",

    Action = function() -- Line: 1301, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("PolarBearXmas21");
    end
}, "A big ol\' turkey and treat dinner made special for the Honeydays.", "Now that the Beesmas Feast is ready, you may sample it once every 90 minutes.";
    v127[17], v127[18], v127[19], v127[20], v127[21], v127[22] = "It will grant Bond to ALL your bees, and make them very happy!", "In addition, it\'ll give you a variety of treats, including [Bitterberries]!", "If you want larger servings, you\'ll need more Polar Power from completing my quests.", "The more Polar Power you have, the better your rewards from Beesmas Feast will be!", {
    Text = "Thanks for saving our stomachs!",
    EndCutscene = true
}, "And a special thanks for humoring my eccentric cousin, Bee Bear. Merry Beesmas!";
    v126.Say = v127;
    v116.Finish = v126;
    p114:AddOverrideEvent(v116);
end;

function v1.InitBuckoBee(p135) -- Line: 1325
    -- upvalues: BeesmasDecorations2020 (copy)
    p135:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "BuckoBeeTranslated" }
            }, {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Gifted Bucko BeeXmas2021" }
            } },
        Start = {
            Say = { "I\'m just happy it\'s Winter." }
        },
        Options = {
            {
                Text = "Give Present to Gifted Bucko Bee.",
                ActionTag = "GivePresentGifted Bucko BeeXmas2021",
                Requirements = { {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "Present",
                                Amount = 1
                            } }
                    }, {
                        Type = "Have Flags",
                        Negate = true,
                        Flags = { "Gifted Bucko BeeXmas2021" }
                    } },

                Action = function(p136) -- Line: 1363, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p136);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p136, "Gifted Bucko BeeXmas2021");
                    PlayerTools.Alert(p136, "🎁 Gifted Bucko Bee has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25
                        }, {
                            Category = "Eggs",
                            Type = "MagicBean",
                            Amount = 2
                        }, {
                            Category = "Eggs",
                            Type = "BlueExtract",
                            Amount = 3
                        }, {
                            Category = "Ornament",
                            Type = "Snowman"
                        }, {
                            Category = "Buff",
                            Type = "Blue Extract"
                        }, {
                            Category = "Buff",
                            Type = "Blue Flower Field Boost",
                            Amount = 3
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p136) then
                            ItemPackages.Give(v, Stats, p136);
                        end;
                    end;
                end,

                Response = {
                    Say = { "Wait, don\'t tell me you\'ve brought a [Present]?", "Of all the beekeepers I\'ve met, you really are the coolest!", "One second, let me just try to unwrap this with my wings somehow...", "...(krumple krumple)...", "Oh, it\'s a [Snow Tiara] Beequip!", "Well, this is a little awkward...", "Bucko Bees can\'t equip [Snow Tiaras]. But don\'t worry.", "I\'ve got plenty of blue bee friends here at the HQ who will make great use out of this!", "Thanks! And now some gifts for you, including the [Snowman Ornament]!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Blue Flower Field and Pine Tree Forest", "and +10% Blue Field Capacity!", "Hope that helps! Merry blue Beesmas!" }
                }
            },
            {
                Text = "Talk to Gifted Bucko Bee."
            }
        }
    });
    local v137 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "BuckoBeeTranslated" }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "BuckoXmas21",
            DisplayName = "Bucko Bee\'s Snow Machine",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 100000000
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Blue Flower Field",
                    Amount = 5
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Bamboo Field",
                    Amount = 5
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Pine Tree Forest",
                    Amount = 5
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Comforting",
                    Amount = 14400
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 14400
                }, {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 250
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 250000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlueExtract",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Xmas2021Tracker",
                    Amount = 1
                } }
        }
    };
    local v138 = {};
    local v139 = {};
    local v140 = {
        Text = "That\'s why this year, we\'re giving nature a helping hand.",
        DelayPresses = 1
    };
    local u141 = nil;
    local u142 = nil;
    local u143 = "Snow Machine";
    local u144 = nil;
    local u145 = nil;

    function v140.Cutscene() -- Line: 10
        -- upvalues: u143 (copy), u142 (ref), u141 (ref), u144 (copy), u145 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u142 then
            u142 = "CameraTarget";
        end;

        local v146 = game.Workspace.Toys[u143]:FindFirstChild(u142);
        local Position = v146.Position;

        if not u141 then
            u141 = "CameraPos";
        end;

        local WorldPosition = v146:FindFirstChild(u141).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u144 or 1, u145 or 9999999999999);
    end;

    v139[1], v139[2], v139[3], v139[4], v139[5], v139[6], v139[7], v139[8], v139[9], v139[10], v139[11], v139[12], v139[13], v139[14], v139[15] = "Winter is when Blue Bees truly excel.", "We crave the crisp, cool air. We thrive in the soothing snow.", "But sometimes winters are just a bit too mild for our liking.", v140, "With this Snow Machine, we\'ll be able to summon Snow Storms on command!", "Unfortunately, construction is still under way.", "If you and your swarm pitch in, we should have it operational in no time.", {
    Text = "Time to paint this Beesmas white and blue:",
    EndCutscene = true
}, "Collect 100,000,000 Blue Pollen...", "Defeat 5 Rare Puffshrooms on the Blue Flower Field...", "Defeat 5 Rare Puffshrooms on the Bamboo Field...", "Defeat 5 Rare Puffshrooms on the Pine Tree Forest...", "Collect 4 hours of Comforting Nectar...", "Collect 4 hours of Refreshing Nectar...", "And use 250 Snowflakes.";
    v138.Say = v139;
    v137.Start = v138;
    local v147 = {};
    local v148 = {};
    local v149 = {
        Text = "Just a few more adjustments and...",
        DelayPresses = 1
    };
    local u150 = nil;
    local u151 = nil;
    local u152 = "Snow Machine";
    local u153 = nil;
    local u154 = nil;

    function v149.Cutscene() -- Line: 10
        -- upvalues: u152 (copy), u151 (ref), u150 (ref), u153 (copy), u154 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u151 then
            u151 = "CameraTarget";
        end;

        local v155 = game.Workspace.Toys[u152]:FindFirstChild(u151);
        local Position = v155.Position;

        if not u150 then
            u150 = "CameraPos";
        end;

        local WorldPosition = v155:FindFirstChild(u150).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u153 or 1, u154 or 9999999999999);
    end;

    function v149.Action() -- Line: 1517
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BuckoXmas21");
    end;

    v148[1], v148[2], v148[3], v148[4], v148[5], v148[6], v148[7] = "Beautiful! The Snow Machine is just about ready to go.", v149, {
    Text = "It\'s online! Now that\'s cool.",

    Action = function() -- Line: 1523, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BuckoXmas21");
    end
}, "Using the Snow Machine, you\'ll be able to summon Snow Storms on command every 2 hours.", "Think of all those [Snowflakes]. I bet your friends will really appreciate it too.", {
    Text = "We here at the Blue HQ can\'t thank you enough.",
    EndCutscene = true
}, "Now it\'s time to enjoy our Blue Beesmas!";
    v147.Say = v148;
    v137.Finish = v147;
    p135:AddOverrideEvent(v137);
end;

function v1.InitOnett(p156) -- Line: 1545
    -- upvalues: BeesmasDecorations2020 (copy)
    p156:AddOverrideEvent({
        ForceSkipMain = true,
        Type = "Dialogue",
        StartReqs = { {
                Negate = true,
                Type = "Have Flags",
                Flags = { "Xmas2021Boost" }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Xmas2022Boost" }
            } },
        Start = {
            ActionTag = "ReceiveXmas2021Boost",
            Say = {},
            Requirements = { {
                    Type = "Before Deadline",
                    Deadline = 0
                }, {
                    Type = "Have Flags",
                    Negate = true,
                    Flags = { "Xmas2022Boost" }
                } },

            Action = function(p157) -- Line: 1689, Name: Action
                local PlayerTools = require(game.ServerStorage.PlayerTools);
                local Stats = PlayerTools.GetStats(p157);

                if not Stats then
                    return;
                end;

                local StatTools = require(game.ReplicatedStorage.StatTools);

                if StatTools.HasFlag(Stats, "Xmas2022Boost") then
                    return;
                end;

                StatTools.SetFlag(Stats, "Xmas2022Boost");
                PlayerTools.Alert(p157, "🎁 Happy Honeydays from Bee Swarm Simulator! 🎁", "Festive");
                local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                for _, v in ipairs({ {
                        Category = "Buff",
                        Type = "Honeyday Event",
                        Amount = 1
                    }, {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    }, {
                        Category = "Eggs",
                        Type = "StarJelly",
                        Amount = 1
                    }, {
                        Category = "Eggs",
                        Type = "Glitter",
                        Amount = 1
                    }, {
                        Category = "Eggs",
                        Type = "Honeysuckle",
                        Amount = 10
                    }, {
                        Category = "Eggs",
                        Type = "Whirligig",
                        Amount = 3
                    }, {
                        Category = "Eggs",
                        Type = "SmoothDice",
                        Amount = 3
                    }, {
                        Category = "Eggs",
                        Type = "Micro-Converter",
                        Amount = 3,
                        IgnoreCap = true
                    } }) do
                    v.Alert = true;
                    v.Logged = true;

                    if ItemPackages.CanGive(v, Stats, p157) then
                        ItemPackages.Give(v, Stats, p157);
                    end;
                end;
            end
        }
    });
    p156:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Bees",
                Amount = 30
            }, {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "OnettXmas2021" }
            } },
        Start = {
            Say = { "Is it snowing? I can\'t tell from in this... cave.." }
        },
        Options = {
            {
                Text = "Give Present to Onett.",
                ActionTag = "GivePresentOnettXmas2021",
                Requirements = { {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "Present",
                                Amount = 1
                            } }
                    }, {
                        Type = "Have Flags",
                        Negate = true,
                        Flags = { "OnettXmas2021" }
                    } },

                Action = function(p158) -- Line: 1772, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p158);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p158, "OnettXmas2021");
                    PlayerTools.Alert(p158, "🎁 Onett has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "Honeysuckle",
                            Amount = 25
                        }, {
                            Category = "Eggs",
                            Type = "Gumdrops",
                            Amount = 10
                        }, {
                            Category = "Eggs",
                            Type = "JellyBeans",
                            Amount = 5
                        }, {
                            Category = "Ornament",
                            Type = "Candy Cane Reindeer"
                        }, {
                            Category = "Buff",
                            Type = "Super Smoothie"
                        }, {
                            Category = "Buff",
                            Type = "Mountain Top Field Boost",
                            Amount = 3
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p158) then
                            ItemPackages.Give(v, Stats, p158);
                        end;
                    end;
                end,

                Response = {
                    Say = {
                        "What\'s that? Uh oh!",
                        "You didn\'t have to get me anything. Increasing the player count is a gift in itself.",
                        "But I guess it would be rude to not open it, right?",
                        "Ok well here I go!",
                        "...(krumple krumple)...",
                        "Wow!! It\'s a humidifier!",
                        "It does get really dry in here during the winter.",
                        "When it gets dry out, my skin starts acting up - gets really dry.",
                        "And my contacts start to irritate my eyes. So this is perfect!",
                        "I hope it\'s powerful enough to fill up this entire den, or whatever it is were standing in.",
                        "Anyways, I can\'t thank you enough. But I can give you this:",
                        "The [Candy Cane Reindeer Ornament]!",
                        "With it on the Beesmas Tree, you\'ll receive these boosts:",
                        "+25% Convert Rate",
                        "+25% Capacity on the Mountain Top Field",
                        "and +20% Pollen from Tools!",
                        "Now I\'m going to fill this humidifier up see how it works!",
                        "You keep on honeymaking cause this is the time of year to do it.",
                        "Make sure you\'re using your Planters and getting that Nectar.",
                        "Nectar can increase your pollen and convert rate by over double.",
                        "Pay attention to the 5 different Nectar types and where to get them, and it\'ll make progressing way easier.",
                        "And make sure to check out the Nectar Pot near the gate into this place.",
                        "For 5 [Tickets], you can store 1 Nectar type of your choice.",
                        "It\'ll be preserved until you come back to claim it. [Tickets] are a bit easier to get now so I\'d suggest using it.",
                        "Dapper Bear\'s supposed to really emphasize all this stuff, but somebody hasn\'t finished his quests yet...",
                        "Anyways, thanks a lot! Merry Beesmas!"
                    }
                }
            },
            {
                Text = "Talk to Onett."
            }
        }
    });
    local v159 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Bees",
                Amount = 30
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "OnettXmas21",
            DisplayName = "Onett\'s Yard Art on The Lid",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 25000000
                }, {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 25000000
                }, {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 25000000
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 21600
                }, {
                    Type = "Defeat Puffshrooms",
                    Zone = "Clover Field",
                    Amount = 25
                }, {
                    Type = "Defeat Puffshrooms",
                    Zone = "Pumpkin Patch",
                    Amount = 25
                }, {
                    Type = "Defeat Puffshrooms",
                    Zone = "Pineapple Patch",
                    Amount = 25
                }, {
                    Type = "Collect Tokens",
                    Tag = "Inspire",
                    Amount = 25
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ticket",
                    Amount = 25
                }, {
                    Type = "Collect Tokens",
                    Tag = "Royal Jelly",
                    Amount = 25
                }, {
                    Type = "Collect Tokens",
                    Tag = "Bean Bug",
                    Amount = 25,
                    DisplayAsFrom = "Bean Bugs"
                }, {
                    Type = "Catch Falling Beesmas Lights",
                    Amount = 25
                }, {
                    Type = "Use Items",
                    Item = "Whirligig",
                    Amount = 25
                }, {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 100
                }, {
                    Type = "Use Items",
                    Item = "LoadedDice",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 150000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Box-O-Frogs",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlackBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Beequip",
                    Type = "Peppermint Antennas",
                    Amount = 1
                }, {
                    Category = "Beequip",
                    Type = "Beesmas Top",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Xmas2021Tracker",
                    Amount = 1
                } }
        }
    };
    local v160 = {};
    local v161 = {};
    local v162 = {
        Text = "This scene is a metaphorical representation of how uh each year, we come together",
        DelayPresses = 1
    };
    local u163 = nil;
    local u164 = nil;
    local u165 = "Onett\'s Lid Art";
    local u166 = nil;
    local u167 = nil;

    function v162.Cutscene() -- Line: 10
        -- upvalues: u165 (copy), u164 (ref), u163 (ref), u166 (copy), u167 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u164 then
            u164 = "CameraTarget";
        end;

        local v168 = game.Workspace.Toys[u165]:FindFirstChild(u164);
        local Position = v168.Position;

        if not u163 then
            u163 = "CameraPos";
        end;

        local WorldPosition = v168:FindFirstChild(u163).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u166 or 1, u167 or 9999999999999);
    end;

    v161[1], v161[2], v161[3], v161[4], v161[5], v161[6], v161[7], v161[8], v161[9], v161[10], v161[11], v161[12], v161[13], v161[14], v161[15], v161[16] = "It\'s a new year! And that means it\'s time to put up my lid art. To celebrate the new year!", "No, it\'s not Beesmas related. Not everything is about Beesmas, although I do wish you a Merry Beesmas.", "Every year I put up some painted cardboard cut-outs on this lid that I\'ve been trying to open", "It really brings this place together. Plus it provokes some thought, right?", "But this year I\'m not quite done yet but... Here, take a look.", v162, "To look into the \"cradle\" of our upcoming opportunities.", "And, uh... That empty cradle itself symbolizes, the hope we have...", "(Cough) Um...", "So, you see Stick Bug? He\'s got a crown because he\'s the oldest and he\'s seen the most new years.", "And Spirit Bear has one because she\'s also old, and they\'re both wise...", "And Bumble Bee has one because of the rule of threes.", "I used a loose, free-hand, very rough style to embody the, like, the spontaneity", "We feel when we\'re, when it\'s a new year and it\'s a new you.", "I\'m going for a sort of baroque feel... with the chiaroscuro...", {
    Text = "But honestly it\'s just not there yet.",
    EndCutscene = true
};
    v161[17], v161[18], v161[19], v161[20], v161[21], v161[22], v161[23], v161[24], v161[25], v161[26], v161[27], v161[28], v161[29] = "There\'s something missing, not stylistically or metaphorically really", "Some special accent. But I\'m at a creative block, OK? I\'ve hit a wall.", "I\'ll need you and your bees to help inspire me, cause I\'ve tried everything.", "I think I\'ll need some Motivating Nectar to help me get through this funk.", "You can get some from Planters in the Mushroom, Spider, Stump, or Rose Fields.", "Collect some of this and that and maybe we\'ll come up with the perfect touch to finish my art.", "What can I add that\'ll really make it scream \"Happy New Year!\"?", "Oh, and before you go:", "If you notice your Planter plant start to turn brown, that means the field is degraded.", "Every time you harvest a Planter from a field, the field degrades a little bit, slowing growth.", "The browner the bulb, the slower the growth.", "The field will slowly return to normal in a few days, so don\'t worry.", "For the fastest growth, it\'s best to rotate your Planters around different fields.";
    v160.Say = v161;
    v159.Start = v160;
    local v169 = {};
    local v170 = {};
    local v171 = {
        Text = "To symbolize the new year...",
        DelayPresses = 1
    };
    local u172 = "CameraPosBaby";
    local u173 = "CameraTargetBaby";
    local u174 = "Onett\'s Lid Art";
    local u175 = nil;
    local u176 = nil;

    function v171.Cutscene() -- Line: 10
        -- upvalues: u174 (copy), u173 (ref), u172 (ref), u175 (copy), u176 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u173 then
            u173 = "CameraTarget";
        end;

        local v177 = game.Workspace.Toys[u174]:FindFirstChild(u173);
        local Position = v177.Position;

        if not u172 then
            u172 = "CameraPos";
        end;

        local WorldPosition = v177:FindFirstChild(u172).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u175 or 1, u176 or 9999999999999);
    end;

    function v171.Action() -- Line: 1954
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("OnettXmas21");
    end;

    v170[1], v170[2], v170[3], v170[4], v170[5], v170[6], v170[7], v170[8], v170[9], v170[10], v170[11], v170[12], v170[13], v170[14], v170[15], v170[16] = "OOH! I know! Seeing you complete that stuff gave me the perfect idea.", v171, {
    Text = "Why not add a new bee? A newbie. A new BORN bee! A Baby Bee!",

    Action = function() -- Line: 1960, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("OnettXmas21");
    end
}, "This is perfect! I admit that it\'s starting to look a little bit uhh festive", "And that really wasn\'t the goal. New Years is it\'s own distinct honeyday.", "But you can\'t fight inspiration, right? And when something fits, it just fits.", "Can\'t a piece of art be about 2 things at the same time? My art my rules.", "Anyways, now that it\'s done you can gander at my yard art once every 8 hours.", "When you do, it\'ll summon 3 temporary bees to join your swarm for 30 minutes.", "It\'ll also give you a variety of random gifts.", "And best of all, it\'ll summon a 🌟 Guiding Star 🌟 in a random field for you and your friends to use!", "Guiding Stars boost pollen and capacity for all players in the field.", "They usually go to fields you\'ve collected the least in, so they\'re a great way to catch up on your badges.", {
    Text = "This ought to help start your new year off on the right foot!",
    EndCutscene = true
}, "Let it always remind you that, each year is a new opportunity to be \"reborn\" as a BETTER beekeeper.", "See? It all came together! Art is awesome.";
    v170[17] = "Happy Honeydays, and Happy New Year!";
    v169.Say = v170;
    v159.Finish = v169;
    p156:AddOverrideEvent(v159);
end;

function v1.InitRileyBee(p178) -- Line: 1993
    -- upvalues: BeesmasDecorations2020 (copy)
    p178:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "RileyBeeTranslated" }
            }, {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Gifted Riley BeeXmas2021" }
            } },
        Start = {
            Say = { "Bucko Bee better not use that Snow Machine! It\'s TOO DANG COLD!" }
        },
        Options = {
            {
                Text = "Give Present to Gifted Riley Bee.",
                ActionTag = "GivePresentGifted Riley BeeXmas2021",
                Requirements = { {
                        Type = "Have Flags",
                        Flags = { "RileyBeeTranslated" }
                    }, {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "Present",
                                Amount = 1
                            } }
                    }, {
                        Type = "Have Flags",
                        Negate = true,
                        Flags = { "Gifted Riley BeeXmas2021" }
                    } },

                Action = function(p179) -- Line: 2034, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p179);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p179, "Gifted Riley BeeXmas2021");
                    PlayerTools.Alert(p179, "🎁 Gifted Riley Bee has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "SwirledWax",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "RedExtract",
                            Amount = 3
                        }, {
                            Category = "Ornament",
                            Type = "Electric Candle"
                        }, {
                            Category = "Buff",
                            Type = "Red Extract"
                        }, {
                            Category = "Buff",
                            Type = "Rose Field Boost",
                            Amount = 3
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p179) then
                            ItemPackages.Give(v, Stats, p179);
                        end;
                    end;
                end,

                Response = {
                    Say = { "NUH-UH! You didn\'t! You DID!", "Let me open it, let me open it!", "...(krumple krumple)...", "Whaaat? It\'s a [Dark Scythe]!!!!", "How on earth did you afford this?", "Do you realize how rare these are? We\'ve only got 1 in the whole HQ!", "Man, now I feel silly. I got you a gift too, but it\'s not even in the same league.", "Hope you\'ll like it anyways. It includes the [Electric Candle Ornament]!", "With that on the Beesmas Tree, you\'ll receive these boosts:", "+25% Convert Rate", "+25% Capacity in the Rose Field and Mushroom Field", "and +10% Pollen from Flames!", "Merry Beesmas! Now if you\'ll excuse me, I\'ve gotta setup my bPad, oh boy oh boy." }
                }
            },
            {
                Text = "Talk to Gifted Riley Bee."
            }
        }
    });
    local v180 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "RileyBeeTranslated" }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "RileyXmas21",
            DisplayName = "Riley Bee\'s Honeyday Candles",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 100000000
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Mushroom Field",
                    Amount = 5
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Strawberry Field",
                    Amount = 5
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Rose Field",
                    Amount = 5
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 14400
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 14400
                }, {
                    Type = "Spawn Flames",
                    Amount = 250
                }, {
                    Type = "Use Items",
                    Item = "SoftWax",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 250000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "RedExtract",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Xmas2021Tracker",
                    Amount = 1
                } }
        }
    };
    local v181 = {};
    local v182 = {};
    local v183 = {
        Text = "They\'ll provide enough heat to get Red HQ operational again.",
        DelayPresses = 1
    };
    local u184 = nil;
    local u185 = nil;
    local u186 = "Honeyday Candles";
    local u187 = nil;
    local u188 = nil;

    function v183.Cutscene() -- Line: 10
        -- upvalues: u186 (copy), u185 (ref), u184 (ref), u187 (copy), u188 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u185 then
            u185 = "CameraTarget";
        end;

        local v189 = game.Workspace.Toys[u186]:FindFirstChild(u185);
        local Position = v189.Position;

        if not u184 then
            u184 = "CameraPos";
        end;

        local WorldPosition = v189:FindFirstChild(u184).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u187 or 1, u188 or 9999999999999);
    end;

    v182[1], v182[2], v182[3], v182[4], v182[5], v182[6], v182[7], v182[8], v182[9], v182[10], v182[11], v182[12], v182[13], v182[14], v182[15], v182[16] = "This is the worst Beesmas ever!", "It\'s so cold the Fire Bees can\'t even ignite the flowers.", "Demon Bee is threatening to return to the underworld.", "And Spicy Bee\'s engine is freezing up!", "The Blue Bees are trying to make it even WORSE with their Snow Machine!", "But there\'s still hope... if we can ignite the Honeyday Candles.", v183, "But we\'ll need your help!", {
    Text = "Hurry up, before we all freeze to death:",
    EndCutscene = true
}, "Collect 100,000,000 Red Pollen...", "Defeat 5 Rare Puffshrooms on the Mushroom Field...", "Defeat 5 Rare Puffshrooms on the Strawberry Field...", "Defeat 5 Rare Puffshrooms on the Rose Field...", "Collect 4 hours of Satisfying Nectar...", "Collect 4 hours of Invigorating Nectar...", "Spawn 250 Flames...";
    v182[17] = "And use 10 Soft Wax.";
    v181.Say = v182;
    v180.Start = v181;
    local v190 = {};
    local v191 = {};
    local v192 = {
        Text = "Everyone look! The beekeeper\'s lighting the candles!",
        DelayPresses = 1
    };
    local u193 = nil;
    local u194 = nil;
    local u195 = "Honeyday Candles";
    local u196 = nil;
    local u197 = nil;

    function v192.Cutscene() -- Line: 10
        -- upvalues: u195 (copy), u194 (ref), u193 (ref), u196 (copy), u197 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u194 then
            u194 = "CameraTarget";
        end;

        local v198 = game.Workspace.Toys[u195]:FindFirstChild(u194);
        local Position = v198.Position;

        if not u193 then
            u193 = "CameraPos";
        end;

        local WorldPosition = v198:FindFirstChild(u193).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u196 or 1, u197 or 9999999999999);
    end;

    function v192.Action() -- Line: 2184
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("RileyXmas21");
    end;

    v191[1], v191[2], v191[3], v191[4], v191[5], v191[6], v191[7], v191[8], v191[9], v191[10], v191[11], v191[12] = "Hurry hurry hurry, light them up!", v192, {
    Text = "Yaaaaaaaaaaay! We\'re saved!",

    Action = function() -- Line: 2190, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("RileyXmas21");
    end
}, "With the Honeyday Candles lit, the Red Bees are back in action!", "Now every 4 hours, you can use it to recruit 3 temporary Red Bees for 30 minutes...", "And it\'ll also give you some Wax! Usually [Soft Wax], but sometimes rarer ones!", "Waxes can be used to upgrade a bee\'s Beequip.", "Beequips with higher potential are more likely to roll better stats.", "If you have a beequip with high potential and want to test your luck, test them out!", "To use a Wax, just drag it to the hive slot of the bee holding the Beequip you want to alter.", {
    Text = "It\'s pretty rad! Well, thanks for bringing warmth back to Beesmas.",
    EndCutscene = true
}, "Tell Bucko Bee the Snow Machine is powerless now! Happy Honeydays!";
    v190.Say = v191;
    v180.Finish = v190;
    p178:AddOverrideEvent(v180);
end;

function v1.InitStickBug(p199) -- Line: 2217
    -- upvalues: BeesmasDecorations2020 (copy)
    p199:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "StickBugTranslated" }
            }, {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Stick BugXmas2021" }
            } },
        Start = {
            Say = { "You beekeepers are funny with your seasonal traditions." }
        },
        Options = {
            {
                Text = "Give Present to Stick Bug.",
                ActionTag = "GivePresentStick BugXmas2021",
                Requirements = { {
                        Type = "Have Flags",
                        Flags = { "StickBugTranslated" }
                    }, {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "Present",
                                Amount = 1
                            } }
                    }, {
                        Type = "Have Flags",
                        Negate = true,
                        Flags = { "Stick BugXmas2021" }
                    } },

                Action = function(p200) -- Line: 2256, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p200);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p200, "Stick BugXmas2021");
                    PlayerTools.Alert(p200, "🎁 Stick Bug has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Micro-Converter",
                            Amount = 5,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "TropicalDrink",
                            Amount = 1
                        }, {
                            Category = "Ornament",
                            Type = "Partridge In A Stick Bug"
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p200) then
                            ItemPackages.Give(v, Stats, p200);
                        end;
                    end;

                    local StickBugChallenge = require(game.ServerStorage.StickBugChallenge);

                    if StickBugChallenge.IsRunning() then
                        return;
                    end;

                    local v201 = require(game.ServerStorage.PlayerTools).CheckStatReqs(p200, { {
                            Type = "Completed Quests",
                            Quests = { "StickBugXmas22" }
                        } }) and {
                        Festive = true
                    } or nil;
                    StickBugChallenge.Run(p200, v201);
                end,

                Response = {
                    Say = { "I won\'t judge though. We all move to our own beat.", "So, let\'s see what you\'ve brought me.", "...(krumple krumple)...", "It\'s a gamelan! A traditional Indonesian percussive instrument.", "I\'ve always appreciated the far-out hypnotic beats you can accomplish with these things.", "I really appreciate it and I\'ll put it to good use.", "But that\'ll have to wait." }
                }
            },
            {
                Text = "Talk to Stick Bug."
            }
        }
    });
    local v203 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "StickBugTranslated" }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "StickBugXmas21",
            DisplayName = "Stick Bug\'s Nymph Hats",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 44000000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 10000000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 6000000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Amount = 5000000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Stick Bug",
                    Amount = 250,
                    DisplayAsFrom = "Stick Bug"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Defense Totem",
                    Amount = 150,
                    DisplayAsFrom = "Stick Bug Defense Totems"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Puffshroom",
                    Amount = 1000,
                    DisplayAsFrom = "Puffshrooms"
                }, {
                    Type = "Defeat Puffshrooms",
                    Zone = "Sunflower Field",
                    Rarity = "Epic",
                    Amount = 1
                }, {
                    Type = "Defeat Puffshrooms",
                    Level = 15,
                    Amount = 1
                }, {
                    Type = "Catch Falling Coconuts",
                    Amount = 500
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Turpentine",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Bitterberry",
                    Amount = 250,
                    IgnoreCap = true
                }, {
                    Category = "Beequip",
                    Type = "Pinecone",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2021Tracker",
                    Amount = 1
                } },

            OnComplete = function(u202) -- Line: 2374, Name: OnComplete
                task.spawn(function() -- Line: 2375
                    -- upvalues: u202 (copy)
                    task.wait(2);

                    if not require(game.ServerStorage.PlayerTools).IsActive(u202) then
                        return;
                    end;

                    local StickBugChallenge = require(game.ServerStorage.StickBugChallenge);

                    if StickBugChallenge.IsRunning() then
                        return;
                    end;

                    StickBugChallenge.Run(u202, {
                        Festive = true
                    });
                end);
            end
        }
    };
    local v204 = {};
    local v205 = {};
    local v206 = {
        Text = "The Stick Nymphs have definitely noticed. And now they want in on the fashion fun.",
        DelayPresses = 1
    };
    local u207 = nil;
    local u208 = nil;
    local u209 = "Festive Nymphs";
    local u210 = nil;
    local u211 = nil;

    function v206.Cutscene() -- Line: 10
        -- upvalues: u209 (copy), u208 (ref), u207 (ref), u210 (copy), u211 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u208 then
            u208 = "CameraTarget";
        end;

        local v212 = game.Workspace.Toys[u209]:FindFirstChild(u208);
        local Position = v212.Position;

        if not u207 then
            u207 = "CameraPos";
        end;

        local WorldPosition = v212:FindFirstChild(u207).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u210 or 1, u211 or 9999999999999);
    end;

    v205[1], v205[2], v205[3], v205[4], v205[5], v205[6] = "Hey there flesh-bug.", "Your bees are looking pretty fresh with their Beesmas Beequips.", v206, "They\'re pretty bummed about being left out. Can\'t even get them to dance.", "We\'ve got to cheer them up. Think you could help me make some hats for the nymphs?", {
    Text = "If you do, I\'ll make it worth your while.",
    EndCutscene = true
};
    v204.Say = v205;
    v203.Start = v204;
    local v213 = {};
    local v214 = {};
    local v215 = {
        Text = "These hats\'ll be a perfect fit. Go ahead Nymphs, try them on.",
        DelayPresses = 1
    };
    local u216 = nil;
    local u217 = nil;
    local u218 = "Festive Nymphs";
    local u219 = nil;
    local u220 = nil;

    function v215.Cutscene() -- Line: 10
        -- upvalues: u218 (copy), u217 (ref), u216 (ref), u219 (copy), u220 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u217 then
            u217 = "CameraTarget";
        end;

        local v221 = game.Workspace.Toys[u218]:FindFirstChild(u217);
        local Position = v221.Position;

        if not u216 then
            u216 = "CameraPos";
        end;

        local WorldPosition = v221:FindFirstChild(u216).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u219 or 1, u220 or 9999999999999);
    end;

    function v215.Action() -- Line: 2421
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("StickBugXmas21");
    end;

    v214[1], v214[2], v214[3], v214[4], v214[5], v214[6], v214[7], v214[8] = "You pulled through, flesh-bug.", v215, {
    Text = "Nice! They look dapper in those things, and they\'re cheering up already.",

    Action = function() -- Line: 2428, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("StickBugXmas21");
    end
}, "Now that the Stick Nymphs have hats, Festive Nymphs may spawn during challenges you start with me.", "Festive Nymphs give improved loot, and grant a stack of \"Festive Nymph Blessing\" when you defeat them.", "That blessing gives bonus Capacity, Instant Bee Gather Conversion, Honey Per Pollen, and Bee Attack.", "It stacks up to 250 times and lasts 8 hours. Should be a nice boost to your hive.", {
    Text = "My Stick Nymphs are happy and raring to go. How about we test their new hats out now.",
    EndCutscene = true
};
    v213.Say = v214;
    v203.Finish = v213;
    p199:AddOverrideEvent(v203);
end;

function v1.InitSpiritBear(p222) -- Line: 2451
    -- upvalues: BeesmasDecorations2020 (copy)
    p222:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Bees",
                Amount = 35
            }, {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Spirit BearXmas2021" }
            } },
        Start = {
            Say = { "Mmmm...mhmm...(she\'s murmuring to herself with her eyes close)..." }
        },
        Options = {
            {
                Text = "Give Present to Spirit Bear.",
                ActionTag = "GivePresentSpirit BearXmas2021",
                Requirements = { {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "Present",
                                Amount = 1
                            } }
                    }, {
                        Type = "Have Flags",
                        Negate = true,
                        Flags = { "Spirit BearXmas2021" }
                    } },

                Action = function(p223) -- Line: 2492, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p223);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p223, "Spirit BearXmas2021");
                    PlayerTools.Alert(p223, "🎁 Spirit Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "Glitter",
                            Amount = 3,
                            IgnoreCap = true
                        }, {
                            Category = "Ornament",
                            Type = "Memory Match"
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p223) then
                            ItemPackages.Give(v, Stats, p223);
                        end;
                    end;

                    require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
                    require(game.ServerStorage.GameEffectsServer).Run({
                        Type = "WindySwarm",
                        Field = "Dandelion Field",
                        Count = 1,
                        Level = 8
                    });
                    task.spawn(function() -- Line: 2536
                        task.wait(2);
                        local WindShrine = require(game.ServerStorage.WindShrine);
                        WindShrine.PlaySound(1);
                        WindShrine.BlowChimes();
                    end);
                end,

                Response = {
                    Say = {
                        "I\'ve been counting [Snowflakes] all day as they fall onto the fields.",
                        "(Yawn)",
                        "Oh, it\'s quite hypnotic! I keep losing count because, well, it\'s like counting sheep.",
                        "At one point, though, I counted. What was it... Over 50 [Snowflakes]?",
                        "I lost count that time though because of a Snow Storm. I mean, I can\'t keep up with that.",
                        "...",
                        "Snow everywhere, like frosting on our Beesmas cake!",
                        "Decorated with all these delightful contraptions this year. Like that wreath.",
                        "Hehehh, Black Bear, bless his heart. Look at that Honey Wreath. I won\'t say more...",
                        "Oh, but Mother Bear\'s Gingerbread House! Oh, I like that one.",
                        "...(she\'s staring into the distance)...",
                        "Is that a [Snowflake]? Or...",
                        "Hmm. I\'m tired of counting. I\'m bored now.",
                        "Why bother with something so mundane, during the most exciting time of the year!",
                        "Bee Bear, oh that precious fool. Don\'t tell him I called him a fool.",
                        "Not that he would mind. To think that we mere mortal bears could offend a honeyday deity.",
                        "Anyways, that sweet, jovial bear, he brightens up the entire mountain during the darkest days of the year.",
                        "How did we even make it through the winters before him?",
                        "Well, I mean, I do remember...",
                        "It wasn\'t so bad. We still celebrated, we just didn\'t focus so much on the bees.",
                        "Not that you bees don\'t deserve it! Bee Bear is completely right about that.",
                        "We celebrated the passing of the year in a more general sense.",
                        "We still ate a lot of the same food, did similar customs, it just felt a little more... off the cusp.",
                        "We still put ornaments on a tree, you see, we just didn\'t have a special name for it.",
                        "Or did we?",
                        "Hmmm... Was it...",
                        "Oh, like I\'ll ever remember.",
                        "Mother always had a tree, and we always dolled it up for winter.",
                        "Left it up much longer than we probably should have, we were never... punctual.",
                        "But it was always so, so full of ornaments! Everyone was jealous of our tree.",
                        "Perhaps the only time our hoarding tendencies were a source of envy. Hah!",
                        "And things really took off as Beesmas became more and more of a thing.",
                        "Mother couldn\'t help herself, any time she saw an ornament on sale.",
                        "Mmhmm. And some of those - completely unnecessary, Mother.",
                        "The only thing more imposing than our tree was the size of our debt.",
                        "How did we even get approved for so many credit cards? Yaach...",
                        "But it was worth it. You can\'t put a price on Beesmas Magic.",
                        "Well, you can, sort of. Just take a look at Bee Bear\'s Catalog. But you understand what I mean.",
                        "Those debts are long gone, and here I am countless years later still reminicing about our trees.",
                        "Mother\'s tastes for ornaments - they were well considered.",
                        "...(she\'s staring off in the distance)...",
                        "...32...",
                        "Or was it?",
                        "Drats. I\'ve lost count again.",
                        "I can\'t help myself! I see the [Snowflakes] and I just start...",
                        "But it\'s too hard! And it\'s boring. Let\'s do something else.",
                        "What have you come to see me about, anyhow, dear? What\'s that you\'re holding - it\'s for me?",
                        "Oh! A gift!",
                        "Will you open it for Spirit Bear? My hands are full, you know. And sore.",
                        "...(You open the present for Spirit Bear)...",
                        "...(krumple krumple)...",
                        "Oh no! Oh no no no! This - this is just too much!",
                        "It\'s a... picture frame? With no picture.",
                        "...",
                        "A what now? It\'s electronic?",
                        "Oh dear you know I\'m no good with electronics.",
                        "Is this a television? No?",
                        "What? A digital picture frame?",
                        "The only digits I understand are the 10 on my paws, dear.",
                        "I appreciate it, I do! I\'ll try my best to get some use out of it.",
                        "I could just, tape a photo on it. Nooo... I\'ll do it. I\'ll figure it out.",
                        "Thank you, you\'re so sweet.",
                        "...",
                        "OK, goodbye now.",
                        "...",
                        "Oh! YOUR gift! Yes yes I have one for you!",
                        "A few things, actually. Including my [Memory Match Ornament]!",
                        "With that on the tree, well, I don\'t quite recall what it does.",
                        "You can check the tree yourself.",
                        "(Yawn)",
                        "First, why not go check out that strange [Snowflake] in the Dandelion Field.",
                        "Merry Beesmas, dear!"
                    }
                }
            },
            {
                Text = "Talk to Spirit Bear."
            }
        }
    });
    local v225 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Bees",
                Amount = 35
            }, {
                Type = "Completed Quests",
                Quests = { "Spirit\'s Starter" }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "SpiritBearXmas21b",
            DisplayName = "Spirit Bear\'s Galentine\'s Shrine",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 220000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Rose Field",
                    Amount = 60000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 60000000
                },
                {
                    Type = "Collect Goo",
                    Color = "Red",
                    Amount = 4400000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Windy Bee",
                    Amount = 100,
                    DisplayAsFrom = "Wild Windy Bee"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Sparkles",
                    Amount = 100,
                    DisplayAsFrom = true
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 43200
                },
                {
                    Type = "Use Items",
                    Item = "Glitter",
                    Amount = 3
                },
                {
                    Type = "Use Items",
                    Item = "CloudVial",
                    Amount = 33
                },
                {
                    Type = "Match Pairs",
                    Amount = 33
                },
                {
                    Type = "Share Jelly Beans",
                    Amount = 33
                },
                {
                    Type = "Donate To Wind Shrine",
                    Item = "Strawberry",
                    Amount = 333
                },
                {
                    Type = "Donate To Wind Shrine",
                    Item = "SoftWax",
                    Amount = 33
                },
                {
                    Type = "Donate To Wind Shrine",
                    Item = "HardWax",
                    Amount = 3
                },
                {
                    Type = "Donate To Wind Shrine",
                    Item = "RedExtract",
                    Amount = 3
                },
                {
                    Type = "Donate To Wind Shrine",
                    Item = "StarJelly",
                    Amount = 1
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 500000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "FestivePlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "WhiteBalloon",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Beequip",
                    Type = "Horn Ornament",
                    Amount = 1,
                    Quality = 0.75
                }, {
                    Category = "Beequip",
                    Type = "Poinsettia",
                    Amount = 1,
                    Quality = 0.75
                }, {
                    Category = "Eggs",
                    Type = "Xmas2021Tracker",
                    Amount = 1
                } },

            OnComplete = function(p224) -- Line: 2692, Name: OnComplete
                require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
            end
        }
    };
    local v226 = {};
    local v227 = {};
    local v228 = {
        Text = "Staring at the Wind Shrine all day is certainly nice, mhmm. But not nicer than sleep.",
        DelayPresses = 1
    };
    local u229 = nil;
    local u230 = nil;
    local u231 = "Galentines Shrine";
    local u232 = nil;
    local u233 = nil;

    function v228.Cutscene() -- Line: 10
        -- upvalues: u231 (copy), u230 (ref), u229 (ref), u232 (copy), u233 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u230 then
            u230 = "CameraTarget";
        end;

        local v234 = game.Workspace.Toys[u231]:FindFirstChild(u230);
        local Position = v234.Position;

        if not u229 then
            u229 = "CameraPos";
        end;

        local WorldPosition = v234:FindFirstChild(u229).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u232 or 1, u233 or 9999999999999);
    end;

    v227[1], v227[2], v227[3], v227[4], v227[5], v227[6], v227[7], v227[8], v227[9], v227[10], v227[11], v227[12], v227[13], v227[14], v227[15], v227[16] = "(Yawn)", "Mmm. One lick of Winter and I can already hear hibernation calling.", "I am in fact a bear, dear. An already quite tired one at that.", "I ought to be asleep in a cozy den, snug as a Bean Bug.", "Poor old Spirit Bear awake all winter, just so that I can help guide you beekeepers", "Fighting against my nature. A losing battle. I could give out any second!", "Pity pity pity me. Hah. (Yawn)", "...", "No, no. I would never hibernate through Beesmas.", "Well, maybe through Beesmas. But never, never through Galentine\'s Day.", "Not Valentine\'s Day, dear. We don\'t do that here. This is a ROBLOX game.", "GALEntine\'s Day. Gale is another word for wind. There\'s another priceless piece of info from Spirit Bear.", "...(Yawn)...", "Oooh, anyhow. If you expect me to stay up any longer I\'ll need your help to get me blood going.", "I need some Galentine\'s decorations to remind me why waking life is so worth it.", v228;
    v227[17], v227[18], v227[19], v227[20], v227[21], v227[22], v227[23], v227[24], v227[25], v227[26], v227[27], v227[28], v227[29], v227[30], v227[31], v227[32] = "Won\'t you help me spruce it up for Galentine\'s Day? Make it look all, mmm, lovey dovey.", "Yes.", "A little bit of pink, a little red...", "Some hearts... Ooooh yes! That ought to do it!", "Nothing says \"reverence for the wind\" like slapping a coat of paint over a sacred site.", {
    Text = "Mmhmm.",
    EndCutscene = true
}, "No, but honestly. It\'s all in good fun. Windy Bee knows.", "Don\'t you know.", "...", "You better know. Because it\'s Galentine\'s Day.", "Anyways, if you help me celebrate wind and love - not just romantic love but, you know. Loooooove!", "Love for the wind and love for the bees, love for the sake of love...", "If you help me celebrate it by decorating the Wind Shrine then, well...", "Then, I just might skip hibernation this year completely.", "Think of all the many more months you\'ll have to spend with me", "All the ramblings and rantings...";
    v227[33], v227[34], v227[35], v227[36], v227[37], v227[38], v227[39], v227[40], v227[41], v227[42], v227[43], v227[44], v227[45], v227[46] = "Hah. Ok I\'ll stop before I scare you away.", "Mmhmm, just like the countless others I\'ve scared off in my day.", "(Yawn)", "Ok, well wake me up when it starts coming along...", "You\'ll need quite a bit of Satisfying Nectar to adhear everything together...", "You do know where to get some, yes?", "From Planters in the Dandelion Field, Bamboo Field, or Pine Tree Forest, yes?", "Did the Dapper Bear not tell you? Tsk tsk.", "Handsome little thing needs to do a little less primping and a lot more teaching.", "Reminds me of a young Spirit Bear, when I was my own priority. And you beekeepers were just background fluff.", "Hah! You\'re all still fluff, and I\'m still dangerously dapper. Hehe.", "Well hurry along now. Doll up that shrine, feel free to get creative.", "(Yawn)", "Do hurry though, before I give into my natural winter tendencies...";
    v226.Say = v227;
    v225.Start = v226;
    local v235 = {};
    local v236 = {};
    local v237 = {
        Text = "Looks like your bees are finishing it up just now...",
        DelayPresses = 1
    };
    local u238 = nil;
    local u239 = nil;
    local u240 = "Galentines Shrine";
    local u241 = nil;
    local u242 = nil;

    function v237.Cutscene() -- Line: 10
        -- upvalues: u240 (copy), u239 (ref), u238 (ref), u241 (copy), u242 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u239 then
            u239 = "CameraTarget";
        end;

        local v243 = game.Workspace.Toys[u240]:FindFirstChild(u239);
        local Position = v243.Position;

        if not u238 then
            u238 = "CameraPos";
        end;

        local WorldPosition = v243:FindFirstChild(u238).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u241 or 1, u242 or 9999999999999);
    end;

    function v237.Action() -- Line: 2785
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("SpiritBearXmas21b");
    end;

    v236[1], v236[2], v236[3], v236[4], v236[5], v236[6], v236[7], v236[8], v236[9], v236[10], v236[11], v236[12], v236[13], v236[14], v236[15], v236[16] = "(Yawn)", "All aboard the gravy trai-", "Oh! Oh. I\'m up, I\'m up.", "Still winter, huh?", "...(She closes her eyes again)...", "...", "Hmmm, just savoring that cool soothing air...", "...", "....", "I\'m up. Don\'t worry.", "...", "(Yawn)", "(She jolts open her eyes and straightens up a bit)", "Ok! Lets see what you\'ve done with the shrine.", v237, {
    Text = "Ooo how lovely! Certainly worth getting up for!",

    Action = function() -- Line: 2791, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("SpiritBearXmas21b");
    end
};
    v236[17], v236[18], v236[19], v236[20], v236[21], v236[22], v236[23], v236[24], v236[25], v236[26], v236[27], v236[28], v236[29], v236[30], v236[31], v236[32] = "It perfectly embodies the winds of love, which blow us around, leave us without a paddle.", "The winds in our sail that casts us away towards exotic shores", "Into embraces that are as warm as they are unfamiliar, might feel as right as they do wrong", "Those gales of chance we call romance - responsible for all love (and hate)", "That\'ve carved us out of formless wax, through an endless series of gentle breezes and violent gusts", "Bent our desires like the branches of a young and unsturdy tree, to conform with a greater movement", "That of love, which is us, became us, brings us together - all without a care for our say!", "A river doesn\'t ask a bend if it wants to be a pond.", "The moon doesn\'t ask the sea if it\'s ready to rise or fall.", "Time doesn\'t stop when you break your clock", "And the winds don\'t ask the trees when they\'d like to move their leaves!", "The Galentine\'s Shrine reminds us that we\'re all just a bunch of lost-in-love fools!", "Blown around by a greater force that both beyond us, and became us. True love!", {
    Text = "(Cough)",
    EndCutscene = true
}, "Mmhm.", "That\'s nice.";
    v236[33], v236[34], v236[35], v236[36], v236[37], v236[38], v236[39], v236[40], v236[41], v236[42], v236[43], v236[44], v236[45], v236[46], v236[47], v236[48] = "...(She gazes at the Galentine\'s Shrine)...", "How can I ever repay you and your bees?", "I know. I knooow.", "...(She digs around in her Petal Belt)...", "...(She pulls out a rolled up piece of paper)...", "...(She leans over and whispers in your ear as she hands it over)...", "my winter memory match password. don\'t share it...", "with this, you can use the winter memory match. costs snowflakes. gives good stuff. shhhh, just take it.", "Ok! That\'s it!", "...", "No, no it\'s not.", "I forgot to mention: I\'ve heard - I can\'t confirm, but I\'ve heard...", "If you donate enough [Strawberries] to the Galentine\'s Shrine, you might just fall in love!", "With who or what? Who knows! That\'s the beauty of it.", "If you\'re feeling adventurous, you could give it a try.", "I\'m not saying you should, I\'m no Aphrodite.";
    v236[49], v236[50], v236[51], v236[52], v236[53], v236[54], v236[55] = "But you can, if you like. It\'s Beesmas, you can do whatever you like during Beesmas.", "Thank you dear for all your hard work! I promise I won\'t hibernate this winter so that I can admire it.", "(Yawn)", "I won\'t hibernate, no. I\'ll just...", "I\'ll just nap here and there...", "...", "Cause it\'s so, soo cold in the winter...";
    v235.Say = v236;
    v225.Finish = v235;
    p222:AddOverrideEvent(v225);
end;

function v1.InitGummyBear(p244) -- Line: 2847
    -- upvalues: BeesmasDecorations2020 (copy)
    local u245 = { {
            Type = "Completed Quests",
            Quests = { "GummyBearXmas21" }
        } };

    local function tpPlayerBack(p246) -- Line: 2860
        local Character = p246.Character;

        if not Character then
            return;
        end;

        local SpawnPos = p246:WaitForChild("SpawnPos", 1);

        if SpawnPos and SpawnPos.Value.p.Y > -1000 then
            Character:MoveTo(SpawnPos.Value.Position);

            return;
        end;

        Character:MoveTo(workspace.SpawnLocation.Position + Vector3.new(0, 5, 0));
    end;

    p244:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Gummy BearXmas2021" }
            } },
        Start = {
            Say = { "A beekeeper approaches, Gummy Bee!" }
        },
        Options = {
            {
                Text = "Give Present to Gummy Bear.",
                ActionTag = "GivePresentGummy BearXmas2021",
                Requirements = { {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "Present",
                                Amount = 1
                            } }
                    }, {
                        Type = "Have Flags",
                        Negate = true,
                        Flags = { "Gummy BearXmas2021" }
                    } },

                Action = function(p247) -- Line: 2915, Name: Action
                    -- upvalues: u245 (copy)
                    local PlayerTools = require(game.ServerStorage.PlayerTools);

                    if not PlayerTools.CheckStatReqs(p247, u245) then
                        return;
                    end;

                    local Stats = PlayerTools.GetStats(p247);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p247, "Gummy BearXmas2021");
                    PlayerTools.Alert(p247, "🎁 Gummy Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "PurplePotion",
                            Amount = 10,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "Neonberry",
                            Amount = 50,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "Gumdrops",
                            Amount = 150,
                            IgnoreCap = true
                        }, {
                            Category = "Ornament",
                            Type = "Gummy Globe"
                        }, {
                            Category = "Buff",
                            Type = "Coconut Field Boost",
                            Amount = 3
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p247) then
                            ItemPackages.Give(v, Stats, p247);
                        end;
                    end;
                end,

                Response = {
                    Say = function() -- Line: 2953, Name: Say
                        -- upvalues: u245 (copy)
                        return require(game.ReplicatedStorage.ClientStatTools).CheckReqs(u245) and { "What is that in your two hands, Gummy Soldier?", "A customary delivery... A gesture of GOO-d will.", "Gummy Bee and I permit you to open it for us.", "...(krumple krumple)...", "OH! You\'ve brought live ammunition. A case of hand GOO-nades!", "How EXPLOSIVELY sweet. I will put these to good use gumming up a village or two. KABOOM!", "In exchange, my gooey grunt, I give you this:", "The [Gummy Globe Ornament]! Let it serve as a constant reminder that better days WILL COME.", "And the unbearably bitter and salty states of all worlds will give way to a SWEET future.", "ALL worlds will be GOOnited when Gummy Bee and I are through.", "And with that ornament on your wooden plant, you\'ll receive the following boosts to aid in our GOO CRUCADE.", "+10% Capacity", "+25% Coconut Field Capacity", "+1% Critical Chance", "And +10% Goo!", "Now go GOO UP the pathetic Beesmas festivities once and for all!" } or { "A box wrapped in colorful paper... a gift?", "You believe you\'re worthy of exchanging gifts with US? HAH", "We do not accept trifles from meager meat-based civilians.", "Prove yourself by completing our quest and we may reconsider." };
                    end
                }
            },
            {
                Text = "Talk to Gummy Bear."
            },
            {
                Text = "Return to your hive.",
                ActionTag = "GBTeleportToHive",
                Action = tpPlayerBack,
                Response = {
                    Say = { "Back to work, soldier!" }
                }
            }
        }
    });
    p244:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "Gummy BearXmas2021" },
                Or = {
                    Type = "Have Items",
                    Negate = true,
                    Items = { {
                            Category = "Eggs",
                            Type = "Present",
                            Amount = 1
                        } }
                }
            }, {
                Type = "Completed Quests",
                Quests = { "GummyBearXmas21" }
            } },
        Start = {
            Say = { "A beekeeper approaches, Gummy Bee!" }
        },
        Options = {
            {
                Text = "Talk to Gummy Bear."
            },
            {
                Text = "Return to your hive.",
                ActionTag = "GBTeleportToHive",
                Action = tpPlayerBack,
                Response = {
                    Say = { "Back to work, soldier!" }
                }
            }
        }
    });
    local v248 = {
        StartReqs = { {
                Type = "Have Items",
                Items = { {
                        Category = "Accessory",
                        Type = "Gummy Mask"
                    } }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "GummyBearXmas21",
            DisplayName = "Gummy Bear\'s Goo Years Beacon",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Goo",
                    Amount = 100000000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Gumdrops",
                    Amount = 250
                }, {
                    Type = "Use Items",
                    Item = "Gumdrops",
                    Amount = 1000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Gummy Ability",
                    Amount = 1000,
                    DisplayAsFrom = "Gummy Bee"
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Mountain Top Field",
                    Amount = 25
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Legendary",
                    Amount = 5
                }, {
                    Type = "Defeat Puffshrooms",
                    Level = 17,
                    Amount = 1
                }, {
                    Type = "Use Toy",
                    Toy = "Blue Cannon",
                    Amount = 25
                }, {
                    Type = "Use Toy",
                    Toy = "Yellow Cannon",
                    Amount = 25
                }, {
                    Type = "Use Toy",
                    Toy = "Red Cannon",
                    Amount = 25
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 250000000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 500
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 100,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 15,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 15,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "AtomicTreat",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SuperSmoothie",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Beequip",
                    Type = "Icicles",
                    Amount = 1
                }, {
                    Category = "Beequip",
                    Type = "Toy Drum",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2021Tracker",
                    Amount = 1
                } }
        }
    };
    local v249 = {};
    local v250 = {};
    local v251 = {
        Text = "This beacon requires a lot of goo to activate...",
        DelayPresses = 1
    };
    local u252 = nil;
    local u253 = nil;
    local u254 = "Gummy Beacon";
    local u255 = 0;
    local u256 = nil;

    function v251.Cutscene() -- Line: 10
        -- upvalues: u254 (copy), u253 (ref), u252 (ref), u255 (copy), u256 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u253 then
            u253 = "CameraTarget";
        end;

        local v257 = game.Workspace.Toys[u254]:FindFirstChild(u253);
        local Position = v257.Position;

        if not u252 then
            u252 = "CameraPos";
        end;

        local WorldPosition = v257:FindFirstChild(u252).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u255 or 1, u256 or 9999999999999);
    end;

    v250[1], v250[2], v250[3], v250[4], v250[5], v250[6], v250[7], v250[8], v250[9], v250[10], v250[11], v250[12], v250[13] = "Gummy Bee and I have been watching your progress.", "You\'ve crafted the mask, and begun your march down the sweet and sticky path of a Gummy Soldier.", "GOO-d decision, beekeeper. Now PROVE yourself to me!", "The asinine Bee Bear has overstayed his welcome on your mountain.", "Let\'s bring a swift and gooey end to Beesmas, and usher in the New Year - the GOO YEAR!", "GUNK UP their gaudy decorations with the might of your [Gumdrops]!", "Light up the sky with OOEY GOOEY GUMMY EXPLOSIONS!", "And pave the way for a full on Goo Year\'s Invasion.", v251, "You\'ll also need to defeat many Puffshrooms to collect the intel required for its operation.", "But when it\'s charged, Gummy Bee and I will be able to begin phase 2!", {
    Text = "YOU are the front line of the Gummy Empire!",
    EndCutscene = true
}, "Through you, a saccharinely sweet ending to Beesmas is imminent! HAH!";
    v249.Say = v250;
    v248.Start = v249;
    v248.Ongoing = {
        Say = { "A new year, a GOO YEAR, has begun!", "Your goo year\'s resolution: Prepare the beacon at once." },
        Action = tpPlayerBack
    };
    local v258 = {};
    local v259 = {};
    local v260 = {
        Text = "Gummy Bee, initiate confiGOOration sequence.",
        DelayPresses = 1
    };
    local u261 = nil;
    local u262 = nil;
    local u263 = "Gummy Beacon";
    local u264 = 0;
    local u265 = nil;

    function v260.Cutscene() -- Line: 10
        -- upvalues: u263 (copy), u262 (ref), u261 (ref), u264 (copy), u265 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u262 then
            u262 = "CameraTarget";
        end;

        local v266 = game.Workspace.Toys[u263]:FindFirstChild(u262);
        local Position = v266.Position;

        if not u261 then
            u261 = "CameraPos";
        end;

        local WorldPosition = v266:FindFirstChild(u261).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u264 or 1, u265 or 9999999999999);
    end;

    function v260.Action() -- Line: 3158
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("GummyBearXmas21");
    end;

    v259[1], v259[2], v259[3], v259[4], v259[5], v259[6], v259[7], v259[8], v259[9] = "GOO-d work, soldier! The beacon is nearly charged!", v260, "Aligning sugar signals... proceeding with pectin protocol...", {
    Text = "HAHAH! The Gummy Beacon is online!",

    Action = function() -- Line: 3165, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("GummyBearXmas21");
    end
}, "With this, you can teleport Gummy Bee and myself to the mountain for a Gummy Siege every 8 hours.", "Using my Gummy Cannon, I\'ll bombard the flowers with GLORIOUS [GUMDROPS] AND GOO...", "While my Gummy Bees aid you in a swift and brutally goo-ful blitz!", {
    Text = "Bee Bear was a FOOL to drag Beesmas on this long.",
    EndCutscene = true
}, "It ends now! Let\'s usher in the GOO YEAR with a BANG!";
    v258.Say = v259;
    v248.Finish = v258;
    p244:AddOverrideEvent(v248);
end;

function v1.InitHoneyBee(p267) -- Line: 3188
    -- upvalues: BeesmasDecorations2020 (copy)
    p267:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Bees",
                Amount = 15
            }, {
                Type = "Equip Accessory",
                Accessory = "Honey Mask"
            }, {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Honey BeeXmas2021" }
            } },
        Start = {
            Say = { "Bzzz zzz zzuh..." }
        },
        Options = {
            {
                Text = "Give Present to Honey Bee.",
                ActionTag = "GivePresentHoney BeeXmas2021",
                Requirements = { {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "Present",
                                Amount = 1
                            } }
                    }, {
                        Type = "Equip Accessory",
                        Accessory = "Honey Mask"
                    }, {
                        Type = "Have Flags",
                        Negate = true,
                        Flags = { "Honey BeeXmas2021" }
                    } },

                Action = function(p268) -- Line: 3235, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p268);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p268, "Honey BeeXmas2021");
                    PlayerTools.Alert(p268, "🎁 Honey Bee has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "Micro-Converter",
                            Amount = 5,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "HoneyBeeJelly",
                            Amount = 1,
                            IgnoreCap = true
                        }, {
                            Category = "Ornament",
                            Type = "Bag Of Honey"
                        }, {
                            Category = "Buff",
                            Type = "Conversion Boost",
                            Amount = 4
                        }, {
                            Category = "Buff",
                            Type = "Pine Tree Forest Boost",
                            Amount = 3
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p268) then
                            ItemPackages.Give(v, Stats, p268);
                        end;
                    end;

                    PlayerTools.SetFlag(p268, "Honey BeeXmas2020");
                    PlayerTools.SetFlag(p268, "HoneyXmas21Fix", true);
                end,

                Response = {
                    Say = { "Bzzz buz ZZ! ZZZZZ BZZ BZZZZ!!!", "...(krumple krumple)...", "(You open up the [Present] for Honey Bee)", "(The box is filled to the brim with honey)", "BUZZZZZZZUH BZZZZZZZ! Bzz zz zz!", "(Honey Bee\'s eye open wide with joy)", "(You can tell it\'s very grateful)", "Bzzzz zzz buzz bz BUZ zz.", "(Honey Bee pulls out a platic bag full of honey)", "(Inside floats a crude plastic figurine of Honey Bee)", "Zzzz!", "(You can sense that with this on the Beesmas Tree, you\'ll receive these boosts:)", "(+10% Convert Rate)", "(+10% Capacity)", "(+5% Mark Duration)", "(And +10% Honey From Tokens)", "Bzz zuh Buzz buzz BuzzZuhz (Honey Bee smiles warmly)" }
                }
            },
            {
                Text = "Talk to Honey Bee."
            }
        }
    });
    local v270 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Items",
                Items = { {
                        Category = "Accessory",
                        Type = "Honey Mask"
                    } }
            }, {
                Type = "Completed Quests",
                Quests = { "BlackBearXmas21" }
            }, {
                Type = "Have Bees",
                Amount = 15
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "HoneyBeeXmas21",
            DisplayName = "Honey Bee\'s Honey Wreath?",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Conversion Links",
                    Amount = 99999,
                    Description = "Complete 99,999 Honey Conversion Links"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 99999
                }, {
                    Type = "Use Items",
                    Item = "Treat",
                    Amount = 9999
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey Gift",
                    Amount = 999
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "HoneysuckleUses",
                    Amount = 999,
                    Description = "Use 999 Honeysuckles"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey Wreath",
                    Amount = 99,
                    DisplayAsFrom = "the Honey Wreath"
                }, {
                    Type = "Use Toy",
                    Toy = "Honey Dispenser",
                    Amount = 9
                }, {
                    Type = "Use Items",
                    Item = "Micro-Converter",
                    Amount = 9
                }, {
                    Type = "Use Items",
                    Item = "Enzymes",
                    Amount = 9
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 99999999
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 9
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 99999,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 9
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 9
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 9
                }, {
                    Category = "Eggs",
                    Type = "SoftWax",
                    Amount = 9,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 9,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 9,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Xmas2021Tracker",
                    Amount = 1
                } },

            OnComplete = function(p269) -- Line: 3377, Name: OnComplete
                require(game.ServerStorage.Honeystorm).Trigger("Honey Bee");
            end
        }
    };
    local v271 = {};
    local v272 = {};
    local v273 = {
        Text = "Buzz bzzz? Bzz bzz? BZ BZZ?",
        DelayPresses = 1
    };
    local u274 = nil;
    local u275 = nil;
    local u276 = "Honey Bee Wreath";
    local u277 = 0.5;
    local u278 = nil;

    function v273.Cutscene() -- Line: 10
        -- upvalues: u276 (copy), u275 (ref), u274 (ref), u277 (copy), u278 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u275 then
            u275 = "CameraTarget";
        end;

        local v279 = game.Workspace.Toys[u276]:FindFirstChild(u275);
        local Position = v279.Position;

        if not u274 then
            u274 = "CameraPos";
        end;

        local WorldPosition = v279:FindFirstChild(u274).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u277 or 1, u278 or 9999999999999);
    end;

    v272[1], v272[2], v272[3], v272[4], v272[5], v272[6], v272[7] = "Bzzzz... BUZZ BZZZZ! Buzzz zz ZZ?", "(Honey Bee sounds concerned)", v273, "(It\'s staring longingly towards the Honey Wreath)", "(Its buzz sounds woefully disappointed)", {
    Text = "Buzz bzz zuh... zz...",
    EndCutscene = true
}, "ZUHZZ BUZZUH!";
    v271.Say = v272;
    v270.Start = v271;
    local v280 = {};
    local v281 = {};
    local v282 = {
        Text = "(Honey Bee smiles towards the Honey Wreath)",
        DelayPresses = 1
    };
    local u283 = nil;
    local u284 = nil;
    local u285 = "Honey Bee Wreath";
    local u286 = nil;
    local u287 = nil;

    function v282.Cutscene() -- Line: 10
        -- upvalues: u285 (copy), u284 (ref), u283 (ref), u286 (copy), u287 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u284 then
            u284 = "CameraTarget";
        end;

        local v288 = game.Workspace.Toys[u285]:FindFirstChild(u284);
        local Position = v288.Position;

        if not u283 then
            u283 = "CameraPos";
        end;

        local WorldPosition = v288:FindFirstChild(u283).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u286 or 1, u287 or 9999999999999);
    end;

    function v282.Action() -- Line: 3414
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("HoneyBeeXmas21");
    end;

    v281[1], v281[2], v281[3], v281[4], v281[5], v281[6], v281[7], v281[8], v281[9], v281[10], v281[11] = "Bzz zzuh zuh!", v282, "(Its smile grows more and more grotesquely wide)", {
    Text = "BUZZZUH!!",

    Action = function() -- Line: 3421, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("HoneyBeeXmas21");
    end
}, "(Pure satisfaction can be felt in the bee\'s gaze)", "Bzzz zzz buzz zuh. Zuh zuzh zhhzhh zzz zuh zuh.", {
    Text = "Buzz buzz zuh. Zzzz ZZZZ bzz.",
    EndCutscene = true
}, "(You aren\'t sure what the bee is trying to say)", "(But somehow you can sense that the Honey Wreath will now grant 50% more honey)", "(And that it\'ll summon a Lvl 20 Honey Bee with each use... maybe)", "Buzz buzz!";
    v280.Say = v281;
    v270.Finish = v280;
    p267:AddOverrideEvent(v270);
end;

function v1.InitBubbleBeeMan(p289) -- Line: 3450
    -- upvalues: BeesmasDecorations2020 (copy)
    local u290 = { {
            Type = "Give Presents",
            Amount = 14
        } };
    p289:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Bubble Bee ManXmas2021" }
            } },
        Start = {
            Say = { "😐" }
        },
        Options = {
            {
                Text = "Give Present to Bubble Bee Man.",
                ActionTag = "GivePresentBubble Bee ManXmas2021",
                Requirements = { {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "Present",
                                Amount = 1
                            } }
                    }, {
                        Type = "Have Flags",
                        Negate = true,
                        Flags = { "Bubble Bee ManXmas2021" }
                    } },

                Action = function(p291) -- Line: 3496, Name: Action
                    -- upvalues: u290 (copy)
                    local PlayerTools = require(game.ServerStorage.PlayerTools);

                    if not PlayerTools.CheckStatReqs(p291, u290) then
                        return;
                    end;

                    local Stats = PlayerTools.GetStats(p291);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p291, "Bubble Bee ManXmas2021");
                    PlayerTools.Alert(p291, "🎁 Bubble Bee Man has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Box-O-Frogs",
                            Amount = 5,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "TicketPlanter",
                            Amount = 1,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "BuoyantBeeJelly",
                            Amount = 1,
                            IgnoreCap = true
                        }, {
                            Category = "Ornament",
                            Type = "Bread Climp"
                        }, {
                            Category = "Buff",
                            Type = "Mushroom Field Boost",
                            Amount = 4
                        }, {
                            Category = "Buff",
                            Type = "Cactus Field Boost",
                            Amount = 4
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p291) then
                            ItemPackages.Give(v, Stats, p291);
                        end;
                    end;
                end,

                Response = {
                    Say = function() -- Line: 3538, Name: Say
                        -- upvalues: u290 (copy)
                        return require(game.ReplicatedStorage.ClientStatTools).CheckReqs(u290) and { "Wow... so you\'re really out of characters to give presents too...", "Kind of suspicious not going to lie", "I mean, uhhhhhhhh", "Thaaaaaaanks... friend...", "Just, er, could you open it for me I don\'t really have a body", "...(krumple krumple)...", "Oh, it\'s a, it\'s a $10 ROBLOX gift card", "I\'ve never played ROBLOX. I\'m a man, not a baby.", "I mean uh - I mean - that came out kind of mean...", "You\'re not a baby. You\'re, uh.. you\'re Bee Bear\'s special helper", "(cough)", "And thanks to you and your cool bee swarm™, everyone got a present this year", "And uh, yeah. I guess the spirit of Beesmas is, it\'s a good thing right", "...", "So, like, do you want this gift card?", "Actually wait, no I\'ll... I\'m going to sell it... sorry. but thanks", "Bye" } or { "Ooooh... uh...", "Ok, well. Yeah, first, thanks.", "But uhhh no thanks. No. Just no.", "I mean, er... I\'m the one whose supposed to make you give the gifts", "You give them out, you spread that Beesmas cheer, that\'s on you", "And, right. Ok so you\'re doing that now, but don\'t do it to me.", "I don\'t need gifts, like - What\'s the point? What?", "Have you given a present to everyone else yet?? Huh? Huh??", "Huh?", "...", "I didn;\'t; think so" };
                    end
                }
            },
            {
                Text = "Talk to Bubble Bee Man."
            }
        }
    });
    local v292 = {
        StartReqs = { {
                Type = "Completed Quests",
                Quests = { "BeeBear21_20" }
            }, {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Xmas2021Tracker",
                        Amount = 14
                    } }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            DisplayName = "B.B.M\'s Naughty List",
            Name = "BBM21",
            Theme = "Xmas",
            Expiration = 0,
            Requirements = { {
                    Type = "Completed Quests",
                    Quests = { "BeeBear21_20" }
                }, {
                    Type = "Have Items",
                    Items = { {
                            Category = "Eggs",
                            Type = "Xmas2021Tracker",
                            Amount = 14
                        } }
                }, {
                    Type = "Before Deadline",
                    Deadline = 0
                } },
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Amount = 1800088675309
                },
                {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 555808090210
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Stump Field",
                    Amount = 7779311
                },
                {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Zone = "Stump Field",
                    Amount = 13333333337
                },
                {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Zone = "Dandelion Field",
                    Amount = 13333333337
                },
                {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Zone = "Coconut Field",
                    Amount = 13333333337
                },
                {
                    Type = "Collect Tokens",
                    Amount = 779311
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 366587
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Planter In Blue Flower Field",
                    Amount = 72,
                    DisplayAsFrom = "Planters in the Blue Flower Field"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Planter In Pumpkin Patch",
                    Amount = 70,
                    DisplayAsFrom = "Planters in the Pumpkin Patch"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Planter In Clover Field",
                    Amount = 68,
                    DisplayAsFrom = "Planters in the Clover Field"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Planter In Strawberry Field",
                    Amount = 66,
                    DisplayAsFrom = "Planters in the Strawberry Field"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Planter In Mountain Top Field",
                    Amount = 64,
                    DisplayAsFrom = "Planters in the Mountain Top Field"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Planter In Dandelion Field",
                    Amount = 62,
                    DisplayAsFrom = "Planters in the Dandelion Field"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Puffshroom",
                    Amount = 24221,
                    DisplayAsFrom = "Puffshrooms"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Festive Nymph",
                    Amount = 1234,
                    DisplayAsFrom = "Festive Nymphs"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Soft Wax",
                    Amount = 555
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Whirligig",
                    Amount = 146
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Blue Extract",
                    Amount = 8
                },
                {
                    Type = "Use Items",
                    Item = "FieldDice",
                    Amount = 123
                },
                {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 4321
                },
                {
                    Type = "Use Items",
                    Item = "CausticWax",
                    Amount = 9
                },
                {
                    Type = "Pop Bubbles",
                    Amount = 33331
                },
                {
                    Type = "Catch Mythic Meteors",
                    Amount = 888
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Pepper Patch",
                    Amount = 22
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Epic",
                    Zone = "Bamboo Field",
                    Amount = 1
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Epic",
                    Zone = "Pine Tree Forest",
                    Amount = 1
                },
                {
                    Type = "Defeat Puffshrooms",
                    Level = 18,
                    Amount = 5
                },
                {
                    Type = "Defeat Puffshrooms",
                    Level = 19,
                    Amount = 1
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 2
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Tunnel Bear",
                    Amount = 2
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Stump Snail",
                    Amount = 2
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 19
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5111999999995
                }, {
                    Category = "Eggs",
                    Type = "Blueberry",
                    Amount = 11117,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PinkBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RedBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "WhiteBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlackBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Box-O-Frogs",
                    Amount = 11,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PreciseBeeJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BubbleBee",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2021Tracker",
                    Amount = 1
                } }
        },
        Unready = {
            Say = { "🎵 I C U When youre.. when you\'re asleeping and 🎵 (?)", "I KNOW when you\';re, not asleep... you\'re awake", "🎵 And when you\'ve been bad or good. I know I know I know. 🎵", "So be good for the sake of.. just making the world how you\'d want it to be...", "(couhg)", "And from everything I\'ve seen you are NOT ready for my quest.", "So Why don\'t you make like a bus, and drive to the next bus stop", "DRive to each bus stop and pick up the passengers,", " and by bus stop I mean the other NPCs. Like go talk to the other NPCs and uh", "By passengers, I mean their quest... like the different tasks of their quests", "And deliver them to their \"destinations\" i.e. complete their quests.", "And then maybe drive that bus back over to me", "And by that bus... I mean you...", "??????" }
        }
    };
    local v293 = {};
    local v294 = { "Nice and naught y", "good and evil", "WHat\'s it all mean?", "What wha whys it gotta be so black and white?", "(cough) uhh why? Whu whu where\'s the nuance?", "I\'ll tell you why: I\'ve got a list to write.", "Each n every bodys either THIS or THAT", "Have they been a GOOD one? Or a you know what", "You know it when you see it, man", "Good is good - like, did you do you chores?", "Sitting on here playing ROBLOX but did you do you chores?", "How about donating to 1000 charities? Huh?", "Any naughty thoughts? thoughts count too. you got something to hide huh???", "You think yuor nice???? I\'ll be the judge", "Theres no hiding from me buster I see right through your game", "..." };
    local v295 = {
        Text = "This is my Naughty List. It\'s uh.. work in progress",
        DelayPresses = 1
    };
    local u296 = nil;
    local u297 = nil;
    local u298 = "Naughty List";
    local u299 = 1;
    local u300 = nil;

    function v295.Cutscene() -- Line: 10
        -- upvalues: u298 (copy), u297 (ref), u296 (ref), u299 (copy), u300 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u297 then
            u297 = "CameraTarget";
        end;

        local v301 = game.Workspace.Toys[u298]:FindFirstChild(u297);
        local Position = v301.Position;

        if not u296 then
            u296 = "CameraPos";
        end;

        local WorldPosition = v301:FindFirstChild(u296).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u299 or 1, u300 or 9999999999999);
    end;

    v294[17], v294[18], v294[19], v294[20], v294[21], v294[22], v294[23], v294[24], v294[25], v294[26], v294[27] = "Naaaaah I\'m.. err/.. I\'m just joshing you", "But really I do need your help here, like for real.", v295, "I need yoiur help to finish it, we need to see whose been naughty huh", "So complete my quest and somehow that\'ll give me the info I need", "You do a bunch of stupid stuff while I straight up spy on the entire world", "Togetherr..... we\'ll be unstoppable. We\'ll have this list done in no time.", "no naughties getting away from us this year no way no how", "They do the deeds, they get the coal.", {
    Text = "So lets get to it whose been naughty or nice",
    EndCutscene = true
}, "Check em all out then check em all twice (???)";
    v293.Say = v294;
    v292.Start = v293;
    v292.Ongoing = {
        Say = { "I dropped my pen off the bear gate" }
    };
    local v302 = {};
    local v303 = {};
    local v304 = {
        Text = "Well I\'d better get to writing names down then",
        DelayPresses = 1
    };
    local u305 = nil;
    local u306 = nil;
    local u307 = "Naughty List";
    local u308 = nil;
    local u309 = nil;

    function v304.Cutscene() -- Line: 10
        -- upvalues: u307 (copy), u306 (ref), u305 (ref), u308 (copy), u309 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u306 then
            u306 = "CameraTarget";
        end;

        local v310 = game.Workspace.Toys[u307]:FindFirstChild(u306);
        local Position = v310.Position;

        if not u305 then
            u305 = "CameraPos";
        end;

        local WorldPosition = v310:FindFirstChild(u305).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u308 or 1, u309 or 9999999999999);
    end;

    function v304.Action() -- Line: 3815
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("Naughty List");
    end;

    v303[1], v303[2], v303[3], v303[4], v303[5], v303[6], v303[7], v303[8], v303[9], v303[10], v303[11], v303[12], v303[13], v303[14], v303[15], v303[16] = "So whose been naughty? everybody?", "Brown Bear? Stick Bug? Your own grandma?", "All the children in the entire world?", "All of them naughty. just like I thought.", "ju Just lkie I thought. The whole dang lot", v304, "Don\'t worry, uh... I\'m magic so it\'ll only take a second.", "...(scribble scribble)...", {
    Text = "OK that\'s good enough.",

    Action = function() -- Line: 3825, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("Naughty List");
    end
}, "Now that we\'ve got their names, you can  punish everyone using the Naughty List every 8 hours.", "You\'ll just have to try it to see what it does. Because I\'m over this.", {
    Text = "Whose idea was it to drag out Beesmas into march anyways?",
    EndCutscene = true
}, "Like, I\'m sort of the boss of Beesmas, and even I\'m sick of it.", "Bee Bear\'s the one who won\'t let it go. He\'s... he has a problem.", "Besmas Beesmas is special to me too, but like, too much of a good thing, you know", "But whatever? Merry Beesmas.";
    v303[17] = "Keep beliving in me and, uh... never be naughty or else";
    v302.Say = v303;
    v292.Finish = v302;
    p289:AddEvent(v292);
end;

function v1.InitDapperBear(p311) -- Line: 3852
    -- upvalues: BeesmasDecorations2020 (copy)
    p311:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "MetDapper" }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Dapper BearXmas2021" }
            } },
        Start = {
            Say = { "You\'re free to warm yourself up in my shop." }
        },
        Options = {
            {
                Text = "Give Present to Dapper Bear.",
                ActionTag = "GivePresentDapper BearXmas2021",
                Requirements = { {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "Present",
                                Amount = 1
                            } }
                    }, {
                        Type = "Have Flags",
                        Negate = true,
                        Flags = { "Dapper BearXmas2021" }
                    } },

                Action = function(p312) -- Line: 3889, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p312);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p312, "Dapper BearXmas2021");
                    PlayerTools.Alert(p312, "🎁 Dapper Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "TicketPlanter",
                            Amount = 1,
                            IgnoreCap = true
                        }, {
                            Category = "Beequip",
                            Type = "Warm Scarf",
                            Amount = 1,
                            Quality = 0.85
                        }, {
                            Category = "Ornament",
                            Type = "Potpourri"
                        }, {
                            Category = "Buff",
                            Type = "Spider Field Boost",
                            Amount = 3
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p312) then
                            ItemPackages.Give(v, Stats, p312);
                        end;
                    end;
                end,

                Response = {
                    Say = {
                        "A gift for me? But we hardly know each other.",
                        "That must mean whatever\'s in this box is based off first impressions.",
                        "Well, let\'s see how you\'ve sized me up.",
                        "...(krumple krumple)...",
                        "Ah! So you think I look smart, huh?",
                        "It\'s a book: a Brief History of The Bee Swarm Simulator Mountain.",
                        "Guess you\'ll be relieved to hear that I do in fact dabble in books,",
                        "And I often turn to history as a primary source for inspiration.",
                        "Thanks, cool stranger.",
                        "Would you think it weird if I had some gifts waiting for you too?",
                        "If you did - I wouldn\'t mind.",
                        "I got you some [Snowflakes], a [Ticket Planter],",
                        "A [Warm Scarf], and something I made myself:",
                        "The [Potpourri Ornament].",
                        "It\'s filled with flowers and leaves I grew in my Planters.",
                        "The fragrance is pretty strong... but hey, smells like Beesmas.",
                        "With this on the tree, you\'ll receive the following boosts:",
                        "+25% Convert Rate",
                        "+25% Capacity in the Dandelion Field",
                        "And +5% Nectar.",
                        "You\'re not the only one who judges a book by it\'s cover.",
                        "That\'s why I think we\'ll be good friends soon enough."
                    }
                }
            },
            {
                Text = "Talk to Dapper Bear."
            }
        }
    });
    local v313 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "MetDapper" }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "DapperBearXmas21",
            DisplayName = "Dapper Bear\'s Samovar",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 500000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Rose Field",
                    Amount = 300000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Amount = 300000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 300000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Paper Planter",
                    Amount = 15,
                    DisplayAsFrom = "Paper Planters"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Plastic Planter",
                    Amount = 20,
                    DisplayAsFrom = "Plastic Planters"
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Comforting",
                    Amount = 7200
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 7200
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 7200
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 7200
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 7200
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Honeysuckle",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Beequip",
                    Type = "Single Mitten",
                    Amount = 1,
                    Quality = 0.75
                }, {
                    Category = "Eggs",
                    Type = "Xmas2021Tracker",
                    Amount = 1
                } }
        }
    };
    local v314 = {};
    local v315 = {};
    local v316 = {
        Text = "Something that\'ll warm you right up straight down to your bones.",
        DelayPresses = 1
    };
    local u317 = "CamDialoguePos";
    local u318 = nil;
    local u319 = "Samovar";
    local u320 = nil;
    local u321 = nil;

    function v316.Cutscene() -- Line: 10
        -- upvalues: u319 (copy), u318 (ref), u317 (ref), u320 (copy), u321 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u318 then
            u318 = "CameraTarget";
        end;

        local v322 = game.Workspace.Toys[u319]:FindFirstChild(u318);
        local Position = v322.Position;

        if not u317 then
            u317 = "CameraPos";
        end;

        local WorldPosition = v322:FindFirstChild(u317).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u320 or 1, u321 or 9999999999999);
    end;

    v315[1], v315[2], v315[3], v315[4], v315[5], v315[6], v315[7], v315[8], v315[9], v315[10], v315[11], v315[12] = "So as you can probably tell, I\'m still setting this place up.", "But I\'d like to participate too. In the Beesmas festivities.", "You\'d welcome me in, right? Couldn\'t turn a stranger away on a honeyday.", "Heh. Well, what if I had something to share?", v316, "This is a Samovar. A bit derelict, not unlike some of you beekeepers I see trotting around.", "But with a little TLC, we can use it to brew up some potent spiced Nectar. Perfect for winter.", "Nectar is absolutely essential for collecting pollen fast, and of course for making honey.", "And this Samovar is a perfect supplemental source for Nectar of all types.", {
    Text = "I can tell you\'re intrigued. I was too on my first trip to Tula.",
    EndCutscene = true
}, "If you and your bees help me gather some pollen and Nectar,", "I\'ll play host and heat it up for us.";
    v314.Say = v315;
    v313.Start = v314;
    local v323 = {};
    local v324 = {};
    local v325 = {
        Text = "That\'s all I\'ll need to polish this thing up.",
        DelayPresses = 1
    };
    local u326 = "CamDialoguePos";
    local u327 = nil;
    local u328 = "Samovar";
    local u329 = nil;
    local u330 = nil;

    function v325.Cutscene() -- Line: 10
        -- upvalues: u328 (copy), u327 (ref), u326 (ref), u329 (copy), u330 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u327 then
            u327 = "CameraTarget";
        end;

        local v331 = game.Workspace.Toys[u328]:FindFirstChild(u327);
        local Position = v331.Position;

        if not u326 then
            u326 = "CameraPos";
        end;

        local WorldPosition = v331:FindFirstChild(u326).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u329 or 1, u330 or 9999999999999);
    end;

    function v325.Action() -- Line: 4044
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("DapperBearXmas21", "CamDialoguePos");
    end;

    v324[1], v324[2], v324[3], v324[4], v324[5], v324[6], v324[7], v324[8], v324[9], v324[10], v324[11], v324[12], v324[13], v324[14], v324[15], v324[16] = "Nice to see you didn\'t come back empty handed.", v325, "...(scrub scrub)...", {
    Text = "Mmhmm. See, a Diamond Bee in the rough.",

    Action = function() -- Line: 4051, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("DapperBearXmas21", "CamDialoguePos");
    end
}, "I lugged this antique Samovar in my carry-on on my way back from Moscow.", "Had to leave a few Beequips behind to make room. Worth it though.", "You can use the Samovar once every 6 hours for some Nectar, Honeysuckles, and other rewards", "The Nectar you get will always be a random type, and starts at 1 hour.", "Each time you use it over the Winter event, the amount of Nectar goes up by 5 minutes (up to 4 hours).", "As the Samovar\'s brew gets stronger, you\'ll also get more Honeysuckles.", {
    Text = "Use it enough and you might be surprised how much joy it can bring you.",
    EndCutscene = true
}, "Just don\'t drink it too fast - pace yourself. Samovar is something you\'re supposed to savor, I\'ve heard.", "Oh, and if you aren\'t familiar with Honeysuckles...", "Honeysuckles cause half of your bees to instantly convert pollen from your bag when your bag becomes full.", "This can help you stay on the field longer before having to return to the hive.", "To use them, you can toggle them on in your Egg Menu. I\'ll give you a few to try out.";
    v324[17], v324[18], v324[19] = "Well, thank you for including me in this year\'s Beesmas fun.", "I\'ll have more quests for you over the coming weeks.", "Happy Honeydays! Stay warm out there.";
    v323.Say = v324;
    v313.Finish = v323;
    p311:AddOverrideEvent(v313);
end;

return v1;