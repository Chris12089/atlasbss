-- Decompiled with Potassium's decompiler.

local v1 = {};
local BeesmasDecorations2020 = require(game.ReplicatedStorage.BeesmasDecorations2020);
local Value = game.ReplicatedStorage.Xmas2026Deadline.Value;

local function getToyCutscene(u2, u3, u4, u5, u6) -- Line: 34
    return function() -- Line: 35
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

function v1.InitMotherBear(p8) -- Line: 62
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
            Say = { "PLACEHOLDER: Mother Bear, the present, greeting." }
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

                Action = function(p9) -- Line: 101, Name: Action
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
                    Say = { "PLACEHOLDER: Mother Bear, the present, when it is given." }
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
                    Amount = 1000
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
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },

            OnComplete = function(p10) -- Line: 247, Name: OnComplete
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
        Text = "PLACEHOLDER: Mother Bear, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u15 = nil;
    local u16 = nil;
    local u17 = "Gingerbread House";
    local u18 = nil;
    local u19 = nil;

    function v14.Cutscene() -- Line: 35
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

    v13[1], v13[2] = "PLACEHOLDER: Mother Bear, the decoration quest, asking for help.", v14;
    v12.Say = v13;
    v11.Start = v12;
    local v21 = {};
    local v22 = {};
    local v23 = {
        Text = "PLACEHOLDER: Mother Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u24 = nil;
    local u25 = nil;
    local u26 = "Gingerbread House";
    local u27 = nil;
    local u28 = nil;

    function v23.Cutscene() -- Line: 35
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

    function v23.Action() -- Line: 303
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateAnticipation("MotherBearXmas26");
    end;

    v22[1], v22[2], v22[3] = "PLACEHOLDER: Mother Bear, the decoration quest, when it is handed in.", v23, {
    Text = "PLACEHOLDER: Mother Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",

    Action = function() -- Line: 310, Name: Action
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateCompletion("MotherBearXmas26");
    end
};
    v21.Say = v22;
    v11.Finish = v21;
    p8:AddOverrideEvent(v11);
end;

function v1.InitBlackBear(p30) -- Line: 382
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
            Say = { "PLACEHOLDER: Black Bear, the present, greeting." }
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

                Action = function(p31) -- Line: 421, Name: Action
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
                    Say = { "PLACEHOLDER: Black Bear, the present, when it is given." }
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
                    Type = "Collect Pollen",
                    Amount = 1000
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
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v33 = {};
    local v34 = {};
    local v35 = {
        Text = "PLACEHOLDER: Black Bear, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u36 = nil;
    local u37 = nil;
    local u38 = "Honey Wreath";
    local u39 = nil;
    local u40 = nil;

    function v35.Cutscene() -- Line: 35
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

    v34[1], v34[2], v34[3] = "PLACEHOLDER: Black Bear, the decoration quest, asking for help.", v35, {
    Text = "PLACEHOLDER: Black Bear, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v33.Say = v34;
    v32.Start = v33;
    local v42 = {};
    local v43 = {};
    local v44 = {
        Text = "PLACEHOLDER: Black Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u45 = nil;
    local u46 = nil;
    local u47 = "Honey Wreath";
    local u48 = nil;
    local u49 = nil;

    function v44.Cutscene() -- Line: 35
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

    function v44.Action() -- Line: 657
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BlackBearXmas26");
    end;

    v43[1], v43[2], v43[3], v43[4] = "PLACEHOLDER: Black Bear, the decoration quest, when it is handed in.", v44, {
    Text = "PLACEHOLDER: Black Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",

    Action = function() -- Line: 663, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BlackBearXmas26");
    end
}, {
    Text = "PLACEHOLDER: Black Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v42.Say = v43;
    v32.Finish = v42;
    p30:AddOverrideEvent(v32);
end;

function v1.InitBrownBear(p51) -- Line: 739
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
            Say = { "PLACEHOLDER: Brown Bear, the present, greeting." }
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

                Action = function(p52) -- Line: 780, Name: Action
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
                    Say = { "PLACEHOLDER: Brown Bear, the present, when it is given." }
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
                    Amount = 1000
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
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v54 = {};
    local v55 = {};
    local v56 = {
        Text = "PLACEHOLDER: Brown Bear, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u57 = nil;
    local u58 = nil;
    local u59 = "Stockings";
    local u60 = nil;
    local u61 = nil;

    function v56.Cutscene() -- Line: 35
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

    v55[1], v55[2], v55[3] = "PLACEHOLDER: Brown Bear, the decoration quest, asking for help.", v56, {
    Text = "PLACEHOLDER: Brown Bear, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v54.Say = v55;
    v53.Start = v54;
    local v63 = {};
    local v64 = {};
    local v65 = {
        Text = "PLACEHOLDER: Brown Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u66 = nil;
    local u67 = nil;
    local u68 = "Stockings";
    local u69 = nil;
    local u70 = nil;

    function v65.Cutscene() -- Line: 35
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

    function v65.Action() -- Line: 1030
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BrownBearXmas26");
    end;

    v64[1], v64[2], v64[3], v64[4] = "PLACEHOLDER: Brown Bear, the decoration quest, when it is handed in.", v65, {
    Text = "PLACEHOLDER: Brown Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",

    Action = function() -- Line: 1036, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BrownBearXmas26");
    end
}, {
    Text = "PLACEHOLDER: Brown Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v63.Say = v64;
    v53.Finish = v63;
    p51:AddOverrideEvent(v53);
end;

function v1.InitPandaBear(p72) -- Line: 1079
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
            Say = { "PLACEHOLDER: Panda Bear, the present, greeting." }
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

                Action = function(p73) -- Line: 1121, Name: Action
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
                    Say = { "PLACEHOLDER: Panda Bear, the present, when it is given." }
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
                    Type = "Collect Pollen",
                    Amount = 1000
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
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v75 = {};
    local v76 = {};
    local v77 = {
        Text = "PLACEHOLDER: Panda Bear, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u78 = nil;
    local u79 = nil;
    local u80 = "Snowbear";
    local u81 = nil;
    local u82 = nil;

    function v77.Cutscene() -- Line: 35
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

    v76[1], v76[2], v76[3] = "PLACEHOLDER: Panda Bear, the decoration quest, asking for help.", v77, {
    Text = "PLACEHOLDER: Panda Bear, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v75.Say = v76;
    v74.Start = v75;
    local v84 = {};
    local v85 = {};
    local v86 = {
        Text = "PLACEHOLDER: Panda Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u87 = nil;
    local u88 = nil;
    local u89 = "Snowbear";
    local u90 = nil;
    local u91 = nil;

    function v86.Cutscene() -- Line: 35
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

    function v86.Action() -- Line: 1341
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("PandaBearXmas26");
    end;

    v85[1], v85[2], v85[3], v85[4] = "PLACEHOLDER: Panda Bear, the decoration quest, when it is handed in.", v86, {
    Text = "PLACEHOLDER: Panda Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",

    Action = function() -- Line: 1347, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("PandaBearXmas26");
    end
}, {
    Text = "PLACEHOLDER: Panda Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v84.Say = v85;
    v74.Finish = v84;
    p72:AddOverrideEvent(v74);
end;

function v1.InitScienceBear(p93) -- Line: 1396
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
            Say = { "PLACEHOLDER: Science Bear, the present, greeting." }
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

                Action = function(p94) -- Line: 1442, Name: Action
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
                    Say = { "PLACEHOLDER: Science Bear, the present, when it is given." }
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
                    Amount = 1000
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
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },

            OnComplete = function(p95) -- Line: 1639, Name: OnComplete
                require(game.ServerStorage.PlayerAbilitiesManager).Add(p95, "Beesmas Lights");
            end,

            Expiration = Value
        }
    };
    local v97 = {};
    local v98 = {};
    local v99 = {
        Text = "PLACEHOLDER: Science Bear, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u100 = nil;
    local u101 = nil;
    local u102 = "Beesmas Lights Switch";
    local u103 = nil;
    local u104 = nil;

    function v99.Cutscene() -- Line: 35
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

    v98[1], v98[2], v98[3] = "PLACEHOLDER: Science Bear, the decoration quest, asking for help.", v99, {
    Text = "PLACEHOLDER: Science Bear, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v97.Say = v98;
    v96.Start = v97;
    local v106 = {};
    local v107 = {};
    local v108 = {
        Text = "PLACEHOLDER: Science Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u109 = nil;
    local u110 = nil;
    local u111 = "Beesmas Lights Switch";
    local u112 = nil;
    local u113 = nil;

    function v108.Cutscene() -- Line: 35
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

    function v108.Action() -- Line: 1698
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("ScienceBearXmas26");
    end;

    v107[1], v107[2], v107[3], v107[4] = "PLACEHOLDER: Science Bear, the decoration quest, when it is handed in.", v108, {
    Text = "PLACEHOLDER: Science Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",

    Action = function() -- Line: 1704, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("ScienceBearXmas26");
    end
}, {
    Text = "PLACEHOLDER: Science Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v106.Say = v107;
    v96.Finish = v106;
    p93:AddOverrideEvent(v96);
end;

function v1.InitPolarBear(p115) -- Line: 1749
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
            Say = { "PLACEHOLDER: Polar Bear, the present, greeting." }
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

                Action = function(p116) -- Line: 1794, Name: Action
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
                    Say = { "PLACEHOLDER: Polar Bear, the present, when it is given." }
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
                    Amount = 1000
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
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v118 = {};
    local v119 = {};
    local v120 = {
        Text = "PLACEHOLDER: Polar Bear, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u121 = nil;
    local u122 = nil;
    local u123 = "Beesmas Feast";
    local u124 = nil;
    local u125 = nil;

    function v120.Cutscene() -- Line: 35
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

    v119[1], v119[2], v119[3] = "PLACEHOLDER: Polar Bear, the decoration quest, asking for help.", v120, {
    Text = "PLACEHOLDER: Polar Bear, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v118.Say = v119;
    v117.Start = v118;
    local v127 = {};
    local v128 = {};
    local v129 = {
        Text = "PLACEHOLDER: Polar Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u130 = nil;
    local u131 = nil;
    local u132 = "Beesmas Feast";
    local u133 = nil;
    local u134 = nil;

    function v129.Cutscene() -- Line: 35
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

    function v129.Action() -- Line: 2064
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("PolarBearXmas26");
    end;

    v128[1], v128[2], v128[3], v128[4] = "PLACEHOLDER: Polar Bear, the decoration quest, when it is handed in.", v129, {
    Text = "PLACEHOLDER: Polar Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",

    Action = function() -- Line: 2070, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("PolarBearXmas26");
    end
}, {
    Text = "PLACEHOLDER: Polar Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v127.Say = v128;
    v117.Finish = v127;
    p115:AddOverrideEvent(v117);
end;

function v1.InitBuckoBee(p136) -- Line: 2126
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
            Say = { "PLACEHOLDER: Bucko Bee, the present, greeting." }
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

                Action = function(p137) -- Line: 2168, Name: Action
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
                    Say = { "PLACEHOLDER: Bucko Bee, the present, when it is given." }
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
                    Amount = 1000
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
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v139 = {};
    local v140 = {};
    local v141 = {
        Text = "PLACEHOLDER: Bucko Bee, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u142 = nil;
    local u143 = nil;
    local u144 = "Snow Machine";
    local u145 = nil;
    local u146 = nil;

    function v141.Cutscene() -- Line: 35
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

    v140[1], v140[2], v140[3] = "PLACEHOLDER: Bucko Bee, the decoration quest, asking for help.", v141, {
    Text = "PLACEHOLDER: Bucko Bee, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v139.Say = v140;
    v138.Start = v139;
    local v148 = {};
    local v149 = {};
    local v150 = {
        Text = "PLACEHOLDER: Bucko Bee, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u151 = nil;
    local u152 = nil;
    local u153 = "Snow Machine";
    local u154 = nil;
    local u155 = nil;

    function v150.Cutscene() -- Line: 35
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

    function v150.Action() -- Line: 2540
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BuckoXmas26");
    end;

    v149[1], v149[2], v149[3], v149[4] = "PLACEHOLDER: Bucko Bee, the decoration quest, when it is handed in.", v150, {
    Text = "PLACEHOLDER: Bucko Bee, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",

    Action = function() -- Line: 2546, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BuckoXmas26");
    end
}, {
    Text = "PLACEHOLDER: Bucko Bee, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v148.Say = v149;
    v138.Finish = v148;
    p136:AddOverrideEvent(v138);
end;

function v1.InitOnett(p157) -- Line: 2639
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p157:AddOverrideEvent({
        ForceSkipMain = true,
        Type = "Dialogue",
        StartReqs = {
            {
                Negate = true,
                Type = "Have Flags",
                Flags = { "Xmas2026Boost" }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "Xmas2026Boost" }
            } },
        Start = {
            ActionTag = "ReceiveXmas2026Boost",

            Say = function() -- Line: 2645, Name: getOnettHoneydayDialogue
                return { "PLACEHOLDER: Onett, his Honeyday greeting (it speaks of his costume)." };
            end,

            Requirements = {
                {
                    Type = "Before Deadline",
                    Deadline = Value
                },
                {
                    Type = "Have Flags",
                    Negate = true,
                    Flags = { "Xmas2026Boost" }
                }
            },

            Action = function(p158) -- Line: 2759, Name: Action
                local PlayerTools = require(game.ServerStorage.PlayerTools);
                local Stats = PlayerTools.GetStats(p158);

                if not Stats then
                    return;
                end;

                local StatTools = require(game.ReplicatedStorage.StatTools);

                if StatTools.HasFlag(Stats, "Xmas2026Boost") then
                    return;
                end;

                StatTools.SetFlag(Stats, "Xmas2026Boost");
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
            Say = { "PLACEHOLDER: Onett, the present, greeting." }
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

                Action = function(p159) -- Line: 2875, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p159);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p159, "OnettXmas2026");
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
                    Say = { "PLACEHOLDER: Onett, the present, when it is given." }
                }
            },
            {
                Text = "Talk to Onett."
            }
        }
    });
    local v160 = {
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
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 1000
                } },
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
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v161 = {};
    local v162 = {};
    local v163 = {
        Text = "PLACEHOLDER: Onett, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u164 = nil;
    local u165 = nil;
    local u166 = "Onett\'s Lid Art";
    local u167 = nil;
    local u168 = nil;

    function v163.Cutscene() -- Line: 35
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

    v162[1], v162[2], v162[3] = "PLACEHOLDER: Onett, the decoration quest, asking for help.", v163, {
    Text = "PLACEHOLDER: Onett, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v161.Say = v162;
    v160.Start = v161;
    local v170 = {};
    local v171 = {};
    local v172 = {
        Text = "PLACEHOLDER: Onett, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u173 = "CameraPosBaby";
    local u174 = "CameraTargetBaby";
    local u175 = "Onett\'s Lid Art";
    local u176 = nil;
    local u177 = nil;

    function v172.Cutscene() -- Line: 35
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

    function v172.Action() -- Line: 3186
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("OnettXmas26");
    end;

    v171[1], v171[2], v171[3], v171[4] = "PLACEHOLDER: Onett, the decoration quest, when it is handed in.", v172, {
    Text = "PLACEHOLDER: Onett, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",

    Action = function() -- Line: 3192, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("OnettXmas26");
    end
}, {
    Text = "PLACEHOLDER: Onett, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v170.Say = v171;
    v160.Finish = v170;
    p157:AddOverrideEvent(v160);
end;

function v1.InitRileyBee(p179) -- Line: 3250
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p179:AddOverrideEvent({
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
            Say = { "PLACEHOLDER: Riley Bee, the present, greeting." }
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

                Action = function(p180) -- Line: 3294, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p180);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p180, "Gifted Riley BeeXmas2026");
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
                    Say = { "PLACEHOLDER: Riley Bee, the present, when it is given." }
                }
            },
            {
                Text = "Talk to Gifted Riley Bee."
            }
        }
    });
    local v181 = {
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
                    Amount = 1000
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
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v182 = {};
    local v183 = {};
    local v184 = {
        Text = "PLACEHOLDER: Riley Bee, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u185 = nil;
    local u186 = nil;
    local u187 = "Honeyday Candles";
    local u188 = nil;
    local u189 = nil;

    function v184.Cutscene() -- Line: 35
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

    v183[1], v183[2], v183[3] = "PLACEHOLDER: Riley Bee, the decoration quest, asking for help.", v184, {
    Text = "PLACEHOLDER: Riley Bee, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v182.Say = v183;
    v181.Start = v182;
    local v191 = {};
    local v192 = {};
    local v193 = {
        Text = "PLACEHOLDER: Riley Bee, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u194 = nil;
    local u195 = nil;
    local u196 = "Honeyday Candles";
    local u197 = nil;
    local u198 = nil;

    function v193.Cutscene() -- Line: 35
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

    function v193.Action() -- Line: 3701
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("RileyXmas26");
    end;

    v192[1], v192[2], v192[3], v192[4] = "PLACEHOLDER: Riley Bee, the decoration quest, when it is handed in.", v193, {
    Text = "PLACEHOLDER: Riley Bee, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",

    Action = function() -- Line: 3707, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("RileyXmas26");
    end
}, {
    Text = "PLACEHOLDER: Riley Bee, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v191.Say = v192;
    v181.Finish = v191;
    p179:AddOverrideEvent(v181);
end;

function v1.InitDapperBear(p200) -- Line: 3810
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    p200:AddOverrideEvent({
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
            Say = { "PLACEHOLDER: Dapper Bear, the present, greeting." }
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

                Action = function(p201) -- Line: 3850, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    local Stats = PlayerTools.GetStats(p201);

                    if not Stats then
                        return;
                    end;

                    PlayerTools.GivePresent(p201, "Dapper BearXmas2026");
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
                    Say = { "PLACEHOLDER: Dapper Bear, the present, when it is given." }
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
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 1000
                } },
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
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v205 = {};
    local v206 = {};
    local v207 = {
        Text = "PLACEHOLDER: Dapper Bear, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u208 = "CamDialoguePos";
    local u209 = nil;
    local u210 = "Samovar";
    local u211 = nil;
    local u212 = nil;

    function v207.Cutscene() -- Line: 35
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

    v206[1], v206[2], v206[3] = "PLACEHOLDER: Dapper Bear, the decoration quest, asking for help.", v207, {
    Text = "PLACEHOLDER: Dapper Bear, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v205.Say = v206;
    v204.Start = v205;
    local v214 = {};
    local v215 = {};
    local v216 = {
        Text = "PLACEHOLDER: Dapper Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u217 = "CamDialoguePos";
    local u218 = nil;
    local u219 = "Samovar";
    local u220 = nil;
    local u221 = nil;

    function v216.Cutscene() -- Line: 35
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

    function v216.Action() -- Line: 4231
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("DapperBearXmas26", "CamDialoguePos");
    end;

    v215[1], v215[2], v215[3], v215[4] = "PLACEHOLDER: Dapper Bear, the decoration quest, when it is handed in.", v216, {
    Text = "PLACEHOLDER: Dapper Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",

    Action = function() -- Line: 4237, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("DapperBearXmas26", "CamDialoguePos");
    end
}, {
    Text = "PLACEHOLDER: Dapper Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v214.Say = v215;
    v204.Finish = v214;
    p200:AddOverrideEvent(v204);
end;

function v1.InitStickBug(p223) -- Line: 4359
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
            Say = { "PLACEHOLDER: Stick Bug, the present, greeting." }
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

                Action = function(p224) -- Line: 4401, Name: Action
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
                    Say = { "PLACEHOLDER: Stick Bug, the present, when it is given." }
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
                    Amount = 1000
                } },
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
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },

            OnComplete = function(u226) -- Line: 4712, Name: OnComplete
                task.spawn(function() -- Line: 4713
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
        Text = "PLACEHOLDER: Stick Bug, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u231 = nil;
    local u232 = nil;
    local u233 = "Festive Nymphs";
    local u234 = nil;
    local u235 = nil;

    function v230.Cutscene() -- Line: 35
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

    v229[1], v229[2], v229[3] = "PLACEHOLDER: Stick Bug, the decoration quest, asking for help.", v230, {
    Text = "PLACEHOLDER: Stick Bug, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v228.Say = v229;
    v227.Start = v228;
    local v237 = {};
    local v238 = {};
    local v239 = {
        Text = "PLACEHOLDER: Stick Bug, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u240 = nil;
    local u241 = nil;
    local u242 = "Festive Nymphs";
    local u243 = nil;
    local u244 = nil;

    function v239.Cutscene() -- Line: 35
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

    function v239.Action() -- Line: 4805
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("StickBugXmas26");
    end;

    v238[1], v238[2], v238[3] = "PLACEHOLDER: Stick Bug, the decoration quest, when it is handed in.", v239, {
    Text = "PLACEHOLDER: Stick Bug, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v237.Say = v238;
    v227.Finish = v237;
    p223:AddOverrideEvent(v227);
end;

function v1.InitRoboBearOptions(p246, p247) -- Line: 4903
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

                Action = function(p248) -- Line: 4949, Name: Action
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

                        if ItemPackages.CanGive(v, Stats, p248) then
                            ItemPackages.Give(v, Stats, p248);
                        end;
                    end;
                end,

                Response = {
                    Say = { "PLACEHOLDER: Robo Bear, the present, when it is given." }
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

                Action = function(p249) -- Line: 5070, Name: Action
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

function v1.InitRoboBearQuest(p251, p252) -- Line: 5134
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
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 1000
                } },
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
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v254 = {};
    local v255 = {};
    local v256 = {
        Text = "PLACEHOLDER: Robo Bear, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u257 = nil;
    local u258 = nil;
    local u259 = "Robo Party Cake";
    local u260 = nil;
    local u261 = nil;

    function v256.Cutscene() -- Line: 35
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

    v255[1], v255[2], v255[3] = "PLACEHOLDER: Robo Bear, the decoration quest, asking for help.", v256, {
    Text = "PLACEHOLDER: Robo Bear, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v254.Say = v255;
    v253.Start = v254;
    local v263 = {};
    local v264 = {};
    local v265 = {
        Text = "PLACEHOLDER: Robo Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u266 = nil;
    local u267 = nil;
    local u268 = "Robo Party Cake";
    local u269 = nil;
    local u270 = nil;

    function v265.Cutscene() -- Line: 35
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

    function v265.Action() -- Line: 5405
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("RoboBearXmas26");
    end;

    v264[1], v264[2], v264[3], v264[4] = "PLACEHOLDER: Robo Bear, the decoration quest, when it is handed in.", v265, {
    Text = "PLACEHOLDER: Robo Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",

    Action = function() -- Line: 5411, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("RoboBearXmas26");
    end
}, {
    Text = "PLACEHOLDER: Robo Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v263.Say = v264;
    v253.Finish = v263;
    p251:AddOverrideEvent(v253);
end;

function v1.InitSpiritBear(p272) -- Line: 5460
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
            Say = { "PLACEHOLDER: Spirit Bear, the present, greeting." }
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

                Action = function(p273) -- Line: 5504, Name: Action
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
                            Type = "WhiteBalloon",
                            Amount = 1,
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
                    task.spawn(function() -- Line: 5547
                        task.wait(2);
                        local WindShrine = require(game.ServerStorage.WindShrine);
                        WindShrine.PlaySound(1);
                        WindShrine.BlowChimes();
                    end);
                end,

                Response = {
                    Say = { "PLACEHOLDER: Spirit Bear, the present, when it is given." }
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
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 1000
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
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },

            OnComplete = function(p274) -- Line: 5999, Name: OnComplete
                require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
            end,

            Expiration = Value
        }
    };
    local v276 = {};
    local v277 = {};
    local v278 = {
        Text = "PLACEHOLDER: Spirit Bear, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u279 = nil;
    local u280 = nil;
    local u281 = "Galentines Shrine";
    local u282 = nil;
    local u283 = nil;

    function v278.Cutscene() -- Line: 35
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

    v277[1], v277[2], v277[3] = "PLACEHOLDER: Spirit Bear, the decoration quest, asking for help.", v278, {
    Text = "PLACEHOLDER: Spirit Bear, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v276.Say = v277;
    v275.Start = v276;
    local v285 = {};
    local v286 = {};
    local v287 = {
        Text = "PLACEHOLDER: Spirit Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u288 = nil;
    local u289 = nil;
    local u290 = "Galentines Shrine";
    local u291 = nil;
    local u292 = nil;

    function v287.Cutscene() -- Line: 35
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

    function v287.Action() -- Line: 6313
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("SpiritBearXmas26");
    end;

    v286[1], v286[2], v286[3], v286[4] = "PLACEHOLDER: Spirit Bear, the decoration quest, when it is handed in.", v287, {
    Text = "PLACEHOLDER: Spirit Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",

    Action = function() -- Line: 6319, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("SpiritBearXmas26");
    end
}, {
    Text = "PLACEHOLDER: Spirit Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v285.Say = v286;
    v275.Finish = v285;
    p272:AddOverrideEvent(v275);
end;

function v1.InitGummyBear(p294) -- Line: 6537
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local u295 = { {
            Type = "Completed Quests",
            Quests = { "GummyBearXmas26" }
        } };

    local function tpPlayerBack(p296) -- Line: 6550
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

                Action = function(p297) -- Line: 6605, Name: Action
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

                        if ItemPackages.CanGive(v, Stats, p297) then
                            ItemPackages.Give(v, Stats, p297);
                        end;
                    end;
                end,

                Response = {
                    Say = function() -- Line: 6657, Name: Say
                        -- upvalues: u295 (copy)
                        return require(game.ReplicatedStorage.ClientStatTools).CheckReqs(u295) and { "What is that in your two hands, Gummy Soldier?", "A customary delivery... A gesture of GOO-d will.", "Gummy Bee and I permit you to open it for us.", "...(krumple krumple)...", "OH! You\'ve brought live ammunition. A case of hand GOO-nades!", "How EXPLOSIVELY sweet. I will put these to good use gumming up a village or two. KABOOM!", "In exchange, my gooey grunt, I give you this:", "The [Gummy Globe Ornament]! Let it serve as a constant reminder that better days WILL COME.", "And the unbearably bitter and salty states of all worlds will give way to a SWEET future.", "ALL worlds will be GOOnited when Gummy Bee and I are through.", "And with that ornament on your wooden plant, you\'ll receive the following boosts to aid in our GOO CRUCADE.", "+10% Capacity", "+25% Coconut Field Capacity", "+1% Super-Crit Chance", "And +10% GOO!", "Now go GOO UP the pathetic Beesmas festivities once and for all!" } or { "A box wrapped in colorful paper... a gift?", "You believe you\'re worthy of exchanging gifts with US? HAH", "We do not accept trifles from meager meat-based civilians.", "Prove yourself by completing our quest and we may reconsider." };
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
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 1000
                } },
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
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v299 = {};
    local v300 = {};
    local v301 = {
        Text = "PLACEHOLDER: Gummy Bear, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u302 = nil;
    local u303 = nil;
    local u304 = "Gummy Beacon";
    local u305 = 0;
    local u306 = nil;

    function v301.Cutscene() -- Line: 35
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

    v300[1], v300[2], v300[3] = "PLACEHOLDER: Gummy Bear, the decoration quest, asking for help.", v301, {
    Text = "PLACEHOLDER: Gummy Bear, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v299.Say = v300;
    v298.Start = v299;
    local v308 = {};
    local v309 = {};
    local v310 = {
        Text = "PLACEHOLDER: Gummy Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u311 = nil;
    local u312 = nil;
    local u313 = "Gummy Beacon";
    local u314 = 0;
    local u315 = nil;

    function v310.Cutscene() -- Line: 35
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

    function v310.Action() -- Line: 7186
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("GummyBearXmas26");
    end;

    v309[1], v309[2], v309[3], v309[4] = "PLACEHOLDER: Gummy Bear, the decoration quest, when it is handed in.", v310, {
    Text = "PLACEHOLDER: Gummy Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",

    Action = function() -- Line: 7192, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("GummyBearXmas26");
    end
}, {
    Text = "PLACEHOLDER: Gummy Bear, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v308.Say = v309;
    v298.Finish = v308;
    p294:AddOverrideEvent(v298);
end;

function v1.InitHoneyBee(p317) -- Line: 7237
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
            Say = { "PLACEHOLDER: Honey Bee, the present, greeting." }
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

                Action = function(p318) -- Line: 7287, Name: Action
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

                        if ItemPackages.CanGive(v, Stats, p318) then
                            ItemPackages.Give(v, Stats, p318);
                        end;
                    end;
                end,

                Response = {
                    Say = { "PLACEHOLDER: Honey Bee, the present, when it is given." }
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
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 1000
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
                    Type = "Xmas2026Tracker",
                    Amount = 1
                } },

            OnComplete = function(p319) -- Line: 7618, Name: OnComplete
                require(game.ServerStorage.Honeystorm).Trigger("Honey Bee");
            end,

            Expiration = Value
        }
    };
    local v321 = {};
    local v322 = {};
    local v323 = {
        Text = "PLACEHOLDER: Honey Bee, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u324 = nil;
    local u325 = nil;
    local u326 = "Honey Bee Wreath";
    local u327 = 0.5;
    local u328 = nil;

    function v323.Cutscene() -- Line: 35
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

    v322[1], v322[2], v322[3] = "PLACEHOLDER: Honey Bee, the decoration quest, asking for help.", v323, {
    Text = "PLACEHOLDER: Honey Bee, the decoration quest, asking for help (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v321.Say = v322;
    v320.Start = v321;
    local v330 = {};
    local v331 = {};
    local v332 = {
        Text = "PLACEHOLDER: Honey Bee, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
        DelayPresses = 1
    };
    local u333 = nil;
    local u334 = nil;
    local u335 = "Honey Bee Wreath";
    local u336 = nil;
    local u337 = nil;

    function v332.Cutscene() -- Line: 35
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

    function v332.Action() -- Line: 7667
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("HoneyBeeXmas26");
    end;

    v331[1], v331[2], v331[3], v331[4] = "PLACEHOLDER: Honey Bee, the decoration quest, when it is handed in.", v332, {
    Text = "PLACEHOLDER: Honey Bee, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",

    Action = function() -- Line: 7673, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("HoneyBeeXmas26");
    end
}, {
    Text = "PLACEHOLDER: Honey Bee, the decoration quest, when it is handed in (this line keeps last year\'s camera move or action).",
    EndCutscene = true
};
    v330.Say = v331;
    v320.Finish = v330;
    p317:AddOverrideEvent(v320);
end;

function v1.InitBubbleBeeMan(p339) -- Line: 7723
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
            Say = { "Bub bub bub" }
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

                Action = function(p341) -- Line: 7770, Name: Action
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

                        if ItemPackages.CanGive(v, Stats, p341) then
                            ItemPackages.Give(v, Stats, p341);
                        end;
                    end;
                end,

                Response = {
                    Say = function() -- Line: 7823, Name: Say
                        -- upvalues: u340 (copy)
                        return require(game.ReplicatedStorage.ClientStatTools).CheckReqs(u340) and { "Placeholder" } or { "Placeholder" };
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

function v1.InitSunBear(p343) -- Line: 8857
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
            Say = { "PLACEHOLDER: Sun Bear, the present, greeting." }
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

                Action = function(p344) -- Line: 8897, Name: Action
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
                    Say = { "PLACEHOLDER: Sun Bear, the present, when it is given." }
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
            v1[i] = function() -- Line: 8999
            end;
        end;
    end;
end;

return v1;