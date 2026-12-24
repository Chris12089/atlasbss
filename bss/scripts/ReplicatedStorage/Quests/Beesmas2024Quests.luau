-- Decompiled with Potassium's decompiler.

local v1 = {};
local BeesmasDecorations2020 = require(game.ReplicatedStorage.BeesmasDecorations2020);
local Value = game.ReplicatedStorage.Xmas2024Deadline.Value;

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
                Flags = { "Mother BearXmas2024" }
            } },
        Start = {
            Say = { "The Honeydays bring the bees so much joy!" }
        },
        Options = {
            {
                Text = "Give Present to Mother Bear.",
                ActionTag = "GivePresentMother BearXmas2024",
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
                        Flags = { "Mother BearXmas2024" }
                    } },

                Action = function(p9) -- Line: 73, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p9);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p9, "Mother BearXmas2024");
                    PlayerTools.Alert(p9, "🎁 Mother Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "MoonCharm",
                            Amount = 25
                        }, {
                            Category = "Eggs",
                            Type = "Gumdrops",
                            Amount = 25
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
                    Say = { "Oh! Is this for me?", "How very sweet of you! I\'ll open it right now!", "...(krumple krumple)...", "Aww! It\'s a trendy tumbler that can keep my drinks cool!", "Or warm, considering it\'s winter...", "Or is it winter? I\'m so confused!", "My cubs are away at summer camp, yet this place is covered in snow.", "That\'s ok though. I\'m just greatful to have you around to share the Honeydays with.", "Now for your gifts! I got you a few things", "A [Gingerbread Bear], some [Gumdrops] and [Moon Charms]...", "And the [Stuffed Heart Ornament]!", "With this on the tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Strawberry Field", "And +10% Pollen from Bees!", "Merry Beesmas! Hope you enjoy those!", "I\'m off to fill my tumbler with a strawberry spritz." }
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
            Name = "MotherBearXmas24",
            DisplayName = "Mother Bear\'s Gingerbread House",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Sunflower Field",
                    Amount = 25000
                }, {
                    Type = "Collect Pollen",
                    Tag = "Rake",
                    Amount = 5000,
                    Desc = "Collect 5,000 Pollen with the Rake."
                }, {
                    Type = "Collect Tokens",
                    Tag = "Treat",
                    Amount = 25
                }, {
                    Type = "Collect Tokens",
                    Tag = "Strawberry",
                    Amount = 10
                }, {
                    Type = "Collect Tokens",
                    Tag = "Gumdrops",
                    Amount = 1
                }, {
                    Type = "Obtain To Give",
                    NPC = "Mother Bear",
                    Pack = {
                        Category = "Eggs",
                        Type = "Treat",
                        Amount = 50
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Mother Bear",
                    Pack = {
                        Category = "Eggs",
                        Type = "Strawberry",
                        Amount = 25
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Mother Bear",
                    Pack = {
                        Category = "Eggs",
                        Type = "Gumdrops",
                        Amount = 5
                    }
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
                    Type = "JellyBeans",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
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
    local v11 = {};
    local v12 = {};
    local v13 = {
        Text = "But this year, I\'m struggling to bring it all together.",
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

    v12[1], v12[2], v12[3], v12[4], v12[5], v12[6], v12[7], v12[8], v12[9] = "[Treats] are great for increasing your bond with your bees...", "And they\'re also great for arts and crafts!", "Every Beesmas, I use them to construct a Gingerbread House", v13, "If it\'s not too much to ask, would you mind helping me collect materials to finish it up?", "I\'ll need some [Treats], [Strawberries], and [Gumdrops].", "You can find them from collecting leaves in fields and defeating bugs like Ladybugs.", "Once you\'ve gathered them up, we can finish building the Gingerbread House together!", "Let\'s hurry, because there may be some special Gingerbread guests waiting to move in.";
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

    function v22.Action() -- Line: 330
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateAnticipation("MotherBearXmas24");
    end;

    v21[1], v21[2], v21[3], v21[4], v21[5], v21[6], v21[7], v21[8], v21[9], v21[10], v21[11] = "Yay! This is just enough to finish the Gingerbread House!", v22, {
    Text = "There! Adorable enough to eat!",

    Action = function() -- Line: 337, Name: Action
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateCompletion("MotherBearXmas24");
    end
}, "But let\'s not. I\'ve got a better snack in mind.", "Now that the Gingerbread House is complete, it will generate [Gingerbread Bears]!", "For every 2 hours you spend in game, it will generate 1 [Gingerbread Bear].", "The [Gingerbread Bears] store up even if you forget to check the house.", "[Gingerbread Bears] are beloved by bees, and even have a chance to turn them Gifted!", "In addition, you can also use them to purchase special things in Bee Bear\'s Catalog.", "They\'re only here during this time of year, so be sure to stock up!", "Thank you so much for your help! Enjoy and Happy Honeydays!";
    v20.Say = v21;
    v10.Finish = v20;
    p8:AddOverrideEvent(v10);
end;

function v1.InitBlackBear(p29) -- Line: 387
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
                Flags = { "Black BearXmas2024" }
            } },
        Start = {
            Say = { "Oh, hello there!" }
        },
        Options = {
            {
                Text = "Give Present to Black Bear.",
                ActionTag = "GivePresentBlack BearXmas2024",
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
                        Flags = { "Black BearXmas2024" }
                    } },

                Action = function(p30) -- Line: 423, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p30);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p30, "Black BearXmas2024");
                    PlayerTools.Alert(p30, "🎁 Black Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "JellyBeans",
                            Amount = 5,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "Micro-Converter",
                            Amount = 5,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25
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
                    Say = { "You\'re the first person to bring me a [Present] this year", "Which is strange, because I talk to basically every beekeeper.", "I can\'t wait to see what you got me!", "...(krumple krumple)...", "Wow! A honey-scented bowling ball! No wonder this was sooo heavy.", "I didn\'t even know they made scented bowling balls.", "I\'ve also never gone bowling. But now I\'m going to give it a shot!", "Thanks a bunch! I got something for you as well: the [Honey Jar Ornament]!", "With this on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Sunflower Field", "and +5% Honey Per Pollen!", "That should help your honeymaking this Beesmas!" }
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
            Name = "BlackBearXmas24",
            DisplayName = "Black Bear\'s Honey Wreath",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 5000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 25
                }, {
                    Type = "Collect Tokens",
                    Tag = "Leaves",
                    Amount = 10,
                    DisplayAsFrom = true
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 1,
                    Description = "Collect a Sticker.",
                    Tag = { "Stickers", "AnyReceived" }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000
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
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Honeysuckle",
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
    local v32 = {};
    local v33 = {};
    local v34 = {
        Text = "The Honey Wreath! Or, it\'s supposed to be.",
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

    v33[1], v33[2], v33[3], v33[4], v33[5], v33[6], v33[7], v33[8], v33[9], v33[10], v33[11], v33[12], v33[13] = "Every year, us bears decorate the mountain for Beesmas!", "We\'re each responsible for one decoration.", "And each decoration, when complete, helps you beekeepers make more honey somehow!", "My decoration is this...", v34, "There\'s nothing really \"honey\" about it right now. Could you help me fix that?", {
    Text = "Once it\'s finished, it\'ll be way more pretty. And helpful!",
    EndCutscene = true
}, "To finish the wreath, I\'ll need you to find one Sticker around the map.", "Stickers are decorative decals that can be stuck to your hive.", "Sometimes you\'ll find them on the walls of shops or buildings.", "They could be hidden just about anywhere! So keep an eye out.", "It doesn\'t matter which Sticker you find, and I\'ll let you keep it.", "It\'s more about the process. Let\'s get to decorating!";
    v32.Say = v33;
    v31.Start = v32;
    local v41 = {};
    local v42 = {};
    local v43 = {
        Text = "I\'ll just go ahead and stick them on...",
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

    function v43.Action() -- Line: 663
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BlackBearXmas24");
    end;

    v42[1], v42[2], v42[3], v42[4], v42[5], v42[6], v42[7], v42[8], v42[9], v42[10] = "That\'s all we need to finish the wreath!", v43, "...(cut cut)...(snip snip)...", {
    Text = "Ta-dah! The Honey Wreath in all its glory!",

    Action = function() -- Line: 670, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BlackBearXmas24");
    end
}, "Now that it\'s done, you can admire it once every 30 minutes.", "When you do, its splendor will instantly convert all pollen in your bag into Honey Tokens!", {
    Text = "That\'ll certainly speed up your honeymaking.",
    EndCutscene = true
}, "Things are starting to look festive around here!", "If you talk to the other bears, they\'ll have other Beesmas decorations to work on.", "Merry Beesmas!";
    v41.Say = v42;
    v31.Finish = v41;
    p29:AddOverrideEvent(v31);
end;

function v1.InitBrownBear(p50) -- Line: 722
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
                Flags = { "Brown BearXmas2024" }
            } },
        Start = {
            Say = { "Man, it\'s REALLY cold this summer!" }
        },
        Options = {
            {
                Text = "Give Present to Brown Bear.",
                ActionTag = "GivePresentBrown BearXmas2024",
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
                        Flags = { "Brown BearXmas2024" }
                    } },

                Action = function(p51) -- Line: 760, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p51);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p51, "Brown BearXmas2024");
                    PlayerTools.Alert(p51, "🎁 Brown Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "RoyalJelly",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "Whirligig",
                            Amount = 20,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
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
                    Say = { "You got something in that [Present] that could warm me up?", "...(krumple krumple)...", "Whoa! It\'s a 90 day membership to Beequinox, the bougiest bee-themed gym around!", "I think they\'ve even got a steam room! That\'ll warm me up for sure.", "Is this you hinting that I need to work out more?", "Haha! Just playing. Thanks bud!", "Now check out what I got YOU: the [Royal Jelly Ornament]!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Clover Field", "And +20% Pollen from \"Bomb\" abilities!", "Happy Beesmas!" }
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
            Name = "BrownBearXmas24",
            DisplayName = "Brown Bear\'s Stockings",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 200000
                }, {
                    Type = "Collect Pollen",
                    Tag = "Rare Bee",
                    Amount = 200000,
                    Desc = "Collect 200,000 Pollen with Rare Bees."
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 10
                }, {
                    Type = "Collect Tokens",
                    Tag = "Brick",
                    Amount = 50
                }, {
                    Type = "Obtain To Give",
                    NPC = "Brown Bear",
                    Pack = {
                        Category = "Eggs",
                        Type = "FieldDice",
                        Amount = 3
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Brown Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Green Check Mark", "Green Plus Sign" }
                    }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Whirligig",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RedExtract",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlueExtract",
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
    local v53 = {};
    local v54 = {};
    local v55 = {
        Text = "That\'s why I\'ve set up this fireplace!",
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

    v54[1], v54[2], v54[3], v54[4], v54[5], v54[6], v54[7], v54[8], v54[9], v54[10], v54[11], v54[12], v54[13], v54[14], v54[15] = "Hey there bud! Merry Beesmas!", "Or is it Summersmas? Things are weird this year.", "Look at all this snow! Wouldn\'t it be great if we could warm up around a fire?", v55, "But it\'s just not Beesmas without Stocking on the mantle...", "If you help me stuff some Stockings, I\'ll have some special rewards for you!", {
    Text = "It\'ll be fun! Sound like a deal?",
    EndCutscene = true
}, "For this quest, you\'ll need to collect [Brick] tokens.", "Those can only be found through the portal near the Stump Field.", "HEY! You\'re paying attention, right? This is important, don\'t want you to get lost.", "The portal to the Retro Swarm Challenge is past the Stump Field, behind the Pineapple Patch in the 10 Bee Zone.", "Once you\'re in there, join a team and defeat some monsters and Brick Blooms!", "You\'ll also need to find me a specific Sticker.", "Look up the Sticker in the Sticker Index to see where it can be found.", "Lets stuff those Stockings and get that fireplace rolling! Good luck!";
    v53.Say = v54;
    v52.Start = v53;
    local v62 = {};
    local v63 = {};
    local v64 = {
        Text = "And now let\'s hang em up!",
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

    function v64.Action() -- Line: 999
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BrownBearXmas24");
    end;

    v63[1], v63[2], v63[3], v63[4], v63[5], v63[6], v63[7], v63[8], v63[9] = "That\'s all we need. Let\'s stuff those Stockings!", "...(crump crump)...", v64, {
    Text = "Alright! Now that\'s what I call a fireplace!",

    Action = function() -- Line: 1005, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BrownBearXmas24");
    end
}, "There\'s a little bit of everything in those Stockings.", "Now that there up there, you can use them once every hour.", "You\'ll get 3 suprises each time, and you never know what they\'ll be!", "But I can guarantee at least 1 will be a Beequip for your bees to enjoy.", {
    Text = "Thanks for the help bud! Happy Honeydays!",
    EndCutscene = true
};
    v62.Say = v63;
    v52.Finish = v62;
    p50:AddOverrideEvent(v52);
end;

function v1.InitPandaBear(p71) -- Line: 1053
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
                Flags = { "Panda BearXmas2024" }
            } },
        Start = {
            Say = { "Hmm..." }
        },
        Options = {
            {
                Text = "Give Present to Panda Bear.",
                ActionTag = "GivePresentPanda BearXmas2024",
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
                        Flags = { "Panda BearXmas2024" }
                    } },

                Action = function(p72) -- Line: 1092, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p72);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p72, "Panda BearXmas2024");
                    PlayerTools.Alert(p72, "🎁 Panda Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "AntPass",
                            Amount = 3,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "Stinger",
                            Amount = 10
                        }, {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25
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
                    Say = { "A gift? Well, thank you. I\'ll open it now.", "...(krumple krumple)...", "WHOA! A [Rose Headband Beequip] with a +9% Bee Attack Hive Bonus!", "I didn\'t even know they got that high.", "I don\'t have any bees that can equip this, but I\'ll lend this out to beekeepers in need.", "I got you something as well. It\'s the [Boxing Glove Ornament].", "With that on the tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Bamboo Field", "And +5% Bee Attack Power!", "Stay safe out there, and Merry Beesmas." }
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
            Name = "PandaBearXmas24",
            DisplayName = "Panda Bear\'s Snowbear",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 5
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Zombie",
                    Amount = 50
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 25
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
                        Type = "Stinger",
                        Amount = 10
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
                    Amount = 250000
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
                    Type = "FieldDice",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlackBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "AntPass",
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
    local v74 = {};
    local v75 = {};
    local v76 = {
        Text = "That\'s why I\'m working on something that will toughen you and your bees up.",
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

    v75[1], v75[2], v75[3], v75[4], v75[5], v75[6], v75[7], v75[8], v75[9], v75[10] = "Beesmas is fun, sure, but DON\'T let your guard down.", "The baddies don\'t rest for the honeydays, and neither should we!", v76, "It\'s a Snowbear. Or it will be, once we finish a few things up.", "Complete this quest, and it\'ll spring to life ready to FIGHT.", {
    Text = "No time to waste so lets get to work.",
    EndCutscene = true
}, "First things first, you\'ll need to defeat some Spiders and Zombies.", "Zombies can ONLY be found in the Retro Swarm Challenge through the purple portal near the Stump Field.", "Their undead essense will instill the Snowbear with pure rage.", "And that\'s exactly what we need to test your bees to the max.";
    v74.Say = v75;
    v73.Start = v74;
    local v83 = {};
    local v84 = {};
    local v85 = {
        Text = "50 [Snowflakes] for the ears...",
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

    function v85.Action() -- Line: 1315
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("PandaBearXmas24");
    end;

    v84[1], v84[2], v84[3], v84[4], v84[5], v84[6], v84[7], v84[8], v84[9], v84[10], v84[11], v84[12], v84[13], v84[14], v84[15], v84[16] = "Good work. This is everything we need.", v85, "2 [Blueberries] for the eyes...", "10 [Stingers] for the arms and teeth...", "5 Spider Souls for that hunting spirit...", {
    Text = "And 50 Zombie Undead Essences to animate the non-living into a fighting machine!",

    Action = function() -- Line: 1324, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("PandaBearXmas24");
    end
}, "OK! The Snowbear is ready for action!", "Now you\'ll be able to summon a Snowbear in the Spider Field once every 90 minutes.", "You\'ll have 60 seconds to defeat it before it melts, so be prepared.", "They\'re as TOUGH as they are cold. You may even need some friends to back you up.", "Each time you defeat a Snowbear you summoned, the next one you summon will be bigger.", "They\'ll just keep growing, leveling up, and getting stronger.", "That makes them the perfect punching bags for putting your bees to the test.", "Oh, and they\'re also a great source of [Snowflakes]", "The higher level your Snowbear, the more [Snowflakes] you\'ll get by defeating it.", {
    Text = "Now train. The safety of Beesmas depends on it.",
    EndCutscene = true
};
    v83.Say = v84;
    v73.Finish = v83;
    p71:AddOverrideEvent(v73);
end;

function v1.InitScienceBear(p92) -- Line: 1384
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
                Flags = { "Science BearXmas2024" }
            } },
        Start = {
            Say = { "Beesmas in July? How peculiar..." }
        },
        Options = {
            {
                Text = "Give Present to Science Bear.",
                ActionTag = "GivePresentScience BearXmas2024",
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
                        Flags = { "Science BearXmas2024" }
                    } },

                Action = function(p93) -- Line: 1426, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p93);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p93, "Science BearXmas2024");
                    PlayerTools.Alert(p93, "🎁 Science Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Neonberry",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "Enzymes",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "Snowflake",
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

                        if ItemPackages.CanGive(v, Stats, p93) then
                            ItemPackages.Give(v, Stats, p93);
                        end;
                    end;
                end,

                Response = {
                    Say = {
                        "Time has been operating rather strangely this year.",
                        "Somehow the seasons have swapped! Could the passage of time itself be altering?",
                        "Time-dilation? Climate change? What gives?",
                        "Either way, we still need to exchange our Beesmas [Presents].",
                        "I\'ll open mine first!",
                        "...(krumple krumple)...",
                        "Fascinating! An intricate poster displaying every bee type discovered so far!",
                        "Oh, but on closer inspection, some of these don\'t look right...",
                        "In fact, some are missing wings, and others are in strange, organic, non-cube shapes!",
                        "Surely this poster was generated by AI. How interesting!",
                        "I\'d be curious to know the prompt you used. Thank you!",
                        "Now, for you, I\'ve got something very special: the [Conical Flask Ornament]!",
                        "With that on the Beesmas Tree, you\'ll receive the following boosts:",
                        "+25% Convert Rate",
                        "+25% Capacity in the Pineapple Patch",
                        "And +25% Convert Rate at the Hive!",
                        "That should speed up the conversion process considerably.",
                        "However, it won\'t apply to conversion that occurs in the flower fields.",
                        "Thanks again for all your help. Happy Honeydays!",
                        "Now if you\'ll excuse me, I\'m going to investigate this Summer Beesmas phenomenon further..."
                    }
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
            Name = "ScienceBearXmas24",
            DisplayName = "Science Bear\'s Beesmas Lights",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Convert Pollen",
                    AtHive = true,
                    Amount = 2997924
                }, {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 654321
                }, {
                    Type = "Collect Pollen",
                    Tag = "Pulsar",
                    Amount = 65536,
                    Desc = "Collect 65,536 Pollen with the Pulsar."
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
                        Category = "Eggs",
                        Type = "MoonCharm",
                        Amount = 25
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Science Bear",
                    Pack = {
                        Category = "Eggs",
                        Type = "Neonberry",
                        Amount = 5
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Science Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Simple Sun",
                        Amount = 3
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Science Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Traffic Light",
                        Amount = 1
                    }
                } },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "PaperPlanter",
                    Amount = 1,
                    IgnoreCap = true
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 3275822
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Whirligig",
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
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },

            OnComplete = function(p94) -- Line: 1620, Name: OnComplete
                require(game.ServerStorage.PlayerAbilitiesManager).Add(p94, "Beesmas Lights");
            end,

            Expiration = Value
        }
    };
    local v96 = {};
    local v97 = {};
    local v98 = {
        Text = "You see, It\'s my duty each year to string up Beesmas lights on the mountain.",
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

    v97[1], v97[2], v97[3], v97[4], v97[5], v97[6], v97[7] = "Isn\'t it fascinating - Beesmas in July!", "And seemingly without a cause. Rather concerning.", "Neverless, there must be an answer. I\'d typically look into it - but I\'m a bit busy at the moment.", v98, "I\'ve hung them up, but I\'m having difficulties getting them to turn on.", "I believe I\'ve identified the source malfunction, but I need some items for the repair job.", {
    Text = "Could you gather them for me? Let\'s illuminate the mountain together!",
    EndCutscene = true
};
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

    function v107.Action() -- Line: 1693
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("ScienceBearXmas24");
    end;

    v106[1], v106[2], v106[3], v106[4], v106[5], v106[6], v106[7], v106[8], v106[9] = "Fantastic! That\'s everything I need to get these lights operational.", v107, {
    Text = "Ah ha! They\'re on!",

    Action = function() -- Line: 1700, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("ScienceBearXmas24");
    end
}, "With the Beesmas Lights working, they can occasionally spawn 🌟 Falling Beesmas Lights 🌟 as you gather!", "You can see where they\'re going to fall marked as glowing green disks.", "If you catch them, they\'ll convert pollen in your bag to honey, and give you a short x2 pollen boost!", {
    Text = "Beesmas Decorations aren\'t just for looks - they\'re great for productivity as well.",
    EndCutscene = true
}, "Now that that\'s complete, I\'ll investigate this strange seasonal distruption.", "Thank you, and Merry Beesmas, apparently!";
    v105.Say = v106;
    v95.Finish = v105;
    p92:AddOverrideEvent(v95);
end;

function v1.InitPolarBear(p114) -- Line: 1762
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
                Flags = { "Polar BearXmas2024" }
            } },
        Start = {
            Say = { "I was worried it wasn\'t going to snow at all this year..." }
        },
        Options = {
            {
                Text = "Give Present to Polar Bear.",
                ActionTag = "GivePresentPolar BearXmas2024",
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
                        Flags = { "Polar BearXmas2024" }
                    } },

                Action = function(p115) -- Line: 1803, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p115);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p115, "Polar BearXmas2024");
                    PlayerTools.Alert(p115, "🎁 Polar Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "SoftWax",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "Oil",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25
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
                    Say = { "Bee Bear is my cousin, and he\'s been eccentric from the start.", "Something\'s been up with him, and I wonder if that\'s why Beesmas is so late.", "Or, early? I don\'t even know anymore. He operates by his own rules.", "And apparently he also rules the weather! He\'s sure got some crazy technology up his sleeves.", "Anyways, let\'s see what you brought me!", "...(krumple krumple)...", "Niiiice! It\'s a bottle of Truffle Oil!", "This will really spruce up my dishes with an earthy, umami flavor!", "How many Puffshrooms did you have to pop to get this?", "Thank you! Now for your present: the [Cast Iron Skillet Ornament]!", "With this on the tree, you\'ll receive these boosts:", "+25% Convert Rate", "+25% Capacity in the Pumpkin Patch", "And +10% White Field Capacity!", "Thanks for humoring my cousin, and good luck with all his Sticker quests!", "Happy Honeydays!" }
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
            Name = "PolarBearXmas24",
            DisplayName = "Polar Bear\'s Beesmas Feast",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 8000000
                }, {
                    Type = "Defeat Puffshrooms",
                    Amount = 50
                }, {
                    Type = "Obtain To Give",
                    NPC = "Polar Bear",
                    Pack = {
                        Category = "Eggs",
                        Type = "SunflowerSeed",
                        Amount = 100
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Polar Bear",
                    Pack = {
                        Category = "Eggs",
                        Type = "Bitterberry",
                        Amount = 25
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Polar Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Rubber Duck",
                        Amount = 3
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Polar Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Wishbone", "Giraffe" }
                    }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 25000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 15
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 500
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 3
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
    local v117 = {};
    local v118 = {};
    local v119 = {
        Text = "And now suddenly it looks like Beesmas is back, and I have to cook it all over again.",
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

    v118[1], v118[2], v118[3], v118[4], v118[5], v118[6], v118[7], v118[8], v118[9] = "So... funny thing", "I actually cooked up an entire Beesmas Feast about 6 months ago.", "It was all ready to go, and then I get a call from Bee Bear:", "\"Ho ho ho-ld off on the feast! It\'s unnecessary and I haven\'t time to elaborate, ho ho!\"", "And then he hung up. Something like that.", "I would have been mad, except I was realllly hungry. So I just ate it all myself.", v119, "This will be hard because some ingredients are out of season. Could you help me gather them?", "The sooner you do, the faster we can dig in!";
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

    function v128.Action() -- Line: 2059
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("PolarBearXmas24");
    end;

    v127[1], v127[2], v127[3], v127[4], v127[5], v127[6], v127[7], v127[8], v127[9], v127[10], v127[11], v127[12], v127[13], v127[14], v127[15], v127[16] = "You actually managed to find all the ingredients? Let\'s go!", "I\'ll get out my knives and fire up the oven. Time to cook!", v128, "...(sizzle)...", "Hmm, needs a little honey...", "...(dash dash)...", "...(stir)...", "No! Too much honey!", "...(splash splash)...", "...(chop)...", "You can\'t rush culinary perfection.", "...(stir)...", "...(stir stir)...", "...(chop)...(stir)...", {
    Text = "(ding!) All done!",

    Action = function() -- Line: 2077, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("PolarBearXmas24");
    end
}, "A big ol\' turkey and treat dinner made special for the Honeydays.";
    v127[17], v127[18], v127[19], v127[20], v127[21], v127[22], v127[23] = "Now that the Beesmas Feast is ready, you may sample it once every 90 minutes.", "It will grant Bond to ALL your bees, and make them very happy!", "In addition, it\'ll give you a variety of treats, including [Bitterberries]!", "If you want larger servings, you\'ll need more Polar Power from completing my quests.", "The more Polar Power you have, the better your rewards from Beesmas Feast will be!", {
    Text = "Thanks for saving the day!",
    EndCutscene = true
}, "And for being my sous-chef! Merry Beesmas!";
    v126.Say = v127;
    v116.Finish = v126;
    p114:AddOverrideEvent(v116);
end;

function v1.InitBuckoBee(p135) -- Line: 2144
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
                Flags = { "Gifted Bucko BeeXmas2024" }
            } },
        Start = {
            Say = { "Look at all that beautiful snow!" }
        },
        Options = {
            {
                Text = "Give Present to Gifted Bucko Bee.",
                ActionTag = "GivePresentGifted Bucko BeeXmas2024",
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
                        Flags = { "Gifted Bucko BeeXmas2024" }
                    } },

                Action = function(p136) -- Line: 2183, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p136);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p136, "Gifted Bucko BeeXmas2024");
                    PlayerTools.Alert(p136, "🎁 Gifted Bucko Bee has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25
                        }, {
                            Category = "Eggs",
                            Type = "BlueExtract",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "SmoothDice",
                            Amount = 5,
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

                        if ItemPackages.CanGive(v, Stats, p136) then
                            ItemPackages.Give(v, Stats, p136);
                        end;
                    end;
                end,

                Response = {
                    Say = { "You brought me a [Present]? Now that\'s what I call cool.", "I\'ll go ahead and open it up!", "...(krumple krumple)...", "What is this thing? Oh, an automatic bubble blower!", "Wow, with one of these, my boosts will be better than ever!", "We might just break the Pop Star record with this.", "Guess I don\'t need any Bubble or Tadpole Bees around anymore!", "Just kidding, haha. Thanks for the thoughtful gift!", "I also got you something: the [Snowman Ornament]!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity in the Blue Flower Field and Pine Tree Forest", "and +15% Pollen from Bubbles!", "Enjoy it! And have a merry blue Beesmas!" }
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
            Name = "BuckoXmas24",
            DisplayName = "Bucko Bee\'s Snow Machine",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Goo",
                    Color = "Blue",
                    Amount = 10000000
                }, {
                    Type = "Collect Pollen",
                    Tag = "Bubble Wand",
                    Amount = 5000000,
                    Desc = "Collect 5,000,000 Pollen with the Bubble Wand."
                }, {
                    Type = "Collect Pollen",
                    Zone = "Blue Brick Field",
                    Amount = 10000000,
                    Challenge = true
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blue Clay Planter",
                    Amount = 30,
                    DisplayAsFrom = "Blue Clay Planters"
                }, {
                    Type = "Pop Bubbles",
                    Amount = 1000
                }, {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 100
                }, {
                    Type = "Obtain To Give",
                    NPC = "Bucko Bee",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Simple Cloud", "Small Dandelion", "Simple Mountain" },
                        Amount = { 5, 5, 3 }
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Bucko Bee",
                    Pack = {
                        Category = "Sticker",
                        Type = "Bubble Wand",
                        Amount = 1
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Bucko Bee",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Blue Square", "Window" },
                        Amount = { 1, 2 }
                    }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000000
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
                    Type = "StarJelly",
                    Amount = 1
                }, {
                    Category = "Beequip",
                    Type = "Snowglobe",
                    Amount = 1,
                    Quality = { 0.6, 1 }
                }, {
                    Category = "Eggs",
                    Type = "LoadedDice",
                    Amount = 1,
                    IgnoreCap = true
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
    local v138 = {};
    local v139 = {};
    local v140 = {
        Text = "But things can always get cooler! That\'s why we\'re working on this.",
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

    v139[1], v139[2], v139[3], v139[4], v139[5], v139[6], v139[7] = "Beesmas in the summer has been a real blessing for us Blue Bees.", "We can\'t stand the heat or humidity. So we\'re thrilled about this change of pace.", v140, "It\'s a Snow Machine that\'ll let us summon Snow Storms on command!", "Unfortunately, construction is still under way.", "If you and your swarm pitch in, we should have it operational in no time.", {
    Text = "Let\'s take this summertime Beesmas from cool to coldest!",
    EndCutscene = true
};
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

    function v149.Action() -- Line: 2446
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BuckoXmas24");
    end;

    v148[1], v148[2], v148[3], v148[4], v148[5], v148[6], v148[7] = "That\'s everything we need to fix this Snow Machine right up!", v149, {
    Text = "It\'s online! Now that\'s cool.",

    Action = function() -- Line: 2452, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BuckoXmas24");
    end
}, "Using the Snow Machine, you\'ll be able to summon Snow Storms on command every 2 hours.", "Think of all those [Snowflakes]. I bet your friends will really appreciate it too.", {
    Text = "We here at the Blue HQ can\'t thank you enough.",
    EndCutscene = true
}, "Now it\'s time to enjoy our Blue Beesmas!";
    v147.Say = v148;
    v137.Finish = v147;
    p135:AddOverrideEvent(v137);
end;

function v1.InitOnett(p156) -- Line: 2499
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p156:AddOverrideEvent({
        ForceSkipMain = true,
        Type = "Dialogue",
        StartReqs = {
            {
                Negate = true,
                Type = "Have Flags",
                Flags = { "Xmas2024Boost" }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Xmas2024Boost" }
            } },
        Start = {
            ActionTag = "ReceiveXmas2024Boost",

            Say = function() -- Line: 2504, Name: getOnettHoneydayDialogue
                local v157 = require(game.ReplicatedStorage.ClientStatCache):Get();
                local v158 = not v157.Totals.Honey or v157.Totals.Honey < 1000;

                return (not v158 and (require(game.ReplicatedStorage.StatTools).CountBees(v157) or 0) <= 24 and true or v158) and { "Hello! I\'m Onett, the developer of Bee Swarm Simulator.", "We\'re currently in the middle of an event in Bee Swarm, called Beesmas. The first time players log in during that event, I give them these gifts:", "The [Honeyday Event] buff, which grants x2 Pollen and Honey Conversion Rate for 48 hours, starting now...", "A [Star Jelly], that can be used to transform a bee into a random powerful \"Gifted\" Bee...", "A [Present] that can be gifted to a NPC for prizes...", "And some Stickers. You can stick them to your hive and trade them, etc... I\'m wearing some right now.", "Anyways, I\'ll give you these and let you dive in. This is good timing - these\'ll make starting this game easier.", "Good luck, any Happy Honeymaking!" } or {
                    "Hello! It\'s me, the developer of Sticker Swarm Simulator.",
                    "It\'s Beesmas in July! And an opportunity for me to do something I\'ve always wanted.",
                    "These tradable hive Stickers, which you can collect from a bunch of different things in the game, as well as the quests that require them...",
                    "Are inspired by earlier online games I played growing up.",
                    "I was really into collecting and trading, and found online game economies fascinating.",
                    "I ran a shop in Neopets selling retired food items, looked for deals in the Trading Post,",
                    "And gathered random items for Faerie Quests.",
                    "I traded furniture in Habbo Hotel, built up a collection of rares, and used those to decorate and host game rooms.",
                    "And in Maplestory, I spent countless hours hunting for rare loot, and upgrading equipment to sell.",
                    "I remember the thrill and satisfaction I felt when I got a valuable drop, or made a smart trade.",
                    "I also remember how much real pain I went through when I made a bad trade...",
                    "And the countless hours I spent farming inefficient mobs in Maplestory just hoping for rare loot to drop.",
                    "Entire nights waiting for an Arwen\'s Glass Shoe from Fire Boars, or a Nependeath\'s Honey from Nependeaths.",
                    "It was all a relentless grind, with no guarantee of success... Progress was slow...",
                    "But obtaining my goals in those games are some of my most cherished memories.",
                    "The economies of those virtual worlds made those games feel so much more alive. Created many highs and lows.",
                    "Now I want to inflict this experience, like generational trauma, onto whoever sticks around this game!",
                    "Just kidding. But really, I hope you\'ll find a similar joy in Stickers.",
                    "It\'s difficult to balance supply and force demand while trying to keep things interesting.",
                    "It might not be everyone\'s cup of tea. But I\'ll watch and adjust stuff to try to keep it fun.",
                    "I really appreciate those who\'ve continued to play through Bee Swarm\'s changes over the years",
                    "And for that, I\'d like to give you these to kick your Summersmas off:",
                    "A [Present] you can exchange with an NPC of your choice for an Ornament,",
                    "A [Star Jelly] which can transform a bee into a random Gifted Bee,",
                    "Some randomized Stickers, which you can use to kickstart your collection,",
                    "And the [🎁 Honeyday Event Buff]! Which grants x2 Pollen and Convert Amount for 48 hours.",
                    "Talk to Bee Bear to learn more. And good luck trading your way up to the Doodle Cub Buddy!",
                    "Thanks so much for playing, and Happy Honeydays!"
                };
            end,

            Requirements = {
                {
                    Type = "Before Deadline",
                    Deadline = Value
                },
                {
                    Type = "Have Flags",
                    Negate = true,
                    Flags = { "Xmas2024Boost" }
                }
            },

            Action = function(p159) -- Line: 2643, Name: Action
                local PlayerTools = require(game.ServerStorage.PlayerTools);
                local Stats = PlayerTools.GetStats(p159);

                if not Stats then
                    return;
                end;

                local StatTools = require(game.ReplicatedStorage.StatTools);

                if StatTools.HasFlag(Stats, "Xmas2024Boost") then
                    return;
                end;

                StatTools.SetFlag(Stats, "Xmas2024Boost");
                PlayerTools.Alert(p159, "🎁 Merry Summersmas from Bee Swarm Simulator! 🎁", "Festive");
                local v160 = { { "Green Plus Sign", "Green Check Mark", "Rubber Duck", "Yellow Umbrella", "Yellow Coffee Mug", "Simple Sun", "Green Circle" }, { "Elliptic Leaf", "Cunate Leaf", "Lyrate Leaf", "Lanceolate Leaf", "Cordate Leaf", "Hastate Leaf", "Rhomboid Leaf", "Spatulate Leaf" }, { "Happy Fish", "Blue Square", "Small Dandelion", "Small Tickseed", "Small White Daisy", "Small Pink Tulip", "Alert Icon", "Simple Cloud", "Waxing Crescent", "Silly Tongue", "Window", "Cop And Robber", "Theatrical Intruder", "Interrobang Block", "Evil Pig", "Tough Potato", "Desperate Booth", "Orphan Dog", "Pizza Delivery Man", "Built Ship", "Grey Shape Companion" } };
                local v161 = {
                    {
                        Category = "Buff",
                        Type = "Honeyday Event",
                        Amount = 1
                    },
                    {
                        Category = "Eggs",
                        Type = "Present",
                        Amount = 1
                    },
                    {
                        Category = "Eggs",
                        Type = "StarJelly",
                        Amount = 1
                    },
                    {
                        Category = "Eggs",
                        Type = "Glitter",
                        Amount = 1
                    },
                    {
                        Category = "Eggs",
                        Type = "SmoothDice",
                        Amount = 3
                    },
                    {
                        Category = "Sticker",
                        Amount = 1,
                        Type = v160[1][math.random(#v160[1])]
                    },
                    {
                        Category = "Sticker",
                        Amount = 1,
                        Type = v160[2][math.random(#v160[2])]
                    },
                    {
                        Category = "Sticker",
                        Amount = 1,
                        OpenMenu = true,
                        Type = v160[3][math.random(#v160[3])]
                    }
                };
                local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                for _, v in ipairs(v161) do
                    v.Alert = true;
                    v.Logged = true;

                    if ItemPackages.CanGive(v, Stats, p159) then
                        ItemPackages.Give(v, Stats, p159);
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
                Flags = { "OnettXmas2024" }
            } },
        Start = {
            Say = { "Is it snowing? I can\'t tell from in this... cave.." }
        },
        Options = {
            {
                Text = "Give Present to Onett.",
                ActionTag = "GivePresentOnettXmas2024",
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
                        Flags = { "OnettXmas2024" }
                    } },

                Action = function(p162) -- Line: 2749, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p162);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p162, "OnettXmas2024");
                    PlayerTools.Alert(p162, "🎁 Onett has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "Glue",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "Glitter",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "PinkBalloon",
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

                        if ItemPackages.CanGive(v, Stats, p162) then
                            ItemPackages.Give(v, Stats, p162);
                        end;
                    end;
                end,

                Response = {
                    Say = { "A [Present] for me? Wow, thanks!", "Ok, let\'s see what it is.", "...(krumple krumple)...", "Oh! It\'s a calandar...", "I get it, cause I\'m releasing Beesmas in July. Hah, that\'s funny!", "Well, I appreciate it, but this probably won\'t help me.", "I\'ll either forget to use it, or I\'ll lose it...", "I lose everything. It\'s a real problem.", "But thanks anyways! I got something for you too.", "It\'s the [Candy Cane Reindeer Ornament]! I made it myself.", "With this on the Beesmas tree, you\'ll receive the following boosts:", "+25% Convert Rate", "+25% Capacity on the Mountain Top Field", "and +20% Pollen from Tools!", "Well, hope you enjoy it and have fun honeymaking on your summer break (if you\'re on it)!", "Remember to use the Sticker Stack - the boost adds up.", "Merry Beesmas!" }
                }
            },
            {
                Text = "Talk to Onett."
            }
        }
    });
    local v163 = {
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
            Name = "OnettXmas24",
            DisplayName = "Onett\'s Yard Art on The Lid",
            Theme = "Xmas",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Zone = "Mountain Top Field",
                    Amount = 25000000
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Gifted Bee",
                    Amount = 10000000,
                    Desc = "Collect 10,000,000 Pollen with Gifted Bees."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Porcelain Dipper",
                    Amount = 10000000,
                    Desc = "Collect 10,000,000 Pollen with the Porcelain Dipper."
                },
                {
                    Type = "Earn Badges",
                    Set = "Sticker Stack",
                    Amount = 2
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 1,
                    Description = "Collect a Sticker spawned by your Tool while Gathering.",
                    Tag = { "Stickers", "ReceivedBySource", "Found By Tool" }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Onett",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Green Circle", "Blue Square", "Green Circle" },
                        Amount = { 4, 2, 4 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Onett",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Happy Fish", "Blob Bumble Bee" },
                        Amount = { 4, 1 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Onett",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "White Button Mushroom", "Porcini Mushroom", "Fly Agaric Mushroom" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Onett",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Porcelain Dipper", "Golden Rake" }
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000000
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
                    Category = "Beequip",
                    Type = "Paper Angel",
                    Amount = 1,
                    Quality = { 0.4, 0.8 }
                }, {
                    Category = "Eggs",
                    Type = "WhiteBalloon",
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
                } },
            Expiration = Value
        }
    };
    local v164 = {};
    local v165 = {};
    local v166 = {
        Text = "A canvas for my Beesmas yard art! It\'s a nativity scene!",
        DelayPresses = 1
    };
    local u167 = nil;
    local u168 = nil;
    local u169 = "Onett\'s Lid Art";
    local u170 = nil;
    local u171 = nil;

    function v166.Cutscene() -- Line: 10
        -- upvalues: u169 (copy), u168 (ref), u167 (ref), u170 (copy), u171 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u168 then
            u168 = "CameraTarget";
        end;

        local v172 = game.Workspace.Toys[u169]:FindFirstChild(u168);
        local Position = v172.Position;

        if not u167 then
            u167 = "CameraPos";
        end;

        local WorldPosition = v172:FindFirstChild(u167).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u170 or 1, u171 or 9999999999999);
    end;

    v165[1], v165[2], v165[3], v165[4], v165[5], v165[6], v165[7], v165[8], v165[9], v165[10], v165[11], v165[12], v165[13], v165[14], v165[15], v165[16] = "This lid has been a formidable foe of mine for years now.", "By lid I mean this white platform to my left... I can\'t undo it no matter what.", "Like, it\'s really on there tight. And if anything neat was under it, well it\'s probably gone by now.", "So I\'ve given up trying to open it this summer and instead I\'m using the lid as a canvas.", v166, "As you can see, it\'s almost complete. Got some of my favorite Bee Swarm friends up there.", "But the cradle in the middle is empty... I just can\'t figure out what should go there.", {
    Text = "I\'ll need your help to rekindle my inspiration.",
    EndCutscene = true
}, "You know, decorating with Stickers can be pretty artistic.", "If you gather some Stickers for me, I think that\'ll get my creative juices flowing.", "But gathering Stickers isn\'t easy. I recommend you trade with friends to speed up the process.", "After I finish this yard art, I think it could really inspire you and your bees!", "Oh, by the way, have you been using the Sticker Stack?", "You can add 1 of each type of Sticker to the Sticker Stack in the 15 Bee Zone, near Honey Bee.", "And when you do, it activates a special Sticker Stack boost.", "The boost improves with every Sticker you add to the stack, in both stats and duration.";
    v165[17], v165[18], v165[19], v165[20], v165[21] = "So Stickers aren\'t technically just cosmetics after all...", "(cough)", "They\'re more like a bunch of tiny perks that can add up.", "Once you have enough of them it\'s pretty strong!", "And you\'ll need to have a Sticker Stack height of 50 Stickers to complete this quest anyhow.";
    v164.Say = v165;
    v163.Start = v164;
    local v173 = {};
    local v174 = {};
    local v175 = {
        Text = "Exactly what this yard art needs. It can only be one thing.",
        DelayPresses = 1
    };
    local u176 = "CameraPosBaby";
    local u177 = "CameraTargetBaby";
    local u178 = "Onett\'s Lid Art";
    local u179 = nil;
    local u180 = nil;

    function v175.Cutscene() -- Line: 10
        -- upvalues: u178 (copy), u177 (ref), u176 (ref), u179 (copy), u180 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u177 then
            u177 = "CameraTarget";
        end;

        local v181 = game.Workspace.Toys[u178]:FindFirstChild(u177);
        local Position = v181.Position;

        if not u176 then
            u176 = "CameraPos";
        end;

        local WorldPosition = v181:FindFirstChild(u176).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u179 or 1, u180 or 9999999999999);
    end;

    function v175.Action() -- Line: 3068
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("OnettXmas24");
    end;

    v174[1], v174[2], v174[3], v174[4], v174[5], v174[6], v174[7], v174[8], v174[9], v174[10], v174[11], v174[12], v174[13], v174[14] = "Wow, you actually got all those Stickers? Now THAT\'S what I call inspiring.", "Hmm, yep, and now the answer is so clear...", v175, {
    Text = "A Baby Bee! The perfect symbol of hope, joy and cheer!",

    Action = function() -- Line: 3074, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("OnettXmas24");
    end
}, "And pretty easy to draw, so that\'s nice.", "Anyways, now that this yard art is done, you can gander at it once every 8 hours.", "When you do, it\'ll summon 3 temporary bees to join your swarm for 30 minutes.", "It\'ll also give you a variety of random gifts. Hopefully to make up for the resources you spent on those Stickers.", "And best of all, it\'ll summon a 🌟 Guiding Star 🌟 in a random field for you and your friends to use!", "Guiding Stars boost pollen, convert rate, and capacity for all players in the field.", "They usually go to fields you\'ve collected the least in, so they\'re a great way to catch up on your badges.", {
    Text = "Hope this helps you throughout this entire Beesmas!",
    EndCutscene = true
}, "Thanks for gathering all those Stickers for me! And for playing my game!", "Happy Summersmas! Or whatever we\'re calling this.";
    v173.Say = v174;
    v163.Finish = v173;
    p156:AddOverrideEvent(v163);
end;

function v1.InitRileyBee(p182) -- Line: 3139
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p182:AddOverrideEvent({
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
                Flags = { "Gifted Riley BeeXmas2024" }
            } },
        Start = {
            Say = { "Bucko Bee better not use that Snow Machine! It\'s TOO DANG COLD!" }
        },
        Options = {
            {
                Text = "Give Present to Gifted Riley Bee.",
                ActionTag = "GivePresentGifted Riley BeeXmas2024",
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
                        Flags = { "Gifted Riley BeeXmas2024" }
                    } },

                Action = function(p183) -- Line: 3180, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p183);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p183, "Gifted Riley BeeXmas2024");
                    PlayerTools.Alert(p183, "🎁 Gifted Riley Bee has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "RedExtract",
                            Amount = 3
                        }, {
                            Category = "Eggs",
                            Type = "RedBalloon",
                            Amount = 3,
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

                        if ItemPackages.CanGive(v, Stats, p183) then
                            ItemPackages.Give(v, Stats, p183);
                        end;
                    end;
                end,

                Response = {
                    Say = { "What\'s that in your hands?? GET OUT!!", "A [present] for me? What could it be?!", "...(krumple krumple)...", "WOOOOW! It\'s a whole book of [Red Palm Hand Stickers]!", "How many are in here??? Like 50? This is crazy!", "I\'m going to stick these all over the HQ.", "And if I don\'t want to talk to someone I\'ll just stick one of these on them", "And I\'ll say \"talk to the hand\", LOL! That\'ll be awesome!", "Thanks so much! And hey, I got YOU a [present] too...", "It\'s the [Electric Candle Ornament]!", "With that on the Beesmas Tree, you\'ll receive these boosts:", "+25% Convert Rate", "+25% Capacity in the Rose Field and Mushroom Field", "and +15% Pollen from Flames!", "That should heat things up for the Honeydays!" }
                }
            },
            {
                Text = "Talk to Gifted Riley Bee."
            }
        }
    });
    local v184 = {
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
            Name = "RileyXmas24",
            DisplayName = "Riley Bee\'s Honeyday Candles",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Goo",
                    Color = "Red",
                    Amount = 10000000
                }, {
                    Type = "Collect Pollen",
                    Tag = "Scythe",
                    Amount = 5000000,
                    Desc = "Collect 5,000,000 Pollen with the Scythe."
                }, {
                    Type = "Collect Pollen",
                    Zone = "Red Brick Field",
                    Amount = 10000000,
                    Challenge = true
                }, {
                    Type = "Collect Tokens",
                    Tag = "Red Clay Planter",
                    Amount = 30,
                    DisplayAsFrom = "Red Clay Planters"
                }, {
                    Type = "Spawn Flames",
                    Amount = 250
                }, {
                    Type = "Use Items",
                    Item = "SoftWax",
                    Amount = 10
                }, {
                    Type = "Obtain To Give",
                    NPC = "Riley Bee",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Small Flame", "Waxing Crescent Moon", "Blowing Leaf" },
                        Amount = { 3, 4, 4 }
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Riley Bee",
                    Pack = {
                        Category = "Sticker",
                        Type = "Scythe",
                        Amount = 1
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Riley Bee",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Red Palm Hand", "Alert Icon" }
                    }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RedExtract",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 1
                }, {
                    Category = "Beequip",
                    Type = "Electric Candle",
                    Amount = 1,
                    Quality = { 0.6, 1 }
                }, {
                    Category = "Eggs",
                    Type = "RedBalloon",
                    Amount = 2,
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
    local v185 = {};
    local v186 = {};
    local v187 = {
        Text = "At least we\'ve got these candles. Once we light them up, it\'ll be a little warmer...",
        DelayPresses = 1
    };
    local u188 = nil;
    local u189 = nil;
    local u190 = "Honeyday Candles";
    local u191 = nil;
    local u192 = nil;

    function v187.Cutscene() -- Line: 10
        -- upvalues: u190 (copy), u189 (ref), u188 (ref), u191 (copy), u192 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u189 then
            u189 = "CameraTarget";
        end;

        local v193 = game.Workspace.Toys[u190]:FindFirstChild(u189);
        local Position = v193.Position;

        if not u188 then
            u188 = "CameraPos";
        end;

        local WorldPosition = v193:FindFirstChild(u188).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u191 or 1, u192 or 9999999999999);
    end;

    v186[1], v186[2], v186[3], v186[4], v186[5], v186[6], v186[7], v186[8], v186[9] = "WHY is it so COLD in the summer??? It just ain\'t right.", "Is this some sort of sick joke?", "The flowers are going to DIE if it keeps snowing like this!", "It\'s just not right. Not natural. Everything\'s falling apart around here!", "What the heck did Bucko Bee do? The Blue Bees have really gone too far this time.", v187, "But I can\'t leave my post so I\'ll need you to do it!", {
    Text = "Completing this quest should ignite their flames.",
    EndCutscene = true
}, "But please hurry! I\'m freezing my wings off!";
    v185.Say = v186;
    v184.Start = v185;
    local v194 = {};
    local v195 = {};
    local v196 = {
        Text = "Everyone look! The beekeeper\'s lighting the candles!",
        DelayPresses = 1
    };
    local u197 = nil;
    local u198 = nil;
    local u199 = "Honeyday Candles";
    local u200 = nil;
    local u201 = nil;

    function v196.Cutscene() -- Line: 10
        -- upvalues: u199 (copy), u198 (ref), u197 (ref), u200 (copy), u201 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u198 then
            u198 = "CameraTarget";
        end;

        local v202 = game.Workspace.Toys[u199]:FindFirstChild(u198);
        local Position = v202.Position;

        if not u197 then
            u197 = "CameraPos";
        end;

        local WorldPosition = v202:FindFirstChild(u197).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u200 or 1, u201 or 9999999999999);
    end;

    function v196.Action() -- Line: 3440
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("RileyXmas24");
    end;

    v195[1], v195[2], v195[3], v195[4], v195[5], v195[6], v195[7], v195[8], v195[9] = "Go go go! Light em up!", v196, {
    Text = "Yaaaaaaaaaaay! We won\'t freeze to death!",

    Action = function() -- Line: 3446, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("RileyXmas24");
    end
}, "With the Honeyday Candles lit, the Red Bees are back in action!", "Now every 4 hours, you can use it to recruit 3 temporary Red Bees for 30 minutes...", "And it\'ll also give you some Wax! Usually [Soft Wax], but sometimes rarer ones!", {
    Text = "Thank you so much! Now I can finally start enjoying Beesmas!",
    EndCutscene = true
}, "And I hope you can as well! Have fun out there!", "Just don\'t you dare help Bucko Bee with that Snow Machine, got it?";
    v194.Say = v195;
    v184.Finish = v194;
    p182:AddOverrideEvent(v184);
end;

function v1.InitDapperBear(p203) -- Line: 3500
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p203:AddOverrideEvent({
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
                Flags = { "Dapper BearXmas2024" }
            } },
        Start = {
            Say = { "You\'re free to warm yourself up in my shop." }
        },
        Options = {
            {
                Text = "Give Present to Dapper Bear.",
                ActionTag = "GivePresentDapper BearXmas2024",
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
                        Flags = { "Dapper BearXmas2024" }
                    } },

                Action = function(p204) -- Line: 3537, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p204);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p204, "Dapper BearXmas2024");
                    PlayerTools.Alert(p204, "🎁 Dapper Bear has given you some gifts! 🎁", "Festive");
                    local v205 = {
                        {
                            Category = "Eggs",
                            Type = "TicketPlanter",
                            Amount = 1,
                            IgnoreCap = true
                        },
                        {
                            Category = "Eggs",
                            Amount = 1,
                            Type = require(game.ReplicatedStorage.NectarTypes).GetRandomType().Name .. "Vial"
                        },
                        {
                            Category = "Eggs",
                            Type = "Snowflake",
                            Amount = 25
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

                    for _, v in ipairs(v205) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p204) then
                            ItemPackages.Give(v, Stats, p204);
                        end;
                    end;
                end,

                Response = {
                    Say = {
                        "A present? You must really like me, huh?",
                        "Well, the feeling\'s mutual! Let\'s open these bad boys up.",
                        "...(krumple krumple)...",
                        "Of course! A [Sticker Planter]! So up my alley.",
                        "These colorful, single-use planters are guaranteed to give Stickers when they\'re harvested.",
                        "I\'m assuming you got this from the Sticker Sprout in the Hub Field, right? So neat.",
                        "You know, when I first moved here, Stickers weren\'t a thing.",
                        "But now that they\'re here, I\'m obsessed.",
                        "They\'re perfect little tools of self-expression. Quirky, varied, and extremely collectable.",
                        "I\'d love to integrate them into my identity somehow.",
                        "This [Sticker Planter] will kick-start my journey. Thanks, genuinely!",
                        "And now for you: heh, a [Ticket Planter], a Nectar Vial...",
                        "And the [Potpourri Ornament].",
                        "It\'s filled with flowers and leaves I grew in my Planters.",
                        "The fragrance is pretty strong... but hey, smells like Beesmas.",
                        "With this on the tree, you\'ll receive the following boosts:",
                        "+25% Convert Rate",
                        "+25% Capacity in the Dandelion Field",
                        "And +5% Nectar.",
                        "Hope you like it. Thanks for kickstarting my Sticker collection!",
                        "And good luck with yours. Happy Honeydays!"
                    }
                }
            },
            {
                Text = "Talk to Dapper Bear."
            }
        }
    });
    local v206 = {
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
            Name = "DapperBearXmas24",
            DisplayName = "Dapper Bear\'s Samovar",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 2500000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Amount = 2500000
                }, {
                    Type = "Collect Nectar",
                    NectarType = "Satisfying",
                    Amount = 14400
                }, {
                    Type = "Collect Tokens",
                    Tag = "Planter",
                    Amount = 100,
                    DisplayAsFrom = "Planters"
                }, {
                    Type = "Obtain To Give",
                    NPC = "Dapper Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Yellow Coffee Mug",
                        Amount = 4
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Dapper Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 3,
                        Type = { "Lanceolate Leaf", "Cordate Leaf", "Hastate Leaf" }
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Dapper Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Spore Covered Puffshroom",
                        Amount = 1
                    }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SatisfyingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Beequip",
                    Type = "Elf Cap",
                    Amount = 1,
                    Quality = { 0.6, 1 }
                }, {
                    Category = "Eggs",
                    Type = "SoftWax",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Whirligig",
                    Amount = 5,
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
    local v207 = {};
    local v208 = {};
    local v209 = {
        Text = "Bet you\'d like some nice warm Nectar, huh?",
        DelayPresses = 1
    };
    local u210 = "CamDialoguePos";
    local u211 = nil;
    local u212 = "Samovar";
    local u213 = nil;
    local u214 = nil;

    function v209.Cutscene() -- Line: 10
        -- upvalues: u212 (copy), u211 (ref), u210 (ref), u213 (copy), u214 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u211 then
            u211 = "CameraTarget";
        end;

        local v215 = game.Workspace.Toys[u212]:FindFirstChild(u211);
        local Position = v215.Position;

        if not u210 then
            u210 = "CameraPos";
        end;

        local WorldPosition = v215:FindFirstChild(u210).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u213 or 1, u214 or 9999999999999);
    end;

    v208[1], v208[2], v208[3], v208[4], v208[5], v208[6], v208[7], v208[8], v208[9], v208[10] = "It\'s unnaturally cold for this time of year.", "Thankfully I\'ve got this snazzy coat. As well insulated as it is stylish.", "And I keep the temperature nice and cozy in my shop no matter what.", "But you and your bees must be freezing out there in the fields.", v209, "Well, if you help me polish up my Samovar, there\'ll be plenty to go around.", "A Samovar is a traditional device originating from Russia usually used for tea.", "But I like to use it for warming Nectar, and to reconstitute dried [Honeysuckles].", {
    Text = "Help me complete this quest, and I\'ll let you use it free of charge.",
    EndCutscene = true
}, "Well, apart from the Stickers I\'ll need you to get. Those will be your fee, heh.";
    v207.Say = v208;
    v206.Start = v207;
    local v216 = {};
    local v217 = {};
    local v218 = {
        Text = "Well, let\'s go ahead and polish the Samovar right up.",
        DelayPresses = 1
    };
    local u219 = "CamDialoguePos";
    local u220 = nil;
    local u221 = "Samovar";
    local u222 = nil;
    local u223 = nil;

    function v218.Cutscene() -- Line: 10
        -- upvalues: u221 (copy), u220 (ref), u219 (ref), u222 (copy), u223 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u220 then
            u220 = "CameraTarget";
        end;

        local v224 = game.Workspace.Toys[u221]:FindFirstChild(u220);
        local Position = v224.Position;

        if not u219 then
            u219 = "CameraPos";
        end;

        local WorldPosition = v224:FindFirstChild(u219).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u222 or 1, u223 or 9999999999999);
    end;

    function v218.Action() -- Line: 3809
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("DapperBearXmas24", "CamDialoguePos");
    end;

    v217[1], v217[2], v217[3], v217[4], v217[5], v217[6], v217[7], v217[8], v217[9], v217[10], v217[11], v217[12] = "That was quicker than I expected! You must be thirsty.", v218, "...(scrub scrub)...", {
    Text = "Mmhmm, shiny! A Diamond Bee in the rough.",

    Action = function() -- Line: 3816, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("DapperBearXmas24", "CamDialoguePos");
    end
}, "As pretty as the day I thrifted it.", "Now that it\'s ready, you can use the Samovar once every 6 hours for some Nectar, [Honeysuckles], and other rewards", "The Nectar you get will always be a random type, and starts at 1 hour.", "Each time you use it, the amount of Nectar goes up by 5 minutes (up to 4 hours).", "As the Samovar\'s brew gets stronger, you\'ll also get more [Honeysuckles].", {
    Text = "Use it enough and you might be surprised how much joy it can bring you.",
    EndCutscene = true
}, "I hope it keeps you warm out there while you\'re grinding away in the snow.", "Happy Honeydays! Check in with you soon.";
    v216.Say = v217;
    v206.Finish = v216;
    p203:AddOverrideEvent(v206);
end;

function v1.InitStickBug(p225) -- Line: 3886
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p225:AddOverrideEvent({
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
                Flags = { "Stick BugXmas2024" }
            } },
        Start = {
            Say = { "You beekeepers are funny with your seasonal traditions." }
        },
        Options = {
            {
                Text = "Give Present to Stick Bug.",
                ActionTag = "GivePresentStick BugXmas2024",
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
                        Flags = { "Stick BugXmas2024" }
                    } },

                Action = function(p226) -- Line: 3925, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p226);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p226, "Stick BugXmas2024");
                    PlayerTools.Alert(p226, "🎁 Stick Bug has given you some gifts! 🎁", "Festive");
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
                            Category = "Eggs",
                            Type = "Stinger",
                            Amount = 25
                        }, {
                            Category = "Ornament",
                            Type = "Partridge In A Stick Bug"
                        } }) do
                        v.Alert = true;
                        v.Logged = true;

                        if ItemPackages.CanGive(v, Stats, p226) then
                            ItemPackages.Give(v, Stats, p226);
                        end;
                    end;

                    local StickBugChallenge = require(game.ServerStorage.StickBugChallenge);

                    if StickBugChallenge.IsRunning() then
                        return;
                    end;

                    local v227 = require(game.ServerStorage.PlayerTools).CheckStatReqs(p226, { {
                            Type = "Completed Quests",
                            Quests = { "StickBugXmas24" }
                        } }) and {
                        Festive = true
                    } or nil;
                    StickBugChallenge.Run(p226, v227);
                end,

                Response = {
                    Say = { "They keep me entertained for sure.", "Now, let\'s see what you\'ve brought me.", "...(krumple krumple)...", "Oh wow, it\'s an entire gallon of spinner oil!", "These will keep my spinner traps well lubricated. They were starting to slow down!", "Extremely thoughtful of you, flesh bug. But you just might regret it, heheh.", "Now for your gift: it\'s a [Partridge In A Stick Bug Ornament].", "With that on the tree, you\'ll receive the following buffs:", "+25% Convert Rate...", "+25% Capacity on the Cactus Field and Pepper Patch...", "And +5% Gifted Bee Pollen.", "Hope you find it useful. But first, let\'s test out that spinner oil." }
                }
            },
            {
                Text = "Talk to Stick Bug."
            }
        }
    });
    local v229 = {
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
            Name = "StickBugXmas24",
            DisplayName = "Stick Bug\'s Nymph Hats",
            Theme = "Xmas",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 3000000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 2000000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Amount = 1000000000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Stick Bug",
                    Amount = 400,
                    DisplayAsFrom = "Stick Bug"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Defense Totem",
                    Amount = 200,
                    DisplayAsFrom = "Stick Bug Defense Totems"
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Stick Bug",
                    Pack = {
                        Category = "Sticker",
                        Type = "Right Facing Stump Snail",
                        Amount = 1
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Stick Bug",
                    Pack = {
                        Category = "Sticker",
                        Amount = 2,
                        Type = { "Forward Facing Spider", "Small Blue Chick" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Stick Bug",
                    Pack = {
                        Category = "Sticker",
                        Amount = 2,
                        Type = { "Menacing Mantis", "Little Scorpion" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Stick Bug",
                    Pack = {
                        Category = "Sticker",
                        Amount = 3,
                        Type = { "Left Facing Ant", "Forward Facing Aphid" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Stick Bug",
                    Pack = {
                        Category = "Sticker",
                        Type = "Walking Stick Nymph",
                        Amount = 4
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 20000000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 100,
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
                    Category = "Beequip",
                    Type = "Kazoo",
                    Amount = 1,
                    Quality = { 0.5, 1 }
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 20,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoboPass",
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

            OnComplete = function(u228) -- Line: 4140, Name: OnComplete
                task.spawn(function() -- Line: 4141
                    -- upvalues: u228 (copy)
                    task.wait(2);

                    if not require(game.ServerStorage.PlayerTools).IsActive(u228) then
                        return;
                    end;

                    local StickBugChallenge = require(game.ServerStorage.StickBugChallenge);

                    if StickBugChallenge.IsRunning() then
                        return;
                    end;

                    StickBugChallenge.Run(u228, {
                        Festive = true
                    });
                end);
            end,

            Expiration = Value
        }
    };
    local v230 = {};
    local v231 = {};
    local v232 = {
        Text = "The Stick Nymphs really want to get dolled up for the season.",
        DelayPresses = 1
    };
    local u233 = nil;
    local u234 = nil;
    local u235 = "Festive Nymphs";
    local u236 = nil;
    local u237 = nil;

    function v232.Cutscene() -- Line: 10
        -- upvalues: u235 (copy), u234 (ref), u233 (ref), u236 (copy), u237 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u234 then
            u234 = "CameraTarget";
        end;

        local v238 = game.Workspace.Toys[u235]:FindFirstChild(u234);
        local Position = v238.Position;

        if not u233 then
            u233 = "CameraPos";
        end;

        local WorldPosition = v238:FindFirstChild(u233).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u236 or 1, u237 or 9999999999999);
    end;

    v231[1], v231[2], v231[3], v231[4], v231[5], v231[6], v231[7] = "Hey there flesh-bug.", "Think you could lend me a hand?", v232, "But I don\'t have any festive hats, or the stuff I need to make them.", "I\'m not really a festive sort of bug, and I don\'t keep a lot of stuff on hand.", "But just look at those nymphs, so barren and bummed.", {
    Text = "Could you collect what I need to cheer them up?",
    EndCutscene = true
};
    v230.Say = v231;
    v229.Start = v230;
    local v239 = {};
    local v240 = {};
    local v241 = {
        Text = "Here you go little twigs - the flesh bug\'s got your back.",
        DelayPresses = 1
    };
    local u242 = nil;
    local u243 = nil;
    local u244 = "Festive Nymphs";
    local u245 = nil;
    local u246 = nil;

    function v241.Cutscene() -- Line: 10
        -- upvalues: u244 (copy), u243 (ref), u242 (ref), u245 (copy), u246 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u243 then
            u243 = "CameraTarget";
        end;

        local v247 = game.Workspace.Toys[u244]:FindFirstChild(u243);
        local Position = v247.Position;

        if not u242 then
            u242 = "CameraPos";
        end;

        local WorldPosition = v247:FindFirstChild(u242).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u245 or 1, u246 or 9999999999999);
    end;

    function v241.Action() -- Line: 4204
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("StickBugXmas24");
    end;

    v240[1], v240[2], v240[3], v240[4], v240[5], v240[6], v240[7], v240[8] = "Now let\'s take those Stickers and turn them into hats somehow.", v241, {
    Text = "There. Happy?",

    Action = function() -- Line: 4210, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("StickBugXmas24");
    end
}, "Now that the Stick Nymphs have hats, Festive Nymphs may spawn during challenges you start with me.", "Festive Nymphs give improved loot, and grant a stack of \"Festive Nymph Blessing\" when you defeat them.", "That blessing gives bonus Capacity, Instant Bee Gather Conversion, Honey Per Pollen, and Bee Attack.", "It stacks up to 250 times and lasts 8 hours. Should be a nice boost to your hive.", {
    Text = "Seems like the Nymphs are raring to go. How about we test their new hats out.",
    EndCutscene = true
};
    v239.Say = v240;
    v229.Finish = v239;
    p225:AddOverrideEvent(v229);
end;

function v1.InitRoboBearOptions(p248, p249) -- Line: 4263
    -- upvalues: Value (copy)
    p248:AddOverrideEvent({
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
                Flags = { "Robo BearXmas2024" }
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
                ActionTag = "GivePresentRobo BearXmas2024",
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
                        Flags = { "Robo BearXmas2024" }
                    } },

                Action = function(p250) -- Line: 4309, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p250);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p250, "Robo BearXmas2024");
                    PlayerTools.Alert(p250, "🎁 Robo Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "HardWax",
                            Amount = 2
                        }, {
                            Category = "Eggs",
                            Type = "RoboPass",
                            Amount = 1,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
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

                        if ItemPackages.CanGive(v, Stats, p250) then
                            ItemPackages.Give(v, Stats, p250);
                        end;
                    end;
                end,

                Response = {
                    Say = { "CHARITABLE GIFT DETECTED", "I am shocked and I am thankful and I will open this package now.", ">> Commencing Unwrapping Sequence", "...(krumple krumple)...", "I\'ve been gifted 32GB OF DDR5 RAM!", "With this, I\'ll be able to generate challenge rounds approximately 0.389% faster!", "I will gladly accept this and offer you this in return: the [Digital Pet Ornament]!", "With that on the Beesmas Tree, you\'ll receive the following boosts:", "+10% Capacity", "+25% Capacity in the Spider Field", "+10% Pollen from Event Bees", "And +5% Pollen from Duped Abilities!", "Thank you generous beekeeper.", ">> GIFT EXCHANGE SEQUENCE COMPLETE: OUTCOME SUCCESS" }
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

                Action = function(p251) -- Line: 4393, Name: Action
                    if not require(game.ServerStorage.PlayerTools).GetStats(p251) then
                        return;
                    end;

                    local PlayerTools = require(game.ServerStorage.PlayerTools);

                    if PlayerTools.CheckStatReqs(p251, { {
                            Type = "During Robo Bear Challenge"
                        } }) then
                        return;
                    end;

                    require(game.ReplicatedStorage.ItemPackages);
                    local v252 = {
                        Category = "Eggs",
                        Type = "RoboPass",
                        Amount = 1
                    };

                    if not PlayerTools.HasItem(p251, v252) then
                        return;
                    end;

                    PlayerTools.TakeItem(p251, v252);
                    require(game.ServerStorage.RoboBearChallenge).RunForPlayer(p251);
                end,

                Response = {
                    Say = { "> INITIATING Challenge-Type: ROBO BEAR", "> 3.. 2.. 1.. *BEEEEEEEEEEP*" }
                }
            },
            {
                Text = "Explain the rules.",
                Response = {
                    Say = p249
                }
            }
        }
    });
end;

function v1.InitRoboBearQuest(p253, p254) -- Line: 4457
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local v255 = {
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
                Quest = "RoboBearXmas24",
                Negate = true
            },
            {
                Type = "Completed Quests",
                Quests = { "Robo1" }
            }
        },
        Quest = {
            Name = "RoboBearXmas24",
            DisplayName = "Robo Bear\'s Party Cake",
            Theme = "Xmas",
            Tasks = {
                {
                    Type = "Collect Goo",
                    Amount = 16777216
                },
                {
                    Type = "Collect Items",
                    Item = "Cog",
                    Amount = 512
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCLegendaryUpgradesPurchased",
                    Amount = 2,
                    Description = "Purchase 2 Legendary Upgrade in Robo Bear\'s Challenge."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCEpicUpgradesPurchased",
                    Amount = 4,
                    Description = "Purchase 4 Epic Upgrades in Robo Bear\'s Challenge."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "RBCRareUpgradesPurchased",
                    Amount = 8,
                    Description = "Purchase 8 Rare Upgrades in Robo Bear\'s Challenge."
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Cogmower",
                    Amount = 32
                },
                {
                    Type = "Pick Bees In RBC",
                    Rarity = "Legendary",
                    Amount = 16
                },
                {
                    Type = "Pick Bees In RBC",
                    Rarity = "Rare",
                    Amount = 8
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Golden Cogmower",
                    Amount = 1
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Convert Pollen",
                    Amount = 1
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Robo Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Pink Cupcake",
                        Amount = 4
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Robo Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 4,
                        Type = { "Lightning", "Barcode" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Robo Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 2,
                        Type = { "Magnet", "Electro-Magnet", "Pulsar" }
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 268435456
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 64
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 32
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 16
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 8,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SmoothDice",
                    Amount = 4,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 2,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoboPass",
                    Amount = 2,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v256 = {};
    local v257 = {};
    local v258 = {
        Text = "For that reason, I have begun assembling the foundations for a Robo Party Cake.",
        DelayPresses = 1
    };
    local u259 = nil;
    local u260 = nil;
    local u261 = "Robo Party Cake";
    local u262 = nil;
    local u263 = nil;

    function v258.Cutscene() -- Line: 10
        -- upvalues: u261 (copy), u260 (ref), u259 (ref), u262 (copy), u263 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u260 then
            u260 = "CameraTarget";
        end;

        local v264 = game.Workspace.Toys[u261]:FindFirstChild(u260);
        local Position = v264.Position;

        if not u259 then
            u259 = "CameraPos";
        end;

        local WorldPosition = v264:FindFirstChild(u259).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u262 or 1, u263 or 9999999999999);
    end;

    v257[1], v257[2], v257[3], v257[4], v257[5], v257[6], v257[7], v257[8], v257[9], v257[10], v257[11], v257[12], v257[13] = "*BEEP* *BOOP* *BEEP BEEP*", ">> Commencing Anniversary Celebratory Sequence", "Dear User, I am pleased to inform you that this game, Bee Swarm Simulator,", "Is now over 6 years old!", v258, "As you may be able to deduce, the cake has not finished loading.", "I require your assistance to assemble the remainder.", "If you complete the cake, you\'ll be able to host Robo Parties", "And surprise the entire server with a celebratory robot invasion!", {
    Text = "One moment please.",
    EndCutscene = true
}, ">> UPLOADING QUEST TO USER\'S QUEST MENU", ">> UPLOAD COMPLETE", "Good Luck!";
    v256.Say = v257;
    v255.Start = v256;
    local v265 = {};
    local v266 = {};
    local v267 = {
        Text = ">> UPLOADING CAKE PARTS TO SCAFFOLDING",
        DelayPresses = 1
    };
    local u268 = nil;
    local u269 = nil;
    local u270 = "Robo Party Cake";
    local u271 = nil;
    local u272 = nil;

    function v267.Cutscene() -- Line: 10
        -- upvalues: u270 (copy), u269 (ref), u268 (ref), u271 (copy), u272 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u269 then
            u269 = "CameraTarget";
        end;

        local v273 = game.Workspace.Toys[u270]:FindFirstChild(u269);
        local Position = v273.Position;

        if not u268 then
            u268 = "CameraPos";
        end;

        local WorldPosition = v273:FindFirstChild(u268).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u271 or 1, u272 or 9999999999999);
    end;

    function v267.Action() -- Line: 4601
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("RoboBearXmas24");
    end;

    v266[1], v266[2], v266[3], v266[4], v266[5], v266[6], v266[7], v266[8], v266[9], v266[10], v266[11], v266[12], v266[13], v266[14], v266[15], v266[16] = "*BEEP* *BOOP* *BEEP BEEP*", "QUEST COMPLETION DETECTED", "Good work User!", "We\'re now able to assemble the remaining elements of the Robo Party Cake", v267, "...", {
    Text = ">> CAKE ASSEMBLED! READY TO PARTY",

    Action = function() -- Line: 4608, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("RoboBearXmas24");
    end
}, "Now that this delicious cake is complete, you can initiate a Robo Party once every 3 hours.", "When you do, an assortment of Party Robots will spawn all over the map.", "You and the rest of the players in the server will have 3 minutes to defeat them.", "Defeating Party Robots can grant items and [Robo Party Blessing].", "Defeating all the robots grants bonus rewards and blessing, and ranks up your cake!", "But failing to defeat all the robots in 3 mins ranks your cake down : (", "The higher the rank, the stronger the robots, and the better your rewards.", {
    Text = "Work together with other players to complete your Robo Parties.",
    EndCutscene = true
}, "Teamwork is optimal for maximizing jubilation, and benefits everyone.";
    v266[17] = "Happy Anniversary! And Good Luck!";
    v265.Say = v266;
    v255.Finish = v265;
    p253:AddOverrideEvent(v255);
end;

function v1.InitSpiritBear(p274) -- Line: 4632
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p274:AddOverrideEvent({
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
                Flags = { "Spirit BearXmas2024" }
            } },
        Start = {
            Say = { "Mmmm...mhmm...(she\'s murmuring to herself with her eyes close)..." }
        },
        Options = {
            {
                Text = "Give Present to Spirit Bear.",
                ActionTag = "GivePresentSpirit BearXmas2024",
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
                        Flags = { "Spirit BearXmas2024" }
                    } },

                Action = function(p275) -- Line: 4673, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p275);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p275, "Spirit BearXmas2024");
                    PlayerTools.Alert(p275, "🎁 Spirit Bear has given you some gifts! 🎁", "Festive");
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

                        if ItemPackages.CanGive(v, Stats, p275) then
                            ItemPackages.Give(v, Stats, p275);
                        end;
                    end;

                    require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
                    require(game.ServerStorage.GameEffectsServer).Run({
                        Type = "WindySwarm",
                        Field = "Dandelion Field",
                        Count = 1,
                        Level = 8
                    });
                    task.spawn(function() -- Line: 4717
                        task.wait(2);
                        local WindShrine = require(game.ServerStorage.WindShrine);
                        WindShrine.PlaySound(1);
                        WindShrine.BlowChimes();
                    end);
                end,

                Response = {
                    Say = {
                        "...",
                        "Huh? I\'m up, I\'m up.",
                        "Hello.",
                        "Good to you see you.",
                        "Hmm... what?",
                        "Wait. What\'s in your hands?",
                        "Oh! What?",
                        "Wait a second...",
                        "(She looks around)",
                        "Why have you got that? Why does everything look like this? What\'s going on?",
                        "What day IS it, dear???",
                        "...",
                        "That doesn\'t add up. But I\'ve honestly no sense of time any more.",
                        "You could tell me it was October and I\'d believe you.",
                        "Although, I had a suspicion I had forgotten something this year...",
                        "Hmm. Oh! Wait.",
                        "(She reaches into her [Petal Bag])",
                        "Heheh, I hadn\'t forgotten at all!",
                        "I\'ve had a [Present] waiting for you in all along...",
                        "How long has it been in there? So long I don\'t even remember what it is!",
                        "But it has your name on it, so surely it\'s meant for you.",
                        "The one you brought me looks nicer, though.",
                        "So I suppose I should go ahead and open it.",
                        "Unless...",
                        "...",
                        "Would it not be wrong?",
                        "To open this now... willy nilly... whenever...",
                        "I thought the point of Beesmas gifts was that they were an annual tradition?",
                        "The rhythms of the seasons, accentuated by the Honeydays, or other customs...",
                        "Produces a familiar sway that acts as a point of reference, no? For our progress...",
                        "For our growth...",
                        "Mmmh. They give the structure to our lives upon which change can grow!",
                        "Our daily, our monthly, our yearly routines, establish themselves like vines on that lattice.",
                        "So would we dare shake it up!?",
                        "(Cough)",
                        "Dare to exchange these NOW? And risk losing that rhythm?",
                        "Might knock our petals off!",
                        "Before you know it, you\'ll be just like me.",
                        "Lost in a timeless, sleepy fog. No clue what month it is.",
                        "...",
                        "Hmm, but you do have a point, dear. The rhythm\'s already lost!",
                        "Perhaps we\'ve already moved on to this, mmm, post-annular era.",
                        "Perhaps the years themselves are getting longer...",
                        "Or maybe tradition was always a silly concept. A cage more than a stage.",
                        "I mean, I\'ve always been an innovator. A trailblaizer.",
                        "Always tried to switch things up - to never settle into a groove.",
                        "So why shouldn\'t Beesmas be now?",
                        "We could open these [Presents] up, and begin to make it so.",
                        "So. Let\'s see what you brought Spirit Bear!",
                        "...(krumple krumple)...",
                        "Oh! A Flying Windy Bee Sticker!",
                        "I don\'t remember seeing this Sticker in the, what do you call it",
                        "That menu that lists all the Stickers, you know, dear.",
                        "The compendium? No.",
                        "That\'s not right.",
                        "...",
                        "The Index! Yes, of course. The Sticker Index.",
                        "Well, last I checked this Sticker wasn\'t in it.",
                        "That makes it extra special!",
                        "Thank you so much, dear! I\'ll stick this somewhere nice.",
                        "(She sticks it on her [Petal Wand])",
                        "Ok. Now, you open yours!",
                        "Go on!",
                        "...(krumple krumple)...",
                        "That\'s the [Memory Match Ornament]! My Memory Match Ornament.",
                        "The one I won myself way back in... well, it was a long time ago.",
                        "Oh, it says right there: way back in 1983! Probably before you were born, you do look so young.",
                        "With that on the tree, you\'ll receive these boosts:",
                        "+25% Convert Rate",
                        "+25% Capacity in the Stump Field",
                        "And +5% Pollen from Bee Abilities!",
                        "Don\'t think they give these out anymore. The Memory Match Committee isn\'t what it used to be.",
                        "People don\'t need to practice to keep their memory sharp when they\'ve got smartphones. Every answer in their pocket.",
                        "As if Memory Match actually helps with memory at all. I mean, look at me.",
                        "Memory Match Champ and I can\'t even keep track of the month.",
                        "But you enjoy that, it\'ll look nice on the tree!",
                        "Happy Honeydays, I suppose!"
                    }
                }
            },
            {
                Text = "Talk to Spirit Bear."
            }
        }
    });
    local v277 = {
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
            Name = "SpiritBearXmas24",
            DisplayName = "Spirit Bear\'s Galentine\'s Shrine",
            Theme = "Xmas",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 110000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "White Brick Field",
                    Amount = 4000000,
                    Challenge = true
                },
                {
                    Type = "Collect Goo",
                    Zone = "Rose Field",
                    Amount = 4000000
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "NectarCondenserUses",
                    Amount = 1,
                    Description = "Use the Nectar Condenser."
                },
                {
                    Type = "Match Pairs",
                    Amount = 40
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    UnitName = "Stickers",
                    Amount = 10,
                    Description = "Collect 10 Stickers found by your Bees while Gathering.",
                    Tag = { "Stickers", "ReceivedBySource", "Found By Bee" }
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Brick Bloom",
                    Amount = 200,
                    DisplayAsFrom = "Brick Blooms"
                },
                {
                    Type = "Donate To Wind Shrine",
                    Item = "HardWax",
                    Amount = 10
                },
                {
                    Type = "Donate To Wind Shrine",
                    Item = "StarJelly",
                    Amount = 1
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Spirit Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Small Pink Tulip", "Pink Chair", "Shrugging Heart" },
                        Amount = { 6, 3, 2 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Spirit Bear",
                    Pack = {
                        Category = "Sticker",
                        Amount = 4,
                        Type = { "Window", "Simple Skyscraper" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Spirit Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Pale Heart",
                        Amount = 3
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Spirit Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Diamond Cluster",
                        Amount = 1
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 250000000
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
                    Category = "Beequip",
                    Type = "Horn Ornament",
                    Amount = 1,
                    Quality = { 0.2, 1 }
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "PinkBalloon",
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

            OnComplete = function(p276) -- Line: 5025, Name: OnComplete
                require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
            end,

            Expiration = Value
        }
    };
    local v278 = {};
    local v279 = { "...", "Is it snowing, or did someone get into my [Glitter] stash?", "Because it\'s definitely NOT winter, no no.", "Even I know that, and I\'ve hardly a sense of time at all.", "Heheh. But I do have a lot of [Glitter].", "Have always loved [Glitter], and anything else that makes things shine.", "I\'ve always had a desire to shine myself.", "And, yes, I did use to doll myself up with that stuff. Buuut, not for suitors.", "For the beauty of it alone! And I was often alone, and liked that.", "Never had too much time for others.", "(Cough)", "So it may surprise you to hear how much I love: Love.", "And I\'m talking about the romantic stuff! The good stuff! The hot stuff!", "Not that stuff, silly, get your mind out of the gutter.", "But that sweet sensation of loooove. Young love, old love, all love.", "And the celebration of it!" };
    local v280 = {
        Text = "The Galentine\'s Shrine, well, it\'s actually just the Wind Shrine",
        DelayPresses = 1
    };
    local u281 = nil;
    local u282 = nil;
    local u283 = "Galentines Shrine";
    local u284 = nil;
    local u285 = nil;

    function v280.Cutscene() -- Line: 10
        -- upvalues: u283 (copy), u282 (ref), u281 (ref), u284 (copy), u285 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u282 then
            u282 = "CameraTarget";
        end;

        local v286 = game.Workspace.Toys[u283]:FindFirstChild(u282);
        local Position = v286.Position;

        if not u281 then
            u281 = "CameraPos";
        end;

        local WorldPosition = v286:FindFirstChild(u281).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u284 or 1, u285 or 9999999999999);
    end;

    v279[17], v279[18], v279[19], v279[20], v279[21], v279[22], v279[23], v279[24], v279[25], v279[26], v279[27], v279[28], v279[29], v279[30], v279[31], v279[32] = "Maybe I like it so much because I never got enough of it.", "Heheh. That\'s a lie, I had my fill. But still.", "I never did lock it down. Tie the knot. You know, til death do they part type stuff.", "But, I do hope everyone has the chance to experience love.", "...", "Why am I on about love?", "I have a point, don\'t worry dear.", "I\'m on about love because it\'s time to decorate the Galentine\'s Shrine!", v280, "Except we paint it all pink and doll it up with bows and hearts!", "We do this, to celebrate love! Each and every year, for Galentine\'s Day.", "And legend says the Galentine\'s Shrine brings true love to all who visit it...", "Like Cupid\'s arrow, in the form of a warm breeze. A gale. Love that sweeeeps you off your feet.", {
    Text = "Doesn\'t that sound lovely?",
    EndCutscene = true
}, "Now, I do enjoy decorating it, but I\'m not so fond of gathering the supplies.", "Takes a lot of movement, and I\'m old, right?";
    v279[33], v279[34], v279[35], v279[36], v279[37], v279[38], v279[39], v279[40], v279[41], v279[42], v279[43], v279[44], v279[45], v279[46], v279[47], v279[48] = "And some of the supplies can only be gathered in the White Brick Field.", "Do you realize where that is? All the way in the Retro Swarm Challenge...", "Can you imagine ME in THERE? Slashing at slimes, at my age?", "Heh. Well, I could probably hold my own in there. But still, I\'m quite tired.", "So how about you gather them up and then we decorate it together?", "Sound nice?", "...", "Hmmm?", "Too busy? Oh, well that\'s unfortunate.", "I guess you\'ll just be alone forever then. Just you and your bees, like me and Windy.", "Guess you\'ll be standing up here, like me, one day", "With nobody to keep you company except thousands of busy beekeepers who don\'t have time for love.", "Heheh. No, I\'m sure you\'ve got your admirers. But not everyone is so fortunate!", "So let\'s do this for them - those who need a little help", "Those too timid to start the journey towards romantic companionship.", "They need an excuse to get started. An excuse like the Galentines Blessing...";
    v279[49], v279[50], v279[51], v279[52], v279[53] = "Decorate the Galentine\'s Shrine, and let\'s bring love to the mountain!", "...", "And if you\'re really such a misanthrope, well, you\'ll want to help me anyways.", "Because if you do, I\'ve give you the password to the Winter Memory Match game.", "And you can win some sweet stuff in there.";
    v278.Say = v279;
    v277.Start = v278;
    local v287 = {};
    local v288 = {};
    local v289 = {
        Text = "Well then, let\'s get decorating!",
        DelayPresses = 1
    };
    local u290 = nil;
    local u291 = nil;
    local u292 = "Galentines Shrine";
    local u293 = nil;
    local u294 = nil;

    function v289.Cutscene() -- Line: 10
        -- upvalues: u292 (copy), u291 (ref), u290 (ref), u293 (copy), u294 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u291 then
            u291 = "CameraTarget";
        end;

        local v295 = game.Workspace.Toys[u292]:FindFirstChild(u291);
        local Position = v295.Position;

        if not u290 then
            u290 = "CameraPos";
        end;

        local WorldPosition = v295:FindFirstChild(u290).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u293 or 1, u294 or 9999999999999);
    end;

    function v289.Action() -- Line: 5267
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("SpiritBearXmas24");
    end;

    v288[1], v288[2], v288[3], v288[4], v288[5], v288[6], v288[7], v288[8], v288[9], v288[10], v288[11], v288[12], v288[13], v288[14], v288[15], v288[16] = "(Yawn)", "I ain\'t gonna worry I ain\'t gonna push-", "Oh! It\'s you, dear.", "And it\'s snowing?", "...", "Oh yes, that\'s right. Bee Bear\'s magic.", "Silly fellow. Charming. I do adore his whimsical antics.", "And, I\'ve heard he\'s a lot older than he looks...", "Maybe just about my age, hmmm?", "Could it be? A match made for the Galentine\'s Shrine?", "HAH! You should see the look on your face.", "Don\'t worry, dear, I won\'t be making any moves.", "I wouldn\'t put you through that. Heheh.", "But, speaking of the Galentine\'s Shrine, you\'ve brought all the supplies, yes?", v289, "...(snip snip)...";
    v288[17], v288[18], v288[19], v288[20], v288[21], v288[22], v288[23], v288[24], v288[25], v288[26], v288[27], v288[28], v288[29], v288[30], v288[31], v288[32] = "...(shtick shtack)...", {
    Text = "Lovely! This Galentine\'s Shrine is the prettiest yet.",

    Action = function() -- Line: 5275, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("SpiritBearXmas24");
    end
}, "Just gazing at it really gets you in the mood!", "But if you really want to feel the love, there\'s a trick.", "Try donating [Strawberries] to the Galentine\'s Shrine, and just keep at it.", "Eventually, true love will take over! And you\'ll also get some special rewards.", {
    Text = "And we all love rewards.",
    EndCutscene = true
}, "Thank you for your help! And sorry if all this lovey dovey talk has made you uncomfortable.", "You\'re not out here with the bees to think about LOVE. You\'re here for honey!", "So, go ahead, take this:", "(She scribbles a password on your backpack)", "That\'s my Winter Memory Match password.", "Now, for the cost of 100 [Snowflakes], you can play Winter Memory Match once every 5 hours.", "You can win all sorts of helpful supplies in that thing. Trust me, I\'m a former Memory Match champ.", "And you know how much [Glitter] I have.", "Have fun with that dear, and do try donating [Strawberries] to the shrine!";
    v288[33], v288[34] = "Love will be waiting for you, when you\'re ready.", "It blows us all over, in time.";
    v287.Say = v288;
    v277.Finish = v287;
    p274:AddOverrideEvent(v277);
end;

function v1.InitGummyBear(p296) -- Line: 5457
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local u297 = { {
            Type = "Completed Quests",
            Quests = { "GummyBearXmas24" }
        } };

    local function tpPlayerBack(p298) -- Line: 5470
        local Character = p298.Character;

        if not Character then
            return;
        end;

        local SpawnPos = p298:WaitForChild("SpawnPos", 1);

        if SpawnPos and SpawnPos.Value.p.Y > -1000 then
            Character:MoveTo(SpawnPos.Value.Position);

            return;
        end;

        Character:MoveTo(workspace.SpawnLocation.Position + Vector3.new(0, 5, 0));
    end;

    p296:AddOverrideEvent({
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
                Flags = { "Gummy BearXmas2024" }
            } },
        Start = {
            Say = { "A beekeeper approaches, Gummy Bee!" }
        },
        Options = {
            {
                Text = "Give Present to Gummy Bear.",
                ActionTag = "GivePresentGummy BearXmas2024",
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
                        Flags = { "Gummy BearXmas2024" }
                    } },

                Action = function(p299) -- Line: 5525, Name: Action
                    -- upvalues: u297 (copy)
                    local PlayerTools = require(game.ServerStorage.PlayerTools);

                    if not PlayerTools.CheckStatReqs(p299, u297) then
                        return;
                    end;

                    local Stats = PlayerTools.GetStats(p299);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p299, "Gummy BearXmas2024");
                    PlayerTools.Alert(p299, "🎁 Gummy Bear has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "CausticWax",
                            Amount = 1,
                            IgnoreCap = true
                        }, {
                            Category = "Eggs",
                            Type = "LoadedDice",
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

                        if ItemPackages.CanGive(v, Stats, p299) then
                            ItemPackages.Give(v, Stats, p299);
                        end;
                    end;
                end,

                Response = {
                    Say = function() -- Line: 5574, Name: Say
                        -- upvalues: u297 (copy)
                        return require(game.ReplicatedStorage.ClientStatTools).CheckReqs(u297) and { "I do not recognize the ungooey cultural customs of you beekeepers.", "So primitive, so weak, so unsticky...", "But I will make an exception for you, Gummy Soldier, and receive your gift at once.", "...(krumple krumple)...", "AHAHA! An entire crate of highly volatile and likely illegal GUMMYWORKS!", "With these we can fill the sky with goo!", "Blind our enemies with an EXPLOSIVE DISPLAY of SWEETNESS!", "BOOM! BOOM! KABOOM!", "Gummy Bee is pleased.", "And Gummy Bee insists that we grant you this in return: the [Gummy Globe Ornament]!", "With that ornament on that puny tree of Beesmas, you\'ll receive the following boosts:", "+10% Capacity", "+25% Coconut Field Capacity", "+1% Super-Crit Chance", "And +10% GOO!", "USE IT WELL!" } or { "A box wrapped in colorful paper... a gift?", "You believe you\'re worthy of exchanging gifts with US? HAH", "We do not accept trifles from meager meat-based civilians.", "Prove yourself by completing our quest and we may reconsider." };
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
    p296:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "Gummy BearXmas2024" },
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
                Quests = { "GummyBearXmas24" }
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
    local v300 = {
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
            Name = "GummyBearXmas24",
            DisplayName = "Gummy Bear\'s Goo Years Beacon",
            Theme = "Xmas",
            Tasks = {
                {
                    Type = "Collect Goo",
                    Color = "White",
                    Amount = 10000000000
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
                    Amount = 1000
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Flying Ant",
                    Amount = 100
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Party Mechsquito",
                    Amount = 200
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Slime",
                    Amount = 400
                },
                {
                    Type = "Complete RBC Quests",
                    Tag = "Collect Goo",
                    Amount = 3
                },
                {
                    Type = "Defeat Puffshrooms",
                    Rarity = "Epic",
                    Amount = 3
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
                        Type = { "Launching Rocket", "Saturn", "Glowing Smile" },
                        Amount = { 8, 3, 2 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gummy Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = { "White Flag", "Alert Icon", "Atom Symbol" },
                        Amount = { 6, 4, 5 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gummy Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "TNT",
                        Amount = 4
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gummy Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Precise Eye", "Fuzz Bomb", "Purple Fleuron" },
                        Amount = { 2, 3, 1 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gummy Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Yellow Sticky Hand",
                        Amount = 3
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gummy Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Dark Flame", "Black Diamond" },
                        Amount = { 1, 2 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gummy Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Small Shield",
                        Amount = 1
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "Gummy Bear",
                    Pack = {
                        Category = "Sticker",
                        Type = "Gummyballer",
                        Amount = 1
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000000000
                }, {
                    Category = "Sticker",
                    Type = "Glowering Gummy Bear",
                    Amount = 1
                }, {
                    Category = "Beequip",
                    Type = "Candy Ring",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 100,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 2500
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
                    Type = "CausticWax",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SuperSmoothie",
                    Amount = 5,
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
    local v301 = {};
    local v302 = {};
    local v303 = {
        Text = "This beacon requires a lot of goo to activate...",
        DelayPresses = 1
    };
    local u304 = nil;
    local u305 = nil;
    local u306 = "Gummy Beacon";
    local u307 = 0;
    local u308 = nil;

    function v303.Cutscene() -- Line: 10
        -- upvalues: u306 (copy), u305 (ref), u304 (ref), u307 (copy), u308 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u305 then
            u305 = "CameraTarget";
        end;

        local v309 = game.Workspace.Toys[u306]:FindFirstChild(u305);
        local Position = v309.Position;

        if not u304 then
            u304 = "CameraPos";
        end;

        local WorldPosition = v309:FindFirstChild(u304).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u307 or 1, u308 or 9999999999999);
    end;

    v302[1], v302[2], v302[3], v302[4], v302[5], v302[6], v302[7], v302[8], v302[9], v302[10], v302[11], v302[12], v302[13], v302[14] = "Gummy Bee and I have been watching your progress.", "You\'ve crafted our gear, and begun your march down the sweet and sticky path of a Gummy Soldier.", "GOO-d decision, beekeeper. Now PROVE yourself to me!", "The asinine Bee Bear insists on enacting Beesmas in July.", "But there is no room for SNOW in this season - now is the time for GOO!", "Let\'s bring a swift and sticky end to Beesmas, and usher in the New Year - the GOO YEAR!", "GUNK UP their gaudy decorations with the might of your [Gumdrops]!", "Light up the sky with OOEY GOOEY GUMMY EXPLOSIONS!", "And pave the way for a full on Goo Year\'s Invasion.", v303, "As well as a large variety of Stickers essential to its operation.", "But when the beacon is charged, Gummy Bee and I will be able to begin phase 2!", {
    Text = "YOU are the front line of the Gummy Empire!",
    EndCutscene = true
}, "Through you, a saccharinely sweet ending to Beesmas is imminent! HAH!";
    v301.Say = v302;
    v300.Start = v301;
    local v310 = {};
    local v311 = {};
    local v312 = {
        Text = "Gummy Bee, initiate confiGOOration sequence.",
        DelayPresses = 1
    };
    local u313 = nil;
    local u314 = nil;
    local u315 = "Gummy Beacon";
    local u316 = 0;
    local u317 = nil;

    function v312.Cutscene() -- Line: 10
        -- upvalues: u315 (copy), u314 (ref), u313 (ref), u316 (copy), u317 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u314 then
            u314 = "CameraTarget";
        end;

        local v318 = game.Workspace.Toys[u315]:FindFirstChild(u314);
        local Position = v318.Position;

        if not u313 then
            u313 = "CameraPos";
        end;

        local WorldPosition = v318:FindFirstChild(u313).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u316 or 1, u317 or 9999999999999);
    end;

    function v312.Action() -- Line: 5956
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("GummyBearXmas24");
    end;

    v311[1], v311[2], v311[3], v311[4], v311[5], v311[6], v311[7], v311[8], v311[9] = "GOO-d work, soldier! The beacon is nearly charged!", v312, "Aligning sugar signals... proceeding with pectin protocol...", {
    Text = "HAHAH! The Gummy Beacon is online!",

    Action = function() -- Line: 5963, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("GummyBearXmas24");
    end
}, "With this, you can teleport Gummy Bee and myself to the mountain for a Gummy Siege every 8 hours.", "Using my Gummy Cannon, I\'ll bombard the flowers with GLORIOUS [GUMDROPS] AND GOO...", "While my Gummy Bees aid you in a swift and brutally goo-ful blitz!", {
    Text = "Bee Bear was a FOOL to attempt Beesmas this late!",
    EndCutscene = true
}, "It ends now! Let\'s usher in the GOO YEAR with a BANG!";
    v310.Say = v311;
    v300.Finish = v310;
    p296:AddOverrideEvent(v300);
end;

function v1.InitHoneyBee(p319) -- Line: 5986
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p319:AddOverrideEvent({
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
                Flags = { "Honey BeeXmas2024" }
            } },
        Start = {
            Say = { "Bzzz zzz zzuh..." }
        },
        Options = {
            {
                Text = "Give Present to Honey Bee.",
                ActionTag = "GivePresentHoney BeeXmas2024",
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
                        Flags = { "Honey BeeXmas2024" }
                    } },

                Action = function(p320) -- Line: 6033, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p320);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.TakeItem(p320, {
                        Category = "Honey",
                        Alert = true,
                        Logged = true,
                        Amount = math.min(4500, Stats.Honey)
                    });
                    PlayerTools.GivePresent(p320, "Honey BeeXmas2024");
                    PlayerTools.Alert(p320, "🎁 Honey Bee has given you some gifts! 🎁", "Festive");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                    for _, v in ipairs({ {
                            Category = "Eggs",
                            Type = "GingerbreadBear",
                            Amount = 1
                        }, {
                            Category = "Eggs",
                            Type = "Honeysuckle",
                            Amount = 33
                        }, {
                            Category = "Eggs",
                            Type = "TropicalDrink",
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

                        if ItemPackages.CanGive(v, Stats, p320) then
                            ItemPackages.Give(v, Stats, p320);
                        end;
                    end;
                end,

                Response = {
                    Say = { "Bzzz buz ZZ! ZZZZZ BZZ BZZZZ!!!", "...(krumple krumple)...", "(You open up the [Present] for Honey Bee)", "(The box contains a slip of paper)", "(On the paper is written: \"I Owe You 4,500 Honey\"", "BUZZZZZZZUH BZZZZZZZ! Bzz zz zz!", "(Honey Bee\'s eye open wide with joy)", "(You can tell it\'s very grateful)", "Bzzzz zzz buzz bz BUZ zz.", "(Honey Bee pulls out a platic bag full of honey)", "(Inside floats a crude plastic figurine of Honey Bee)", "Zzzz!", "(You can sense that with this on the Beesmas Tree, you\'ll receive these boosts:)", "(+25% Convert Rate)", "(+10% Epic Bee Pollen)", "(+10% Honey From Tokens)", "(And +1% Honey Per Goo)", "Bzz zuh Buzz buzz BuzzZuhz (Honey Bee eyes your honey meter madly)", "(You can sense it wants to cash in the IOU immediately)" }
                }
            },
            {
                Text = "Talk to Honey Bee."
            }
        }
    });
    local v322 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Completed Quests",
                Quests = { "BlackBearXmas24" }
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
            Name = "HoneyBeeXmas24",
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
                    Amount = 9999
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honeystorm",
                    Amount = 999,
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
                    Type = "Obtain To Give",
                    NPC = "Honey Bee",
                    Pack = {
                        Category = "Sticker",
                        Type = "Silly Tongue",
                        Amount = 9
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Honey Bee",
                    Pack = {
                        Category = "Sticker",
                        Type = "Honey Dipper",
                        Amount = 9
                    }
                }, {
                    Type = "Obtain To Give",
                    NPC = "Honey Bee",
                    Pack = {
                        Category = "Sticker",
                        Type = "Honey Bee Bear",
                        Amount = 9
                    }
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 999999999
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 99,
                    IgnoreCap = true
                }, {
                    Category = "Beequip",
                    Type = "Pink Shades",
                    Amount = 1,
                    OpenMenu = true,
                    Quality = { 0.6, 1 }
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 999999,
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
                    Category = "Eggs",
                    Type = "MarshmallowBee",
                    Amount = 9,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 9
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },

            OnComplete = function(p321) -- Line: 6272, Name: OnComplete
                require(game.ServerStorage.Honeystorm).Trigger("Honey Bee");
            end,

            Expiration = Value
        }
    };
    local v323 = {};
    local v324 = {};
    local v325 = {
        Text = "Buzz bzzz? Bzz bzz? BZ BZZ?",
        DelayPresses = 1
    };
    local u326 = nil;
    local u327 = nil;
    local u328 = "Honey Bee Wreath";
    local u329 = 0.5;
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

    v324[1], v324[2], v324[3], v324[4], v324[5], v324[6], v324[7] = "Bzzzz... BUZZ BZZZZ! Buzzz zz ZZ?", "(Honey Bee sounds concerned)", v325, "(It\'s staring longingly towards the Honey Wreath)", "(Its buzz sounds woefully disappointed)", {
    Text = "Buzz bzz zuh... zz...",
    EndCutscene = true
}, "ZUHZZ BUZZUH!";
    v323.Say = v324;
    v322.Start = v323;
    local v332 = {};
    local v333 = {};
    local v334 = {
        Text = "(Honey Bee smiles towards the Honey Wreath)",
        DelayPresses = 1
    };
    local u335 = nil;
    local u336 = nil;
    local u337 = "Honey Bee Wreath";
    local u338 = nil;
    local u339 = nil;

    function v334.Cutscene() -- Line: 10
        -- upvalues: u337 (copy), u336 (ref), u335 (ref), u338 (copy), u339 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u336 then
            u336 = "CameraTarget";
        end;

        local v340 = game.Workspace.Toys[u337]:FindFirstChild(u336);
        local Position = v340.Position;

        if not u335 then
            u335 = "CameraPos";
        end;

        local WorldPosition = v340:FindFirstChild(u335).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u338 or 1, u339 or 9999999999999);
    end;

    function v334.Action() -- Line: 6309
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("HoneyBeeXmas24");
    end;

    v333[1], v333[2], v333[3], v333[4], v333[5], v333[6], v333[7], v333[8], v333[9], v333[10], v333[11] = "Bzz zzuh zuh!", v334, "(Its smile grows more and more grotesquely wide)", {
    Text = "BUZZZUH!!",

    Action = function() -- Line: 6316, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("HoneyBeeXmas24");
    end
}, "(Pure satisfaction can be felt in the bee\'s gaze)", "Bzzz zzz buzz zuh. Zuh zuzh zhhzhh zzz zuh zuh.", {
    Text = "Buzz buzz zuh. Zzzz ZZZZ bzz.",
    EndCutscene = true
}, "(You aren\'t sure what the bee is trying to say)", "(But somehow you can sense that the Honey Wreath will now grant x2 honey)", "(And that it\'ll summon a Lvl 20 Honey Bee with each use... maybe)", "Buzz buzz!";
    v332.Say = v333;
    v322.Finish = v332;
    p319:AddOverrideEvent(v322);
end;

function v1.InitBubbleBeeMan(p341) -- Line: 6345
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local u342 = { {
            Type = "Give Presents",
            Amount = 15
        } };
    p341:AddOverrideEvent({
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
                Flags = { "Bubble Bee ManXmas2024" }
            } },
        Start = {
            Say = { "uhhhhhhhhhhhhhh" }
        },
        Options = {
            {
                Text = "Give Present to Bubble Bee Man.",
                ActionTag = "GivePresentBubble Bee ManXmas2024",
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
                        Flags = { "Bubble Bee ManXmas2024" }
                    } },

                Action = function(p343) -- Line: 6391, Name: Action
                    -- upvalues: u342 (copy)
                    local PlayerTools = require(game.ServerStorage.PlayerTools);

                    if not PlayerTools.CheckStatReqs(p343, u342) then
                        return;
                    end;

                    local Stats = PlayerTools.GetStats(p343);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p343, "Bubble Bee ManXmas2024");
                    PlayerTools.Alert(p343, "🎁 Bubble Bee Man has given you some gifts! 🎁", "Festive");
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

                        if ItemPackages.CanGive(v, Stats, p343) then
                            ItemPackages.Give(v, Stats, p343);
                        end;
                    end;
                end,

                Response = {
                    Say = function() -- Line: 6444, Name: Say
                        -- upvalues: u342 (copy)
                        return require(game.ReplicatedStorage.ClientStatTools).CheckReqs(u342) and {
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
                        } or { "Look. Look.", "look. That [Present], jjust, you hang right on to that", "it isn\'t MEANT for me. Beesmas is about the bees", "So give it to the bees. wait", "err,.", "2 of them are bees but they don\'t have to be bees", "Just give them to the NPCs. The other NPCs, not me.", "Cause I don\'t need anything I have everything I\'d ever want, ever", "..", "If, like, you end up giving a [Present] to EVERY other NPC, well", "Then yeah ok I\'ll take it. To humor you but I don\'t NEED it", "but that means you have to give out 15 other [Presents] first", "do you even know how to get that many [Presents]? Ddint think so", "One of them you gotta get when Onett gives them out and like", "he doesn\'t even know when that\'ll be.", "One of them you gotta get from rank 25 of the robot cake. Can you get that? Doubt it", ".. I mean, you probably can and I believe in you. Because", "because you believe in me, and the spirit of Beesmas, etc", "You can do it champ" };
                    end
                }
            },
            {
                Text = "Talk to Bubble Bee Man."
            }
        }
    });
    local v344 = Value;
    local v345 = {
        StartReqs = {
            {
                Type = "Completed Quests",
                Quests = { "BeeBear24_20" }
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
                Deadline = v344
            }
        },
        Quest = {
            DisplayName = "B.B.M\'s Naughty List",
            Name = "BBMXmas24",
            Theme = "Xmas",
            Requirements = {
                {
                    Type = "Completed Quests",
                    Quests = { "BeeBear24_20" }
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
                    Deadline = v344
                }
            },
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Zone = "Coconut Field",
                    Amount = 13333333337
                },
                {
                    Type = "Collect Goo",
                    Color = "Red",
                    Amount = 53432100000
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Bee",
                    Amount = 777911911911,
                    Desc = "Collect 711,911,911,911 Pollen with Bees."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Bubble Wand",
                    Amount = 10000430009,
                    Desc = "Collect 10,000,430,009 Pollen with the Bubble Wand."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Bumble Bee",
                    Amount = 3222100000,
                    Desc = "Collect 3,222,100,000 Pollen with Bumble Bees."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Bubble Bee",
                    Amount = 4000430009,
                    Desc = "Collect 4,000,430,009 Pollen with Bubble Bees."
                },
                {
                    Type = "Collect Pollen",
                    Tag = "Fetch",
                    Amount = 280808911,
                    Desc = "Collect 280,808,911 Pollen with Fetch."
                },
                {
                    Type = "Pop Bubbles",
                    Amount = 55504
                },
                {
                    Type = "Collect Items",
                    Item = "Brick",
                    Amount = 19999
                },
                {
                    Type = "Get Score",
                    Challenge = "RetroSwarm",
                    Amount = 2121212,
                    Description = "Have a Highscore of 2,121,212 or more in the Retro Swarm Challenge."
                },
                {
                    Type = "Have Total",
                    Temporapry = true,
                    Tag = "Coconut Combo BuffStacks",
                    Amount = 3211,
                    Description = "Collect 3,211 Stacks of Coconut Combo."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Puffshroom Blessing BuffStacks",
                    Amount = 1123,
                    Description = "Collect 1,123 Stacks of Puffshroom Blessing."
                },
                {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "SnowballsCaught",
                    Amount = 114,
                    Description = "Get hit by Snowbear\'s Snowballs 114 times."
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 20
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Basic Blue Hive Skin", "Basic Red Hive Skin", "Basic Pink Hive Skin", "Basic Green Hive Skin", "Basic Black Hive Skin", "Basic White Hive Skin" },
                        Amount = { 5, 5, 4, 4, 3, 3 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Royal Symbol", "Cool Backpack", "Triple Exclamation" },
                        Amount = { 1, 2, 4 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Black Truffle Mushroom", "Shiitake Mushroom", "Morel Mushroom" },
                        Amount = { 5, 4, 4 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Eviction", "Ionic Column Top", "Ionic Column Base" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Amount = 6,
                        Type = { "Pine Tree Forest Stamp", "Rose Field Stamp", "Pumpkin Patch Stamp", "Cactus Field Stamp", "Mountain Top Field Stamp", "Hub Field Stamp", "Coconut Field Stamp", "Pepper Patch Stamp", "Dandelion Field Stamp", "Mushroom Field Stamp", "Blue Flower Field Stamp", "Sunflower Field Stamp", "Clover Field Stamp", "Pineapple Patch Stamp", "Bamboo Field Stamp", "Strawberry Field Stamp" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Coiled Snake", "Standing Bean Bug", "Young Elf", "Prehistoric Boar", "Prehistoric Hand" },
                        Amount = { 5, 2, 5, 2, 2 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Tornado", "Pearl Girl", "Diamond Diamond Bee" },
                        Amount = { 1, 2, 2 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Flying Bee Bear", "Flying Festive Bee" },
                        Amount = { 3, 1 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Squashed Head Bear", "Stretched Head Bear", "Uplooking Bear" },
                        Amount = { 1, 1, 3 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Amount = 1,
                        Type = { "Abstract Color Painting", "Banana Painting", "Prism Painting" }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Purple Fleuron", "Purple 4-Point Flower", "Mythic M", "Royal Bear" },
                        Amount = { 3, 3, 3, 1 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Type = "Red X",
                        Amount = 12
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Type = { "Standing Beekeeper", "AFK" },
                        Amount = { 4, 2 }
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Type = "Round Basic Bee",
                        Amount = 1
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Type = "Red Wailing Cry",
                        Amount = 1
                    }
                },
                {
                    Type = "Obtain To Give",
                    NPC = "BBM",
                    Pack = {
                        Category = "Sticker",
                        Type = "Stick Cub Skin",
                        Amount = 1
                    }
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1234567890000
                }, {
                    Category = "Eggs",
                    Type = "BubbleBeeJelly",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 112,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "NectarTester",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "SoftWax",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "DebugWax",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Cog",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Brick",
                    Amount = 1
                }, {
                    Category = "Sticker",
                    Type = "x2 Convert Speed Voucher",
                    Amount = 5
                }, {
                    Category = "Sticker",
                    Type = "Yellow Hi",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2025Tracker",
                    Amount = 1
                } },
            Expiration = v344
        },
        Unready = {
            Say = { "?????", "Beesmas is a feeling its a faith its a wonder", "Its not a day of the year, dude.", "Beesmas is, it\'s the joy that the bees bring and sometimes", "Sometimes the bees bring it early. Sometimes late, whatever.", "And its your job as a person playing Bee Swarm Simulator to decorate for beesmas", "Whenver duty calls. And it calls you to help the other NPCs do it now", "An. And I\'m not gonna waste your time. With my quest", "Unlesa until you\'ve spread the cheer from far to near.", " cause my quest is a burden that Beesmas can\'t afford right now" }
        }
    };
    local v346 = {};
    local v347 = {};
    local v348 = {
        Text = "So I\'m making this list. i AM checkin it twice",
        DelayPresses = 1
    };
    local u349 = nil;
    local u350 = nil;
    local u351 = "Naughty List";
    local u352 = 1;
    local u353 = nil;

    function v348.Cutscene() -- Line: 10
        -- upvalues: u351 (copy), u350 (ref), u349 (ref), u352 (copy), u353 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u350 then
            u350 = "CameraTarget";
        end;

        local v354 = game.Workspace.Toys[u351]:FindFirstChild(u350);
        local Position = v354.Position;

        if not u349 then
            u349 = "CameraPos";
        end;

        local WorldPosition = v354:FindFirstChild(u349).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u352 or 1, u353 or 9999999999999);
    end;

    v347[1], v347[2], v347[3], v347[4], v347[5], v347[6], v347[7], v347[8], v347[9], v347[10], v347[11], v347[12], v347[13], v347[14], v347[15], v347[16] = "i see you when youre sleeping", "i see her when shes sLeeping", "i see him when hes sleeping", "i see them when theyre sleeping", "i see i see i see i see i see i see i see i see it ALL busta", "i c u i c u i c u", "and u and u and u and u and u and u and uR LIL dog too", "I see us all for who we are.........", "And you\'ve all been b-b-b-b-BAD this year. Yup", v348, "Jotting down baddies and lo[gging their vice", "Cause it\'s not just Beesmas- it\'s judgement day, fellas", "Your time is up, omega day, the end of times is here", "You been naughty? You beeen nice? rhetorical qUestion cause i already know", "(ccough)", "But I still got to write it down. And uhhh i need your help for that.";
    v347[17], v347[18], v347[19], v347[20], v347[21], v347[22], v347[23], v347[24], v347[25], v347[26] = "Go spy on everyone will ya? Like, I already can see everything", "But lets be thorough here and get a second opinion", "You complete this quest and by the end of it I\'ll know.", "I\'ll really know whose been naughty or nice", "And I\'ll write the names down and serve up justice", "This is the Naughty List™", ".....", {
    Text = "Did that make sense at all?",
    EndCutscene = true
}, "Doesnt matter, quest is ready, you know the drill", "go get those stickers happy beesmas";
    v346.Say = v347;
    v345.Start = v346;
    v345.Ongoing = {
        Say = { "I sometimes wish I didn\'t see everything" }
    };
    local v355 = {};
    local v356 = {};
    local v357 = {
        Text = "Let\'s just write down literally every name",
        DelayPresses = 1
    };
    local u358 = nil;
    local u359 = nil;
    local u360 = "Naughty List";
    local u361 = nil;
    local u362 = nil;

    function v357.Cutscene() -- Line: 10
        -- upvalues: u360 (copy), u359 (ref), u358 (ref), u361 (copy), u362 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u359 then
            u359 = "CameraTarget";
        end;

        local v363 = game.Workspace.Toys[u360]:FindFirstChild(u359);
        local Position = v363.Position;

        if not u358 then
            u358 = "CameraPos";
        end;

        local WorldPosition = v363:FindFirstChild(u358).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u361 or 1, u362 or 9999999999999);
    end;

    function v357.Action() -- Line: 7093
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BBMXmas24");
    end;

    v356[1], v356[2], v356[3], v356[4], v356[5], v356[6], v356[7], v356[8], v356[9], v356[10], v356[11], v356[12], v356[13], v356[14], v356[15], v356[16] = "Whats the report chief", "Whose been naughty?????", "......", "literally everyone?", "U mean to tell me that every single individual on this forsaken planet has sinned within the past year", ",errmmm.", "i knew it", "Welp.", v357, "Kind of sad but it is what it is.", "...(scribble scribble)...", {
    Text = "iT\'s done i m ean, thats it",

    Action = function() -- Line: 7101, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BBMXmas24");
    end
}, "Now that we\'ve got their names, you can punish people using the Naughty List every 8 hours.", "i won\'t elaborate any further because its just too upsetting", {
    Text = "But there\'s always next year, right? Like, theres always hope for us to be nice",
    EndCutscene = true
}, "Throguh the magic of bees. And belief. Unquestioned faith in Beesmas and me, anything can be done";
    v356[17], v356[18], v356[19], v356[20] = "I mean. I sure hope so cause, this is a lot of nauties this year and its frankly depressing", "my only solice is you. The MASTER of beesmas summer 2024", "Bless you devoted child and may your Beesmas be full and merry", "keep beelievein*";
    v355.Say = v356;
    v345.Finish = v355;
    p341:AddEvent(v345);
end;

return v1;