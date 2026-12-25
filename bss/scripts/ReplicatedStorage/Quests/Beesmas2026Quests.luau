-- Decompiled with Potassium's decompiler.

local v1 = {};
local BeesmasDecorations2020 = require(game.ReplicatedStorage.BeesmasDecorations2020);
local Value = game.ReplicatedStorage.Xmas2026Deadline.Value;

local function getToyCutscene(u2, u3, u4, u5, u6) -- Line: 62
    return function() -- Line: 63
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

function v1.InitMotherBear(p8) -- Line: 90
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
                Flags = { "Mother BearXmas2026" }
            } },
        Start = {
            Say = { "The Honeydays bring the bees so much joy!" }
        },
        Options = {
            {
                Text = "Give Present to Mother Bear.",
                ActionTag = "GivePresentMother BearXmas2026",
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
                        Flags = { "Mother BearXmas2026" }
                    } },

                Action = function(p9) -- Line: 129, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p9);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p9, "Mother BearXmas2026");
                    PlayerTools.Alert(p9, "🎁 Mother Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 3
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
                    Say = { "What\'s this! Oooh you shouldn\'t have!", "Now let\'s see what you got me.", "...(krumple krumple)...", "Ohhh! It\'s a little pendant necklace!", "Just what could be inside?", "...(click)...", "Oh neat! It\'s a 3D Cub Skin viewer attachment for the Sticker Index!", "With this, it\'s almost as if my cubs are here with me! Boy do I miss them.", "Thank you so much! I\'ve got some presents for you as well, including the [Stuffed Heart Ornament]!", "With that on the tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Strawberry Field", "And +10% Pollen from Bee Gathering!", "Make sure to cherish the time with your bees this Beesmas! That\'s what it\'s all about!" }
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
            Name = "MotherBearXmas26",
            DisplayName = "Mother Bear\'s Gingerbread House",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Sunflower Field",
                    Amount = 10000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Treat",
                    Amount = 100
                }, {
                    Type = "Collect Items",
                    Item = "Strawberry",
                    Amount = 100
                }, {
                    Type = "Collect Items",
                    Item = "Blueberry",
                    Amount = 100
                }, {
                    Type = "Collect Items",
                    Item = "Gumdrops",
                    Amount = 100
                }, {
                    Type = "Collect Items",
                    Item = "MoonCharm",
                    Amount = 10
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
                    Type = "Honeysuckle",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },

            OnComplete = function(p10) -- Line: 294, Name: OnComplete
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
        Text = "But this year, I\'m struggling to bring it all together.",
        DelayPresses = 1
    };
    local u15 = nil;
    local u16 = nil;
    local u17 = "Gingerbread House";
    local u18 = nil;
    local u19 = nil;

    function v14.Cutscene() -- Line: 63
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

    v13[1], v13[2], v13[3], v13[4], v13[5], v13[6], v13[7], v13[8], v13[9] = "[Treats] are great for increasing your bond with your bees...", "And they\'re also great for arts and crafts!", "Every Beesmas, I use them to construct a Gingerbread House", v14, "If it\'s not too much to ask, would you mind helping me collect materials to finish it up?", "I\'ll need some [Treats], [Strawberries], [Blueberries], [Gumdrops], and [Moon Charms].", "You can find them from collecting leaves in fields and defeating bugs like Ladybugs.", "Once you\'ve gathered them up, we can finish building the Gingerbread House together!", "Let\'s hurry, because there may be some special Gingerbread guests waiting to move in.";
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

    function v23.Cutscene() -- Line: 63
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

    function v23.Action() -- Line: 359
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateAnticipation("MotherBearXmas26");
    end;

    v22[1], v22[2], v22[3], v22[4], v22[5], v22[6], v22[7], v22[8], v22[9], v22[10], v22[11], v22[12] = "This is everything we need to finish the Gingerbread House!", v23, {
    Text = "There! How adorable is that!",

    Action = function() -- Line: 366, Name: Action
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateCompletion("MotherBearXmas26");
    end
}, "Now that it\'s complete, the Gingerbread House will generate [Gingerbread Bears] for you!", "For every 2 hours you spend in game, it will generate 1 [Gingerbread Bear].", "Or, if you\'ve redeemed the Offline Voucher...", "GINGERBREADS OFFLINE! As the cubs would say.", "The [Gingerbread Bears] generate even if you forget to check the house.", "Whenever you do check it, it\'ll give all the stored [Gingerbread Bears] to you!", "[Gingerbread Bears] are beloved by bees, and even have a chance to turn them Gifted!", "In addition, you can also use them to purchase special things in Bee Bear\'s Catalog.", "They\'re only here during this time of year, so be sure to stock up!";
    v21.Say = v22;
    v11.Finish = v21;
    p8:AddOverrideEvent(v11);
end;

function v1.InitBlackBear(p30) -- Line: 447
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
                Flags = { "Black BearXmas2026" }
            } },
        Start = {
            Say = { "Oh, hello there!" }
        },
        Options = {
            {
                Text = "Give Present to Black Bear.",
                ActionTag = "GivePresentBlack BearXmas2026",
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
                        Flags = { "Black BearXmas2026" }
                    } },

                Action = function(p31) -- Line: 486, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p31);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p31, "Black BearXmas2026");
                    PlayerTools.Alert(p31, "🎁 Black Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25
                        }, {
                            Category = "Eggs",
                            Type = "SmoothDice",
                            Amount = 5,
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
                    Say = { "A present for me? How thoughtful!", "I wonder what it could be...", "...(krumple krumple)...", "Wow! It\'s an automatic honeycomb scraper!", "This is perfect for those like me, who LOVE the honey, but hate the wax.", "I\'ve got you a honey-themed gift as well. The [Honey Jar Ornament]!", "With this on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Sunflower Field", "and +5% Honey Per Pollen!", "That should help your honeymaking this Beesmas! Happy Honeydays!" }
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
            Name = "BlackBearXmas26",
            DisplayName = "Black Bear\'s Honey Wreath",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Make Honey",
                    Farmed = true,
                    Amount = 5000
                }, {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 2500
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 25,
                    Description = "Catch 25 Bloom Petals.",
                    Tag = { "Petals", "Caught", "Any" }
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 25
                }, {
                    Type = "Collect Tokens",
                    DisplayAsFrom = true,
                    Tag = "Leaves",
                    Amount = 10
                }, {
                    Type = "Collect Items",
                    Item = "Snowflake",
                    Amount = 10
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
                    Type = "FieldDice",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Xmas2026Tracker",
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

    function v35.Cutscene() -- Line: 63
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

    v34[1], v34[2], v34[3], v34[4], v34[5], v34[6], v34[7], v34[8], v34[9], v34[10], v34[11], v34[12] = "Can you believe it\'s already winter?", "Winter isn\'t the best season for making honey. But it\'s still a great one for eating it!", "This year, I\'m making a special Wreath to celebrate my love of honey.", v35, "If you and your bees help me decorate it, we\'ll all be able to admire it.", {
    Text = "Trust me, you\'ll love the design I have in mind:",
    EndCutscene = true
}, "Make 5,000 Honey...", "Collect 2,500 White Pollen...", "Catch 25 Bloom Petals...", "Collect 25 Honey Tokens...", "Collect 10 Tokens from Leaves...", "And collect 10 [Snowflakes]!";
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

    function v44.Cutscene() -- Line: 63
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

    function v44.Action() -- Line: 748
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BlackBearXmas26");
    end;

    v43[1], v43[2], v43[3], v43[4], v43[5], v43[6], v43[7], v43[8], v43[9], v43[10] = "You gathered the supplies, now I\'ll do the hard work.", v44, {
    Text = "Ta-dah! It\'s the Honey Wreath!",

    Action = function() -- Line: 754, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BlackBearXmas26");
    end
}, "It\'s even more motivating than I imagined.", "Now that it\'s done, you may admire it once every 30 minutes.", "When you do, its splendor will instantly convert all pollen in your bag into Honey Tokens!", {
    Text = "That\'ll certainly speed up your honeymaking.",
    EndCutscene = true
}, "Things are starting to look festive around here!", "If you talk to the other bears, I\'m sure they\'ll have other Beesmas decorations to work on.", "Merry Beesmas!";
    v42.Say = v43;
    v32.Finish = v42;
    p30:AddOverrideEvent(v32);
end;

function v1.InitBrownBear(p51) -- Line: 836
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
                Flags = { "Brown BearXmas2026" }
            } },
        Start = {
            Say = { "Brrrr, it\'s cold!" }
        },
        Options = {
            {
                Text = "Give Present to Brown Bear.",
                ActionTag = "GivePresentBrown BearXmas2026",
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
                        Flags = { "Brown BearXmas2026" }
                    } },

                Action = function(p52) -- Line: 877, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p52);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p52, "Brown BearXmas2026");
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
                    Say = { "But not too cold for us to exchange gifts!", "So what is it, huh? What\'d you get ol\' Brown Bear?", "...(krumple krumple)...", "Whoa! It\'s a BeePhone Duo!", "How do they get it to fold like that? It looks like it might crack...", "I\'ll be safe with it. Thanks bud! Now look at what I got you, the [Royal Jelly Ornament]!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Clover Field", "And +20% Pollen from \"Bomb\" abilities!", "Happy Beesmas!" }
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
            Name = "BrownBearXmas26",
            DisplayName = "Brown Bear\'s Stockings",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 1000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 500
                }, {
                    Type = "Collect Tokens",
                    DisplayAsFrom = "Sprouts",
                    Tag = "Sprout",
                    Amount = 250
                }, {
                    Type = "Collect Items",
                    Item = "Bitterberry",
                    Amount = 25
                }, {
                    Type = "Collect Items",
                    Item = "FieldDice",
                    Amount = 5
                }, {
                    Type = "Collect Items",
                    Item = "Micro-Converter",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 3000000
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
                    Type = "Slot-Swapper",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v54 = {};
    local v55 = {};
    local v56 = {
        Text = "But I\'m falling a bit behind, heh.",
        DelayPresses = 1
    };
    local u57 = nil;
    local u58 = nil;
    local u59 = "Stockings";
    local u60 = nil;
    local u61 = nil;

    function v56.Cutscene() -- Line: 63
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

    v55[1], v55[2], v55[3], v55[4], v55[5], v55[6], v55[7], v55[8], v55[9], v55[10], v55[11], v55[12] = "Hey there bud! Merry Beesmas!", "I\'ve been working overtime to try to put together something special for you beekeepers...", v56, "See, those hooks are made for Stockings, and that\'s just what we\'ll do.", "Help me stuff those Stockings, and a [Star Jelly] I\'ll give to you.", "Here\'s what we\'ll need:", {
    Text = "Collect 1,000,000 pollen from the Clover Field...",
    EndCutscene = true
}, "Collect 500 Ability Tokens...", "Collect 250 Tokens from Sprouts...", "Collect 25 [Bitterberries]...", "Collect 5 [Field Dice]...", "And collect 5 [Micro-Converters]!";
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

    function v65.Cutscene() -- Line: 63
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

    function v65.Action() -- Line: 1154
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BrownBearXmas26");
    end;

    v64[1], v64[2], v64[3], v64[4], v64[5], v64[6], v64[7], v64[8], v64[9] = "That\'s all we need. Let\'s stuff those Stockings!", "...(crump crump)...", v65, {
    Text = "Alright! Now that\'s a cozy fireplace!",

    Action = function() -- Line: 1160, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BrownBearXmas26");
    end
}, "There\'s a little bit of everything in those Stockings.", "Now that they\'re up there, you can use them once every hour.", "You\'ll get 3 surprises each time, and you never know what they\'ll be!", "But 1 will almost always be a Beequip for your bees to enjoy.", {
    Text = "Thanks for the help bud! Happy Honeydays!",
    EndCutscene = true
};
    v63.Say = v64;
    v53.Finish = v63;
    p51:AddOverrideEvent(v53);
end;

function v1.InitPandaBear(p72) -- Line: 1207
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
                Flags = { "Panda BearXmas2026" }
            } },
        Start = {
            Say = { "Hmm..." }
        },
        Options = {
            {
                Text = "Give Present to Panda Bear.",
                ActionTag = "GivePresentPanda BearXmas2026",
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
                        Flags = { "Panda BearXmas2026" }
                    } },

                Action = function(p73) -- Line: 1249, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p73);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p73, "Panda BearXmas2026");
                    PlayerTools.Alert(p73, "🎁 Panda Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25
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

                        if ItemPackages.CanGive(v, Stats, p73) then
                            ItemPackages.Give(v, Stats, p73);
                        end;
                    end;
                end,

                Response = {
                    Say = { "A gift? Very nice of you. I\'ll open it now.", "...(krumple krumple)...", "WHOA! It\'s a tube of Ant Farm Sealant.", "You have NO idea how much I\'ve been needing some of this.", "Well, I can\'t take something without giving you something back:", "It\'s the [Boxing Glove Ornament]!", "With that on the tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Bamboo Field", "And +5% Bee Attack Power!", "Stay safe out there, and Merry Beesmas." }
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
            Name = "PandaBearXmas26",
            DisplayName = "Panda Bear\'s Snowbear",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 5
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Vicious Bee",
                    Amount = 5,
                    MonsterTypes = { "Vicious Bee", "Gifted Vicious Bee" }
                }, {
                    Type = "Collect Items",
                    Item = "GingerbreadBear",
                    Amount = 5
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 100
                }, {
                    Type = "Earn Badges",
                    Set = "Battle",
                    Amount = 1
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
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "LoadedDice",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v75 = {};
    local v76 = {};
    local v77 = {
        Text = "That\'s why I\'m working on something that will toughen you and your bees up.",
        DelayPresses = 1
    };
    local u78 = nil;
    local u79 = nil;
    local u80 = "Snowbear";
    local u81 = nil;
    local u82 = nil;

    function v77.Cutscene() -- Line: 63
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

    v76[1], v76[2], v76[3], v76[4], v76[5], v76[6], v76[7], v76[8], v76[9] = "Beesmas is fun, sure, but DON\'T let your guard down.", "The baddies don\'t rest for the honeydays, and neither should we!", v77, "It\'s a Snowbear. Or it will be, once we finish a few things up.", "Complete this quest, and it\'ll spring to life ready to FIGHT.", {
    Text = "No time to waste so let\'s get to work.",
    EndCutscene = true
}, "First things first, you\'ll need to defeat some Spiders and Vicious Bees.", "Their vicious essence will instill the Snowbear with pure rage.", "And that\'s exactly what we need to test your bees to the max.";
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

    function v86.Cutscene() -- Line: 63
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

    function v86.Action() -- Line: 1494
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("PandaBearXmas26");
    end;

    v85[1], v85[2], v85[3], v85[4], v85[5], v85[6], v85[7], v85[8], v85[9], v85[10], v85[11], v85[12], v85[13] = "Good work out there.", v86, "A few buttons here... a few sticks there... annnnd", {
    Text = "BAM! The Snowbear\'s ready for action.",

    Action = function() -- Line: 1501, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("PandaBearXmas26");
    end
}, "Now you\'ll be able to summon a Snowbear in the Spider Field once every 90 minutes.", "You\'ll have 60 seconds to defeat it before it melts, so be prepared.", "They\'re as TOUGH as they are cold. You may even need some friends to back you up.", "Each time you defeat a Snowbear you summoned, the next one you summon will be bigger.", "They\'ll just keep growing, leveling up, and getting stronger.", "That makes them the perfect punching bags for putting your bees to the test.", "Oh, and they\'re also a great source of [Snowflakes]", "The higher level your Snowbear, the more [Snowflakes] you\'ll get by defeating it.", {
    Text = "Now train. We need to be prepared for whatever that robot has in store for us.",
    EndCutscene = true
};
    v84.Say = v85;
    v74.Finish = v84;
    p72:AddOverrideEvent(v74);
end;

function v1.InitScienceBear(p93) -- Line: 1558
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
                Flags = { "Science BearXmas2026" }
            } },
        Start = {
            Say = { "Beesmas is amazing! But it sure keeps us busy." }
        },
        Options = {
            {
                Text = "Give Present to Science Bear.",
                ActionTag = "GivePresentScience BearXmas2026",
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
                        Flags = { "Science BearXmas2026" }
                    } },

                Action = function(p94) -- Line: 1604, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p94);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p94, "Science BearXmas2026");
                    PlayerTools.Alert(p94, "🎁 Science Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25
                        }, {
                            Category = "Eggs",
                            Type = "Neonberry",
                            Amount = 25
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
                    Say = { "Oh, of course! Time to exchange our gifts.", "Let\'s see what you\'ve brought me...", "Fascinating! It\'s a vial of some sort of blue serum.", "Designed by AI you say? Supposed to cure what now? Everything??", "I think we\'ll need to rigorously examine that claim.", "This\'ll be fun to examine in the lab, thank you! Now for your gift: The [Conical Flask Ornament]!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Pineapple Patch", "And +25% Convert Rate at the Hive!", "That ought to help make this Beesmas productive.", "Thanks again for all your help. Happy Honeydays!" }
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
            Name = "ScienceBearXmas26",
            DisplayName = "Science Bear\'s Beesmas Lights",
            Theme = "Xmas",
            Tasks = { {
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
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 10,
                    Description = "Level up the Sunflower Beams 10 times.",
                    Tag = { "RuneAnomalies", "SunflowerBeamsLevelUps" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "NumBeeMutations",
                    Amount = 5,
                    Description = "Give a Bee a Mutation 5 times."
                }, {
                    Type = "Discover Hive Combos",
                    Amount = 1
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 77,
                    Description = "Chase 77 Fireflies.",
                    Tag = { "Happenings", "ChasedFireflies" }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Science Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Simple Sun", "Lightning", "Traffic Light", "Waxing Crescent Moon", "Window" },
                        Amount = { 2, 1, 1, 1, 2 }
                    }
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
                    Type = "Glue",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Slot-Swapper",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },

            OnComplete = function(p95) -- Line: 1818, Name: OnComplete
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

    function v99.Cutscene() -- Line: 63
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

    v98[1], v98[2], v98[3], v98[4], v98[5], v98[6], v98[7], v98[8], v98[9], v98[10] = "Oh, good thing you\'re here! I\'ll need your help.", v99, "I\'ve investigated their circuitry and believe I\'ve identified the problem.", "But in order to solve it, I\'ll need you and your bees to gather some resources.", "These lights are important! Beesmas decorations have been shown to increase the happiness", "And thus the work yield of bees in many peer-reviewed studies.", "Twinkling Beesmas Lights may inspire a sense of magic...", "But the psychological effects they have on us, including their capacity to reduce stress levels,", "Aren\'t just magic - they\'re scientifically verifiable!", {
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

    function v108.Cutscene() -- Line: 63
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

    function v108.Action() -- Line: 1886
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("ScienceBearXmas26");
    end;

    v107[1], v107[2], v107[3], v107[4], v107[5], v107[6], v107[7], v107[8], v107[9] = "Fantastic! With these, I believe I should be able to get the lights working.", v108, {
    Text = "There they go!",

    Action = function() -- Line: 1892, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("ScienceBearXmas26");
    end
}, "With the Beesmas Lights working, they can occasionally spawn 🌟 Falling Beesmas Lights 🌟 as you gather!", "You can see where they\'re going to fall marked as glowing green disks.", "If you catch them, they\'ll convert pollen in your bag to honey, and give you a short x2 pollen boost!", {
    Text = "See, decorations aren\'t just for looks - they\'re great for productivity as well.",
    EndCutscene = true
}, "Oh, and you may even need to catch Falling Beesmas Lights in certain quests. So start practicing!", "Anyways, thank you for the help. Happy Honeydays!";
    v106.Say = v107;
    v96.Finish = v106;
    p93:AddOverrideEvent(v96);
end;

function v1.InitPolarBear(p115) -- Line: 1942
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
                Flags = { "Polar BearXmas2026" }
            } },
        Start = {
            Say = { "It\'s a good time of year to be a polar bear!" }
        },
        Options = {
            {
                Text = "Give Present to Polar Bear.",
                ActionTag = "GivePresentPolar BearXmas2026",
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
                        Flags = { "Polar BearXmas2026" }
                    } },

                Action = function(p116) -- Line: 1987, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p116);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p116, "Polar BearXmas2026");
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
                            Type = "Bitterberry",
                            Amount = 25,
                            IgnoreCap = true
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
                    Say = { "My cousin Bee Bear\'s entire identity is centered around Beesmas.", "At first our family thought it was weird, but we\'ve become supportive over the years.", "Beesmas brings Bee Bear joy and gives him a sense of purpose.", "Who are we to judge? We all have our quirks.", "Me, I\'m obsessed with cooking. So I hope you brought a cooking related gift!", "Come on, let me see what you brought.", "...(krumple krumple)...", "Cute! It\'s a Frosty Bee oven mitt!", "I could have really used this to grab what I\'m about to give you:", "The [Cast Iron Skillet Ornament]!", "With this on the tree, you\'ll receive these boosts:", "+25% Convert Rate", "+25% Capacity in the Pumpkin Patch", "And +3% Pollen from Colorless Bees! Works for their gathering and abilities!", "Well, good luck on the rest of your Bee Bear quests.", "Merry Beesmas!" }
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
            Name = "PolarBearXmas26",
            DisplayName = "Polar Bear\'s Beesmas Feast",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 10000000
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 7200
                }, {
                    Type = "Defeat Puffshrooms",
                    Zone = "Pumpkin Patch",
                    Amount = 10
                }, {
                    Type = "Defeat Puffshrooms",
                    Zone = "Strawberry Field",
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
                    Item = "GingerbreadBear",
                    Amount = 10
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
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v118 = {};
    local v119 = {};
    local v120 = {
        Text = "As you can see, I haven\'t even begun the Beesmas Feast...",
        DelayPresses = 1
    };
    local u121 = nil;
    local u122 = nil;
    local u123 = "Beesmas Feast";
    local u124 = nil;
    local u125 = nil;

    function v120.Cutscene() -- Line: 63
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

    v119[1], v119[2], v119[3], v119[4], v119[5], v119[6], v119[7], v119[8], v119[9], v119[10], v119[11], v119[12], v119[13], v119[14], v119[15] = "We\'re running behind on Beesmas big time.", "My cousin, Bee Bear, has been a bit distracted this year...", "In fact, we all have.", v120, "It\'s supposed to be the most special meal of the year!", "But with all that\'s been going on, I\'ve been lacking culinary inspiration...", "With your help, we may still be able to whip something tasty up in time!", {
    Text = "While I prepare the hors d\'oeuvres, you collect ingredients for the main course:",
    EndCutscene = true
}, "Collect 10,000,000 pollen from the Pumpkin Patch...", "Collect 2 hours of Satisfying Nectar...", "Pop 10 Puffshrooms in the Pumpkin Patch...", "Pop 10 Puffshrooms in the Strawberry Field...", "Pop 1 Rare Puffshroom...", "Collect 500 [Sunflower Seeds]...", "And collect 10 [Gingerbread Bears].";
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

    function v129.Cutscene() -- Line: 63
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

    function v129.Action() -- Line: 2295
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("PolarBearXmas26");
    end;

    v128[1], v128[2], v128[3], v128[4], v128[5], v128[6], v128[7], v128[8], v128[9], v128[10], v128[11], v128[12], v128[13], v128[14], v128[15], v128[16] = "Oh, there you are! The oven\'s been waiting.", v129, "...(sizzle)...", "Hmm, needs a little honey...", "...(dash dash)...", "...(stir)...", "No! Too much honey!", "...(splash splash)...", "...(chop)...", "You can\'t rush culinary perfection.", "...(stir)...", "...(stir stir)...", "...(chop)...(stir)...", {
    Text = "(ding!) Here we have it!",

    Action = function() -- Line: 2312, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("PolarBearXmas26");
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

function v1.InitBuckoBee(p136) -- Line: 2375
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
                Flags = { "Gifted Bucko BeeXmas2026" }
            } },
        Start = {
            Say = { "Looks chilly out there!" }
        },
        Options = {
            {
                Text = "Give Present to Gifted Bucko Bee.",
                ActionTag = "GivePresentGifted Bucko BeeXmas2026",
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
                        Flags = { "Gifted Bucko BeeXmas2026" }
                    } },

                Action = function(p137) -- Line: 2417, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p137);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p137, "Gifted Bucko BeeXmas2026");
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
                            Type = "Whirligig",
                            Amount = 25,
                            IgnoreCap = true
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
                    Say = { "Wait, don\'t tell me you\'ve brought a [Present]?", "Of all the beekeepers I\'ve met, you really are the coolest!", "One second, let me just try to unwrap this with my wings somehow...", "...(krumple krumple)...", "What\'s this? Oooh, it\'s a Slot Swapper.", "So these things can swap the positions of 2 bees in a hive, huh?", "Pretty neat. Although the HQ is my hive, and we don\'t have any slots.", "Thanks anyways! And now your gift, the [Snowman Ornament]!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Blue Flower Field and Pine Tree Forest", "and +15% Pollen from Bubbles!", "Hope that helps! Merry blue Beesmas!" }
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
            Name = "BuckoXmas26",
            DisplayName = "Bucko Bee\'s Snow Machine",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 500000000
                }, {
                    Type = "Collect Items",
                    Item = "Snowflake",
                    Amount = 1000
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Catch 500 Blue Bloom Petals.",
                    Tag = { "Petals", "Caught", "Blue" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 100,
                    Description = "Catch 100 Cyan Bloom Petals.",
                    Tag = { "Petals", "Caught", "Cyan" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 50,
                    Description = "Grow 50 Bamboo Shoots.",
                    Tag = { "RuneAnomalies", "BambooShootsGrown" }
                }, {
                    Type = "Collect Items",
                    Item = "BlueExtract",
                    VisibleSource = "Bamboo Shoots",
                    Amount = 10,
                    Source = { "Bamboo Shoot", "Bamboo Shoots Rank Reward" }
                }, {
                    Type = "Discover Hive Combos",
                    Combo = "HC332",
                    ComboName = "Explosively Cool",
                    Amount = 1
                }, {
                    Type = "Discover Hive Combos",
                    Combo = "HC376",
                    ComboName = "Blue Team Go!",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlueExtract",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "ComfortingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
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
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },
            Expiration = Value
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

    function v141.Cutscene() -- Line: 63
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

    v140[1], v140[2], v140[3], v140[4], v140[5], v140[6], v140[7], v140[8], v140[9], v140[10], v140[11], v140[12], v140[13], v140[14], v140[15], v140[16] = "Winter is when Blue Bees truly excel.", "We crave the crisp, cool air. We thrive in the soothing snow.", "But sometimes winters are just a bit too mild for our liking.", v141, "With this Snow Machine, we\'ll be able to summon Snow Storms on command!", "Unfortunately, construction is still under way.", "If you and your swarm pitch in, we should have it operational in no time.", {
    Text = "Time to paint this Beesmas white and blue:",
    EndCutscene = true
}, "Collect 500,000,000 pollen from the Bamboo Field...", "Collect 1,000 [Snowflakes]...", "Catch 500 Blue Bloom Petals...", "Catch 100 Cyan Bloom Petals...", "Grow 50 Bamboo Shoots...", "Collect 10 [Blue Extracts] from Bamboo Shoots...", "Discover the \"Explosively Cool\" Hive Combo...", "And discover the \"Blue Team Go!\" Hive Combo.";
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

    function v150.Cutscene() -- Line: 63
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

    function v150.Action() -- Line: 2822
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BuckoXmas26");
    end;

    v149[1], v149[2], v149[3], v149[4], v149[5], v149[6], v149[7] = "Beautiful! The Snow Machine is just about ready to go.", v150, {
    Text = "It\'s online! Now that\'s cool.",

    Action = function() -- Line: 2828, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BuckoXmas26");
    end
}, "Using the Snow Machine, you\'ll be able to summon Snow Storms on command every 2 hours.", "Think of all those [Snowflakes]. I bet your friends will really appreciate it too.", {
    Text = "We here at the Blue HQ can\'t thank you enough.",
    EndCutscene = true
}, "Now it\'s time to enjoy our Blue Beesmas!";
    v148.Say = v149;
    v138.Finish = v148;
    p136:AddOverrideEvent(v138);
end;

function v1.InitOnett(p157) -- Line: 2924
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local function getOnettHoneydayDialogue() -- Line: 2930
        return { "Placeholder" };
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
                Flags = { "OnettXmas2026" }
            } },
        Start = {
            Say = { "Is it snowing? I can\'t tell from in this... cave.." }
        },
        Options = {
            {
                Text = "Give Present to Onett.",
                ActionTag = "GivePresentOnettXmas2026",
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
                        Flags = { "OnettXmas2026" }
                    } },

                Action = function(p158) -- Line: 3168, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p158);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p158, "OnettXmas2026");
                    PlayerTools.Alert(p158, "🎁 Onett has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "Slot-Swapper",
                            Amount = 1,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "RuneShards",
                            Amount = 1,
                            IgnoreCap = true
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
                    Say = { "A [Present] for me? I\'ll try to act surprised!", "Oh boy, here I go opening it...", "...(krumple krumple)...", "Oh! It\'s a book about Ancient Greek art.", "Bet you\'ve heard me go on a rant before, huh!", "Well, thanks, I\'ve read it before and I\'ll read it again whenever I need to feel inspired.", "Now here\'s my gift to you: Claudesmas!", "...", "Just kidding! It\'s the [Candy Cane Reindeer Ornament]!", "With this on the Beesmas tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity on the Mountain Top Field", "and +20% Pollen from Tools!", "Hope your Honeydays are full of fun and quality time with those you love. Merry Beesmas!" }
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
            Name = "OnettXmas26",
            DisplayName = "Onett\'s Yard Art on The Lid",
            Theme = "Xmas",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Zone = "Mountain Top Field",
                    Amount = 100000000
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
                    Tag = "Lob",
                    Amount = 250,
                    Description = "Catch 250 Lobs."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 25,
                    Description = "Activate 25 Anomalies.",
                    Tag = { "RuneAnomalies", "Activated" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Activate a Hive Combo in the Retro Swarm Challenge, then complete Round 10 or higher.",
                    Tag = { "ClassicEvent", "HiveComboRound10" }
                },
                {
                    Type = "Earn Badges",
                    Set = "Hive Combo",
                    Tier = 2,
                    Amount = 1,
                    DescriptionOverride = "Earn the Hive Combo Hotshot Badge."
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Onett",
                    DescriptionOverride = "Obtain a Shining Star, Black Star, or Cyan Star Sticker to give to Onett.",
                    Pack = {
                        Category = "Sticker",
                        AnyOf = true,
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
                    Type = "Slot-Swapper",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "SuperSmoothie",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 50
                }, {
                    Category = "Eggs",
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v160 = {};
    local v161 = {};
    local v162 = {
        Text = "That\'s what\'s been on my mind as I\'ve been working on this. My yard art.",
        DelayPresses = 1
    };
    local u163 = nil;
    local u164 = nil;
    local u165 = "Onett\'s Lid Art";
    local u166 = nil;
    local u167 = nil;

    function v162.Cutscene() -- Line: 63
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

    v161[1], v161[2], v161[3], v161[4], v161[5], v161[6], v161[7], v161[8], v161[9] = "This can\'t be real, right? Is it all a dream?", "I mean, it\'s just crazy. So much of what I wanted to do, with the help of AI, I\'m doing it.", "And so I\'m finding myself even more clearly face to face with what my role is as a designer... or so it seems...", "In a world where every gesture can be fleshed into \"completion\", what does it mean to be an artist?", v162, "Creativity and labor. Identity in ever more minute gesture.", "The human element... er... right? The soul so to say. It\'s real, right?", {
    Text = "Right? But what is it?",
    EndCutscene = true
}, "What is it that AI can\'t do? That\'s what I need to find out to complete this piece.";
    v160.Say = v161;
    v159.Start = v160;
    local v169 = {};
    local v170 = {};
    local v171 = {
        Text = "But this is just the limits of our own logic -- right?",
        DelayPresses = 1
    };
    local u172 = "CameraPosBaby";
    local u173 = "CameraTargetBaby";
    local u174 = "Onett\'s Lid Art";
    local u175 = nil;
    local u176 = nil;

    function v171.Cutscene() -- Line: 63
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

    function v171.Action() -- Line: 3509
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("OnettXmas26");
    end;

    v170[1], v170[2], v170[3], v170[4], v170[5], v170[6], v170[7], v170[8], v170[9], v170[10], v170[11], v170[12], v170[13], v170[14], v170[15], v170[16] = "Oh! You finished my quest!", "And just in time. I was beginning to doubt whether there was an answer.", "Maybe even doubt if you were even a real person, and not just another macroer...", "Humanity... it all feels like it\'s starting to unravel...", v171, "This was implicit in all language. In objectivity itself!", {
    Text = "Liberty! Liberty! Set me free!",

    Action = function() -- Line: 3516, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("OnettXmas26");
    end
}, "Free through art! Free from the arbitrary constraints of what MUST be, free to do what we can! Free to create! Free like the bees!", "Free... right? Right? Right?", "Anyways, my yard art is done!", "And it\'s not just for looks: Now, you\'ll be able to gander at it once every 8 hours.", "When you do, it\'ll summon 3 temporary bees to join your swarm for 30 minutes.", "It\'ll also give you a variety of random gifts.", "And best of all, it\'ll summon a 🌟 Guiding Star 🌟 in a random field for you and your friends to use!", "Guiding Stars boost pollen, convert rate, and capacity for all players in the field.", "They usually go to fields you\'ve collected the least in, so they\'re a great way to catch up on your badges.";
    v170[17] = {
    Text = "Well, I feel better for now. Merry Beesmas!",
    EndCutscene = true
};
    v169.Say = v170;
    v159.Finish = v169;
    p157:AddOverrideEvent(v159);
end;

function v1.InitRileyBee(p178) -- Line: 3583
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
                Flags = { "Gifted Riley BeeXmas2026" }
            } },
        Start = {
            Say = { "I should have built a roof like Bucko Bee..." }
        },
        Options = {
            {
                Text = "Give Present to Gifted Riley Bee.",
                ActionTag = "GivePresentGifted Riley BeeXmas2026",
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
                        Flags = { "Gifted Riley BeeXmas2026" }
                    } },

                Action = function(p179) -- Line: 3627, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p179);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p179, "Gifted Riley BeeXmas2026");
                    PlayerTools.Alert(p179, "🎁 Gifted Riley Bee has given you some gifts! 🎁", "Festive");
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
                            Type = "Honeysuckle",
                            Amount = 25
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
                    Say = { "NUH-UH! You didn\'t! You DID!", "Let me open it, let me open it!", "...(krumple krumple)...", "AIN\'T NO WAY... Where\'d you even find this?", "It\'s a Lob Magnet! I\'ll never have to move again!!!", "My gift for you isn\'t as OP, but it\'s pretty good: the [Electric Candle Ornament]!", "With that on the Beesmas Tree, you\'ll receive these boosts:", "+25% Convert Rate", "+25% Capacity in the Rose Field and Mushroom Field", "and +15% Pollen from Flames!", "Merry Beesmas! Time to start lapping up those lobs." }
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
            Name = "RileyXmas26",
            DisplayName = "Riley Bee\'s Honeyday Candles",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Rose Field",
                    Amount = 500000000
                }, {
                    Type = "Collect Items",
                    Item = "SoftWax",
                    Amount = 100
                }, {
                    Type = "Collect Flame Heat",
                    Amount = 3600
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Fire Ant",
                    Amount = 10
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 500,
                    Description = "Defeat 500 Brambles.",
                    Tag = { "RuneAnomalies", "BramblesDefeated" }
                }, {
                    Type = "Collect Items",
                    Item = "RedExtract",
                    VisibleSource = "the Rosebud",
                    Amount = 10,
                    Source = { "Rosebud", "Rosebud Rank Reward" }
                }, {
                    Type = "Discover Hive Combos",
                    Combo = "HC343",
                    ComboName = "Mischief Maker",
                    Amount = 1
                }, {
                    Type = "Discover Hive Combos",
                    Combo = "HC375",
                    ComboName = "Red Team Go!",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 25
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
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 1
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
                    Type = "Xmas2026Tracker",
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

    function v183.Cutscene() -- Line: 63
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
}, "Collect 500,000,000 pollen from the Rose Field...", "Collect 100 Soft Waxes...", "Collect 1 hour of Flame Heat...", "Defeat 10 Fire Ants...", "Defeat 500 Brambles...", "Collect 10 [Red Extracts] from the Rosebud...", "Discover the \"Mischief Maker\" Hive Combo...";
    v182[17] = "And discover the \"Red Team Go!\" Hive Combo!";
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

    function v192.Cutscene() -- Line: 63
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

    function v192.Action() -- Line: 4067
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("RileyXmas26");
    end;

    v191[1], v191[2], v191[3], v191[4], v191[5], v191[6], v191[7], v191[8], v191[9] = "Go go go! Light em up!", v192, {
    Text = "Yaaaaaaaaaaay! We won\'t freeze to death!",

    Action = function() -- Line: 4073, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("RileyXmas26");
    end
}, "With the Honeyday Candles lit, the Red Bees are back in action!", "Now every 4 hours, you can use it to recruit 3 temporary Red Bees for 30 minutes...", "And it\'ll also give you some Wax! Usually [Soft Wax], but sometimes rarer ones!", {
    Text = "Thank you so much! Now I can finally start enjoying Beesmas!",
    EndCutscene = true
}, "And I hope you can as well! Have fun out there!", "Just don\'t you dare help Bucko Bee with that Snow Machine, got it?";
    v190.Say = v191;
    v180.Finish = v190;
    p178:AddOverrideEvent(v180);
end;

function v1.InitDapperBear(p199) -- Line: 4181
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
                Flags = { "Dapper BearXmas2026" }
            } },
        Start = {
            Say = { "You\'re free to warm yourself up in my shop." }
        },
        Options = {
            {
                Text = "Give Present to Dapper Bear.",
                ActionTag = "GivePresentDapper BearXmas2026",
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
                        Flags = { "Dapper BearXmas2026" }
                    } },

                Action = function(p200) -- Line: 4221, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p200);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p200, "Dapper BearXmas2026");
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
                    Say = { "Somehow I knew you\'d get something for me this year.", "We\'re on the same page. I\'ve been thinking about you too.", "I\'ll go ahead and open my gift now.", "...(krumple krumple)...", "Ooo. A Rosebud essence perfume.", "Let me try it out.", "...(spritz spritz)...", "Oh, that\'s real nice.", "You know, scent is so overlooked in the realm of self-expression.", "Crazy considering it\'s usually your first impression.", "Now, I just so happened to get you something fragrant as well: the [Potpourri Ornament].", "It\'s filled with flowers and leaves I grew in my Planters. Smells like Beesmas!", "With this on the tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Dandelion Field", "And +5% Nectar.", "Now we\'ll both be smelling sweet. Happy Honeydays!" }
                }
            },
            {
                Text = "Talk to Dapper Bear."
            }
        }
    });
    local v202 = {};
    local v203 = {};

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

    local v204 = {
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
            Name = "DapperBearXmas26",
            DisplayName = "Dapper Bear\'s Samovar",
            Theme = "Xmas",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 25000000
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Refreshing",
                    Amount = 28800
                },
                {
                    Type = "Collect Nectar",
                    NectarType = "Comforting",
                    Amount = 28800
                },
                {
                    Type = "Collect Tokens",
                    DisplayAsFrom = "Planters",
                    Tag = "Planter",
                    Amount = 500
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 50,
                    Description = "Catch 50 Green Bloom Petals.",
                    Tag = { "Petals", "Caught", "Green" }
                },
                {
                    Type = "Discover Hive Combos",
                    Combo = "HC467",
                    ComboName = "Leafy Landmines",
                    Amount = 1
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Dapper Bear",
                    Pack = {
                        Category = "Sticker",
                        TypeShift = 3,
                        Amount = 5,
                        Type = { "Spatulate Leaf", "Lanceolate Leaf", "Lyrate Leaf", "Reniform Leaf", "Rhomboid Leaf", "Elliptic Leaf", "Cordate Leaf", "Oblique Leaf", "Cunate Leaf", "Hastate Leaf" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Dapper Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Flying Brave Bee", "Flying Rad Bee", "Flying Ninja Bee", "Wobbly Looker Bee", "Drooping Stubborn Bee" }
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
                    Type = "Slot-Swapper",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "NectarShowerVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v205 = {};
    local v206 = {};
    local v207 = {
        Text = "Bet you\'d like some nice warm Nectar, huh?",
        DelayPresses = 1
    };
    local u208 = "CamDialoguePos";
    local u209 = nil;
    local u210 = "Samovar";
    local u211 = nil;
    local u212 = nil;

    function v207.Cutscene() -- Line: 63
        -- upvalues: u210 (copy), u209 (ref), u208 (ref), u211 (copy), u212 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u209 then
            u209 = "CameraTarget";
        end;

        local v213 = game.Workspace.Toys[u210]:FindFirstChild(u209);
        local Position = v213.Position;

        if not u208 then
            u208 = "CameraPos";
        end;

        local WorldPosition = v213:FindFirstChild(u208).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u211 or 1, u212 or 9999999999999);
    end;

    v206[1], v206[2], v206[3], v206[4], v206[5], v206[6], v206[7], v206[8], v206[9], v206[10] = "It sure is cold this time of year. Just look at you - face flushed, red cheeks.", "Lucky for me, I\'ve got this snazzy coat. As well insulated as it is stylish.", "And I keep the temperature nice and cozy in my shop no matter what.", "But your bees must be freezing out there in the fields.", v207, "Well, if you help me polish up my Samovar, there\'ll be plenty to go around.", "A Samovar is a traditional device originating from Russia usually used for tea.", "But I like to use it for warming Nectar, and to reconstitute dried [Honeysuckles].", {
    Text = "Help me complete this quest, and I\'ll let you use it free of charge.",
    EndCutscene = true
}, "Well, apart from the leaf Stickers I\'ll need you to get. Those will be your fee, heh.";
    v205.Say = v206;
    v204.Start = v205;
    local v214 = {};
    local v215 = {};
    local v216 = {
        Text = "Well, let\'s go ahead and polish the Samovar right up.",
        DelayPresses = 1
    };
    local u217 = "CamDialoguePos";
    local u218 = nil;
    local u219 = "Samovar";
    local u220 = nil;
    local u221 = nil;

    function v216.Cutscene() -- Line: 63
        -- upvalues: u219 (copy), u218 (ref), u217 (ref), u220 (copy), u221 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u218 then
            u218 = "CameraTarget";
        end;

        local v222 = game.Workspace.Toys[u219]:FindFirstChild(u218);
        local Position = v222.Position;

        if not u217 then
            u217 = "CameraPos";
        end;

        local WorldPosition = v222:FindFirstChild(u217).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u220 or 1, u221 or 9999999999999);
    end;

    function v216.Action() -- Line: 4636
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("DapperBearXmas26", "CamDialoguePos");
    end;

    v215[1], v215[2], v215[3], v215[4], v215[5], v215[6], v215[7], v215[8], v215[9], v215[10], v215[11], v215[12] = "That was quicker than I expected! You must be thirsty.", v216, "...(scrub scrub)...", {
    Text = "Mmhmm, shiny! A Diamond Bee in the rough.",

    Action = function() -- Line: 4643, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("DapperBearXmas26", "CamDialoguePos");
    end
}, "As pretty as the day I thrifted it.", "Now that it\'s ready, you can use the Samovar once every 6 hours for some Nectar, [Honeysuckles], and other rewards", "The Nectar you get will always be a random type, and starts at 1 hour.", "Each time you use it, the amount of Nectar goes up by 5 minutes (up to 4 hours).", "As the Samovar\'s brew gets stronger, you\'ll also get more [Honeysuckles].", {
    Text = "Use it enough and you might be surprised how much joy it can bring you.",
    EndCutscene = true
}, "I hope it keeps you warm out there while you\'re grinding away in the snow.", "Happy Honeydays! Check in with you soon.";
    v214.Say = v215;
    v204.Finish = v214;
    p199:AddOverrideEvent(v204);
end;

function v1.InitStickBug(p223) -- Line: 4772
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p223:AddOverrideEvent({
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
                Flags = { "Stick BugXmas2026" }
            } },
        Start = {
            Say = { "You beekeepers are funny with your seasonal traditions." }
        },
        Options = {
            {
                Text = "Give Present to Stick Bug.",
                ActionTag = "GivePresentStick BugXmas2026",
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
                        Flags = { "Stick BugXmas2026" }
                    } },

                Action = function(p224) -- Line: 4814, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p224);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p224, "Stick BugXmas2026");
                    PlayerTools.Alert(p224, "🎁 Stick Bug has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "LoadedDice",
                            Amount = 3,
                            IgnoreCap = true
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

                        if ItemPackages.CanGive(v, Stats, p224) then
                            ItemPackages.Give(v, Stats, p224);
                        end;
                    end;

                    local StickBugChallenge = require(game.ServerStorage.StickBugChallenge);

                    if StickBugChallenge.IsRunning() then
                        return;
                    end;

                    local v225 = require(game.ServerStorage.PlayerTools).CheckStatReqs(p224, { {
                            Type = "Completed Quests",
                            Quests = { "StickBugXmas26" }
                        } }) and {
                        Festive = true
                    } or nil;
                    StickBugChallenge.Run(p224, v225);
                end,

                Response = {
                    Say = { "I won\'t judge though. We all move to our own beat.", "So, let\'s see what you\'ve brought me.", "...(krumple krumple)...", "It\'s a cool little metronome!", "This funky device helps us all synchronize to the same beat.", "This\'ll help the Nymphs march in step.", "As for me, though... I\'m always on rhythm.", "Now for your gift: it\'s the [Partridge In A Stick Bug Ornament].", "With that on the tree, you\'ll receive the following boosts:", "+25% Convert Rate...", "+25% Capacity on the Cactus Field and Pepper Patch...", "And +5% Gifted Bee Pollen.", "Hope you find it useful. But first, let\'s dance." }
                }
            },
            {
                Text = "Talk to Stick Bug."
            }
        }
    });
    local v227 = {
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
            Name = "StickBugXmas26",
            DisplayName = "Stick Bug\'s Nymph Hats",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 5000000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 2000000000
                }, {
                    Type = "Collect Tokens",
                    DisplayAsFrom = "Stick Bug",
                    Tag = "Stick Bug",
                    Amount = 5000
                }, {
                    Type = "Collect Tokens",
                    DisplayAsFrom = "Stick Bug Defense Totems",
                    Tag = "Defense Totem",
                    Amount = 4000
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 50,
                    Description = "Defeat 50 Tenacious Brambles.",
                    Tag = { "RuneAnomalies", "TenaciousBramblesDefeated" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "DiscardedBeequips",
                    Amount = 50,
                    UnitName = "Beequips",
                    Description = "\"Donate\" 50 Beequips to the Nymphs by discarding them."
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Cogmower",
                    Amount = 10
                }, {
                    Type = "Obtain To Give",
                    NPC = "Stick Bug",
                    Pack = {
                        Category = "Sticker",
                        Type = "Walking Stick Nymph",
                        Amount = 1
                    }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 250000000000
                }, {
                    Category = "Eggs",
                    Type = "Turpentine",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Beequip",
                    Type = "Pinecone",
                    Amount = 1,
                    Quality = { 0.5, 1 }
                }, {
                    Category = "Eggs",
                    Type = "RuneShards",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "LoadedDice",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },

            OnComplete = function(u226) -- Line: 5144, Name: OnComplete
                task.spawn(function() -- Line: 5145
                    -- upvalues: u226 (copy)
                    task.wait(2);

                    if not require(game.ServerStorage.PlayerTools).IsActive(u226) then
                        return;
                    end;

                    local StickBugChallenge = require(game.ServerStorage.StickBugChallenge);

                    if StickBugChallenge.IsRunning() then
                        return;
                    end;

                    StickBugChallenge.Run(u226, {
                        Festive = true
                    });
                end);
            end,

            Expiration = Value
        }
    };
    local v228 = {};
    local v229 = {};
    local v230 = {
        Text = "The Stick Nymphs have definitely noticed. And now they want in on the fashion fun.",
        DelayPresses = 1
    };
    local u231 = nil;
    local u232 = nil;
    local u233 = "Festive Nymphs";
    local u234 = nil;
    local u235 = nil;

    function v230.Cutscene() -- Line: 63
        -- upvalues: u233 (copy), u232 (ref), u231 (ref), u234 (copy), u235 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u232 then
            u232 = "CameraTarget";
        end;

        local v236 = game.Workspace.Toys[u233]:FindFirstChild(u232);
        local Position = v236.Position;

        if not u231 then
            u231 = "CameraPos";
        end;

        local WorldPosition = v236:FindFirstChild(u231).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u234 or 1, u235 or 9999999999999);
    end;

    v229[1], v229[2], v229[3], v229[4], v229[5], v229[6] = "Hey there flesh-bug.", "Your bees are looking pretty fresh with their Beesmas Beequips.", v230, "They\'re pretty bummed about being left out. Can\'t even get them to dance.", "We\'ve got to cheer them up. Think you could help me make some hats for the nymphs?", {
    Text = "If you do, I\'ll make it worth your while.",
    EndCutscene = true
};
    v228.Say = v229;
    v227.Start = v228;
    local v237 = {};
    local v238 = {};
    local v239 = {
        Text = "Here you go little twigs - looking good.",
        DelayPresses = 1
    };
    local u240 = nil;
    local u241 = nil;
    local u242 = "Festive Nymphs";
    local u243 = nil;
    local u244 = nil;

    function v239.Cutscene() -- Line: 63
        -- upvalues: u242 (copy), u241 (ref), u240 (ref), u243 (copy), u244 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u241 then
            u241 = "CameraTarget";
        end;

        local v245 = game.Workspace.Toys[u242]:FindFirstChild(u241);
        local Position = v245.Position;

        if not u240 then
            u240 = "CameraPos";
        end;

        local WorldPosition = v245:FindFirstChild(u240).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u243 or 1, u244 or 9999999999999);
    end;

    function v239.Action() -- Line: 5243
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("StickBugXmas26");
    end;

    v238[1], v238[2], v238[3], v238[4], v238[5], v238[6], v238[7], v238[8] = "That kind of hurt. I\'m not complaining. We got the hats.", "Now let\'s take all that stuff you gathered and turn them into hats somehow.", v239, "Now that the Stick Nymphs have hats, Festive Nymphs may spawn during challenges you start with me.", "Festive Nymphs give improved loot, and grant a stack of \"Festive Nymph Blessing\" when you defeat them.", "That blessing gives bonus Capacity, Instant Bee Gather Conversion, Honey Per Pollen, and Bee Attack.", "It stacks up to 250 times and lasts 8 hours. Should be a nice boost to your hive.", {
    Text = "Seems like the Nymphs are ready to dance.",
    EndCutscene = true
};
    v237.Say = v238;
    v227.Finish = v237;
    p223:AddOverrideEvent(v227);
end;

function v1.InitRoboBearOptions(p246, p247) -- Line: 5345
    -- upvalues: Value (copy)
    p246:AddOverrideEvent({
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
                Flags = { "Robo BearXmas2026" }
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
                ActionTag = "GivePresentRobo BearXmas2026",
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
                        Flags = { "Robo BearXmas2026" }
                    } },

                Action = function(p248) -- Line: 5394, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p248);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p248, "Robo BearXmas2026");
                    PlayerTools.Alert(p248, "🎁 Robo Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25
                        }, {
                            Category = "Eggs",
                            Type = "Micro-Converter",
                            Amount = 5,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "RoboPass",
                            Amount = 5,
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

                        if ItemPackages.CanGive(v, Stats, p248) then
                            ItemPackages.Give(v, Stats, p248);
                        end;
                    end;
                end,

                Response = {
                    Say = { "CHARITABLE GIFT DETECTED", "I am shocked and I am thankful and I will open this package now.", ">> Commencing Unwrapping Sequence", "...(krumple krumple)...", "I\'ve been gifted a Post-Quantum Cryptography Encryption chip.", "With this, I will be able to keep my challenges marginally more secure until the technological singularity occurs.", "I will gladly accept this and offer you this in return: the [Digital Pet Ornament]!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+10% Capacity", "+25% Capacity in the Spider Field", "+10% Pollen from Event Bees", "And +5% Pollen from Duped Abilities!", ">> GIFT EXCHANGE SEQUENCE COMPLETE: OUTCOME SUCCESS" }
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

                Action = function(p249) -- Line: 5527, Name: Action
                    if not require(game.ServerStorage.PlayerTools).GetStats(p249) then
                        return;
                    end;

                    local PlayerTools = require(game.ServerStorage.PlayerTools);

                    if PlayerTools.CheckStatReqs(p249, { {
                            Type = "During Robo Bear Challenge"
                        } }) then
                        return;
                    end;

                    require(game.ReplicatedStorage.ItemPackages);
                    local v250 = {
                        Category = "Eggs",
                        Type = "RoboPass",
                        Amount = 1
                    };

                    if not PlayerTools.HasItem(p249, v250) then
                        return;
                    end;

                    PlayerTools.TakeItem(p249, v250);
                    require(game.ServerStorage.RoboBearChallenge).RunForPlayer(p249);
                end,

                Response = {
                    Say = { "> INITIATING Challenge-Type: ROBO BEAR", "> 3.. 2.. 1.. *BEEEEEEEEEEP*" }
                }
            },
            {
                Text = "Explain the rules.",
                Response = {
                    Say = p247
                }
            }
        }
    });
end;

function v1.InitRoboBearQuest(p251, p252) -- Line: 5591
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local v253 = {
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
                Quest = "RoboBearXmas26",
                Negate = true
            },
            {
                Type = "Completed Quests",
                Quests = { "Robo1" }
            }
        },
        Quest = {
            Name = "RoboBearXmas26",
            DisplayName = "Robo Bear\'s Party Cake",
            Theme = "Xmas",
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
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCHiveCombosActivated",
                    Amount = 32,
                    Description = "Activate 32 Hive Combos in Robo Bear\'s Challenge."
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Golden Cogmower",
                    Amount = 8
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Make Honey",
                    Amount = 4
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Collect Mountain Top Field Pollen",
                    Amount = 2
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Convert Pollen",
                    Amount = 2
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCAutocompletePurchased",
                    Amount = 1,
                    Description = "Purchase the Autocomplete Upgrade in Robo Bear\'s Challenge."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCDDoSPurchased",
                    Amount = 1,
                    Description = "Purchase the DDoS Upgrade in Robo Bear\'s Challenge."
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Robo Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Barcode", "Pink Cupcake" }
                    }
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
                    Type = "Neonberry",
                    Amount = 32,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 16
                }, {
                    Category = "Eggs",
                    Type = "BloomShaker",
                    Amount = 8,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RuneShards",
                    Amount = 4
                }, {
                    Category = "Eggs",
                    Type = "SuperSmoothie",
                    Amount = 2,
                    IgnoreCap = true
                }, {
                    Category = "Beequip",
                    Type = "Sweatband",
                    Amount = 1,
                    Quality = { 0.6, 1 }
                }, {
                    Category = "Eggs",
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v254 = {};
    local v255 = {};
    local v256 = {
        Text = "For that reason, I have begun assembling the foundations for a Robo Party Cake.",
        DelayPresses = 1
    };
    local u257 = nil;
    local u258 = nil;
    local u259 = "Robo Party Cake";
    local u260 = nil;
    local u261 = nil;

    function v256.Cutscene() -- Line: 63
        -- upvalues: u259 (copy), u258 (ref), u257 (ref), u260 (copy), u261 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u258 then
            u258 = "CameraTarget";
        end;

        local v262 = game.Workspace.Toys[u259]:FindFirstChild(u258);
        local Position = v262.Position;

        if not u257 then
            u257 = "CameraPos";
        end;

        local WorldPosition = v262:FindFirstChild(u257).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u260 or 1, u261 or 9999999999999);
    end;

    v255[1], v255[2], v255[3], v255[4], v255[5], v255[6], v255[7], v255[8], v255[9], v255[10], v255[11], v255[12], v255[13] = "*BEEP* *BOOP* *BEEP BEEP*", ">> Commencing Anniversary Celebratory Sequence", "Dear User, I am pleased to inform you that this game, Bee Swarm Simulator,", "Is nearly 9 years old!", v256, "As you may be able to deduce, the cake has not finished loading.", "I require your assistance to assemble the remainder.", "If you complete the cake, you\'ll be able to host Robo Parties", "And surprise the entire server with a celebratory robot invasion!", {
    Text = "One moment please.",
    EndCutscene = true
}, ">> UPLOADING QUEST TO USER\'S QUEST MENU", ">> UPLOAD COMPLETE", "Good Luck!";
    v254.Say = v255;
    v253.Start = v254;
    local v263 = {};
    local v264 = {};
    local v265 = {
        Text = ">> UPLOADING CAKE PARTS TO SCAFFOLDING",
        DelayPresses = 1
    };
    local u266 = nil;
    local u267 = nil;
    local u268 = "Robo Party Cake";
    local u269 = nil;
    local u270 = nil;

    function v265.Cutscene() -- Line: 63
        -- upvalues: u268 (copy), u267 (ref), u266 (ref), u269 (copy), u270 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u267 then
            u267 = "CameraTarget";
        end;

        local v271 = game.Workspace.Toys[u268]:FindFirstChild(u267);
        local Position = v271.Position;

        if not u266 then
            u266 = "CameraPos";
        end;

        local WorldPosition = v271:FindFirstChild(u266).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u269 or 1, u270 or 9999999999999);
    end;

    function v265.Action() -- Line: 5885
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("RoboBearXmas26");
    end;

    v264[1], v264[2], v264[3], v264[4], v264[5], v264[6], v264[7], v264[8], v264[9], v264[10], v264[11], v264[12], v264[13], v264[14], v264[15], v264[16] = "*BEEP* *BOOP* *BEEP BEEP*", "QUEST COMPLETION DETECTED", "Good work User!", "We\'re now able to assemble the remaining elements of the Robo Party Cake", v265, "...", {
    Text = ">> CAKE ASSEMBLED! READY TO PARTY",

    Action = function() -- Line: 5892, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("RoboBearXmas26");
    end
}, "Now that this delicious cake is complete, you can initiate a Robo Party once every 3 hours.", "When you do, an assortment of Party Robots will spawn all over the map.", "You and the rest of the players in the server will have 3 minutes to defeat them.", "Defeating Party Robots can grant items and [Robo Party Blessing].", "Defeating all the robots grants bonus rewards and blessing, and ranks up your cake!", "But failing to defeat all the robots in 3 mins ranks your cake down : (", "The higher the rank, the stronger the robots, and the better your rewards.", {
    Text = "Work together with other players to complete your Robo Parties.",
    EndCutscene = true
}, "Teamwork is optimal for maximizing jubilation, and benefits everyone.";
    v264[17] = "Happy Anniversary! And Good Luck!";
    v263.Say = v264;
    v253.Finish = v263;
    p251:AddOverrideEvent(v253);
end;

function v1.InitSpiritBear(p272) -- Line: 5950
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p272:AddOverrideEvent({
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
                Flags = { "Spirit BearXmas2026" }
            } },
        Start = {
            Say = { "Mmmm...mhmm...(she\'s murmuring to herself with her eyes closed)..." }
        },
        Options = {
            {
                Text = "Give Present to Spirit Bear.",
                ActionTag = "GivePresentSpirit BearXmas2026",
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
                        Flags = { "Spirit BearXmas2026" }
                    } },

                Action = function(p273) -- Line: 5994, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p273);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p273, "Spirit BearXmas2026");
                    PlayerTools.Alert(p273, "🎁 Spirit Bear has given you some gifts! 🎁", "Festive");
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
                            Type = "BloomShaker",
                            Amount = 3,
                            IgnoreCap = true
                        }, {
                            Category = "Ornament",
                            Type = "Memory Match"
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p273) then
                            ItemPackages.Give(v, Stats, p273);
                        end;
                    end;

                    require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
                    require(game.ServerStorage.GameEffectsServer).Run({
                        Type = "WindySwarm",
                        Field = "Dandelion Field",
                        Count = 1,
                        Level = 8
                    });
                    task.spawn(function() -- Line: 6037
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
                        "We still ate a lot of the same food, did similar customs, it just felt a little more... off the cuff.",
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
                        "Those debts are long gone, and here I am countless years later still reminiscing about our trees.",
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
    local v275 = {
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
            Name = "SpiritBearXmas26",
            DisplayName = "Spirit Bear\'s Galentine\'s Shrine",
            Theme = "Xmas",
            Requirements = { {
                    Type = "Before Deadline",
                    Deadline = 1801461600,
                    Negate = true
                } },
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 4000000000
                }, {
                    Type = "Collect Goo",
                    Zone = "Rose Field",
                    Amount = 40000000
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 4000,
                    Description = "Catch 4,000 White Bloom Petals.",
                    Tag = { "Petals", "Caught", "White" }
                }, {
                    Type = "Collect Tokens",
                    DisplayAsFrom = "Wild Windy Bee",
                    Tag = "Windy Bee",
                    Amount = 1100
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "LobBounces",
                    Amount = 400,
                    Description = "Let Lobs bounce 400 times."
                }, {
                    Type = "Share Jelly Beans",
                    Amount = 400
                }, {
                    Type = "Match Pairs",
                    Amount = 80
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Grow a Rosebud to Level 10.",
                    Tag = { "RuneAnomalies", "RosebudReachedLevel", "10" }
                }, {
                    Type = "Donate To Wind Shrine",
                    Item = "StarJelly",
                    Amount = 1
                }, {
                    Type = "Obtain To Give",
                    NPC = "Spirit Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Shrugging Heart", "Pale Heart", "Petal Wand", "Pink Chair" }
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
                    Type = "PinkBalloon",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SoftWax",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "BloomShaker",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 100
                }, {
                    Category = "Eggs",
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },

            OnComplete = function(p274) -- Line: 6572, Name: OnComplete
                require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
            end,

            Expiration = Value
        }
    };
    local v276 = {};
    local v277 = { "Hmm... Is it really still Beesmas?", "It seems to last longer each year.", "What? Don\'t get me wrong! I adore Beesmas, truly!", "It\'s the 🎵 muh-most wonderful time... of the year 🎵, after all!", "But it\'s still just one of the times of the year, mhm.", "And that\'s what makes it special. The fact that it comes and goes.", "Honeydays of all sorts speckle our years with distinctive moments of delight.", "These traditions create a magical and familiar rhythm, which accents the natural song of the seasons.", "They bring us joy and give us respite. They anchor us to the past, while keeping us looking forward to the future.", "You can\'t fight the rhythm, dear! Don\'t swim against a current. Never spit into the wind.", "What I mean to say is, well, Beesmas is just one act, and the show must go on!", "(She reaches into her belt bag)", "...", "(She tosses heart shaped confetti into the air)", "🎵 Love is in the air! 🎵", "Heheh! Do you feel it?" };
    local v278 = {
        Text = "Each Galentine\'s Day, I decorate the Wind Shrine with lovely hearts and bows.",
        DelayPresses = 1
    };
    local u279 = nil;
    local u280 = nil;
    local u281 = "Galentines Shrine";
    local u282 = nil;
    local u283 = nil;

    function v278.Cutscene() -- Line: 63
        -- upvalues: u281 (copy), u280 (ref), u279 (ref), u282 (copy), u283 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u280 then
            u280 = "CameraTarget";
        end;

        local v284 = game.Workspace.Toys[u281]:FindFirstChild(u280);
        local Position = v284.Position;

        if not u279 then
            u279 = "CameraPos";
        end;

        local WorldPosition = v284:FindFirstChild(u279).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u282 or 1, u283 or 9999999999999);
    end;

    v277[17], v277[18], v277[19], v277[20], v277[21], v277[22], v277[23], v277[24], v277[25], v277[26], v277[27], v277[28], v277[29], v277[30], v277[31], v277[32] = "(Cough)", "🎵 It\'s the tiiime of the seeeason for loviiing!🎵 ", "Ok ok, enough singing. You\'re frightening the bees again, Spirit Bear.", "And don\'t worry, dear. I\'m not asking you out on a date.", "But I do need your help.", "You see, one of my most cherished Honeydays is nearly here...", "Galentine\'s Day! A special day which commemorates love, and how it moves us all like a swift breeze!", "No, not Valentine\'s Day, dear. GALEntines. Gale is another word for wind.", v278, "But old Spirit Bear is just not feeling up to it this year. Booo!", "Without the Galentine\'s Day decorations, there\'s nothing to balance out all this", "(She waves her Petal Wand around)", "All this Beesmas. We need those hearts on the Shrine, dear. It\'s imperative.", "...", "What\'s wrong? Your bees don\'t want Beesmas to end?", "Oh, I know, sweethearts, I know. We all wish the magic could last forever!";
    v277[33], v277[34], v277[35], v277[36], v277[37], v277[38], v277[39], v277[40], v277[41], v277[42], v277[43], v277[44], v277[45], v277[46], v277[47], v277[48] = "But Galentine\'s Day is a whole other type of magic - and just as fun!", "The magic of loooove!", "Yes yes I know. Love isn\'t as much fun as toys and gifts.", "But Spirit Bear likes what she likes, and every year she likes seeing a dolled up Wind Shrine on Galentine\'s Day.", "Frankly, I don\'t care about the winds of love. Took down my sails ages ago (although I got good use out of them).", "But I do very much care about keeping things pretty around here.", "...", {
    Text = "Tell you what, if you decorate the Wind Shrine, I\'ll give you something special.",
    EndCutscene = true
}, "My Winter Memory Match membership info! Heheh.", "You can\'t play Winter Memory Match without a membership, and you can\'t get new ones! I\'m grandfathered in.", "Winter Memory Match is a true delight. The prizes are outstanding, from my experience.", "If you want to play Winter Memory Match, all you need to do is liven up that Shrine.", "Hearts and bows, and a fresh coat of paint. It\'ll be just lovely!", "(Cough)", "Excuse me, dear. I\'m not feeling so well.", "I\'m not sick. When you get to my age some days are just coughing days.";
    v277[49], v277[50], v277[51], v277[52], v277[53], v277[54], v277[55], v277[56], v277[57] = "...", "You wouldn\'t subject an old coughing bear to the fumes of Galentine\'s Day paint, though, would you?", "I didn\'t think so. Oooh, you\'re a real sweetheart.", "So go on now! Go make the Shrine pretty for Spirit Bear!", "And who knows, maybe the Galentine\'s Shrine will help you find a little sweetheart of your own!", "Heheh. Oh, I\'m just teasing you.", "No room for romance in the busy life of a honeymaker. Isn\'t that right?", "(Cough)", "Ach.";
    v276.Say = v277;
    v275.Start = v276;
    local v285 = {};
    local v286 = {};
    local v287 = {
        Text = "Looks like your bees are finishing it up just now...",
        DelayPresses = 1
    };
    local u288 = nil;
    local u289 = nil;
    local u290 = "Galentines Shrine";
    local u291 = nil;
    local u292 = nil;

    function v287.Cutscene() -- Line: 63
        -- upvalues: u290 (copy), u289 (ref), u288 (ref), u291 (copy), u292 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u289 then
            u289 = "CameraTarget";
        end;

        local v293 = game.Workspace.Toys[u290]:FindFirstChild(u289);
        local Position = v293.Position;

        if not u288 then
            u288 = "CameraPos";
        end;

        local WorldPosition = v293:FindFirstChild(u288).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u291 or 1, u292 or 9999999999999);
    end;

    function v287.Action() -- Line: 6955
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("SpiritBearXmas26");
    end;

    v286[1], v286[2], v286[3], v286[4], v286[5], v286[6], v286[7], v286[8], v286[9], v286[10], v286[11], v286[12], v286[13], v286[14], v286[15], v286[16] = "(Yawn)", "All aboard the gravy trai-", "Oh! Oh. I\'m up, I\'m up.", "Still winter, huh?", "...(She closes her eyes again)...", "...", "Hmmm, just savoring that cool soothing air...", "...", "....", "I\'m up. Don\'t worry.", "...", "(Yawn)", "(She jolts open her eyes and straightens up a bit)", "Ok! Let\'s see what you\'ve done with the shrine.", v287, {
    Text = "Ooo how lovely! Certainly worth getting up for!",

    Action = function() -- Line: 6961, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("SpiritBearXmas26");
    end
};
    v286[17], v286[18], v286[19], v286[20], v286[21], v286[22], v286[23], v286[24], v286[25], v286[26], v286[27], v286[28], v286[29], v286[30], v286[31], v286[32] = "It perfectly embodies the winds of love, which blow us around, leave us without a paddle.", "The winds in our sail that casts us away towards exotic shores", "Into embraces that are as warm as they are unfamiliar, might feel as right as they do wrong", "Those gales of chance we call romance - responsible for all love (and hate)", "That\'ve carved us out of formless wax, through an endless series of gentle breezes and violent gusts", "Bent our desires like the branches of a young and unsturdy tree, to conform with a greater movement", "That of love, which is us, became us, brings us together - all without a care for our say!", "A river doesn\'t ask a bend if it wants to be a pond.", "The moon doesn\'t ask the sea if it\'s ready to rise or fall.", "Time doesn\'t stop when you break your clock", "And the winds don\'t ask the trees when they\'d like to move their leaves!", "The Galentine\'s Shrine reminds us that we\'re all just a bunch of lost-in-love fools!", "Blown around by a greater force that both beyond us, and became us. True love!", {
    Text = "(Cough)",
    EndCutscene = true
}, "Mmhm.", "That\'s nice.";
    v286[33], v286[34], v286[35], v286[36], v286[37], v286[38], v286[39], v286[40], v286[41], v286[42], v286[43], v286[44], v286[45], v286[46], v286[47], v286[48] = "...(She gazes at the Galentine\'s Shrine)...", "How can I ever repay you and your bees?", "I know. I knooow.", "...(She digs around in her Petal Belt)...", "...(She pulls out a rolled up piece of paper)...", "...(She leans over and whispers in your ear as she hands it over)...", "my winter memory match password. don\'t share it...", "with this, you can use the winter memory match. costs snowflakes. gives good stuff. shhhh, just take it.", "Ok! That\'s it!", "...", "No, no it\'s not.", "I forgot to mention: I\'ve heard - I can\'t confirm, but I\'ve heard...", "If you donate enough [Strawberries] to the Galentine\'s Shrine, you might just fall in love!", "With who or what? Who knows! That\'s the beauty of it.", "If you\'re feeling adventurous, you could give it a try.", "I\'m not saying you should, I\'m no Aphrodite.";
    v286[49], v286[50], v286[51], v286[52], v286[53], v286[54], v286[55] = "But you can, if you like. It\'s Beesmas, you can do whatever you like during Beesmas.", "Thank you dear for all your hard work! I promise I won\'t hibernate this winter so that I can admire it.", "(Yawn)", "I won\'t hibernate, no. I\'ll just...", "I\'ll just nap here and there...", "...", "Cause it\'s so, soo cold in the winter...";
    v285.Say = v286;
    v275.Finish = v285;
    p272:AddOverrideEvent(v275);
end;

function v1.InitGummyBear(p294) -- Line: 7217
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local u295 = { {
            Type = "Completed Quests",
            Quests = { "GummyBearXmas26" }
        } };

    local function tpPlayerBack(p296) -- Line: 7230
        local Character = p296.Character;

        if not Character then
            return;
        end;

        local SpawnPos = p296:WaitForChild("SpawnPos", 1);

        if SpawnPos and SpawnPos.Value.p.Y > -1000 then
            Character:MoveTo(SpawnPos.Value.Position);

            return;
        end;

        Character:MoveTo(workspace.SpawnLocation.Position + Vector3.new(0, 5, 0));
    end;

    p294:AddOverrideEvent({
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
                Flags = { "Gummy BearXmas2026" }
            } },
        Start = {
            Say = { "A beekeeper approaches, Gummy Bee!" }
        },
        Options = {
            {
                Text = "Give Present to Gummy Bear.",
                ActionTag = "GivePresentGummy BearXmas2026",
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
                        Flags = { "Gummy BearXmas2026" }
                    } },

                Action = function(p297) -- Line: 7288, Name: Action
                    -- upvalues: u295 (copy)
                    local PlayerTools = require(game.ServerStorage.PlayerTools);

                    if not PlayerTools.CheckStatReqs(p297, u295) then
                        return;
                    end;

                    local Stats = PlayerTools.GetStats(p297);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p297, "Gummy BearXmas2026");
                    PlayerTools.Alert(p297, "🎁 Gummy Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "RoboPass",
                            Amount = 5,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "RuneShards",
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

                        if ItemPackages.CanGive(v, Stats, p297) then
                            ItemPackages.Give(v, Stats, p297);
                        end;
                    end;
                end,

                Response = {
                    Say = function() -- Line: 7340, Name: Say
                        -- upvalues: u295 (copy)
                        return require(game.ReplicatedStorage.ClientStatTools).CheckReqs(u295) and { "What is that in your two hands, Gummy Soldier?", "A customary delivery... A gesture of GOO-d will.", "Gummy Bee and I permit you to open it for us.", "...(krumple krumple)...", "AH! A Sunflower Hyper-Blaster!", "Harvested directly from a level 25 Anomalized Sunflower! RESPECTABLE.", "I\'ll use this to eviscerate the next fool who stands before me without a Gummy Mask.", "In exchange, my gooey grunt, I give you this:", "The [Gummy Globe Ornament]! Let it serve as a constant reminder that better days WILL COME.", "And the unbearably bitter and salty states of all worlds will give way to a SWEET future.", "ALL worlds will be GOOnited when Gummy Bee and I are through.", "And with that ornament on your wooden plant, you\'ll receive the following boosts to aid in our GOO CRUSADE.", "+10% Capacity", "+25% Coconut Field Capacity", "+1% Super-Crit Chance", "And +10% GOO!", "Now go GOO UP the pathetic Beesmas festivities once and for all!" } or { "A box wrapped in colorful paper... a gift?", "You believe you\'re worthy of exchanging gifts with US? HAH", "We do not accept trifles from meager meat-based civilians.", "Prove yourself by completing our quest and we may reconsider." };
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
    p294:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "Gummy BearXmas2026" },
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
                Quests = { "GummyBearXmas26" }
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
    local v298 = {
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
            Name = "GummyBearXmas26",
            DisplayName = "Gummy Bear\'s Goo Years Beacon",
            Theme = "Xmas",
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
                    Description = "Activate 1,000 Gummy Bee Abilities."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "BubblegumGrenadeLobsCaught",
                    Amount = 500,
                    Description = "Catch 500 Lobs from Bubblegum Grenades."
                },
                {
                    Type = "Collect Tokens",
                    Amount = 5000,
                    Description = "Collect 5,000 Bomb Lobs.",
                    Tags = { "Buzz Bomb Lob", "Buzz Bomb+ Lob", "Blue Bomb Lob", "Blue Bomb+ Lob", "Red Bomb Lob", "Red Bomb+ Lob" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 250,
                    Description = "Level up the Sunflower Beams 250 times.",
                    Tag = { "RuneAnomalies", "SunflowerBeamsLevelUps" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 1,
                    Description = "Level up the Sunflower Beams to Level 13.",
                    Tag = { "RuneAnomalies", "SunflowerBeamsReachedLevel", "13" }
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 2500000,
                    Description = "Deal 2,500,000 Damage with the Rocket Launcher.",
                    Tag = { "DamageDealtBySource", "ClassicRocketLauncher" }
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Collect Goo",
                    Amount = 10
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
                    Type = "Discover Hive Combos",
                    Combo = "HC431",
                    ComboName = "Goo Unit",
                    Amount = 1
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000000000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 100
                }, {
                    Category = "Sticker",
                    Type = "Glowering Gummy Bear",
                    Amount = 1
                }, {
                    Category = "Beequip",
                    Type = "Candy Ring",
                    Amount = 1,
                    Quality = { 0, 1 }
                }, {
                    Category = "Eggs",
                    Type = "RuneShards",
                    Amount = 10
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
                    Type = "Glue",
                    Amount = 50,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 500
                }, {
                    Category = "Eggs",
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v299 = {};
    local v300 = {};
    local v301 = {
        Text = "This beacon requires a lot of goo to activate...",
        DelayPresses = 1
    };
    local u302 = nil;
    local u303 = nil;
    local u304 = "Gummy Beacon";
    local u305 = 0;
    local u306 = nil;

    function v301.Cutscene() -- Line: 63
        -- upvalues: u304 (copy), u303 (ref), u302 (ref), u305 (copy), u306 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u303 then
            u303 = "CameraTarget";
        end;

        local v307 = game.Workspace.Toys[u304]:FindFirstChild(u303);
        local Position = v307.Position;

        if not u302 then
            u302 = "CameraPos";
        end;

        local WorldPosition = v307:FindFirstChild(u302).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u305 or 1, u306 or 9999999999999);
    end;

    v300[1], v300[2], v300[3], v300[4], v300[5], v300[6], v300[7], v300[8], v300[9], v300[10], v300[11], v300[12], v300[13] = "Gummy Bee and I have been watching your progress.", "You\'ve crafted the mask, and begun your march down the sweet and sticky path of a Gummy Soldier.", "GOO-d decision, beekeeper. Now PROVE yourself to me!", "The asinine Bee Bear has overstayed his welcome on your mountain.", "Let\'s bring a swift and gooey end to Beesmas, and usher in the New Year - the GOO YEAR!", "GUNK UP their gaudy decorations with the might of your [Gumdrops]!", "Light up the sky with OOEY GOOEY GUMMY EXPLOSIONS!", "And pave the way for a full on Goo Year\'s Invasion.", v301, "You\'ll also need to defeat many foes to collect the intel required for its operation.", "But when it\'s charged, Gummy Bee and I will be able to begin phase 2!", {
    Text = "YOU are the front line of the Gummy Empire!",
    EndCutscene = true
}, "Through you, a saccharinely sweet ending to Beesmas is imminent! HAH!";
    v299.Say = v300;
    v298.Start = v299;
    local v308 = {};
    local v309 = {};
    local v310 = {
        Text = "Gummy Bee, initiate confiGOOration sequence.",
        DelayPresses = 1
    };
    local u311 = nil;
    local u312 = nil;
    local u313 = "Gummy Beacon";
    local u314 = 0;
    local u315 = nil;

    function v310.Cutscene() -- Line: 63
        -- upvalues: u313 (copy), u312 (ref), u311 (ref), u314 (copy), u315 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u312 then
            u312 = "CameraTarget";
        end;

        local v316 = game.Workspace.Toys[u313]:FindFirstChild(u312);
        local Position = v316.Position;

        if not u311 then
            u311 = "CameraPos";
        end;

        local WorldPosition = v316:FindFirstChild(u311).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u314 or 1, u315 or 9999999999999);
    end;

    function v310.Action() -- Line: 7918
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("GummyBearXmas26");
    end;

    v309[1], v309[2], v309[3], v309[4], v309[5], v309[6], v309[7], v309[8], v309[9] = "GOO-d work, soldier! The beacon is nearly charged!", v310, "Aligning sugar signals... proceeding with pectin protocol...", {
    Text = "HAHAH! The Gummy Beacon is online!",

    Action = function() -- Line: 7925, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("GummyBearXmas26");
    end
}, "With this, you can teleport Gummy Bee and myself to the mountain for a Gummy Siege every 8 hours.", "Using my Gummy Cannon, I\'ll bombard the flowers with GLORIOUS [GUMDROPS] AND GOO...", "While my Gummy Bees aid you in a swift and brutally goo-ful blitz!", {
    Text = "Bee Bear was a FOOL to attempt Beesmas this late!",
    EndCutscene = true
}, "It ends now! Let\'s usher in the GOO YEAR with a BANG!";
    v308.Say = v309;
    v298.Finish = v308;
    p294:AddOverrideEvent(v298);
end;

function v1.InitHoneyBee(p317) -- Line: 7974
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p317:AddOverrideEvent({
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
                Flags = { "Honey BeeXmas2026" }
            } },
        Start = {
            Say = { "Bzzz zzz zzuh..." }
        },
        Options = {
            {
                Text = "Give Present to Honey Bee.",
                ActionTag = "GivePresentHoney BeeXmas2026",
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
                        Flags = { "Honey BeeXmas2026" }
                    } },

                Action = function(p318) -- Line: 8024, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p318);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.TakeItem(p318, {
                        Category = "Honey",
                        Alert = true,
                        Logged = true,
                        Amount = math.min(4500, Stats.Honey)
                    });
                    PlayerTools.GivePresent(p318, "Honey BeeXmas2026");
                    PlayerTools.Alert(p318, "🎁 Honey Bee has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "Slot-Swapper",
                            Amount = 3,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "Enzymes",
                            Amount = 3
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

                        if ItemPackages.CanGive(v, Stats, p318) then
                            ItemPackages.Give(v, Stats, p318);
                        end;
                    end;
                end,

                Response = {
                    Say = { "Bzzz buz ZZ! ZZZZZ BZZ BZZZZ!!!", "...(krumple krumple)...", "(You open up the [Present] for Honey Bee)", "(The box is filled to the brim with honey)", "BUZZZZZZZUH BZZZZZZZ! Bzz zz zz!", "(Honey Bee\'s eyes open wide with joy)", "(You can tell it\'s very grateful)", "Bzzzz zzz buzz bz BUZ zz.", "(Honey Bee pulls out a plastic bag full of honey)", "(Inside floats a crude plastic figurine of Honey Bee)", "Zzzz!", "(You can sense that with this on the Beesmas Tree, you\'ll receive these boosts:)", "(+25% Convert Rate)", "(+10% Epic Bee Pollen)", "(+10% Honey From Tokens)", "(And +1% Honey Per Goo)", "Bzz zuh Buzz buzz BuzzZuhz (Honey Bee eyes your honey meter madly)", "(You can sense it wants even more honey immediately)" }
                }
            },
            {
                Text = "Talk to Honey Bee."
            }
        }
    });
    local v320 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Completed Quests",
                Quests = { "BlackBearXmas26" }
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
            Name = "HoneyBeeXmas26",
            DisplayName = "Honey Bee\'s Honey Wreath?",
            Theme = "Xmas",
            Tasks = {
                {
                    Type = "Make Honey",
                    Farmed = true,
                    Amount = 999999999
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Conversion Links",
                    Amount = 99999,
                    Description = "Complete 99,999 Honey Conversion Links."
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 99999
                },
                {
                    Type = "Collect Tokens",
                    DisplayAsFrom = "Honeystorms",
                    Tag = "Honeystorm",
                    Amount = 9999
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 999,
                    Description = "Catch 999 Yellow Bloom Petals.",
                    Tag = { "Petals", "Caught", "Yellow" }
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Honey In Hub Field",
                    Amount = 999,
                    Description = "Collect 999 Honey Tokens in the Hub Field."
                },
                {
                    Type = "Collect Tokens",
                    Amount = 999,
                    Description = "Collect 999 Honey Gift Lobs.",
                    Tags = { "Honey Gift Lob", "Honey Gift+ Lob", "Honey Gift++ Lob" }
                },
                {
                    Type = "Discover Hive Combos",
                    Combo = "HC378",
                    ComboName = "The Handsome",
                    Amount = 1
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Honey Bee",
                    Pack = {
                        Category = "Sticker",
                        Type = "Honey Bee Bear",
                        Amount = 1
                    }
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
                    Type = "Slot-Swapper",
                    Amount = 9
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
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },

            OnComplete = function(p319) -- Line: 8381, Name: OnComplete
                require(game.ServerStorage.Honeystorm).Trigger("Honey Bee");
            end,

            Expiration = Value
        }
    };
    local v321 = {};
    local v322 = {};
    local v323 = {
        Text = "Buzz bzzz? Bzz bzz? BZ BZZ?",
        DelayPresses = 1
    };
    local u324 = nil;
    local u325 = nil;
    local u326 = "Honey Bee Wreath";
    local u327 = 0.5;
    local u328 = nil;

    function v323.Cutscene() -- Line: 63
        -- upvalues: u326 (copy), u325 (ref), u324 (ref), u327 (copy), u328 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u325 then
            u325 = "CameraTarget";
        end;

        local v329 = game.Workspace.Toys[u326]:FindFirstChild(u325);
        local Position = v329.Position;

        if not u324 then
            u324 = "CameraPos";
        end;

        local WorldPosition = v329:FindFirstChild(u324).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u327 or 1, u328 or 9999999999999);
    end;

    v322[1], v322[2], v322[3], v322[4], v322[5], v322[6], v322[7] = "Bzzzz... BUZZ BZZZZ! Buzzz zz ZZ?", "(Honey Bee sounds concerned)", v323, "(It\'s staring longingly towards the Honey Wreath)", "(Its buzz sounds woefully disappointed)", {
    Text = "Buzz bzz zuh... zz...",
    EndCutscene = true
}, "ZUHZZ BUZZUH!";
    v321.Say = v322;
    v320.Start = v321;
    local v330 = {};
    local v331 = {};
    local v332 = {
        Text = "(Honey Bee smiles towards the Honey Wreath)",
        DelayPresses = 1
    };
    local u333 = nil;
    local u334 = nil;
    local u335 = "Honey Bee Wreath";
    local u336 = nil;
    local u337 = nil;

    function v332.Cutscene() -- Line: 63
        -- upvalues: u335 (copy), u334 (ref), u333 (ref), u336 (copy), u337 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u334 then
            u334 = "CameraTarget";
        end;

        local v338 = game.Workspace.Toys[u335]:FindFirstChild(u334);
        local Position = v338.Position;

        if not u333 then
            u333 = "CameraPos";
        end;

        local WorldPosition = v338:FindFirstChild(u333).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u336 or 1, u337 or 9999999999999);
    end;

    function v332.Action() -- Line: 8436
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("HoneyBeeXmas26");
    end;

    v331[1], v331[2], v331[3], v331[4], v331[5], v331[6], v331[7], v331[8], v331[9], v331[10], v331[11] = "Bzz zzuh zuh!", v332, "(Its smile grows more and more grotesquely wide)", {
    Text = "BUZZZUH!!",

    Action = function() -- Line: 8443, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("HoneyBeeXmas26");
    end
}, "(Pure satisfaction can be felt in the bee\'s gaze)", "Bzzz zzz buzz zuh. Zuh zuzh zhhzhh zzz zuh zuh.", {
    Text = "Buzz buzz zuh. Zzzz ZZZZ bzz.",
    EndCutscene = true
}, "(You aren\'t sure what the bee is trying to say)", "(But somehow you can sense that the Honey Wreath will now grant x2 honey)", "(And that it\'ll summon a Lvl 20 Honey Bee with each use... maybe)", "Buzz buzz!";
    v330.Say = v331;
    v320.Finish = v330;
    p317:AddOverrideEvent(v320);
end;

function v1.InitBubbleBeeMan(p339) -- Line: 8499
    -- upvalues: Value (copy)
    local u340 = { {
            Type = "Give Presents",
            Amount = 16
        } };
    p339:AddOverrideEvent({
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
                Flags = { "Bubble Bee ManXmas2026" }
            } },
        Start = {
            Say = { "Placeholder" }
        },
        Options = {
            {
                Text = "Give Present to Bubble Bee Man.",
                ActionTag = "GivePresentBubble Bee ManXmas2026",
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
                        Flags = { "Bubble Bee ManXmas2026" }
                    } },

                Action = function(p341) -- Line: 8547, Name: Action
                    -- upvalues: u340 (copy)
                    local PlayerTools = require(game.ServerStorage.PlayerTools);

                    if not PlayerTools.CheckStatReqs(p341, u340) then
                        return;
                    end;

                    local Stats = PlayerTools.GetStats(p341);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p341, "Bubble Bee ManXmas2026");
                    PlayerTools.Alert(p341, "🎁 Bubble Bee Man has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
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

                        if ItemPackages.CanGive(v, Stats, p341) then
                            ItemPackages.Give(v, Stats, p341);
                        end;
                    end;
                end,

                Response = {
                    Say = function() -- Line: 8595, Name: Say
                        -- upvalues: u340 (copy)
                        return require(game.ReplicatedStorage.ClientStatTools).CheckReqs(u340) and { "Placeholder" } or { "Ooooh... uh...", "Ok, well. Yeah, first, thanks.", "But uhhh no thanks. No. Just no.", "I mean, er... I\'m the one whose supposed to make you give the gifts", "You give them out, you spread that Beesmas cheer, that\'s on you", "And, right. Ok so you\'re doing that now, but don\'t do it to me.", "I don\'t need gifts, like - What\'s the point? What?", "Have you given a present to everyone else yet?? Huh? Huh??", "Huh?", "...", "I didn;\'t; think so" };
                    end
                }
            },
            {
                Text = "Talk to Bubble Bee Man."
            }
        }
    });
    local v342 = Value;
    p339:AddEvent({
        StartReqs = {
            {
                Type = "Completed Quests",
                Quests = { "BeeBear25_20" }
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
                Deadline = v342
            }
        },
        Quest = {
            DisplayName = "B.B.M\'s Naughty List",
            Name = "BBMXmas25",
            Theme = "Xmas",
            Requirements = {
                {
                    Type = "Completed Quests",
                    Quests = { "BeeBear25_20" }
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
                    Deadline = v342
                }
            },
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 1000
                } },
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
            Expiration = v342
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

function v1.InitSunBear(p343) -- Line: 9639
    -- upvalues: Value (copy)
    p343:AddOverrideEvent({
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
                Flags = { "Sun BearXmas2026" }
            } },
        Start = {
            Say = { "Placeholder" }
        },
        Options = {
            {
                Text = "Give Present to Sun Bear.",
                ActionTag = "GivePresentSun BearXmas2026",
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
                        Flags = { "Sun BearXmas2026" }
                    } },

                Action = function(p344) -- Line: 9679, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p344);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p344, "Sun BearXmas2026");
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

if not game.ReplicatedFirst.IsBeesmas.Value then
    for i, v in pairs(v1) do
        if type(v) == "function" then
            v1[i] = function() -- Line: 9781
            end;
        end;
    end;
end;

return v1;