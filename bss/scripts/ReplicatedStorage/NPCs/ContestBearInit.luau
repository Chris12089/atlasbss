-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 7, Name: init
    local function prepPlayer(p2) -- Line: 11
    end;

    p1:AddEvent({
        Type = "Options",
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "ContestChoseTeam2" }
            } },
        Start = {
            Say = { "Stats reset and we\'re doing a small contest!", "Choose your team: Red, Blue, or White", "Compete to get onto your team\'s Top Honeymaker leaderboard.", "Top 100 on each board when Beesmas releases will win small prizes in the main game!", "The team with the most honey made will also get a small bonus.", "Every team\'s Top 100 Honeymakers: 5 Loaded Dice, 25 JBs, at least 10 Micro-Converters,", "And at least 50 Tickets (25 Micros and 500 Tickets for #1).", "Top 100 Players on the winning team color: 5 Smooth Dice and 25 Jellybeans", "Which team do you want to be on?" }
        },
        Unready = {
            Say = { "Tsk tsk tsk tsk 1." }
        },
        Finish = {
            Say = { "Stats reset and we\'re doing a small contest!", "Choose your team: Red, Blue, or White", "Compete to get onto your team\'s Top Honeymaker leaderboard.", "Top 100 on each board when Beesmas releases will win small prizes in the main game!", "The team with the most honey made will also get a small bonus.", "Every team\'s Top 100 Honeymakers: 5 Loaded Dice, 25 JBs, at least 10 Micro-Converters,", "And at least 50 Tickets (25 Micros and 500 Tickets for #1).", "Top 100 Players on the winning team color: 5 Smooth Dice and 25 Jellybeans" }
        },
        Options = {
            {
                Text = "Red Team",
                SafeSelectionText = "Join the Red Team?",
                ActionTag = "ChooseRedTeam",
                Requirements = { {
                        Negate = true,
                        Type = "Have Flags",
                        Flags = { "ContestChoseTeam2" }
                    } },

                Action = function(p3) -- Line: 74, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    PlayerTools.SetFlag(p3, "ContestChoseTeam2");
                    PlayerTools.SetFlag(p3, "RedTeam2");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
                    local Stats = PlayerTools.GetStats(p3);

                    for _, v in ipairs({
                        {
                            Category = "HiveSlot",
                            Amount = 25
                        },
                        {
                            Category = "Honey",
                            Amount = 100000000000
                        },
                        {
                            Category = "Eggs",
                            Type = "Stinger",
                            Amount = 1000
                        },
                        {
                            Category = "Eggs",
                            Type = "Gumdrops",
                            Amount = 10000
                        },
                        {
                            Category = "Eggs",
                            Type = "SuperSmoothie",
                            Amount = 10
                        },
                        {
                            Category = "Eggs",
                            Type = "BeequipCase",
                            Amount = 1
                        },
                        {
                            Category = "Eggs",
                            Type = "BeequipCaseSlot",
                            Amount = 15
                        },
                        {
                            Category = "Eggs",
                            Type = "Micro-Converter",
                            Amount = 50,
                            IgnoreCap = true
                        },
                        {
                            Category = "Eggs",
                            Type = "AtomicTreat",
                            Amount = 250,
                            IgnoreCap = true
                        },
                        {
                            Category = "Eggs",
                            Type = "SwirledWax",
                            Amount = 100,
                            IgnoreCap = true
                        },
                        {
                            Category = "Beequip",
                            Type = "Festive Wreath",
                            Amount = 1
                        },
                        {
                            Category = "Beequip",
                            Type = "Reindeer Antlers",
                            Amount = 1
                        },
                        {
                            Category = "Beequip",
                            Type = "Toy Drum",
                            Amount = 1
                        },
                        {
                            Category = "Beequip",
                            Type = "Horn Ornament",
                            Amount = 1
                        },
                        {
                            Category = "Beequip",
                            Type = "Beesmas Tree Hat",
                            Amount = 1
                        },
                        {
                            Category = "Eggs",
                            Type = "PlasticPlanter",
                            Amount = 1
                        },
                        {
                            Category = "Eggs",
                            Type = "TestPlanter",
                            Amount = 1
                        },
                        {
                            Category = "Eggs",
                            Type = "DebugPlanter",
                            Amount = 1
                        },
                        {
                            Category = "Eggs",
                            Type = "NectarTester",
                            Amount = 1
                        },
                        {
                            Category = "Accessory",
                            Type = "Coconut Canister"
                        },
                        {
                            Category = "Accessory",
                            Type = "Petal Belt"
                        },
                        {
                            Category = "Accessory",
                            Type = "Crimson Guard"
                        },
                        {
                            Category = "Accessory",
                            Type = "Cobalt Guard"
                        },
                        {
                            Category = "Accessory",
                            Type = "Coconut Clogs"
                        },
                        {
                            Category = "Accessory",
                            Type = "Gummy Boots"
                        },
                        {
                            Category = "Sprinkler",
                            Type = "The Supreme Saturator"
                        },
                        {
                            Category = "Parachute",
                            Type = "Glider"
                        },
                        {
                            Category = "CubBuddy",
                            Type = "Black",
                            Amount = 1
                        },
                        {
                            Category = "Collector",
                            Type = "Dark Scythe"
                        },
                        {
                            Category = "Accessory",
                            Type = "Fire Mask"
                        },
                        {
                            Category = "Accessory",
                            Type = "Demon Mask"
                        }
                    }) do
                        ItemPackages.Give(v, Stats, p3);

                        if v.Category ~= "Eggs" and v.Category ~= "Beequip" then
                            ItemPackages.Equip(v, Stats, p3);
                        end;
                    end;
                end,

                Response = {
                    Say = { "Ok then, you\'re on the Red Team! I will give you Red stuff to get you started.", "You can generate amulets and change your collector with the boxes near the 20 Bee Gate.", "Try to make enough honey to get on the Red Team Top Honeymakers board behind me!", "GO GO GO GO GOOOOG OOOO  GOOOOO NOW! :)" }
                }
            },
            {
                Text = "Blue Team",
                SafeSelectionText = "Join the Blue Team?",
                ActionTag = "ChooseBlueTeam",
                Requirements = { {
                        Negate = true,
                        Type = "Have Flags",
                        Flags = { "ContestChoseTeam2" }
                    } },

                Action = function(p4) -- Line: 163, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    PlayerTools.SetFlag(p4, "ContestChoseTeam2");
                    PlayerTools.SetFlag(p4, "BlueTeam2");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
                    local Stats = PlayerTools.GetStats(p4);

                    for _, v in ipairs({
                        {
                            Category = "HiveSlot",
                            Amount = 25
                        },
                        {
                            Category = "Honey",
                            Amount = 100000000000
                        },
                        {
                            Category = "Eggs",
                            Type = "Stinger",
                            Amount = 1000
                        },
                        {
                            Category = "Eggs",
                            Type = "Gumdrops",
                            Amount = 10000
                        },
                        {
                            Category = "Eggs",
                            Type = "SuperSmoothie",
                            Amount = 10
                        },
                        {
                            Category = "Eggs",
                            Type = "BeequipCase",
                            Amount = 1
                        },
                        {
                            Category = "Eggs",
                            Type = "BeequipCaseSlot",
                            Amount = 15
                        },
                        {
                            Category = "Eggs",
                            Type = "Micro-Converter",
                            Amount = 50,
                            IgnoreCap = true
                        },
                        {
                            Category = "Eggs",
                            Type = "AtomicTreat",
                            Amount = 250,
                            IgnoreCap = true
                        },
                        {
                            Category = "Eggs",
                            Type = "SwirledWax",
                            Amount = 100,
                            IgnoreCap = true
                        },
                        {
                            Category = "Beequip",
                            Type = "Festive Wreath",
                            Amount = 1
                        },
                        {
                            Category = "Beequip",
                            Type = "Reindeer Antlers",
                            Amount = 1
                        },
                        {
                            Category = "Beequip",
                            Type = "Toy Drum",
                            Amount = 1
                        },
                        {
                            Category = "Beequip",
                            Type = "Horn Ornament",
                            Amount = 1
                        },
                        {
                            Category = "Beequip",
                            Type = "Beesmas Tree Hat",
                            Amount = 1
                        },
                        {
                            Category = "Eggs",
                            Type = "PlasticPlanter",
                            Amount = 1
                        },
                        {
                            Category = "Eggs",
                            Type = "TestPlanter",
                            Amount = 1
                        },
                        {
                            Category = "Eggs",
                            Type = "DebugPlanter",
                            Amount = 1
                        },
                        {
                            Category = "Eggs",
                            Type = "NectarTester",
                            Amount = 1
                        },
                        {
                            Category = "Accessory",
                            Type = "Coconut Canister"
                        },
                        {
                            Category = "Accessory",
                            Type = "Petal Belt"
                        },
                        {
                            Category = "Accessory",
                            Type = "Crimson Guard"
                        },
                        {
                            Category = "Accessory",
                            Type = "Cobalt Guard"
                        },
                        {
                            Category = "Accessory",
                            Type = "Coconut Clogs"
                        },
                        {
                            Category = "Accessory",
                            Type = "Gummy Boots"
                        },
                        {
                            Category = "Sprinkler",
                            Type = "The Supreme Saturator"
                        },
                        {
                            Category = "Parachute",
                            Type = "Glider"
                        },
                        {
                            Category = "CubBuddy",
                            Type = "Black",
                            Amount = 1
                        },
                        {
                            Category = "Collector",
                            Type = "Tide Popper"
                        },
                        {
                            Category = "Accessory",
                            Type = "Bubble Mask"
                        },
                        {
                            Category = "Accessory",
                            Type = "Diamond Mask"
                        }
                    }) do
                        ItemPackages.Give(v, Stats, p4);

                        if v.Category ~= "Eggs" and v.Category ~= "Beequip" then
                            ItemPackages.Equip(v, Stats, p4);
                        end;
                    end;
                end,

                Response = {
                    Say = { "Ok then, you\'re on the Blue Team! I will give you Blue stuff to get you started.", "You can generate amulets and change your collector with the boxes near the 20 Bee Gate.", "Try to make enough honey to get on the Blue Team Top Honeymakers board behind me!", "GO GO GO GO GOOOOG OOOO  GOOOOO NOW! :)" }
                }
            },
            {
                Text = "White Team",
                SafeSelectionText = "Join the White Team?",
                ActionTag = "ChooseWhiteTeam",
                Requirements = { {
                        Negate = true,
                        Type = "Have Flags",
                        Flags = { "ContestChoseTeam2" }
                    } },

                Action = function(p5) -- Line: 250, Name: Action
                    local PlayerTools = require(game.ServerStorage.PlayerTools);
                    PlayerTools.SetFlag(p5, "ContestChoseTeam2");
                    PlayerTools.SetFlag(p5, "WhiteTeam2");
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
                    local Stats = PlayerTools.GetStats(p5);

                    for _, v in ipairs({
                        {
                            Category = "HiveSlot",
                            Amount = 25
                        },
                        {
                            Category = "Honey",
                            Amount = 100000000000
                        },
                        {
                            Category = "Eggs",
                            Type = "Stinger",
                            Amount = 1000
                        },
                        {
                            Category = "Eggs",
                            Type = "Gumdrops",
                            Amount = 10000
                        },
                        {
                            Category = "Eggs",
                            Type = "SuperSmoothie",
                            Amount = 10
                        },
                        {
                            Category = "Eggs",
                            Type = "Micro-Converter",
                            Amount = 50,
                            IgnoreCap = true
                        },
                        {
                            Category = "Eggs",
                            Type = "AtomicTreat",
                            Amount = 250,
                            IgnoreCap = true
                        },
                        {
                            Category = "Eggs",
                            Type = "BeequipCase",
                            Amount = 1
                        },
                        {
                            Category = "Eggs",
                            Type = "BeequipCaseSlot",
                            Amount = 15
                        },
                        {
                            Category = "Eggs",
                            Type = "SwirledWax",
                            Amount = 100,
                            IgnoreCap = true
                        },
                        {
                            Category = "Beequip",
                            Type = "Festive Wreath",
                            Amount = 1
                        },
                        {
                            Category = "Beequip",
                            Type = "Reindeer Antlers",
                            Amount = 1
                        },
                        {
                            Category = "Beequip",
                            Type = "Toy Drum",
                            Amount = 1
                        },
                        {
                            Category = "Beequip",
                            Type = "Horn Ornament",
                            Amount = 1
                        },
                        {
                            Category = "Beequip",
                            Type = "Beesmas Tree Hat",
                            Amount = 1
                        },
                        {
                            Category = "Eggs",
                            Type = "PlasticPlanter",
                            Amount = 1
                        },
                        {
                            Category = "Eggs",
                            Type = "TestPlanter",
                            Amount = 1
                        },
                        {
                            Category = "Eggs",
                            Type = "DebugPlanter",
                            Amount = 1
                        },
                        {
                            Category = "Eggs",
                            Type = "NectarTester",
                            Amount = 1
                        },
                        {
                            Category = "Accessory",
                            Type = "Coconut Canister"
                        },
                        {
                            Category = "Accessory",
                            Type = "Petal Belt"
                        },
                        {
                            Category = "Accessory",
                            Type = "Crimson Guard"
                        },
                        {
                            Category = "Accessory",
                            Type = "Cobalt Guard"
                        },
                        {
                            Category = "Accessory",
                            Type = "Coconut Clogs"
                        },
                        {
                            Category = "Accessory",
                            Type = "Gummy Boots"
                        },
                        {
                            Category = "Sprinkler",
                            Type = "The Supreme Saturator"
                        },
                        {
                            Category = "Parachute",
                            Type = "Glider"
                        },
                        {
                            Category = "CubBuddy",
                            Type = "Black",
                            Amount = 1
                        },
                        {
                            Category = "Collector",
                            Type = "Gummyballer"
                        },
                        {
                            Category = "Accessory",
                            Type = "Honey Mask"
                        },
                        {
                            Category = "Accessory",
                            Type = "Gummy Mask"
                        }
                    }) do
                        ItemPackages.Give(v, Stats, p5);

                        if v.Category ~= "Eggs" and v.Category ~= "Beequip" then
                            ItemPackages.Equip(v, Stats, p5);
                        end;
                    end;
                end,

                Response = {
                    Say = { "Ok then, you\'re on the White Team! I will give you White stuff to get you started.", "You can generate amulets and change your collector with the boxes near the 20 Bee Gate.", "Try to make enough honey to get on the White Team Top Honeymakers board behind me!", "GO GO GO GO GOOOOG OOOO  GOOOOO NOW! :)" }
                }
            }
        }
    });
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "Compete to get onto your team\'s Top Honeymaker leaderboard.", "Top 100 on each board when Beesmas releases will win small prizes in the main game!", "The team with the most honey made will also get a small bonus.", "Every team\'s Top 100 Honeymakers: 5 Loaded Dice, 25 JBs, at least 10 Micro-Converters,", "And at least 50 Tickets (25 Micros and 500 Tickets for #1).", "Top 100 Players on the winning team color: 5 Smooth Dice and 25 Jellybeans", "If you want to start over and change teams, you can reset on top of the hives.", "z(\'-\')--O <(\') \"Owww\"" }
        }
    });
end;