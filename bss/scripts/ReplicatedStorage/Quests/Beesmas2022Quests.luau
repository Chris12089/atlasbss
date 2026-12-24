-- Decompiled with Potassium's decompiler.

local v1 = {};
local BeesmasDecorations2020 = require(game.ReplicatedStorage.BeesmasDecorations2020);
local Value = game.ReplicatedStorage.Xmas2022Deadline.Value;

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
                Flags = { "Mother BearXmas2022" }
            } },
        Start = {
            Say = { "The Honeydays bring the bees so much joy!" }
        },
        Options = {
            {
                Text = "Give Present to Mother Bear.",
                ActionTag = "GivePresentMother BearXmas2022",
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
                        Flags = { "Mother BearXmas2022" }
                    } },

                Action = function(p9) -- Line: 73, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p9);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p9, "Mother BearXmas2022");
                    PlayerTools.Alert(p9, "🎁 Mother Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "Glitter",
                            Amount = 2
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
                    Say = { "Oh! What\'s this?", "A present for me? You\'re the sweetest!", "...(krumple krumple)...", "Oooh! An adorable Puppy Bee Pillow!", "The Puppy Bee and I share a special connection: we\'re both about bond with bees.", "That was very thoughtful of you!", "No [Reindeer Antlers] on it though. Maybe next year? *wink wink*", "Hehe. Well, I\'ve also got some gifts for you:", "A [Gingerbread Bear], a some [Glitter]...", "And the [Stuffed Heart Ornament]!", "With this on the tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Strawberry Field", "And +10% Pollen from Bees!", "Can\'t wait to test my new pillow out tonight. Merry Beesmas!" }
                }
            },
            {
                Text = "Talk to Mother Bear."
            }
        }
    });
    local v10 = {
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "MotherBearXmas22",
            DisplayName = "Mother Bear\'s Gingerbread House",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Make Honey",
                    Amount = 5000,
                    Farmed = true
                }, {
                    Type = "Collect Goo",
                    Amount = 100
                }, {
                    Type = "Collect Items",
                    Item = "Treat",
                    Amount = 10
                }, {
                    Type = "Collect Items",
                    Item = "Strawberry",
                    Amount = 5
                }, {
                    Type = "Collect Items",
                    Item = "Gumdrops",
                    Amount = 1
                }, {
                    Type = "Share Jelly Beans",
                    Amount = 1
                } },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2022Tracker",
                    Amount = 1
                } },
            Expiration = Value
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

    v12[1], v12[2], v12[3], v12[4], v12[5], v12[6], v12[7], v12[8], v12[9], v12[10], v12[11], v12[12], v12[13], v12[14], v12[15], v12[16] = "Sweets are great for eating, but also for decorating and having some fun!", "My favorite Beesmas activity has to be building Gingerbread Houses", v13, "Say, would you and your bees be willing to help me complete this year\'s house?", "If we work as a team, I think we can still salvage it!", "I\'ll need you to collect some pollen, and a few different ingredients.", "We\'ll also need a little bit of teamwork tie it all together!", "Take these [Jelly Beans] and share them with another player by using the beans in a flower field.", "When you use [Jelly Beans], you scatter helpful Jelly Bean buff tokens for others to collect!", "When they collect your tokens, you BOTH benefit!", "Tis the season for giving, after all! Now let\'s make that house!", "Make 5,000 Honey...", "Collect 100 Goo...", "Collect 10 [Treats]...", "Collect 5 [Strawberries]", "Collect 1 [Gumdrops]...";
    v12[17] = "And Share 1 Jelly Bean Token with another player!";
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

    function v22.Action() -- Line: 260
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateAnticipation("MotherBearXmas22");
    end;

    v21[1], v21[2], v21[3], v21[4], v21[5], v21[6], v21[7], v21[8], v21[9], v21[10] = "Perfect! This ought to do!", v22, {
    Text = "There! Looks adorable! And a bit tasty.",

    Action = function() -- Line: 268, Name: Action
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateCompletion("MotherBearXmas22");
    end
}, "Now that it\'s complete, the Gingerbread House will generate [Gingerbread Bears] for you!", "For every 2 hours you spend in game, it will generate 1 [Gingerbread Bear].", "The [Gingerbread Bears] generate even if you forget to check the house.", "Whenever you do check it, it\'ll give all the stored [Gingerbread Bears] to you!", "[Gingerbread Bears] are beloved by bees, and even have a chance to turn them Gifted!", "In addition, you can also use them to purchase special things in Bee Bear\'s Catalog.", "They\'re only here during this time of year, so be sure to stock up!";
    v20.Say = v21;
    v10.Finish = v20;
    p8:AddOverrideEvent(v10);
end;

function v1.InitBlackBear(p29) -- Line: 289
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p29:AddOverrideEvent({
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
                Flags = { "Black BearXmas2022" }
            } },
        Start = {
            Say = { "Oh, hello there!" }
        },
        Options = {
            {
                Text = "Give Present to Black Bear.",
                ActionTag = "GivePresentBlack BearXmas2022",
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
                        Flags = { "Black BearXmas2022" }
                    } },

                Action = function(p30) -- Line: 325, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p30);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p30, "Black BearXmas2022");
                    PlayerTools.Alert(p30, "🎁 Black Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "RoyalJelly",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "SmoothDice",
                            Amount = 3,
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

                        if ItemPackages.CanGive(v, Stats, p30) then
                            ItemPackages.Give(v, Stats, p30);
                        end;
                    end;
                end,

                Response = {
                    Say = { "What\'ve you gotten me this year?", "I\'ll bet it\'s something special.", "...(krumple krumple)...", "Wow! 12 Honey-glazed donuts, with Beesmas sprinkles!!", "You know, they don\'t always use the best honey on these things.", "Companies are always trying to cut cost.", "But I\'m not complaining. I\'ll savor these for sure!", "Thank you so much! Now here\'s your present: it\'s the [Honey Jar Ornament]!", "With this on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Sunflower Field", "and +5% Honey Per Pollen!", "Enjoy! And Happy Honeydays!" }
                }
            },
            {
                Text = "Talk to Black Bear."
            }
        }
    });
    local v31 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "BlackBearXmas22",
            DisplayName = "Black Bear\'s Honey Wreath",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 1000
                }, {
                    Type = "Make Honey",
                    Amount = 1000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sunflower Seed",
                    Amount = 3
                }, {
                    Type = "Collect Tokens",
                    Tag = "Leaves",
                    Amount = 1,
                    DisplayAsFrom = true
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 3
                }, {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "PaperPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 20
                }, {
                    Category = "Eggs",
                    Type = "Xmas2022Tracker",
                    Amount = 1
                } },
            Expiration = Value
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

    v33[1], v33[2], v33[3], v33[4], v33[5], v33[6], v33[7], v33[8], v33[9], v33[10], v33[11], v33[12], v33[13], v33[14], v33[15], v33[16] = "You\'d think all this snow would make it hard to make honey.", "You\'d be wrong! With winter comes the Honeydays! The best time of the year!", "Every year, us bears celebrate Beesmas by decorating the map.", "Those decorations aren\'t just for looks: they help you make more honey!", "Every year, I put up a Wreath to motivate everyone,", v34, "If you and your bees help me decorate it, we\'ll all be able to admire it.", {
    Text = "Once it\'s done, you\'ll see why it\'s so helpful!",
    EndCutscene = true
}, "Collect 1,000 White pollen...", "Make 1,000 Honey...", "Collect 10 Honey Tokens...", "And collect 3 [Sunflower Seed] Tokens...", "And collect 1 Token from Leaves...", "(Keep an eye out for Leaves that pop out of flowers. Dig from those flowers for Tokens!)", "And collect and use 3 [Snowflake] Tokens!", "(You can find [Snowflakes] falling in the flower fields.)";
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

    function v43.Action() -- Line: 484
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BlackBearXmas22");
    end;

    v42[1], v42[2], v42[3], v42[4], v42[5], v42[6], v42[7], v42[8], v42[9], v42[10] = "You gathered the ingredients, now I\'ll do the hard work.", v43, {
    Text = "Ta-dah! The Honey Wreath!",

    Action = function() -- Line: 491, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BlackBearXmas22");
    end
}, "It looks even better than I imagined.", "Now that it\'s done, you may admire it once every 30 minutes.", "When you do, its splendor will instantly convert all pollen in your bag into Honey Tokens!", {
    Text = "That\'ll certainly speed up your honeymaking.",
    EndCutscene = true
}, "Things are starting to look festive around here!", "If you talk to the other bears, I\'m sure they\'ll have other Beesmas decorations to work on.", "Merry Beesmas!";
    v41.Say = v42;
    v31.Finish = v41;
    p29:AddOverrideEvent(v31);
end;

function v1.InitBrownBear(p50) -- Line: 515
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p50:AddOverrideEvent({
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
                Flags = { "Brown BearXmas2022" }
            } },
        Start = {
            Say = { "Man, it\'s cold!" }
        },
        Options = {
            {
                Text = "Give Present to Brown Bear.",
                ActionTag = "GivePresentBrown BearXmas2022",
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
                        Flags = { "Brown BearXmas2022" }
                    } },

                Action = function(p51) -- Line: 553, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p51);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p51, "Brown BearXmas2022");
                    PlayerTools.Alert(p51, "🎁 Brown Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "RoyalJelly",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "Glue",
                            Amount = 2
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
                    Say = { "Maybe your present will help warm me up! Can\'t wait to find out.", "...(krumple krumple)...", "Whoa! A $25 Ubear Eats gift card!", "I\'m ordering some warm soup and hot cocoa right away. I hope they deliver to ROBLOX games...", "Thanks bud. Now check out what I got you, some [Royal Jelly], a [Glue]...", "And the [Royal Jelly Ornament]!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Clover Field", "And +20% Pollen from \"Bomb\" abilities!", "Happy Beesmas!" }
                }
            },
            {
                Text = "Talk to Brown Bear."
            }
        }
    });
    local v52 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "BrownBearXmas22",
            DisplayName = "Brown Bear\'s Stockings",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 8000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 8000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ladybug",
                    Amount = 25,
                    DisplayAsFrom = "Ladybugs"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Rhino Beetle",
                    Amount = 25,
                    DisplayAsFrom = "Rhino Beetles"
                }, {
                    Type = "Use Items",
                    Amount = 1,
                    Item = "FieldDice"
                }, {
                    Type = "Use Items",
                    Amount = 1,
                    Item = "Micro-Converter"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 30000
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "AtomicTreat",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Whirligig",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2022Tracker",
                    Amount = 1
                } },
            Expiration = Value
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
    Text = "Collect 8,000 pollen from the Mushroom Field...",
    EndCutscene = true
}, "Collect 8,000 pollen from the Blue Flower Field...", "Collect 25 Tokens from Ladybugs...", "Collect 25 Tokens from Rhino Beetles...", "Use 1 [Field Dice]...", "And use 1 [Micro-Converter]!";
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

    function v64.Action() -- Line: 721
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BrownBearXmas22");
    end;

    v63[1], v63[2], v63[3], v63[4], v63[5], v63[6], v63[7], v63[8] = "That\'s all we need. Lets just stuff em right up!", v64, {
    Text = "Alright!",

    Action = function() -- Line: 728, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BrownBearXmas22");
    end
}, "Those are some well-stuffed Stockings! Double-stuffed with Beesmas fluff!", "Now that there up there, you can use the Stockings once every hour.", "You\'ll get 3 suprises each time, and you never know what they\'ll be!", "But I can guarantee at least 1 will be a Beequip for your bees to enjoy.", {
    Text = "Thanks for the help bud! Happy Honeydays!",
    EndCutscene = true
};
    v62.Say = v63;
    v52.Finish = v62;
    p50:AddOverrideEvent(v52);
end;

function v1.InitPandaBear(p71) -- Line: 749
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p71:AddOverrideEvent({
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
                Flags = { "Panda BearXmas2022" }
            } },
        Start = {
            Say = { "Hmm..." }
        },
        Options = {
            {
                Text = "Give Present to Panda Bear.",
                ActionTag = "GivePresentPanda BearXmas2022",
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
                        Flags = { "Panda BearXmas2022" }
                    } },

                Action = function(p72) -- Line: 788, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p72);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p72, "Panda BearXmas2022");
                    PlayerTools.Alert(p72, "🎁 Panda Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "RoboPass",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "Stinger",
                            Amount = 10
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
                    Say = { "I can\'t help but feel like there\'s something wrong this Beesmas.", "Something... robotic and menacing.", "Let\'s exchange presents quickly. We might not have much time.", "...(krumple krumple)...", "Nice! A bamboo baseball bat! This could help if things get sketchy.", "If that robot over there gets up to no good, I\'ll give it a few good WHACKS.", "Now you take this: the [Boxing Glove Ornament].", "I got you a few gifts, including the [Boxing Glove Ornament].", "With that on the tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Bamboo Field", "And +5% Bee Attack Power!", "Stay alert! I don\'t trust that Robo Bear..." }
                }
            },
            {
                Text = "Talk to Panda Bear."
            }
        }
    });
    local v73 = {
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
            Name = "PandaBearXmas22",
            DisplayName = "Panda Bear\'s Snowbear",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 3
                }, {
                    Type = "Defeat Monsters",
                    Amount = 3,
                    MonsterType = "Vicious Bee",
                    MonsterTypes = { "Vicious Bee", "Gifted Vicious Bee" }
                }, {
                    Type = "Collect Tokens",
                    Tag = "Battle",
                    Amount = 25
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
                    Type = "Stinger",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlackBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "Xmas2022Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v74 = {};
    local v75 = {};
    local v76 = {
        Text = "That\'s why I\'m building a Snowbear that\'ll push them to their limits.",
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

    v75[1], v75[2], v75[3], v75[4], v75[5], v75[6], v75[7], v75[8], v75[9], v75[10], v75[11], v75[12], v75[13] = "Things aren\'t as cheery as they seem this Beesmas...", "We are NOT prepared for what\'s shown up without invitation.", "That strange, inanimate robot near the Rose Field. I don\'t trust it.", "Before it wakes up, your bees will need to TOUGHEN UP.", v76, "I\'m having a bit of trouble finishing it up...", "But with your help, we can bring it to life. So we can KNOCK IT BACK OUT again!", {
    Text = "No time to waste, here\'s what we\'ll need:",
    EndCutscene = true
}, "Defeat 3 Spiders...", "Defeat 3 Vicious Bees...", "Collect 25 Battle Ability Tokens...", "(Haste, Focus, and Rage all count as Battle Abilities)", "And collect 25 [Snowflake] Tokens!";
    v74.Say = v75;
    v73.Start = v74;
    local v83 = {};
    local v84 = {};
    local v85 = {
        Text = "Now let\'s bring this bad boy to life.",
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

    function v85.Action() -- Line: 946
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("PandaBearXmas22");
    end;

    v84[1], v84[2], v84[3], v84[4], v84[5], v84[6], v84[7], v84[8], v84[9], v84[10], v84[11], v84[12], v84[13] = "Good work out there.", v85, "A few buttons here... a few sticks there... annnnd", {
    Text = "BAM! The Snowbear\'s ready for action.",

    Action = function() -- Line: 954, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("PandaBearXmas22");
    end
}, "Now you\'ll be able to summon a Snowbear in the Spider Field once every 90 minutes.", "You\'ll have 60 seconds to defeat it before it melts, so be prepared.", "They\'re as TOUGH as they are cold. You may even need some friends to back you up.", "Each time you defeat a Snowbear you summoned, the next one you summon will be bigger.", "They\'ll just keep growing, leveling up, and getting stronger.", "That makes them the perfect punching bags for putting your bees to the test.", "Oh, and they\'re also a great source of [Snowflakes]", "The higher level your Snowbear, the more [Snowflakes] you\'ll get by defeating it.", {
    Text = "Now train. We need to be prepared for whatever that robot has in store for us.",
    EndCutscene = true
};
    v83.Say = v84;
    v73.Finish = v83;
    p71:AddOverrideEvent(v73);
end;

function v1.InitScienceBear(p92) -- Line: 980
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p92:AddOverrideEvent({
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
                Flags = { "Science BearXmas2022" }
            } },
        Start = {
            Say = { "Beesmas is amazing! But it sure keeps us busy." }
        },
        Options = {
            {
                Text = "Give Present to Science Bear.",
                ActionTag = "GivePresentScience BearXmas2022",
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
                        Flags = { "Science BearXmas2022" }
                    } },

                Action = function(p93) -- Line: 1020, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p93);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p93, "Science BearXmas2022");
                    PlayerTools.Alert(p93, "🎁 Science Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "WhiteBalloon",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "AtomicTreat",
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

                        if ItemPackages.CanGive(v, Stats, p93) then
                            ItemPackages.Give(v, Stats, p93);
                        end;
                    end;
                end,

                Response = {
                    Say = { "This is a good time to go ahead and exchange our gifts, though.", "Let\'s see what you\'ve brought me...", "...(krumple krumple)...", "Fascinating! A very peculiar sort of green [Cog].", "You found it the flowers you say? Hmm...", "Could this be related to the Robo Bear who recently appeared on the mountain?", "I\'ll have to investigate more.", "For now, take these gifts: A [White Balloon], an [Atomic Treat]...", "And the [Conical Flask] ornament!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Pineapple Patch", "And +25% Convert Rate at the Hive!", "That ought to help make your Beesmas productive.", "Now if you\'ll excuse me, I\'m going to go run some tests." }
                }
            },
            {
                Text = "Talk to Science Bear."
            }
        }
    });
    local v95 = {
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
            Name = "ScienceBearXmas22",
            DisplayName = "Science Bear\'s Beesmas Lights",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Convert Pollen",
                    AtHive = true,
                    Amount = 697774
                }, {
                    Type = "Use Items",
                    Item = "RedExtract",
                    Amount = 1
                }, {
                    Type = "Use Items",
                    Item = "BlueExtract",
                    Amount = 1
                }, {
                    Type = "Collect Tokens",
                    Tag = "Fireflies",
                    Amount = 11,
                    DisplayAsFrom = "Fireflies"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Windy Bee",
                    Amount = 11,
                    DisplayAsFrom = "Wild Windy Bee"
                } },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "PaperPlanter",
                    Amount = 1,
                    IgnoreCap = true
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1414213
                }, {
                    Category = "Eggs",
                    Type = "RedDrive",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2022Tracker",
                    Amount = 1
                } },

            OnComplete = function(p94) -- Line: 1157, Name: OnComplete
                require(game.ServerStorage.PlayerAbilitiesManager).Add(p94, "Beesmas Lights");
            end,

            Expiration = Value
        }
    };
    local v96 = {};
    local v97 = {};
    local v98 = {
        Text = "It\'s my job each year to get the Beesmas Lights functional.",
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

    v97[1], v97[2], v97[3], v97[4], v97[5], v97[6], v97[7], v97[8], v97[9], v97[10], v97[11], v97[12], v97[13], v97[14], v97[15], v97[16] = "I\'ve been investigating the peculiar robot that\'s been installed near the Rose Field.", "It seems to require 4 different types of [Drives] to operate.", "I\'ve been working on constructing a [Red Drive] with the hopes of getting that robot working.", "But I\'ve got a responsibility to Beesmas that will have to come first.", v98, "But they keep going out! I think I\'ve identified the problem.", "The Windy Bee has been knocking them around with it\'s gusts!", {
    Text = "We\'ll need to scare it off and repair the damage.",
    EndCutscene = true
}, "If you work on the lights, I\'ll work on the [Red Drive].", "Together, we can make efficient progress on both endeavors at once.", "Convert 697,774 Pollen into Honey at the hive...", "Use 1 [Red Extract]...", "Use 1 [Blue Extract]...", "Collect 11 Tokens from Fireflies...", "And collect 11 Tokens from Wild Windy Bees.", "To find Windy Bee, keep an eye out for clouds hovering over fields.";
    v97[17], v97[18] = "Windy Bee always hides within a cloud, and will attack if you jump into it!", "It will usually spawn at least once per hour.";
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

    function v107.Action() -- Line: 1207
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("ScienceBearXmas22");
    end;

    v106[1], v106[2], v106[3], v106[4], v106[5], v106[6], v106[7], v106[8], v106[9], v106[10], v106[11], v106[12], v106[13], v106[14], v106[15] = "Fantastic! Thanks to your effort, I believe I\'ll be able to get the lights working.", v107, {
    Text = "There they go!",

    Action = function() -- Line: 1214, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("ScienceBearXmas22");
    end
}, "With the Beesmas Lights working, they can occasionally spawn 🌟 Falling Beesmas Lights 🌟 as you gather!", "You can see where they\'re going to fall marked as glowing green disks.", "If you catch them, they\'ll convert pollen in your bag to honey, and give you a short x2 pollen boost!", {
    Text = "See, decorations aren\'t just for looks - they\'re great for productivity as well.",
    EndCutscene = true
}, "Now for the other task at hand.", "I\'ve managed to repair the [Red Drive], and I want you to take it.", "If you can find the other 3 [Drives], you\'ll be able to activate the Robo Bear.", "I\'ve done some research and have learned that a [White Drive] is for sale in Bee Bear\'s Catalogue.", "I\'ve also spoken to Dapper Bear, whose told me he\'s collected a [Blue Drive] during his travels.", "As far as the [Glitched Drive] goes... I suspect the Bee Bear might have a lead.", "I\'m very curious to find out what that robot\'s function is.", "Anyways, thank you for the help with the lights. Happy Honeydays!";
    v105.Say = v106;
    v95.Finish = v105;
    p92:AddOverrideEvent(v95);
end;

function v1.InitPolarBear(p114) -- Line: 1248
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p114:AddOverrideEvent({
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
                Flags = { "Polar BearXmas2022" }
            } },
        Start = {
            Say = { "I\'m just happy it\'s Winter." }
        },
        Options = {
            {
                Text = "Give Present to Polar Bear.",
                ActionTag = "GivePresentPolar BearXmas2022",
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
                        Flags = { "Polar BearXmas2022" }
                    } },

                Action = function(p115) -- Line: 1288, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p115);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p115, "Polar BearXmas2022");
                    PlayerTools.Alert(p115, "🎁 Polar Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 2
                        }, {
                            Category = "Eggs",
                            Type = "Oil",
                            Amount = 2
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
                    Say = {
                        "My cousin Bee Bear\'s been all about Beesmas for as long as I can remember.",
                        "I used to worry about his obsession. But I\'ve grown to accept it.",
                        "At the end of the day, he brings joy to tons of beekeepers.",
                        "I aim to do the same thing through my cooking. We aren\'t so different.",
                        "Anyways, let\'s see what you brought me!",
                        "...(krumple krumple)...",
                        "Oooh yeah! A cog-operated Blender!",
                        "Finally, a blender that\'s not taller than I am.",
                        "The one in the Badge Bearer\'s Guild is ridiculous.",
                        "Do you know how hard it\'s been to make soups and smoothies in that thing?",
                        "How many hours I\'ve spent wiping that thing down?",
                        "Well no more! This gift will change my life.",
                        "Now for your present! Some [Oil], [Gingerbread Bears]...",
                        "And the [Cast Iron Skillet] Ornament!",
                        "With this on the tree, you\'ll receive these boosts:",
                        "+25% Convert Rate",
                        "+25% Capacity in the Pumpkin Patch",
                        "And +10% White Field Capacity!",
                        "Well, good luck on the rest of your Bee Bear quests.",
                        "Happy honeydays!"
                    }
                }
            },
            {
                Text = "Talk to Polar Bear."
            }
        }
    });
    local v116 = {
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
            Name = "PolarBearXmas22",
            DisplayName = "Polar Bear\'s Beesmas Feast",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 500000
                }, {
                    Type = "Collect Items",
                    Item = "Pineapple",
                    Amount = 75
                }, {
                    Type = "Collect Items",
                    Item = "SunflowerSeed",
                    Amount = 75
                }, {
                    Type = "Collect Items",
                    Item = "Bitterberry",
                    Amount = 10
                }, {
                    Type = "Defeat Puffshrooms",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1000000
                }, {
                    Category = "Eggs",
                    Type = "SatisfyingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 50
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Xmas2022Tracker",
                    Amount = 1
                } },
            Expiration = Value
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

    v118[1], v118[2], v118[3], v118[4], v118[5], v118[6], v118[7], v118[8], v118[9], v118[10], v118[11], v118[12], v118[13], v118[14], v118[15] = "I\'m running behind on Beesmas big time.", "And everyone\'s depending on me for the most important part of all: the feast!", v119, "It\'s supposed to be the most special meal of the year!", "If I don\'t whip up something delicious, I\'ll never be able to live it down.", "With your help, I think we\'ll still be down for a delicious dinner.", {
    Text = "While I prepare the hors d\'oeuvres, you collect ingredients for the main course:",
    EndCutscene = true
}, "Collect 500,000 pollen from the Pumpkin Patch...", "Collect 75 Pineapples...", "Collect 75 Sunflower Seeds...", "Collect 10 Bitterberries...", "And defeat 10 Puffshrooms!", "Puffshrooms spawn around the map every 15 and 45 minutes past the hour.", "They can also spawn when you collect a Planter. Not always though.", "They\'re hard to find but trust me, their earthy umami flavor will be worth it.";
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

    function v128.Action() -- Line: 1476
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("PolarBearXmas22");
    end;

    v127[1], v127[2], v127[3], v127[4], v127[5], v127[6], v127[7], v127[8], v127[9], v127[10], v127[11], v127[12], v127[13], v127[14], v127[15], v127[16] = "Oh, finally! My hors d\'oeuvres have been done for ages. Now, for the main event...", v128, "...(sizzle)...", "Hmm, needs a little honey...", "...(dash dash)...", "...(stir)...", "No! Too much honey!", "...(splash splash)...", "...(chop)...", "You can\'t rush culinary perfection.", "...(stir)...", "...(stir stir)...", "...(chop)...(stir)...", {
    Text = "(ding!) All done!",

    Action = function() -- Line: 1493, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("PolarBearXmas22");
    end
}, "A big ol\' turkey and treat dinner made special for the Honeydays.", "Now that the Beesmas Feast is ready, you may sample it once every 90 minutes.";
    v127[17], v127[18], v127[19], v127[20], v127[21], v127[22] = "It will grant Bond to ALL your bees, and make them very happy!", "In addition, it\'ll give you a variety of treats, including [Bitterberries]!", "If you want larger servings, you\'ll need more Polar Power from completing my quests.", "The more Polar Power you have, the better your rewards from Beesmas Feast will be!", {
    Text = "Thanks for saving the day!",
    EndCutscene = true
}, "And a special thanks for humoring my eccentric cousin. Merry Beesmas!";
    v126.Say = v127;
    v116.Finish = v126;
    p114:AddOverrideEvent(v116);
end;

function v1.InitBuckoBee(p135) -- Line: 1517
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p135:AddOverrideEvent({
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
                Flags = { "Gifted Bucko BeeXmas2022" }
            } },
        Start = {
            Say = { "I\'m just happy it\'s Winter." }
        },
        Options = {
            {
                Text = "Give Present to Gifted Bucko Bee.",
                ActionTag = "GivePresentGifted Bucko BeeXmas2022",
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
                        Flags = { "Gifted Bucko BeeXmas2022" }
                    } },

                Action = function(p136) -- Line: 1555, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p136);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p136, "Gifted Bucko BeeXmas2022");
                    PlayerTools.Alert(p136, "🎁 Gifted Bucko Bee has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25
                        }, {
                            Category = "Eggs",
                            Type = "ComfortingVial",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "Micro-Converter",
                            Amount = 5,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "BlueExtract",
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

                        if ItemPackages.CanGive(v, Stats, p136) then
                            ItemPackages.Give(v, Stats, p136);
                        end;
                    end;
                end,

                Response = {
                    Say = { "Well, if it isn\'t the coolest beekeeper around!", "You bringing me a [Present] makes you even cooler.", "Let\'s see what it is...", "...(krumple krumple)...", "Well I\'ll be! An entire gallon of Comforting Nectar!", "No wonder that thing was so heavy.", "Soo... I happened to get you some Comforting Nectar as well..", "That\'s just part of my gift though, so this isn\'t too awkward.", "The most important part is the [Snowman Ornament]!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Blue Flower Field and Pine Tree Forest", "and +10% Blue Field Capacity!", "Thanks for the Nectar. Have a merry blue Beesmas!" }
                }
            },
            {
                Text = "Talk to Gifted Bucko Bee."
            }
        }
    });
    local v137 = {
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
            Name = "BuckoXmas22",
            DisplayName = "Bucko Bee\'s Snow Machine",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 50000000
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Comforting",
                    Amount = 28800
                }, {
                    Type = "Pop Bubbles",
                    Amount = 2000
                }, {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 250
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mechsquito",
                    Amount = 25
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000000
                }, {
                    Category = "Eggs",
                    Type = "RoboPass",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "ComfortingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlueExtract",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 50
                }, {
                    Category = "Eggs",
                    Type = "Xmas2022Tracker",
                    Amount = 1
                } },
            Expiration = Value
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

    v139[1], v139[2], v139[3], v139[4], v139[5], v139[6], v139[7], v139[8], v139[9], v139[10], v139[11], v139[12], v139[13] = "Winter is when Blue Bees truly excel.", "We crave the crisp, cool air. We thrive in the soothing snow.", "But sometimes winters are just a bit too mild for our liking.", v140, "With this Snow Machine, we\'ll be able to summon Snow Storms on command!", "Unfortunately, construction is still under way.", "If you and your swarm pitch in, we should have it operational in no time.", {
    Text = "Time to paint this Beesmas white and blue:",
    EndCutscene = true
}, "Collect 50,000,000 Blue Pollen...", "Collect 8 hours of Comforting Nectar...", "Pop 2,000 Bubbles...", "Use 250 [Snowflakes]...", "And defeat 25 Mechsquitos!";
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

    function v149.Action() -- Line: 1745
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BuckoXmas22");
    end;

    v148[1], v148[2], v148[3], v148[4], v148[5], v148[6], v148[7] = "Beautiful! The Snow Machine is just about ready to go.", v149, {
    Text = "It\'s online! Now that\'s cool.",

    Action = function() -- Line: 1751, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BuckoXmas22");
    end
}, "Using the Snow Machine, you\'ll be able to summon Snow Storms on command every 2 hours.", "Think of all those [Snowflakes]. I bet your friends will really appreciate it too.", {
    Text = "We here at the Blue HQ can\'t thank you enough.",
    EndCutscene = true
}, "Now it\'s time to enjoy our Blue Beesmas!";
    v147.Say = v148;
    v137.Finish = v147;
    p135:AddOverrideEvent(v137);
end;

function v1.InitOnett(p156) -- Line: 1773
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p156:AddOverrideEvent({
        ForceSkipMain = true,
        Type = "Dialogue",
        StartReqs = {
            {
                Negate = true,
                Type = "Have Flags",
                Flags = { "Xmas2022Boost" }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Xmas2022Boost" }
            } },
        Start = {
            ActionTag = "ReceiveXmas2022Boost",
            Say = {
                "Hello! It\'s me, the developer of Bee Swarm Simulator.",
                "A new year is upon us! Let\'s celebrate!!",
                "Celebrate while we can that is... cause the robots are taking over.",
                "Yeah. Humanity\'s reign is coming to a close. Machines are gonna replace us all!",
                "Even the bears aren\'t safe. The new Robo Bear can come up with endless quests lines.",
                "How can they compete? Soon AIs will probably make ROBLOX games too. We\'re all done for.",
                "That\'s why I\'m dressed like a robot. When they take over I\'ll try to blend in.",
                "I\'ll keep the memory of humanity\'s accomplishments alive for as long as I can.",
                "Anyways, thank you so much for playing Bee Swarm Simulator over this past year!",
                "The players are still sticking around almost 5 years in. That\'s incredible.",
                "So as a token of my appreciation, I\'d like to give you a few gifts:",
                "A [Present] you can exchange with an NPC of your choice for an Ornament,",
                "A [Star Jelly] which can transform a bee into a random Gifted Bee,",
                "A [Robo Pass], so you can attempt the new Robo Bear\'s Challenge whenever you\'re ready,",
                "And the [🎁 Honeyday Event buff]! Which grants x2 Pollen and Convert Amount for 48 hours.",
                "There\'s some other helpful stuff to be earned through the Beesmas quests too.",
                "Thanks again for playing, and have a very Happy New Year!"
            },
            Requirements = {
                {
                    Type = "Before Deadline",
                    Deadline = Value
                },
                {
                    Type = "Have Flags",
                    Negate = true,
                    Flags = { "Xmas2022Boost" }
                }
            },

            Action = function(p157) -- Line: 1841, Name: Action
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
                        Type = "SmoothDice",
                        Amount = 3
                    }, {
                        Category = "Eggs",
                        Type = "SatisfyingVial",
                        Amount = 1,
                        IgnoreCap = true
                    }, {
                        Category = "Eggs",
                        Type = "RoboPass",
                        Amount = 1,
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
                Flags = { "OnettXmas2022" }
            } },
        Start = {
            Say = { "3 months of Beesmas! Yipee." }
        },
        Options = {
            {
                Text = "Give Present to Onett.",
                ActionTag = "GivePresentOnettXmas2022",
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
                        Flags = { "OnettXmas2022" }
                    } },

                Action = function(p158) -- Line: 1924, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p158);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p158, "OnettXmas2022");
                    PlayerTools.Alert(p158, "🎁 Onett has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "RoboPass",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "MagicBean",
                            Amount = 1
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
                    Say = { "A [Present]! What a surprise!", "I bet you\'re giving this to me because you\'ve heard I give the best gifts back.", "That doesn\'t mean I don\'t appreciate it! Of course I do. Come on.", "Uhh... let\'s just continue.", "...(krumple krumple)...", "Wow!! A finger painting of Basic Bee! And there\'s Rascal Bee!", "They look like they\'re fighting a... is that an Armored Aphid?", "OH! A Cogmower! Of course.", "This is going straight on my refridgerator.", "My gift\'s handmade too, but not quite as impressive.", "It\'s the [Candy Cane Reindeer Ornament]!", "+25% Convert Rate", "+25% Capacity on the Mountain Top Field", "and +20% Pollen from Tools!", "I also got you an assortment of beans. No [Festive Bean] though...", "Anyways, good luck with Robo Bear.", "Thanks for the painting. Merry Beesmas!" }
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
            Name = "OnettXmas22",
            DisplayName = "Onett\'s Yard Art on The Lid",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 50000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Inspire",
                    Amount = 100
                }, {
                    Type = "Collect Items",
                    Item = "Cog",
                    Amount = 250
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCBeeRerolls",
                    Amount = 3,
                    Description = "Reroll Bees in Robo Bear\'s Challenge 3 times."
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCUpgradeRerolls",
                    Amount = 3,
                    Description = "Reroll Upgrades in Robo Bear\'s Challenge 3 times."
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCQuestRerolls",
                    Amount = 1,
                    Description = "Reroll Quests in Robo Bear\'s Challenge 1 time."
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCEpicUpgradesPurchased",
                    Amount = 1,
                    Description = "Purchase 1 Epic Upgrade in Robo Bear\'s Challenge."
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Golden Cogmower",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000000
                }, {
                    Category = "Eggs",
                    Type = "RoboPass",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "FestivePlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RefreshingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RedBalloon",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SuperSmoothie",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Xmas2022Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v160 = {};
    local v161 = {};
    local v162 = {
        Text = "I present to you: Bee Nativity - by Onett (Marker on Cardboard, 2020/2022 Revisited)",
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

    v161[1], v161[2], v161[3], v161[4], v161[5], v161[6], v161[7], v161[8], v161[9], v161[10], v161[11], v161[12], v161[13] = "Cogs. Machines. AI generated art.", "Where does it stop? Huh? What are the limits of creativity? The limits of soul?", "In my distress over these questions and.. many more...", "I\'ve returned to the classical visual arts. Searching for authentic human meaning, beyond mechanical replication.", v162, "Technology has ripped us from our human connotations...", "Robots, taking our jobs. Neural networks, drawing our logos and.. pictures of things...", "Robo Bear, invading our mountain with Mechsquitos and Cogmowers.", "In the center: an empty cradle. The innocent days of humanity\'s reign, lost.", "But is this really the end for us humans? And us bees, and bears or whoever else?", {
    Text = "Let\'s take a stand and fight back.",
    EndCutscene = true
}, "Basically, what I\'m trying to say is: You\'ll have to do Robo Bear\'s Challenge for my quest.", "If you do, I\'ll make this work of art a little less depressing. And a little more functional.";
    v160.Say = v161;
    v159.Start = v160;
    local v169 = {};
    local v170 = {};
    local v171 = {
        Text = "I think not. Could an AI create...",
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

    function v171.Action() -- Line: 2134
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("OnettXmas22");
    end;

    v170[1], v170[2], v170[3], v170[4], v170[5], v170[6], v170[7], v170[8], v170[9], v170[10], v170[11], v170[12], v170[13], v170[14], v170[15], v170[16] = "Procedurally generated challenges. What\'s next? AI game developers?", v171, {
    Text = "This? Something so symbolic? And multifaceted in meaning?",

    Action = function() -- Line: 2140, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("OnettXmas22");
    end
}, "Could a neural network draw a face so sloppy?", "Would a neural network have the audacity to put up something so incoherent and poorly executed", "For thousands of players to see? I really really hope not.", "Anyways, now that it\'s done, you can gander at this \"yard art\" once every 8 hours.", "When you do, it\'ll summon 3 temporary bees to join your swarm for 30 minutes.", "It\'ll also give you a variety of random gifts.", "And best of all, it\'ll summon a 🌟 Guiding Star 🌟 in a random field for you and your friends to use!", "Guiding Stars boost pollen and capacity for all players in the field.", "They usually go to fields you\'ve collected the least in, so they\'re a great way to catch up on your badges.", {
    Text = "Hope this helps you throughout this entire season!",
    EndCutscene = true
}, "Oh, but keep in mind:", "When you\'re doing Robo Bear\'s Challenge, stuff like Decorations and Ornaments are disabled.", "The bees they summon won\'t help you in the challenge. That\'s to keep it consistent throughout the year.";
    v170[17] = "With that said, Merry Beesmas! Hope you have fun and thanks for playing!";
    v169.Say = v170;
    v159.Finish = v169;
    p156:AddOverrideEvent(v159);
end;

function v1.InitRileyBee(p178) -- Line: 2173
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
                Flags = { "Gifted Riley BeeXmas2022" }
            } },
        Start = {
            Say = { "Bucko Bee better not use that Snow Machine! It\'s TOO DANG COLD!" }
        },
        Options = {
            {
                Text = "Give Present to Gifted Riley Bee.",
                ActionTag = "GivePresentGifted Riley BeeXmas2022",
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
                        Flags = { "Gifted Riley BeeXmas2022" }
                    } },

                Action = function(p179) -- Line: 2214, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p179);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p179, "Gifted Riley BeeXmas2022");
                    PlayerTools.Alert(p179, "🎁 Gifted Riley Bee has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "InvigoratingVial",
                            Amount = 1,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "RedBalloon",
                            Amount = 1,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "RedExtract",
                            Amount = 1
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
                    Say = { "WHAT! A GIFT? No way! Youuuuuuuu", "Well hand it over! Come on!", "...(krumple krumple)...", "Oh... my... gumdrops...", "A permanent Precise Mark! How did you get this??", "Did it just, like, fail to despawn?", "Man, I know some beekeepers who would DIE for one of these.", "This is going to raise the Red HQ straight to the top!", "I got you something too. Not quite as OP though.", "It\'s the [Electric Candle Ornament]!", "With that on the Beesmas Tree, you\'ll receive these boosts:", "+25% Convert Rate", "+25% Capacity in the Rose Field and Mushroom Field", "and +10% Pollen from Flames!", "Now let\'s get out there and heat up the Honeydays! RED ROCKS!" }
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
            Name = "RileyXmas22",
            DisplayName = "Riley Bee\'s Honeyday Candles",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 50000000
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Invigorating",
                    Amount = 28800
                }, {
                    Type = "Collect Items",
                    Item = "SoftWax",
                    Amount = 100
                }, {
                    Type = "Spawn Flames",
                    Amount = 1000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Fire Ant",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000000
                }, {
                    Category = "Eggs",
                    Type = "RoboPass",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "InvigoratingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RedExtract",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "RedBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Xmas2022Tracker",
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

    v182[1], v182[2], v182[3], v182[4], v182[5], v182[6], v182[7], v182[8], v182[9], v182[10], v182[11], v182[12], v182[13], v182[14] = "This is the worst Beesmas ever!", "It\'s so cold the Fire Bees can\'t even ignite the flowers.", "Demon Bee is threatening to return to the underworld.", "And Spicy Bee\'s engine is freezing up!", "The Blue Bees are trying to make it even WORSE with their Snow Machine!", "But there\'s still hope... if we can ignite the Honeyday Candles.", v183, "But we\'ll need your help!", {
    Text = "Hurry up, before we all freeze to death:",
    EndCutscene = true
}, "Collect 50,000,000 Red Pollen...", "Collect 8 hours of Invigorating Nectar...", "Collect 100 Soft Waxes...", "Spawn 1,000 Flames...", "And defeat 10 Fire Ants!";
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

    function v192.Action() -- Line: 2394
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("RileyXmas22");
    end;

    v191[1], v191[2], v191[3], v191[4], v191[5], v191[6], v191[7], v191[8], v191[9], v191[10], v191[11], v191[12] = "Hurry hurry hurry, light them up!", v192, {
    Text = "Yaaaaaaaaaaay! We\'re saved!",

    Action = function() -- Line: 2400, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("RileyXmas22");
    end
}, "With the Honeyday Candles lit, the Red Bees are back in action!", "Now every 4 hours, you can use it to recruit 3 temporary Red Bees for 30 minutes...", "And it\'ll also give you some Wax! Usually [Soft Wax], but sometimes rarer ones!", "Waxes can be used to upgrade a bee\'s Beequip.", "Beequips with higher potential are more likely to roll better stats.", "If you have a beequip with high potential and want to test your luck, test them out!", "To use a Wax, just drag it to the hive slot of the bee holding the Beequip you want to alter.", {
    Text = "It\'s pretty rad! Well, thanks for bringing warmth back to Beesmas.",
    EndCutscene = true
}, "Tell Bucko Bee the Snow Machine is powerless now! Happy Honeydays!";
    v190.Say = v191;
    v180.Finish = v190;
    p178:AddOverrideEvent(v180);
end;

function v1.InitDapperBear(p199) -- Line: 2426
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
                Flags = { "Dapper BearXmas2022" }
            } },
        Start = {
            Say = { "You\'re free to warm yourself up in my shop." }
        },
        Options = {
            {
                Text = "Give Present to Dapper Bear.",
                ActionTag = "GivePresentDapper BearXmas2022",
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
                        Flags = { "Dapper BearXmas2022" }
                    } },

                Action = function(p200) -- Line: 2463, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p200);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p200, "Dapper BearXmas2022");
                    PlayerTools.Alert(p200, "🎁 Dapper Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "TicketPlanter",
                            Amount = 1,
                            IgnoreCap = true
                        }, {
                            Category = "Beequip",
                            Type = "MotivatingNectar",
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

                        if ItemPackages.CanGive(v, Stats, p200) then
                            ItemPackages.Give(v, Stats, p200);
                        end;
                    end;
                end,

                Response = {
                    Say = { "Somehow I knew you\'d get something for me this year.", "We\'re on the same page. I\'ve been thinking about you too.", "I\'ll go ahead and open my gift now.", "...(krumple krumple)...", "Ah hah, a funky little Bumble Bee pin for my lapel!", "I don\'t usually like accessories as gifts - I prefer to pick my own", "But this one hits the right spot. Thank you!", "Now why don\'t you open mine? There\'s a few things in there:", "A [Ticket Planter], a vial of [Motivating Nectar]...", "And the [Potpourri Ornament].", "It\'s filled with flowers and leaves I grew in my Planters.", "The fragrance is pretty strong... but hey, smells like Beesmas.", "With this on the tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Dandelion Field", "And +5% Nectar.", "Hope you like it. I know I\'ll be flaunting this pin around for weeks.", "Thanks again, and Happy Honeydays." }
                }
            },
            {
                Text = "Talk to Dapper Bear."
            }
        }
    });
    local v201 = {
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
            Name = "DapperBearXmas22",
            DisplayName = "Dapper Bear\'s Samovar",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 1000000
                }, {
                    Type = "Collect Nectar",
                    Amount = 7200
                }, {
                    Type = "Collect Tokens",
                    Tag = "Planter",
                    Amount = 25,
                    DisplayAsFrom = "Planters"
                }, {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Rare",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2000000
                }, {
                    Category = "Eggs",
                    Type = "BlueDrive",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MotivatingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "Xmas2022Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v202 = {};
    local v203 = {};
    local v204 = {
        Text = "That dull looking thing out there is actually a Samovar.",
        DelayPresses = 1
    };
    local u205 = "CamDialoguePos";
    local u206 = nil;
    local u207 = "Samovar";
    local u208 = nil;
    local u209 = nil;

    function v204.Cutscene() -- Line: 10
        -- upvalues: u207 (copy), u206 (ref), u205 (ref), u208 (copy), u209 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u206 then
            u206 = "CameraTarget";
        end;

        local v210 = game.Workspace.Toys[u207]:FindFirstChild(u206);
        local Position = v210.Position;

        if not u205 then
            u205 = "CameraPos";
        end;

        local WorldPosition = v210:FindFirstChild(u205).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u208 or 1, u209 or 9999999999999);
    end;

    v203[1], v203[2], v203[3], v203[4], v203[5], v203[6], v203[7], v203[8], v203[9], v203[10], v203[11], v203[12], v203[13], v203[14], v203[15], v203[16] = "Beesmas again already? Boy, does time fly.", "Guess it\'s time to bring out my favorite winter treat...", v204, "With a bit of polishing up, it\'ll dish out potent spiced Nectar. Perfect for winter.", "And I know you beekeepers love Nectar. Nectar provides hefty boosts to the pollen collection of your swarm.", {
    Text = "I\'m a little busy at the moment though, gotta man the shop.",
    EndCutscene = true
}, "Think you and your bees could clean it up for me?", "If so, I\'ll make it worth your while.", "You see, I\'ve heard through the grapevine that a strange robot has appeared near the Rose Field.", "Don\'t get over there much myself.", "Well, I have something I think you could use to get that robot working.", "It\'s a [Blue Drive] I picked up at an electronics shop in Akihabara years back.", "If you get the Samovar working, the [Drive] is all yours.", "Collect 1,000,000 Blue Pollen...", "Collect 2 hours of Nectar...", "Collect 25 Tokens from Planters...";
    v203[17] = "And pop 1 Rare Puffshroom.";
    v202.Say = v203;
    v201.Start = v202;
    local v211 = {};
    local v212 = {};
    local v213 = {
        Text = "Let me tell you though, that [Drives] got nothing on this Samovar.",
        DelayPresses = 1
    };
    local u214 = "CamDialoguePos";
    local u215 = nil;
    local u216 = "Samovar";
    local u217 = nil;
    local u218 = nil;

    function v213.Cutscene() -- Line: 10
        -- upvalues: u216 (copy), u215 (ref), u214 (ref), u217 (copy), u218 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u215 then
            u215 = "CameraTarget";
        end;

        local v219 = game.Workspace.Toys[u216]:FindFirstChild(u215);
        local Position = v219.Position;

        if not u214 then
            u214 = "CameraPos";
        end;

        local WorldPosition = v219:FindFirstChild(u214).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u217 or 1, u218 or 9999999999999);
    end;

    function v213.Action() -- Line: 2659
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("DapperBearXmas22", "CamDialoguePos");
    end;

    v212[1], v212[2], v212[3], v212[4], v212[5], v212[6], v212[7], v212[8], v212[9], v212[10], v212[11], v212[12], v212[13], v212[14], v212[15], v212[16] = "That was fast! Guess you really want that [Drive].", v213, "...(scrub scrub)...", {
    Text = "Mmhmm. See, a Diamond Bee in the rough.",

    Action = function() -- Line: 2666, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("DapperBearXmas22", "CamDialoguePos");
    end
}, "As pretty as the day I thrifted it.", "Now that it\'s ready, you can use the Samovar once every 6 hours for some Nectar, Honeysuckles, and other rewards", "The Nectar you get will always be a random type, and starts at 1 hour.", "Each time you use it over the Winter event, the amount of Nectar goes up by 5 minutes (up to 4 hours).", "As the Samovar\'s brew gets stronger, you\'ll also get more Honeysuckles.", {
    Text = "Use it enough and you might be surprised how much joy it can bring you.",
    EndCutscene = true
}, "And as I promised, here\'s your [Blue Drive].", "As for the other 3 drives, well, your guess is as good as mine.", "But if I had to guess, I\'d say Science Bear might know more.", "Maybe that\'s just me profiling. Well, whatever.", "I hope you enjoy the Samovar, and savor this time of year.", "Happy Honeydays! Stay warm out there.";
    v211.Say = v212;
    v201.Finish = v211;
    p199:AddOverrideEvent(v201);
end;

function v1.InitStickBug(p220) -- Line: 2705
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p220:AddOverrideEvent({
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
                Flags = { "Stick BugXmas2022" }
            } },
        Start = {
            Say = { "You beekeepers are funny with your seasonal traditions." }
        },
        Options = {
            {
                Text = "Give Present to Stick Bug.",
                ActionTag = "GivePresentStick BugXmas2022",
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
                        Flags = { "Stick BugXmas2022" }
                    } },

                Action = function(p221) -- Line: 2744, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p221);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p221, "Stick BugXmas2022");
                    PlayerTools.Alert(p221, "🎁 Stick Bug has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "TropicalDrink",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "RoboPass",
                            Amount = 1,
                            IgnoreCap = true
                        }, {
                            Category = "Ornament",
                            Type = "Partridge In A Stick Bug"
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p221) then
                            ItemPackages.Give(v, Stats, p221);
                        end;
                    end;

                    local StickBugChallenge = require(game.ServerStorage.StickBugChallenge);

                    if StickBugChallenge.IsRunning() then
                        return;
                    end;

                    local v222 = require(game.ServerStorage.PlayerTools).CheckStatReqs(p221, { {
                            Type = "Completed Quests",
                            Quests = { "StickBugXmas22" }
                        } }) and {
                        Festive = true
                    } or nil;
                    StickBugChallenge.Run(p221, v222);
                end,

                Response = {
                    Say = { "Fun to watch though. The nymphs get a kick out of it as well.", "Ok, let\'s see what you\'ve brought me.", "...(krumple krumple)...", "Ah hah, clever! A [Robo Pass]!", "I guess it would be pretty cool to see how my nymphs and I fair against those wacky robots.", "But I unfortunately can\'t accept. The Robo Bear and I have an arrangement.", "Can\'t attack each other. Only you lucky beekeepers.", "It\'s the thought that counts, though. Thanks flesh bug.", "You keep that [Robo Pass], and take this as well:", "The [Partridge In A Stick Bug Ornament].", "With that on the tree, you\'ll receive the following buffs:", "+25% Convert Rate...", "+25% Capacity on the Cactus Field and Pepper Patch...", "And +5% Pollen.", "Put that up on the tree quick so we can have some fun." }
                }
            },
            {
                Text = "Talk to Stick Bug."
            }
        }
    });
    local v224 = {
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
            Name = "StickBugXmas22",
            DisplayName = "Stick Bug\'s Nymph Hats",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Stick Bug",
                    Amount = 250,
                    DisplayAsFrom = "Stick Bug"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Defense Totem",
                    Amount = 200,
                    DisplayAsFrom = "Stick Bug Defense Totems"
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Cogmower",
                    Amount = 100
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Cogturret",
                    Amount = 75
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mega Mechsquito",
                    Amount = 50
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000000000
                }, {
                    Category = "Eggs",
                    Type = "Turpentine",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoboPass",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "InvigoratingVial",
                    Amount = 2,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "LoadedDice",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Xmas2022Tracker",
                    Amount = 1
                } },

            OnComplete = function(u223) -- Line: 2905, Name: OnComplete
                task.spawn(function() -- Line: 2906
                    -- upvalues: u223 (copy)
                    task.wait(2);

                    if not require(game.ServerStorage.PlayerTools).IsActive(u223) then
                        return;
                    end;

                    local StickBugChallenge = require(game.ServerStorage.StickBugChallenge);

                    if StickBugChallenge.IsRunning() then
                        return;
                    end;

                    StickBugChallenge.Run(u223, {
                        Festive = true
                    });
                end);
            end,

            Expiration = Value
        }
    };
    local v225 = {};
    local v226 = {};
    local v227 = {
        Text = "The Stick Nymphs have got a bit of a bullying problem.",
        DelayPresses = 1
    };
    local u228 = nil;
    local u229 = nil;
    local u230 = "Festive Nymphs";
    local u231 = nil;
    local u232 = nil;

    function v227.Cutscene() -- Line: 10
        -- upvalues: u230 (copy), u229 (ref), u228 (ref), u231 (copy), u232 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u229 then
            u229 = "CameraTarget";
        end;

        local v233 = game.Workspace.Toys[u230]:FindFirstChild(u229);
        local Position = v233.Position;

        if not u228 then
            u228 = "CameraPos";
        end;

        local WorldPosition = v233:FindFirstChild(u228).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u231 or 1, u232 or 9999999999999);
    end;

    v226[1], v226[2], v226[3], v226[4], v226[5], v226[6] = "Hey there flesh-bug.", "I\'ve got a favor to ask of you.", v227, "Robo Bear\'s lackeys took their festive hats. Really killed their vibe.", {
    Text = "Robo Bear and I have an arrangement. I can\'t teach them a lesson myself.",
    EndCutscene = true
}, "But you can. Gotta love loopholes.";
    v225.Say = v226;
    v224.Start = v225;
    local v234 = {};
    local v235 = {};
    local v236 = {
        Text = "Here you go little twigs - the flesh bug got your hats back.",
        DelayPresses = 1
    };
    local u237 = nil;
    local u238 = nil;
    local u239 = "Festive Nymphs";
    local u240 = nil;
    local u241 = nil;

    function v236.Cutscene() -- Line: 10
        -- upvalues: u239 (copy), u238 (ref), u237 (ref), u240 (copy), u241 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u238 then
            u238 = "CameraTarget";
        end;

        local v242 = game.Workspace.Toys[u239]:FindFirstChild(u238);
        local Position = v242.Position;

        if not u237 then
            u237 = "CameraPos";
        end;

        local WorldPosition = v242:FindFirstChild(u237).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u240 or 1, u241 or 9999999999999);
    end;

    function v236.Action() -- Line: 2952
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("StickBugXmas22");
    end;

    v235[1], v235[2], v235[3], v235[4], v235[5], v235[6], v235[7], v235[8] = "Heh. That was brutal.", v236, {
    Text = "There. Happy?",

    Action = function() -- Line: 2959, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("StickBugXmas22");
    end
}, "Now that the Stick Nymphs have hats, Festive Nymphs may spawn during challenges you start with me.", "Festive Nymphs give improved loot, and grant a stack of \"Festive Nymph Blessing\" when you defeat them.", "That blessing gives bonus Capacity, Instant Bee Gather Conversion, Honey Per Pollen, and Bee Attack.", "It stacks up to 250 times and lasts 8 hours. Should be a nice boost to your hive.", {
    Text = "Seems like the Nymphs are raring to go. How about we test their new hats out.",
    EndCutscene = true
};
    v234.Say = v235;
    v224.Finish = v234;
    p220:AddOverrideEvent(v224);
end;

function v1.InitRoboBearOptions(p243, p244) -- Line: 2984
    -- upvalues: Value (copy)
    p243:AddOverrideEvent({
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
                Flags = { "Robo BearXmas2022" }
            }
        },
        Start = {
            Say = { "(click click click click click)" }
        },
        Options = {
            {
                Text = "Give Present to Robo Bear.",
                ActionTag = "GivePresentRobo BearXmas2022",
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
                        Flags = { "Robo BearXmas2022" }
                    } },

                Action = function(p245) -- Line: 3028, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p245);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p245, "Robo BearXmas2022");
                    PlayerTools.Alert(p245, "🎁 Robo Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "HardWax",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "AntPass",
                            Amount = 1,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "RoboPass",
                            Amount = 1,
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

                        if ItemPackages.CanGive(v, Stats, p245) then
                            ItemPackages.Give(v, Stats, p245);
                        end;
                    end;
                end,

                Response = {
                    Say = { "CHARITABLE GIFT DETECTED", "I did not foresee this event occuring!", ">> Commencing Unwrapping Sequence", "...(krumple krumple)...", "It appears I\'ve been gifted a [Yellow Drive]!", "These are unfortunately incompatible with my motherboard.", "But I acknowledge and appreciate this gesture of camaraderie.", "In return, I will grant you this:", "The [Digital Pet Ornament]!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+10% Capacity", "+25% Capacity in the Spider Field", "+10% Pollen from Event Bee Abilities", "And +5% Pollen from Duped Abilities!", "Thank you generous beekeeper. Enjoy your April!" }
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

                Action = function(p246) -- Line: 3095, Name: Action
                    if not require(game.ServerStorage.PlayerTools).GetStats(p246) then
                        return;
                    end;

                    local PlayerTools = require(game.ServerStorage.PlayerTools);

                    if PlayerTools.CheckStatReqs(p246, { {
                            Type = "During Robo Bear Challenge"
                        } }) then
                        return;
                    end;

                    require(game.ReplicatedStorage.ItemPackages);
                    local v247 = {
                        Category = "Eggs",
                        Type = "RoboPass",
                        Amount = 1
                    };

                    if not PlayerTools.HasItem(p246, v247) then
                        return;
                    end;

                    PlayerTools.TakeItem(p246, v247);
                    require(game.ServerStorage.RoboBearChallenge).RunForPlayer(p246);
                end,

                Response = {
                    Say = { "> INITIATING Challenge-Type: ROBO BEAR", "> 3.. 2.. 1.. *BEEEEEEEEEEP*" }
                }
            },
            {
                Text = "Explain the rules.",
                Response = {
                    Say = p244
                }
            }
        }
    });
end;

function v1.InitRoboBearQuest(p248, p249) -- Line: 3159
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local v250 = {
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
                Quest = "RoboBearXmas22",
                Negate = true
            }
        },
        Quest = {
            Name = "RoboBearXmas22",
            DisplayName = "Robo Bear\'s Party Cake",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Goo",
                    Amount = 524288
                }, {
                    Type = "Collect Goo",
                    Zone = "Rose Field",
                    Amount = 131072
                }, {
                    Type = "Collect Goo",
                    Zone = "Sunflower Field",
                    Amount = 65536
                }, {
                    Type = "Collect Tokens",
                    Tag = "Puffshroom",
                    Amount = 128,
                    DisplayAsFrom = "Puffshrooms"
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ant",
                    Amount = 64
                }, {
                    Type = "Collect Tokens",
                    Tag = "Leaves",
                    Amount = 32,
                    DisplayAsFrom = true
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCUpgradesPurchased",
                    Amount = 16,
                    Description = "Purchase 16 Upgrades in Robo Bear\'s Challenge."
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Cogmower",
                    Amount = 8
                }, {
                    Type = "Collect Items",
                    Item = "FieldDice",
                    Amount = 8
                }, {
                    Type = "Collect Items",
                    Item = "JellyBeans",
                    Amount = 2
                }, {
                    Type = "Collect Items",
                    Item = "HardWax",
                    Amount = 4
                }, {
                    Type = "Collect Items",
                    Item = "GingerbreadBear",
                    Amount = 4
                }, {
                    Type = "Collect Items",
                    Item = "Glitter",
                    Amount = 2
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2097152
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 32
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 8
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 4
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 4,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 2,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "WhiteBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoboPass",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Xmas2022Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v251 = {};
    local v252 = {};
    local v253 = {
        Text = "For that reason, I have begun assembling the foundations for a Robo Party Cake.",
        DelayPresses = 1
    };
    local u254 = nil;
    local u255 = nil;
    local u256 = "Robo Party Cake";
    local u257 = nil;
    local u258 = nil;

    function v253.Cutscene() -- Line: 10
        -- upvalues: u256 (copy), u255 (ref), u254 (ref), u257 (copy), u258 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u255 then
            u255 = "CameraTarget";
        end;

        local v259 = game.Workspace.Toys[u256]:FindFirstChild(u255);
        local Position = v259.Position;

        if not u254 then
            u254 = "CameraPos";
        end;

        local WorldPosition = v259:FindFirstChild(u254).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u257 or 1, u258 or 9999999999999);
    end;

    v252[1], v252[2], v252[3], v252[4], v252[5], v252[6], v252[7], v252[8], v252[9], v252[10], v252[11], v252[12], v252[13] = "*BEEP* *BOOP* *BEEP BEEP*", ">> Commencing Anniversary Celebratory Sequence", "Dear User, I am pleased to inform you that this game, Bee Swarm Simulator,", "Is now over 5 years old!", v253, "As you may be able to deduce, the cake has not finished loading.", "I require your assistance to assemble the remainder.", "If you complete the cake, you\'ll be able to host Robo Parties", "And surprise the entire server with a celebratory robot invasion!", {
    Text = "One moment please.",
    EndCutscene = true
}, ">> UPLOADING QUEST TO USER\'S QUEST MENU", ">> UPLOAD COMPLETE", "Good Luck!";
    v251.Say = v252;
    v250.Start = v251;
    local v260 = {};
    local v261 = {};
    local v262 = {
        Text = ">> UPLOADING CAKE PARTS TO SCAFFOLDING",
        DelayPresses = 1
    };
    local u263 = nil;
    local u264 = nil;
    local u265 = "Robo Party Cake";
    local u266 = nil;
    local u267 = nil;

    function v262.Cutscene() -- Line: 10
        -- upvalues: u265 (copy), u264 (ref), u263 (ref), u266 (copy), u267 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u264 then
            u264 = "CameraTarget";
        end;

        local v268 = game.Workspace.Toys[u265]:FindFirstChild(u264);
        local Position = v268.Position;

        if not u263 then
            u263 = "CameraPos";
        end;

        local WorldPosition = v268:FindFirstChild(u263).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u266 or 1, u267 or 9999999999999);
    end;

    function v262.Action() -- Line: 3254
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("RoboBearXmas22");
    end;

    v261[1], v261[2], v261[3], v261[4], v261[5], v261[6], v261[7], v261[8], v261[9], v261[10], v261[11], v261[12], v261[13], v261[14], v261[15], v261[16] = "*BEEP* *BOOP* *BEEP BEEP*", "QUEST COMPLETION DETECTED", "Good work User!", "We\'re now able to assemble the remaining elements of the Robo Party Cake", v262, "...", {
    Text = ">> CAKE ASSEMBLED! READY TO PARTY",

    Action = function() -- Line: 3261, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("RoboBearXmas22");
    end
}, "Now that this delicious cake is complete, you can initiate a Robo Party once every 3 hours.", "When you do, an assortment of Party Robots will spawn all over the map.", "You and the rest of the players in the server will have 3 minutes to defeat them.", "Defeating Party Robots can grant items and [Robo Party Blessing].", "Defeating all the robots grants bonus rewards and blessing, and ranks up your cake!", "But failing to defeat all the robots in 3 mins ranks your cake down : (", "The higher the rank, the stronger the robots, and the better your rewards.", {
    Text = "Work together with other players to complete your Robo Parties.",
    EndCutscene = true
}, "Teamwork is optimal for maximizing jubilation, and benefits everyone.";
    v261[17] = "Happy Anniversary! And Good Luck!";
    v260.Say = v261;
    v250.Finish = v260;
    p248:AddOverrideEvent(v250);
end;

function v1.InitSpiritBear(p269) -- Line: 3285
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p269:AddOverrideEvent({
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
                Flags = { "Spirit BearXmas2022" }
            } },
        Start = {
            Say = { "Mmmm...mhmm...(she\'s murmuring to herself with her eyes close)..." }
        },
        Options = {
            {
                Text = "Give Present to Spirit Bear.",
                ActionTag = "GivePresentSpirit BearXmas2022",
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
                        Flags = { "Spirit BearXmas2022" }
                    } },

                Action = function(p270) -- Line: 3326, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p270);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p270, "Spirit BearXmas2022");
                    PlayerTools.Alert(p270, "🎁 Spirit Bear has given you some gifts! 🎁", "Festive");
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

                        if ItemPackages.CanGive(v, Stats, p270) then
                            ItemPackages.Give(v, Stats, p270);
                        end;
                    end;

                    require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
                    require(game.ServerStorage.GameEffectsServer).Run({
                        Type = "WindySwarm",
                        Field = "Dandelion Field",
                        Count = 1,
                        Level = 8
                    });
                    task.spawn(function() -- Line: 3370
                        task.wait(2);
                        local WindShrine = require(game.ServerStorage.WindShrine);
                        WindShrine.PlaySound(1);
                        WindShrine.BlowChimes();
                    end);
                end,

                Response = {
                    Say = {
                        "Mmmmmhm...",
                        "Lots of robots around all of a sudden.",
                        "Making a lot of noise.",
                        "...",
                        "Whenever they walk around, I swear",
                        "Sounds like an elephant falling down escalator.",
                        "Not a very considerate sound, hm?",
                        "...",
                        "And my ears aren\'t even that good.",
                        "Mmmhm.... No good.",
                        "I\'ve never been a huge fan of machines.",
                        "I don\'t like how they move so sharply,",
                        "So abruptly, yet so precisely.",
                        "There\'s no flow to it.",
                        "It\'s a type of cold, calculated movement that could break your bones",
                        "without even realizing it!",
                        "Imagine getting your fingers pinched in one of those cogs.",
                        "Oooh, sends a shiver down my spine.",
                        "And the noises! Achk. Just as sharp! Just as sudden!",
                        "The types of noises that, sure, may be found in nature",
                        "But only on rare occasions. Usually dangerous ones.",
                        "Earthquakes. Thunderstorms.",
                        "The culminated cries of accumulated forces.",
                        "Not birdsong! Not background noise!",
                        "...",
                        "I\'m whining. I\'ll stop.",
                        "Anyways, what brings you up here?",
                        "What\'s that behind your back? Is it what I think it is?",
                        "A [Present] for me!",
                        "I was beginning to think you forgot.",
                        "Silly me!",
                        "Will you open it for Spirit Bear?",
                        "...(krumple krumple)...",
                        "Ooooo! What I it?",
                        "...A bracelet?",
                        "No, no. Oooh I see!",
                        "A sleeping eye mask, shaped like a cloud!",
                        "How precious! Oh, and so soft!",
                        "As if I didn\'t sleep enough already, heheh.",
                        "Thank you, dear. Very thoughtful of you.",
                        "I\'ll test it out as soon as you take off.",
                        "...",
                        "Oh, but you can\'t leave empty handed.",
                        "I prepared a small basket of gifts for you",
                        "Including the [Memory Match Ornament]!",
                        "The one I won myself in a Memory Match tournament back in...",
                        "Some time a long time ago, don\'t remember exactly. It says on the ornament.",
                        "With that on the tree, you\'ll receive these boosts:",
                        "+25% Convert Rate",
                        "+25% Capacity in the Stump Field",
                        "And +500% Pollen!",
                        "...",
                        "No, that can\'t be right. Sorry.",
                        "Let me check.",
                        "...",
                        "Ah.",
                        "It\'s +5% Pollen from Bee Abilities. Still useful.",
                        "(Yawn)",
                        "Enjoy! Now, if you\'ll excuse me...",
                        "I\'d like to try this mask out."
                    }
                }
            },
            {
                Text = "Talk to Spirit Bear."
            }
        }
    });
    local v272 = {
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
            Name = "SpiritBearXmas22",
            DisplayName = "Spirit Bear\'s Galentine\'s Shrine",
            Theme = "Xmas",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 220000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Rose Field",
                    Amount = 80000000
                },
                {
                    Type = "Collect Goo",
                    Color = "White",
                    Amount = 4400000
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 21600
                },
                {
                    Type = "Collect Items",
                    Item = "MoonCharm",
                    Amount = 220
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Collect White Pollen",
                    Amount = 10
                },
                {
                    Type = "Pick Bees In RBC",
                    Rarity = "Rare",
                    Amount = 10
                },
                {
                    Type = "Pick Bees In RBC",
                    Rarity = "Epic",
                    Amount = 10
                },
                {
                    Type = "Pick Bees In RBC",
                    Rarity = "Legendary",
                    Amount = 10
                },
                {
                    Type = "Use Items",
                    Item = "RedDrive",
                    Amount = 4
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Leaves",
                    Amount = 80,
                    DisplayAsFrom = true
                },
                {
                    Type = "Match Pairs",
                    Amount = 50
                },
                {
                    Type = "Share Jelly Beans",
                    Amount = 80
                },
                {
                    Type = "Donate To Wind Shrine",
                    Item = "SoftWax",
                    Amount = 40
                },
                {
                    Type = "Donate To Wind Shrine",
                    Item = "RedExtract",
                    Amount = 10
                },
                {
                    Type = "Donate To Wind Shrine",
                    Item = "HardWax",
                    Amount = 4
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
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Strawberry",
                    Amount = 1000
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "RoboPass",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "NightBell",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "FestivePlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Xmas2022Tracker",
                    Amount = 1
                } },

            OnComplete = function(p271) -- Line: 3542, Name: OnComplete
                require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
            end,

            Expiration = Value
        }
    };
    local v273 = {};
    local v274 = { "Hmm... Is it really still Beesmas?", "It seems to last longer each year.", "What? Don\'t get me wrong! I adore Beesmas, truly!", "It\'s the 🎵 muh-most wonderful time... of the year 🎵, after all!", "But it\'s still just one of the times of the year, mhm.", "And that\'s what makes it special. The fact that it comes and goes.", "Honeydays of all sorts speckle our years with distinctive moments of delight.", "These traditions create a magical and familiar rhythm, which accents the natural song of the seasons.", "They bring us joy and give us respite. They anchor us to the past, while keeping us looking foward to the future.", "You can\'t fight the rhythm, dear! Don\'t swim against a current. Never spit into the wind.", "What I mean to say is, well, Beesmas is just one act, and the show must go on!", "(She reaches into her belt bag)", "...", "(She tosses heart shaped confetti into the air)", "🎵 Love is in the air! 🎵", "Heheh! Do you feel it?" };
    local v275 = {
        Text = "Each Galentine\'s Day, I decorate the Wind Shrine with lovely hearts and bows.",
        DelayPresses = 1
    };
    local u276 = nil;
    local u277 = nil;
    local u278 = "Galentines Shrine";
    local u279 = nil;
    local u280 = nil;

    function v275.Cutscene() -- Line: 10
        -- upvalues: u278 (copy), u277 (ref), u276 (ref), u279 (copy), u280 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u277 then
            u277 = "CameraTarget";
        end;

        local v281 = game.Workspace.Toys[u278]:FindFirstChild(u277);
        local Position = v281.Position;

        if not u276 then
            u276 = "CameraPos";
        end;

        local WorldPosition = v281:FindFirstChild(u276).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u279 or 1, u280 or 9999999999999);
    end;

    v274[17], v274[18], v274[19], v274[20], v274[21], v274[22], v274[23], v274[24], v274[25], v274[26], v274[27], v274[28], v274[29], v274[30], v274[31], v274[32] = "(Cough)", "🎵 It\'s the tiiime of the seeeason for loviiing!🎵 ", "Ok ok, enough singing. You\'re frightening the bees again, Spirit Bear.", "And don\'t worry, dear. I\'m not asking you out on a date.", "But I do need your help.", "You see, one of my most cherished Honeydays is nearly here...", "Galentine\'s Day! A special day which commemorates love, and how it moves us all like a swift breeze!", "No, not Valentine\'s Day, dear. GALEntines. Gale is another word for wind.", v275, "But old Spirit Bear is just not feeling up to it this year. Booo!", "Without the Galentine\'s Day decorations, theres nothing to balance out all this", "(She waves her Petal Wand around)", "All this Beesmas. We need those hearts on the Shrine, dear. It\'s imperative.", "...", "What\'s wrong? Your bees don\'t want Beesmas to end?", "Oh, I know, sweethearts, I know. We all wish the magic could last forever!";
    v274[33], v274[34], v274[35], v274[36], v274[37], v274[38], v274[39], v274[40], v274[41], v274[42], v274[43], v274[44], v274[45], v274[46], v274[47], v274[48] = "But Galentine\'s Day is a whole other type of magic - and just as fun!", "The magic of loooove!", "Yes yes I know. Love isn\'t as much fun as toys and gifts.", "But Spirit Bear likes what she likes, and every year she likes seeing a dolled up Wind Shrine on Galentine\'s Day.", "Frankly, I don\'t care about the winds of love. Took down my sails ages ago (although I got good use out of them).", "But I do very much care about keeping things pretty around here.", "...", {
    Text = "Tell you what, if you decorate the Wind Shrine, I\'ll give you something special.",
    EndCutscene = true
}, "My Winter Memory Match membership info! Heheh.", "You can\'t play Winter Memory Match without a membership, and you can\'t get new ones! I\'m grandfathered in.", "Winter Memory Match is a true delight. The prizes are outstanding, from my experience.", "If you want to play Winter Memory Match, all you need to do is liven up that Shrine.", "Hearts and bows, and a fresh coat of paint. It\'ll be just lovely!", "(Cough)", "Excuse me, dear. I\'m not feeling so well.", "I\'m not sick. When you get to my age some days are just coughing days.";
    v274[49], v274[50], v274[51], v274[52], v274[53], v274[54], v274[55], v274[56], v274[57] = "...", "You wouldn\'t subject an old coughing bear to the fumes of Galentine\'s Day paint, though, would you?", "I didn\'t think so. Oooh, you\'re a real sweetheart.", "So go on now! Go make the Shrine pretty for Spirit Bear!", "And who knows, maybe the Galentine\'s Shrine will help you find a little sweetheart of your own!", "Heheh. Oh, I\'m just teasing you.", "No room for romance in the busy life of a honeymaker. Isn\'t that right?", "(Cough)", "Ach.";
    v273.Say = v274;
    v272.Start = v273;
    local v282 = {};
    local v283 = { "(Yawn)", "Well noone told me about her-", "(Grunt)", "Oh, it\'s you! I\'m feeling much better.", "The coughing, I mean. Just had to drink more water.", "The cool winter air is just a bit too dry. Mmhmm.", "Ahhh, but Beesmas makes it all worth it.", "I do imagine that back in the day, we must have begun celebrating just for that reason", "The winter is so miserable! Short, dark days. Dry air, chilling us to our bones.", "We needed those festivals to get us through!", "...", "Yes, Beesmas is a true delight. I hope it never ends.", "...", "What\'s that? Galentine\'s Day?", "No, dear. It\'s Beesmas now. Galentine\'s Day isn\'t until February.", "What? Really? April???" };
    local v284 = {
        Text = "Let\'s take a look then.",
        DelayPresses = 1
    };
    local u285 = nil;
    local u286 = nil;
    local u287 = "Galentines Shrine";
    local u288 = nil;
    local u289 = nil;

    function v284.Cutscene() -- Line: 10
        -- upvalues: u287 (copy), u286 (ref), u285 (ref), u288 (copy), u289 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u286 then
            u286 = "CameraTarget";
        end;

        local v290 = game.Workspace.Toys[u287]:FindFirstChild(u286);
        local Position = v290.Position;

        if not u285 then
            u285 = "CameraPos";
        end;

        local WorldPosition = v290:FindFirstChild(u285).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u288 or 1, u289 or 9999999999999);
    end;

    function v284.Action() -- Line: 3713
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("SpiritBearXmas22");
    end;

    v283[17], v283[18], v283[19], v283[20], v283[21], v283[22], v283[23], v283[24], v283[25], v283[26], v283[27], v283[28], v283[29], v283[30], v283[31], v283[32] = "Oh! Where did the time go?", "Oh, but does Beesmas really have to end?", "Who says the festive magic can\'t last all year long?", "Huh? I said that?", "Don\'t put words in my mouth, dear.", "Although, now that I hear you say them, they do make some sense.", "Well then, if it\'s nearly Galentine\'s Day, we\'ll need to decorate the Wind Shrine.", "Oh! You\'ve done it already? Taking initiative yourself, how refreshing!", v284, {
    Text = "How lovely! Much nicer than when I do it myself.",

    Action = function() -- Line: 3719, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("SpiritBearXmas22");
    end
}, "You perfectly captured the essense of being lovestuck by Cupid\'s gale.", "Are you really sure you haven\'t been bitten by a love bug yourself? Heheh.", "(Yawn)", "Well, thank you for dolling up the Shrine!", "I\'ll be admiring it all Galentine\'s Day. So long, dear!", "...";
    v283[33], v283[34], v283[35], v283[36], v283[37], v283[38], v283[39], v283[40], v283[41], v283[42], v283[43], v283[44], v283[45], v283[46], v283[47], v283[48] = "What\'s that? You want to know what the decorations do?", "They inspire lovey dovey feelings when you look at them, that\'s all.", {
    Text = "What did you expect? They\'re just decorations.",
    EndCutscene = true
}, "Although, there is an old wive\'s tale about donating [Strawberries] to the Galentine\'s Shrine.", "Apparently it can bring true love. Just a silly superstition, unless...", "...", "Well, goodbye now!", "...", "Huh? My Winter Memory Match password?", "Like I would ever tell you.", "Oh?", "Oh, did I tell you I would tell you my password if you decorated the Shrine?", "That does sound a bit like something I would say...", "Eh... Why not. But keep it a secret!", "(She leans over and whispers the login credential in your ear)", "Wait... wait no. That\'s my online banking info.";
    v283[49], v283[50], v283[51], v283[52], v283[53], v283[54], v283[55], v283[56], v283[57], v283[58] = "Or was it? No, that wasn\'t it.", "Hold on a moment, dear.", "(She searches through her Petal Belt)", "(She pulls out a folded piece of paper)", "This must be it.", "Hmm... yes, yes. This is my Winter Memory Match info.", "(She leans over and whispers the login credential in your ear)", "Got it? Good!", "You can find the Winter Memory Match near Honey Bee.", "Go collect [Snowflakes] to play and give it a try!";
    v282.Say = v283;
    v272.Finish = v282;
    p269:AddOverrideEvent(v272);
end;

function v1.InitGummyBear(p291) -- Line: 3840
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local u292 = { {
            Type = "Completed Quests",
            Quests = { "GummyBearXmas22" }
        } };

    local function tpPlayerBack(p293) -- Line: 3853
        local Character = p293.Character;

        if not Character then
            return;
        end;

        local SpawnPos = p293:WaitForChild("SpawnPos", 1);

        if SpawnPos and SpawnPos.Value.p.Y > -1000 then
            Character:MoveTo(SpawnPos.Value.Position);

            return;
        end;

        Character:MoveTo(workspace.SpawnLocation.Position + Vector3.new(0, 5, 0));
    end;

    p291:AddOverrideEvent({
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
                Flags = { "Gummy BearXmas2022" }
            } },
        Start = {
            Say = { "A beekeeper approaches, Gummy Bee!" }
        },
        Options = {
            {
                Text = "Give Present to Gummy Bear.",
                ActionTag = "GivePresentGummy BearXmas2022",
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
                        Flags = { "Gummy BearXmas2022" }
                    } },

                Action = function(p294) -- Line: 3908, Name: Action
                    -- upvalues: u292 (copy)
                    local PlayerTools = require(game.ServerStorage.PlayerTools);

                    if not PlayerTools.CheckStatReqs(p294, u292) then
                        return;
                    end;

                    local Stats = PlayerTools.GetStats(p294);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p294, "Gummy BearXmas2022");
                    PlayerTools.Alert(p294, "🎁 Gummy Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Gumdrops",
                            Amount = 1000,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "Neonberry",
                            Amount = 50,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "CausticWax",
                            Amount = 1,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "RoboPass",
                            Amount = 1,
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

                        if ItemPackages.CanGive(v, Stats, p294) then
                            ItemPackages.Give(v, Stats, p294);
                        end;
                    end;
                end,

                Response = {
                    Say = function() -- Line: 3948, Name: Say
                        -- upvalues: u292 (copy)
                        return require(game.ReplicatedStorage.ClientStatTools).CheckReqs(u292) and { "All seasonal customs of you beekeepers will soon be replaced.", "A sweet, gooey-culture will envelope ALL seasons in time!", "Beesmas? NOPE! Halloween? DENIED! President\'s day? President\'s NO WAY! HAH!", "Every day will be Gummy Day. And all will know eternal sweetness.", "But I will accept your [Present], Gummy Soldier. For now...", "...(krumple krumple)...", "Yes... YES! A 3lb Gummy Worm. This is satisfactory.", "Gummy Bee and I shall absorb it with haste to enhance our powers.", "Or perhaps I\'ll launch it out my Gummy Cannon!", "RAIN A WRATH OF WORMS UPON MY FOES! Yes, many delicious options.", "Now take this: The [Gummy Globe Ornament]!", "With that ornament on the pathetic tree of Beesmas, you\'ll receive the following boosts:", "+10% Capacity", "+25% Coconut Field Capacity", "+1% Super-Crit Chance", "And +10% GOO!", "USE IT WELL!" } or { "A box wrapped in colorful paper... a gift?", "You believe you\'re worthy of exchanging gifts with US? HAH", "We do not accept trifles from meager meat-based civilians.", "Prove yourself by completing our quest and we may reconsider." };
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
    p291:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "Gummy BearXmas2022" },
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
                Quests = { "GummyBearXmas22" }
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
    local v295 = {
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
            Name = "GummyBearXmas22",
            DisplayName = "Gummy Bear\'s Goo Years Beacon",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Goo",
                    Color = "White",
                    Amount = 25000000000
                }, {
                    Type = "Collect Goo",
                    Color = "Red",
                    Amount = 25000000000
                }, {
                    Type = "Collect Goo",
                    Color = "Blue",
                    Amount = 25000000000
                }, {
                    Type = "Collect Items",
                    Item = "Gumdrops",
                    Amount = 2500
                }, {
                    Type = "Collect Tokens",
                    Tag = "Gummy Ability",
                    Amount = 1000,
                    DisplayAsFrom = "Gummy Bee"
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mechsquito",
                    Amount = 2000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Flying Ant",
                    Amount = 200
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Party Cogturret",
                    Amount = 200
                }, {
                    Type = "Complete RBC Quests",
                    Tag = "Collect Goo",
                    Amount = 75
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCLegendaryUpgradesPurchased",
                    Amount = 25,
                    Description = "Purchase 25 Legendary Upgrades in Robo Bear\'s Challenge."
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
                    Type = "Snowflake",
                    Amount = 500
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 2500
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 100,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 100,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 100,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 10,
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
                    Category = "Beequip",
                    Type = "Camo Bandana",
                    Amount = 1,
                    Quality = 0.75
                }, {
                    Category = "Beequip",
                    Type = "Whistle",
                    Amount = 1,
                    Quality = 0.5
                }, {
                    Category = "Eggs",
                    Type = "Xmas2022Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v296 = {};
    local v297 = {};
    local v298 = {
        Text = "This beacon requires a lot of goo to activate...",
        DelayPresses = 1
    };
    local u299 = nil;
    local u300 = nil;
    local u301 = "Gummy Beacon";
    local u302 = 0;
    local u303 = nil;

    function v298.Cutscene() -- Line: 10
        -- upvalues: u301 (copy), u300 (ref), u299 (ref), u302 (copy), u303 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u300 then
            u300 = "CameraTarget";
        end;

        local v304 = game.Workspace.Toys[u301]:FindFirstChild(u300);
        local Position = v304.Position;

        if not u299 then
            u299 = "CameraPos";
        end;

        local WorldPosition = v304:FindFirstChild(u299).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u302 or 1, u303 or 9999999999999);
    end;

    v297[1], v297[2], v297[3], v297[4], v297[5], v297[6], v297[7], v297[8], v297[9], v297[10], v297[11], v297[12], v297[13], v297[14] = "Gummy Bee and I have been watching your progress.", "You\'ve crafted our gear, and begun your march down the sweet and sticky path of a Gummy Soldier.", "GOO-d decision, beekeeper. Now PROVE yourself to me!", "The asinine Bee Bear has overstayed his welcome on your mountain.", "Let\'s bring a swift and gooey end to Beesmas, and usher in the New Year - the GOO YEAR!", "GUNK UP their gaudy decorations with the might of your [Gumdrops]!", "Light up the sky with OOEY GOOEY GUMMY EXPLOSIONS!", "And pave the way for a full on Goo Year\'s Invasion.", v298, "You\'ll also need to destroy a variety of robotic foes", "to collect the intel and parts required for its operation.", "But when the beacon is charged, Gummy Bee and I will be able to begin phase 2!", {
    Text = "YOU are the front line of the Gummy Empire!",
    EndCutscene = true
}, "Through you, a saccharinely sweet ending to Beesmas is imminent! HAH!";
    v296.Say = v297;
    v295.Start = v296;
    local v305 = {};
    local v306 = {};
    local v307 = {
        Text = "Gummy Bee, initiate confiGOOration sequence.",
        DelayPresses = 1
    };
    local u308 = nil;
    local u309 = nil;
    local u310 = "Gummy Beacon";
    local u311 = 0;
    local u312 = nil;

    function v307.Cutscene() -- Line: 10
        -- upvalues: u310 (copy), u309 (ref), u308 (ref), u311 (copy), u312 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u309 then
            u309 = "CameraTarget";
        end;

        local v313 = game.Workspace.Toys[u310]:FindFirstChild(u309);
        local Position = v313.Position;

        if not u308 then
            u308 = "CameraPos";
        end;

        local WorldPosition = v313:FindFirstChild(u308).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u311 or 1, u312 or 9999999999999);
    end;

    function v307.Action() -- Line: 4210
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("GummyBearXmas22");
    end;

    v306[1], v306[2], v306[3], v306[4], v306[5], v306[6], v306[7], v306[8], v306[9] = "GOO-d work, soldier! The beacon is nearly charged!", v307, "Aligning sugar signals... proceeding with pectin protocol...", {
    Text = "HAHAH! The Gummy Beacon is online!",

    Action = function() -- Line: 4217, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("GummyBearXmas22");
    end
}, "With this, you can teleport Gummy Bee and myself to the mountain for a Gummy Siege every 8 hours.", "Using my Gummy Cannon, I\'ll bombard the flowers with GLORIOUS [GUMDROPS] AND GOO...", "While my Gummy Bees aid you in a swift and brutally goo-ful blitz!", {
    Text = "Bee Bear was a FOOL to drag Beesmas on this long.",
    EndCutscene = true
}, "It ends now! Let\'s usher in the GOO YEAR with a BANG!";
    v305.Say = v306;
    v295.Finish = v305;
    p291:AddOverrideEvent(v295);
end;

function v1.InitHoneyBee(p314) -- Line: 4240
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p314:AddOverrideEvent({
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
                Flags = { "Honey BeeXmas2022" }
            } },
        Start = {
            Say = { "Bzzz zzz zzuh..." }
        },
        Options = {
            {
                Text = "Give Present to Honey Bee.",
                ActionTag = "GivePresentHoney BeeXmas2022",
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
                        Flags = { "Honey BeeXmas2022" }
                    } },

                Action = function(p315) -- Line: 4287, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p315);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p315, "Honey BeeXmas2022");
                    PlayerTools.Alert(p315, "🎁 Honey Bee has given you some gifts! 🎁", "Festive");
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

                        if ItemPackages.CanGive(v, Stats, p315) then
                            ItemPackages.Give(v, Stats, p315);
                        end;
                    end;

                    PlayerTools.SetFlag(p315, "Honey BeeXmas2020");
                    PlayerTools.SetFlag(p315, "HoneyXmas22Fix", true);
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
    local v317 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Completed Quests",
                Quests = { "BlackBearXmas22" }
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
            Name = "HoneyBeeXmas22",
            DisplayName = "Honey Bee\'s Honey Wreath?",
            Theme = "Xmas",
            Tasks = {
                {
                    Type = "Make Honey",
                    Amount = 999999999,
                    Farmed = true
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
                    Tag = "Honey Mark",
                    Amount = 9999
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Honeystorm",
                    Amount = 4999,
                    DisplayAsFrom = "Honeystorms"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Honey Gift",
                    Amount = 999
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Make Honey",
                    Amount = 9
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Convert Pollen",
                    Amount = 9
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
                    Tag = "HoneysuckleUses",
                    Amount = 99,
                    Description = "Use 99 Honeysuckles"
                },
                {
                    Type = "Use Items",
                    Item = "HardWax",
                    Amount = 9
                },
                {
                    Type = "Use Items",
                    Item = "Oil",
                    Amount = 9
                },
                {
                    Type = "Use Items",
                    Item = "Enzymes",
                    Amount = 9
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Golden Cogmower",
                    Amount = 9
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 999999999
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 999999,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 9
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 9,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 9
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 9
                }, {
                    Category = "Eggs",
                    Type = "TropicalDrink",
                    Amount = 9
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 9
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 9,
                    IgnoreCap = true
                }, {
                    Category = "Beequip",
                    Type = "Pink Shades",
                    Amount = 1,
                    Quality = 0.5
                }, {
                    Category = "Eggs",
                    Type = "Xmas2022Tracker",
                    Amount = 1
                } },

            OnComplete = function(p316) -- Line: 4463, Name: OnComplete
                require(game.ServerStorage.Honeystorm).Trigger("Honey Bee");
            end,

            Expiration = Value
        }
    };
    local v318 = {};
    local v319 = {};
    local v320 = {
        Text = "Buzz bzzz? Bzz bzz? BZ BZZ?",
        DelayPresses = 1
    };
    local u321 = nil;
    local u322 = nil;
    local u323 = "Honey Bee Wreath";
    local u324 = 0.5;
    local u325 = nil;

    function v320.Cutscene() -- Line: 10
        -- upvalues: u323 (copy), u322 (ref), u321 (ref), u324 (copy), u325 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u322 then
            u322 = "CameraTarget";
        end;

        local v326 = game.Workspace.Toys[u323]:FindFirstChild(u322);
        local Position = v326.Position;

        if not u321 then
            u321 = "CameraPos";
        end;

        local WorldPosition = v326:FindFirstChild(u321).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u324 or 1, u325 or 9999999999999);
    end;

    v319[1], v319[2], v319[3], v319[4], v319[5], v319[6], v319[7] = "Bzzzz... BUZZ BZZZZ! Buzzz zz ZZ?", "(Honey Bee sounds concerned)", v320, "(It\'s staring longingly towards the Honey Wreath)", "(Its buzz sounds woefully disappointed)", {
    Text = "Buzz bzz zuh... zz...",
    EndCutscene = true
}, "ZUHZZ BUZZUH!";
    v318.Say = v319;
    v317.Start = v318;
    local v327 = {};
    local v328 = {};
    local v329 = {
        Text = "(Honey Bee smiles towards the Honey Wreath)",
        DelayPresses = 1
    };
    local u330 = nil;
    local u331 = nil;
    local u332 = "Honey Bee Wreath";
    local u333 = nil;
    local u334 = nil;

    function v329.Cutscene() -- Line: 10
        -- upvalues: u332 (copy), u331 (ref), u330 (ref), u333 (copy), u334 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u331 then
            u331 = "CameraTarget";
        end;

        local v335 = game.Workspace.Toys[u332]:FindFirstChild(u331);
        local Position = v335.Position;

        if not u330 then
            u330 = "CameraPos";
        end;

        local WorldPosition = v335:FindFirstChild(u330).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u333 or 1, u334 or 9999999999999);
    end;

    function v329.Action() -- Line: 4500
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("HoneyBeeXmas22");
    end;

    v328[1], v328[2], v328[3], v328[4], v328[5], v328[6], v328[7], v328[8], v328[9], v328[10], v328[11] = "Bzz zzuh zuh!", v329, "(Its smile grows more and more grotesquely wide)", {
    Text = "BUZZZUH!!",

    Action = function() -- Line: 4507, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("HoneyBeeXmas22");
    end
}, "(Pure satisfaction can be felt in the bee\'s gaze)", "Bzzz zzz buzz zuh. Zuh zuzh zhhzhh zzz zuh zuh.", {
    Text = "Buzz buzz zuh. Zzzz ZZZZ bzz.",
    EndCutscene = true
}, "(You aren\'t sure what the bee is trying to say)", "(But somehow you can sense that the Honey Wreath will now grant 50% more honey)", "(And that it\'ll summon a Lvl 20 Honey Bee with each use... maybe)", "Buzz buzz!";
    v327.Say = v328;
    v317.Finish = v327;
    p314:AddOverrideEvent(v317);
end;

function v1.InitBubbleBeeMan(p336) -- Line: 4536
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local u337 = { {
            Type = "Give Presents",
            Amount = 15
        } };
    p336:AddOverrideEvent({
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
                Flags = { "Bubble Bee ManXmas2022" }
            } },
        Start = {
            Say = { "Bees arent real" }
        },
        Options = {
            {
                Text = "Give Present to Bubble Bee Man.",
                ActionTag = "GivePresentBubble Bee ManXmas2022",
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
                        Flags = { "Bubble Bee ManXmas2022" }
                    } },

                Action = function(p338) -- Line: 4581, Name: Action
                    -- upvalues: u337 (copy)
                    local PlayerTools = require(game.ServerStorage.PlayerTools);

                    if not PlayerTools.CheckStatReqs(p338, u337) then
                        return;
                    end;

                    local Stats = PlayerTools.GetStats(p338);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p338, "Bubble Bee ManXmas2022");
                    PlayerTools.Alert(p338, "🎁 Bubble Bee Man has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Box-O-Frogs",
                            Amount = 5,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "AntPass",
                            Amount = 17,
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
                            Type = "Blue Boost",
                            Amount = 2
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p338) then
                            ItemPackages.Give(v, Stats, p338);
                        end;
                    end;
                end,

                Response = {
                    Say = function() -- Line: 4624, Name: Say
                        -- upvalues: u337 (copy)
                        return require(game.ReplicatedStorage.ClientStatTools).CheckReqs(u337) and {
                            "You did it huh? You really did it?",
                            "You gave a [Present] to every other eligible NPC in this game??",
                            "Man. Yowwza.",
                            "Your,a. Your one of the good ones",
                            "I guess we dont wanta this one to go to waste",
                            "er",
                            "Guess I\'m the only one ;left so, hand it over",
                            "...(krumple krumple)...",
                            "Wheres the gift? Theres nothing in here but bubble wrap",
                            "that\'s the gift? Bubble wrap?",
                            "Huh. Ok.",
                            "I was right about you",
                            "I... I really love bubble wrap",
                            "That\'s how I got my name",
                            "...........",
                            "not really...",
                            "That was a lie",
                            "Actually I\'ve been lying a lot/",
                            "I don\'t really care about bubble wrap.",
                            "But I kind of need some anyways.",
                            "That\'s why I told Bee Bear to put blbble wrap in this [Present].",
                            "yup. Thats right I already knew what was in the [Present]",
                            "And all the other ones. Like I said I\'m like a Beesmas god",
                            "I can see it all",
                            "... and that\'s that",
                            "Pulled a fast one on you.",
                            "Bet you believe in my now huh",
                            "You better. Merry beesmas",
                            "Stay out of trouble kids"
                        } or { "..,.", "Let me get this straight", "You want to give a [Present], to me?", "Errrr.. do you know who I am?", "are you even aware of TO WHOM YOU ARE CURRENTLY SPEAKING?>?", ".. sorry", "So, like, Bee Bear didn\'t explain it very well this year", "but I\'m basically the god of Beesmas", "OK, maybe \"god\" is puttin it too much, but", "I\'m like, I\'m the reason for beesmas. Oth4er than the bees", "It\'s complicated but.....", "Basically it\'s a waste to give this to me.", "Right? Give it to someone real. who actually has a body. and can use it.", "If you end up with an extra after all that, er, maybe I\'ll take the extra one.", "but you wprobably wont", "until you beat rank 25 of the robot cake" };
                    end
                }
            },
            {
                Text = "Talk to Bubble Bee Man."
            }
        }
    });
    local v339 = Value;
    local v340 = {
        StartReqs = {
            {
                Type = "Completed Quests",
                Quests = { "BeeBear22_20" }
            },
            {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Xmas2022Tracker",
                        Amount = 15
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = v339
            }
        },
        Quest = {
            DisplayName = "B.B.M\'s Naughty List",
            Name = "BBMXmas22",
            Theme = "Xmas",
            Requirements = {
                {
                    Type = "Completed Quests",
                    Quests = { "BeeBear22_20" }
                },
                {
                    Type = "Have Items",
                    Items = { {
                            Category = "Eggs",
                            Type = "Xmas2022Tracker",
                            Amount = 15
                        } }
                },
                {
                    Type = "Before Deadline",
                    Deadline = v339
                }
            },
            Tasks = {
                {
                    Type = "Make Honey",
                    Amount = 10404808675309,
                    Farmed = true
                },
                {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Zone = "Dandelion Field",
                    Amount = 40404404404
                },
                {
                    Type = "Collect Pollen",
                    Color = "White",
                    Zone = "Stump Field",
                    Amount = 40404404404
                },
                {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Zone = "Mushroom Field",
                    Amount = 4404
                },
                {
                    Type = "Convert Pollen",
                    AtHive = true,
                    Amount = 808948675309
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 1148731
                },
                {
                    Type = "Pop Bubbles",
                    Amount = 55505
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "WaxDestroys",
                    Amount = 31,
                    Description = "Destroy 31 Beequips with Caustic Waxes."
                },
                {
                    Type = "Pick Bees In RBC",
                    Rarity = "Common",
                    Amount = 55
                },
                {
                    Type = "Defeat Puffshrooms",
                    Zone = "Pumpkin Patch",
                    Amount = 349
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Robo Party Blessing BuffStacks",
                    Amount = 2331,
                    Description = "Collect 2331 Stacks of Robo Party Blessing."
                },
                {
                    Type = "Complete Robo Party Rank",
                    Amount = 29
                },
                {
                    Type = "Use Toy",
                    Toy = "Royal Jelly Dispenser",
                    Amount = 101
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "CocoClawHits",
                    Amount = 31,
                    Description = "Get hit by Coconut Crab\'s Claws 31 times."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "ChickGrenadeHits",
                    Amount = 44,
                    Description = "Get hit by Commando Chick\'s Grenades 44 times."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "SpinnerTrapHits",
                    Amount = 51,
                    Description = "Get hit by Stick Bug\'s Spinner Trap 51 times."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "CogSawHits",
                    Amount = 64,
                    Description = "Get hit by Cogturret Projectiles 64 times."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "SnowballsCaught",
                    Amount = 117,
                    Description = "Get hit by Snowbear\'s Snowballs 117 times."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "WindyBlowHits",
                    Amount = 128,
                    Description = "Get blown away by Windy Bee 128 times."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "ViciousSpikeHits",
                    Amount = 301,
                    Description = "Get hit by Vicious Bee\'s Spikes 301 times."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "MechsquitoShotHits",
                    Amount = 4321,
                    Description = "Get hit by Mechsquito Projectiles 4321 times."
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Mega Mechsquito",
                    Amount = 92
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Party Mega Mechsquito",
                    Amount = 61
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Aphid",
                    Amount = 8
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
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 1
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 19
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 14404808675309
                }, {
                    Category = "Eggs",
                    Type = "Blueberry",
                    Amount = 13337,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 606
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 5011
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 519
                }, {
                    Category = "Eggs",
                    Type = "Coconut",
                    Amount = 5555,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 55,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 55
                }, {
                    Category = "Eggs",
                    Type = "ComfortingVial",
                    Amount = 8,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Box-O-Frogs",
                    Amount = 12,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "FuzzyBeeJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BubbleBeeJelly",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2022Tracker",
                    Amount = 1
                } },
            Expiration = v339
        },
        Unready = {
            Say = { "Brrzmen. Brrrr man.. bzzz buzz buzz", "Brrr... It\'s cold man..", "So buzzin cold. I\'m brring like a bee man", "I\'m", " , I\'m brring like a bee man", "Not like the Bear Bee man it\'s.", "I\'m brring, i\'m buzzing: I\'m the Bubble Bee Man", "And Beesmas, it\'s here, and", "Bee Bear, no fear", "Holiday Cheer ;./ I mean i mean \"Honeyda\"y cheer", "Get with it for a while. Spread the dear.", "Dish it out to daughters like king lear", "Decorate the map with ever bier", "And maybe then you\'ll be ready to believe in me." }
        }
    };
    local v341 = {};
    local v342 = {};
    local v343 = {
        Text = "This list the Naughty List. I\'m writing it right now",
        DelayPresses = 1
    };
    local u344 = nil;
    local u345 = nil;
    local u346 = "Naughty List";
    local u347 = 1;
    local u348 = nil;

    function v343.Cutscene() -- Line: 10
        -- upvalues: u346 (copy), u345 (ref), u344 (ref), u347 (copy), u348 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u345 then
            u345 = "CameraTarget";
        end;

        local v349 = game.Workspace.Toys[u346]:FindFirstChild(u345);
        local Position = v349.Position;

        if not u344 then
            u344 = "CameraPos";
        end;

        local WorldPosition = v349:FindFirstChild(u344).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u347 or 1, u348 or 9999999999999);
    end;

    v342[1], v342[2], v342[3], v342[4], v342[5], v342[6], v342[7], v342[8], v342[9], v342[10], v342[11], v342[12], v342[13], v342[14], v342[15], v342[16] = "You better watch out", "You better not cry", "You better not pout", "You better not complain", "You better no^t sob", "You better not do that", "You better think twice about giving in to those urges", "You better be on your best behaviopr", "You better not no w i\'m telling you why", ".. I\'m telling you...", "(cough)", "Look, all I\'m saying is this:", "I\'m writing the list. What list? THE list", v343, "There\'s alotta shameless fools on this list", "You don\'t want to be on this list.";
    v342[17], v342[18], v342[19], v342[20], v342[21], v342[22], v342[23], v342[24], v342[25], v342[26], v342[27] = "In fact, you want to help me write this list.", "That\'s the only way you can be sure you won\'t be on the list.", "Yoor going to help me on this final quest, right?", "You aint naughty right? You\'re a real beesmas believer right?", "You better be. You better cause guess what I\'m telling you why b-bet", "bl;etter watch out I\'m telling YOU WHY", {
    Text = "Cause I don\'t have time for troublemakers.",
    EndCutscene = true
}, "So you go complete this insane quest right now you hear?", "That\'s the only way I\'ll be aBLE to know whose naughty and whose nice", "once and for all", "And to all a good night";
    v341.Say = v342;
    v340.Start = v341;
    v340.Ongoing = {
        Say = { "Make ChatGPT write the list" }
    };
    local v350 = {};
    local v351 = {};
    local v352 = {
        Text = "Soooo... i\'ll just finish writing this stuff down",
        DelayPresses = 1
    };
    local u353 = nil;
    local u354 = nil;
    local u355 = "Naughty List";
    local u356 = nil;
    local u357 = nil;

    function v352.Cutscene() -- Line: 10
        -- upvalues: u355 (copy), u354 (ref), u353 (ref), u356 (copy), u357 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u354 then
            u354 = "CameraTarget";
        end;

        local v358 = game.Workspace.Toys[u355]:FindFirstChild(u354);
        local Position = v358.Position;

        if not u353 then
            u353 = "CameraPos";
        end;

        local WorldPosition = v358:FindFirstChild(u353).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u356 or 1, u357 or 9999999999999);
    end;

    function v352.Action() -- Line: 5107
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("Naughty List");
    end;

    v351[1], v351[2], v351[3], v351[4], v351[5], v351[6], v351[7], v351[8], v351[9], v351[10], v351[11], v351[12], v351[13], v351[14], v351[15], v351[16] = "Huh. You ain\'t naughty after all huh?", "Shouldn\'ta been so stern with you earlier I guess", "You, you,. you.. you", "You did it and now we know whose naughty and whose nice! Cool!", v352, "I\'m gonna.. gonna magically write right now.", "don\'t look", "...(scribble scribble)...", {
    Text = "Ok look",

    Action = function() -- Line: 5116, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("Naughty List");
    end
}, "Now that we\'ve got their names, you can punish people using the Naughty List every 8 hours.", "I don\'t . I\'m not sure what that even means.", "It involves coal. That\'s all im sayin.", {
    Text = "Sooo yeah that\'s it. Beesmas is done.",
    EndCutscene = true
}, "Proud of you son.", "..", "....im sorry. Don\'t know why I said that.";
    v351[17], v351[18], v351[19], v351[20] = "Don\'t even know if you\'re a boy or not", "Don\'t really care. We\'re through here", "Until next time, keep beelievin", " jMerry Beesmas";
    v350.Say = v351;
    v340.Finish = v350;
    p336:AddEvent(v340);
end;

return v1;