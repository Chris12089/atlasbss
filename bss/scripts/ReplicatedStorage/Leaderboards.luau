-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {};
v1.BoardDefs = u2;
v1.UniversalVersion = 1;

local function _getRealPollenByTag(p3, p4, p5) -- Line: 11
    -- upvalues: _getRealPollenByTag (copy)
    if not p3.Totals.Pollen.ByTag then
        return nil;
    end;

    local v6 = p3.Totals.Pollen.ByTag[p4];

    if not v6 then
        return nil;
    end;

    if p3.Totals.ChallengePollen then
        local v7 = p3.Totals.ChallengePollen.ByTag[p4];

        if v7 then
            v6 = v6 - v7;
        end;
    end;

    if p5 then
        local v8 = _getRealPollenByTag(p3, p5);

        if v8 then
            v6 = v6 - v8;
        end;
    end;

    return v6;
end;

local function _scoreBigNumToText(p9) -- Line: 38
    if p9 <= 1000000 then
        return require(game.ReplicatedStorage.NumberCommas)(p9);
    end;

    return require(game.ReplicatedStorage.Utils.MoneyLib).ToStringLeaderboard(p9, 5);
end;

u2.Honey = {
    Title = "Top Honeymakers",
    PlayerSaveCooldown = 180,
    Intervals = { "All-Time", "Daily", "Monthly" },
    UpdatePriorities = {
        ["All-Time"] = 100,
        Hourly = 101,
        Daily = 99,
        Weekly = 50,
        Monthly = 49
    },
    MinScores = {
        ["All-Time"] = 100000000,
        Hourly = 500000,
        Daily = 100000000,
        Weekly = 100000000,
        Monthly = 100000000
    },
    Rewards = {
        Daily = {
            Ranks = 25,
            Top100Tickets = 100,
            Item = {
                Category = "Sticker",
                Amount = 1,
                Type = { "Left Gold Swirl Fleuron", "Right Gold Swirl Fleuron" }
            }
        }
    },

    Calculation = function(p10, p11, p12) -- Line: 113, Name: Calculation
        local Honey = p10.Totals.Honey;
        local ChallengeHoney = p10.Totals.ChallengeHoney;

        if ChallengeHoney then
            Honey = Honey - ChallengeHoney;
        end;

        return Honey;
    end,

    ScoreToDisplayedValue = _scoreBigNumToText
};
u2.Goo = {
    Title = "Top Gummy Soldiers",
    GuiResolution = "Low",
    UpdatePriority = 40,
    PlayerSaveCooldown = 180,
    Intervals = { "All-Time", "Daily" },
    MinScores = {
        ["All-Time"] = 100000000,
        Daily = 100000000,
        Weekly = 100000000,
        Monthly = 100000000
    },

    Calculation = function(p13) -- Line: 152, Name: Calculation
        local All = p13.Totals.Goo.All;

        if p13.Totals.ChallengeGoo then
            local All2 = p13.Totals.ChallengeGoo.All;

            if All2 then
                All = All - All2;
            end;
        end;

        return All;
    end,

    Rewards = {
        Daily = {
            Ranks = 1,
            Top100Tickets = 50,
            MinScore = 100000000,
            Item = {
                Category = "Sticker",
                Type = "Glowering Gummy Bear",
                Amount = 1
            }
        }
    },
    ScoreToDisplayedValue = _scoreBigNumToText
};

local function pushPollenColorBoard(u14) -- Line: 178
    -- upvalues: _scoreBigNumToText (copy), u2 (copy)
    local v17 = {
        GuiLightInfluence = 0.25,
        PlayerSaveCooldown = 180,
        GuiResolution = "Low",
        Title = "Top " .. u14 .. " Pollen Collectors",
        Intervals = { "All-Time", "Daily" },
        UpdatePriorities = {
            ["All-Time"] = 80,
            Daily = 70,
            Weekly = 50,
            Monthly = 40
        },
        MinScores = {
            ["All-Time"] = 100000000,
            Daily = 100000000,
            Weekly = 100000000,
            Monthly = 100000000
        },

        Calculation = function(p15) -- Line: 212, Name: Calculation
            -- upvalues: u14 (copy)
            local v16 = p15.Totals.Pollen.Colors[u14];

            if p15.Totals.ChallengePollen then
                v16 = v16 - p15.Totals.ChallengePollen.Colors[u14];
            end;

            return v16;
        end,

        ScoreToDisplayedValue = _scoreBigNumToText
    };
    u2[u14 .. "Pollen"] = v17;

    if u14 == "Blue" then
        v17.Rewards = {
            Daily = {
                Ranks = 25,
                Top100Tickets = 25,
                MinScore = 1000000000000,
                Item = {
                    Category = "Sticker",
                    Amount = 1,
                    Type = { "Left Shining Diamond Fleuron", "Right Shining Diamond Fleuron" }
                }
            }
        };

        return;
    end;

    if u14 == "Red" then
        v17.Rewards = {
            Daily = {
                Ranks = 25,
                Top100Tickets = 25,
                MinScore = 1000000000000,
                Item = {
                    Category = "Sticker",
                    Amount = 1,
                    Type = { "Left Mythic Gem Fleuron", "Right Mythic Gem Fleuron" }
                }
            }
        };

        return;
    end;

    v17.Rewards = {
        Daily = {
            Ranks = 10,
            Top100Tickets = 25,
            MinScore = 1000000000000,
            Item = {
                Category = "Sticker",
                Amount = 1,
                Type = { "Basic White Hive Skin" }
            }
        }
    };
end;

pushPollenColorBoard("Red");
pushPollenColorBoard("White");
pushPollenColorBoard("Blue");
local u18 = {
    ["Ant Field"] = true,
    ["Mixed Brick Field"] = true,
    ["Red Brick Field"] = true,
    ["White Brick Field"] = true,
    ["Blue Brick Field"] = true
};
local Zones = require(game.ReplicatedStorage.LocalFlowerTools).GetZones();

local function pushPollenZoneBoard(u19) -- Line: 272
    -- upvalues: u18 (copy), u2 (copy), _scoreBigNumToText (copy)
    if u18[u19] then
        return;
    end;

    u2[u19 .. " Pollen"] = {
        PlayerSaveCooldown = 180,
        GuiResolution = "Low",
        UpdatePriority = 20,
        Title = "Top " .. u19 .. " Collectors",
        MinScores = {
            ["All-Time"] = 100000000,
            Daily = 10000000,
            Weekly = 100000000,
            Monthly = 100000000
        },
        Rewards = {
            Daily = {
                Ranks = 25,
                Top100Tickets = 25,
                MinScore = 1000000000000,
                Item = {
                    Category = "Sticker",
                    Amount = 1,
                    Type = u19 .. " Stamp"
                }
            }
        },
        Intervals = { "All-Time", "Daily" },

        Calculation = function(p20) -- Line: 319, Name: Calculation
            -- upvalues: u19 (copy)
            local v21 = p20.Totals.Pollen.Zones[u19];

            if not v21 then
                return nil;
            end;

            if p20.Totals.ChallengePollen then
                local v22 = p20.Totals.ChallengePollen.Zones[u19];

                if v22 then
                    v21 = v21 - v22;
                end;
            end;

            return v21;
        end,

        ScoreToDisplayedValue = _scoreBigNumToText
    };
end;

for i, _ in pairs(Zones) do
    pushPollenZoneBoard(i);
end;

local function pushPollenTagBoard(u23, p24, u25) -- Line: 348
    -- upvalues: _getRealPollenByTag (copy), _scoreBigNumToText (copy), u2 (copy)
    local v27 = {
        PlayerSaveCooldown = 300,
        GuiResolution = "Low",
        UpdatePriority = 6,
        Title = "Top " .. u23 .. " Pollen Collectors",
        Intervals = { "Daily" },
        MinScores = {
            ["All-Time"] = 10000000,
            Daily = 10000000,
            Weekly = 10000000,
            Monthly = 10000000
        },

        Calculation = function(p26) -- Line: 365, Name: Calculation
            -- upvalues: _getRealPollenByTag (ref), u23 (copy), u25 (copy)
            return _getRealPollenByTag(p26, u23, u25);
        end,

        ScoreToDisplayedValue = _scoreBigNumToText
    };
    u2[u23 .. " Pollen"] = v27;

    if p24 then
        v27.Rewards = {
            Daily = p24
        };
    end;
end;

pushPollenTagBoard(
    "Rare Bee",
    {
        Ranks = 25,
        UnfoundMinScore = 1000000000000,
        Top100Tickets = 25,
        Item = {
            Category = "Eggs",
            Type = "GiftedMythic",
            Amount = 1
        }
    }
);
pushPollenTagBoard(
    "Epic Bee",
    {
        Ranks = 25,
        UnfoundMinScore = 1000000000000,
        Top100Tickets = 25,
        Item = {
            Category = "Eggs",
            Type = "GiftedGold",
            Amount = 1
        }
    },
    "Summoned Epic Bee"
);
pushPollenTagBoard(
    "Legendary Bee",
    {
        Ranks = 25,
        UnfoundMinScore = 1000000000000,
        Top100Tickets = 25,
        Item = {
            Category = "Eggs",
            Type = "GiftedSilver",
            Amount = 1
        }
    }
);
pushPollenTagBoard(
    "Mythic Bee",
    {
        Ranks = 5,
        UnfoundMinScore = 1000000000000,
        Top100Tickets = 25,
        Item = {
            Category = "Sticker",
            Type = "Mythic M",
            Amount = 1
        }
    }
);
pushPollenTagBoard(
    "Common Bee",
    {
        Ranks = 5,
        Top100Tickets = 50,
        UnfoundMinScore = 1000000000000,
        Item = {
            Category = "Sticker",
            Type = "Round Basic Bee",
            Amount = 1
        }
    }
);
pushPollenTagBoard(
    "Buzz Bomb",
    {
        Ranks = 10,
        Top100Tickets = 25,
        UnfoundMinScore = 1000000000000,
        Item = {
            Category = "Sticker",
            Type = "Basic Black Hive Skin",
            Amount = 1
        }
    }
);

local function pushDailyTotalsBoard(p28, p29, p30, u31, p32) -- Line: 435
    -- upvalues: u2 (copy)
    local v35 = {
        PlayerSaveCooldown = 300,
        GuiResolution = "Low",
        UpdatePriority = 4,
        Title = p29,
        Intervals = { "Daily" },
        MinScores = {
            ["All-Time"] = p30,
            Daily = p30,
            Weekly = p30,
            Monthly = p30
        },

        Calculation = function(p33) -- Line: 451, Name: Calculation
            -- upvalues: u31 (copy)
            return require(game.ReplicatedStorage.StatTools).GetTotal(p33, u31);
        end,

        ScoreToDisplayedValue = function(p34) -- Line: 456, Name: ScoreToDisplayedValue
            return require(game.ReplicatedStorage.NumberCommas)(p34);
        end
    };
    u2[p28] = v35;

    if p32 then
        v35.Rewards = {
            Daily = p32
        };
    end;
end;

pushDailyTotalsBoard(
    "Haste Tokens",
    "Top Haste Token Collectors",
    50,
    { "Collectibles", "Haste" },
    {
        Ranks = 25,
        Top100Tickets = 50,
        Item = {
            Category = "Sticker",
            Type = "Basic Pink Hive Skin",
            Amount = 1
        }
    }
);
pushDailyTotalsBoard(
    "Sprout Tokens",
    "Top Sprout Token Collectors",
    50,
    { "Collectibles", "Sprout" },
    {
        Ranks = 25,
        Top100Tickets = 50,
        Item = {
            Category = "Sticker",
            Type = "Basic Green Hive Skin",
            Amount = 1
        }
    }
);
pushDailyTotalsBoard(
    "HoneyGift",
    "Top Honey Gift Receivers",
    50,
    { "Collectibles", "Honey Gift" },
    {
        Ranks = 25,
        Top100Tickets = 50,
        Item = {
            Category = "Eggs",
            Type = "GiftedDiamond",
            Amount = 1
        }
    }
);
pushDailyTotalsBoard(
    "WindyBeeTokens",
    "Top Wild Windy Token Collectors",
    50,
    { "Collectibles", "Windy Bee" },
    {
        Ranks = 10,
        Top100Tickets = 50,
        Item = {
            Category = "Sticker",
            Type = "Tornado",
            Amount = 1
        }
    }
);
pushDailyTotalsBoard(
    "AphidExterminators",
    "Top Aphid Exterminators",
    5,
    { "AphidsDefeated" },
    {
        Ranks = 5,
        Top100Tickets = 50,
        Item = {
            Category = "Sticker",
            Type = "Wavy Cyan Hive Skin",
            Amount = 1
        }
    }
);
pushDailyTotalsBoard(
    "FirefliesChased",
    "Top Firefly Chasers",
    25,
    { "Happenings", "ChasedFireflies" },
    {
        Ranks = 25,
        Top100Tickets = 50,
        Item = {
            Category = "Sticker",
            Type = "Glowing Smile",
            Amount = 1
        }
    }
);
pushDailyTotalsBoard(
    "MemoryMatch",
    "Top Memory Matchers",
    5,
    { "MemoryMatchPairs" },
    {
        Ranks = 25,
        Top100Tickets = 50,
        Item = {
            Category = "Eggs",
            Type = "Mythic",
            Amount = 1
        }
    }
);
u2.Nectar = {
    Title = "Top Nectar Collectors",
    MinScore = 1000,
    PlayerSaveCooldown = 300,
    GuiResolution = "Low",
    UpdatePriority = 4,
    Intervals = { "All-Time", "Daily" },
    MinScores = {
        ["All-Time"] = 1000000,
        Daily = 1000,
        Weekly = 1000,
        Monthly = 1000
    },
    Rewards = {
        Daily = {
            Ranks = 5,
            MinScore = 10000,
            Top100Tickets = 25,
            Item = {
                Category = "Sticker",
                Type = "Dapper From Above",
                Amount = 1
            }
        }
    },

    Calculation = function(p36) -- Line: 557, Name: Calculation
        return require(game.ReplicatedStorage.StatTools).GetTotal(p36, { "Nectar", "All" });
    end,

    ScoreToDisplayedValue = function(p37) -- Line: 562, Name: ScoreToDisplayedValue
        return require(game.ReplicatedStorage.ReadableTimeString)(p37, true, true);
    end
};
u2.BattlePoints = {
    Title = "Top Battlers (Most Battle Points)",
    MinScore = 100000,
    GuiResolution = "Low",
    UpdatePriority = 30,
    Intervals = { "All-Time" },

    Calculation = function(p38) -- Line: 581, Name: Calculation
        return require(game.ReplicatedStorage.MonsterTypes).CalculateBattlePoints(p38);
    end
};

if game.ReplicatedFirst.IsBeesmas.Value then
    u2.Snowbear = {
        Title = "Highest Snowbear Level",
        MinScore = 2,
        GuiResolution = "Low",
        UpdatePriority = 31,
        Intervals = { "All-Time" },

        Calculation = function(p39) -- Line: 595, Name: Calculation
            local Snowbear = p39.Totals.Kills.Snowbear;

            if Snowbear then
                return Snowbear + 1;
            end;

            return nil;
        end
    };
    u2.RoboCake = {
        Title = "Highest Robo Party Cake Rank",
        MinScore = 1,
        GuiResolution = "Low",
        UpdatePriority = 21,
        Intervals = { "All-Time" },

        Calculation = function(p40) -- Line: 608, Name: Calculation
            if not p40.MiscInfo.RoboInvasions then
                return nil;
            end;

            local RoboPartyInvasion = p40.MiscInfo.RoboInvasions.RoboPartyInvasion;

            if RoboPartyInvasion then
                return RoboPartyInvasion.MaxRank or nil;
            end;

            return nil;
        end
    };
end;

u2.StickerStack = {
    Title = "Tallest Sticker Stack",
    MinScore = 1,
    UpdatePriority = 34,
    Intervals = { "All-Time" },

    Calculation = function(p41) -- Line: 625, Name: Calculation
        return #require(game.ReplicatedStorage.StickerStack).GetStackData(p41).IDs;
    end
};
u2.AntChallenge = {
    Title = "Top Ant Exterminators",
    GuiResolution = "Low",
    UpdatePriority = 33,
    Intervals = { "All-Time", "Daily" },
    Rewards = {
        Daily = {
            Ranks = 25,
            Top100Tickets = 0,
            Top100TicketVoucher = true,
            MinScore = 100,
            Item = {
                Category = "Sticker",
                Type = "Ant Field Stamp",
                Amount = 1
            }
        }
    },
    MinScores = {
        ["All-Time"] = 10,
        Hourly = 10,
        Daily = 10,
        Weekly = 10,
        Monthly = 10
    },

    Calculation = function(p42, p43, p44) -- Line: 678, Name: Calculation
        return require(game.ReplicatedStorage.ChallengeTools).GetScore(p42, "AntChallenge", p43, p44), true;
    end
};
u2.StickBug = {
    Title = "Top Stick Bug Fighters",
    GuiResolution = "Low",
    UpdatePriority = 32,
    Intervals = { "All-Time", "Daily" },
    Versions = {
        ["All-Time"] = 3
    },
    Rewards = {
        Daily = {
            Ranks = 5,
            MinScore = 500000,
            Top100Tickets = 0,
            Top100TicketVoucher = true,
            Item = {
                Category = "Sticker",
                Type = "Stick Cub Skin",
                Amount = 1
            }
        }
    },
    MinScores = {
        ["All-Time"] = 1000000,
        Daily = 1000,
        Weekly = 1000,
        Monthly = 1000
    },

    Calculation = function(p45, p46, p47) -- Line: 725, Name: Calculation
        return require(game.ReplicatedStorage.ChallengeTools).GetScore(p45, "StickBug", p46, p47), true;
    end
};
u2.DmgToAPuffshroom = {
    Title = "Top Damage to A Single Puffshroom",
    GuiResolution = "SuperLow",
    UpdatePriority = 1,
    Intervals = { "All-Time", "Daily" },
    MinScores = {
        ["All-Time"] = 1000000,
        Daily = 100000,
        Weekly = 100000,
        Monthly = 100000
    },
    Rewards = {
        Daily = {
            Ranks = 10,
            Top100Tickets = 0,
            Top100TicketVoucher = true,
            MinScore = 1000000,
            Item = {
                Category = "Sticker",
                Type = "Black Truffle Mushroom",
                Amount = 1
            }
        }
    },

    Calculation = function(p48, p49, p50) -- Line: 758, Name: Calculation
        return require(game.ReplicatedStorage.ChallengeTools).GetScore(p48, "DmgToAPuffshroom", p49, p50), true;
    end
};
u2.CoconutCrab = {
    Title = "Fastest Crab Slayers",
    MinScore = 1000,
    GuiResolution = "SuperLow",
    UpdatePriority = 29,
    Intervals = { "All-Time", "Daily" },
    Versions = {
        ["All-Time"] = 3
    },
    Rewards = {
        Daily = {
            Ranks = 5,
            Top100Tickets = 25,
            MinScore = 1000,
            Item = {
                Category = "Sticker",
                Type = "Cyan Hilted Sword",
                Amount = 1
            }
        }
    },

    Calculation = function(p51, p52, p53) -- Line: 787, Name: Calculation
        local Score = require(game.ReplicatedStorage.ChallengeTools).GetScore(p51, "CoconutCrab", p52, p53, true);

        if Score > 300 then
            return nil;
        end;

        return math.floor((3600 - Score) * 100000 + 0.5), true;
    end,

    ScoreToDisplayedValue = function(p54) -- Line: 800, Name: ScoreToDisplayedValue
        if not p54 or p54 <= 0 then
            return "";
        end;

        return require(game.ReplicatedStorage.Utils.DecimalShorten)(3600 - p54 / 100000, 8) .. " Seconds";
    end
};
u2.RoboBear = {
    Title = "Top Robo Bear Challenge Scores",
    MinScore = 5,
    GuiResolution = "Low",
    UpdatePriority = 28,
    Intervals = { "All-Time", "Daily" },
    Rewards = {
        Daily = {
            Ranks = 5,
            Top100Tickets = 0,
            Top100TicketVoucher = true,
            MinScore = 100000,
            Item = {
                Category = "Sticker",
                Type = "Robo Cub Skin",
                Amount = 1
            }
        }
    },

    Calculation = function(p55, p56, p57) -- Line: 835, Name: Calculation
        return require(game.ReplicatedStorage.ChallengeTools).GetScore(p55, "RoboBear", p56, p57), true;
    end
};
u2.RetroSwarm = {
    Title = "Top Retro Swarm Hive Defenders",
    MinScore = 10000,
    GuiResolution = "Low",
    UpdatePriority = 28,
    Intervals = { "All-Time", "Daily" },
    Versions = {
        ["All-Time"] = 4
    },
    Rewards = {
        Daily = {
            Ranks = 25,
            Top100Tickets = 0,
            Top100TicketVoucher = true,
            MinScore = 10000,
            Item = {
                Category = "Eggs",
                Type = "Turpentine",
                Amount = 1
            }
        }
    },

    Calculation = function(p58, p59, p60) -- Line: 884, Name: Calculation
        return require(game.ReplicatedStorage.ChallengeTools).GetScore(p58, "RetroSwarm", p59, p60), true;
    end
};
local v61 = 2;

if game:GetService("RunService"):IsServer() then
    local success, result = pcall(function() -- Line: 909
        return require(game.ServerStorage.ServerFileVersion);
    end);
    v61 = success and (type(result) == "number" and result >= 37) and 3 or v61;
end;

u2.RoboCakeRank = {
    Title = "Highest Robo Party Cake Rank",
    MinScore = 1,
    GuiResolution = "Low",
    UpdatePriority = 28,
    Intervals = { "All-Time" },
    Versions = {
        ["All-Time"] = v61
    },

    Calculation = function(p62, p63, p64) -- Line: 928, Name: Calculation
        if not p62.MiscInfo.RoboInvasions then
            return nil;
        end;

        local RoboPartyInvasion = p62.MiscInfo.RoboInvasions.RoboPartyInvasion;

        if RoboPartyInvasion then
            return RoboPartyInvasion.MaxRank or nil;
        end;

        return nil;
    end
};
u2.SnowbearKills = {
    Title = "Highest Snowbear Level",
    MinScore = 2,
    GuiResolution = "Low",
    UpdatePriority = 28,
    Intervals = { "All-Time" },
    Versions = {
        ["All-Time"] = v61
    },

    Calculation = function(p65, p66, p67) -- Line: 951, Name: Calculation
        local Snowbear = p65.Totals.Kills.Snowbear;

        if Snowbear then
            return Snowbear + 1;
        end;

        return nil;
    end
};
u2.RosebudBrambles = {
    Title = "Top Rosebud Defenders",
    GuiResolution = "Low",
    UpdatePriority = 27,
    Intervals = { "All-Time", "Daily" },
    Rewards = {
        Daily = {
            Ranks = 100,
            Top100Tickets = 0,
            MinScore = 100,
            Item = {
                Category = "Sticker",
                Type = "Ticket Voucher",
                Amount = 1
            }
        }
    },
    MinScores = {
        ["All-Time"] = 100,
        Daily = 100,
        Weekly = 100,
        Monthly = 100
    },

    Calculation = function(p68, p69, p70) -- Line: 999, Name: Calculation
        return require(game.ReplicatedStorage.ChallengeTools).GetScore(p68, "RosebudBrambles", p69, p70), true;
    end
};
u2.SunflowerBeams = {
    Title = "Top Sunflower Beam Busters",
    GuiResolution = "Low",
    UpdatePriority = 27,
    Intervals = { "All-Time", "Daily" },
    Rewards = {
        Daily = {
            Ranks = 100,
            Top100Tickets = 0,
            MinScore = 10000,
            Item = {
                Category = "Sticker",
                Type = "Ticket Voucher",
                Amount = 1
            }
        }
    },
    MinScores = {
        ["All-Time"] = 10000,
        Daily = 10000,
        Weekly = 10000,
        Monthly = 10000
    },

    Calculation = function(p71, p72, p73) -- Line: 1030, Name: Calculation
        return require(game.ReplicatedStorage.ChallengeTools).GetScore(p71, "SunflowerBeams", p72, p73), true;
    end
};
u2.RileyQuests = {
    Title = "Top Riley Bee Helpers",
    MinScore = 1,
    GuiResolution = "SuperLow",
    UpdatePriority = 23,
    Intervals = { "All-Time" },

    Calculation = function(p74) -- Line: 1048, Name: Calculation
        local QuestPoolCounts = p74.Totals.QuestPoolCounts;

        if QuestPoolCounts then
            return QuestPoolCounts["Riley Bee"];
        end;

        return nil;
    end
};
u2.BuckoQuests = {
    Title = "Top Bucko Bee Helpers",
    MinScore = 1,
    GuiResolution = "SuperLow",
    GuiLightInfluence = 0.25,
    UpdatePriority = 23,
    Intervals = { "All-Time" },

    Calculation = function(p75) -- Line: 1062, Name: Calculation
        local QuestPoolCounts = p75.Totals.QuestPoolCounts;

        if QuestPoolCounts then
            return QuestPoolCounts["Bucko Bee"];
        end;

        return nil;
    end
};
u2.BrownBearQuests = {
    Title = "Top Brown Bear Helpers",
    MinScore = 1,
    GuiResolution = "SuperLow",
    GuiLightInfluence = 0.25,
    UpdatePriority = 23,
    Intervals = { "All-Time" },

    Calculation = function(p76) -- Line: 1077, Name: Calculation
        local QuestPoolCounts = p76.Totals.QuestPoolCounts;

        if QuestPoolCounts then
            return QuestPoolCounts["Brown Bear 2"];
        end;

        return nil;
    end
};
u2.PolarBearQuests = {
    Title = "Top Polar Bear Helpers",
    MinScore = 1,
    GuiResolution = "SuperLow",
    GuiLightInfluence = 0.25,
    UpdatePriority = 22,
    Intervals = { "All-Time" },

    Calculation = function(p77) -- Line: 1091, Name: Calculation
        local QuestPoolCounts = p77.Totals.QuestPoolCounts;

        if QuestPoolCounts then
            return QuestPoolCounts["Polar Bear"];
        end;

        return nil;
    end
};
u2.HoneyBeeQuests = {
    Title = "Top Honey Bee Helpers",
    MinScore = 1,
    GuiResolution = "SuperLow",
    GuiLightInfluence = 0.25,
    UpdatePriority = 22,
    Intervals = { "All-Time" },

    Calculation = function(p78) -- Line: 1105, Name: Calculation
        local QuestPoolCounts = p78.Totals.QuestPoolCounts;

        if QuestPoolCounts then
            return QuestPoolCounts["Honey Bee"];
        end;

        return nil;
    end
};
u2.StickerSeekerQuests = {
    Title = "Top Sticker-Seekers",
    MinScore = 1,
    HiveHub = true,
    GuiLightInfluence = 0.25,
    UpdatePriority = 23,
    Intervals = { "All-Time" },

    Calculation = function(p79) -- Line: 1119, Name: Calculation
        local QuestPoolCounts = p79.Totals.QuestPoolCounts;

        if QuestPoolCounts then
            return QuestPoolCounts["Sticker-Seeker"];
        end;

        return nil;
    end
};

for i, v in pairs(u2) do
    v.Name = i;
end;

v1.GuiArrangement = {
    { "Honey", "All-Time" },
    { "Honey", "Monthly" },
    { "Honey", "Daily" },
    { "Goo", "All-Time" },
    { "Goo", "Daily" },
    { "Nectar", "All-Time" },
    { "Nectar", "Daily" },
    { "WhitePollen", "All-Time" },
    { "WhitePollen", "Daily" },
    { "RedPollen", "All-Time" },
    { "RedPollen", "Daily" },
    { "BluePollen", "All-Time" },
    { "BluePollen", "Daily" },
    { "BrownBearQuests", "All-Time" },
    { "PolarBearQuests", "All-Time" },
    { "RileyQuests", "All-Time" },
    { "BuckoQuests", "All-Time" },
    { "HoneyBeeQuests", "All-Time" },
    { "StickerSeekerQuests", "All-Time" },
    { "StickerStack", "All-Time" },
    { "BattlePoints", "All-Time" },
    { "AntChallenge", "All-Time" },
    { "AntChallenge", "Daily" },
    { "StickBug", "All-Time" },
    { "StickBug", "Daily" },
    { "RoboBear", "All-Time" },
    { "RoboBear", "Daily" },
    { "RetroSwarm", "All-Time" },
    { "RetroSwarm", "Daily" },
    { "DmgToAPuffshroom", "All-Time" },
    { "DmgToAPuffshroom", "Daily" },
    { "CoconutCrab", "All-Time" },
    { "CoconutCrab", "Daily" },
    { "RosebudBrambles", "All-Time" },
    { "RosebudBrambles", "Daily" },
    { "SunflowerBeams", "All-Time" },
    { "SunflowerBeams", "Daily" },
    { "Sunflower Field Pollen", "Daily" },
    { "Dandelion Field Pollen", "Daily" },
    { "Mushroom Field Pollen", "Daily" },
    { "Blue Flower Field Pollen", "Daily" },
    { "Clover Field Pollen", "Daily" },
    { "Strawberry Field Pollen", "Daily" },
    { "Spider Field Pollen", "Daily" },
    { "Bamboo Field Pollen", "Daily" },
    { "Pineapple Patch Pollen", "Daily" },
    { "Stump Field Pollen", "Daily" },
    { "Cactus Field Pollen", "Daily" },
    { "Pumpkin Patch Pollen", "Daily" },
    { "Pine Tree Forest Pollen", "Daily" },
    { "Rose Field Pollen", "Daily" },
    { "Hub Field Pollen", "Daily" },
    { "Mountain Top Field Pollen", "Daily" },
    { "Pepper Patch Pollen", "Daily" },
    { "Coconut Field Pollen", "Daily" },
    { "Common Bee Pollen", "Daily" },
    { "Rare Bee Pollen", "Daily" },
    { "Epic Bee Pollen", "Daily" },
    { "Legendary Bee Pollen", "Daily" },
    { "Mythic Bee Pollen", "Daily" },
    { "Buzz Bomb Pollen", "Daily" },
    { "Haste Tokens", "Daily" },
    { "Sprout Tokens", "Daily" },
    { "HoneyGift", "Daily" },
    { "WindyBeeTokens", "Daily" },
    { "AphidExterminators", "Daily" },
    { "MemoryMatch", "Daily" },
    { "FirefliesChased", "Daily" }
};

return v1;