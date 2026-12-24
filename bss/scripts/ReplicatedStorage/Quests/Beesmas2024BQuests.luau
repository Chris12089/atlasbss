-- Decompiled with Potassium's decompiler.

local v1 = {};
local BeesmasDecorations2020 = require(game.ReplicatedStorage.BeesmasDecorations2020);
local Value = game.ReplicatedStorage.Xmas2024BDeadline.Value;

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
    -- upvalues: Value (copy)
    p8:AddOverrideEvent({
        Type = "Options",
        StartReqs = {
            {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Mother BearXmas2024B" }
            } },
        Start = {
            Say = { "The Honeydays bring the bees so much joy!" }
        },
        Options = {
            {
                Text = "Give Present to Mother Bear.",
                ActionTag = "GivePresentMother BearXmas2024B",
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
                        Flags = { "Mother BearXmas2024B" }
                    } },

                Action = function(p9) -- Line: 73, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p9);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p9, "Mother BearXmas2024B");
                    PlayerTools.Alert(p9, "🎁 Mother Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "Glue",
                            Amount = 3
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
                    Say = { "What\'s this! Oooh you shouldn\'t have!", "Now let\'s see what you got me.", "...(krumple krumple)...", "Ohhh! It\'s a little pendant necklace!", "Just what could be inside?", "...(click)...", "Aww! It\'s a picture of my cubs having fun at camp!", "Boy do I miss them. This\'ll help though!", "Thank you so much! I\'ve got some presents for you as well, including the [Stuffed Heart Ornament]!", "With that on the tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Strawberry Field", "And +10% Pollen from Bee Gathering!", "Make sure to cherish the time with your bees this Beemas! That\'s what it\'s all about!" }
                }
            },
            {
                Text = "Talk to Mother Bear."
            }
        }
    });
    local v11 = {
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "MotherBearXmas24B",
            DisplayName = "Mother Bear\'s Gingerbread House",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Goo",
                    Amount = 5000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Treat",
                    Amount = 40
                }, {
                    Type = "Collect Tokens",
                    Tag = "Strawberry",
                    Amount = 20
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blueberry",
                    Amount = 20
                }, {
                    Type = "Collect Tokens",
                    Tag = "Gumdrops",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 100,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },

            OnComplete = function(p10) -- Line: 195, Name: OnComplete
                local PlayerTools = require(game.ServerStorage.PlayerTools);
                local Stats = PlayerTools.GetStats(p10);

                if not Stats then
                    return;
                end;

                local TotalPlaytime = PlayerTools.GetTotalPlaytime(p10, true);

                if not TotalPlaytime then
                    return;
                end;

                Stats.SystemTimes.GingerbreadPlaytime = TotalPlaytime;
            end,

            Expiration = Value
        }
    };
    local v12 = {};
    local v13 = {};
    local v14 = {
        Text = "But I\'m struggling a little bit this year. I\'m not the craftiest, but I try!",
        DelayPresses = 1
    };
    local u15 = nil;
    local u16 = nil;
    local u17 = "Gingerbread House";
    local u18 = nil;
    local u19 = nil;

    function v14.Cutscene() -- Line: 10
        -- upvalues: u17 (copy), u16 (ref), u15 (ref), u18 (copy), u19 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u16 then
            u16 = "CameraTarget";
        end;

        local v20 = game.Workspace.Toys[u17]:FindFirstChild(u16);
        local Position = v20.Position;

        if not u15 then
            u15 = "CameraPos";
        end;

        local WorldPosition = v20:FindFirstChild(u15).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u18 or 1, u19 or 9999999999999);
    end;

    v13[1], v13[2], v13[3], v13[4], v13[5], v13[6], v13[7], v13[8], v13[9], v13[10], v13[11], v13[12] = "Sweets are great for eating, but also for decorating and having some fun!", "My favorite Beesmas activity has to be building Gingerbread Houses", v14, "Say, would you and your bees be willing to help me complete this year\'s house?", "If we work as a team, I think we can still salvage it!", {
    Text = "I\'ll need some Goo to act as glue, and a few different types Tokens!",
    EndCutscene = true
}, "Use [Gumdrops] to cover flowers in Goo, then gather from those flowers to get bonus honey.", "Collect 5,000 Goo...", "Collect 40 [Treat] Tokens...", "Collect 20 [Strawberry] Tokens...", "Collect 20 [Blueberry] Tokens...", "And collect 10 [Gumdrops] Tokens!";
    v12.Say = v13;
    v11.Start = v12;
    local v21 = {};
    local v22 = {};
    local v23 = {
        Text = "Let\'s just stack it all together and...",
        DelayPresses = 1
    };
    local u24 = nil;
    local u25 = nil;
    local u26 = "Gingerbread House";
    local u27 = nil;
    local u28 = nil;

    function v23.Cutscene() -- Line: 10
        -- upvalues: u26 (copy), u25 (ref), u24 (ref), u27 (copy), u28 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u25 then
            u25 = "CameraTarget";
        end;

        local v29 = game.Workspace.Toys[u26]:FindFirstChild(u25);
        local Position = v29.Position;

        if not u24 then
            u24 = "CameraPos";
        end;

        local WorldPosition = v29:FindFirstChild(u24).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u27 or 1, u28 or 9999999999999);
    end;

    function v23.Action() -- Line: 250
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateAnticipation("MotherBearXmas24B");
    end;

    v22[1], v22[2], v22[3], v22[4], v22[5], v22[6], v22[7], v22[8], v22[9], v22[10] = "Perfect! This ought to do!", v23, {
    Text = "There! Looks so adorably tasty.",

    Action = function() -- Line: 258, Name: Action
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateCompletion("MotherBearXmas24B");
    end
}, "Now that it\'s complete, the Gingerbread House will generate [Gingerbread Bears] for you!", "For every 2 hours you spend in game, it will generate 1 [Gingerbread Bear].", "The [Gingerbread Bears] generate even if you forget to check the house.", "Whenever you do check it, it\'ll give all the stored [Gingerbread Bears] to you!", "[Gingerbread Bears] are beloved by bees, and even have a chance to turn them Gifted!", "In addition, you can also use them to purchase special things in Bee Bear\'s Catalog.", "They\'re only here during this time of year, so be sure to stock up!";
    v21.Say = v22;
    v11.Finish = v21;
    p8:AddOverrideEvent(v11);
end;

function v1.InitBlackBear(p30) -- Line: 278
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p30:AddOverrideEvent({
        Type = "Options",
        StartReqs = {
            {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Black BearXmas2024B" }
            } },
        Start = {
            Say = { "Oh, hello there!" }
        },
        Options = {
            {
                Text = "Give Present to Black Bear.",
                ActionTag = "GivePresentBlack BearXmas2024B",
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
                        Flags = { "Black BearXmas2024B" }
                    } },

                Action = function(p31) -- Line: 314, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p31);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p31, "Black BearXmas2024B");
                    PlayerTools.Alert(p31, "🎁 Black Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25
                        }, {
                            Category = "Eggs",
                            Type = "Micro-Converter",
                            Amount = 10,
                            IgnoreCap = true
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

                        if ItemPackages.CanGive(v, Stats, p31) then
                            ItemPackages.Give(v, Stats, p31);
                        end;
                    end;
                end,

                Response = {
                    Say = { "A present for me? How thoughtful!", "I wonder what it could be...", "...(krumple krumple)...", "Wow! It\'s a Vicious Bee themed back scratcher!", "The prongs look like [Stingers]. Yikes!", "I\'ve never been a fan of Vicious Bee. It\'s straight up scary and rude.", "But my arms are pretty short, so this will really come in handy. Thanks!", "I\'ve got gifts for you as well! Including the [Honey Jar Ornament]!", "With this on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Sunflower Field", "and +5% Honey Per Pollen!", "That should help your honeymaking this Beesmas! Happy Honeydays!" }
                }
            },
            {
                Text = "Talk to Black Bear."
            }
        }
    });
    local v32 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "BlackBearXmas24B",
            DisplayName = "Black Bear\'s Honey Wreath",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Convert Pollen",
                    AtHive = true,
                    Amount = 10000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Amount = 1000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 1000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 1000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 25
                }, {
                    Type = "Collect Tokens",
                    Tag = "Leaves",
                    Amount = 5,
                    DisplayAsFrom = true
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 20000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Whirligig",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v33 = {};
    local v34 = {};
    local v35 = {
        Text = "But as you can see, it\'s looking a bit generic.",
        DelayPresses = 1
    };
    local u36 = nil;
    local u37 = nil;
    local u38 = "Honey Wreath";
    local u39 = nil;
    local u40 = nil;

    function v35.Cutscene() -- Line: 10
        -- upvalues: u38 (copy), u37 (ref), u36 (ref), u39 (copy), u40 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u37 then
            u37 = "CameraTarget";
        end;

        local v41 = game.Workspace.Toys[u38]:FindFirstChild(u37);
        local Position = v41.Position;

        if not u36 then
            u36 = "CameraPos";
        end;

        local WorldPosition = v41:FindFirstChild(u36).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u39 or 1, u40 or 9999999999999);
    end;

    v34[1], v34[2], v34[3], v34[4], v34[5], v34[6], v34[7], v34[8], v34[9], v34[10], v34[11], v34[12], v34[13] = "Winter in Bee Swarm Simulator is the best time for honeymaking!", "That\'s because of all the helpful decorations us bears put up around the map.", "They aren\'t just for looks: they help the beekeepers make more honey!", "Every year, I put up a Wreath to motivate everyone,", v35, "If you and your bees help me decorate it, we\'ll all be able to admire it.", {
    Text = "Once it\'s done, you\'ll see why it\'s so helpful!",
    EndCutscene = true
}, "Convert 10,000 Pollen into Honey at the Hive...", "Collect 2,500 Pollen from the Sunflower Field...", "Collect 2,500 Pollen from the Dandelion Field...", "Collect 25 Honey Tokens...", "And collect 5 Tokens from Leaves!", "When you see Leaves jumping up from specific flowers, be sure to scoop around them!";
    v33.Say = v34;
    v32.Start = v33;
    local v42 = {};
    local v43 = {};
    local v44 = {
        Text = "I\'ll just go ahead and stick them on...",
        DelayPresses = 1
    };
    local u45 = nil;
    local u46 = nil;
    local u47 = "Honey Wreath";
    local u48 = nil;
    local u49 = nil;

    function v44.Cutscene() -- Line: 10
        -- upvalues: u47 (copy), u46 (ref), u45 (ref), u48 (copy), u49 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u46 then
            u46 = "CameraTarget";
        end;

        local v50 = game.Workspace.Toys[u47]:FindFirstChild(u46);
        local Position = v50.Position;

        if not u45 then
            u45 = "CameraPos";
        end;

        local WorldPosition = v50:FindFirstChild(u45).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u48 or 1, u49 or 9999999999999);
    end;

    function v44.Action() -- Line: 496
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BlackBearXmas24B");
    end;

    v43[1], v43[2], v43[3], v43[4], v43[5], v43[6], v43[7], v43[8], v43[9], v43[10] = "That\'s all we need to finish the wreath!", v44, "...(cut cut)...(snip snip)...", {
    Text = "Ta-dah! The Honey Wreath in all its glory!",

    Action = function() -- Line: 503, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BlackBearXmas24B");
    end
}, "Now that it\'s done, you can admire it once every 30 minutes.", "When you do, its splendor will instantly convert all pollen in your bag into Honey Tokens!", {
    Text = "That\'ll certainly speed up your honeymaking.",
    EndCutscene = true
}, "Things are starting to look festive around here!", "If you talk to the other bears, they\'ll have other Beesmas decorations to work on.", "Merry Beesmas!";
    v42.Say = v43;
    v32.Finish = v42;
    p30:AddOverrideEvent(v32);
end;

function v1.InitBrownBear(p51) -- Line: 528
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p51:AddOverrideEvent({
        Type = "Options",
        StartReqs = {
            {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Brown BearXmas2024B" }
            } },
        Start = {
            Say = { "Brrrr, it\'s cold!" }
        },
        Options = {
            {
                Text = "Give Present to Brown Bear.",
                ActionTag = "GivePresentBrown BearXmas2024B",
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
                        Flags = { "Brown BearXmas2024B" }
                    } },

                Action = function(p52) -- Line: 566, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p52);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p52, "Brown BearXmas2024B");
                    PlayerTools.Alert(p52, "🎁 Brown Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "StarJelly",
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

                        if ItemPackages.CanGive(v, Stats, p52) then
                            ItemPackages.Give(v, Stats, p52);
                        end;
                    end;
                end,

                Response = {
                    Say = { "But not too cold for us to exchange gifts!", "So what is it, huh? What\'d you get ol\' Brown Bear?", "...(krumple krumple)...", "Whoa! A 12 month subscription to ChatGPBee!", "Not sure exactly how I\'ll use this, but I\'ll try it out!", "Maybe it can come up with quests to give you. Or maybe it can just keep me company.", "Thanks bud! Now look at what I got you, including the [Royal Jelly Ornament]!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Clover Field", "And +20% Pollen from \"Bomb\" abilities!", "Happy Beesmas!" }
                }
            },
            {
                Text = "Talk to Brown Bear."
            }
        }
    });
    local v53 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "BrownBearXmas24B",
            DisplayName = "Brown Bear\'s Stockings",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 750000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 250000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 10
                }, {
                    Type = "Collect Tokens",
                    Tag = "Bomb",
                    Amount = 50
                }, {
                    Type = "Collect Items",
                    Item = "FieldDice",
                    Amount = 3
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 3,
                    Description = "Collect 3 Stickers (without Trading).",
                    Tag = { "Stickers", "AnyReceived" },
                    SubtractTag = { "Stickers", "ReceivedBySource", "Trade" }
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
                    Type = "SmoothDice",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v54 = {};
    local v55 = {};
    local v56 = {
        Text = "But there\'s something missing...",
        DelayPresses = 1
    };
    local u57 = nil;
    local u58 = nil;
    local u59 = "Stockings";
    local u60 = nil;
    local u61 = nil;

    function v56.Cutscene() -- Line: 10
        -- upvalues: u59 (copy), u58 (ref), u57 (ref), u60 (copy), u61 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u58 then
            u58 = "CameraTarget";
        end;

        local v62 = game.Workspace.Toys[u59]:FindFirstChild(u58);
        local Position = v62.Position;

        if not u57 then
            u57 = "CameraPos";
        end;

        local WorldPosition = v62:FindFirstChild(u57).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u60 or 1, u61 or 9999999999999);
    end;

    v55[1], v55[2], v55[3], v55[4], v55[5], v55[6], v55[7], v55[8], v55[9], v55[10], v55[11], v55[12], v55[13] = "Hey there bud! Happy Honeydays!", "I\'m trying to make things cozy around the Clover Field by setting up a fireplace.", v56, "We need some Stockings to hang on those hooks! Will you help me stuff some up?", "Here\'s what we\'ll need:", {
    Text = "Collect 750,000 Red Pollen...",
    EndCutscene = true
}, "Collect 250,000 pollen from the Clover Field...", "Defeat 10 Ladybugs...", "Collect 50 Bomb Tokens...", "Collect 3 Field Dice...", "And collect 3 Stickers!", "You can find hidden Stickers stuck to walls around the map, and from many other sources.", "Check the Sticker Index in your Egg Menu for more information.";
    v54.Say = v55;
    v53.Start = v54;
    local v63 = {};
    local v64 = {};
    local v65 = {
        Text = "And now let\'s hang em up!",
        DelayPresses = 1
    };
    local u66 = nil;
    local u67 = nil;
    local u68 = "Stockings";
    local u69 = nil;
    local u70 = nil;

    function v65.Cutscene() -- Line: 10
        -- upvalues: u68 (copy), u67 (ref), u66 (ref), u69 (copy), u70 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u67 then
            u67 = "CameraTarget";
        end;

        local v71 = game.Workspace.Toys[u68]:FindFirstChild(u67);
        local Position = v71.Position;

        if not u66 then
            u66 = "CameraPos";
        end;

        local WorldPosition = v71:FindFirstChild(u66).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u69 or 1, u70 or 9999999999999);
    end;

    function v65.Action() -- Line: 754
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BrownBearXmas24B");
    end;

    v64[1], v64[2], v64[3], v64[4], v64[5], v64[6], v64[7], v64[8], v64[9] = "That\'s all we need. Let\'s stuff those Stockings!", "...(crump crump)...", v65, {
    Text = "Alright! Now that\'s a cozy fireplace!",

    Action = function() -- Line: 760, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BrownBearXmas24B");
    end
}, "There\'s a little bit of everything in those Stockings.", "Now that there up there, you can use them once every hour.", "You\'ll get 3 suprises each time, and you never know what they\'ll be!", "But 1 will almost always be a Beequip for your bees to enjoy.", {
    Text = "Thanks for the help bud! Happy Honeydays!",
    EndCutscene = true
};
    v63.Say = v64;
    v53.Finish = v63;
    p51:AddOverrideEvent(v53);
end;

function v1.InitPandaBear(p72) -- Line: 781
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p72:AddOverrideEvent({
        Type = "Options",
        StartReqs = {
            {
                Type = "Have Bees",
                Amount = 5
            },
            {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Panda BearXmas2024B" }
            } },
        Start = {
            Say = { "Hmm..." }
        },
        Options = {
            {
                Text = "Give Present to Panda Bear.",
                ActionTag = "GivePresentPanda BearXmas2024B",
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
                        Flags = { "Panda BearXmas2024B" }
                    } },

                Action = function(p73) -- Line: 820, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p73);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p73, "Panda BearXmas2024B");
                    PlayerTools.Alert(p73, "🎁 Panda Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "AntPass",
                            Amount = 5,
                            IgnoreCap = true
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

                        if ItemPackages.CanGive(v, Stats, p73) then
                            ItemPackages.Give(v, Stats, p73);
                        end;
                    end;
                end,

                Response = {
                    Say = { "A gift? Oh, that\'s kind of you. I\'ll open it now.", "...(krumple krumple)...", "WHOA! It\'s 5 [Invigorating Vials]!", "With these, I can instantly gain Invigorating Nectar to temporarily boost my attack power. Thanks!", "Well, I can\'t take something without giving you something back.", "I got you a few gifts, including the [Boxing Glove Ornament].", "With that on the tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Bamboo Field", "And +5% Bee Attack Power!", "Stay safe out there, and Merry Beesmas." }
                }
            },
            {
                Text = "Talk to Panda Bear."
            }
        }
    });
    local v74 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Have Bees",
                Amount = 5
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "PandaBearXmas24B",
            DisplayName = "Panda Bear\'s Snowbear",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 2
                }, {
                    Type = "Defeat Monsters",
                    Amount = 3,
                    MonsterType = "Vicious Bee",
                    MonsterTypes = { "Vicious Bee", "Gifted Vicious Bee" }
                }, {
                    Type = "Collect Items",
                    Item = "Snowflake",
                    Amount = 75
                }, {
                    Type = "Obtain To Give",
                    NPC = "Panda Bear",
                    Pack = {
                        Category = "Eggs",
                        Type = "Snowflake",
                        Amount = 50
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Panda Bear",
                    Pack = {
                        Category = "Eggs",
                        Type = "Blueberry",
                        Amount = 2
                    }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 500000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "LoadedDice",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v75 = {};
    local v76 = {};
    local v77 = {
        Text = "That\'s why this Beesmas, I\'m putting together a Snowbear that\'ll help you hone your combat skills.",
        DelayPresses = 1
    };
    local u78 = nil;
    local u79 = nil;
    local u80 = "Snowbear";
    local u81 = nil;
    local u82 = nil;

    function v77.Cutscene() -- Line: 10
        -- upvalues: u80 (copy), u79 (ref), u78 (ref), u81 (copy), u82 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u79 then
            u79 = "CameraTarget";
        end;

        local v83 = game.Workspace.Toys[u80]:FindFirstChild(u79);
        local Position = v83.Position;

        if not u78 then
            u78 = "CameraPos";
        end;

        local WorldPosition = v83:FindFirstChild(u78).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u81 or 1, u82 or 9999999999999);
    end;

    v76[1], v76[2], v76[3], v76[4], v76[5], v76[6], v76[7], v76[8], v76[9], v76[10], v76[11] = "While everyone else is busy dreaming of a White Beesmas...", "I\'m here dreaming of a world where you beekeepers can actually defend yourselves.", "Danger doesn\'t take time off for the Honeydays. Neither should we!", v77, "So far, it\'s not looking all that tough...", "But if you help me finish it, you\'ll be in for a real challenge.", {
    Text = "Let\'s hustle. Here\'s what I need:",
    EndCutscene = true
}, "Defeat 2 Spiders...", "Defeat 3 Vicious Bees...", "Collect 75 Snowflakes...", "And obtain 50 Snowflakes and 2 Blueberries to add to the Snowbear!";
    v75.Say = v76;
    v74.Start = v75;
    local v84 = {};
    local v85 = {};
    local v86 = {
        Text = "Now we can wrap this up.",
        DelayPresses = 1
    };
    local u87 = nil;
    local u88 = nil;
    local u89 = "Snowbear";
    local u90 = nil;
    local u91 = nil;

    function v86.Cutscene() -- Line: 10
        -- upvalues: u89 (copy), u88 (ref), u87 (ref), u90 (copy), u91 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u88 then
            u88 = "CameraTarget";
        end;

        local v92 = game.Workspace.Toys[u89]:FindFirstChild(u88);
        local Position = v92.Position;

        if not u87 then
            u87 = "CameraPos";
        end;

        local WorldPosition = v92:FindFirstChild(u87).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u90 or 1, u91 or 9999999999999);
    end;

    function v86.Action() -- Line: 1007
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("PandaBearXmas24B");
    end;

    v85[1], v85[2], v85[3], v85[4], v85[5], v85[6], v85[7], v85[8], v85[9], v85[10], v85[11], v85[12], v85[13] = "Good work catching all those [Snowflakes].", v86, "A few buttons here... a few sticks there... annnnd", {
    Text = "BAM! The Snowbear\'s ready for action.",

    Action = function() -- Line: 1015, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("PandaBearXmas24B");
    end
}, "Now you\'ll be able to summon a Snowbear in the Spider Field once every 90 minutes.", "You\'ll have 60 seconds to defeat it before it melts, so be prepared.", "They\'re as TOUGH as they are cold. You may even need some friends to back you up.", "Each time you defeat a Snowbear you summoned, the next one you summon will be bigger.", "They\'ll just keep growing, leveling up, and getting stronger.", "That makes them the perfect punching bags for putting your bees to the test.", "Oh, and they\'re also a great source of [Snowflakes]", "The higher level your Snowbear, the more [Snowflakes] you\'ll get by defeating it.", {
    Text = "Thanks for the help. Stay safe, keep getting stronger, and have a Happy Honeydays.",
    EndCutscene = true
};
    v84.Say = v85;
    v74.Finish = v84;
    p72:AddOverrideEvent(v74);
end;

function v1.InitScienceBear(p93) -- Line: 1041
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p93:AddOverrideEvent({
        Type = "Options",
        StartReqs = {
            {
                Type = "Have Bees",
                Amount = 10
            },
            {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Science BearXmas2024B" }
            } },
        Start = {
            Say = { "Beesmas is amazing! But it sure keeps us busy." }
        },
        Options = {
            {
                Text = "Give Present to Science Bear.",
                ActionTag = "GivePresentScience BearXmas2024B",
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
                        Flags = { "Science BearXmas2024B" }
                    } },

                Action = function(p94) -- Line: 1083, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p94);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p94, "Science BearXmas2024B");
                    PlayerTools.Alert(p94, "🎁 Science Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25
                        }, {
                            Category = "Eggs",
                            Type = "PurplePotion",
                            Amount = 1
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

                        if ItemPackages.CanGive(v, Stats, p94) then
                            ItemPackages.Give(v, Stats, p94);
                        end;
                    end;
                end,

                Response = {
                    Say = { "Oh, of course! Time to exchange our gifts.", "Let\'s see what you\'ve brought me...", "Fascinating! It\'s a 3D Printer!", "Imagine all the useful tools I\'ll be able to make with this. Like, hmm...", "I\'ll come up with some. Anyways, now for your gift: The [Conical Flask] ornament!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Pineapple Patch", "And +25% Convert Rate at the Hive!", "That ought to help make this Beesmas productive.", "Thanks again for all your help. Happy Honeydays!" }
                }
            },
            {
                Text = "Talk to Science Bear."
            }
        }
    });
    local v96 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Have Bees",
                Amount = 10
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "ScienceBearXmas24B",
            DisplayName = "Science Bear\'s Beesmas Lights",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 8100100
                }, {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 4100100
                }, {
                    Type = "Collect Pollen",
                    Tag = "Pulsar",
                    Amount = 410100,
                    Desc = "Collect 410,100 Pollen with the Pulsar."
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 61,
                    Description = "Chase 61 Fireflies.",
                    Tag = { "Happenings", "ChasedFireflies" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "FieldBoostStacks",
                    Amount = 11,
                    Description = "Apply 11 Stacks of Field Boosts."
                }, {
                    Type = "Collect Items",
                    Item = "Micro-Converter",
                    Amount = 10
                }, {
                    Type = "Collect Items",
                    Item = "Neonberry",
                    Amount = 4
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 14142135
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Bitterberry",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },

            OnComplete = function(p95) -- Line: 1254, Name: OnComplete
                require(game.ServerStorage.PlayerAbilitiesManager).Add(p95, "Beesmas Lights");
            end,

            Expiration = Value
        }
    };
    local v97 = {};
    local v98 = {};
    local v99 = {
        Text = "I\'m having some technical difficulties with the Beesmas Lights I recently strung up. They won\'t turn on.",
        DelayPresses = 1
    };
    local u100 = nil;
    local u101 = nil;
    local u102 = "Beesmas Lights Switch";
    local u103 = nil;
    local u104 = nil;

    function v99.Cutscene() -- Line: 10
        -- upvalues: u102 (copy), u101 (ref), u100 (ref), u103 (copy), u104 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u101 then
            u101 = "CameraTarget";
        end;

        local v105 = game.Workspace.Toys[u102]:FindFirstChild(u101);
        local Position = v105.Position;

        if not u100 then
            u100 = "CameraPos";
        end;

        local WorldPosition = v105:FindFirstChild(u100).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u103 or 1, u104 or 9999999999999);
    end;

    v98[1], v98[2], v98[3], v98[4], v98[5], v98[6], v98[7], v98[8], v98[9], v98[10] = "Oh, good thing you\'re here! I\'ll need your help.", v99, "I\'ve investigated their circuitry and believe I\'ve identified the problem.", "But in order to solve it, I\'ll need you and your bees to gather some resources.", "These lights are important! Beesmas decorations have been shown to increase the happiness", "And thus the work yield of bees in many peer-reviewed studies.", "Twinkling Beesmas Lights may inspire a sense of magic...", "But the psychological effects they have on us, inclding their capacity to reduce stress levels,", "Aren\'t just magic - they\'re scientifically verifiable!", {
    Text = "I\'ve added everything needed to get the lights working to your Quest Menu.",
    EndCutscene = true
};
    v97.Say = v98;
    v96.Start = v97;
    local v106 = {};
    local v107 = {};
    local v108 = {
        Text = "Just a moment ...(twist twist)...(click clack)...",
        DelayPresses = 1
    };
    local u109 = nil;
    local u110 = nil;
    local u111 = "Beesmas Lights Switch";
    local u112 = nil;
    local u113 = nil;

    function v108.Cutscene() -- Line: 10
        -- upvalues: u111 (copy), u110 (ref), u109 (ref), u112 (copy), u113 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u110 then
            u110 = "CameraTarget";
        end;

        local v114 = game.Workspace.Toys[u111]:FindFirstChild(u110);
        local Position = v114.Position;

        if not u109 then
            u109 = "CameraPos";
        end;

        local WorldPosition = v114:FindFirstChild(u109).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u112 or 1, u113 or 9999999999999);
    end;

    function v108.Action() -- Line: 1298
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("ScienceBearXmas24B");
    end;

    v107[1], v107[2], v107[3], v107[4], v107[5], v107[6], v107[7], v107[8], v107[9] = "Fantastic! With these, I believe I should be able to get the lights working.", v108, {
    Text = "There they go!",

    Action = function() -- Line: 1305, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("ScienceBearXmas24B");
    end
}, "With the Beesmas Lights working, they can occasionally spawn 🌟 Falling Beesmas Lights 🌟 as you gather!", "You can see where they\'re going to fall marked as glowing green disks.", "If you catch them, they\'ll convert pollen in your bag to honey, and give you a short x2 pollen boost!", {
    Text = "See, decorations aren\'t just for looks - they\'re great for productivity as well.",
    EndCutscene = true
}, "Oh, and you may even need to catch Falling Beesmas Lights in certain quests. So start practicing!", "Anyways, thank you for the help. Happy Honeydays!";
    v106.Say = v107;
    v96.Finish = v106;
    p93:AddOverrideEvent(v96);
end;

function v1.InitPolarBear(p115) -- Line: 1328
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p115:AddOverrideEvent({
        Type = "Options",
        StartReqs = {
            {
                Type = "Have Bees",
                Amount = 15
            },
            {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Polar BearXmas2024B" }
            } },
        Start = {
            Say = { "I\'m just happy it\'s Winter." }
        },
        Options = {
            {
                Text = "Give Present to Polar Bear.",
                ActionTag = "GivePresentPolar BearXmas2024B",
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
                        Flags = { "Polar BearXmas2024B" }
                    } },

                Action = function(p116) -- Line: 1369, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p116);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p116, "Polar BearXmas2024B");
                    PlayerTools.Alert(p116, "🎁 Polar Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25
                        }, {
                            Category = "Eggs",
                            Type = "Oil",
                            Amount = 3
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

                        if ItemPackages.CanGive(v, Stats, p116) then
                            ItemPackages.Give(v, Stats, p116);
                        end;
                    end;
                end,

                Response = {
                    Say = { "My cousin Bee Bear\'s entire identity is centered around Beesmas.", "At first our family thought it was weird, but we\'ve become supportive over the years.", "Beesmas brings Bee Bear joy and gives him a sense of purpose.", "Who are we to judge? We all have our quirks.", "Me, I\'m obsessed with cooking. So I hope you brought a cooking related gift!", "Come on, let me see what you brought.", "...(krumple krumple)...", "Niiiice! An air fryer! I\'ve been wanting one of these for ages.", "This can crisp up stuff fast, and\'ll let me cut back on [Oil].", "Now for your gift! The [Cast Iron Skillet] Ornament!", "With this on the tree, you\'ll receive these boosts:", "+25% Convert Rate", "+25% Capacity in the Pumpkin Patch", "And +3% Pollen from Colorless Bees! Works for their gathering and abilities!", "Well, good luck on the rest of your Bee Bear quests.", "Merry Beesmas!" }
                }
            },
            {
                Text = "Talk to Polar Bear."
            }
        }
    });
    local v117 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Have Bees",
                Amount = 15
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "PolarBearXmas24B",
            DisplayName = "Polar Bear\'s Beesmas Feast",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 15000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Strawberry Field",
                    Amount = 10000000
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 3600
                }, {
                    Type = "Defeat Puffshrooms",
                    Amount = 50
                }, {
                    Type = "Collect Items",
                    Item = "SunflowerSeed",
                    Amount = 100
                }, {
                    Type = "Collect Items",
                    Item = "Pineapple",
                    Amount = 100
                }, {
                    Type = "Collect Items",
                    Item = "GingerbreadBear",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 75000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "AtomicTreat",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v118 = {};
    local v119 = {};
    local v120 = {
        Text = "As you can see, I haven\'t even started. I don\'t have all the ingredients.",
        DelayPresses = 1
    };
    local u121 = nil;
    local u122 = nil;
    local u123 = "Beesmas Feast";
    local u124 = nil;
    local u125 = nil;

    function v120.Cutscene() -- Line: 10
        -- upvalues: u123 (copy), u122 (ref), u121 (ref), u124 (copy), u125 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u122 then
            u122 = "CameraTarget";
        end;

        local v126 = game.Workspace.Toys[u123]:FindFirstChild(u122);
        local Position = v126.Position;

        if not u121 then
            u121 = "CameraPos";
        end;

        local WorldPosition = v126:FindFirstChild(u121).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u124 or 1, u125 or 9999999999999);
    end;

    v119[1], v119[2], v119[3], v119[4], v119[5], v119[6], v119[7], v119[8] = "I\'m running behind on Beesmas big time.", "And everyone\'s depending on me for the most important part of all: the feast!", v120, "It\'s supposed to be the most special meal of the year!", "If I don\'t whip up something delicious, I\'ll never be able to live it down.", "With your help, I think we\'ll still be down for a delicious dinner.", {
    Text = "While I prepare the hors d\'oeuvres, you collect ingredients for the main course.",
    EndCutscene = true
}, "I\'ll add everything I need to your Quest Menu. Good luck!";
    v118.Say = v119;
    v117.Start = v118;
    local v127 = {};
    local v128 = {};
    local v129 = {
        Text = "...(chop)...(chop)...",
        DelayPresses = 1
    };
    local u130 = nil;
    local u131 = nil;
    local u132 = "Beesmas Feast";
    local u133 = nil;
    local u134 = nil;

    function v129.Cutscene() -- Line: 10
        -- upvalues: u132 (copy), u131 (ref), u130 (ref), u133 (copy), u134 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u131 then
            u131 = "CameraTarget";
        end;

        local v135 = game.Workspace.Toys[u132]:FindFirstChild(u131);
        local Position = v135.Position;

        if not u130 then
            u130 = "CameraPos";
        end;

        local WorldPosition = v135:FindFirstChild(u130).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u133 or 1, u134 or 9999999999999);
    end;

    function v129.Action() -- Line: 1578
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("PolarBearXmas24B");
    end;

    v128[1], v128[2], v128[3], v128[4], v128[5], v128[6], v128[7], v128[8], v128[9], v128[10], v128[11], v128[12], v128[13], v128[14], v128[15], v128[16] = "Oh, finally! My hors d\'oeuvres have been done for ages. Now, for the main event...", v129, "...(sizzle)...", "Hmm, needs a little honey...", "...(dash dash)...", "...(stir)...", "No! Too much honey!", "...(splash splash)...", "...(chop)...", "You can\'t rush culinary perfection.", "...(stir)...", "...(stir stir)...", "...(chop)...(stir)...", {
    Text = "(ding!) All done!",

    Action = function() -- Line: 1595, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("PolarBearXmas24B");
    end
}, "A big ol\' turkey and treat dinner made special for the Honeydays.", "Now that the Beesmas Feast is ready, you may sample it once every 90 minutes.";
    v128[17], v128[18], v128[19], v128[20], v128[21], v128[22] = "It will grant Bond to ALL your bees, and make them very happy!", "In addition, it\'ll give you a variety of treats, including [Bitterberries]!", "If you want larger servings, you\'ll need more Polar Power from completing my quests.", "The more Polar Power you have, the better your rewards from Beesmas Feast will be!", {
    Text = "Thanks for saving the day!",
    EndCutscene = true
}, "And a special thanks for humoring my eccentric cousin Bee Bear. Merry Beesmas!";
    v127.Say = v128;
    v117.Finish = v127;
    p115:AddOverrideEvent(v117);
end;

function v1.InitBuckoBee(p136) -- Line: 1620
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p136:AddOverrideEvent({
        Type = "Options",
        StartReqs = {
            {
                Type = "Have Flags",
                Flags = { "BuckoBeeTranslated" }
            },
            {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Gifted Bucko BeeXmas2024B" }
            } },
        Start = {
            Say = { "Looks chilly out there!" }
        },
        Options = {
            {
                Text = "Give Present to Gifted Bucko Bee.",
                ActionTag = "GivePresentGifted Bucko BeeXmas2024B",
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
                        Flags = { "Gifted Bucko BeeXmas2024B" }
                    } },

                Action = function(p137) -- Line: 1659, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p137);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p137, "Gifted Bucko BeeXmas2024B");
                    PlayerTools.Alert(p137, "🎁 Gifted Bucko Bee has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 50
                        }, {
                            Category = "Eggs",
                            Type = "BlueExtract",
                            Amount = 5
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

                        if ItemPackages.CanGive(v, Stats, p137) then
                            ItemPackages.Give(v, Stats, p137);
                        end;
                    end;
                end,

                Response = {
                    Say = { "Wait, don\'t tell me you\'ve brought a [Present]?", "Of all the beekeepers I\'ve met, you really are the coolest!", "One second, let me just try to unwrap this with my wings somehow...", "...(krumple krumple)...", "What\'s this? Oooh, it\'s a jigsaw puzzle!", "Looks like it\'s supposed to be a picture of the ocean against a blue sky.", "Man, that\'s a lot of blue... might be tricky. I\'ll try my best!", "Thanks! And now some gifts for you, including the [Snowman Ornament]!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Blue Flower Field and Pine Tree Forest", "and +15% Pollen from Bubbles!", "Hope that helps! Merry blue Beesmas!" }
                }
            },
            {
                Text = "Talk to Gifted Bucko Bee."
            }
        }
    });
    local v138 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Have Flags",
                Flags = { "BuckoBeeTranslated" }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "BuckoXmas24B",
            DisplayName = "Bucko Bee\'s Snow Machine",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 1000000000
                }, {
                    Type = "Collect Pollen",
                    Tag = "Bubble Wand",
                    Amount = 50000000,
                    Desc = "Collect 50,000,000 Pollen with the Bubble Wand."
                }, {
                    Type = "Collect Goo",
                    Zone = "Cactus Field",
                    Amount = 50000000
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Comforting",
                    Amount = 10800
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 10800
                }, {
                    Type = "Collect Items",
                    Item = "Micro-Converter",
                    Amount = 10
                }, {
                    Type = "Collect Items",
                    Item = "CloudVial",
                    Amount = 25
                }, {
                    Type = "Collect Items",
                    Item = "SmoothDice",
                    Amount = 5
                }, {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 250
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlueExtract",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Silver",
                    Amount = 1
                }, {
                    Category = "Beequip",
                    Type = "Snowglobe",
                    Amount = 1,
                    Quality = { 0.25, 1 }
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 50
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v139 = {};
    local v140 = {};
    local v141 = {
        Text = "But things can always get cooler! That\'s why we\'re working on this.",
        DelayPresses = 1
    };
    local u142 = nil;
    local u143 = nil;
    local u144 = "Snow Machine";
    local u145 = nil;
    local u146 = nil;

    function v141.Cutscene() -- Line: 10
        -- upvalues: u144 (copy), u143 (ref), u142 (ref), u145 (copy), u146 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u143 then
            u143 = "CameraTarget";
        end;

        local v147 = game.Workspace.Toys[u144]:FindFirstChild(u143);
        local Position = v147.Position;

        if not u142 then
            u142 = "CameraPos";
        end;

        local WorldPosition = v147:FindFirstChild(u142).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u145 or 1, u146 or 9999999999999);
    end;

    v140[1], v140[2], v140[3], v140[4], v140[5], v140[6], v140[7] = "Beesmas in the summer has been a real blessing for us Blue Bees.", "We can\'t stand the heat or humidity. So we\'re thrilled about this change of pace.", v141, "It\'s a Snow Machine that\'ll let us summon Snow Storms on command!", "Unfortunately, construction is still under way.", "If you and your swarm pitch in, we should have it operational in no time.", {
    Text = "Let\'s hustle blue team!",
    EndCutscene = true
};
    v139.Say = v140;
    v138.Start = v139;
    local v148 = {};
    local v149 = {};
    local v150 = {
        Text = "Just a few more adjustments and...",
        DelayPresses = 1
    };
    local u151 = nil;
    local u152 = nil;
    local u153 = "Snow Machine";
    local u154 = nil;
    local u155 = nil;

    function v150.Cutscene() -- Line: 10
        -- upvalues: u153 (copy), u152 (ref), u151 (ref), u154 (copy), u155 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u152 then
            u152 = "CameraTarget";
        end;

        local v156 = game.Workspace.Toys[u153]:FindFirstChild(u152);
        local Position = v156.Position;

        if not u151 then
            u151 = "CameraPos";
        end;

        local WorldPosition = v156:FindFirstChild(u151).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u154 or 1, u155 or 9999999999999);
    end;

    function v150.Action() -- Line: 1954
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BuckoXmas24B");
    end;

    v149[1], v149[2], v149[3], v149[4], v149[5], v149[6], v149[7] = "That\'s everything we need to fix this Snow Machine right up!", v150, {
    Text = "It\'s online! Now that\'s cool.",

    Action = function() -- Line: 1960, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BuckoXmas24B");
    end
}, "Using the Snow Machine, you\'ll be able to summon Snow Storms on command every 2 hours.", "Think of all those [Snowflakes]. I bet your friends will really appreciate it too.", {
    Text = "We here at the Blue HQ can\'t thank you enough.",
    EndCutscene = true
}, "Now it\'s time to enjoy our Blue Beesmas!";
    v148.Say = v149;
    v138.Finish = v148;
    p136:AddOverrideEvent(v138);
end;

function v1.InitOnett(p157) -- Line: 2007
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local function getOnettHoneydayDialogue() -- Line: 2013
        return {
            "Hello! It\'s me, the developer of Bee Swarm Simulator.",
            "Here to wish you a very Happy Honeydays! (That\'s holidays in Bee Swarm speak)",
            "This wraps up the game\'s 7th year of existing. Crazy, right?",
            "The honeymaking just doesn\'t stop.\nThis community is insatiable.",
            "People must REALLY love bees.\nOr maybe, this game is just TOO sticky...",
            "Speaking of. Like my costume? Can you tell what I\'m supposed to be?",
            "I\'m a festive fruitcake. A dense, sweet treat that nobody ever asks for, but that keeps showing up.",
            "Anyways, thank you for playing my game during this special time of year!",
            "As a show of gratitude, I\'d like to give you a few gifts:",
            "A [Present] you can exchange with an NPC of your choice for a helpful Ornament,",
            "A [Star Jelly] which can transform a bee into a random powerful \"Gifted\" Bee,",
            "Some other smaller, less important stuff...",
            "And the [🎁 Honeyday Event Buff]! Which grants x2 Pollen and Convert Rate for 48 hours.",
            "Talk to Bee Bear to get the Beesmas festivities started. Lots of cool stuff to earn.",
            "Thanks again for your support and continued appreciation for this game! Merry Beesmas!"
        };
    end;

    p157:AddOverrideEvent({
        Type = "Options",
        StartReqs = {
            {
                Type = "Have Bees",
                Amount = 30
            },
            {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "OnettXmas2024B" }
            } },
        Start = {
            Say = { "Is it snowing? I can\'t tell from in this... cave.." }
        },
        Options = {
            {
                Text = "Give Present to Onett.",
                ActionTag = "GivePresentOnettXmas2024B",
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
                        Flags = { "OnettXmas2024B" }
                    } },

                Action = function(p158) -- Line: 2207, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p158);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p158, "OnettXmas2024B");
                    PlayerTools.Alert(p158, "🎁 Onett has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "MagicBean",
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
                    Say = { "A [Present] for me? I\'ll try to act surprised!", "Oh boy, here I go opening it...", "...(krumple krumple)...", "Nice! It\'s the bottle of sublingual melatonin tablets that I totally didn\'t order for myself!", "You know, in some parts of the world this stuff is difficult to get. RX, even.", "Crazy, right? Cause I can\'t sleep without it.", "Anyways, thanks! And here\'s my gift to you:", "Bringing Beesmas back this December when I said I wouldn\'t, and actually having the holiday-themed update overlap with Christmas.", "...", "Just kidding! It\'s the [Candy Cane Reindeer Ornament]!", "With this on the Beesmas tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity on the Mountain Top Field", "and +20% Pollen from Tools!", "Hope your Honeydays are full of fun and quality time with those you love. Merry Beesmas!" }
                }
            },
            {
                Text = "Talk to Onett."
            }
        }
    });
    local v159 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Have Bees",
                Amount = 30
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "OnettXmas24B",
            DisplayName = "Onett\'s Yard Art on The Lid",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Mountain Top Field",
                    Amount = 250000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Hub Field",
                    Amount = 25000000
                }, {
                    Type = "Collect Pollen",
                    Tag = "Porcelain Dipper",
                    Amount = 50000000,
                    Desc = "Collect 50,000,000 Pollen with the Porcelain Dipper."
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Inspire BuffStacks",
                    Amount = 100,
                    Description = "Collect 100 Stacks of Inspire."
                }, {
                    Type = "Collect Tokens",
                    Tag = "Baby Love",
                    Amount = 100
                }, {
                    Type = "Collect Items",
                    Item = "Whirligig",
                    Amount = 10
                }, {
                    Type = "Collect Items",
                    Item = "StarJelly",
                    Amount = 5
                }, {
                    Type = "Catch Falling Beesmas Lights",
                    Amount = 25
                }, {
                    Type = "Defeat Puffshrooms",
                    Zone = "Mountain Top Field",
                    Amount = 5
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Giant Ant",
                    Amount = 5
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 2
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1000000000
                }, {
                    Category = "Eggs",
                    Type = "FestivePlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "WhiteBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoboPass",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v160 = {};
    local v161 = {};
    local v162 = {
        Text = "At least inspiring enough to make stuff like this. It\'s a nativity scene!",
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

    v161[1], v161[2], v161[3], v161[4], v161[5], v161[6], v161[7], v161[8], v161[9], v161[10], v161[11] = "Growing up, I used to love this time of year.", "As an adult, I dunno. My feelings for it are, uh... complicated.", "But I still find the Honeyday spirit inspiring.", v162, "You know, the famous scene of a very special baby being born in a manger.", "The kind of thing you\'d put up on your front yard to show your neighbors how festive you are.", "But, I\'m having trouble finishing it... can\'t get myself to draw that baby...", "I\'m just not feeling it...", {
    Text = "I\'ll need your help to get me over this productive block.",
    EndCutscene = true
}, "This quest might seem a bit random, but trust me. There\'s a reason for it all.", "All part of the artistic process. At least, I hope so.";
    v160.Say = v161;
    v159.Start = v160;
    local v169 = {};
    local v170 = {};
    local v171 = {
        Text = "The joy of Beesmas can be reborn again and again...",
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

    function v171.Action() -- Line: 2453
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("OnettXmas24B");
    end;

    v170[1], v170[2], v170[3], v170[4], v170[5], v170[6], v170[7], v170[8], v170[9], v170[10], v170[11], v170[12], v170[13] = "Hmm, you\'re absolutely right...", "Just because I\'m an adult, doesn\'t mean Beesmas has to lose it\'s magic!", v171, {
    Text = "Just like the sacred Baby Bee! It never truly leave us, or something like that.",

    Action = function() -- Line: 2459, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("OnettXmas24B");
    end
}, "Anyways, now that this yard art is done, you can gander at it once every 8 hours.", "When you do, it\'ll summon 3 temporary bees to join your swarm for 30 minutes.", "It\'ll also give you a variety of random gifts. Hopefully to make up for all the time you spent on this quest.", "And best of all, it\'ll summon a 🌟 Guiding Star 🌟 in a random field for you and your friends to use!", "Guiding Stars boost pollen, convert rate, and capacity for all players in the field.", "They usually go to fields you\'ve collected the least in, so they\'re a great way to catch up on your badges.", {
    Text = "Hope this helps you throughout this entire Beesmas!",
    EndCutscene = true
}, "Thanks for helping me get over my creative block. And for playing the game!", "Happy Honeymaking!";
    v169.Say = v170;
    v159.Finish = v169;
    p157:AddOverrideEvent(v159);
end;

function v1.InitRileyBee(p178) -- Line: 2489
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p178:AddOverrideEvent({
        Type = "Options",
        StartReqs = {
            {
                Type = "Have Flags",
                Flags = { "RileyBeeTranslated" }
            },
            {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Gifted Riley BeeXmas2024B" }
            } },
        Start = {
            Say = { "I should have built a roof like Bucko Bee..." }
        },
        Options = {
            {
                Text = "Give Present to Gifted Riley Bee.",
                ActionTag = "GivePresentGifted Riley BeeXmas2024B",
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
                        Flags = { "Gifted Riley BeeXmas2024B" }
                    } },

                Action = function(p179) -- Line: 2530, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p179);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p179, "Gifted Riley BeeXmas2024B");
                    PlayerTools.Alert(p179, "🎁 Gifted Riley Bee has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "RedExtract",
                            Amount = 5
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
                    Say = { "NUH-UH! You didn\'t! You DID!", "Let me open it, let me open it!", "...(krumple krumple)...", "Alright! Some rechargeable wing warmers!!!", "Between these and the candles, I MIGHT be able to make it through this stupid, cold, long winter.", "Just barely. Thank you!!", "Now here\'s your gift: the [Electric Candle Ornament]!", "With that on the Beesmas Tree, you\'ll receive these boosts:", "+25% Convert Rate", "+25% Capacity in the Rose Field and Mushroom Field", "and +15% Pollen from Flames!", "Merry Beesmas! Now if you\'ll excuse me, I\'m gonna go warm up my flappers." }
                }
            },
            {
                Text = "Talk to Gifted Riley Bee."
            }
        }
    });
    local v180 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Have Flags",
                Flags = { "RileyBeeTranslated" }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "RileyXmas24B",
            DisplayName = "Riley Bee\'s Honeyday Candles",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 1000000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Rose Field",
                    Amount = 300000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Amount = 200000000
                }, {
                    Type = "Collect Pollen",
                    Tag = "Scythe",
                    Amount = 50000000,
                    Desc = "Collect 50,000,000 Pollen with the Scythe."
                }, {
                    Type = "Collect Tokens",
                    Tag = "Red Boost",
                    Amount = 500
                }, {
                    Type = "Spawn Flames",
                    Amount = 1000
                }, {
                    Type = "Collect Items",
                    Item = "SoftWax",
                    Amount = 50
                }, {
                    Type = "Collect Items",
                    Item = "HardWax",
                    Amount = 10
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Fire Ant",
                    Amount = 10
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Zone = "Rose Field",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "RedExtract",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RedBalloon",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Beequip",
                    Type = "Electric Candle",
                    Amount = 1,
                    Quality = { 0.25, 1 }
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },
            Expiration = Value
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

    v182[1], v182[2], v182[3], v182[4], v182[5], v182[6], v182[7], v182[8], v182[9] = "This is the worst Beesmas ever!", "It\'s so cold the Fire Bees can\'t even ignite the flowers.", "Demon Bee is threatening to return to the underworld.", "And Spicy Bee\'s engine is freezing up!", "The Blue Bees are trying to make it even WORSE with their Snow Machine!", "But there\'s still hope... if we can ignite the Honeyday Candles.", v183, "But we\'ll need your help!", {
    Text = "Hurry up, before we all freeze to death!",
    EndCutscene = true
};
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

    function v192.Action() -- Line: 2856
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("RileyXmas24B");
    end;

    v191[1], v191[2], v191[3], v191[4], v191[5], v191[6], v191[7], v191[8], v191[9] = "Go go go! Light em up!", v192, {
    Text = "Yaaaaaaaaaaay! We won\'t freeze to death!",

    Action = function() -- Line: 2862, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("RileyXmas24B");
    end
}, "With the Honeyday Candles lit, the Red Bees are back in action!", "Now every 4 hours, you can use it to recruit 3 temporary Red Bees for 30 minutes...", "And it\'ll also give you some Wax! Usually [Soft Wax], but sometimes rarer ones!", {
    Text = "Thank you so much! Now I can finally start enjoying Beesmas!",
    EndCutscene = true
}, "And I hope you can as well! Have fun out there!", "Just don\'t you dare help Bucko Bee with that Snow Machine, got it?";
    v190.Say = v191;
    v180.Finish = v190;
    p178:AddOverrideEvent(v180);
end;

function v1.InitDapperBear(p199) -- Line: 2916
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p199:AddOverrideEvent({
        Type = "Options",
        StartReqs = {
            {
                Type = "Have Flags",
                Flags = { "MetDapper" }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Dapper BearXmas2024B" }
            } },
        Start = {
            Say = { "You\'re free to warm yourself up in my shop." }
        },
        Options = {
            {
                Text = "Give Present to Dapper Bear.",
                ActionTag = "GivePresentDapper BearXmas2024B",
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
                        Flags = { "Dapper BearXmas2024B" }
                    } },

                Action = function(p200) -- Line: 2953, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p200);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p200, "Dapper BearXmas2024B");
                    PlayerTools.Alert(p200, "🎁 Dapper Bear has given you some gifts! 🎁", "Festive");
                    local v201 = {
                        {
                            Category = "Eggs",
                            Type = "TicketPlanter",
                            Amount = 1,
                            IgnoreCap = true
                        },
                        {
                            Category = "Eggs",
                            Amount = 1,
                            IgnoreCap = true,
                            Type = require(game.ReplicatedStorage.NectarTypes).GetRandomType().Name .. "Vial"
                        },
                        {
                            Category = "Ornament",
                            Type = "Potpourri"
                        },
                        {
                            Category = "Buff",
                            Type = "Spider Field Boost",
                            Amount = 3
                        }
                    };
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs(v201) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p200) then
                            ItemPackages.Give(v, Stats, p200);
                        end;
                    end;
                end,

                Response = {
                    Say = { "Somehow I knew you\'d get something for me this year.", "We\'re on the same page. I\'ve been thinking about you too.", "I\'ll go ahead and open my gift now.", "...(krumple krumple)...", "Ah, cool! An incense stand. I\'ve been wanting to spruce up the aromatics of my shop.", "The sweet, woody notes of incense might be a perfect fit. Thank you!", "Now, I just so happened to get you something fragrant as well:  the [Potpourri Ornament].", "It\'s filled with flowers and leaves I grew in my Planters. Smells like Beesmas!", "With this on the tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Dandelion Field", "And +5% Nectar.", "Hope you like it. Happy Honeydays!" }
                }
            },
            {
                Text = "Talk to Dapper Bear."
            }
        }
    });
    local v202 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Have Flags",
                Flags = { "MetDapper" }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "DapperBearXmas24B",
            DisplayName = "Dapper Bear\'s Samovar",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 50000000
                }, {
                    Type = "Collect Nectar",
                    Amount = 43200
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 14400
                }, {
                    Type = "Collect Tokens",
                    Tag = "Planter In Pineapple Patch",
                    Amount = 25,
                    DisplayAsFrom = "Planters in the Pineapple Patch"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Planter In Pine Tree Forest",
                    Amount = 25,
                    DisplayAsFrom = "Planters in the Pine Tree Forest"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Plastic Planter",
                    Amount = 25,
                    DisplayAsFrom = "Plastic Planters"
                }, {
                    Type = "Obtain To Give",
                    NPC = "Dapper Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 5,
                        Type = { "Lyrate Leaf", "Elliptic Leaf", "Cunate Leaf", "Lanceolate Leaf", "Cordate Leaf", "Hastate Leaf", "Rhomboid Leaf", "Spatulate Leaf" }
                    }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 200000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v203 = {};
    local v204 = {};
    local v205 = {
        Text = "Bet you\'d like some nice warm Nectar, huh?",
        DelayPresses = 1
    };
    local u206 = "CamDialoguePos";
    local u207 = nil;
    local u208 = "Samovar";
    local u209 = nil;
    local u210 = nil;

    function v205.Cutscene() -- Line: 10
        -- upvalues: u208 (copy), u207 (ref), u206 (ref), u209 (copy), u210 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u207 then
            u207 = "CameraTarget";
        end;

        local v211 = game.Workspace.Toys[u208]:FindFirstChild(u207);
        local Position = v211.Position;

        if not u206 then
            u206 = "CameraPos";
        end;

        local WorldPosition = v211:FindFirstChild(u206).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u209 or 1, u210 or 9999999999999);
    end;

    v204[1], v204[2], v204[3], v204[4], v204[5], v204[6], v204[7], v204[8], v204[9], v204[10] = "It sure is cold this time of year. Just look at you - face flushed, red cheeks.", "Lucky for me, I\'ve got this snazzy coat. As well insulated as it is stylish.", "And I keep the temperature nice and cozy in my shop no matter what.", "But your bees must be freezing out there in the fields.", v205, "Well, if you help me polish up my Samovar, there\'ll be plenty to go around.", "A Samovar is a traditional device originating from Russia usually used for tea.", "But I like to use it for warming Nectar, and to reconstitute dried [Honeysuckles].", {
    Text = "Help me complete this quest, and I\'ll let you use it free of charge.",
    EndCutscene = true
}, "Well, apart from the leaf Stickers I\'ll need you to get. Those will be your fee, heh.";
    v203.Say = v204;
    v202.Start = v203;
    local v212 = {};
    local v213 = {};
    local v214 = {
        Text = "Well, let\'s go ahead and polish the Samovar right up.",
        DelayPresses = 1
    };
    local u215 = "CamDialoguePos";
    local u216 = nil;
    local u217 = "Samovar";
    local u218 = nil;
    local u219 = nil;

    function v214.Cutscene() -- Line: 10
        -- upvalues: u217 (copy), u216 (ref), u215 (ref), u218 (copy), u219 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u216 then
            u216 = "CameraTarget";
        end;

        local v220 = game.Workspace.Toys[u217]:FindFirstChild(u216);
        local Position = v220.Position;

        if not u215 then
            u215 = "CameraPos";
        end;

        local WorldPosition = v220:FindFirstChild(u215).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u218 or 1, u219 or 9999999999999);
    end;

    function v214.Action() -- Line: 3267
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("DapperBearXmas24B", "CamDialoguePos");
    end;

    v213[1], v213[2], v213[3], v213[4], v213[5], v213[6], v213[7], v213[8], v213[9], v213[10], v213[11], v213[12] = "That was quicker than I expected! You must be thirsty.", v214, "...(scrub scrub)...", {
    Text = "Mmhmm, shiny! A Diamond Bee in the rough.",

    Action = function() -- Line: 3274, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("DapperBearXmas24B", "CamDialoguePos");
    end
}, "As pretty as the day I thrifted it.", "Now that it\'s ready, you can use the Samovar once every 6 hours for some Nectar, [Honeysuckles], and other rewards", "The Nectar you get will always be a random type, and starts at 1 hour.", "Each time you use it, the amount of Nectar goes up by 5 minutes (up to 4 hours).", "As the Samovar\'s brew gets stronger, you\'ll also get more [Honeysuckles].", {
    Text = "Use it enough and you might be surprised how much joy it can bring you.",
    EndCutscene = true
}, "I hope it keeps you warm out there while you\'re grinding away in the snow.", "Happy Honeydays! Check in with you soon.";
    v212.Say = v213;
    v202.Finish = v212;
    p199:AddOverrideEvent(v202);
end;

function v1.InitStickBug(p221) -- Line: 3344
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p221:AddOverrideEvent({
        Type = "Options",
        StartReqs = {
            {
                Type = "Have Flags",
                Flags = { "StickBugTranslated" }
            },
            {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Stick BugXmas2024B" }
            } },
        Start = {
            Say = { "You beekeepers are funny with your seasonal traditions." }
        },
        Options = {
            {
                Text = "Give Present to Stick Bug.",
                ActionTag = "GivePresentStick BugXmas2024B",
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
                        Flags = { "Stick BugXmas2024B" }
                    } },

                Action = function(p222) -- Line: 3383, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p222);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p222, "Stick BugXmas2024B");
                    PlayerTools.Alert(p222, "🎁 Stick Bug has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "SwirledWax",
                            Amount = 2
                        }, {
                            Category = "Ornament",
                            Type = "Partridge In A Stick Bug"
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p222) then
                            ItemPackages.Give(v, Stats, p222);
                        end;
                    end;

                    local StickBugChallenge = require(game.ServerStorage.StickBugChallenge);

                    if StickBugChallenge.IsRunning() then
                        return;
                    end;

                    local v223 = require(game.ServerStorage.PlayerTools).CheckStatReqs(p222, { {
                            Type = "Completed Quests",
                            Quests = { "StickBugXmas24B" }
                        } }) and {
                        Festive = true
                    } or nil;
                    StickBugChallenge.Run(p222, v223);
                end,

                Response = {
                    Say = { "I won\'t judge though. We all move to our own beat.", "So, let\'s see what you\'ve brought me.", "...(krumple krumple)...", "It\'s a pair of boutique double sided headphones!", "You know, the major players in the headphone space have been really slacking.", "Innovative new start-ups run by passionate audiophiles are on the up and up!", "These have been getting awesome reviews. I\'ll put them to good use.", "Now for your gift: it\'s the [Partridge In A Stick Bug Ornament].", "With that on the tree, you\'ll receive the following buffs:", "+25% Convert Rate...", "+25% Capacity on the Cactus Field and Pepper Patch...", "And +5% Gifted Bee Pollen.", "But that\'ll have to wait." }
                }
            },
            {
                Text = "Talk to Stick Bug."
            }
        }
    });
    local v225 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Have Flags",
                Flags = { "StickBugTranslated" }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "StickBugXmas24B",
            DisplayName = "Stick Bug\'s Nymph Hats",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 240000000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 80000000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 60000000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Amount = 20000000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Stick Bug",
                    Amount = 1400,
                    DisplayAsFrom = "Stick Bug"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Defense Totem",
                    Amount = 1000,
                    DisplayAsFrom = "Stick Bug Defense Totems"
                }, {
                    Type = "Catch Falling Coconuts",
                    Amount = 1000
                }, {
                    Type = "Discard Beequips",
                    Amount = 40
                }, {
                    Type = "Collect Items",
                    Item = "Enzymes",
                    Amount = 120
                }, {
                    Type = "Collect Items",
                    Item = "TropicalDrink",
                    Amount = 60
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Stump Snail",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500000000000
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
                    Category = "Beequip",
                    Type = "Pinecone",
                    Amount = 1,
                    Quality = { 0.5, 1 }
                }, {
                    Category = "Eggs",
                    Type = "FestiveBean",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "LoadedDice",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },

            OnComplete = function(u224) -- Line: 3645, Name: OnComplete
                task.spawn(function() -- Line: 3646
                    -- upvalues: u224 (copy)
                    task.wait(2);

                    if not require(game.ServerStorage.PlayerTools).IsActive(u224) then
                        return;
                    end;

                    local StickBugChallenge = require(game.ServerStorage.StickBugChallenge);

                    if StickBugChallenge.IsRunning() then
                        return;
                    end;

                    StickBugChallenge.Run(u224, {
                        Festive = true
                    });
                end);
            end,

            Expiration = Value
        }
    };
    local v226 = {};
    local v227 = {};
    local v228 = {
        Text = "The Stick Nymphs really want to get dolled up for the season.",
        DelayPresses = 1
    };
    local u229 = nil;
    local u230 = nil;
    local u231 = "Festive Nymphs";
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

    v227[1], v227[2], v227[3], v227[4], v227[5], v227[6], v227[7] = "Hey there flesh-bug.", "Think you could lend me a hand?", v228, "But I don\'t have any festive hats, or the stuff I need to make them.", "I\'m not really a festive sort of bug, and I don\'t keep a lot of stuff on hand.", "But just look at those nymphs, so barren and bummed.", {
    Text = "Could you collect what I need to cheer them up?",
    EndCutscene = true
};
    v226.Say = v227;
    v225.Start = v226;
    local v235 = {};
    local v236 = {};
    local v237 = {
        Text = "Here you go little twigs - the flesh bug\'s got your back.",
        DelayPresses = 1
    };
    local u238 = nil;
    local u239 = nil;
    local u240 = "Festive Nymphs";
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

    function v237.Action() -- Line: 3709
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("StickBugXmas24B");
    end;

    v236[1], v236[2], v236[3], v236[4], v236[5], v236[6], v236[7], v236[8] = "Now let\'s take all that stuff you gathered and turn them into hats somehow.", v237, {
    Text = "There. Happy?",

    Action = function() -- Line: 3715, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("StickBugXmas24B");
    end
}, "Now that the Stick Nymphs have hats, Festive Nymphs may spawn during challenges you start with me.", "Festive Nymphs give improved loot, and grant a stack of \"Festive Nymph Blessing\" when you defeat them.", "That blessing gives bonus Capacity, Instant Bee Gather Conversion, Honey Per Pollen, and Bee Attack.", "It stacks up to 250 times and lasts 8 hours. Should be a nice boost to your hive.", {
    Text = "Seems like the Nymphs are raring to go. How about we test their new hats out.",
    EndCutscene = true
};
    v235.Say = v236;
    v225.Finish = v235;
    p221:AddOverrideEvent(v225);
end;

function v1.InitRoboBearOptions(p244, p245) -- Line: 3768
    -- upvalues: Value (copy)
    p244:AddOverrideEvent({
        Type = "Options",
        StartReqs = {
            {
                Type = "Claimed Hive"
            },
            {
                Type = "During Robo Bear Challenge",
                Negate = true
            },
            {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            },
            {
                Type = "Have Flags",
                Negate = true,
                Flags = { "Robo BearXmas2024B" }
            },
            {
                Type = "Completed Quests",
                Quests = { "Robo1" }
            }
        },
        Start = {
            Say = { "(click click click click click)" }
        },
        Options = {
            {
                Text = "Give Present to Robo Bear.",
                ActionTag = "GivePresentRobo BearXmas2024B",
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
                        Flags = { "Robo BearXmas2024B" }
                    } },

                Action = function(p246) -- Line: 3814, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p246);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p246, "Robo BearXmas2024B");
                    PlayerTools.Alert(p246, "🎁 Robo Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25
                        }, {
                            Category = "Eggs",
                            Type = "RoboPass",
                            Amount = 3,
                            IgnoreCap = true
                        }, {
                            Category = "Ornament",
                            Type = "Digital Pet"
                        }, {
                            Category = "Buff",
                            Type = "Cactus Field Boost",
                            Amount = 3
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p246) then
                            ItemPackages.Give(v, Stats, p246);
                        end;
                    end;
                end,

                Response = {
                    Say = { "CHARITABLE GIFT DETECTED", "I did not foresee this event occuring!", ">> Commencing Unwrapping Sequence", "...(krumple krumple)...", "I have received: USB C to USB C Cable, Type C 60W (3.1A) Fast Charging Cable (20FT, 2Pack) Compatible with beePhone 16+16 Pro / beePad Mini 6 / beeBook Pro / Beesung S24+S24 Ultra / + More (USB 2.0, Green).", "I will be able to utilize these. I have many compatible USB C ports. Thank You!", "In return, I will grant you this:", "The [Digital Pet Ornament]!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+10% Capacity", "+25% Capacity in the Spider Field", "+10% Pollen from Event Bees", "And +5% Pollen from Duped Abilities!", ">> GIFT EXCHANGE SEQUENCE COMPLETE: OUTCOME SUCCESS" }
                }
            },
            {
                Text = "Spend 1 Robo Pass to start Robo Bear\'s Challenge.",
                ActionTag = "StartRoboBearChallenge2",
                Requirements = { {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "RoboPass",
                                Amount = 1
                            } }
                    } },

                Action = function(p247) -- Line: 3916, Name: Action
                    if not require(game.ServerStorage.PlayerTools).GetStats(p247) then
                        return;
                    end;

                    local PlayerTools = require(game.ServerStorage.PlayerTools);

                    if PlayerTools.CheckStatReqs(p247, { {
                            Type = "During Robo Bear Challenge"
                        } }) then
                        return;
                    end;

                    require(game.ReplicatedStorage.ItemPackages);
                    local v248 = {
                        Category = "Eggs",
                        Type = "RoboPass",
                        Amount = 1
                    };

                    if not PlayerTools.HasItem(p247, v248) then
                        return;
                    end;

                    PlayerTools.TakeItem(p247, v248);
                    require(game.ServerStorage.RoboBearChallenge).RunForPlayer(p247);
                end,

                Response = {
                    Say = { "> INITIATING Challenge-Type: ROBO BEAR", "> 3.. 2.. 1.. *BEEEEEEEEEEP*" }
                }
            },
            {
                Text = "Explain the rules.",
                Response = {
                    Say = p245
                }
            }
        }
    });
end;

function v1.InitRoboBearQuest(p249, p250) -- Line: 3980
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local v251 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "During Robo Bear Challenge Round",
                Negate = true
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            },
            {
                Type = "Quest Is In Progress",
                Quest = "RoboBearXmas24B",
                Negate = true
            },
            {
                Type = "Completed Quests",
                Quests = { "Robo1" }
            }
        },
        Quest = {
            Name = "RoboBearXmas24B",
            DisplayName = "Robo Bear\'s Party Cake",
            Theme = "Xmas",
            Tasks = {
                {
                    Type = "Collect Goo",
                    Amount = 268435456
                },
                {
                    Type = "Collect Items",
                    Item = "Cog",
                    Amount = 512
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCBeeRerolls",
                    Amount = 8,
                    Description = "Reroll Bees in Robo Bear\'s Challenge 8 times."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCLegendaryUpgradesPurchased",
                    Amount = 4,
                    Description = "Purchase 4 Legendary Upgrades in Robo Bear\'s Challenge."
                },
                {
                    Type = "Pick Bees In RBC",
                    Rarity = "Epic",
                    Amount = 32
                },
                {
                    Type = "Pick Bees In RBC",
                    Rarity = "Event",
                    Amount = 16
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Cogmower",
                    Amount = 64
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Golden Cogmower",
                    Amount = 2
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Collect Red Pollen",
                    Amount = 4
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Collect Blue Pollen",
                    Amount = 4
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Make Honey",
                    Amount = 2
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Convert Pollen",
                    Amount = 2
                },
                {
                    Type = "Collect Items",
                    Item = "RedDrive",
                    Amount = 1
                },
                {
                    Type = "Collect Items",
                    Item = "BlueDrive",
                    Amount = 1
                },
                {
                    Type = "Collect Items",
                    Item = "WhiteDrive",
                    Amount = 1
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Duped Ability",
                    Amount = 64
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 4294967296
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 128
                }, {
                    Category = "Eggs",
                    Type = "Bitterberry",
                    Amount = 64
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 32
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 16
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 8,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 4
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 2
                }, {
                    Category = "Beequip",
                    Type = "Sweatband",
                    Amount = 1,
                    Quality = { 0.6, 1 }
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v252 = {};
    local v253 = {};
    local v254 = {
        Text = "For that reason, I have begun assembling the foundations for a Robo Party Cake.",
        DelayPresses = 1
    };
    local u255 = nil;
    local u256 = nil;
    local u257 = "Robo Party Cake";
    local u258 = nil;
    local u259 = nil;

    function v254.Cutscene() -- Line: 10
        -- upvalues: u257 (copy), u256 (ref), u255 (ref), u258 (copy), u259 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u256 then
            u256 = "CameraTarget";
        end;

        local v260 = game.Workspace.Toys[u257]:FindFirstChild(u256);
        local Position = v260.Position;

        if not u255 then
            u255 = "CameraPos";
        end;

        local WorldPosition = v260:FindFirstChild(u255).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u258 or 1, u259 or 9999999999999);
    end;

    v253[1], v253[2], v253[3], v253[4], v253[5], v253[6], v253[7], v253[8], v253[9], v253[10], v253[11], v253[12], v253[13] = "*BEEP* *BOOP* *BEEP BEEP*", ">> Commencing Anniversary Celebratory Sequence", "Dear User, I am pleased to inform you that this game, Bee Swarm Simulator,", "Is nearly over 7 years old!", v254, "As you may be able to deduce, the cake has not finished loading.", "I require your assistance to assemble the remainder.", "If you complete the cake, you\'ll be able to host Robo Parties", "And surprise the entire server with a celebratory robot invasion!", {
    Text = "One moment please.",
    EndCutscene = true
}, ">> UPLOADING QUEST TO USER\'S QUEST MENU", ">> UPLOAD COMPLETE", "Good Luck!";
    v252.Say = v253;
    v251.Start = v252;
    local v261 = {};
    local v262 = {};
    local v263 = {
        Text = ">> UPLOADING CAKE PARTS TO SCAFFOLDING",
        DelayPresses = 1
    };
    local u264 = nil;
    local u265 = nil;
    local u266 = "Robo Party Cake";
    local u267 = nil;
    local u268 = nil;

    function v263.Cutscene() -- Line: 10
        -- upvalues: u266 (copy), u265 (ref), u264 (ref), u267 (copy), u268 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u265 then
            u265 = "CameraTarget";
        end;

        local v269 = game.Workspace.Toys[u266]:FindFirstChild(u265);
        local Position = v269.Position;

        if not u264 then
            u264 = "CameraPos";
        end;

        local WorldPosition = v269:FindFirstChild(u264).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u267 or 1, u268 or 9999999999999);
    end;

    function v263.Action() -- Line: 4161
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("RoboBearXmas24B");
    end;

    v262[1], v262[2], v262[3], v262[4], v262[5], v262[6], v262[7], v262[8], v262[9], v262[10], v262[11], v262[12], v262[13], v262[14], v262[15], v262[16] = "*BEEP* *BOOP* *BEEP BEEP*", "QUEST COMPLETION DETECTED", "Good work User!", "We\'re now able to assemble the remaining elements of the Robo Party Cake", v263, "...", {
    Text = ">> CAKE ASSEMBLED! READY TO PARTY",

    Action = function() -- Line: 4168, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("RoboBearXmas24B");
    end
}, "Now that this delicious cake is complete, you can initiate a Robo Party once every 3 hours.", "When you do, an assortment of Party Robots will spawn all over the map.", "You and the rest of the players in the server will have 3 minutes to defeat them.", "Defeating Party Robots can grant items and [Robo Party Blessing].", "Defeating all the robots grants bonus rewards and blessing, and ranks up your cake!", "But failing to defeat all the robots in 3 mins ranks your cake down : (", "The higher the rank, the stronger the robots, and the better your rewards.", {
    Text = "Work together with other players to complete your Robo Parties.",
    EndCutscene = true
}, "Teamwork is optimal for maximizing jubilation, and benefits everyone.";
    v262[17] = "Happy Anniversary! And Good Luck!";
    v261.Say = v262;
    v251.Finish = v261;
    p249:AddOverrideEvent(v251);
end;

function v1.InitSpiritBear(p270) -- Line: 4192
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p270:AddOverrideEvent({
        Type = "Options",
        StartReqs = {
            {
                Type = "Have Bees",
                Amount = 35
            },
            {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Spirit BearXmas2024B" }
            } },
        Start = {
            Say = { "Mmmm...mhmm...(she\'s murmuring to herself with her eyes close)..." }
        },
        Options = {
            {
                Text = "Give Present to Spirit Bear.",
                ActionTag = "GivePresentSpirit BearXmas2024B",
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
                        Flags = { "Spirit BearXmas2024B" }
                    } },

                Action = function(p271) -- Line: 4233, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p271);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p271, "Spirit BearXmas2024B");
                    PlayerTools.Alert(p271, "🎁 Spirit Bear has given you some gifts! 🎁", "Festive");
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

                        if ItemPackages.CanGive(v, Stats, p271) then
                            ItemPackages.Give(v, Stats, p271);
                        end;
                    end;

                    require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
                    require(game.ServerStorage.GameEffectsServer).Run({
                        Type = "WindySwarm",
                        Field = "Dandelion Field",
                        Count = 1,
                        Level = 8
                    });
                    task.spawn(function() -- Line: 4275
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
                        "...31...",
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
                        "It\'s a Windy Bee Wobble Head! So silly!",
                        "Looks just like you, doesn\'t it?",
                        "...",
                        "...(shes staring off in the distance)...",
                        "Yes it does.",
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
    local v273 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Have Bees",
                Amount = 35
            },
            {
                Type = "Completed Quests",
                Quests = { "Spirit\'s Starter" }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "SpiritBearXmas24B",
            DisplayName = "Spirit Bear\'s Galentine\'s Shrine",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 4000000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "White Brick Field",
                    Amount = 400000000,
                    Challenge = true
                }, {
                    Type = "Collect Goo",
                    Zone = "Rose Field",
                    Amount = 40000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Brick Bloom",
                    Amount = 1000,
                    DisplayAsFrom = "Brick Blooms"
                }, {
                    Type = "Match Pairs",
                    Amount = 80
                }, {
                    Type = "Share Jelly Beans",
                    Amount = 80
                }, {
                    Type = "Donate To Wind Shrine",
                    Item = "Strawberry",
                    Amount = 333
                }, {
                    Type = "Donate To Wind Shrine",
                    Item = "HardWax",
                    Amount = 3
                }, {
                    Type = "Donate To Wind Shrine",
                    Item = "RedExtract",
                    Amount = 3
                }, {
                    Type = "Donate To Wind Shrine",
                    Item = "StarJelly",
                    Amount = 3
                }, {
                    Type = "Obtain To Give",
                    NPC = "Spirit Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Pale Heart", "Window", "Simple Skyscraper", "Shrugging Heart", "Pink Chair", "Small Pink Tulip", "Small White Daisy", "Small Tickseed", "Small Dandelion" },
                        Amount = { 1, 1, 1, 1, 1, 2, 2, 2, 2 }
                    }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 12000000000
                }, {
                    Category = "Eggs",
                    Type = "FestivePlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "PinkBalloon",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "NightBell",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },

            OnComplete = function(p272) -- Line: 4675, Name: OnComplete
                require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
            end,

            Expiration = Value
        }
    };
    local v274 = {};
    local v275 = {};
    local v276 = {
        Text = "Staring at the Wind Shrine all day is certainly nice, mhmm. But not nicer than sleep.",
        DelayPresses = 1
    };
    local u277 = nil;
    local u278 = nil;
    local u279 = "Galentines Shrine";
    local u280 = nil;
    local u281 = nil;

    function v276.Cutscene() -- Line: 10
        -- upvalues: u279 (copy), u278 (ref), u277 (ref), u280 (copy), u281 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u278 then
            u278 = "CameraTarget";
        end;

        local v282 = game.Workspace.Toys[u279]:FindFirstChild(u278);
        local Position = v282.Position;

        if not u277 then
            u277 = "CameraPos";
        end;

        local WorldPosition = v282:FindFirstChild(u277).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u280 or 1, u281 or 9999999999999);
    end;

    v275[1], v275[2], v275[3], v275[4], v275[5], v275[6], v275[7], v275[8], v275[9], v275[10], v275[11], v275[12], v275[13], v275[14], v275[15], v275[16] = "(Yawn)", "Mmm. One lick of Winter and I can already hear hibernation calling.", "I am in fact a bear, dear. An already quite tired one at that.", "I ought to be asleep in a cozy den, snug as a Bean Bug.", "Poor old Spirit Bear awake all winter, just so that I can help guide you beekeepers", "Fighting against my nature. A losing battle. I could give out any second!", "Pity pity pity me. Hah. (Yawn)", "...", "No, no. I would never hibernate through Beesmas.", "Well, maybe through Beesmas. But never, never through Galentine\'s Day.", "Not Valentine\'s Day, dear. We don\'t do that here. This is a ROBLOX game.", "GALEntine\'s Day. Gale is another word for wind. There\'s another priceless piece of info from Spirit Bear.", "...(Yawn)...", "Oooh, anyhow. If you expect me to stay up any longer I\'ll need your help to get me blood going.", "I need some Galentine\'s decorations to remind me why waking life is so worth it.", v276;
    v275[17], v275[18], v275[19], v275[20], v275[21], v275[22], v275[23], v275[24], v275[25], v275[26], v275[27], v275[28], v275[29], v275[30], v275[31], v275[32] = "Won\'t you help me spruce it up for Galentine\'s Day? Make it look all, mmm, lovey dovey.", "Yes.", "A little bit of pink, a little red...", "Some hearts... Ooooh yes! That ought to do it!", "Nothing says \"reverence for the wind\" like slapping a coat of paint over a sacred site.", {
    Text = "Mmhmm.",
    EndCutscene = true
}, "No, but honestly. It\'s all in good fun. Windy Bee knows.", "Don\'t you know.", "...", "You better know. Because it\'s Galentine\'s Day.", "Anyways, if you help me celebrate wind and love - not just romantic love but, you know. Loooooove!", "Love for the wind and love for the bees, love for the sake of love...", "If you help me celebrate it by decorating the Wind Shrine then, well...", "Then, I just might skip hibernation this year completely.", "Think of all the many more months you\'ll have to spend with me", "All the ramblings and rantings...";
    v275[33], v275[34], v275[35], v275[36], v275[37], v275[38] = "Hah. Ok I\'ll stop before I scare you away.", "Mmhmm, just like the countless others I\'ve scared off in my day.", "(Yawn)", "Well hurry along now. Doll up that shrine, feel free to get creative.", "(Yawn)", "Do hurry though, before I give into my natural winter tendencies...";
    v274.Say = v275;
    v273.Start = v274;
    local v283 = {};
    local v284 = {};
    local v285 = {
        Text = "Looks like your bees are finishing it up just now...",
        DelayPresses = 1
    };
    local u286 = nil;
    local u287 = nil;
    local u288 = "Galentines Shrine";
    local u289 = nil;
    local u290 = nil;

    function v285.Cutscene() -- Line: 10
        -- upvalues: u288 (copy), u287 (ref), u286 (ref), u289 (copy), u290 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u287 then
            u287 = "CameraTarget";
        end;

        local v291 = game.Workspace.Toys[u288]:FindFirstChild(u287);
        local Position = v291.Position;

        if not u286 then
            u286 = "CameraPos";
        end;

        local WorldPosition = v291:FindFirstChild(u286).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u289 or 1, u290 or 9999999999999);
    end;

    function v285.Action() -- Line: 4976
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("SpiritBearXmas24B");
    end;

    v284[1], v284[2], v284[3], v284[4], v284[5], v284[6], v284[7], v284[8], v284[9], v284[10], v284[11], v284[12], v284[13], v284[14], v284[15], v284[16] = "(Yawn)", "All aboard the gravy trai-", "Oh! Oh. I\'m up, I\'m up.", "Still winter, huh?", "...(She closes her eyes again)...", "...", "Hmmm, just savoring that cool soothing air...", "...", "....", "I\'m up. Don\'t worry.", "...", "(Yawn)", "(She jolts open her eyes and straightens up a bit)", "Ok! Lets see what you\'ve done with the shrine.", v285, {
    Text = "Ooo how lovely! Certainly worth getting up for!",

    Action = function() -- Line: 4982, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("SpiritBearXmas24B");
    end
};
    v284[17], v284[18], v284[19], v284[20], v284[21], v284[22], v284[23], v284[24], v284[25], v284[26], v284[27], v284[28], v284[29], v284[30], v284[31], v284[32] = "It perfectly embodies the winds of love, which blow us around, leave us without a paddle.", "The winds in our sail that casts us away towards exotic shores", "Into embraces that are as warm as they are unfamiliar, might feel as right as they do wrong", "Those gales of chance we call romance - responsible for all love (and hate)", "That\'ve carved us out of formless wax, through an endless series of gentle breezes and violent gusts", "Bent our desires like the branches of a young and unsturdy tree, to conform with a greater movement", "That of love, which is us, became us, brings us together - all without a care for our say!", "A river doesn\'t ask a bend if it wants to be a pond.", "The moon doesn\'t ask the sea if it\'s ready to rise or fall.", "Time doesn\'t stop when you break your clock", "And the winds don\'t ask the trees when they\'d like to move their leaves!", "The Galentine\'s Shrine reminds us that we\'re all just a bunch of lost-in-love fools!", "Blown around by a greater force that both beyond us, and became us. True love!", {
    Text = "(Cough)",
    EndCutscene = true
}, "Mmhm.", "That\'s nice.";
    v284[33], v284[34], v284[35], v284[36], v284[37], v284[38], v284[39], v284[40], v284[41], v284[42], v284[43], v284[44], v284[45], v284[46], v284[47], v284[48] = "...(She gazes at the Galentine\'s Shrine)...", "How can I ever repay you and your bees?", "I know. I knooow.", "...(She digs around in her Petal Belt)...", "...(She pulls out a rolled up piece of paper)...", "...(She leans over and whispers in your ear as she hands it over)...", "my winter memory match password. don\'t share it...", "with this, you can use the winter memory match. costs snowflakes. gives good stuff. shhhh, just take it.", "Ok! That\'s it!", "...", "No, no it\'s not.", "I forgot to mention: I\'ve heard - I can\'t confirm, but I\'ve heard...", "If you donate enough [Strawberries] to the Galentine\'s Shrine, you might just fall in love!", "With who or what? Who knows! That\'s the beauty of it.", "If you\'re feeling adventurous, you could give it a try.", "I\'m not saying you should, I\'m no Aphrodite.";
    v284[49], v284[50], v284[51], v284[52], v284[53], v284[54], v284[55] = "But you can, if you like. It\'s Beesmas, you can do whatever you like during Beesmas.", "Thank you dear for all your hard work! I promise I won\'t hibernate this winter so that I can admire it.", "(Yawn)", "I won\'t hibernate, no. I\'ll just...", "I\'ll just nap here and there...", "...", "Cause it\'s so, soo cold in the winter...";
    v283.Say = v284;
    v273.Finish = v283;
    p270:AddOverrideEvent(v273);
end;

function v1.InitGummyBear(p292) -- Line: 5239
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local u293 = { {
            Type = "Completed Quests",
            Quests = { "GummyBearXmas24B" }
        } };

    local function tpPlayerBack(p294) -- Line: 5252
        local Character = p294.Character;

        if not Character then
            return;
        end;

        local SpawnPos = p294:WaitForChild("SpawnPos", 1);

        if SpawnPos and SpawnPos.Value.p.Y > -1000 then
            Character:MoveTo(SpawnPos.Value.Position);

            return;
        end;

        Character:MoveTo(workspace.SpawnLocation.Position + Vector3.new(0, 5, 0));
    end;

    p292:AddOverrideEvent({
        Type = "Options",
        StartReqs = {
            {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Gummy BearXmas2024B" }
            } },
        Start = {
            Say = { "A beekeeper approaches, Gummy Bee!" }
        },
        Options = {
            {
                Text = "Give Present to Gummy Bear.",
                ActionTag = "GivePresentGummy BearXmas2024B",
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
                        Flags = { "Gummy BearXmas2024B" }
                    } },

                Action = function(p295) -- Line: 5307, Name: Action
                    -- upvalues: u293 (copy)
                    local PlayerTools = require(game.ServerStorage.PlayerTools);

                    if not PlayerTools.CheckStatReqs(p295, u293) then
                        return;
                    end;

                    local Stats = PlayerTools.GetStats(p295);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p295, "Gummy BearXmas2024B");
                    PlayerTools.Alert(p295, "🎁 Gummy Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 1,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "CausticWax",
                            Amount = 2,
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

                        if ItemPackages.CanGive(v, Stats, p295) then
                            ItemPackages.Give(v, Stats, p295);
                        end;
                    end;
                end,

                Response = {
                    Say = function() -- Line: 5358, Name: Say
                        -- upvalues: u293 (copy)
                        return require(game.ReplicatedStorage.ClientStatTools).CheckReqs(u293) and { "What is that in your two hands, Gummy Soldier?", "A customary delivery... A gesture of GOO-d will.", "Gummy Bee and I permit you to open it for us.", "...(krumple krumple)...", "AH! A bottle of cannon cleaner!", "Properly maintaining your Gummy cannon is essential to a successful invasion.", "We will be putting this to good use!", "In exchange, my gooey grunt, I give you this:", "The [Gummy Globe Ornament]! Let it serve as a constant reminder that better days WILL COME.", "And the unbearably bitter and salty states of all worlds will give way to a SWEET future.", "ALL worlds will be GOOnited when Gummy Bee and I are through.", "And with that ornament on your wooden plant, you\'ll receive the following boosts to aid in our GOO CRUCADE.", "+10% Capacity", "+25% Coconut Field Capacity", "+1% Super-Crit Chance", "And +10% GOO!", "Now go GOO UP the pathetic Beesmas festivities once and for all!" } or { "A box wrapped in colorful paper... a gift?", "You believe you\'re worthy of exchanging gifts with US? HAH", "We do not accept trifles from meager meat-based civilians.", "Prove yourself by completing our quest and we may reconsider." };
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
    p292:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "Gummy BearXmas2024B" },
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
                Quests = { "GummyBearXmas24B" }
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
    local v296 = {
        StartReqs = {
            {
                Type = "Have Items",
                Items = { {
                        Category = "Accessory",
                        Type = "Gummy Mask"
                    } },
                Or = {
                    Type = "Have Items",
                    Items = { {
                            Category = "Accessory",
                            Type = "Gummy Boots"
                        } }
                }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "GummyBearXmas24B",
            DisplayName = "Gummy Bear\'s Goo Years Beacon",
            Theme = "Xmas",
            Tasks = {
                {
                    Type = "Collect Goo",
                    Color = "White",
                    Amount = 800000000000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Mountain Top Field",
                    Amount = 80000000000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Clover Field",
                    Amount = 80000000000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Pineapple Patch",
                    Amount = 80000000000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Gummy Ability",
                    Amount = 1000,
                    DisplayAsFrom = "Gummy Bee"
                },
                {
                    Type = "Use Items",
                    Item = "Gumdrops",
                    Amount = 2500
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Slime",
                    Amount = 1000
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Mechsquito",
                    Amount = 1000
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Party Cogturret",
                    Amount = 200
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Collect Goo",
                    Amount = 10
                },
                {
                    Type = "Collect Items",
                    Item = "Gumdrops",
                    Amount = 5000
                },
                {
                    Type = "Collect Items",
                    Item = "Neonberry",
                    Amount = 100
                },
                {
                    Type = "Collect Items",
                    Item = "GlitchedDrive",
                    Amount = 1
                },
                {
                    Type = "Defeat Puffshrooms",
                    Zone = "Mountain Top Field",
                    Rarity = "Rare",
                    Amount = 1
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Epic",
                    Amount = 1
                },
                {
                    Type = "Use Toy",
                    Toy = "Blue Cannon",
                    Amount = 25
                },
                {
                    Type = "Use Toy",
                    Toy = "Yellow Cannon",
                    Amount = 25
                },
                {
                    Type = "Use Toy",
                    Toy = "Red Cannon",
                    Amount = 25
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 8000000000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 100,
                    IgnoreCap = true
                }, {
                    Category = "Beequip",
                    Type = "Candy Ring",
                    Amount = 1,
                    Quality = { 0.5, 1 }
                }, {
                    Category = "Eggs",
                    Type = "GiftedDiamond",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "AtomicTreat",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 50,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 100,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 500
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v297 = {};
    local v298 = {};
    local v299 = {
        Text = "This beacon requires a lot of goo to activate...",
        DelayPresses = 1
    };
    local u300 = nil;
    local u301 = nil;
    local u302 = "Gummy Beacon";
    local u303 = 0;
    local u304 = nil;

    function v299.Cutscene() -- Line: 10
        -- upvalues: u302 (copy), u301 (ref), u300 (ref), u303 (copy), u304 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u301 then
            u301 = "CameraTarget";
        end;

        local v305 = game.Workspace.Toys[u302]:FindFirstChild(u301);
        local Position = v305.Position;

        if not u300 then
            u300 = "CameraPos";
        end;

        local WorldPosition = v305:FindFirstChild(u300).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u303 or 1, u304 or 9999999999999);
    end;

    v298[1], v298[2], v298[3], v298[4], v298[5], v298[6], v298[7], v298[8], v298[9], v298[10], v298[11], v298[12], v298[13], v298[14], v298[15] = "Gummy Bee and I have been watching your progress.", "You\'ve crafted our gear, and begun your march down the sweet and sticky path of a Gummy Soldier.", "GOO-d decision, beekeeper. Now PROVE yourself to me!", "The asinine Bee Bear insists on enacting Beesmas in July.", "But there is no room for SNOW in this season - now is the time for GOO!", "Let\'s bring a swift and sticky end to Beesmas, and usher in the New Year - the GOO YEAR!", "GUNK UP their gaudy decorations with the might of your [Gumdrops]!", "Light up the sky with OOEY GOOEY GUMMY EXPLOSIONS!", "And pave the way for a full on Goo Year\'s Invasion.", v299, "You\'ll also need to destroy a variety of foes", "to collect the intel and parts required for its operation.", "But when the beacon is charged, Gummy Bee and I will be able to begin phase 2!", {
    Text = "YOU are the front line of the Gummy Empire!",
    EndCutscene = true
}, "Through you, a saccharinely sweet ending to Beesmas is imminent! HAH!";
    v297.Say = v298;
    v296.Start = v297;
    local v306 = {};
    local v307 = {};
    local v308 = {
        Text = "Gummy Bee, initiate confiGOOration sequence.",
        DelayPresses = 1
    };
    local u309 = nil;
    local u310 = nil;
    local u311 = "Gummy Beacon";
    local u312 = 0;
    local u313 = nil;

    function v308.Cutscene() -- Line: 10
        -- upvalues: u311 (copy), u310 (ref), u309 (ref), u312 (copy), u313 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u310 then
            u310 = "CameraTarget";
        end;

        local v314 = game.Workspace.Toys[u311]:FindFirstChild(u310);
        local Position = v314.Position;

        if not u309 then
            u309 = "CameraPos";
        end;

        local WorldPosition = v314:FindFirstChild(u309).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u312 or 1, u313 or 9999999999999);
    end;

    function v308.Action() -- Line: 5798
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("GummyBearXmas24B");
    end;

    v307[1], v307[2], v307[3], v307[4], v307[5], v307[6], v307[7], v307[8], v307[9] = "GOO-d work, soldier! The beacon is nearly charged!", v308, "Aligning sugar signals... proceeding with pectin protocol...", {
    Text = "HAHAH! The Gummy Beacon is online!",

    Action = function() -- Line: 5805, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("GummyBearXmas24B");
    end
}, "With this, you can teleport Gummy Bee and myself to the mountain for a Gummy Siege every 8 hours.", "Using my Gummy Cannon, I\'ll bombard the flowers with GLORIOUS [GUMDROPS] AND GOO...", "While my Gummy Bees aid you in a swift and brutally goo-ful blitz!", {
    Text = "Bee Bear was a FOOL to attempt Beesmas this late!",
    EndCutscene = true
}, "It ends now! Let\'s usher in the GOO YEAR with a BANG!";
    v306.Say = v307;
    v296.Finish = v306;
    p292:AddOverrideEvent(v296);
end;

function v1.InitHoneyBee(p315) -- Line: 5828
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p315:AddOverrideEvent({
        Type = "Options",
        StartReqs = {
            {
                Type = "Have Bees",
                Amount = 15
            },
            {
                Type = "Equip Accessory",
                Accessory = "Honey Mask"
            },
            {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Honey BeeXmas2024B" }
            } },
        Start = {
            Say = { "Bzzz zzz zzuh..." }
        },
        Options = {
            {
                Text = "Give Present to Honey Bee.",
                ActionTag = "GivePresentHoney BeeXmas2024B",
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
                        Flags = { "Honey BeeXmas2024B" }
                    } },

                Action = function(p316) -- Line: 5875, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p316);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.TakeItem(p316, {
                        Category = "Honey",
                        Alert = true,
                        Logged = true,
                        Amount = math.min(4500, Stats.Honey)
                    });
                    PlayerTools.GivePresent(p316, "Honey BeeXmas2024B");
                    PlayerTools.Alert(p316, "🎁 Honey Bee has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "TropicalDrink",
                            Amount = 5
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

                        if ItemPackages.CanGive(v, Stats, p316) then
                            ItemPackages.Give(v, Stats, p316);
                        end;
                    end;
                end,

                Response = {
                    Say = { "Bzzz buz ZZ! ZZZZZ BZZ BZZZZ!!!", "...(krumple krumple)...", "(You open up the [Present] for Honey Bee)", "(The box contains a singular Honey Token)", "BUZZZZZZZUH BZZZZZZZ! Bzz zz zz!", "(Honey Bee\'s eye open wide with joy)", "(You can tell it\'s very grateful)", "Bzzzz zzz buzz bz BUZ zz.", "(Honey Bee pulls out a platic bag full of honey)", "(Inside floats a crude plastic figurine of Honey Bee)", "Zzzz!", "(You can sense that with this on the Beesmas Tree, you\'ll receive these boosts:)", "(+25% Convert Rate)", "(+10% Epic Bee Pollen)", "(+10% Honey From Tokens)", "(And +1% Honey Per Goo)", "Bzz zuh Buzz buzz BuzzZuhz (Honey Bee smiles warmly)" }
                }
            },
            {
                Text = "Talk to Honey Bee."
            }
        }
    });
    local v318 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Completed Quests",
                Quests = { "BlackBearXmas24B" }
            },
            {
                Type = "Have Bees",
                Amount = 15
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "HoneyBeeXmas24B",
            DisplayName = "Honey Bee\'s Honey Wreath?",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Make Honey",
                    Amount = 999999999,
                    Farmed = true
                }, {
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
                    Type = "Collect Tokens",
                    Tag = "Honey Mark",
                    Amount = 9999
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honeystorm",
                    Amount = 9999,
                    DisplayAsFrom = "Honeystorms"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey Gift",
                    Amount = 999
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey Wreath",
                    Amount = 99,
                    DisplayAsFrom = "the Honey Wreath"
                }, {
                    Type = "Collect Items",
                    Item = "Honeysuckle",
                    Amount = 99
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 9999999999
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 99,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 999999,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 9,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "TropicalDrink",
                    Amount = 9
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 9,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MarshmallowBee",
                    Amount = 9,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 9
                }, {
                    Category = "Beequip",
                    Type = "Pink Shades",
                    Amount = 1,
                    OpenMenu = true,
                    Quality = { 0.6, 1 }
                }, {
                    Category = "Buff",
                    Type = "Conversion Boost",
                    Amount = 8
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },

            OnComplete = function(p317) -- Line: 6154, Name: OnComplete
                require(game.ServerStorage.Honeystorm).Trigger("Honey Bee");
            end,

            Expiration = Value
        }
    };
    local v319 = {};
    local v320 = {};
    local v321 = {
        Text = "Buzz bzzz? Bzz bzz? BZ BZZ?",
        DelayPresses = 1
    };
    local u322 = nil;
    local u323 = nil;
    local u324 = "Honey Bee Wreath";
    local u325 = 0.5;
    local u326 = nil;

    function v321.Cutscene() -- Line: 10
        -- upvalues: u324 (copy), u323 (ref), u322 (ref), u325 (copy), u326 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u323 then
            u323 = "CameraTarget";
        end;

        local v327 = game.Workspace.Toys[u324]:FindFirstChild(u323);
        local Position = v327.Position;

        if not u322 then
            u322 = "CameraPos";
        end;

        local WorldPosition = v327:FindFirstChild(u322).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u325 or 1, u326 or 9999999999999);
    end;

    v320[1], v320[2], v320[3], v320[4], v320[5], v320[6], v320[7] = "Bzzzz... BUZZ BZZZZ! Buzzz zz ZZ?", "(Honey Bee sounds concerned)", v321, "(It\'s staring longingly towards the Honey Wreath)", "(Its buzz sounds woefully disappointed)", {
    Text = "Buzz bzz zuh... zz...",
    EndCutscene = true
}, "ZUHZZ BUZZUH!";
    v319.Say = v320;
    v318.Start = v319;
    local v328 = {};
    local v329 = {};
    local v330 = {
        Text = "(Honey Bee smiles towards the Honey Wreath)",
        DelayPresses = 1
    };
    local u331 = nil;
    local u332 = nil;
    local u333 = "Honey Bee Wreath";
    local u334 = nil;
    local u335 = nil;

    function v330.Cutscene() -- Line: 10
        -- upvalues: u333 (copy), u332 (ref), u331 (ref), u334 (copy), u335 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u332 then
            u332 = "CameraTarget";
        end;

        local v336 = game.Workspace.Toys[u333]:FindFirstChild(u332);
        local Position = v336.Position;

        if not u331 then
            u331 = "CameraPos";
        end;

        local WorldPosition = v336:FindFirstChild(u331).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u334 or 1, u335 or 9999999999999);
    end;

    function v330.Action() -- Line: 6191
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("HoneyBeeXmas24B");
    end;

    v329[1], v329[2], v329[3], v329[4], v329[5], v329[6], v329[7], v329[8], v329[9], v329[10], v329[11] = "Bzz zzuh zuh!", v330, "(Its smile grows more and more grotesquely wide)", {
    Text = "BUZZZUH!!",

    Action = function() -- Line: 6198, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("HoneyBeeXmas24B");
    end
}, "(Pure satisfaction can be felt in the bee\'s gaze)", "Bzzz zzz buzz zuh. Zuh zuzh zhhzhh zzz zuh zuh.", {
    Text = "Buzz buzz zuh. Zzzz ZZZZ bzz.",
    EndCutscene = true
}, "(You aren\'t sure what the bee is trying to say)", "(But somehow you can sense that the Honey Wreath will now grant x2 honey)", "(And that it\'ll summon a Lvl 20 Honey Bee with each use... maybe)", "Buzz buzz!";
    v328.Say = v329;
    v318.Finish = v328;
    p315:AddOverrideEvent(v318);
end;

function v1.InitBubbleBeeMan(p337) -- Line: 6227
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local u338 = { {
            Type = "Give Presents",
            Amount = 16
        } };
    p337:AddOverrideEvent({
        Type = "Options",
        StartReqs = {
            {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Bubble Bee ManXmas2024B" }
            } },
        Start = {
            Say = { "Bub bub bub" }
        },
        Options = {
            {
                Text = "Give Present to Bubble Bee Man.",
                ActionTag = "GivePresentBubble Bee ManXmas2024B",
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
                        Flags = { "Bubble Bee ManXmas2024B" }
                    } },

                Action = function(p339) -- Line: 6274, Name: Action
                    -- upvalues: u338 (copy)
                    local PlayerTools = require(game.ServerStorage.PlayerTools);

                    if not PlayerTools.CheckStatReqs(p339, u338) then
                        return;
                    end;

                    local Stats = PlayerTools.GetStats(p339);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p339, "Bubble Bee ManXmas2024B");
                    PlayerTools.Alert(p339, "🎁 Bubble Bee Man has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Box-O-Frogs",
                            Amount = 9,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "RoboPass",
                            Amount = 4,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "Brick",
                            Amount = 2,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "BuoyantBeeJelly",
                            Amount = 1,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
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
                            Type = "Blue Boost",
                            Amount = 2
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p339) then
                            ItemPackages.Give(v, Stats, p339);
                        end;
                    end;
                end,

                Response = {
                    Say = function() -- Line: 6327, Name: Say
                        -- upvalues: u338 (copy)
                        return require(game.ReplicatedStorage.ClientStatTools).CheckReqs(u338) and {
                            "Huhhhhh",
                            "you did it. You actally did it",
                            "You gave a [Present] to everyone else; And now you\'ve got one left over",
                            "Well ill be an offsale hat",
                            "the madman. The legend. Good on ya good on y",
                            "a",
                            "Nd now its my turn.",
                            "...(krumple krumple)...",
                            "this box contains nothing but 6 mirrors glued to each side",
                            "I gaze inside the box and see myself from multiple angles",
                            "i hardly recognize myself,.,",
                            "I wonder if this is really how peopple see me",
                            "i Question if my left eyes pupil has always had white popping through like that",
                            "I wonder why my nose consists of so few polygons",
                            "(cough)",
                            "I ask myself, why does my skin look like that",
                            "I ask myself, if im an immortal honeyday god, why do i look so frail",
                            "i feel it for the first time. The urgency of mortality",
                            "The horror of corporeal embodiment --that i am only what i see,",
                            "From a multitude of angles. that each mirror reflects just a small glimpse of that totality/",
                            "A totality that I cant deny",
                            "and I don\'t know if like that.",
                            "..",
                            "Thank you. This was the greatest gift of all\'",
                            "the gift of self-reflection.............",
                            ",.....",
                            "Sorry, having a moment here",
                            "....",
                            "So take my gift to you its,its the best thing I got",
                            "it\'s. Well, just, juest go look at the tree..",
                            "And leave myself, alone, with the reflection of me",
                            "merry besmas"
                        } or { "Ooooh... uh...", "Ok, well. Yeah, first, thanks.", "But uhhh no thanks. No. Just no.", "I mean, er... I\'m the one whose supposed to make you give the gifts", "You give them out, you spread that Beesmas cheer, that\'s on you", "And, right. Ok so you\'re doing that now, but don\'t do it to me.", "I don\'t need gifts, like - What\'s the point? What?", "Have you given a present to everyone else yet?? Huh? Huh??", "Huh?", "...", "I didn;\'t; think so" };
                    end
                }
            },
            {
                Text = "Talk to Bubble Bee Man."
            }
        }
    });
    local v340 = Value;
    local v341 = {
        StartReqs = {
            {
                Type = "Completed Quests",
                Quests = { "BeeBear24B_20" }
            },
            {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Xmas2025Tracker",
                        Amount = 15
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = v340
            }
        },
        Quest = {
            DisplayName = "B.B.M\'s Naughty List",
            Name = "BBMXmas24B",
            Theme = "Xmas",
            Requirements = {
                {
                    Type = "Completed Quests",
                    Quests = { "BeeBear24B_20" }
                },
                {
                    Type = "Have Items",
                    Items = { {
                            Category = "Eggs",
                            Type = "Xmas2025Tracker",
                            Amount = 15
                        } }
                },
                {
                    Type = "Before Deadline",
                    Deadline = v340
                }
            },
            Tasks = {
                {
                    Type = "Make Honey",
                    Amount = 19999911999911,
                    Farmed = true
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Mountain Top Field",
                    Color = "Blue",
                    Amount = 1800237627929
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Stump Field",
                    Color = "White",
                    Amount = 777931111111
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Gifted Bee",
                    Amount = 3628448966423,
                    Desc = "Collect 3,628,448,966,423 Pollen with Gifted Bees."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Rare Bee",
                    Amount = 777666555443,
                    Desc = "Collect 777,666,555,443 Pollen with Rare Bees."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Bubble Bee",
                    Amount = 222111000456,
                    Desc = "Collect 222,111,000,456 Pollen with Bubble Bees."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Brave Bee",
                    Amount = 17000000000,
                    Desc = "Collect 17,000,000,000 Pollen with Brave Bees."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Rascal Bee",
                    Amount = 17000000000,
                    Desc = "Collect 17,000,000,000 Pollen with Rascal Bees."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Bumble Bee",
                    Amount = 17000000000,
                    Desc = "Collect 17,000,000,000 Pollen with Bumble Bees."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Looker Bee",
                    Amount = 17000000000,
                    Desc = "Collect 17,000,000,000 Pollen with Looker Bees."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Rad Bee",
                    Amount = 17000000000,
                    Desc = "Collect 17,000,000,000 Pollen with Rad Bees."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Cool Bee",
                    Amount = 17000000000,
                    Desc = "Collect 17,000,000,000 Pollen with Cool Bees."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Stubborn Bee",
                    Amount = 17000000000,
                    Desc = "Collect 17,000,000,000 Pollen with Stubborn Bees."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Bomber Bee",
                    Amount = 17000000000,
                    Desc = "Collect 17,000,000,000 Pollen with Bomber Bees."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Hasty Bee",
                    Amount = 17000000000,
                    Desc = "Collect 17,000,000,000 Pollen with Hasty Bees."
                },
                {
                    Type = "Collect Goo",
                    Amount = 1800737368669
                },
                {
                    Type = "Collect Goo",
                    Color = "Red",
                    Amount = 439282446968
                },
                {
                    Type = "Collect Goo",
                    Zone = "Blue Flower Field",
                    Amount = 404404404
                },
                {
                    Type = "Collect Goo",
                    Zone = "Mixed Brick Field",
                    Amount = 404404404
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 2014687
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Beesmas Cheer",
                    Amount = 239
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Duped Ability",
                    Amount = 3210
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Epic Bee Ability",
                    Amount = 4321
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Brick",
                    Amount = 4568
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Snowbear",
                    Amount = 3457,
                    DisplayAsFrom = "Snowbears"
                },
                {
                    Type = "Pop Bubbles",
                    Amount = 123457
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1989,
                    Description = "Pop 1,989 Gold Bubbles.",
                    Tag = { "Happenings", "PoppedGoldBubbles" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "MarksInTriangulates",
                    Amount = 1111,
                    Description = "Capture 1,111 Marks in Triangulates."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "PreciseMarksSpawned",
                    Amount = 333,
                    Description = "Spawn 333 Precise Marks."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Coconut Combo BuffStacks",
                    Amount = 10001,
                    Description = "Collect 10,001 Stacks of Coconut Combo."
                },
                {
                    Type = "Have Total",
                    Temporapy = true,
                    Tag = "Mechsquito Toxin BuffStacks",
                    Amount = 1001,
                    Description = "Collect 1,001 Stacks of Mechsquito Toxin."
                },
                {
                    Type = "Use Items",
                    Item = "GlitchedDrive",
                    Amount = 14
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "WaxDestroys",
                    Amount = 49,
                    Description = "Destroy 49 Beequips with Caustic Waxes."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "NumBeeMutations",
                    Amount = 48,
                    Description = "Grant a Bee a Mutation 48 times."
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Legendary",
                    Zone = "Pine Tree Forest",
                    Amount = 4
                },
                {
                    Type = "Defeat Puffshrooms",
                    Level = 20,
                    Amount = 20
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 38,
                    Description = "Die to a Ladybug 38 times.",
                    Tag = { "DeathsBySource", "Ladybug" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 9,
                    Description = "Die to a Festive Nymph 9 times.",
                    Tag = { "DeathsBySource", "Festive Nymph" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 4,
                    Description = "Die to a Cogturret\'s Cog 4 times.",
                    Tag = { "DeathsBySource", "Cogturret Cog" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 4,
                    Description = "Die to a Party Cogmower 4 times.",
                    Tag = { "DeathsBySource", "Party Cogmower" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Die to a Golden Cogmower 1 time.",
                    Tag = { "DeathsBySource", "Golden Cogmower" }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Amount = 2,
                        Type = { "Strawberry Field Stamp", "Rose Field Stamp", "Pumpkin Patch Stamp", "Cactus Field Stamp", "Mountain Top Field Stamp", "Hub Field Stamp", "Coconut Field Stamp", "Dandelion Field Stamp", "Mushroom Field Stamp", "Blue Flower Field Stamp", "Sunflower Field Stamp", "Clover Field Stamp", "Pineapple Patch Stamp", "Bamboo Field Stamp" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Amount = 2,
                        Type = { "Right Gold Swirl Fleuron", "Right Shining Diamond Fleuron", "Right Mythic Gem Fleuron" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Amount = 2,
                        Type = { "Left Gold Swirl Fleuron", "Left Shining Diamond Fleuron", "Left Mythic Gem Fleuron" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Type = "Flying Bee Bear",
                        Amount = 3
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Ant Field Stamp", "Festive Pea" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Type = "Flying Festive Bee",
                        Amount = 1
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Type = "Tadpole",
                        Amount = 1
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Type = "Prismatic Mushroom",
                        Amount = 1
                    }
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 21
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 40023627477283
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "SunflowerSeed",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 644,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Box-O-Frogs",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "NectarShowerVial",
                    Amount = 7,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "NectarTester",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "DebugWax",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "GiftedBubbleBee",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },
            Expiration = v340
        },
        Unready = {
            Say = { "What", "??? ? ?", "What the what", "The. What the?", "I can see it all. All of it.", "I\'m the spirit of surveilence itself. THE all seeing consciousness", "THE one who knows if you\'ve been bad or good", "but even I can\'t see the reason why we\'re doing beesmas again so soon", "I aint ready for this. MOr importantly ---", "You aint ready for me, honeypaws. If you want to jingle with Bubble Claus..s.", "   You;ve got to set the stage just right", "Complete EVERY other Beesmas quest (theyre in the game now)", "And only then will things start get real.", "now if you\'ll excuse me..", "I have to come up with some, ridiculous stuff for your to do eventually" }
        }
    };
    local v342 = {};
    local v343 = {};
    local v344 = {
        Text = "lets find out",
        DelayPresses = 1
    };
    local u345 = nil;
    local u346 = nil;
    local u347 = "Naughty List";
    local u348 = 1;
    local u349 = nil;

    function v344.Cutscene() -- Line: 10
        -- upvalues: u347 (copy), u346 (ref), u345 (ref), u348 (copy), u349 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u346 then
            u346 = "CameraTarget";
        end;

        local v350 = game.Workspace.Toys[u347]:FindFirstChild(u346);
        local Position = v350.Position;

        if not u345 then
            u345 = "CameraPos";
        end;

        local WorldPosition = v350:FindFirstChild(u345).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u348 or 1, u349 or 9999999999999);
    end;

    v343[1], v343[2], v343[3], v343[4], v343[5], v343[6], v343[7], v343[8], v343[9], v343[10], v343[11], v343[12], v343[13], v343[14], v343[15], v343[16] = "Some of us.. some o fyou are good folk. Plain good folk.", "But some of yall are BAD to the core.", "It\'s up to me to sort the ripe from the rotten", "(cough)", "Whose been a festive fuji... whose been a naughty.. granny smith...", "You oughta know.", "Cause you finished just about everything this beamsmas. And found a server version 563+", "Good Job  👍", "Now you get to be judge, jury, and... maybe executioner too", "But who are we going to exe -- who are we punishing this year?", "EERrrrr", v344, "this is the nauty list. Everyone who sinned over the last 300 days goes on it", "And only WE can determine if they sinned", "i\'ve been watching every1 all year and basically I forgot who did what", "what the heck idd you expect..";
    v343[17], v343[18], v343[19], v343[20], v343[21], v343[22], v343[23], v343[24], v343[25] = "Theres like 8 billion roblox accounts and im watchi ng all of them at once", "Naiughty bots distracting me", "But if you complete this. If you do thjis", "If you do these things Onett facerolled onto his keyboard", "It just might retrigger my memory and he;olp me finish the Naughty List finally this april.", {
    Text = "Let\'s judge everyone from the moral high ground of the top of the bear gate",
    EndCutscene = true
}, "You\'ve earned that right, cause you saved beamsmas after all", "(*cough)", "Just get to it before you get the coal";
    v342.Say = v343;
    v341.Start = v342;
    v341.Ongoing = {
        Say = { "I\'m spying on high profile politicians" }
    };
    local v351 = {};
    local v352 = {};
    local v353 = {
        Text = "Stick their names on the list for everyone to see",
        DelayPresses = 1
    };
    local u354 = nil;
    local u355 = nil;
    local u356 = "Naughty List";
    local u357 = nil;
    local u358 = nil;

    function v353.Cutscene() -- Line: 10
        -- upvalues: u356 (copy), u355 (ref), u354 (ref), u357 (copy), u358 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u355 then
            u355 = "CameraTarget";
        end;

        local v359 = game.Workspace.Toys[u356]:FindFirstChild(u355);
        local Position = v359.Position;

        if not u354 then
            u354 = "CameraPos";
        end;

        local WorldPosition = v359:FindFirstChild(u354).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u357 or 1, u358 or 9999999999999);
    end;

    function v353.Action() -- Line: 7181
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BBMXmas24B");
    end;

    v352[1], v352[2], v352[3], v352[4], v352[5], v352[6], v352[7], v352[8], v352[9], v352[10], v352[11], v352[12], v352[13], v352[14], v352[15], v352[16] = "Watching literally everyone all year long makes me feel sick", "Why do we do the thins we do? Why were we put on this planet. Just to be naughty???", "And all the nice things too, like, why......", "Err", "Like, it\'s kind of cool I guess. But also.... who cares", "Anyways, list em off. Whose been naughty???", v353, "Don\'t.. well, don\'t dox them though, maybe blank out some of the letters..", "Whatever...", "rr", "...(scribble scribble)...", "Dang thats a lot of names", {
    Text = "allllllrigh t",

    Action = function() -- Line: 7192, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BBMXmas24B");
    end
}, "Looks like we\'ve got a 84% naughty rate. Down from last years 100%. the world is healing", "Probably becaeus you and your bees. The joy of your bees.", "How much you believe in me or whatever";
    v352[17], v352[18], v352[19], v352[20], v352[21] = "Blind faith in the power of doing whatever quest I make you do and what not", "Bless you. Bless your weird dedicated soul", "imma go punish everyone you just narcd on", "You can help too, just use that list", "merry beamsmas";
    v351.Say = v352;
    v341.Finish = v351;
    p337:AddEvent(v341);
end;

function v1.InitSunBear(p360) -- Line: 7297
    -- upvalues: Value (copy)
    p360:AddOverrideEvent({
        Type = "Options",
        StartReqs = {
            {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Sun BearXmas2024B" }
            } },
        Start = {
            Say = { "I\'m just chilling." }
        },
        Options = {
            {
                Text = "Give Present to Sun Bear.",
                ActionTag = "GivePresentSun BearXmas2024B",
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
                        Flags = { "Sun BearXmas2024B" }
                    } },

                Action = function(p361) -- Line: 7334, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p361);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p361, "Sun BearXmas2024B");
                    PlayerTools.Alert(p361, "🎁 Sun Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "JellyBeans",
                            Amount = 15,
                            IgnoreCap = true
                        }, {
                            Category = "Ornament",
                            Type = "Steering Wheel"
                        }, {
                            Category = "Buff",
                            Type = "Clover Field Boost",
                            Amount = 3
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p361) then
                            ItemPackages.Give(v, Stats, p361);
                        end;
                    end;
                end,

                Response = {
                    Say = { "Really cool of you to think of giving a [Present] to a tourist like me!", "Guess as long as I\'m here, I should participate in the festivities.", "Well, what\'d you get me?", "...(krumple krumple)...", "Haha! It\'s a Bee Swarm Simulator bumper sticker!", "This\'ll go great on the back of my RV.", "Another fine piece of my traveling memorabilia.", "And hey, I\'m no jerk. Of course I got you something too:", "It\'s the [Steering Wheel Ornament]!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+5% Pollen from Legendary Bees", "And +5% Ability Token Lifespan!", "That thing\'s one of a kind. Consider yourself lucky.", "I\'m glad I stuck around! Merry Beesmas, as they say around here!" }
                }
            },
            {
                Text = "Talk to Sun Bear."
            }
        }
    });
end;

return v1;