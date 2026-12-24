-- Decompiled with Potassium's decompiler.

local v1 = {};
local BeesmasDecorations2020 = require(game.ReplicatedStorage.BeesmasDecorations2020);
local Value = game.ReplicatedStorage.Xmas2020Deadline.Value;

local function getToyCutscene(u2, u3, u4, u5, u6) -- Line: 10
    return function() -- Line: 11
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

function v1.InitMotherBear(p8) -- Line: 38
    -- upvalues: Value (copy)
    local v9 = {
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "Mother Bear\'s Gingerbread House",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 3000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Strawberry",
                    Amount = 3
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blueberry",
                    Amount = 3
                }, {
                    Type = "Collect Tokens",
                    Tag = "Gumdrops",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 6000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "MoonCharm",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Xmas2020Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v10 = {};
    local v11 = {};
    local v12 = {
        Text = "But with my cubs away at camp, I\'m having a... messy time making one this year.",
        DelayPresses = 1
    };
    local u13 = nil;
    local u14 = nil;
    local u15 = "Gingerbread House";
    local u16 = nil;
    local u17 = nil;

    function v12.Cutscene() -- Line: 11
        -- upvalues: u15 (copy), u14 (ref), u13 (ref), u16 (copy), u17 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u14 then
            u14 = "CameraTarget";
        end;

        local v18 = game.Workspace.Toys[u15]:FindFirstChild(u14);
        local Position = v18.Position;

        if not u13 then
            u13 = "CameraPos";
        end;

        local WorldPosition = v18:FindFirstChild(u13).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u16 or 1, u17 or 9999999999999);
    end;

    v11[1], v11[2], v11[3], v11[4], v11[5], v11[6], v11[7], v11[8], v11[9], v11[10], v11[11], v11[12] = "Beesmas is about much more than free honey and gifts.", "The true meaning of Beesmas is spending quality time with the ones you love!", "My cubs and I simply adore building a Gingerbread House together each year.", v12, "Say, would you and your bees be willing to help me complete it?", "Together, we\'ll build the sweetest Gingerbread House this mountain has ever seen!", "I\'ll need you to collect some pollen, and a few different types Tokens.", "You can find Tokens by collecting in the field or defeating monsters.", "Collect 3,000 White pollen...", "Collect 3 Strawberry Token...", "Collect 3 Blueberry Token...", "And collect 1 Gumdrops Token!";
    v10.Say = v11;
    v9.Start = v10;
    local v19 = {};
    local v20 = {};
    local v21 = {
        Text = "Just a few more adjustments and...",
        DelayPresses = 1
    };
    local u22 = nil;
    local u23 = nil;
    local u24 = "Gingerbread House";
    local u25 = nil;
    local u26 = nil;

    function v21.Cutscene() -- Line: 11
        -- upvalues: u24 (copy), u23 (ref), u22 (ref), u25 (copy), u26 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u23 then
            u23 = "CameraTarget";
        end;

        local v27 = game.Workspace.Toys[u24]:FindFirstChild(u23);
        local Position = v27.Position;

        if not u22 then
            u22 = "CameraPos";
        end;

        local WorldPosition = v27:FindFirstChild(u22).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u25 or 1, u26 or 9999999999999);
    end;

    function v21.Action() -- Line: 220
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateAnticipation("Mother Bear\'s Gingerbread House");
    end;

    v20[1], v20[2], v20[3], v20[4], v20[5], v20[6], v20[7], v20[8], v20[9], v20[10] = "This is everything we need to finish the Gingerbread House!", v21, {
    Text = "There! How adorable is that?",

    Action = function() -- Line: 228, Name: Action
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateCompletion("Mother Bear\'s Gingerbread House");
    end
}, "Now that it\'s complete, the Gingerbread House will generate [Gingerbread Bears] for you!", "For every 2 hours you spend in game, it will generate 1 [Gingerbread Bear].", "The [Gingerbread Bears] generate even if you forget to check the house.", "Whenever you do check it, it\'ll give all the stored [Gingerbread Bears] to you!", "[Gingerbread Bears] are beloved by bees, and even have a chance to turn them Gifted!", "In addition, you can also use them to purchase special things in Bee Bear\'s Catalog.", "They\'re only here during this time of year, so be sure to stock up!";
    v19.Say = v20;
    v9.Finish = v19;
    p8:AddOverrideEvent(v9);
end;

function v1.InitBlackBear(p28) -- Line: 256
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local v29 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "Black Bear\'s Honey Wreath",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 500
                }, {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 500
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 25
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2000
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Xmas2020Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v30 = {};
    local v31 = {};
    local v32 = {
        Text = "But as you can see, it\'s looking a bit generic.",
        DelayPresses = 1
    };
    local u33 = nil;
    local u34 = nil;
    local u35 = "Honey Wreath";
    local u36 = nil;
    local u37 = nil;

    function v32.Cutscene() -- Line: 11
        -- upvalues: u35 (copy), u34 (ref), u33 (ref), u36 (copy), u37 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u34 then
            u34 = "CameraTarget";
        end;

        local v38 = game.Workspace.Toys[u35]:FindFirstChild(u34);
        local Position = v38.Position;

        if not u33 then
            u33 = "CameraPos";
        end;

        local WorldPosition = v38:FindFirstChild(u33).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u36 or 1, u37 or 9999999999999);
    end;

    v31[1], v31[2], v31[3], v31[4], v31[5], v31[6], v31[7], v31[8], v31[9] = "Can you believe it\'s already winter?", "Winter isn\'t the best season for making honey. But it\'s still a great one for eating it!", "This year, I\'m making a special Wreath to celebrate my love of honey.", v32, "If you and your bees help me decorate it, we\'ll all be able to admire it.", {
    Text = "Trust me, you\'ll love the design I have in mind:",
    EndCutscene = true
}, "Collect 500 pollen from the Mushroom Field...", "Collect 500 pollen from the Blue Flower Field...", "And collect 25 Honey Tokens!";
    v30.Say = v31;
    v29.Start = v30;
    local v39 = {};
    local v40 = {};
    local v41 = {
        Text = "...(cut cut)...(snip snip)...",
        DelayPresses = 1
    };
    local u42 = nil;
    local u43 = nil;
    local u44 = "Honey Wreath";
    local u45 = nil;
    local u46 = nil;

    function v41.Cutscene() -- Line: 11
        -- upvalues: u44 (copy), u43 (ref), u42 (ref), u45 (copy), u46 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u43 then
            u43 = "CameraTarget";
        end;

        local v47 = game.Workspace.Toys[u44]:FindFirstChild(u43);
        local Position = v47.Position;

        if not u42 then
            u42 = "CameraPos";
        end;

        local WorldPosition = v47:FindFirstChild(u42).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u45 or 1, u46 or 9999999999999);
    end;

    function v41.Action() -- Line: 421
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("Black Bear\'s Honey Wreath");
    end;

    v40[1], v40[2], v40[3], v40[4], v40[5], v40[6], v40[7], v40[8], v40[9], v40[10] = "You gathered the ingredients, now I\'ll do the hard work.", v41, {
    Text = "Ta-dah! The Honey Wreath!",

    Action = function() -- Line: 428, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("Black Bear\'s Honey Wreath");
    end
}, "It looks even better than I imagined.", "Now that it\'s done, you may admire it once every 30 minutes.", "When you do, its splendor will instantly convert all pollen in your bag into Honey Tokens!", {
    Text = "That\'ll certainly speed up your honeymaking.",
    EndCutscene = true
}, "Things are starting to look festive around here!", "If you talk to the other bears, I\'m sure they\'ll have other Beesmas decorations to work on.", "Merry Beesmas!";
    v39.Say = v40;
    v29.Finish = v39;
    p28:AddOverrideEvent(v29);
end;

function v1.InitBrownBear(p48) -- Line: 452
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local v49 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "Brown Bear\'s Stockings",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 10000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Amount = 10000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ladybug",
                    Amount = 20,
                    DisplayAsFrom = "Ladybugs"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 30
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 25000
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2020Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v50 = {};
    local v51 = {};
    local v52 = {
        Text = "But I\'m falling a bit behind, heh.",
        DelayPresses = 1
    };
    local u53 = nil;
    local u54 = nil;
    local u55 = "Stockings";
    local u56 = nil;
    local u57 = nil;

    function v52.Cutscene() -- Line: 11
        -- upvalues: u55 (copy), u54 (ref), u53 (ref), u56 (copy), u57 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u54 then
            u54 = "CameraTarget";
        end;

        local v58 = game.Workspace.Toys[u55]:FindFirstChild(u54);
        local Position = v58.Position;

        if not u53 then
            u53 = "CameraPos";
        end;

        local WorldPosition = v58:FindFirstChild(u53).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u56 or 1, u57 or 9999999999999);
    end;

    v51[1], v51[2], v51[3], v51[4], v51[5], v51[6], v51[7], v51[8], v51[9] = "Hey there bud! Merry Beesmas!", "I\'ve been working overtime to try to put together something special for you beekeepers...", v52, "See, those hooks are made for Stockings, and that\'s just what we\'ll do.", "Help me stuff those Stockings, and some [Royal Jelly] I\'ll give to you.", "Here\'s what we\'ll need:", {
    Text = "Collect 10,000 pollen from the Blue Flower Field...",
    EndCutscene = true
}, "Collect 10,000 pollen from the Mushroom Field...", "Collect 15 Tokens from Ladybugs and collect 30 Ability Tokens!";
    v50.Say = v51;
    v49.Start = v50;
    local v59 = {};
    local v60 = {};
    local v61 = {
        Text = "We\'re putting a little bit of everything in these...",
        DelayPresses = 1
    };
    local u62 = nil;
    local u63 = nil;
    local u64 = "Stockings";
    local u65 = nil;
    local u66 = nil;

    function v61.Cutscene() -- Line: 11
        -- upvalues: u64 (copy), u63 (ref), u62 (ref), u65 (copy), u66 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u63 then
            u63 = "CameraTarget";
        end;

        local v67 = game.Workspace.Toys[u64]:FindFirstChild(u63);
        local Position = v67.Position;

        if not u62 then
            u62 = "CameraPos";
        end;

        local WorldPosition = v67:FindFirstChild(u62).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u65 or 1, u66 or 9999999999999);
    end;

    function v61.Action() -- Line: 657
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("Brown Bear\'s Stockings");
    end;

    v60[1], v60[2], v60[3], v60[4], v60[5], v60[6], v60[7], v60[8] = "That\'s all we need. Lets just stuff em right up!", v61, {
    Text = "Alright!",

    Action = function() -- Line: 664, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("Brown Bear\'s Stockings");
    end
}, "Those are some well-stuffed Stockings! Double-stuffed with Beesmas fluff!", "Now that there up there, you can use the Stockings once every hour.", "You\'ll get 3 suprises each time, and you never know what they\'ll be!", "But I can guarantee at least 1 will be a Beequip for your bees to enjoy.", {
    Text = "Thanks for the help bud! Happy Honeydays!",
    EndCutscene = true
};
    v59.Say = v60;
    v49.Finish = v59;
    p48:AddOverrideEvent(v49);
end;

function v1.InitPandaBear(p68) -- Line: 685
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local v69 = {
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
            Name = "Panda Bear\'s Snowbear",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 100000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 10
                }, {
                    Type = "Collect Tokens",
                    Tag = "Snowflake",
                    Amount = 25
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 15
                }, {
                    Category = "Eggs",
                    Type = "Coconut",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Xmas2020Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v70 = {};
    local v71 = {};
    local v72 = {
        Text = "That\'s why this Beesmas, I\'m putting together a Snowbear that\'ll help you hone your combat skills.",
        DelayPresses = 1
    };
    local u73 = nil;
    local u74 = nil;
    local u75 = "Snowbear";
    local u76 = nil;
    local u77 = nil;

    function v72.Cutscene() -- Line: 11
        -- upvalues: u75 (copy), u74 (ref), u73 (ref), u76 (copy), u77 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u74 then
            u74 = "CameraTarget";
        end;

        local v78 = game.Workspace.Toys[u75]:FindFirstChild(u74);
        local Position = v78.Position;

        if not u73 then
            u73 = "CameraPos";
        end;

        local WorldPosition = v78:FindFirstChild(u73).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u76 or 1, u77 or 9999999999999);
    end;

    v71[1], v71[2], v71[3], v71[4], v71[5], v71[6], v71[7], v71[8], v71[9], v71[10], v71[11] = "While everyone else is busy dreaming of a White Beesmas...", "I\'m here dreaming of a world where you beekeepers can actually defend yourselves.", "Danger doesn\'t take time off for the Honeydays. Neither should we!", v72, "So far, it\'s not looking all that tough...", "But if you help me finish it, you\'ll be in for a real challenge.", {
    Text = "Let\'s hustle. Here\'s what I need:",
    EndCutscene = true
}, "Collect 100,000 White pollen...", "Defeat 10 Rhino Beetles...", "And collect 25 [Snowflakes] Tokens.", "That shouldn\'t be hard. It\'s the middle of winter - [Snowflakes] are falling all over the fields.";
    v70.Say = v71;
    v69.Start = v70;
    local v79 = {};
    local v80 = {};
    local v81 = {
        Text = "Now we can wrap this up.",
        DelayPresses = 1
    };
    local u82 = nil;
    local u83 = nil;
    local u84 = "Snowbear";
    local u85 = nil;
    local u86 = nil;

    function v81.Cutscene() -- Line: 11
        -- upvalues: u84 (copy), u83 (ref), u82 (ref), u85 (copy), u86 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u83 then
            u83 = "CameraTarget";
        end;

        local v87 = game.Workspace.Toys[u84]:FindFirstChild(u83);
        local Position = v87.Position;

        if not u82 then
            u82 = "CameraPos";
        end;

        local WorldPosition = v87:FindFirstChild(u82).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u85 or 1, u86 or 9999999999999);
    end;

    function v81.Action() -- Line: 856
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("Panda Bear\'s Snowbear");
    end;

    v80[1], v80[2], v80[3], v80[4], v80[5], v80[6], v80[7], v80[8], v80[9], v80[10], v80[11], v80[12], v80[13] = "Good work catching all those [Snowflakes].", v81, "A few buttons here... a few sticks there... annnnd", {
    Text = "BAM! The Snowbear\'s ready for action.",

    Action = function() -- Line: 864, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("Panda Bear\'s Snowbear");
    end
}, "Now you\'ll be able to summon a Snowbear in the Spider Field once every 90 minutes.", "You\'ll have 60 seconds to defeat it before it melts, so be prepared.", "They\'re as TOUGH as they are cold. You may even need some friends to back you up.", "Each time you defeat a Snowbear you summoned, the next one you summon will be bigger.", "They\'ll just keep growing, leveling up, and getting stronger.", "That makes them the perfect punching bags for putting your bees to the test.", "Oh, and they\'re also a great source of [Snowflakes]", "The higher level your Snowbear, the more [Snowflakes] you\'ll get by defeating it.", {
    Text = "Thanks for the help. Stay safe, keep getting stronger, and have a Happy Honeydays.",
    EndCutscene = true
};
    v79.Say = v80;
    v69.Finish = v79;
    p68:AddOverrideEvent(v69);
end;

function v1.InitScienceBear(p88) -- Line: 890
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local v90 = {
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
            Name = "Science Bear\'s Beesmas Lights",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 111111
                }, {
                    Type = "Collect Pollen",
                    Zone = "Spider Field",
                    Amount = 111111
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 1
                }, {
                    Type = "Collect Tokens",
                    Tag = "Bomb",
                    Amount = 111
                }, {
                    Type = "Collect Tokens",
                    Tag = "Fireflies",
                    Amount = 11,
                    DisplayAsFrom = true
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 299792
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 20,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2020Tracker",
                    Amount = 1
                } },

            OnComplete = function(p89) -- Line: 1027, Name: OnComplete
                require(game.ServerStorage.PlayerAbilitiesManager).Add(p89, "Beesmas Lights");
            end,

            Expiration = Value
        }
    };
    local v91 = {};
    local v92 = {};
    local v93 = {
        Text = "I\'m having some technical difficulties with the Beesmas Lights I recently strung up. They won\'t turn on.",
        DelayPresses = 1
    };
    local u94 = nil;
    local u95 = nil;
    local u96 = "Beesmas Lights Switch";
    local u97 = nil;
    local u98 = nil;

    function v93.Cutscene() -- Line: 11
        -- upvalues: u96 (copy), u95 (ref), u94 (ref), u97 (copy), u98 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u95 then
            u95 = "CameraTarget";
        end;

        local v99 = game.Workspace.Toys[u96]:FindFirstChild(u95);
        local Position = v99.Position;

        if not u94 then
            u94 = "CameraPos";
        end;

        local WorldPosition = v99:FindFirstChild(u94).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u97 or 1, u98 or 9999999999999);
    end;

    v92[1], v92[2], v92[3], v92[4], v92[5], v92[6], v92[7], v92[8], v92[9], v92[10], v92[11], v92[12], v92[13], v92[14], v92[15] = "Oh, good thing you\'re here! I\'ll need your help.", v93, "I\'ve investigated their circuitry and believe I\'ve identified the problem.", "But in order to solve it, I\'ll need you and your bees to gather some resources.", "These lights are important! Beesmas decorations have been shown to increase the happiness", "And thus the work yield of bees in many peer-reviewed studies.", "Twinkling Beesmas Lights may inspire a sense of magic...", "But the psychological effects they have on us, inclding their capacity to reduce stress levels,", "Aren\'t just magic - they\'re scientifically verifiable!", {
    Text = "Ok. Here\'s what we\'ll need to get the lights working:",
    EndCutscene = true
}, "Collect 111,111 pollen from the Bamboo Field and Spider Field...", "Collect 111 \"Bomb\" Ability Tokens...", "Defeat 1 Spider...", "And collect 11 tokens from Fireflies.", "To get those, you\'ll need to wait until nighttime and chase the Fireflies that visit the fields.";
    v91.Say = v92;
    v90.Start = v91;
    local v100 = {};
    local v101 = {};
    local v102 = {
        Text = "Just a moment ...(twist twist)...(click clack)...",
        DelayPresses = 1
    };
    local u103 = nil;
    local u104 = nil;
    local u105 = "Beesmas Lights Switch";
    local u106 = nil;
    local u107 = nil;

    function v102.Cutscene() -- Line: 11
        -- upvalues: u105 (copy), u104 (ref), u103 (ref), u106 (copy), u107 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u104 then
            u104 = "CameraTarget";
        end;

        local v108 = game.Workspace.Toys[u105]:FindFirstChild(u104);
        local Position = v108.Position;

        if not u103 then
            u103 = "CameraPos";
        end;

        local WorldPosition = v108:FindFirstChild(u103).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u106 or 1, u107 or 9999999999999);
    end;

    function v102.Action() -- Line: 1074
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("Science Bear\'s Beesmas Lights");
    end;

    v101[1], v101[2], v101[3], v101[4], v101[5], v101[6], v101[7], v101[8], v101[9] = "Fantastic! With these, I believe I should be able to get the lights working.", v102, {
    Text = "There they go!",

    Action = function() -- Line: 1081, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("Science Bear\'s Beesmas Lights");
    end
}, "With the Beesmas Lights working, they can occasionally spawn 🌟 Falling Beesmas Lights 🌟 as you gather!", "You can see where they\'re going to fall marked as glowing green disks.", "If you catch them, they\'ll convert pollen in your bag to honey, and give you a short x2 pollen boost!", {
    Text = "See, decorations aren\'t just for looks - they\'re great for productivity as well.",
    EndCutscene = true
}, "Oh, and you may even need to catch Falling Beesmas Lights in certain quests. So start practicing!", "Anyways, thank you for the help. Happy Honeydays!";
    v100.Say = v101;
    v90.Finish = v100;
    p88:AddOverrideEvent(v90);
end;

function v1.InitPolarBear(p109) -- Line: 1105
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local v110 = {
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
            Name = "Polar Bear\'s Beesmas Feast",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 250000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 250000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Strawberry Field",
                    Amount = 250000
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
                    Tag = "Sprout",
                    Amount = 50,
                    DisplayAsFrom = true
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 750000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2020Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v111 = {};
    local v112 = {};
    local v113 = {
        Text = "As you can see, I haven\'t even begun the Beesmas Feast...",
        DelayPresses = 1
    };
    local u114 = nil;
    local u115 = nil;
    local u116 = "Beesmas Feast";
    local u117 = nil;
    local u118 = nil;

    function v113.Cutscene() -- Line: 11
        -- upvalues: u116 (copy), u115 (ref), u114 (ref), u117 (copy), u118 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u115 then
            u115 = "CameraTarget";
        end;

        local v119 = game.Workspace.Toys[u116]:FindFirstChild(u115);
        local Position = v119.Position;

        if not u114 then
            u114 = "CameraPos";
        end;

        local WorldPosition = v119:FindFirstChild(u114).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u117 or 1, u118 or 9999999999999);
    end;

    v112[1], v112[2], v112[3], v112[4], v112[5], v112[6], v112[7], v112[8], v112[9], v112[10], v112[11] = "We\'re running behind on Beesmas big time.", "My cousin, Bee Bear, has been a bit distracted this year...", "In fact, we all have. This year has been a challenge for us all.", v113, "It\'s supposed to be the most special meal of the year!", "But with all that\'s been going on, I\'ve been lacking culinary inspiration...", "With your help, we may still be able to whip something tasty up in time!", {
    Text = "While I prepare the hors d\'oeuvres, you collect ingredients for the main course:",
    EndCutscene = true
}, "Collect 250,000 pollen from the Pumpkin Patch, Pineapple Patch, and Strawberry Field...", "Collect 25 [Treat] Tokens and [Pineapple] Tokens...", "And collect 50 Tokens from Sprouts.";
    v111.Say = v112;
    v110.Start = v111;
    local v120 = {};
    local v121 = {};
    local v122 = {
        Text = "...(chop)...(chop)...",
        DelayPresses = 1
    };
    local u123 = nil;
    local u124 = nil;
    local u125 = "Beesmas Feast";
    local u126 = nil;
    local u127 = nil;

    function v122.Cutscene() -- Line: 11
        -- upvalues: u125 (copy), u124 (ref), u123 (ref), u126 (copy), u127 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u124 then
            u124 = "CameraTarget";
        end;

        local v128 = game.Workspace.Toys[u125]:FindFirstChild(u124);
        local Position = v128.Position;

        if not u123 then
            u123 = "CameraPos";
        end;

        local WorldPosition = v128:FindFirstChild(u123).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u126 or 1, u127 or 9999999999999);
    end;

    function v122.Action() -- Line: 1280
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("Polar Bear\'s Beesmas Feast");
    end;

    v121[1], v121[2], v121[3], v121[4], v121[5], v121[6], v121[7], v121[8], v121[9], v121[10], v121[11], v121[12], v121[13], v121[14], v121[15], v121[16] = "Oh, finally! My hors d\'oeuvres have been done for ages. Now, for the main event...", v122, "...(sizzle)...", "Hmm, needs a little honey...", "...(dash dash)...", "...(stir)...", "No! Too much honey!", "...(splash splash)...", "...(chop)...", "You can\'t rush culinary perfection.", "...(stir)...", "...(stir stir)...", "...(chop)...(stir)...", {
    Text = "(ding!) All done!",

    Action = function() -- Line: 1297, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("Polar Bear\'s Beesmas Feast");
    end
}, "A big ol\' turkey and treat dinner made special for the Honeydays.", "Now that the Beesmas Feast is ready, you may sample it once every 90 minutes.";
    v121[17], v121[18], v121[19], v121[20], v121[21], v121[22] = "It will grant Bond to ALL your bees, and make them very happy!", "In addition, it\'ll give you a variety of treats, including [Bitterberries]!", "If you want larger servings, you\'ll need more Polar Power from completing my quests.", "The more Polar Power you have, the better your rewards from Beesmas Feast will be!", {
    Text = "Thanks for bringing back my inspiration!",
    EndCutscene = true
}, "And thanks for humoring my eccentric cousin. Merry Beesmas!";
    v120.Say = v121;
    v110.Finish = v120;
    p109:AddOverrideEvent(v110);
end;

function v1.InitBuckoBee(p129) -- Line: 1319
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local v130 = {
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
            Name = "Bucko Bee\'s Snow Machine",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 150000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 50000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 50000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blue Boost",
                    Amount = 1000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 5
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
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlueExtract",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Xmas2020Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v131 = {};
    local v132 = {};
    local v133 = {
        Text = "That\'s why this year, we\'re giving nature a helping hand.",
        DelayPresses = 1
    };
    local u134 = nil;
    local u135 = nil;
    local u136 = "Snow Machine";
    local u137 = nil;
    local u138 = nil;

    function v133.Cutscene() -- Line: 11
        -- upvalues: u136 (copy), u135 (ref), u134 (ref), u137 (copy), u138 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u135 then
            u135 = "CameraTarget";
        end;

        local v139 = game.Workspace.Toys[u136]:FindFirstChild(u135);
        local Position = v139.Position;

        if not u134 then
            u134 = "CameraPos";
        end;

        local WorldPosition = v139:FindFirstChild(u134).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u137 or 1, u138 or 9999999999999);
    end;

    v132[1], v132[2], v132[3], v132[4], v132[5], v132[6], v132[7], v132[8], v132[9], v132[10], v132[11], v132[12], v132[13], v132[14] = "Winter is when Blue Bees truly excel.", "We crave the crisp, cool air. We thrive in the soothing snow.", "But sometimes winters are just a bit too mild for our liking.", v133, "With this Snow Machine, we\'ll be able to summon Snow Storms on command!", "Unfortunately, construction is still under way.", "If you and your swarm pitch in, we should have it operational in no time.", {
    Text = "Time to paint this Beesmas white and blue:",
    EndCutscene = true
}, "Collect 150,000,000 Blue Pollen...", "Collect 50,000,000 pollen from the Blue Flower Field...", "Collect 50,000,000 pollen from the Pineapple Patch...", "Collect 1,000 \"Blue Boost\" Tokens...", "Defeat 10 Spiders...", "And use 250 Snowflakes.";
    v131.Say = v132;
    v130.Start = v131;
    local v140 = {};
    local v141 = {};
    local v142 = {
        Text = "Just a few more adjustments and...",
        DelayPresses = 1
    };
    local u143 = nil;
    local u144 = nil;
    local u145 = "Snow Machine";
    local u146 = nil;
    local u147 = nil;

    function v142.Cutscene() -- Line: 11
        -- upvalues: u145 (copy), u144 (ref), u143 (ref), u146 (copy), u147 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u144 then
            u144 = "CameraTarget";
        end;

        local v148 = game.Workspace.Toys[u145]:FindFirstChild(u144);
        local Position = v148.Position;

        if not u143 then
            u143 = "CameraPos";
        end;

        local WorldPosition = v148:FindFirstChild(u143).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u146 or 1, u147 or 9999999999999);
    end;

    function v142.Action() -- Line: 1491
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("Bucko Bee\'s Snow Machine");
    end;

    v141[1], v141[2], v141[3], v141[4], v141[5], v141[6], v141[7] = "Beautiful! The Snow Machine is just about ready to go.", v142, {
    Text = "It\'s online! Now that\'s cool.",

    Action = function() -- Line: 1497, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("Bucko Bee\'s Snow Machine");
    end
}, "Using the Snow Machine, you\'ll be able to summon Snow Storms on command every 2 hours.", "Think of all those [Snowflakes]. I bet your friends will really appreciate it too.", {
    Text = "We here at the Blue HQ can\'t thank you enough.",
    EndCutscene = true
}, "Now it\'s time to enjoy our Blue Beesmas!";
    v140.Say = v141;
    v130.Finish = v140;
    p129:AddOverrideEvent(v130);
end;

function v1.InitOnett(p149) -- Line: 1519
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local v150 = {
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
            Name = "Onett\'s Yard Art on The Lid",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 50000000
                }, {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 100
                }, {
                    Type = "Use Items",
                    Item = "GingerbreadBear",
                    Amount = 5
                }, {
                    Type = "Use Toy",
                    Toy = "Honey Wreath",
                    Amount = 3,
                    DescriptionOverride = "Admire Black Bear\'s Honey Wreath 3 times."
                }, {
                    Type = "Use Toy",
                    Toy = "Gingerbread House",
                    Amount = 3,
                    DescriptionOverride = "Check Mother Bear\'s Gingerbread House 3 times."
                }, {
                    Type = "Use Toy",
                    Toy = "Beesmas Feast",
                    Amount = 3,
                    DescriptionOverride = "Dig in to Polar Bear\'s Beesmas Feast 3 times."
                }, {
                    Type = "Catch Falling Beesmas Lights",
                    Amount = 50
                }, {
                    Type = "Collect Tokens",
                    Tag = "Inspire",
                    Amount = 25
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 1
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 1
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 1
                }, {
                    Type = "Defeat Snowbear",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SuperSmoothie",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2020Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v151 = {};
    local v152 = {};
    local v153 = {
        Text = "I was working on this. It\'s my Yard Art.",
        DelayPresses = 1
    };
    local u154 = nil;
    local u155 = nil;
    local u156 = "Onett\'s Lid Art";
    local u157 = nil;
    local u158 = nil;

    function v153.Cutscene() -- Line: 11
        -- upvalues: u156 (copy), u155 (ref), u154 (ref), u157 (copy), u158 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u155 then
            u155 = "CameraTarget";
        end;

        local v159 = game.Workspace.Toys[u156]:FindFirstChild(u155);
        local Position = v159.Position;

        if not u154 then
            u154 = "CameraPos";
        end;

        local WorldPosition = v159:FindFirstChild(u154).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u157 or 1, u158 or 9999999999999);
    end;

    v152[1], v152[2], v152[3], v152[4], v152[5], v152[6], v152[7], v152[8], v152[9], v152[10], v152[11], v152[12], v152[13], v152[14], v152[15], v152[16] = "This is Bee Swarm\'s latest-to-arrive Winter Update yet!", "This time I didn\'t even finish by Christmas day...", "But I have a good excuse.", v153, "Well, it\'s kind of yard art. I don\'t have a yard, so I\'m using it to decorate the lid.", "The big white platform - that\'s the lid that I\'ve been trying to open. Anyways", "Look, there\'s Black Bear and Mother Bear in the center, staring at something.", "On the right, that\'s King Stick Bug and King Bumble Bee. They\'re wise and came from far away.", "On the left, that\'s Queen Spirit Bear, who rode King Beetle over 100 miles just to join the scene.", "So, as you can see, it\'s coming along. But...", "I just feel like it\'s missing something. I don\'t know what exactly.", {
    Text = "If you complete my quest, maybe it\'ll come to me.",
    EndCutscene = true
}, "After that, I can keep working on the rest of the Beesmas update.", "I\'ve put the Quest in your Quest menu. It\'s a lot of Beesmas related stuff!", "Oh, and you\'ll need to collect some Inspire Tokens. Those are created by Gifted Bees.", "You can get one by purchasing the [Star Jelly] in Bee Bear\'s Catalog.";
    v152[17] = "Hopefully if we do a little bit of everything, that\'ll get my creativity flowing.";
    v151.Say = v152;
    v150.Start = v151;
    local v160 = {};
    local v161 = {};
    local v162 = {
        Text = "Something very special...",
        DelayPresses = 1
    };
    local u163 = "CameraPosBaby";
    local u164 = "CameraTargetBaby";
    local u165 = "Onett\'s Lid Art";
    local u166 = nil;
    local u167 = nil;

    function v162.Cutscene() -- Line: 11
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

    function v162.Action() -- Line: 1803
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("Onett\'s Yard Art on The Lid");
    end;

    v161[1], v161[2], v161[3], v161[4], v161[5], v161[6], v161[7], v161[8], v161[9], v161[10], v161[11], v161[12], v161[13], v161[14], v161[15], v161[16] = "Oh! You finished my quest!", "Well, sorry to tell you this, but I don\'t need your help anymore. That\'s ok though.", "It came to me in a vision... I know what my Lid Art needs...", v162, {
    Text = "Look! It\'s Baby Bee in the manger!",

    Action = function() -- Line: 1809, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("Onett\'s Yard Art on The Lid");
    end
}, "Finally it\'s done!", "Now that I see it complete, I can say it was definitely worth delaying the update to finish it.", "And it\'s not just for looks: Now, you\'ll be able to gander at it once every 8 hours.", "When you do, it\'ll summon 3 temporary bees to join your swarm for 30 minutes.", "It\'ll also give you a variety of random gifts.", "And best of all, it\'ll summon a 🌟 Guiding Star 🌟 in a random field for you and your friends to use!", "Guiding Stars boost pollen and capacity for all players in the field.", "They usually go to fields you\'ve collected the least in, so they\'re a great way to catch up on your badges.", {
    Text = "Anyways, you\'ll be able to enjoy the winter activities in Bee Swarm until February",
    EndCutscene = true
}, "Cause that\'s just how late we do things around here.", "If you come back in a week or so, Spirit Bear and Stick Bug will have quests ready for you, I think.";
    v161[17] = "Well, that\'s all I\'ve got to say! Except for Merry Beesmas!";
    v160.Say = v161;
    v150.Finish = v160;
    p149:AddOverrideEvent(v150);
end;

function v1.InitRileyBee(p169) -- Line: 1840
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local v170 = {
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
            Name = "Riley Bee\'s Honeyday Candles",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 150000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 50000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 50000000
                }, {
                    Type = "Spawn Flames",
                    Amount = 500
                }, {
                    Type = "Collect Tokens",
                    Tag = "Red Bomb",
                    Amount = 500
                }, {
                    Type = "Use Items",
                    Item = "Oil",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 250000000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RedExtract",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Xmas2020Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v171 = {};
    local v172 = {};
    local v173 = {
        Text = "They\'ll provide enough heat to get Red HQ operational again.",
        DelayPresses = 1
    };
    local u174 = nil;
    local u175 = nil;
    local u176 = "Honeyday Candles";
    local u177 = nil;
    local u178 = nil;

    function v173.Cutscene() -- Line: 11
        -- upvalues: u176 (copy), u175 (ref), u174 (ref), u177 (copy), u178 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u175 then
            u175 = "CameraTarget";
        end;

        local v179 = game.Workspace.Toys[u176]:FindFirstChild(u175);
        local Position = v179.Position;

        if not u174 then
            u174 = "CameraPos";
        end;

        local WorldPosition = v179:FindFirstChild(u174).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u177 or 1, u178 or 9999999999999);
    end;

    v172[1], v172[2], v172[3], v172[4], v172[5], v172[6], v172[7], v172[8], v172[9], v172[10], v172[11], v172[12], v172[13], v172[14], v172[15] = "This is the worst Beesmas ever!", "It\'s so cold the Fire Bees can\'t even ignite the flowers.", "Demon Bee is threatening to return to the underworld.", "And Spicy Bee\'s engine is freezing up!", "The Blue Bees are trying to make it even WORSE with their Snow Machine!", "But there\'s still hope... if we can ignite the Honeyday Candles.", v173, "But we\'ll need your help!", {
    Text = "Hurry up, before we all freeze to death:",
    EndCutscene = true
}, "Collect 150,000,000 Red Pollen...", "Collect 50,000,000 pollen from the Mushroom Field...", "Collect 50,000,000 pollen from the Pineapple Patch...", "Spawn 500 Flames", "Defeat 50 Scorpions...", "And use 5 [Oils]!";
    v171.Say = v172;
    v170.Start = v171;
    local v180 = {};
    local v181 = {};
    local v182 = {
        Text = "Everyone look! The beekeeper\'s lighting the candles!",
        DelayPresses = 1
    };
    local u183 = nil;
    local u184 = nil;
    local u185 = "Honeyday Candles";
    local u186 = nil;
    local u187 = nil;

    function v182.Cutscene() -- Line: 11
        -- upvalues: u185 (copy), u184 (ref), u183 (ref), u186 (copy), u187 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u184 then
            u184 = "CameraTarget";
        end;

        local v188 = game.Workspace.Toys[u185]:FindFirstChild(u184);
        local Position = v188.Position;

        if not u183 then
            u183 = "CameraPos";
        end;

        local WorldPosition = v188:FindFirstChild(u183).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u186 or 1, u187 or 9999999999999);
    end;

    function v182.Action() -- Line: 2016
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("Riley Bee\'s Honeyday Candles");
    end;

    v181[1], v181[2], v181[3], v181[4], v181[5], v181[6], v181[7], v181[8], v181[9], v181[10], v181[11], v181[12] = "Hurry hurry hurry, light them up!", v182, {
    Text = "Yaaaaaaaaaaay! We\'re saved!",

    Action = function() -- Line: 2022, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("Riley Bee\'s Honeyday Candles");
    end
}, "With the Honeyday Candles lit, the Red Bees are back in action!", "Now every 4 hours, you can use it to recruit 3 temporary Red Bees for 30 minutes...", "And it\'ll also give you a [Swirled Wax]!", "[Swirled Waxes] can be used to re-roll the stats of a Bee\'s Beequip, for better or worse.", "Beequips with higher potential are more likely to roll better stats.", "If you have a beequip with high potential and want to test your luck, test them out!", "To use a [Swirled Wax], just drag it to the hive slot of the bee holding the Beequip you want to alter.", {
    Text = "It\'s pretty rad! Well, thanks for bringing warmth back to Beesmas.",
    EndCutscene = true
}, "Tell Bucko Bee the Snow Machine is powerless now! Happy Honeydays!";
    v180.Say = v181;
    v170.Finish = v180;
    p169:AddOverrideEvent(v170);
end;

function v1.InitStickBug(p189) -- Line: 2045
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local v191 = {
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
            Name = "Stick Bug\'s Nymph Hats",
            Theme = "Xmas",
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
                    Amount = 100,
                    DisplayAsFrom = "Stick Bug Defense Totems"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 500,
                    DisplayAsFrom = "Sprouts"
                }, {
                    Type = "Craft Ingredients",
                    Amount = 150
                }, {
                    Type = "Discard Beequips",
                    Amount = 25
                }, {
                    Type = "Catch Falling Coconuts",
                    Amount = 500
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 5
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000000000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 50,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Bitterberry",
                    Amount = 250,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "TropicalDrink",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Beequip",
                    Type = "Pinecone",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2020Tracker",
                    Amount = 1
                } },

            OnComplete = function(u190) -- Line: 2201, Name: OnComplete
                task.spawn(function() -- Line: 2202
                    -- upvalues: u190 (copy)
                    task.wait(2);

                    if not require(game.ServerStorage.PlayerTools).IsActive(u190) then
                        return;
                    end;

                    local StickBugChallenge = require(game.ServerStorage.StickBugChallenge);

                    if StickBugChallenge.IsRunning() then
                        return;
                    end;

                    StickBugChallenge.Run(u190, {
                        Festive = true
                    });
                end);
            end,

            Expiration = Value
        }
    };
    local v192 = {};
    local v193 = {};
    local v194 = {
        Text = "The Stick Nymphs have definitely noticed. And now they want in on the fashion fun.",
        DelayPresses = 1
    };
    local u195 = nil;
    local u196 = nil;
    local u197 = "Festive Nymphs";
    local u198 = nil;
    local u199 = nil;

    function v194.Cutscene() -- Line: 11
        -- upvalues: u197 (copy), u196 (ref), u195 (ref), u198 (copy), u199 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u196 then
            u196 = "CameraTarget";
        end;

        local v200 = game.Workspace.Toys[u197]:FindFirstChild(u196);
        local Position = v200.Position;

        if not u195 then
            u195 = "CameraPos";
        end;

        local WorldPosition = v200:FindFirstChild(u195).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u198 or 1, u199 or 9999999999999);
    end;

    v193[1], v193[2], v193[3], v193[4], v193[5], v193[6] = "Hey there flesh-bug.", "Your bees are looking pretty fresh with their new Beequips.", v194, "They\'re pretty bummed about being left out. Can\'t even get them to dance.", "We\'ve got to cheer them up. Think you could help me make some hats for the nymphs?", {
    Text = "If you do, I\'ll make it worth your while.",
    EndCutscene = true
};
    v192.Say = v193;
    v191.Start = v192;
    local v201 = {};
    local v202 = {};
    local v203 = {
        Text = "These hats\'ll be a perfect fit. Go ahead Nymphs, try them on.",
        DelayPresses = 1
    };
    local u204 = nil;
    local u205 = nil;
    local u206 = "Festive Nymphs";
    local u207 = nil;
    local u208 = nil;

    function v203.Cutscene() -- Line: 11
        -- upvalues: u206 (copy), u205 (ref), u204 (ref), u207 (copy), u208 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u205 then
            u205 = "CameraTarget";
        end;

        local v209 = game.Workspace.Toys[u206]:FindFirstChild(u205);
        local Position = v209.Position;

        if not u204 then
            u204 = "CameraPos";
        end;

        local WorldPosition = v209:FindFirstChild(u204).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u207 or 1, u208 or 9999999999999);
    end;

    function v203.Action() -- Line: 2245
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("Stick Bug\'s Nymph Hats");
    end;

    v202[1], v202[2], v202[3], v202[4], v202[5], v202[6], v202[7], v202[8] = "You pulled through, flesh-bug.", v203, {
    Text = "Nice! They look dapper in those things, and they\'re cheering up already.",

    Action = function() -- Line: 2251, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("Stick Bug\'s Nymph Hats");
    end
}, "Now that the Stick Nymphs have hats, Festive Nymphs may spawn during challenges you start with me.", "Festive Nymphs give improved loot, and grant a stack of \"Festive Nymph Blessing\" when you defeat them.", "That blessing gives bonus Capacity, Instant Bee Gather Conversion, Honey Per Pollen, and Bee Attack.", "It stacks up to 250 times and lasts 8 hours. Should be a nice boost to your hive.", {
    Text = "My Stick Nymphs are happy and raring to go. How about we test their new hats out now.",
    EndCutscene = true
};
    v201.Say = v202;
    v191.Finish = v201;
    p189:AddOverrideEvent(v191);
end;

function v1.InitSpiritBear(p210) -- Line: 2274
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local v212 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Have Bees",
                Amount = 35
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "Spirit Bear\'s Galentine\'s Shrine",
            Theme = "Xmas",
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 240000000
                },
                {
                    Type = "Collect Pollen",
                    Color = "White",
                    Zone = "Rose Field",
                    Amount = 40000000
                },
                {
                    Type = "Collect Pollen",
                    Color = "White",
                    Zone = "Strawberry Field",
                    Amount = 40000000
                },
                {
                    Type = "Collect Pollen",
                    Color = "White",
                    Zone = "Blue Flower Field",
                    Amount = 40000000
                },
                {
                    Type = "Collect Goo",
                    Color = "Red",
                    Amount = 4000000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Moon Charm",
                    Amount = 250
                },
                {
                    Type = "Donate To Wind Shrine",
                    Item = "Strawberry",
                    Amount = 300
                },
                {
                    Type = "Donate To Wind Shrine",
                    Item = "RedExtract",
                    Amount = 10
                },
                {
                    Type = "Donate To Wind Shrine",
                    Item = "MagicBean",
                    Amount = 5
                },
                {
                    Type = "Donate To Wind Shrine",
                    Item = "TropicalDrink",
                    Amount = 3
                },
                {
                    Type = "Donate To Wind Shrine",
                    Item = "StarJelly",
                    Amount = 1
                },
                {
                    Type = "Use Items",
                    Item = "Glitter",
                    Amount = 5
                },
                {
                    Type = "Use Items",
                    Item = "CloudVial",
                    Amount = 25
                },
                {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 100
                },
                {
                    Type = "Match Pairs",
                    Amount = 25
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 250000000
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SuperSmoothie",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2020Tracker",
                    Amount = 1
                } },

            OnComplete = function(p211) -- Line: 2493, Name: OnComplete
                require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
            end,

            Expiration = Value
        }
    };
    local v213 = {};
    local v214 = { "Hmm... Is it really still Beesmas?", "It seems to last longer each year.", "What? Don\'t get me wrong! I adore Beesmas, truly!", "It\'s the 🎵 muh-most wonderful time... of the year 🎵, after all!", "But it\'s still just one of the times of the year, mhm.", "And that\'s what makes it special. The fact that it comes and goes.", "Honeydays of all sorts speckle our years with distinctive moments of delight.", "These traditions create a magical and familiar rhythm, which accents the natural song of the seasons.", "They bring us joy and give us respite. They anchor us to the past, while keeping us looking foward to the future.", "You can\'t fight the rhythm, dear! Don\'t swim against a current. Never spit into the wind.", "What I mean to say is, well, Beesmas is just one act, and the show must go on!", "(She reaches into her belt bag)", "...", "(She tosses heart shaped confetti into the air)", "🎵 Love is in the air! 🎵", "Heheh! Do you feel it?" };
    local v215 = {
        Text = "Each Galentine\'s Day, I decorate the Wind Shrine with lovely hearts and bows.",
        DelayPresses = 1
    };
    local u216 = nil;
    local u217 = nil;
    local u218 = "Galentines Shrine";
    local u219 = nil;
    local u220 = nil;

    function v215.Cutscene() -- Line: 11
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

    v214[17], v214[18], v214[19], v214[20], v214[21], v214[22], v214[23], v214[24], v214[25], v214[26], v214[27], v214[28], v214[29], v214[30], v214[31], v214[32] = "(Cough)", "🎵 It\'s the tiiime of the seeeason for loviiing!🎵 ", "Ok ok, enough singing. You\'re frightening the bees again, Spirit Bear.", "And don\'t worry, dear. I\'m not asking you out on a date.", "But I do need your help.", "You see, one of my most cherished Honeydays is nearly here...", "Galentine\'s Day! A special day which commemorates love, and how it moves us all like a swift breeze!", "No, not Valentine\'s Day, dear. GALEntines. Gale is another word for wind.", v215, "But old Spirit Bear is just not feeling up to it this year. Booo!", "Without the Galentine\'s Day decorations, theres nothing to balance out all this", "(She waves her Petal Wand around)", "All this Beesmas. We need those hearts on the Shrine, dear. It\'s imperative.", "...", "What\'s wrong? Your bees don\'t want Beesmas to end?", "Oh, I know, sweethearts, I know. We all wish the magic could last forever!";
    v214[33], v214[34], v214[35], v214[36], v214[37], v214[38], v214[39], v214[40], v214[41], v214[42], v214[43], v214[44], v214[45], v214[46], v214[47], v214[48] = "But Galentine\'s Day is a whole other type of magic - and just as fun!", "The magic of loooove!", "Yes yes I know. Love isn\'t as much fun as toys and gifts.", "But Spirit Bear likes what she likes, and every year she likes seeing a dolled up Wind Shrine on Galentine\'s Day.", "Frankly, I don\'t care about the winds of love. Took down my sails ages ago (although I got good use out of them).", "But I do very much care about keeping things pretty around here.", "...", {
    Text = "Tell you what, if you decorate the Wind Shrine, I\'ll give you something special.",
    EndCutscene = true
}, "My Winter Memory Match membership info! Heheh.", "You can\'t play Winter Memory Match without a membership, and you can\'t get new ones! I\'m grandfathered in.", "Winter Memory Match is a true delight. The prizes are outstanding, from my experience.", "If you want to play Winter Memory Match, all you need to do is liven up that Shrine.", "Hearts and bows, and a fresh coat of paint. It\'ll be just lovely!", "(Cough)", "Excuse me, dear. I\'m not feeling so well.", "I\'m not sick. When you get to my age some days are just coughing days.";
    v214[49], v214[50], v214[51], v214[52], v214[53], v214[54], v214[55], v214[56], v214[57] = "...", "You wouldn\'t subject an old coughing bear to the fumes of Galentine\'s Day paint, though, would you?", "I didn\'t think so. Oooh, you\'re a real sweetheart.", "So go on now! Go make the Shrine pretty for Spirit Bear!", "And who knows, maybe the Galentine\'s Shrine will help you find a little sweetheart of your own!", "Heheh. Oh, I\'m just teasing you.", "No room for romance in the busy life of a honeymaker. Isn\'t that right?", "(Cough)", "Ach.";
    v213.Say = v214;
    v212.Start = v213;
    local v222 = {};
    local v223 = { "(Yawn)", "Well noone told me about her-", "(Grunt)", "Oh, it\'s you! I\'m feeling much better.", "The coughing, I mean. Just had to drink more water.", "The cool winter air is just a bit too dry. Mmhmm.", "Ahhh, but Beesmas makes it all worth it.", "I do imagine that back in the day, we must have begun celebrating just for that reason", "The winter is so miserable! Short, dark days. Dry air, chilling us to our bones.", "We needed those festivals to get us through!", "...", "Yes, Beesmas is a true delight. I hope it never ends.", "...", "What\'s that? Galentine\'s Day?", "No, dear. It\'s Beesmas now. Galentine\'s Day isn\'t until February.", "What? Really?" };
    local v224 = {
        Text = "Let\'s take a look then.",
        DelayPresses = 1
    };
    local u225 = nil;
    local u226 = nil;
    local u227 = "Galentines Shrine";
    local u228 = nil;
    local u229 = nil;

    function v224.Cutscene() -- Line: 11
        -- upvalues: u227 (copy), u226 (ref), u225 (ref), u228 (copy), u229 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u226 then
            u226 = "CameraTarget";
        end;

        local v230 = game.Workspace.Toys[u227]:FindFirstChild(u226);
        local Position = v230.Position;

        if not u225 then
            u225 = "CameraPos";
        end;

        local WorldPosition = v230:FindFirstChild(u225).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u228 or 1, u229 or 9999999999999);
    end;

    function v224.Action() -- Line: 2606
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("Spirit Bear\'s Galentine\'s Shrine");
    end;

    v223[17], v223[18], v223[19], v223[20], v223[21], v223[22], v223[23], v223[24], v223[25], v223[26], v223[27], v223[28], v223[29], v223[30], v223[31], v223[32] = "Oh! Where did the time go?", "Oh, but does Beesmas really have to end?", "Who says the festive magic can\'t last all year long?", "Huh? I said that?", "Don\'t put words in my mouth, dear.", "Although, now that I hear you say them, they do make some sense.", "Well then, if it\'s nearly Galentine\'s Day, we\'ll need to decorate the Wind Shrine.", "Oh! You\'ve done it already? Taking initiative yourself, how refreshing!", v224, {
    Text = "How lovely! Much nicer than when I do it myself.",

    Action = function() -- Line: 2612, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("Spirit Bear\'s Galentine\'s Shrine");
    end
}, "You perfectly captured the essense of being lovestuck by Cupid\'s gale.", "Are you really sure you haven\'t been bitten by a love bug yourself? Heheh.", "(Yawn)", "Well, thank you for dolling up the Shrine!", "I\'ll be admiring it all Galentine\'s Day. So long, dear!", "...";
    v223[33], v223[34], v223[35], v223[36], v223[37], v223[38], v223[39], v223[40], v223[41], v223[42], v223[43], v223[44], v223[45], v223[46], v223[47], v223[48] = "What\'s that? You want to know what the decorations do?", "They inspire lovey dovey feelings when you look at them, that\'s all.", {
    Text = "What did you expect? They\'re just decorations.",
    EndCutscene = true
}, "Although, there is an old wive\'s tale about donating [Strawberries] to the Galentine\'s Shrine.", "Apparently it can bring true love. Just a silly superstition, unless...", "...", "Well, goodbye now!", "...", "Huh? My Winter Memory Match password?", "Like I would ever tell you.", "Oh?", "Oh, did I tell you I would tell you my password if you decorated the Shrine?", "That does sound a bit like something I would say...", "Eh... Why not. But keep it a secret!", "(She leans over and whispers the login credential in your ear)", "Wait... wait no. That\'s my online banking info.";
    v223[49], v223[50], v223[51], v223[52], v223[53], v223[54], v223[55], v223[56], v223[57], v223[58] = "Or was it? No, that wasn\'t it.", "Hold on a moment, dear.", "(She searches through her Petal Belt)", "(She pulls out a folded piece of paper)", "This must be it.", "Hmm... yes, yes. This is my Winter Memory Match info.", "(She leans over and whispers the login credential in your ear)", "Got it? Good!", "You can find the Winter Memory Match near Honey Bee.", "Go collect [Snowflakes] to play and give it a try!";
    v222.Say = v223;
    v212.Finish = v222;
    p210:AddOverrideEvent(v212);
end;

function v1.InitGummyBear(p231) -- Line: 2662
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local function tpPlayerBack(p232) -- Line: 2675
        local Character = p232.Character;

        if not Character then
            return;
        end;

        local SpawnPos = p232:WaitForChild("SpawnPos", 1);

        if SpawnPos and SpawnPos.Value.p.Y > -1000 then
            Character:MoveTo(SpawnPos.Value.Position);

            return;
        end;

        Character:MoveTo(workspace.SpawnLocation.Position + Vector3.new(0, 5, 0));
    end;

    local v233 = {
        StartReqs = {
            {
                Type = "Have Items",
                Items = { {
                        Category = "Accessory",
                        Type = "Gummy Mask"
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "Gummy Bear\'s Goo Years Beacon",
            Theme = "Xmas",
            Tasks = {
                {
                    Type = "Collect Goo",
                    Amount = 75000000000
                },
                {
                    Type = "Collect Goo",
                    Amount = 7500000000,
                    Color = "Red"
                },
                {
                    Type = "Collect Goo",
                    Amount = 7500000000,
                    Color = "Blue"
                },
                {
                    Type = "Collect Goo",
                    Amount = 7500000000,
                    Zone = "Clover Field"
                },
                {
                    Type = "Collect Goo",
                    Amount = 7500000000,
                    Zone = "Coconut Field"
                },
                {
                    Type = "Use Items",
                    Item = "Gumdrops",
                    Amount = 750
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Gumdrops",
                    Amount = 75
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Gummy Ability",
                    Amount = 750,
                    DisplayAsFrom = "Gummy Bee"
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 75
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 75
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Ant",
                    Amount = 75
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Spider",
                    Amount = 75,
                    DisplayAsFrom = "Spiders"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Mondo Chick",
                    Amount = 75,
                    DisplayAsFrom = "Mondo Chick"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Coconut Crab",
                    Amount = 75,
                    DisplayAsFrom = "Coconut Crab"
                },
                {
                    Type = "Use Toy",
                    Toy = "Red Cannon",
                    Amount = 7
                },
                {
                    Type = "Use Toy",
                    Toy = "Yellow Cannon",
                    Amount = 7
                },
                {
                    Type = "Use Toy",
                    Toy = "Blue Cannon",
                    Amount = 7
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000000000
                }, {
                    Category = "Eggs",
                    Type = "Snowflake",
                    Amount = 500
                }, {
                    Category = "Eggs",
                    Type = "AtomicTreat",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 50,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 100,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 100,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Xmas2020Tracker",
                    Amount = 1
                } },
            Expiration = Value
        }
    };
    local v234 = {};
    local v235 = {};
    local v236 = {
        Text = "This beacon requires a lot of goo to activate...",
        DelayPresses = 1
    };
    local u237 = nil;
    local u238 = nil;
    local u239 = "Gummy Beacon";
    local u240 = 0;
    local u241 = nil;

    function v236.Cutscene() -- Line: 11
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

    v235[1], v235[2], v235[3], v235[4], v235[5], v235[6], v235[7], v235[8], v235[9], v235[10], v235[11], v235[12], v235[13] = "Gummy Bee and I have been watching your progress.", "You\'ve crafted the mask, and begun your march down the sweet and sticky path of a Gummy Soldier.", "GOO-d decision, beekeeper. Now PROVE yourself to me!", "The asinine Bee Bear has overstayed his welcome on your mountain.", "Let\'s bring a swift and gooey end to Beesmas, and usher in the New Year - the GOO YEAR!", "GUNK UP their gaudy decorations with the might of your [Gumdrops]!", "Light up the sky with OOEY GOOEY GUMMY EXPLOSIONS!", "And pave the way for a full on Goo Year\'s Invasion.", v236, "You\'ll also need to defeat many foes to collect the intel required for its operation.", "But when it\'s charged, Gummy Bee and I will be able to begin phase 2!", {
    Text = "YOU are the front line of the Gummy Empire!",
    EndCutscene = true
}, "Through you, a saccharinely sweet ending to Beesmas is imminent! HAH!";
    v234.Say = v235;
    v233.Start = v234;
    v233.Ongoing = {
        Say = { "A new year, a GOO YEAR, has begun!", "Your goo year\'s resolution: Prepare the beacon at once." }
    };
    local v243 = {};
    local v244 = {};
    local v245 = {
        Text = "Gummy Bee, initiate confiGOOration sequence.",
        DelayPresses = 1
    };
    local u246 = nil;
    local u247 = nil;
    local u248 = "Gummy Beacon";
    local u249 = 0;
    local u250 = nil;

    function v245.Cutscene() -- Line: 11
        -- upvalues: u248 (copy), u247 (ref), u246 (ref), u249 (copy), u250 (copy)
        local CameraTools = require(game.ReplicatedStorage.CameraTools);

        if not u247 then
            u247 = "CameraTarget";
        end;

        local v251 = game.Workspace.Toys[u248]:FindFirstChild(u247);
        local Position = v251.Position;

        if not u246 then
            u246 = "CameraPos";
        end;

        local WorldPosition = v251:FindFirstChild(u246).WorldPosition;
        local ActiveCFrame = CameraTools.GetActiveCFrame();
        local CFrame_new_ret = CFrame.new(WorldPosition, Position);

        return CameraTools.Cutscenes.ZoomDisplay(ActiveCFrame, CFrame_new_ret, u249 or 1, u250 or 9999999999999);
    end;

    function v245.Action() -- Line: 2974
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("Gummy Bear\'s Goo Years Beacon");
    end;

    v244[1], v244[2], v244[3], v244[4], v244[5], v244[6], v244[7], v244[8], v244[9] = "GOO-d work, soldier! The beacon is nearly charged!", v245, "Aligning sugar signals... proceeding with pectin protocol...", {
    Text = "HAHAH! The Gummy Beacon is online!",

    Action = function() -- Line: 2981, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("Gummy Bear\'s Goo Years Beacon");
    end
}, "With this, you can teleport Gummy Bee and myself to the mountain for a Gummy Siege every 8 hours.", "Using my Gummy Cannon, I\'ll bombard the flowers with GLORIOUS [GUMDROPS] AND GOO...", "While my Gummy Bees aid you in a swift and brutally goo-ful blitz!", {
    Text = "Bee Bear was a FOOL to drag Beesmas on this long.",
    EndCutscene = true
}, "It ends now! Let\'s usher in the GOO YEAR with a BANG!";
    v243.Say = v244;
    v233.Finish = v243;
    p231:AddOverrideEvent(v233);
end;

function v1.InitHoneyBee(p252) -- Line: 3004
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local v254 = {
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Have Items",
                Items = { {
                        Category = "Accessory",
                        Type = "Honey Mask"
                    } }
            },
            {
                Type = "Completed Quests",
                Quests = { "Black Bear\'s Honey Wreath" }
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
            Name = "Honey Bee\'s Honey Wreath?",
            Theme = "Xmas",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 99999
                }, {
                    Type = "Collect Tokens",
                    Tag = "Coin Scatter",
                    Amount = 9999,
                    DisplayAsFrom = "Coin Scatter"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey Gift",
                    Amount = 999
                }, {
                    Type = "Collect Tokens",
                    Tag = "Treat",
                    Amount = 999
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
                    Item = "Treat",
                    Amount = 9999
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
                    Type = "Micro-Converter",
                    Amount = 9,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 9
                }, {
                    Category = "Buff",
                    Type = "Conversion Boost",
                    Amount = 8
                }, {
                    Category = "Eggs",
                    Type = "Xmas2020Tracker",
                    Amount = 1
                } },

            OnComplete = function(p253) -- Line: 3158, Name: OnComplete
                require(game.ServerStorage.Honeystorm).Trigger("Honey Bee");
            end,

            Expiration = Value
        }
    };
    local v255 = {};
    local v256 = {};
    local v257 = {
        Text = "Buzz bzzz? Bzz bzz? BZ BZZ?",
        DelayPresses = 1
    };
    local u258 = nil;
    local u259 = nil;
    local u260 = "Honey Bee Wreath";
    local u261 = 0.5;
    local u262 = nil;

    function v257.Cutscene() -- Line: 11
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

    v256[1], v256[2], v256[3], v256[4], v256[5], v256[6], v256[7] = "Bzzzz... BUZZ BZZZZ! Buzzz zz ZZ?", "(Honey Bee sounds concerned)", v257, "(It\'s staring longingly towards the Honey Wreath)", "(Its buzz sounds woefully disappointed)", {
    Text = "Buzz bzz zuh... zz...",
    EndCutscene = true
}, "ZUHZZ BUZZUH!";
    v255.Say = v256;
    v254.Start = v255;
    local v264 = {};
    local v265 = {};
    local v266 = {
        Text = "(Honey Bee smiles towards the Honey Wreath)",
        DelayPresses = 1
    };
    local u267 = nil;
    local u268 = nil;
    local u269 = "Honey Bee Wreath";
    local u270 = nil;
    local u271 = nil;

    function v266.Cutscene() -- Line: 11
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

    function v266.Action() -- Line: 3195
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("Honey Bee\'s Honey Wreath?");
    end;

    v265[1], v265[2], v265[3], v265[4], v265[5], v265[6], v265[7], v265[8], v265[9], v265[10], v265[11] = "Bzz zzuh zuh!", v266, "(Its smile grows more and more grotesquely wide)", {
    Text = "BUZZZUH!!",

    Action = function() -- Line: 3202, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("Honey Bee\'s Honey Wreath?");
    end
}, "(Pure satisfaction can be felt in the bee\'s gaze)", "Bzzz zzz buzz zuh. Zuh zuzh zhhzhh zzz zuh zuh.", {
    Text = "Buzz buzz zuh. Zzzz ZZZZ bzz.",
    EndCutscene = true
}, "(You aren\'t sure what the bee is trying to say)", "(But somehow you can sense that the Honey Wreath will now grant 50% more honey)", "(And that it\'ll summon a Lvl 20 Honey Bee with each use... maybe)", "Buzz buzz!";
    v264.Say = v265;
    v254.Finish = v264;
    p252:AddOverrideEvent(v254);
end;

function v1.InitBubbleBeeMan(p273) -- Line: 3231
    -- upvalues: Value (copy), BeesmasDecorations2020 (copy)
    local v274 = Value;
    local v275 = {
        StartReqs = {
            {
                Type = "Completed Quests",
                Quests = { "Bee Bear 2020 25" }
            },
            {
                Type = "Have Items",
                Items = { {
                        Category = "Eggs",
                        Type = "Xmas2020Tracker",
                        Amount = 13
                    } }
            },
            {
                Type = "Before Deadline",
                Deadline = v274
            }
        },
        Quest = {
            Name = "BBM\'s Naughty List",
            Theme = "Xmas",
            Requirements = {
                {
                    Type = "Completed Quests",
                    Quests = { "Bee Bear 2020 25" }
                },
                {
                    Type = "Have Items",
                    Items = { {
                            Category = "Eggs",
                            Type = "Xmas2020Tracker",
                            Amount = 13
                        } }
                },
                {
                    Type = "Before Deadline",
                    Deadline = v274
                }
            },
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 404668675309
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Stump Field",
                    Amount = 77718675309
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 44118675309
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Festive Mark",
                    Amount = 2021,
                    DisplayAsFrom = "Festive Mark"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Festive Nymph",
                    Amount = 1234,
                    DisplayAsFrom = "Festive Nymphs"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Blueberry",
                    Amount = 4040
                },
                {
                    Type = "Use Items",
                    Item = "Blueberry",
                    Amount = 6000
                },
                {
                    Type = "Use Items",
                    Item = "Snowflake",
                    Amount = 3333
                },
                {
                    Type = "Pop Bubbles",
                    Amount = 43210
                },
                {
                    Type = "Catch Fuzz Bombs",
                    Amount = 2663
                },
                {
                    Type = "Catch Mythic Meteors",
                    Amount = 321
                },
                {
                    Type = "Defeat Monsters",
                    Amount = 21,
                    MonsterType = "Vicious Bee",
                    MonsterTypes = { "Vicious Bee", "Gifted Vicious Bee" }
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Tunnel Bear",
                    Amount = 4
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Stump Snail",
                    Amount = 2
                },
                {
                    Type = "Defeat Snowbear",
                    Amount = 18
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1000000000000
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Silver",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "BubbleBee",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Xmas2020Tracker",
                    Amount = 1
                } },
            Expiration = v274
        },
        Unready = {
            Say = { "🎵 I C U When youre.. when you\'re asleeping and 🎵 (?)", "I KNOW when you\';re, not asleep... you\'re awake", "🎵 And when you\'ve been bad or good. I know I know I know. 🎵", "So be good for the sake of.. just making the world how you\'d want it to be...", "(couhg)", "Annnyways.. I\'m not giving out my quest anymore.", "Just I\'m just here for the stragglers. The slowbies that already accepted my quest.", "I\'ll be gone next week.", "So uh, talk to me again next year I guess. Happy March..." }
        }
    };
    local v276 = {};
    local v277 = {};
    local v278 = {
        Text = "My Naughty List. Like, basically the names of every person whose been bad this year.",
        DelayPresses = 1
    };
    local u279 = nil;
    local u280 = nil;
    local u281 = "Naughty List";
    local u282 = 1;
    local u283 = nil;

    function v278.Cutscene() -- Line: 11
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

    v277[1], v277[2], v277[3], v277[4], v277[5], v277[6], v277[7], v277[8], v277[9], v277[10], v277[11], v277[12], v277[13], v277[14], v277[15], v277[16] = "(Bubble Bee Man is reading outloud to himself)", "Whose been Naughty and whose been Nice", "That\'s the purpose of this essay on this scroll. Or rather..", "Not so much an essay, but a list of...", "...", "Can I help you?", "UHh.. Sorry... I\'m a busy/ a little bit busy working on something.", "Doesn\'t Bee Bear have some quests for you?", "What? You finished them already??", "Uhh, that was fast. Beesmas isn\'t even here yet OH Wait it\'s like February", "I guess... wow... I\'m really behind.", "Look, I know this is technically cheating, but could you help me finish this?", v278, "(cough) ALOt of names. You just, you just pick a person, or a bee... whatever", "Then you REALLY look at them. Like, you see EVERYTHING you see it all", "You spy on them when they\'re boosting. And you watch them AFK for hours and hours.";
    v277[17], v277[18], v277[19], v277[20], v277[21], v277[22], v277[23], v277[24], v277[25], v277[26], v277[27] = "And you check, like, their social media.", "SOmetimes I bribe their bees to tell me what their beekeeper does when they think nobodys looking.", "But it gets harder every year, cause, like... Bee Bear tells everyone I\'m always watching.", "And then people sort of just always act like someone is watching them at all times.", "Like... an eye of Sauron type situation...", "Or like, Big Brother, sort of. More of an... internalized panopticon of sorts.", "And it\'s like: come on guys - I know you\'re being naughty. You can\'t hide from me.", "But they sort of can. And that\'s why this list is taking so long.", {
    Text = "We need to.. classify EVERYONE as naughty or nice.",
    EndCutscene = true
}, "Have they been a Sainte 😇? Or a Grunch 👿?", "ERr.. so while you just go figure that out, I\'ll uh keep working on the intro.";
    v276.Say = v277;
    v275.Start = v276;
    v275.Ongoing = {
        Say = { "Theres too many people...", "Theres way too many... All naiughty..." }
    };
    local v285 = {};
    local v286 = {};
    local v287 = {
        Text = "Welp, I guess let\'s just write them ALL down",
        DelayPresses = 1
    };
    local u288 = nil;
    local u289 = nil;
    local u290 = "Naughty List";
    local u291 = nil;
    local u292 = nil;

    function v287.Cutscene() -- Line: 11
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

    function v287.Action() -- Line: 3514
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateAnticipation("BBM\'s Naughty List");
    end;

    v286[1], v286[2], v286[3], v286[4], v286[5], v286[6], v286[7], v286[8], v286[9], v286[10], v286[11], v286[12], v286[13], v286[14], v286[15] = "Uhh, are you serious?", "Yiu mean to tell me that everyone, like... 100% of the population has been naughty?", "Yeah, that makes sense. A bunch of grunches. That\'s all we are.", v287, "Don\'t worry, uh... I\'m magic so it\'ll only take a second.", "...(scribble scribble)...", {
    Text = "OK that\'s good enough.",

    Action = function() -- Line: 3523, Name: Action
        -- upvalues: BeesmasDecorations2020 (ref)
        BeesmasDecorations2020.AnimateCompletion("BBM\'s Naughty List");
    end
}, "Now that we\'ve got their names, you can  punish them using the Naughty List every 8 hours.", "You\'ll just have to try it to see what it does. Because I\'m over this.", {
    Text = "Whose idea was it to drag out Beesmas into February anyways?",
    EndCutscene = true
}, "Like, I\'m sort of the boss of Beesmas, and even I\'m sick of it.", "Bee Bear\'s the one who won\'t let it go. He\'s... he has a problem.", "Besmas Beesmas is special to me too, but like, too much of a good thing, you know", "But whatever? Merry Beesmas.", "Keep beliving in me and, uh... don\'t you dare be naughty next year.";
    v285.Say = v286;
    v275.Finish = v285;
    p273:AddEvent(v275);
end;

return v1;