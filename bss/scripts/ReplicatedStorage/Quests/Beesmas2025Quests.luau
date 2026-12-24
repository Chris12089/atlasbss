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
                Flags = { "Mother BearXmas2025" }
            } },
        Start = {
            Say = { "The Honeydays bring the bees so much joy!" }
        },
        Options = {
            {
                Text = "Give Present to Mother Bear.",
                ActionTag = "GivePresentMother BearXmas2025",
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
                        Flags = { "Mother BearXmas2025" }
                    } },

                Action = function(p9) -- Line: 73, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p9);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p9, "Mother BearXmas2025");
                    PlayerTools.Alert(p9, "🎁 Mother Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "JellyBeans",
                            Amount = 15,
                            IgnoreCap = true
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
                    Say = { "Oh! Is this for me?", "How very sweet of you! I\'ll open it right now!", "...(krumple krumple)...", "Aww! It\'s an evil little Snow Cub plushie!", "That Snow Cub is always getting up to no good, isn\'t it.", "If he were MY cub. Well, he\'d probably be just as bad.", "I\'m such a push over.", "Now go ahead and open up what I got for you!", "It\'s the [Stuffed Heart Ornament]!", "With this on the tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Strawberry Field", "And +10% Pollen from Bee Gathering!", "Merry Beesmas! I hope your hive enjoys that!" }
                }
            },
            {
                Text = "Talk to Mother Bear."
            }
        }
    });
    local v11 = {
        StartReqs = { {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "MotherBearXmas25",
            DisplayName = "Mother Bear\'s Gingerbread House",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Treat",
                    Amount = 100
                }, {
                    Type = "Collect Tokens",
                    Tag = "Strawberry",
                    Amount = 100
                }, {
                    Type = "Collect Tokens",
                    Tag = "Gumdrops",
                    Amount = 50
                }, {
                    Type = "Use Items",
                    Item = "Blueberry",
                    Amount = 50
                }, {
                    Type = "Use Items",
                    Item = "MoonCharm",
                    Amount = 5
                }, {
                    Type = "Use Items",
                    Item = "RoyalJelly",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 5,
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

            OnComplete = function(p10) -- Line: 217, Name: OnComplete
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
            end
        }
    };
    local v12 = {};
    local v13 = {};
    local v14 = {
        Text = "But with my cubs away at camp, I\'m having a hard time finishing it...",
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

    v13[1], v13[2], v13[3], v13[4], v13[5], v13[6], v13[7], v13[8], v13[9], v13[10], v13[11], v13[12] = "Beesmas is about much more than free honey and gifts.", "The true meaning of Beesmas is spending quality time with the ones you love!", "My cubs and I simply adore building a Gingerbread House together each year.", v14, "Say, would you and your bees be willing to help me complete it?", "Together, we\'ll build the sweetest Gingerbread House this mountain has ever seen!", "We\'ll need to collect a bunch of tasty Tokens. And maybe sample some along the way, hehe.", "Collect 100 [Treat] tokens...", "Collect 100 [Strawberry] tokens...", "Collect 50 [Gumdrops] tokens...", "Feed 50 [Blueberries] and 5 [Moon Charms] to your bees...", "And use one [Royal Jelly]!";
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

    function v23.Action() -- Line: 268
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateAnticipation("MotherBearXmas25");
    end;

    v22[1], v22[2], v22[3], v22[4], v22[5], v22[6], v22[7], v22[8], v22[9], v22[10], v22[11], v22[12] = "This is everything we need to finish the Gingerbread House!", v23, {
    Text = "There! How adorable is that!",

    Action = function() -- Line: 276, Name: Action
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateCompletion("MotherBearXmas25");
    end
}, "Now that it\'s complete, the Gingerbread House will generate [Gingerbread Bears] for you!", "For every 2 hours you spend in game, it will generate 1 [Gingerbread Bear].", "Or, if you\'ve redeemed the recently added Offline Voucher...", "GINGERBREADS OFFLINE! As the cubs would say.", "The [Gingerbread Bears] generate even if you forget to check the house.", "Whenever you do check it, it\'ll give all the stored [Gingerbread Bears] to you!", "[Gingerbread Bears] are beloved by bees, and even have a chance to turn them Gifted!", "In addition, you can also use them to purchase special things in Bee Bear\'s Catalog.", "They\'re only here during this time of year, so be sure to stock up!";
    v21.Say = v22;
    v11.Finish = v21;
    p8:AddOverrideEvent(v11);
end;

function v1.InitBlackBear(p30) -- Line: 328
    -- upvalues: BeesmasDecorations2020 (copy)
    p30:AddOverrideEvent({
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
                Flags = { "Black BearXmas2025" }
            } },
        Start = {
            Say = { "Oh, hello there!" }
        },
        Options = {
            {
                Text = "Give Present to Black Bear.",
                ActionTag = "GivePresentBlack BearXmas2025",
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
                        Flags = { "Black BearXmas2025" }
                    } },

                Action = function(p31) -- Line: 364, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p31);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p31, "Black BearXmas2025");
                    PlayerTools.Alert(p31, "🎁 Black Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25
                        }, {
                            Category = "Eggs",
                            Type = "RoyalJelly",
                            Amount = 3,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "BlackBalloon",
                            Amount = 1,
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
                    Say = { "What\'ve you gotten me this year?", "I\'ll bet it\'s something special.", "...(krumple krumple)...", "Wow! A honey-straw! A straw made specifically for drinking honey.", "I\'ve heard so much about these.", "Somehow they get a lot more honey up in a lot less time.", "Thank you so much! Now here\'s your present: the [Honey Jar Ornament]!", "With this on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Sunflower Field", "and +5% Honey Per Pollen!", "Enjoy! And Happy Honeydays!" }
                }
            },
            {
                Text = "Talk to Black Bear."
            }
        }
    });
    local v32 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "BlackBearXmas25",
            DisplayName = "Black Bear\'s Honey Wreath",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 5000
                }, {
                    Type = "Convert Pollen",
                    AtHive = true,
                    Amount = 5000
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "HoneyFromPetals",
                    Amount = 500,
                    Description = "Collect 500 Honey from Bloom Petals."
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 50
                }, {
                    Type = "Collect Tokens",
                    Tag = "Leaves In Dandelion Field",
                    Amount = 5,
                    DisplayAsFrom = "Leaves In the Dandelion Field"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Leaves In Blue Flower Field",
                    Amount = 5,
                    DisplayAsFrom = "Leaves In the Blue Flower Field"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 25000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5,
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
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } }
        }
    };
    local v33 = {};
    local v34 = {};
    local v35 = {
        Text = "But as you can see, it\'s pretty bland...",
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

    v34[1], v34[2], v34[3], v34[4], v34[5], v34[6], v34[7], v34[8], v34[9], v34[10], v34[11], v34[12], v34[13], v34[14] = "There\'s no better time than winter to join Bee Swarm Simulator!", "All season long, we celebrate Beesmas. A festival of bees and joy.", "And we do that by putting up decorations that help you make honey faster!", "For example, I just put up a Wreath to try to motivate everyone,", v35, "But I think we can salvage it. If you\'re willing to collect some stuff!", {
    Text = "Once it\'s done, we\'ll all be feeling really motivated I bet.",
    EndCutscene = true
}, "Here\'s what we need:", "Collect 5,000 Pollen...", "Convert 5,000 Pollen into Honey at your hive...", "Collect 500 Pollen from Bloom Petals. You\'ll get these by swinging at the tall flowers that sometimes pop up.", "Collect 50 Honey Tokens... These drop from everything!", "And collect 5 tokens from Leaves in the the Dandelion Field and the Blue Flower Field.", "When you see Leaves jumping up from specific flowers, be sure to scoop around them for a surprise.";
    v33.Say = v34;
    v32.Start = v33;
    local v42 = {};
    local v43 = {};
    local v44 = {
        Text = "...(cut cut)...(snip snip)...",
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

    function v44.Action() -- Line: 586
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BlackBearXmas25");
    end;

    v43[1], v43[2], v43[3], v43[4], v43[5], v43[6], v43[7], v43[8], v43[9], v43[10] = "You gathered the supplies, now I\'ll do the hard work.", v44, {
    Text = "Ta-dah! It\'s the Honey Wreath!",

    Action = function() -- Line: 593, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BlackBearXmas25");
    end
}, "It\'s even more motivating than I imagined.", "Now that it\'s done, you may admire it once every 30 minutes.", "When you do, its splendor will instantly convert all pollen in your bag into Honey Tokens!", {
    Text = "That\'ll certainly speed up your honeymaking.",
    EndCutscene = true
}, "Things are starting to look festive around here!", "If you talk to the other bears, I\'m sure they\'ll have other Beesmas decorations to work on.", "Merry Beesmas!";
    v42.Say = v43;
    v32.Finish = v42;
    p30:AddOverrideEvent(v32);
end;

function v1.InitBrownBear(p51) -- Line: 648
    -- upvalues: BeesmasDecorations2020 (copy)
    p51:AddOverrideEvent({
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
                Flags = { "Brown BearXmas2025" }
            } },
        Start = {
            Say = { "Brrrr, it\'s cold!" }
        },
        Options = {
            {
                Text = "Give Present to Brown Bear.",
                ActionTag = "GivePresentBrown BearXmas2025",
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
                        Flags = { "Brown BearXmas2025" }
                    } },

                Action = function(p52) -- Line: 686, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p52);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p52, "Brown BearXmas2025");
                    PlayerTools.Alert(p52, "🎁 Brown Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
                        }, {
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
                    Say = { "But not too cold for us to exchange gifts!", "So what is it, huh? What\'d you get ol\' Brown Bear?", "...(krumple krumple)...", "Whoa! It\'s a Bwhoop health-tracking wrist band!", "It lets you know when your Royal Jelly levels are too low.", "And when your quest-stressing levels are too high!", "Thanks bud, this should be good for my health.", "Now look at what I got you! The [Royal Jelly Ornament]!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Clover Field", "And +20% Pollen from \"Bomb\" abilities!", "I\'m gonna go calibrate this thing. Happy Beesmas!" }
                }
            },
            {
                Text = "Talk to Brown Bear."
            }
        }
    });
    local v53 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "BrownBearXmas25",
            DisplayName = "Brown Bear\'s Stockings",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 2500000
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 10,
                    Description = "Pop 10 Blooms in the Clover Field.",
                    Tag = { "Blooms", "DefeatedIn", "Clover Field" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 10,
                    Description = "Complete 10 Rounds in the Retro Swarm Challenge.",
                    Tag = { "ClassicEvent", "RoundsCompleted" }
                }, {
                    Type = "Collect Tokens",
                    Tag = "Brick",
                    Amount = 250
                }, {
                    Type = "Collect Items",
                    Item = "FieldDice",
                    Amount = 5
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 25
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 25
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } }
        }
    };
    local v54 = {};
    local v55 = {};
    local v56 = {
        Text = "Usually, they\'d be hanging right on those hooks!",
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

    v55[1], v55[2], v55[3], v55[4], v55[5], v55[6], v55[7], v55[8], v55[9], v55[10], v55[11], v55[12], v55[13], v55[14], v55[15], v55[16] = "Hey there bud! Merry Beesmas!", "You know, [Presents] are great and all, but there\'s something even better.", v56, "That\'s right. I\'m talking about stockings, stuffed full of goodies!", "But I\'ve ran out of stuff to stuff them with.", "Hey... Could you help me gather more stuff?", "Just as a heads up, it won\'t be easy...", {
    Text = "To do this quest, you\'ll need to participate in the Retro Swarm Challenge.",
    EndCutscene = true
}, "A minigame where you and your bees defend your hive from Zombies and Slimes!", "That means you\'ll need at least 10 bees!", "You can find the portal to the Retro Swarm Challenge beyond the 10 Bee Gate.", "Here\'s everything we\'ll need:", "Collect 2,500,000 Pollen from the Clover Field...", "Pop 10 Blooms in the Clover Field...", "Complete 10 Rounds in the Retro Swarm Challenge...", "Collect 250 [Brick] Tokens...";
    v55[17], v55[18] = "Collect 5 [Field Dice]...", "And defeat 25 Ladybugs and Rhino Beetles!";
    v54.Say = v55;
    v53.Start = v54;
    local v63 = {};
    local v64 = {};
    local v65 = {
        Text = "We\'re putting a little bit of everything in here...",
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

    function v65.Action() -- Line: 920
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BrownBearXmas25");
    end;

    v64[1], v64[2], v64[3], v64[4], v64[5], v64[6], v64[7], v64[8], v64[9] = "That\'s all we need. Lets stuff these stockings right up!", v65, {
    Text = "Alright!",

    Action = function() -- Line: 927, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BrownBearXmas25");
    end
}, "Those are some well-stuffed Stockings! Double-stuffed with Beesmas fluff!", "Now that there up there, you can use the Stockings once every hour.", "You\'ll get 3 suprises each time, and you never know what they\'ll be!", "But I can guarantee at least 1 will be a Beequip for your bees to enjoy.", "Once you obtain a [Beequip Case], that is.", {
    Text = "Thanks for the help bud! Happy Honeydays!",
    EndCutscene = true
};
    v63.Say = v64;
    v53.Finish = v63;
    p51:AddOverrideEvent(v53);
end;

function v1.InitPandaBear(p72) -- Line: 949
    -- upvalues: BeesmasDecorations2020 (copy)
    p72:AddOverrideEvent({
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
                Flags = { "Panda BearXmas2025" }
            } },
        Start = {
            Say = { "Hmm..." }
        },
        Options = {
            {
                Text = "Give Present to Panda Bear.",
                ActionTag = "GivePresentPanda BearXmas2025",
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
                        Flags = { "Panda BearXmas2025" }
                    } },

                Action = function(p73) -- Line: 988, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p73);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p73, "Panda BearXmas2025");
                    PlayerTools.Alert(p73, "🎁 Panda Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25
                        }, {
                            Category = "Eggs",
                            Type = "AntPass",
                            Amount = 10,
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
                    Say = { "Even though I\'m on guard, I\'m still open to gifts.", "...(krumple krumple)...", "WHOA! It\'s a Monster-Slay Offline Voucher!", "Onett told me he would NEVER add one of these things.", "Said we\'d probably never see any of you again!", "Guess it slipped through the cracks. Thanks.", "Now you take this: the [Boxing Glove Ornament].", "With that on the tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Bamboo Field", "And +5% Bee Attack Power!", "Stay safe out there, and Merry Beesmas." }
                }
            },
            {
                Text = "Talk to Panda Bear."
            }
        }
    });
    local v74 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Bees",
                Amount = 5
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "PandaBearXmas25",
            DisplayName = "Panda Bear\'s Snowbear",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 5
                }, {
                    Type = "Defeat Monsters",
                    Amount = 5,
                    MonsterType = "Vicious Bee",
                    MonsterTypes = { "Vicious Bee", "Gifted Vicious Bee" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 25,
                    Description = "Catch 25 Black Bloom Petals.",
                    Tag = { "Petals", "Caught", "Black" }
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 100
                }, {
                    Type = "Obtain To Give",
                    NPC = "Panda Bear",
                    Pack = {
                        Category = "Eggs",
                        Type = "Blueberry",
                        Amount = 6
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
                    Type = "AntPass",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } }
        }
    };
    local v75 = {};
    local v76 = {};
    local v77 = {
        Text = "While others are decorating and singing, I\'ve been working on this Snowbear.",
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

    v76[1], v76[2], v76[3], v76[4], v76[5], v76[6], v76[7], v76[8], v76[9], v76[10], v76[11], v76[12], v76[13], v76[14], v76[15] = "The Honeydays are a time of love and joy...", "A time where we all let our guards down...", "The perfect time for bugs and monsters to strike!", "Well, not on my watch.", v77, "Once it\'s done, we\'ll be able to fight it to sharpen our combat skills!", "But it\'s, uh, not quite there yet.", "If you help me finish it, we can start some REAL training.", {
    Text = "Here\'s what we\'ll need:",
    EndCutscene = true
}, "Defeat 5 Spiders...", "Defeat 5 Vicious Bees...", "Catch 25 [Black Bloom] Petals...", "Collect 100 [Snowflake] Tokens...", "And obtain 6 [Blueberries]... for the eyes...", "And the buttons.";
    v75.Say = v76;
    v74.Start = v75;
    local v84 = {};
    local v85 = {};
    local v86 = {
        Text = "Now let\'s bring this bad boy to life.",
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

    function v86.Action() -- Line: 1198
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("PandaBearXmas25");
    end;

    v85[1], v85[2], v85[3], v85[4], v85[5], v85[6], v85[7], v85[8], v85[9], v85[10], v85[11], v85[12], v85[13] = "Good work out there.", v86, "A few buttons here... a few sticks there... annnnd", {
    Text = "BAM! The Snowbear\'s ready for action.",

    Action = function() -- Line: 1206, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("PandaBearXmas25");
    end
}, "Now you\'ll be able to summon a Snowbear in the Spider Field once every 90 minutes.", "You\'ll have 60 seconds to defeat it before it melts, so be prepared.", "They\'re as TOUGH as they are cold. You may even need some friends to back you up.", "Each time you defeat a Snowbear you summoned, the next one you summon will be bigger.", "They\'ll just keep growing, leveling up, and getting stronger.", "That makes them the perfect punching bags for putting your bees to the test.", "Oh, and they\'re also a great source of [Snowflakes]", "The higher level your Snowbear, the more [Snowflakes] you\'ll get by defeating it.", {
    Text = "Now train. We need to be prepared for whatever that robot has in store for us.",
    EndCutscene = true
};
    v84.Say = v85;
    v74.Finish = v84;
    p72:AddOverrideEvent(v74);
end;

function v1.InitScienceBear(p93) -- Line: 1235
    -- upvalues: BeesmasDecorations2020 (copy)
    p93:AddOverrideEvent({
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
                Flags = { "Science BearXmas2025" }
            } },
        Start = {
            Say = { "Keeping busy on Beesmas, just like me, I presume." }
        },
        Options = {
            {
                Text = "Give Present to Science Bear.",
                ActionTag = "GivePresentScience BearXmas2025",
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
                        Flags = { "Science BearXmas2025" }
                    } },

                Action = function(p94) -- Line: 1278, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p94);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p94, "Science BearXmas2025");
                    PlayerTools.Alert(p94, "🎁 Science Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25
                        }, {
                            Category = "Eggs",
                            Type = "AtomicTreat",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "LoadedDice",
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
                    Say = { "Ah, busy getting me a gift I see!", "Let\'s get to the inspection.", "...(krumple krumple)...", "Fascinating! This is a Beebini Honeycincincinappannini!", "A creature designed by an artifical intelligence no bear can comprehend.", "It appears to be half bee, and half panini. A miracle of science, to be sure.", "I\'m not counting this as a bee discovery, though.", "Now it\'s your turn! I got you the [Conical Flask] ornament!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Pineapple Patch", "And +25% Convert Rate at the Hive!", "That ought to help make this Beesmas productive.", "Thanks again for all your help. Happy Honeydays!", "Now if you\'ll excuse me, I\'m going to take a DNA sample of this thing." }
                }
            },
            {
                Text = "Talk to Science Bear."
            }
        }
    });
    local v96 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Bees",
                Amount = 10
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "ScienceBearXmas25",
            DisplayName = "Science Bear\'s Beesmas Lights",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 2120120
                }, {
                    Type = "Collect Pollen",
                    Tag = "Pulsar",
                    Amount = 400000,
                    Desc = "Collect 400,000 Pollen with the Pulsar."
                }, {
                    Type = "Collect Pollen",
                    Tag = "Electro-Magnet",
                    Amount = 150000,
                    Desc = "Collect 150,000 Pollen with the Electro-Magnet."
                }, {
                    Type = "Collect Pollen",
                    Tag = "Magnet",
                    Amount = 60000,
                    Desc = "Collect 60,000 Pollen with the Magnet."
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 11,
                    Description = "Catch 11 Grey Bloom Petals.",
                    Tag = { "Petals", "Caught", "Grey" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 211,
                    Description = "Chase 211 Fireflies.",
                    Tag = { "Happenings", "ChasedFireflies" }
                }, {
                    Type = "Use Items",
                    Item = "Micro-Converter",
                    Amount = 25
                }, {
                    Type = "Collect Items",
                    Item = "Neonberry",
                    Amount = 4
                }, {
                    Type = "Earn Badges",
                    Set = "Sticker Stack",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5759599
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "LoadedDice",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },

            OnComplete = function(p95) -- Line: 1470, Name: OnComplete
                require(game.ServerStorage.PlayerAbilitiesManager).Add(p95, "Beesmas Lights");
            end
        }
    };
    local v97 = {};
    local v98 = {};
    local v99 = {
        Text = "But I just can\'t seem to debug this... Nothing will make them turn on!",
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

    v98[1], v98[2], v98[3], v98[4], v98[5], v98[6], v98[7], v98[8], v98[9], v98[10], v98[11], v98[12], v98[13], v98[14], v98[15] = "If you\'re not too busy, I really could use a hand.", "It\'s my job every year to wire up and hang the Beesmas Lights on the mountain!", v99, "However, I\'ve got a hypothesis, and with your help, I think we can figure this out.", "Let\'s experiment, and see if we can\'t light up the night sky!", {
    Text = "Here\'s what I\'ll need from you and your bees:",
    EndCutscene = true
}, "Collect 2,120,120 pollen from the Pineapple Patch...", "Collect 400,000 Pollen with the Pulsar tool...", "Collect 150,000 Pollen with the Electro-Magnet tool...", "Collect 60,000 Pollen with the regular Magnet tool (the one in the starter shop)...", "Catch 11 Grey Bloom Petals...", "Use 25 [Micro-Converters]...", "Collect 4 [Neonberries]...", "And obtain the first Sticker Stack Badge!", "To do that, you\'ll need to stack 25 different Stickers to the machine in the 15 Bee Zone.";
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

    function v108.Action() -- Line: 1521
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("ScienceBearXmas25");
    end;

    v107[1], v107[2], v107[3], v107[4], v107[5], v107[6], v107[7], v107[8], v107[9] = "Fantastic! With these, I believe I should be able to get the lights working.", v108, {
    Text = "There they go!",

    Action = function() -- Line: 1528, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("ScienceBearXmas25");
    end
}, "With the Beesmas Lights working, they can occasionally spawn 🌟 Falling Beesmas Lights 🌟 as you gather!", "You can see where they\'re going to fall marked as glowing green disks.", "If you catch them, they\'ll convert pollen in your bag to honey, and give you a short x2 pollen boost!", {
    Text = "See, decorations aren\'t just for looks - they\'re great for productivity as well.",
    EndCutscene = true
}, "Oh, and you may even need to catch Falling Beesmas Lights in certain quests. So start practicing!", "Anyways, thank you for the help. Happy Honeydays!";
    v106.Say = v107;
    v96.Finish = v106;
    p93:AddOverrideEvent(v96);
end;

function v1.InitPolarBear(p115) -- Line: 1554
    -- upvalues: BeesmasDecorations2020 (copy)
    p115:AddOverrideEvent({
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
                Flags = { "Polar BearXmas2025" }
            } },
        Start = {
            Say = { "It\'s good time of year to be a polar bear!" }
        },
        Options = {
            {
                Text = "Give Present to Polar Bear.",
                ActionTag = "GivePresentPolar BearXmas2025",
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
                        Flags = { "Polar BearXmas2025" }
                    } },

                Action = function(p116) -- Line: 1596, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p116);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p116, "Polar BearXmas2025");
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
                            Category = "Eggs",
                            Type = "BloomShaker",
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

                        if ItemPackages.CanGive(v, Stats, p116) then
                            ItemPackages.Give(v, Stats, p116);
                        end;
                    end;
                end,

                Response = {
                    Say = { "Especially for my cousin, Bee Bear.", "His entire identity is centered around Beesmas.", "At first our family thought it was weird, but we\'ve become supportive over the years.", "Beesmas brings Bee Bear joy and gives him a sense of purpose.", "Who are we to judge? We all have our quirks.", "Me, I\'m obsessed with cooking. So I hope you brought a cooking related gift!", "Come on, let me see what you brought.", "...(krumple krumple)...", "Oh wow! A $50 gift card to Bearawhon!", "Don\'t know how far that\'ll go at such an expensive grocery store...", "Might get me a half pint of [Blueberries], or a single [Super Smoothie].", "But I appreciate it! Now, go ahead and open yours.", "It\'s [Cast Iron Skillet] Ornament!", "With this on the tree, you\'ll receive these boosts:", "+25% Convert Rate", "+25% Capacity in the Pumpkin Patch", "And +10% White Field Capacity!", "Hope that helps you complete my cousins crazy quests!", "Happy Honeydays!" }
                }
            },
            {
                Text = "Talk to Polar Bear."
            }
        }
    });
    local v117 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Bees",
                Amount = 15
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "PolarBearXmas25",
            DisplayName = "Polar Bear\'s Beesmas Feast",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 10000000
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 50,
                    Description = "Catch 50 Bloom Petals in the Pumpkin Patch.",
                    Tag = { "Petals", "Caught", "In", "Pumpkin Patch" }
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ant",
                    Amount = 50
                }, {
                    Type = "Defeat Puffshrooms",
                    Amount = 10
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Amount = 1
                }, {
                    Type = "Collect Items",
                    Item = "SunflowerSeed",
                    Amount = 500
                }, {
                    Type = "Collect Items",
                    Item = "Bitterberry",
                    Amount = 50
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 25000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "WhiteBalloon",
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
                } }
        }
    };
    local v118 = {};
    local v119 = {};
    local v120 = {
        Text = "Because I forgot to get the ingredients.",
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

    v119[1], v119[2], v119[3], v119[4], v119[5], v119[6], v119[7], v119[8], v119[9], v119[10], v119[11], v119[12], v119[13], v119[14], v119[15], v119[16] = "The big day is almost here. And everyone\'s looking forward to a great big feast!", "I know I am. But none of us will be eating anything...", v120, "Do you know how crazy the supermarkets get around this time of year?", "That\'s why I need you and your bees to gather stuff from the land for us.", "The old fashioned, all organic way.", {
    Text = "While you do that, I\'ll start prepping my knives and heating up the oven.",
    EndCutscene = true
}, "Here\'s everything we\'ll need for this recipe:", "Collect 10,000,000 pollen from the Pumpkin Patch...", "Catch 50 Bloom Petals in the Pumpkin Patch...", "Defeat 50 Ants (to stop them from getting into our pantry)...", "Pop 10 Puffshrooms (for the umami notes)...", "Pop 1 Rare Puffshroom (for the EXTRA bit of umami)...", "Collect 500 [Sunflower Seeds]...", "And collect 50 [Bitterberries].", "The bitterness will cut through the fat.";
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

    function v129.Action() -- Line: 1850
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("PolarBearXmas25");
    end;

    v128[1], v128[2], v128[3], v128[4], v128[5], v128[6], v128[7], v128[8], v128[9], v128[10], v128[11], v128[12], v128[13], v128[14], v128[15], v128[16] = "Oh, there you are! The ovens been waiting.", v129, "...(sizzle)...", "Hmm, needs a little honey...", "...(dash dash)...", "...(stir)...", "No! Too much honey!", "...(splash splash)...", "...(chop)...", "You can\'t rush culinary perfection.", "...(stir)...", "...(stir stir)...", "...(chop)...(stir)...", {
    Text = "(ding!) Here we have it!",

    Action = function() -- Line: 1867, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("PolarBearXmas25");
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

function v1.InitBuckoBee(p136) -- Line: 1893
    -- upvalues: BeesmasDecorations2020 (copy)
    p136:AddOverrideEvent({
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
                Flags = { "Gifted Bucko BeeXmas2025" }
            } },
        Start = {
            Say = { "Looks chilly out there!" }
        },
        Options = {
            {
                Text = "Give Present to Gifted Bucko Bee.",
                ActionTag = "GivePresentGifted Bucko BeeXmas2025",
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
                        Flags = { "Gifted Bucko BeeXmas2025" }
                    } },

                Action = function(p137) -- Line: 1932, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p137);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p137, "Gifted Bucko BeeXmas2025");
                    PlayerTools.Alert(p137, "🎁 Gifted Bucko Bee has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 50
                        }, {
                            Category = "Eggs",
                            Type = "BlueExtract",
                            Amount = 10
                        }, {
                            Category = "Eggs",
                            Type = "ComfortingVial",
                            Amount = 1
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
                    Say = { "Well, if it isn\'t the coolest beekeeper around!", "You bringing me a [Present] makes you even cooler.", "Let\'s see what it is...", "...(krumple krumple)...", "Well I\'ll be! A whole jar of marbles!", "Man... that\'s a lot of marbles. Some pretty cool ones in there.", "I see one that kind of looks like a [Swirled Wax]. That\'s neat.", "Can\'t wait to crack this open and roll those bad boys around.", "Thanks. You\'re truly cool. Take this, why don\'t you:", "The [Snowman Ornament]!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Blue Flower Field and Pine Tree Forest", "and +10% Blue Field Capacity!", "Hope that helps your Blue Beesmas dreams come true!" }
                }
            },
            {
                Text = "Talk to Gifted Bucko Bee."
            }
        }
    });
    local v138 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "BuckoBeeTranslated" }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "BuckoXmas25",
            DisplayName = "Bucko Bee\'s Snow Machine",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Stump Field",
                    Amount = 250000000
                }, {
                    Type = "Collect Pollen",
                    Tag = "Epic Bee",
                    Amount = 100000000,
                    Desc = "Collect 100,000,000 Pollen with Epic Bees."
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 200,
                    Description = "Catch 200 Cyan Bloom Petals.",
                    Tag = { "Petals", "Caught", "Cyan" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 100,
                    Description = "Catch 100 Violet Bloom Petals.",
                    Tag = { "Petals", "Caught", "Violet" }
                }, {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 250
                }, {
                    Type = "Use Items",
                    Item = "CloudVial",
                    Amount = 100
                }, {
                    Type = "Defeat Puffshrooms",
                    Zone = "Bamboo Field",
                    Amount = 5
                }, {
                    Type = "Defeat Puffshrooms",
                    Zone = "Blue Flower Field",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2000000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlueExtract",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "ComfortingVial",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "TropicalDrink",
                    Amount = 10
                }, {
                    Category = "Beequip",
                    Type = "Beret",
                    Amount = 1,
                    OpenMenu = true
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 50
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } }
        }
    };
    local v139 = {};
    local v140 = {};
    local v141 = {
        Text = "That\'s why this year, we\'re giving nature a helping hand.",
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

    v140[1], v140[2], v140[3], v140[4], v140[5], v140[6], v140[7], v140[8] = "Winter is when Blue Bees truly excel.", "We crave the crisp, cool air. We thrive in the soothing snow.", "But sometimes winters are just a bit too mild for our liking.", v141, "With this Snow Machine, we\'ll be able to summon Snow Storms on command!", "Unfortunately, construction is still under way.", "If you and your swarm pitch in, we should have it operational in no time.", {
    Text = "Time to paint this Beesmas white and blue.",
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

    function v150.Action() -- Line: 2291
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BuckoXmas25");
    end;

    v149[1], v149[2], v149[3], v149[4], v149[5], v149[6], v149[7] = "Beautiful! The Snow Machine is just about ready to go.", v150, {
    Text = "It\'s online! Now that\'s cool.",

    Action = function() -- Line: 2297, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BuckoXmas25");
    end
}, "Using the Snow Machine, you\'ll be able to summon Snow Storms on command every 2 hours.", "Think of all those [Snowflakes]. I bet your friends will really appreciate it too.", {
    Text = "We here at the Blue HQ can\'t thank you enough.",
    EndCutscene = true
}, "Now it\'s time to enjoy our Blue Beesmas!";
    v148.Say = v149;
    v138.Finish = v148;
    p136:AddOverrideEvent(v138);
end;

function v1.InitOnett(p157) -- Line: 2369
    -- upvalues: BeesmasDecorations2020 (copy)
    p157:AddOverrideEvent({
        ForceSkipMain = true,
        Type = "Dialogue",
        StartReqs = { {
                Negate = true,
                Type = "Have Flags",
                Flags = { "Xmas2025Boost" }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Xmas2025Boost" }
            } },
        Start = {
            ActionTag = "ReceiveXmas2025Boost",

            Say = function() -- Line: 2375, Name: getOnettHoneydayDialogue
                return {
                    "Hello! It\'s me, the developer of Bee Swarm Simulator.",
                    "Here to wish you a Merry Beesmas! If you\'ve been good this year, that is. Hehehe 😈",
                    "I\'m dressed as Krampus - the scarier Santa who carries naughty kids down to the underworld.",
                    "But don\'t worry. The only place I\'ll trap anyone is in this never ending bee game!",
                    "Thank you all so much for such a remarkable year of honeymaking.",
                    "This has been an crazy, record breaking year for the platform as a whole!",
                    "Many of my friends have made huge hits, which have reached more players than we ever thought possible.",
                    "I\'m incredibly proud of them, and of you the players, for manifesting such cool, living little worlds!",
                    "We have something special going on here!",
                    "To thank you for playing during this time of year, I\'d like to give a few gifts:",
                    "A [Present] you can exchange with an NPC of your choice for a helpful Ornament,",
                    "A [Star Jelly] which can transform a bee into a random powerful \"Gifted\" Bee,",
                    "Some other smaller doodads...",
                    "And the [🎁 Honeyday Event Buff]! Which grants x2 Pollen and Convert Rate for 48 hours.",
                    "Talk to Bee Bear to get the Beesmas festivities started.",
                    "This is the perfect time of year to make progress on your hive!",
                    "Thanks again to this community for your incredible, unwavering dedication.",
                    "Happy Honeydays!"
                };
            end,

            Requirements = { {
                    Type = "Before Deadline",
                    Deadline = 0
                }, {
                    Type = "Have Flags",
                    Negate = true,
                    Flags = { "Xmas2025Boost" }
                } },

            Action = function(p158) -- Line: 2489, Name: Action
                local PlayerTools = require(game.ServerStorage.PlayerTools);
                local Stats = PlayerTools.GetStats(p158);

                if not Stats then
                    return;
                end;

                local StatTools = require(game.ReplicatedStorage.StatTools);

                if StatTools.HasFlag(Stats, "Xmas2025Boost") then
                    return;
                end;

                StatTools.SetFlag(Stats, "Xmas2025Boost");
                PlayerTools.Alert(p158, "🎁 Happy Honeydays from Bee Swarm Simulator! 🎁", "Festive");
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
                        Type = "Micro-Converter",
                        Amount = 3,
                        IgnoreCap = true
                    }, {
                        Category = "Eggs",
                        Type = "Stinger",
                        Amount = 3,
                        IgnoreCap = true
                    }, {
                        Category = "Eggs",
                        Type = "RedBalloon",
                        Amount = 1,
                        IgnoreCap = true
                    } }) do
                    v.Alert = true;
                    v.Logged = true;

                    if ItemPackages.CanGive(v, Stats, p158) then
                        ItemPackages.Give(v, Stats, p158);
                    end;
                end;

                PlayerTools.CacheReset(p158);
            end
        }
    });
    p157:AddOverrideEvent({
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
                Flags = { "OnettXmas2025" }
            } },
        Start = {
            Say = { "Is it snowing? I can\'t tell from in this... cave.." }
        },
        Options = {
            {
                Text = "Give Present to Onett.",
                ActionTag = "GivePresentOnettXmas2025",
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
                        Flags = { "OnettXmas2025" }
                    } },

                Action = function(p159) -- Line: 2602, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p159);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p159, "OnettXmas2025");
                    PlayerTools.Alert(p159, "🎁 Onett has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "BloomShaker",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "LoadedDice",
                            Amount = 1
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

                        if ItemPackages.CanGive(v, Stats, p159) then
                            ItemPackages.Give(v, Stats, p159);
                        end;
                    end;
                end,

                Response = {
                    Say = { "A [Present] for me? Wow, thanks!", "Ok, let\'s see what it is.", "...(krumple krumple)...", "Wow!! Some cough drops! Just what I needed.", "If this is because you\'ve heard my voice crack...", "Well, I can explain. It does that when I\'m tired and I\'ve been talking a lot.", "A little embarassing. But these will help!", "Ok, now look at what I made just for you... and everyone else who gives me a [Present].", "It\'s the [Candy Cane Reindeer Ornament]!", "With this on the Beesmas tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity on the Mountain Top Field", "and +20% Pollen from Tools!", "Oh, and some other things. Like the boosts you probably actually wanted.", "Merry Beesmas and Happy Happy Honeymaking!" }
                }
            },
            {
                Text = "Talk to Onett."
            }
        }
    });
    local v160 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Bees",
                Amount = 30
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "OnettXmas25",
            DisplayName = "Onett\'s Yard Art on The Lid",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = {
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1000,
                    Description = "Pop 1,000 Level 5+ Blooms.",
                    Tag = { "Blooms", "DefeatedByLvl", "5" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1000,
                    Description = "Catch 1,000 Petals in the Mountain Top Field.",
                    Tag = { "Petals", "Caught", "In", "Mountain Top Field" }
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Bumble Bee",
                    Amount = 10000000,
                    Desc = "Collect 10,000,000 Pollen with Bumble Bees."
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 43200
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Inspire BuffStacks",
                    Amount = 250,
                    Description = "Collect 250 Stacks of Inspire."
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Baby Love",
                    Amount = 250
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Tabby Love",
                    Amount = 25
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Mountain Top Field Boost BuffStacks",
                    Amount = 10,
                    Description = "Boost the Mountain Top Field 10 times."
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Giant Ant",
                    Amount = 3
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 2
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Stump Snail",
                    Amount = 1
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Onett",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Shining Star", "Black Star", "Cyan Star" }
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 500000000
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
                    Type = "StarJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SuperSmoothie",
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
                } }
        }
    };
    local v161 = {};
    local v162 = {};
    local v163 = {
        Text = "But I\'d call it - it\'s just about the magic of bees. Uh huh.",
        DelayPresses = 1
    };
    local u164 = nil;
    local u165 = nil;
    local u166 = "Onett\'s Lid Art";
    local u167 = nil;
    local u168 = nil;

    function v163.Cutscene() -- Line: 10
        -- upvalues: u166 (copy), u165 (ref), u164 (ref), u167 (copy), u168 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u165 then
            u165 = "CameraTarget";
        end;

        local v169 = game.Workspace.Toys[u166]:FindFirstChild(u165);
        local Position = v169.Position;

        if not u164 then
            u164 = "CameraPos";
        end;

        local WorldPosition = v169:FindFirstChild(u164).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u167 or 1, u168 or 9999999999999);
    end;

    v162[1], v162[2], v162[3], v162[4], v162[5], v162[6], v162[7], v162[8], v162[9], v162[10], v162[11], v162[12], v162[13], v162[14] = "I wonder, how many peoples Beesmases this is the first one of.", "Or... you know what I mean.", "A lot of people have shown up on the mountain recently, and they might not even know what Beesmas is all about!", "That\'s why I want to put some art up that\'ll really \"wow\" them.", "I\'m thinking... something that makes a statement. You could call it commentary.", v163, "Here we see a moonlit manger, which I drew. Sat upon the lid, which I\'ve struggled to open for almost 8 years now.", "Surrounding a cradle, a whole Bee Swarm crew...", "But somethings missing. And I just can\'t figure it out.", "If I don\'t come up with that final element, that final \"WOW\" factor...", "Then all these new players will probably just go right back to their deers and gardens and brainrots.", "Think, Onett, think.", "...", {
    Text = "This is going to be difficult.",
    EndCutscene = true
};
    v161.Say = v162;
    v160.Start = v161;
    local v170 = {};
    local v171 = {};
    local v172 = {
        Text = "Is the pure joy, innocence, and charm...",
        DelayPresses = 1
    };
    local u173 = "CameraPosBaby";
    local u174 = "CameraTargetBaby";
    local u175 = "Onett\'s Lid Art";
    local u176 = nil;
    local u177 = nil;

    function v172.Cutscene() -- Line: 10
        -- upvalues: u175 (copy), u174 (ref), u173 (ref), u176 (copy), u177 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u174 then
            u174 = "CameraTarget";
        end;

        local v178 = game.Workspace.Toys[u175]:FindFirstChild(u174);
        local Position = v178.Position;

        if not u173 then
            u173 = "CameraPos";
        end;

        local WorldPosition = v178:FindFirstChild(u173).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u176 or 1, u177 or 9999999999999);
    end;

    function v172.Action() -- Line: 2901
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("OnettXmas25");
    end;

    v171[1], v171[2], v171[3], v171[4], v171[5], v171[6], v171[7], v171[8], v171[9], v171[10], v171[11], v171[12], v171[13], v171[14], v171[15], v171[16] = "Hmm, yeaaahh... Ok, I think it\'s coming to me now...", "What this work of art needs...", v172, "And pure helplessness maybe...?", {
    Text = "Of a Baby Bee!!!",

    Action = function() -- Line: 2908, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("OnettXmas25");
    end
}, "What does this all mean? Who knows, not me.", "Art is for the world to interpret not the artist.", "I live in the moment and I just channel stuff and let it speak through me.", "(cough) Ok.", "And I\'m tired and I\'ve been awake a long time and it just felt \"right\", you know?", "Just a little baby in a manger, like us all, just trying to get by. I don\'t know.", "All I know is, the Yard Art is done, and you are free to gander at it once every 8 hours.", "When you do, it\'ll summon 3 temporary bees to join your swarm for 30 minutes.", "It\'ll also give you a variety of random gifts. Hopefully to make up for all the time you spent on this quest.", "And best of all, it\'ll summon a 🌟 Guiding Star 🌟 in a random field for you and your friends to use!", "Guiding Stars boost pollen, convert rate, and capacity for all players in the field.";
    v171[17], v171[18], v171[19], v171[20], v171[21] = "They usually go to fields you\'ve collected the least in, so they\'re a great way to catch up on your badges.", {
    Text = "Anyways, I hope you\'re enjoying the Honeydays!",
    EndCutscene = true
}, "And if you\'re new here, I hope you haven\'t found the quests too hard!", "Thanks to new and old players alike, for coming to celebrate winter right here.", "Happy Honeymaking!";
    v170.Say = v171;
    v160.Finish = v170;
    p157:AddOverrideEvent(v160);
end;

function v1.InitRileyBee(p179) -- Line: 2945
    -- upvalues: BeesmasDecorations2020 (copy)
    p179:AddOverrideEvent({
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
                Flags = { "Gifted Riley BeeXmas2025" }
            } },
        Start = {
            Say = { "I should have built a roof like Bucko Bee..." }
        },
        Options = {
            {
                Text = "Give Present to Gifted Riley Bee.",
                ActionTag = "GivePresentGifted Riley BeeXmas2025",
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
                        Flags = { "Gifted Riley BeeXmas2025" }
                    } },

                Action = function(p180) -- Line: 2986, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p180);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p180, "Gifted Riley BeeXmas2025");
                    PlayerTools.Alert(p180, "🎁 Gifted Riley Bee has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "RedExtract",
                            Amount = 10
                        }, {
                            Category = "Eggs",
                            Type = "InvigoratingVial",
                            Amount = 1,
                            IgnoreCap = true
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

                        if ItemPackages.CanGive(v, Stats, p180) then
                            ItemPackages.Give(v, Stats, p180);
                        end;
                    end;
                end,

                Response = {
                    Say = { "WHAT! A GIFT? No way! Youuuuuuuu", "Well hand it over! Come on!", "...(krumple krumple)...", "WHAT IS THIS?????", "I DIDN\'T EVEN KNOW THEY EXISTED!!", "A 20% Red Pollen Hive Bonus Poinsettia!!!", "This is going to skyrocket the Red HQ into astronomical levels of wealth!", "Thank you thank you thank you!", "Now, mine\'s not quite that fancy, but here it is:", "It\'s the [Electric Candle Ornament]!", "With that on the Beesmas Tree, you\'ll receive these boosts:", "+25% Convert Rate", "+25% Capacity in the Rose Field and Mushroom Field", "and +10% Pollen from Flames!", "Now to go look up what I could get for this thing", "I mean... to equip it and use it to it\'s fullest potential." }
                }
            },
            {
                Text = "Talk to Gifted Riley Bee."
            }
        }
    });
    local v181 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "RileyBeeTranslated" }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "RileyXmas25",
            DisplayName = "Riley Bee\'s Honeyday Candles",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Rose Field",
                    Amount = 500000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Red Brick Field",
                    Amount = 50000000,
                    Challenge = true
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1000,
                    Description = "Catch 1,000 Red Bloom Petals.",
                    Tag = { "Petals", "Caught", "Red" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 100,
                    Description = "Catch 100 Scarlet Bloom Petals.",
                    Tag = { "Petals", "Caught", "Scarlet" }
                }, {
                    Type = "Use Items",
                    Item = "SoftWax",
                    Amount = 25
                }, {
                    Type = "Use Items",
                    Item = "HardWax",
                    Amount = 25
                }, {
                    Type = "Spawn Flames",
                    Amount = 5000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Fire Ant",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2000000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "RedExtract",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "RedBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 5
                }, {
                    Category = "Beequip",
                    Type = "Electric Candle",
                    Amount = 1,
                    Quality = { 0.5, 1 }
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } }
        }
    };
    local v182 = {};
    local v183 = {};
    local v184 = {
        Text = "They\'ll provide enough heat to get Red HQ operational again.",
        DelayPresses = 1
    };
    local u185 = nil;
    local u186 = nil;
    local u187 = "Honeyday Candles";
    local u188 = nil;
    local u189 = nil;

    function v184.Cutscene() -- Line: 10
        -- upvalues: u187 (copy), u186 (ref), u185 (ref), u188 (copy), u189 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u186 then
            u186 = "CameraTarget";
        end;

        local v190 = game.Workspace.Toys[u187]:FindFirstChild(u186);
        local Position = v190.Position;

        if not u185 then
            u185 = "CameraPos";
        end;

        local WorldPosition = v190:FindFirstChild(u185).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u188 or 1, u189 or 9999999999999);
    end;

    v183[1], v183[2], v183[3], v183[4], v183[5], v183[6], v183[7], v183[8], v183[9] = "This is the worst Beesmas ever!", "It\'s so cold the Fire Bees can\'t even ignite the flowers.", "Demon Bee is threatening to return to the underworld.", "And Spicy Bee\'s engine is freezing up!", "The Blue Bees are trying to make it even WORSE with their Snow Machine!", "But there\'s still hope... if we can ignite the Honeyday Candles.", v184, "But we\'ll need your help!", {
    Text = "Hurry up, before we all freeze to death!",
    EndCutscene = true
};
    v182.Say = v183;
    v181.Start = v182;
    local v191 = {};
    local v192 = {};
    local v193 = {
        Text = "Everyone look! The beekeeper\'s lighting the candles!",
        DelayPresses = 1
    };
    local u194 = nil;
    local u195 = nil;
    local u196 = "Honeyday Candles";
    local u197 = nil;
    local u198 = nil;

    function v193.Cutscene() -- Line: 10
        -- upvalues: u196 (copy), u195 (ref), u194 (ref), u197 (copy), u198 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u195 then
            u195 = "CameraTarget";
        end;

        local v199 = game.Workspace.Toys[u196]:FindFirstChild(u195);
        local Position = v199.Position;

        if not u194 then
            u194 = "CameraPos";
        end;

        local WorldPosition = v199:FindFirstChild(u194).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u197 or 1, u198 or 9999999999999);
    end;

    function v193.Action() -- Line: 3383
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("RileyXmas25");
    end;

    v192[1], v192[2], v192[3], v192[4], v192[5], v192[6], v192[7], v192[8] = "Hurry hurry hurry, light them up!", v193, {
    Text = "Yaaaaaaaaaaay! We\'re saved!",

    Action = function() -- Line: 3389, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("RileyXmas25");
    end
}, "With the Honeyday Candles lit, the Red Bees are back in action!", "Now every 4 hours, you can use it to recruit 3 temporary Red Bees for 30 minutes...", "And it\'ll also give you some Wax! Usually [Soft Wax], but sometimes rarer ones!", {
    Text = "It\'s pretty rad! Well, thanks for bringing warmth back to Beesmas.",
    EndCutscene = true
}, "Tell Bucko Bee the Snow Machine is powerless now! Happy Honeydays!";
    v191.Say = v192;
    v181.Finish = v191;
    p179:AddOverrideEvent(v181);
end;

function v1.InitDapperBear(p200) -- Line: 3471
    -- upvalues: BeesmasDecorations2020 (copy)
    p200:AddOverrideEvent({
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
                Flags = { "Dapper BearXmas2025" }
            } },
        Start = {
            Say = { "You\'re free to warm yourself up in my shop." }
        },
        Options = {
            {
                Text = "Give Present to Dapper Bear.",
                ActionTag = "GivePresentDapper BearXmas2025",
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
                        Flags = { "Dapper BearXmas2025" }
                    } },

                Action = function(p201) -- Line: 3508, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p201);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p201, "Dapper BearXmas2025");
                    PlayerTools.Alert(p201, "🎁 Dapper Bear has given you some gifts! 🎁", "Festive");
                    local _ = require(game.ReplicatedStorage.NectarTypes).GetRandomType().Name;
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "TicketPlanter",
                            Amount = 1,
                            IgnoreCap = true
                        }, {
                            Category = "Beequip",
                            Type = "Beret",
                            Amount = 1,
                            Quality = { 0.25, 1 }
                        }, {
                            Category = "Eggs",
                            Type = "TicketPlanter",
                            Amount = 1,
                            IgnoreCap = true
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

                        if ItemPackages.CanGive(v, Stats, p201) then
                            ItemPackages.Give(v, Stats, p201);
                        end;
                    end;
                end,

                Response = {
                    Say = { "A [Present] for me? What, do you like me or something?", "Well I hope so, cause I think quite highly of you.", "Let\'s see what you think I\'d like.", "...(krumple krumple)...", "Ah! A Sticker Book with all 400 slots unlocked!", "That must have cost a ton of [Tickets].", "And for what? A little convenience?", "Heh, well, a little convenience goes a long way with me.", "Thank you. Now for you:", "It\'s the [Potpourri Ornament].", "It\'s filled with flowers and leaves I grew in my Planters.", "The fragrance is pretty strong... but hey, smells like Beesmas.", "With this on the tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Dandelion Field", "And +5% Nectar.", "I hope you\'ll get some use out of that. Because I\'ve already got enough stickers to get use out of mine!" }
                }
            },
            {
                Text = "Talk to Dapper Bear."
            }
        }
    });
    local v202 = {};
    local v203 = {};
    local v204 = { "Spatulate Leaf", "Lanceolate Leaf", "Lyrate Leaf", "Reniform Leaf", "Rhomboid Leaf", "Elliptic Leaf", "Cordate Leaf", "Oblique Leaf", "Cunate Leaf", "Hastate Leaf" };

    for i, v in pairs({
        { "Simple Sun", 3 },
        { "Green SELL", 3 },
        { "Yellow Hi", 3 },
        { "Rubber Duck", 3 },
        { "Yellow Right Arrow", 3 },
        { "Yellow Left Arrow", 3 },
        { "Baseball Swing", 3 },
        { "Wishbone", 2 },
        { "Standing Caterpillar", 2 },
        { "Coiled Snake", 2 },
        { "Happy Fish", 2 },
        { "Launching Rocket", 2 },
        { "Small Tickseed", 2 },
        { "Small White Daisy", 2 },
        { "Small Tickseed", 2 },
        { "Sprout", 2 },
        { "Waxing Crescent Moon", 2 },
        { "Small Pink Tulip", 2 },
        { "Small Dandelion", 2 },
        { "Green Circle", 2 },
        { "Blowing Leaf", 2 },
        { "Red Palm Hand", 2 },
        { "Giraffe", 2 },
        { "Silly Tongue", 2 },
        { "Simple Mountain", 2 },
        { "Simple Skyscraper", 2 },
        { "Spore Covered Puffshroom", 2 },
        { "Window", 2 },
        { "Small Blue Chick", 1 },
        { "Colorful Buttons", 1 },
        { "AFK", 1 },
        { "Doodle S", 1 },
        { "Fork And Knife", 1 },
        { "Eighth Note", 1 },
        { "Atom Symbol", 1 },
        { "Tiny House", 1 },
        { "Blue Square", 1 },
        { "Grey Diamond Logo", 1 },
        { "Scooper", 1 },
        { "Rake", 1 },
        { "Clippers", 1 },
        { "Magnet", 1 },
        { "Vacuum", 1 },
        { "Super-Scooper", 1 },
        { "Pulsar", 1 },
        { "Electro-Magnet", 1 },
        { "Small Flame", 1 },
        { "Scissors", 1 },
        { "Honey Dipper", 1 },
        { "Simple Cloud", 1 }
    }) do
        v202[i] = v[1];
        v203[i] = v[2];
    end;

    local v205 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "MetDapper" }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "DapperBearXmas25",
            DisplayName = "Dapper Bear\'s Samovar",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 25000000
                },
                {
                    Type = "Collect Nectar",
                    Amount = 86400
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Dapper Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 3,
                        Type = v204
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Dapper Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = v202,
                        Amount = v203
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Dapper Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Yellow Coffee Mug",
                        Amount = 1
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RefreshingVial",
                    Amount = 1,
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
                } }
        }
    };
    local v206 = {};
    local v207 = {};
    local v208 = {
        Text = "One sip from my Samovar, and you\'ll be feeling toasty.",
        DelayPresses = 1
    };
    local u209 = "CamDialoguePos";
    local u210 = nil;
    local u211 = "Samovar";
    local u212 = nil;
    local u213 = nil;

    function v208.Cutscene() -- Line: 10
        -- upvalues: u211 (copy), u210 (ref), u209 (ref), u212 (copy), u213 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u210 then
            u210 = "CameraTarget";
        end;

        local v214 = game.Workspace.Toys[u211]:FindFirstChild(u210);
        local Position = v214.Position;

        if not u209 then
            u209 = "CameraPos";
        end;

        local WorldPosition = v214:FindFirstChild(u209).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u212 or 1, u213 or 9999999999999);
    end;

    v207[1], v207[2], v207[3], v207[4], v207[5], v207[6], v207[7], v207[8], v207[9], v207[10], v207[11], v207[12], v207[13] = "The Honeydays are a time where even the most subdued people get decorative.", "I appreciate when people try to spruce things up.", "And given how drab and cold winters can be otherwise...", "We need that extra bit of spice to warm us up, right?", "Well. I\'ve got something that\'ll melt away your winter woes.", v208, "A Samovar is a traditional device originating from Russia, usually used for tea.", "I lugged this back on a trip from Tula. And I use it to warm Nectar, and reconstitute [Honeysuckles].", "But it\'s become a bit tarnished and dull. Want to help me polish it up?", {
    Text = "If you do, I\'ll let you use it too, free of charge.",
    EndCutscene = true
}, "Well, apart from a few stickers Stickers, that is.", "You might want to hit the Hive Hub and barter for the Stickers in this quest.", "I\'m asking everyone for different things. Maybe you have something they want.";
    v206.Say = v207;
    v205.Start = v206;
    local v215 = {};
    local v216 = {};
    local v217 = {
        Text = "That everything I\'ll need to polish this up.",
        DelayPresses = 1
    };
    local u218 = "CamDialoguePos";
    local u219 = nil;
    local u220 = "Samovar";
    local u221 = nil;
    local u222 = nil;

    function v217.Cutscene() -- Line: 10
        -- upvalues: u220 (copy), u219 (ref), u218 (ref), u221 (copy), u222 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u219 then
            u219 = "CameraTarget";
        end;

        local v223 = game.Workspace.Toys[u220]:FindFirstChild(u219);
        local Position = v223.Position;

        if not u218 then
            u218 = "CameraPos";
        end;

        local WorldPosition = v223:FindFirstChild(u218).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u221 or 1, u222 or 9999999999999);
    end;

    function v217.Action() -- Line: 3877
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("DapperBearXmas25", "CamDialoguePos");
    end;

    v216[1], v216[2], v216[3], v216[4], v216[5], v216[6], v216[7], v216[8], v216[9], v216[10], v216[11], v216[12] = "Looks like you\'ve finished your scavenger hunt.", v217, "...(scrub scrub)...", {
    Text = "Mmhmm. See, like a Diamond Bee in the rough.",

    Action = function() -- Line: 3884, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("DapperBearXmas25", "CamDialoguePos");
    end
}, "Having this Samovar around will certainly make Beesmas more beautiful.", "You are free to use it once every 6 hours for some Nectar and Honeysuckles.", "The Nectar you get will always be a random type, and starts at 1 hour.", "Each time you use it over the Winter event, the amount of Nectar goes up by 5 minutes (up to 4 hours).", "As the Samovar\'s brew gets stronger, you\'ll also get more Honeysuckles.", {
    Text = "Use it enough and you might be surprised how much joy it can bring you.",
    EndCutscene = true
}, "Just don\'t drink it too fast - pace yourself. Samovar is something you\'re supposed to savor, I\'ve heard.", "Happy Honeydays! Check in with you later.";
    v215.Say = v216;
    v205.Finish = v215;
    p200:AddOverrideEvent(v205);
end;

function v1.InitStickBug(p224) -- Line: 3984
    -- upvalues: BeesmasDecorations2020 (copy)
    p224:AddOverrideEvent({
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
                Flags = { "Stick BugXmas2025" }
            } },
        Start = {
            Say = { "You beekeepers are funny with your seasonal traditions." }
        },
        Options = {
            {
                Text = "Give Present to Stick Bug.",
                ActionTag = "GivePresentStick BugXmas2025",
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
                        Flags = { "Stick BugXmas2025" }
                    } },

                Action = function(p225) -- Line: 4023, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p225);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p225, "Stick BugXmas2025");
                    PlayerTools.Alert(p225, "🎁 Stick Bug has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "BlackBalloon",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "TropicalDrink",
                            Amount = 5
                        }, {
                            Category = "Ornament",
                            Type = "Partridge In A Stick Bug"
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p225) then
                            ItemPackages.Give(v, Stats, p225);
                        end;
                    end;

                    local StickBugChallenge = require(game.ServerStorage.StickBugChallenge);

                    if StickBugChallenge.IsRunning() then
                        return;
                    end;

                    local v226 = require(game.ServerStorage.PlayerTools).CheckStatReqs(p225, { {
                            Type = "Completed Quests",
                            Quests = { "StickBugXmas25" }
                        } }) and {
                        Festive = true
                    } or nil;
                    StickBugChallenge.Run(p225, v226);
                end,

                Response = {
                    Say = { "They keep me entertained for sure.", "Now, let\'s see what you\'ve lugged up onto this mushroom.", "...(krumple krumple)...", "Oh wow, a xylophone!", "Those signature playful percussive notes hit you right in the funny bone.", "I\'ll make some really funky music with this. Thank you flesh-bug!", "Now take this: it\'s a [Partridge In A Stick Bug Ornament].", "With that on the tree, you\'ll receive the following buffs:", "+25% Convert Rate...", "+25% Capacity on the Cactus Field and Pepper Patch...", "And +5% Gifted Bee Pollen.", "Hope you find it useful. But first, let\'s dance." }
                }
            },
            {
                Text = "Talk to Stick Bug."
            }
        }
    });
    local v228 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "StickBugTranslated" }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "StickBugXmas25",
            DisplayName = "Stick Bug\'s Nymph Hats",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 9000000000
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1000,
                    Description = "Catch 1,000 Petals in the Sunflower Field.",
                    Tag = { "Petals", "Caught", "In", "Sunflower Field" }
                },
                {
                    Type = "Collect Pollen",
                    Amount = 4000000000,
                    Tag = "Rare Bee",
                    Description = "Collect 4,000,000,000 Pollen with Rare Bees."
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Stick Bug",
                    Amount = 6000,
                    DisplayAsFrom = "Stick Bug"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Defense Totem",
                    Amount = 5000,
                    DisplayAsFrom = "Stick Bug Defense Totems"
                },
                {
                    Type = "Discard Beequips",
                    Amount = 20
                },
                {
                    Type = "Use Items",
                    Item = "RedExtract",
                    Amount = 20
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Mechsquito",
                    Amount = 100
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 10
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Aphid",
                    Amount = 4,
                    MonsterTypes = { "Aphid", "Rage Aphid", "Armored Aphid", "Diamond Aphid" }
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Coconut Crab",
                    Amount = 4
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Stick Bug",
                    Pack = {
                        Category = "Sticker",
                        Type = "Walking Stick Nymph",
                        Amount = 1
                    }
                }
            },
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
                    Type = "Turpentine",
                    Amount = 1
                }, {
                    Category = "Beequip",
                    Type = "Pinecone",
                    Amount = 1,
                    Quality = { 0.5, 1 }
                }, {
                    Category = "Eggs",
                    Type = "BlackBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },

            OnComplete = function(u227) -- Line: 4331, Name: OnComplete
                task.spawn(function() -- Line: 4332
                    -- upvalues: u227 (copy)
                    task.wait(2);

                    if not require(game.ServerStorage.PlayerTools).IsActive(u227) then
                        return;
                    end;

                    local StickBugChallenge = require(game.ServerStorage.StickBugChallenge);

                    if StickBugChallenge.IsRunning() then
                        return;
                    end;

                    StickBugChallenge.Run(u227, {
                        Festive = true
                    });
                end);
            end
        }
    };
    local v229 = {};
    local v230 = {};
    local v231 = {
        Text = "The Stick Nymphs, though. They\'re jealous...",
        DelayPresses = 1
    };
    local u232 = nil;
    local u233 = nil;
    local u234 = "Festive Nymphs";
    local u235 = nil;
    local u236 = nil;

    function v231.Cutscene() -- Line: 10
        -- upvalues: u234 (copy), u233 (ref), u232 (ref), u235 (copy), u236 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u233 then
            u233 = "CameraTarget";
        end;

        local v237 = game.Workspace.Toys[u234]:FindFirstChild(u233);
        local Position = v237.Position;

        if not u232 then
            u232 = "CameraPos";
        end;

        local WorldPosition = v237:FindFirstChild(u232).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u235 or 1, u236 or 9999999999999);
    end;

    v230[1], v230[2], v230[3], v230[4], v230[5], v230[6], v230[7] = "Hey there flesh-bug.", "Seems like your bees are really enjoying themselves this Beesmas.", v231, "They\'ve got no Beequips. No Stickers. No nothing.", "The least we could do is give them some hats.", {
    Text = "Yeah. Hats make people happy. Heh heh.",
    EndCutscene = true
}, "Let\'s get some hats for these guys so they\'ll get back to dancing.";
    v229.Say = v230;
    v228.Start = v229;
    local v238 = {};
    local v239 = {};
    local v240 = {
        Text = "Here you go little twigs - looking good.",
        DelayPresses = 1
    };
    local u241 = nil;
    local u242 = nil;
    local u243 = "Festive Nymphs";
    local u244 = nil;
    local u245 = nil;

    function v240.Cutscene() -- Line: 10
        -- upvalues: u243 (copy), u242 (ref), u241 (ref), u244 (copy), u245 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u242 then
            u242 = "CameraTarget";
        end;

        local v246 = game.Workspace.Toys[u243]:FindFirstChild(u242);
        local Position = v246.Position;

        if not u241 then
            u241 = "CameraPos";
        end;

        local WorldPosition = v246:FindFirstChild(u241).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u244 or 1, u245 or 9999999999999);
    end;

    function v240.Action() -- Line: 4416
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("StickBugXmas25");
    end;

    v239[1], v239[2], v239[3], v239[4], v239[5], v239[6], v239[7], v239[8] = "That kind of hurt. I\'m not complaining. We go the hats.", "Now let\'s take all that stuff you gathered and turn them into hats somehow.", v240, "Now that the Stick Nymphs have hats, Festive Nymphs may spawn during challenges you start with me.", "Festive Nymphs give improved loot, and grant a stack of \"Festive Nymph Blessing\" when you defeat them.", "That blessing gives bonus Capacity, Instant Bee Gather Conversion, Honey Per Pollen, and Bee Attack.", "It stacks up to 250 times and lasts 8 hours. Should be a nice boost to your hive.", {
    Text = "Seems like the Nymphs are ready to dance.",
    EndCutscene = true
};
    v238.Say = v239;
    v228.Finish = v238;
    p224:AddOverrideEvent(v228);
end;

function v1.InitRoboBearOptions(p247, p248) -- Line: 4498
    p247:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Claimed Hive"
            }, {
                Type = "During Robo Bear Challenge",
                Negate = true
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
            }, {
                Type = "Have Flags",
                Negate = true,
                Flags = { "Robo BearXmas2025" }
            }, {
                Type = "Completed Quests",
                Quests = { "Robo1" }
            } },
        Start = {
            Say = { "(click click click click click)" }
        },
        Options = {
            {
                Text = "Give Present to Robo Bear.",
                ActionTag = "GivePresentRobo BearXmas2025",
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
                        Flags = { "Robo BearXmas2025" }
                    } },

                Action = function(p249) -- Line: 4544, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p249);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p249, "Robo BearXmas2025");
                    PlayerTools.Alert(p249, "🎁 Robo Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25
                        }, {
                            Category = "Eggs",
                            Type = "RoboPass",
                            Amount = 5,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "Oil",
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

                        if ItemPackages.CanGive(v, Stats, p249) then
                            ItemPackages.Give(v, Stats, p249);
                        end;
                    end;
                end,

                Response = {
                    Say = { "CHARITABLE GIFT DETECTED", "I am shocked and I am thankful and I will open this package now.", ">> Commencing Unwrapping Sequence", "...(krumple krumple)...", "I\'ve been gifted 32GB OF DDR5 RAM!", "With this, I\'ll be able to generate challenge rounds approximately 0.389% faster!", "I will gladly accept this and offer you this in return: the [Digital Pet Ornament]!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+10% Capacity", "+25% Capacity in the Spider Field", "+10% Pollen from Event Bees", "And +5% Pollen from Duped Abilities!", ">> GIFT EXCHANGE SEQUENCE COMPLETE: OUTCOME SUCCESS" }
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

                Action = function(p250) -- Line: 4662, Name: Action
                    if not require(game.ServerStorage.PlayerTools).GetStats(p250) then
                        return;
                    end;

                    local PlayerTools = require(game.ServerStorage.PlayerTools);

                    if PlayerTools.CheckStatReqs(p250, { {
                            Type = "During Robo Bear Challenge"
                        } }) then
                        return;
                    end;

                    require(game.ReplicatedStorage.ItemPackages);
                    local v251 = {
                        Category = "Eggs",
                        Type = "RoboPass",
                        Amount = 1
                    };

                    if not PlayerTools.HasItem(p250, v251) then
                        return;
                    end;

                    PlayerTools.TakeItem(p250, v251);
                    require(game.ServerStorage.RoboBearChallenge).RunForPlayer(p250);
                end,

                Response = {
                    Say = { "> INITIATING Challenge-Type: ROBO BEAR", "> 3.. 2.. 1.. *BEEEEEEEEEEP*" }
                }
            },
            {
                Text = "Explain the rules.",
                Response = {
                    Say = p248
                }
            }
        }
    });
end;

function v1.InitRoboBearQuest(p252, p253) -- Line: 4726
    -- upvalues: BeesmasDecorations2020 (copy)
    local v254 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "During Robo Bear Challenge Round",
                Negate = true
            }, {
                Type = "Before Deadline",
                Deadline = 0
            }, {
                Type = "Quest Is In Progress",
                Quest = "RoboBearXmas25",
                Negate = true
            }, {
                Type = "Completed Quests",
                Quests = { "Robo1" }
            } },
        Quest = {
            Name = "RoboBearXmas25",
            DisplayName = "Robo Bear\'s Party Cake",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = {
                {
                    Type = "Collect Goo",
                    Amount = 134217728
                },
                {
                    Type = "Collect Items",
                    Item = "Cog",
                    Amount = 512
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCRound5+Completions",
                    Amount = 64,
                    Description = "Complete 64 Rounds 5 or higher in Robo Bear\'s Challenge."
                },
                {
                    Type = "Pick Bees In RBC",
                    Rarity = "Common",
                    Amount = 8
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Golden Cogmower",
                    Amount = 8
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Collect Mountain Top Field Pollen",
                    Amount = 2
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Collect Strawberry Field Pollen",
                    Amount = 2
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Collect Spider Field Pollen",
                    Amount = 2
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Collect Bamboo Field Pollen",
                    Amount = 2
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCWhite NoisePurchased",
                    Amount = 1,
                    Description = "Purchase the White Noise Upgrade in Robo Bear\'s Challenge."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCFissionPurchased",
                    Amount = 1,
                    Description = "Purchase the Fission Upgrade in Robo Bear\'s Challenge."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCbeeBayPurchased",
                    Amount = 1,
                    Description = "Purchase the beeBay Upgrade in Robo Bear\'s Challenge."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCRGBPurchased",
                    Amount = 1,
                    Description = "Purchase the RGB Upgrade in Robo Bear\'s Challenge."
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2147483648
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 128
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 64
                }, {
                    Category = "Eggs",
                    Type = "Whirligig",
                    Amount = 32,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 16
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 16,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 8
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 4
                }, {
                    Category = "Eggs",
                    Type = "BloomShaker",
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
                } }
        }
    };
    local v255 = {};
    local v256 = {};
    local v257 = {
        Text = "For that reason, I have begun assembling the foundations for a Robo Party Cake.",
        DelayPresses = 1
    };
    local u258 = nil;
    local u259 = nil;
    local u260 = "Robo Party Cake";
    local u261 = nil;
    local u262 = nil;

    function v257.Cutscene() -- Line: 10
        -- upvalues: u260 (copy), u259 (ref), u258 (ref), u261 (copy), u262 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u259 then
            u259 = "CameraTarget";
        end;

        local v263 = game.Workspace.Toys[u260]:FindFirstChild(u259);
        local Position = v263.Position;

        if not u258 then
            u258 = "CameraPos";
        end;

        local WorldPosition = v263:FindFirstChild(u258).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u261 or 1, u262 or 9999999999999);
    end;

    v256[1], v256[2], v256[3], v256[4], v256[5], v256[6], v256[7], v256[8], v256[9], v256[10], v256[11], v256[12], v256[13] = "*BEEP* *BOOP* *BEEP BEEP*", ">> Commencing Anniversary Celebratory Sequence", "Dear User, I am pleased to inform you that this game, Bee Swarm Simulator,", "Is nearly 8 years old!", v257, "As you may be able to deduce, the cake has not finished loading.", "I require your assistance to assemble the remainder.", "If you complete the cake, you\'ll be able to host Robo Parties", "And surprise the entire server with a celebratory robot invasion!", {
    Text = "One moment please.",
    EndCutscene = true
}, ">> UPLOADING QUEST TO USER\'S QUEST MENU", ">> UPLOAD COMPLETE", "Good Luck!";
    v255.Say = v256;
    v254.Start = v255;
    local v264 = {};
    local v265 = {};
    local v266 = {
        Text = ">> UPLOADING CAKE PARTS TO SCAFFOLDING",
        DelayPresses = 1
    };
    local u267 = nil;
    local u268 = nil;
    local u269 = "Robo Party Cake";
    local u270 = nil;
    local u271 = nil;

    function v266.Cutscene() -- Line: 10
        -- upvalues: u269 (copy), u268 (ref), u267 (ref), u270 (copy), u271 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u268 then
            u268 = "CameraTarget";
        end;

        local v272 = game.Workspace.Toys[u269]:FindFirstChild(u268);
        local Position = v272.Position;

        if not u267 then
            u267 = "CameraPos";
        end;

        local WorldPosition = v272:FindFirstChild(u267).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u270 or 1, u271 or 9999999999999);
    end;

    function v266.Action() -- Line: 4990
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("RoboBearXmas25");
    end;

    v265[1], v265[2], v265[3], v265[4], v265[5], v265[6], v265[7], v265[8], v265[9], v265[10], v265[11], v265[12], v265[13], v265[14], v265[15], v265[16] = "*BEEP* *BOOP* *BEEP BEEP*", "QUEST COMPLETION DETECTED", "Good work User!", "We\'re now able to assemble the remaining elements of the Robo Party Cake", v266, "...", {
    Text = ">> CAKE ASSEMBLED! READY TO PARTY",

    Action = function() -- Line: 4997, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("RoboBearXmas25");
    end
}, "Now that this delicious cake is complete, you can initiate a Robo Party once every 3 hours.", "When you do, an assortment of Party Robots will spawn all over the map.", "You and the rest of the players in the server will have 3 minutes to defeat them.", "Defeating Party Robots can grant items and [Robo Party Blessing].", "Defeating all the robots grants bonus rewards and blessing, and ranks up your cake!", "But failing to defeat all the robots in 3 mins ranks your cake down : (", "The higher the rank, the stronger the robots, and the better your rewards.", {
    Text = "Work together with other players to complete your Robo Parties.",
    EndCutscene = true
}, "Teamwork is optimal for maximizing jubilation, and benefits everyone.";
    v265[17] = "Happy Anniversary! And Good Luck!";
    v264.Say = v265;
    v254.Finish = v264;
    p252:AddOverrideEvent(v254);
end;

function v1.InitSpiritBear(p273) -- Line: 5022
    -- upvalues: BeesmasDecorations2020 (copy)
    p273:AddOverrideEvent({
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
                Flags = { "Spirit BearXmas2025" }
            } },
        Start = {
            Say = { "Mmmm...mhmm...(she\'s murmuring to herself with her eyes close)..." }
        },
        Options = {
            {
                Text = "Give Present to Spirit Bear.",
                ActionTag = "GivePresentSpirit BearXmas2025",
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
                        Flags = { "Spirit BearXmas2025" }
                    } },

                Action = function(p274) -- Line: 5063, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p274);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p274, "Spirit BearXmas2025");
                    PlayerTools.Alert(p274, "🎁 Spirit Bear has given you some gifts! 🎁", "Festive");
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
                            Category = "Eggs",
                            Type = "WhiteBalloon",
                            Amount = 1,
                            IgnoreCap = true
                        }, {
                            Category = "Ornament",
                            Type = "Memory Match"
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p274) then
                            ItemPackages.Give(v, Stats, p274);
                        end;
                    end;

                    require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
                    require(game.ServerStorage.GameEffectsServer).Run({
                        Type = "WindySwarm",
                        Field = "Dandelion Field",
                        Count = 1,
                        Level = 8
                    });
                    task.spawn(function() -- Line: 5106
                        task.wait(2);
                        local WindShrine = require(game.ServerStorage.WindShrine);
                        WindShrine.PlaySound(1);
                        WindShrine.BlowChimes();
                    end);
                end,

                Response = {
                    Say = {}
                }
            },
            {
                Text = "Talk to Spirit Bear."
            }
        }
    });
    local v276 = {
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
            Name = "SpiritBearXmas25",
            DisplayName = "Spirit Bear\'s Galentine\'s Shrine",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 4000000000
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1100,
                    Description = "Catch 1,100 White Bloom Petals.",
                    Tag = { "Petals", "Caught", "White" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 440,
                    Description = "Catch 440 Pink Bloom Petals.",
                    Tag = { "Petals", "Caught", "Pink" }
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Windy Bee",
                    Amount = 1100,
                    DisplayAsFrom = "Wild Windy Bee"
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 43200
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Festive Gift",
                    Amount = 400,
                    DisplayAsFrom = "Festive Gifts"
                },
                {
                    Type = "Share Jelly Beans",
                    Amount = 400
                },
                {
                    Type = "Match Pairs",
                    Amount = 80
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 20,
                    Description = "Find 20 Hidden Stickers on Surfaces around the map.",
                    Tag = { "Stickers", "HiddenFound", "All" }
                },
                {
                    Type = "Donate To Wind Shrine",
                    Item = "RedExtract",
                    Amount = 10
                },
                {
                    Type = "Donate To Wind Shrine",
                    Item = "PurplePotion",
                    Amount = 1
                },
                {
                    Type = "Donate To Wind Shrine",
                    Item = "StarJelly",
                    Amount = 1
                }
            },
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
                    Type = "NectarShowerVial",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 100
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },

            OnComplete = function(p275) -- Line: 5555, Name: OnComplete
                require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
            end
        }
    };
    local v277 = {};
    local v278 = {};
    local v279 = {
        Text = "Staring at the Wind Shrine all day is certainly nice, mhmm. But not nicer than sleep.",
        DelayPresses = 1
    };
    local u280 = nil;
    local u281 = nil;
    local u282 = "Galentines Shrine";
    local u283 = nil;
    local u284 = nil;

    function v279.Cutscene() -- Line: 10
        -- upvalues: u282 (copy), u281 (ref), u280 (ref), u283 (copy), u284 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u281 then
            u281 = "CameraTarget";
        end;

        local v285 = game.Workspace.Toys[u282]:FindFirstChild(u281);
        local Position = v285.Position;

        if not u280 then
            u280 = "CameraPos";
        end;

        local WorldPosition = v285:FindFirstChild(u280).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u283 or 1, u284 or 9999999999999);
    end;

    v278[1], v278[2], v278[3], v278[4], v278[5], v278[6], v278[7], v278[8], v278[9], v278[10], v278[11], v278[12], v278[13], v278[14], v278[15], v278[16] = "(Yawn)", "Mmm. One lick of Winter and I can already hear hibernation calling.", "I am in fact a bear, dear. An already quite tired one at that.", "I ought to be asleep in a cozy den, snug as a Bean Bug.", "Poor old Spirit Bear awake all winter, just so that I can help guide you beekeepers", "Fighting against my nature. A losing battle. I could give out any second!", "Pity pity pity me. Hah. (Yawn)", "...", "No, no. I would never hibernate through Beesmas.", "Well, maybe through Beesmas. But never, never through Galentine\'s Day.", "Not Valentine\'s Day, dear. We don\'t do that here. This is a ROBLOX game.", "GALEntine\'s Day. Gale is another word for wind. There\'s another priceless piece of info from Spirit Bear.", "...(Yawn)...", "Oooh, anyhow. If you expect me to stay up any longer I\'ll need your help to get me blood going.", "I need some Galentine\'s decorations to remind me why waking life is so worth it.", v279;
    v278[17], v278[18], v278[19], v278[20], v278[21], v278[22], v278[23], v278[24], v278[25], v278[26], v278[27], v278[28], v278[29], v278[30], v278[31], v278[32] = "Won\'t you help me spruce it up for Galentine\'s Day? Make it look all, mmm, lovey dovey.", "Yes.", "A little bit of pink, a little red...", "Some hearts... Ooooh yes! That ought to do it!", "Nothing says \"reverence for the wind\" like slapping a coat of paint over a sacred site.", {
    Text = "Mmhmm.",
    EndCutscene = true
}, "No, but honestly. It\'s all in good fun. Windy Bee knows.", "Don\'t you know.", "...", "You better know. Because it\'s Galentine\'s Day.", "Anyways, if you help me celebrate wind and love - not just romantic love but, you know. Loooooove!", "Love for the wind and love for the bees, love for the sake of love...", "If you help me celebrate it by decorating the Wind Shrine then, well...", "Then, I just might skip hibernation this year completely.", "Think of all the many more months you\'ll have to spend with me", "All the ramblings and rantings...";
    v278[33], v278[34], v278[35], v278[36], v278[37], v278[38], v278[39], v278[40] = "Hah. Ok I\'ll stop before I scare you away.", "Mmhmm, just like the countless others I\'ve scared off in my day.", "Ok, well wake me up when it starts coming along...", "Doll up that shrine, feel free to get creative.", "(Yawn)", "Do hurry though, before I give into my natural winter tendencies...", "If you do a fine enough job... I\'ll give you my Winter Memory Match account credentials...", "Mmhmm. I really will.";
    v277.Say = v278;
    v276.Start = v277;
    local v286 = {};
    local v287 = { "Placeholder", "(Yawn)", "Well noone told me about her-", "(Grunt)", "Oh, it\'s you! I\'m feeling much better.", "The coughing, I mean. Just had to drink more water.", "The cool winter air is just a bit too dry. Mmhmm.", "Ahhh, but Beesmas makes it all worth it.", "I do imagine that back in the day, we must have begun celebrating just for that reason", "The winter is so miserable! Short, dark days. Dry air, chilling us to our bones.", "We needed those festivals to get us through!", "...", "Yes, Beesmas is a true delight. I hope it never ends.", "...", "What\'s that? Galentine\'s Day?", "No, dear. It\'s Beesmas now. Galentine\'s Day isn\'t until February." };
    local v288 = {
        Text = "Let\'s take a look then.",
        DelayPresses = 1
    };
    local u289 = nil;
    local u290 = nil;
    local u291 = "Galentines Shrine";
    local u292 = nil;
    local u293 = nil;

    function v288.Cutscene() -- Line: 10
        -- upvalues: u291 (copy), u290 (ref), u289 (ref), u292 (copy), u293 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u290 then
            u290 = "CameraTarget";
        end;

        local v294 = game.Workspace.Toys[u291]:FindFirstChild(u290);
        local Position = v294.Position;

        if not u289 then
            u289 = "CameraPos";
        end;

        local WorldPosition = v294:FindFirstChild(u289).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u292 or 1, u293 or 9999999999999);
    end;

    function v288.Action() -- Line: 6009
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("SpiritBearXmas25");
    end;

    v287[17], v287[18], v287[19], v287[20], v287[21], v287[22], v287[23], v287[24], v287[25], v287[26], v287[27], v287[28], v287[29], v287[30], v287[31], v287[32] = "What? Really? April???", "Oh! Where did the time go?", "Oh, but does Beesmas really have to end?", "Who says the festive magic can\'t last all year long?", "Huh? I said that?", "Don\'t put words in my mouth, dear.", "Although, now that I hear you say them, they do make some sense.", "Well then, if it\'s nearly Galentine\'s Day, we\'ll need to decorate the Wind Shrine.", "Oh! You\'ve done it already? Taking initiative yourself, how refreshing!", v288, {
    Text = "How lovely! Much nicer than when I do it myself.",

    Action = function() -- Line: 6015, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("SpiritBearXmas25");
    end
}, "You perfectly captured the essense of being lovestuck by Cupid\'s gale.", "Are you really sure you haven\'t been bitten by a love bug yourself? Heheh.", "(Yawn)", "Well, thank you for dolling up the Shrine!", "I\'ll be admiring it all Galentine\'s Day. So long, dear!";
    v287[33], v287[34], v287[35], v287[36], v287[37], v287[38], v287[39], v287[40], v287[41], v287[42], v287[43], v287[44], v287[45], v287[46], v287[47], v287[48] = "...", "What\'s that? You want to know what the decorations do?", "They inspire lovey dovey feelings when you look at them, that\'s all.", {
    Text = "What did you expect? They\'re just decorations.",
    EndCutscene = true
}, "Although, there is an old wive\'s tale about donating [Strawberries] to the Galentine\'s Shrine.", "Apparently it can bring true love. Just a silly superstition, unless...", "...", "Well, goodbye now!", "...", "Huh? My Winter Memory Match password?", "Like I would ever tell you.", "Oh?", "Oh, did I tell you I would tell you my password if you decorated the Shrine?", "That does sound a bit like something I would say...", "Eh... Why not. But keep it a secret!", "(She leans over and whispers the login credential in your ear)";
    v287[49], v287[50], v287[51], v287[52], v287[53], v287[54], v287[55], v287[56], v287[57], v287[58], v287[59] = "Wait... wait no. That\'s my online banking info.", "Or was it? No, that wasn\'t it.", "Hold on a moment, dear.", "(She searches through her Petal Belt)", "(She pulls out a folded piece of paper)", "This must be it.", "Hmm... yes, yes. This is my Winter Memory Match info.", "(She leans over and whispers the login credential in your ear)", "Got it? Good!", "You can find the Winter Memory Match near Honey Bee.", "Go collect [Snowflakes] to play and give it a try!";
    v286.Say = v287;
    v276.Finish = v286;
    p273:AddOverrideEvent(v276);
end;

function v1.InitGummyBear(p295) -- Line: 6063
    -- upvalues: BeesmasDecorations2020 (copy)
    local u296 = { {
            Type = "Completed Quests",
            Quests = { "GummyBearXmas25" }
        } };

    local function tpPlayerBack(p297) -- Line: 6076
        local Character = p297.Character;

        if not Character then
            return;
        end;

        local SpawnPos = p297:WaitForChild("SpawnPos", 1);

        if SpawnPos and SpawnPos.Value.p.Y > -1000 then
            Character:MoveTo(SpawnPos.Value.Position);

            return;
        end;

        Character:MoveTo(workspace.SpawnLocation.Position + Vector3.new(0, 5, 0));
    end;

    p295:AddOverrideEvent({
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
                Flags = { "Gummy BearXmas2025" }
            } },
        Start = {
            Say = { "A beekeeper approaches, Gummy Bee!" }
        },
        Options = {
            {
                Text = "Give Present to Gummy Bear.",
                ActionTag = "GivePresentGummy BearXmas2025",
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
                        Flags = { "Gummy BearXmas2025" }
                    } },

                Action = function(p298) -- Line: 6131, Name: Action
                    -- upvalues: u296 (copy)
                    local PlayerTools = require(game.ServerStorage.PlayerTools);

                    if not PlayerTools.CheckStatReqs(p298, u296) then
                        return;
                    end;

                    local Stats = PlayerTools.GetStats(p298);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p298, "Gummy BearXmas2025");
                    PlayerTools.Alert(p298, "🎁 Gummy Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "RoboPass",
                            Amount = 5,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "BloomShaker",
                            Amount = 5,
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

                        if ItemPackages.CanGive(v, Stats, p298) then
                            ItemPackages.Give(v, Stats, p298);
                        end;
                    end;
                end,

                Response = {
                    Say = function() -- Line: 6183, Name: Say
                        -- upvalues: u296 (copy)
                        return require(game.ReplicatedStorage.ClientStatTools).CheckReqs(u296) and { "What is that in your two hands, Gummy Soldier?", "A customary delivery... A gesture of GOO-d will.", "Gummy Bee and I permit you to open it for us.", "...(krumple krumple)...", "OH! You\'ve brought live ammunition. A case of hand GOO-nades!", "How EXPLOSIVELY sweet. I will put these to good use gumming up a village or two. KABOOM!", "In exchange, my gooey grunt, I give you this:", "The [Gummy Globe Ornament]! Let it serve as a constant reminder that better days WILL COME.", "And the unbearably bitter and salty states of all worlds will give way to a SWEET future.", "ALL worlds will be GOOnited when Gummy Bee and I are through.", "And with that ornament on your wooden plant, you\'ll receive the following boosts to aid in our GOO CRUCADE.", "+10% Capacity", "+25% Coconut Field Capacity", "+1% Super-Crit Chance", "And +10% GOO!", "Now go GOO UP the pathetic Beesmas festivities once and for all!" } or { "A box wrapped in colorful paper... a gift?", "You believe you\'re worthy of exchanging gifts with US? HAH", "We do not accept trifles from meager meat-based civilians.", "Prove yourself by completing our quest and we may reconsider." };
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
    p295:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "Gummy BearXmas2025" },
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
                Quests = { "GummyBearXmas25" }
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
    local v299 = {
        StartReqs = { {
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
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "GummyBearXmas25",
            DisplayName = "Gummy Bear\'s Goo Years Beacon",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = {
                {
                    Type = "Collect Goo",
                    Color = "White",
                    Amount = 1000000000000
                },
                {
                    Type = "Use Items",
                    Item = "Gumdrops",
                    Amount = 2500
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Gummy Ability",
                    Amount = 1000,
                    DisplayAsFrom = "Gummy Bee"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Battle",
                    Amount = 10000
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Collect Goo",
                    Amount = 10
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCFluid SimulationPurchased",
                    Amount = 1,
                    Description = "Purchase the Fluid Simulation Upgrade in Robo Bear\'s Challenge."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 2500000,
                    Description = "Deal 2,500,000 Damage with the Rocket Launcher.",
                    Tag = { "DamageDealtBySource", "ClassicRocketLauncher" }
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Slime",
                    Amount = 2000
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Party Cogmower",
                    Amount = 500
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 16
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Legendary",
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
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gummy Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Small Shield", "Purple 4-Point Flower", "Black Diamond", "Precise Eye", "Fuzz Bomb", "Dark Flame" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gummy Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Yellow Sticky Hand", "TNT" }
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 7500000000000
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
                    Category = "Beequip",
                    Type = "Bang Snap",
                    Amount = 1,
                    Quality = { 0.5, 1 }
                }, {
                    Category = "Eggs",
                    Type = "Mythic",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "FestiveBean",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BloomShaker",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 50,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 500
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } }
        }
    };
    local v300 = {};
    local v301 = {};
    local v302 = {
        Text = "This beacon requires a lot of goo to activate...",
        DelayPresses = 1
    };
    local u303 = nil;
    local u304 = nil;
    local u305 = "Gummy Beacon";
    local u306 = 0;
    local u307 = nil;

    function v302.Cutscene() -- Line: 10
        -- upvalues: u305 (copy), u304 (ref), u303 (ref), u306 (copy), u307 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u304 then
            u304 = "CameraTarget";
        end;

        local v308 = game.Workspace.Toys[u305]:FindFirstChild(u304);
        local Position = v308.Position;

        if not u303 then
            u303 = "CameraPos";
        end;

        local WorldPosition = v308:FindFirstChild(u303).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u306 or 1, u307 or 9999999999999);
    end;

    v301[1], v301[2], v301[3], v301[4], v301[5], v301[6], v301[7], v301[8], v301[9], v301[10], v301[11], v301[12], v301[13], v301[14] = "Gummy Bee and I have been watching your progress.", "You\'ve crafted our gear, and begun your march down the sweet and sticky path of a Gummy Soldier.", "GOO-d decision, beekeeper. Now PROVE yourself to me!", "The asinine Bee Bear has overstayed his welcome on your mountain.", "Let\'s bring a swift and gooey end to Beesmas, and usher in the New Year - the GOO YEAR!", "GUNK UP their gaudy decorations with the might of your [Gumdrops]!", "Light up the sky with OOEY GOOEY GUMMY EXPLOSIONS!", "And pave the way for a full on Goo Year\'s Invasion.", v302, "You\'ll also need to blow a variety of foes into UTTER SMITHEREENS", "If we\'re to collect the parts and intel required for its operation.", "But when the beacon is charged, Gummy Bee and I will be able to begin phase 2!", {
    Text = "YOU are the front line of the Gummy Empire!",
    EndCutscene = true
}, "Through you, a saccharinely sweet ending to Beesmas is imminent! HAH!";
    v300.Say = v301;
    v299.Start = v300;
    local v309 = {};
    local v310 = {};
    local v311 = {
        Text = "Gummy Bee, initiate confiGOOration sequence.",
        DelayPresses = 1
    };
    local u312 = nil;
    local u313 = nil;
    local u314 = "Gummy Beacon";
    local u315 = 0;
    local u316 = nil;

    function v311.Cutscene() -- Line: 10
        -- upvalues: u314 (copy), u313 (ref), u312 (ref), u315 (copy), u316 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u313 then
            u313 = "CameraTarget";
        end;

        local v317 = game.Workspace.Toys[u314]:FindFirstChild(u313);
        local Position = v317.Position;

        if not u312 then
            u312 = "CameraPos";
        end;

        local WorldPosition = v317:FindFirstChild(u312).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u315 or 1, u316 or 9999999999999);
    end;

    function v311.Action() -- Line: 6700
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("GummyBearXmas25");
    end;

    v310[1], v310[2], v310[3], v310[4], v310[5], v310[6], v310[7], v310[8], v310[9] = "GOO-d work, soldier! The beacon is nearly charged!", v311, "Aligning sugar signals... proceeding with pectin protocol...", {
    Text = "HAHAH! The Gummy Beacon is online!",

    Action = function() -- Line: 6707, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("GummyBearXmas25");
    end
}, "With this, you can teleport Gummy Bee and myself to the mountain for a Gummy Siege every 8 hours.", "Using my Gummy Cannon, I\'ll bombard the flowers with GLORIOUS [GUMDROPS] AND GOO...", "While my Gummy Bees aid you in a swift and brutally goo-ful blitz!", {
    Text = "Bee Bear was a FOOL to attempt Beesmas this late!",
    EndCutscene = true
}, "It ends now! Let\'s usher in the GOO YEAR with a BANG!";
    v309.Say = v310;
    v299.Finish = v309;
    p295:AddOverrideEvent(v299);
end;

function v1.InitHoneyBee(p318) -- Line: 6730
    -- upvalues: BeesmasDecorations2020 (copy)
    p318:AddOverrideEvent({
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
                Flags = { "Honey BeeXmas2025" }
            } },
        Start = {
            Say = { "Bzzz zzz zzuh..." }
        },
        Options = {
            {
                Text = "Give Present to Honey Bee.",
                ActionTag = "GivePresentHoney BeeXmas2025",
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
                        Flags = { "Honey BeeXmas2025" }
                    } },

                Action = function(p319) -- Line: 6777, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p319);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.TakeItem(p319, {
                        Category = "Honey",
                        Alert = true,
                        Logged = true,
                        Amount = math.min(4500, Stats.Honey)
                    });
                    PlayerTools.GivePresent(p319, "Honey BeeXmas2025");
                    PlayerTools.Alert(p319, "🎁 Honey Bee has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "SwirledWax",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "Honeysuckle",
                            Amount = 33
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

                        if ItemPackages.CanGive(v, Stats, p319) then
                            ItemPackages.Give(v, Stats, p319);
                        end;
                    end;
                end,

                Response = {
                    Say = { "Bzzz buz ZZ! ZZZZZ BZZ BZZZZ!!!", "...(krumple krumple)...", "(You open up the [Present] for Honey Bee)", "(The box is filled to the brim with honey)", "BUZZZZZZZUH BZZZZZZZ! Bzz zz zz!", "(Honey Bee\'s eye open wide with joy)", "(You can tell it\'s very grateful)", "Bzzzz zzz buzz bz BUZ zz.", "(Honey Bee pulls out a platic bag full of honey)", "(Inside floats a crude plastic figurine of Honey Bee)", "Zzzz!", "(You can sense that with this on the Beesmas Tree, you\'ll receive these boosts:)", "(+25% Convert Rate)", "(+10% Epic Bee Pollen)", "(+10% Honey From Tokens)", "(And +1% Honey Per Goo)", "Bzz zuh Buzz buzz BuzzZuhz (Honey Bee eyes your honey meter madly)", "(You can sense it wants to cash in the IOU immediately)" }
                }
            },
            {
                Text = "Talk to Honey Bee."
            }
        }
    });
    local v321 = {
        Ongoing = nil,
        StartReqs = { {
                Type = "Completed Quests",
                Quests = { "BlackBearXmas25" }
            }, {
                Type = "Have Bees",
                Amount = 15
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "HoneyBeeXmas25",
            DisplayName = "Honey Bee\'s Honey Wreath?",
            Theme = "Xmas",
            Expiration = 0,
            Tasks = {
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "HoneyFromPetals",
                    Amount = 99999999,
                    Description = "Collect 99,999,999 Honey from Bloom Petals."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Conversion Links",
                    Amount = 99999,
                    Description = "Complete 99,999 Honey Conversion Links"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 99999
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Honeystorm",
                    Amount = 9999,
                    DisplayAsFrom = "Honeystorms"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Honey In Hub Field",
                    Amount = 999,
                    Description = "Collect 999 Honey Tokens in the Hub Field."
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Honey In Sunflower Field",
                    Amount = 999,
                    Description = "Collect 999 Honey Tokens in the Sunflower Field."
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Honey Gift",
                    Amount = 999
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Honey Wreath",
                    Amount = 99,
                    DisplayAsFrom = "the Honey Wreath"
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 99,
                    Description = "Catch 99 Merigold Bloom Petals.",
                    Tag = { "Petals", "Caught", "Merigold" }
                }
            },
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
                    Type = "BloomShaker",
                    Amount = 9,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 9,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "TropicalDrink",
                    Amount = 9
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

            OnComplete = function(p320) -- Line: 7105, Name: OnComplete
                require(game.ServerStorage.Honeystorm).Trigger("Honey Bee");
            end
        }
    };
    local v322 = {};
    local v323 = {};
    local v324 = {
        Text = "Buzz bzzz? Bzz bzz? BZ BZZ?",
        DelayPresses = 1
    };
    local u325 = nil;
    local u326 = nil;
    local u327 = "Honey Bee Wreath";
    local u328 = 0.5;
    local u329 = nil;

    function v324.Cutscene() -- Line: 10
        -- upvalues: u327 (copy), u326 (ref), u325 (ref), u328 (copy), u329 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u326 then
            u326 = "CameraTarget";
        end;

        local v330 = game.Workspace.Toys[u327]:FindFirstChild(u326);
        local Position = v330.Position;

        if not u325 then
            u325 = "CameraPos";
        end;

        local WorldPosition = v330:FindFirstChild(u325).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u328 or 1, u329 or 9999999999999);
    end;

    v323[1], v323[2], v323[3], v323[4], v323[5], v323[6], v323[7] = "Bzzzz... BUZZ BZZZZ! Buzzz zz ZZ?", "(Honey Bee sounds concerned)", v324, "(It\'s staring longingly towards the Honey Wreath)", "(Its buzz sounds woefully disappointed)", {
    Text = "Buzz bzz zuh... zz...",
    EndCutscene = true
}, "ZUHZZ BUZZUH!";
    v322.Say = v323;
    v321.Start = v322;
    local v331 = {};
    local v332 = {};
    local v333 = {
        Text = "(Honey Bee smiles towards the Honey Wreath)",
        DelayPresses = 1
    };
    local u334 = nil;
    local u335 = nil;
    local u336 = "Honey Bee Wreath";
    local u337 = nil;
    local u338 = nil;

    function v333.Cutscene() -- Line: 10
        -- upvalues: u336 (copy), u335 (ref), u334 (ref), u337 (copy), u338 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u335 then
            u335 = "CameraTarget";
        end;

        local v339 = game.Workspace.Toys[u336]:FindFirstChild(u335);
        local Position = v339.Position;

        if not u334 then
            u334 = "CameraPos";
        end;

        local WorldPosition = v339:FindFirstChild(u334).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u337 or 1, u338 or 9999999999999);
    end;

    function v333.Action() -- Line: 7145
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("HoneyBeeXmas25");
    end;

    v332[1], v332[2], v332[3], v332[4], v332[5], v332[6], v332[7], v332[8], v332[9], v332[10], v332[11] = "Bzz zzuh zuh!", v333, "(Its smile grows more and more grotesquely wide)", {
    Text = "BUZZZUH!!",

    Action = function() -- Line: 7152, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("HoneyBeeXmas25");
    end
}, "(Pure satisfaction can be felt in the bee\'s gaze)", "Bzzz zzz buzz zuh. Zuh zuzh zhhzhh zzz zuh zuh.", {
    Text = "Buzz buzz zuh. Zzzz ZZZZ bzz.",
    EndCutscene = true
}, "(You aren\'t sure what the bee is trying to say)", "(But somehow you can sense that the Honey Wreath will now grant x2 honey)", "(And that it\'ll summon a Lvl 20 Honey Bee with each use... maybe)", "Buzz buzz!";
    v331.Say = v332;
    v321.Finish = v331;
    p318:AddOverrideEvent(v321);
end;

function v1.InitBubbleBeeMan(p340) -- Line: 7182
    local u341 = { {
            Type = "Give Presents",
            Amount = 16
        } };
    p340:AddOverrideEvent({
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
                Flags = { "Bubble Bee ManXmas2025" }
            } },
        Start = {
            Say = { "Bub bub bub" }
        },
        Options = {
            {
                Text = "Give Present to Bubble Bee Man.",
                ActionTag = "GivePresentBubble Bee ManXmas2025",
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
                        Flags = { "Bubble Bee ManXmas2025" }
                    } },

                Action = function(p342) -- Line: 7229, Name: Action
                    -- upvalues: u341 (copy)
                    local PlayerTools = require(game.ServerStorage.PlayerTools);

                    if not PlayerTools.CheckStatReqs(p342, u341) then
                        return;
                    end;

                    local Stats = PlayerTools.GetStats(p342);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p342, "Bubble Bee ManXmas2025");
                    PlayerTools.Alert(p342, "🎁 Bubble Bee Man has given you some gifts! 🎁", "Festive");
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

                        if ItemPackages.CanGive(v, Stats, p342) then
                            ItemPackages.Give(v, Stats, p342);
                        end;
                    end;
                end,

                Response = {
                    Say = function() -- Line: 7282, Name: Say
                        -- upvalues: u341 (copy)
                        return require(game.ReplicatedStorage.ClientStatTools).CheckReqs(u341) and { "Placeholder" } or { "Placeholder" };
                    end
                }
            },
            {
                Text = "Talk to Bubble Bee Man."
            }
        }
    });
    p340:AddEvent({
        StartReqs = { {
                Type = "Completed Quests",
                Quests = { "BeeBear24B_20" }
            }, {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Xmas2025Tracker",
                        Amount = 15
                    } }
            }, {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            DisplayName = "B.B.M\'s Naughty List",
            Name = "BBMXmas25",
            Theme = "Xmas",
            Expiration = 0,
            Requirements = { {
                    Type = "Completed Quests",
                    Quests = { "BeeBear24B_20" }
                }, {
                    Type = "Have Items",
                    Items = { {
                            Category = "Eggs",
                            Type = "Xmas2025Tracker",
                            Amount = 15
                        } }
                }, {
                    Type = "Before Deadline",
                    Deadline = 0
                } },
            Tasks = {},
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
                } }
        },
        Unready = {
            Say = { "Placeholder" }
        },
        Start = {
            Say = { "Placeholder" }
        },
        Ongoing = {
            Say = { "I\'m spying on high profile politicians" }
        },
        Finish = {
            Say = { "Placeholder" }
        }
    });
end;

function v1.InitSunBear(p343) -- Line: 8315
    p343:AddOverrideEvent({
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
                Flags = { "Sun BearXmas2025" }
            } },
        Start = {
            Say = { "I\'m just chilling." }
        },
        Options = {
            {
                Text = "Give Present to Sun Bear.",
                ActionTag = "GivePresentSun BearXmas2025",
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
                        Flags = { "Sun BearXmas2025" }
                    } },

                Action = function(p344) -- Line: 8352, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p344);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p344, "Sun BearXmas2025");
                    PlayerTools.Alert(p344, "🎁 Sun Bear has given you some gifts! 🎁", "Festive");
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

                        if ItemPackages.CanGive(v, Stats, p344) then
                            ItemPackages.Give(v, Stats, p344);
                        end;
                    end;
                end,

                Response = {
                    Say = { "Placeholder" }
                }
            },
            {
                Text = "Talk to Sun Bear."
            }
        }
    });
end;

return v1;