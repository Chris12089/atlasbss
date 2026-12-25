-- Decompiled with Potassium's decompiler.

local u1 = { "Common", "Rare", "Epic", "Legendary", "Mythic", "Event" };
local u2 = {};
local u3 = {};

for _, v in ipairs(u1) do
    u2[v] = script:FindFirstChild("Color" .. v).Value;
end;

local u4 = {
    None = Color3.fromRGB(230, 235, 238),
    Red = Color3.fromRGB(234, 75, 71),
    Blue = Color3.fromRGB(91, 159, 237)
};
local u5 = { "None", "Red", "Blue" };

local function rgb(p6, p7, p8) -- Line: 40
    return Color3.fromRGB(p6, p7, p8);
end;

local v9 = {
    Black = Color3.fromRGB(27, 42, 53),
    Yellow = Color3.fromRGB(229, 207, 56),
    Grey = Color3.fromRGB(159, 159, 159),
    White = Color3.fromRGB(241, 241, 241),
    LionOrange = Color3.fromRGB(229, 178, 56),
    TabbyOrange = Color3.fromRGB(249, 157, 39),
    TabbyBrown = Color3.fromRGB(100, 73, 38),
    RagePeach = Color3.fromRGB(231, 167, 105),
    Maroon = Color3.fromRGB(157, 41, 22),
    Blue = Color3.fromRGB(59, 142, 209),
    Red = Color3.fromRGB(243, 73, 45),
    DarkBlue = Color3.fromRGB(59, 94, 157),
    LightBlue = Color3.fromRGB(175, 215, 246),
    Green = Color3.fromRGB(50, 190, 78),
    Teal = Color3.fromRGB(33, 255, 172),
    Pink = Color3.fromRGB(242, 129, 255),
    BabyBlue = Color3.fromRGB(136, 220, 232),
    BearBrown = Color3.fromRGB(160, 95, 53)
};
local u10 = {};

function u3.GetSpecialDiscoveryTypes() -- Line: 68
    -- upvalues: u10 (copy)
    return u10;
end;

local Description = require(game.ReplicatedStorage.FlameReference).Description;
local v11 = {
    ["Gathering Bubbles"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Gathering Bubbles ]</font></stroke>\n35% chance (50% if Gifted) to spawn a Bubble when gathering. If any player touches it, it pops, collecting [4 Red / 6 White / 8 Blue] pollen (+5% per bee\'s level, +15% per Gifted Blue Bee type in your hive) from 29 nearby flowers and causing them to replenish.",
    ["Gathering Bubbles+"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Gathering Bubbles+ ]</font></stroke>\n65% chance (85% if Gifted) to spawn a Bubble when gathering. If any player touches it, it pops, collecting [4 Red / 6 White / 8 Blue] pollen (+5% per bee\'s level, +15% per Gifted Blue Bee type in your hive) from 29 nearby flowers and causing them to replenish.",
    ["Gathering Flames"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">" .. "[ Passive: Gathering Flames ]" .. "</font></stroke>" .. "\n35% chance (50% if Gifted) to spawn a Flame when gathering. " .. Description,
    ["Gathering Flames+"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">" .. "[ Passive: Gathering Flames+ ]" .. "</font></stroke>" .. "\n65% chance (85% if Gifted) to spawn a Flame when gathering. " .. Description,
    ["Steam Engine"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Steam Engine ]</font></stroke>\nThis bee\'s movespeed and gather speed dramatically increase by up to 100% with Flame Heat.",
    ["Fuzzy Coat"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Fuzzy Coat ]</font></stroke>\nThis bee may pollinate up to 5 nearby flowers (9 if Gifted) every time it gathers. Pollinated flowers are temporarily upgraded to grant and store more pollen and grow faster. Lower tier flowers have a higher chance of being pollinated.",
    ["Balloon Enthusiast"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Balloon Enthusiast ]</font></stroke>\nWhen converting from Balloons, this bee has x3 convert amount. Additionally, this bee\'s base attack scales up to x3 with Balloon Blessing.",
    ["Shimmering Honey"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Shimmering Honey ]</font></stroke>\nWhen converting at the hive, this bee grants 25% bonus honey (+2.5% per lvl). This bonus is doubled if Gifted.",
    Sniper = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Sniper ]</font></stroke>\nIn battle, this bee uses slow long ranged shots that are more accurate and deal x2 damage. The accuracy is calculated as if the bee was 1 level higher (2 if Gifted), and it can never be below 5%. If the shot is a Critical Hit, the reload time after shots is reduced by half. If it\'s a Super-Crit, it\'s reduced by 75%.",
    ["Nectar Lover"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Nectar Lover ]</font></stroke>\nThis bee is twice as likely to sip Nectar from Planters. When it does, it gathers twice as much Nectar.",
    ["Drive Expansion"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Drive Expansion ]</font></stroke>\nUsing a Drive <stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\"> while this bee is active in Robo Bear\'s Challenge </font></stroke> permanently enhances the bee, increasing the Corruption of its abilities and granting it stats. Additionally, it Corrupts the field you\'re standing in by an amount proportional to the number of flowers that match the Drive\'s color (Glitched Drives corrupt all fields equally). The stats gained per Drive are:\n\n- Red Drive: +0.03 Attack\n- Blue Drive: +2 Convert Amount\n- White Drive: +0.25 Gather Amount\n- Glitched Drive: +0.05% Ability Rate\n\n• Every 10 Glitched Drive Enhancements also grants a Hive Bonus of 0.03% Ability Duplication Chance.\n\n• Digital Bee can be enhanced with up to 500 of each type of Drive. You can view the number of enhancements by clicking on Digital Bee\'s hive slot.\n\n• Upon maxing out with all 2000 Drives, Digital Bee gains +10 movespeed, and its Ability Duplication Chance Hive Bonus is increased by 0.5%.",
    ["Stinger Seeker"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Stinger Seeker ]</font></stroke>\nHaving this bee in your hive reduces the Ticket Cost of Stingers by 2 (3 if Gifted). Additionally, it increases the Stingers received from defeating Brambles and from the Rosebud by approximately 50% (100% if Gifted)."
};
local v12 = {
    GatherTime = 4,
    GatherAmount = 10,
    GatherRange = 16,
    HoneyProductionTime = 4,
    HoneyProductionAmount = 80,
    SleepTime = 15,
    Description = "An ordinary bee. Well rounded and hard working!",
    Rarity = "Common",
    FaceTexture = "rbxgameasset://Images/BeeFace1 (1)",
    AttackPower = 1,
    AttackMultiplier = 1,
    AttackDelay = 0.5,
    MaxEnergy = 20,
    Movespeed = 14,
    AbilityRate = 1,
    ColorType = "None",
    FaceColor = v9.White,
    Stripped = true,
    WhiteGatherBonus = 1,
    RedGatherBonus = 1,
    BlueGatherBonus = 1,
    CriticalChance = 0,
    SuperCritChance = 0,
    InstantConversion = 0,
    GatherBubbleChance = 0,
    GatherFlameSpireChance = 0,
    GatherPollinateChance = 0,
    PlanterVisitMultiplier = 1,
    PlanterNectarMultiplier = 1,
    PlanterGrowthMultiplier = 1,
    GatherPowers = {
        White = 10,
        Red = 10,
        Blue = 10
    },
    Tastes = {
        Fields = {
            Likes = { "Clover Field", "Sunflower Field", "Mountain Top Field" },
            Hates = { "Spider Field" }
        },
        Treats = {
            Likes = { "SunflowerSeed" }
        }
    },
    Bonuses = {},
    BonusesDesc = "",
    Abilities = { { "Inspire", 1 } },
    PassiveAbilityDescriptions = {},
    GiftedBonuses = {},
    GiftedPerk = nil,
    GiftedPerks = nil,
    GiftedPerkDesc = "x1.2 Pollen",
    HiveConvertBonusHoney = 0,
    HiveConvertBonusHoneyPerLvl = 0,
    BalloonConvertMul = 1,
    BalloonConvertBonusHoney = 0
};
local u13 = {
    Basic = {
        ID = 1,
        StripeColor = Color3.fromRGB(229, 207, 56),
        GiftedPerk = {
            Type = "PollenBonus",
            Value = 1.2,
            Op = "Mul"
        },
        Abilities = {}
    },
    Bomber = {
        Description = "This crafty bee makes bombs which collect pollen from all nearby flowers.",
        FaceTexture = "rbxgameasset://Images/BeeFaceBomber",
        ID = 2,
        Rarity = "Rare",
        BonusesDesc = "+10% Movespeed, +40 Convert Amount, +1 Attack",
        GiftedPerkDesc = "x1.1 Bomb Pollen",
        StripeColor = v9.Black,
        Bonuses = {
            Movespeed = {
                Mul = 1.1
            },
            HoneyProductionAmount = {
                Add = 40
            },
            AttackPower = {
                Add = 1
            }
        },
        GiftedPerk = {
            Type = "PollenBonus",
            Value = 1.1,
            Op = "Mul",
            Params = {
                Tag = "Bomb"
            }
        },
        Abilities = { { "Buzz Bomb", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Dandelion Field", "Cactus Field" },
                Hates = { "Pumpkin Patch" }
            },
            Treats = {
                Likes = { "SunflowerSeed" }
            }
        }
    },
    Rascal = {
        Description = "A mischevious bee who moves quick and hits hard. Keep an eye out on this one!",
        FaceTexture = "rbxgameasset://Images/rascal",
        Rarity = "Rare",
        ColorType = "Red",
        ID = 3,
        BonusesDesc = "+15% Movespeed, +2 Attack",
        GiftedPerkDesc = "x1.25 Red Bomb Pollen",
        FaceColor = v9.Red,
        StripeColor = v9.Red,
        Bonuses = {
            Movespeed = {
                Mul = 1.15
            },
            AttackPower = {
                Add = 2
            }
        },
        GiftedPerk = {
            Type = "PollenBonus",
            Value = 1.25,
            Op = "Mul",
            Params = {
                Tag = "Red Bomb"
            }
        },
        Abilities = { { "Red Bomb", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Rose Field", "Mushroom Field" },
                Hates = { "Pine Tree Forest" }
            },
            Treats = {
                Likes = { "Strawberry" }
            }
        }
    },
    Bumble = {
        Description = "A mellow fellow who moves a little slow, but works harder and longer than others.",
        FaceTexture = "rbxgameasset://Images/BeeFaceBumble",
        Rarity = "Rare",
        ColorType = "Blue",
        ID = 4,
        BonusesDesc = "+100% Energy, +8 Gather Amount, -25% Movespeed",
        GiftedPerkDesc = "x1.1 Capacity",
        FaceColor = v9.Blue,
        StripeColor = v9.Blue,
        Bonuses = {
            MaxEnergy = {
                Mul = 2
            },
            GatherAmount = {
                Add = 8
            },
            Movespeed = {
                Mul = 0.75
            }
        },
        GiftedPerk = {
            Type = "ContainerSpaceMultiplier",
            Value = 1.1,
            Op = "Mul"
        },
        Abilities = { { "Blue Bomb", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Blue Flower Field", "Stump Field" },
                Hates = { "Mushroom Field" }
            },
            Treats = {
                Likes = { "Blueberry" }
            }
        }
    },
    Cool = {
        Description = "A sarcastic bee who\'s a little better than the others. Sometimes boosts pollen from Blue flowers.",
        FaceTexture = "rbxgameasset://Images/cool",
        Rarity = "Rare",
        ColorType = "Blue",
        ID = 5,
        BonusesDesc = "+25% Gather Speed, +40 Convert Amount, +1 Attack",
        GiftedPerkDesc = "x1.1 Blue Pollen",
        BodyColor = v9.DarkBlue,
        FaceColor = v9.LightBlue,
        StripeColor = v9.Blue,
        Bonuses = {
            GatherTime = {
                Mul = 0.75
            },
            HoneyProductionAmount = {
                Add = 40
            },
            AttackPower = {
                Add = 1
            }
        },
        GiftedPerk = {
            Type = "PollenBonus",
            Value = 1.1,
            Op = "Mul",
            Params = {
                Color = "Blue"
            }
        },
        Abilities = { { "Blue Boost", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Bamboo Field", "Pine Tree Forest" },
                Hates = { "Strawberry Field" }
            },
            Treats = {
                Likes = { "Blueberry" }
            }
        }
    },
    Brave = {
        Description = "This loyal bee will do anything to protect its owner.",
        FaceTexture = "rbxgameasset://Images/BeeFaceBrave",
        Rarity = "Rare",
        ID = 6,
        BonusesDesc = "+20% Movespeed, +50% Energy, +120 Convert Amount, +5 Attack",
        GiftedPerkDesc = "+1 Bee Attack",
        BodyColor = v9.Grey,
        FaceColor = v9.Black,
        StripeColor = v9.White,
        Bonuses = {
            Movespeed = {
                Mul = 1.2
            },
            MaxEnergy = {
                Mul = 1.5
            },
            HoneyProductionAmount = {
                Add = 120
            },
            AttackPower = {
                Add = 5
            }
        },
        GiftedPerk = {
            Type = "BeeAttack",
            Value = 1,
            Op = "Add"
        },
        Abilities = {},
        Tastes = {
            Fields = {
                Likes = { "Spider Field", "Clover Field" },
                Hates = { "Dandelion Field" }
            },
            Treats = {
                Likes = { "Pineapple" },
                Hates = { "Blueberry" }
            }
        }
    },
    Hasty = {
        Description = "A quick bee who always zips arounds. Sometimes it even makes YOU move faster.",
        FaceTexture = "rbxgameasset://Images/hasty",
        Rarity = "Rare",
        ID = 7,
        BonusesDesc = "+40% Movespeed, +25% Gather and Convert Speed",
        GiftedPerkDesc = "+15% Player Movespeed",
        BodyColor = v9.White,
        FaceColor = v9.Black,
        StripeColor = v9.Yellow,
        Bonuses = {
            Movespeed = {
                Mul = 1.4
            },
            GatherTime = {
                Mul = 0.75
            },
            HoneyProductionTime = {
                Mul = 0.75
            }
        },
        GiftedPerk = {
            Type = "PlayerMovespeed",
            Value = 1.15,
            Op = "Mul"
        },
        Abilities = { { "Haste", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Sunflower Field", "Cactus Field" },
                Hates = { "Pumpkin Patch", "Stump Field" }
            },
            Treats = {
                Likes = { "Pineapple" },
                Hates = { "Strawberry" }
            }
        }
    },
    Rad = {
        Description = "A stylish bee with a taste for red flowers. Everyone wants to be this bee.",
        FaceTexture = "rbxgameasset://Images/rad",
        Rarity = "Rare",
        ColorType = "Red",
        ID = 8,
        BonusesDesc = "+25% Convert Speed, +3 Gather Amount",
        GiftedPerkDesc = "x1.1 Red Pollen",
        FaceColor = v9.Maroon,
        StripeColor = v9.Maroon,
        Bonuses = {
            HoneyProductionTime = {
                Mul = 0.75
            },
            GatherAmount = {
                Add = 3
            }
        },
        GiftedPerk = {
            Type = "PollenBonus",
            Value = 1.1,
            Op = "Mul",
            Params = {
                Color = "Red"
            }
        },
        Abilities = { { "Red Boost", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Rose Field", "Mushroom Field" },
                Hates = { "Pine Tree Forest" }
            },
            Treats = {
                Likes = { "Strawberry" },
                Hates = { "Blueberry" }
            }
        }
    },
    Looker = {
        Description = "This silent bee is always watching and gaining valuable insights.",
        Rarity = "Rare",
        ID = 9,
        PrecoloredFace = true,
        BonusesDesc = "+80 Convert Amount, +3 Gather Amount, +5% Critical Chance",
        GiftedPerkDesc = "+25% Critical Power",
        StripeColor = v9.Black,
        Bonuses = {
            HoneyProductionAmount = {
                Add = 80
            },
            GatherAmount = {
                Add = 3
            },
            CriticalChance = {
                Add = 0.05
            }
        },
        GiftedPerk = {
            Type = "CriticalPower",
            Value = 0.25,
            Op = "Add"
        },
        Abilities = { { "Focus", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Clover Field", "Mountain Top Field" },
                Hates = { "Sunflower Field", "Pepper Patch" }
            },
            Treats = {
                Likes = { "SunflowerSeed" }
            }
        }
    },
    Stubborn = {
        Description = "A hardheaded bee who can\'t be bossed around. It tells others where to go.",
        Rarity = "Rare",
        ID = 10,
        BonusesDesc = "-15% Movespeed, +25% Convert Speed, +1 Attack",
        GiftedPerkDesc = "+15% Ability Token Lifespan",
        Bonuses = {
            Movespeed = {
                Mul = 0.85
            },
            HoneyProductionTime = {
                Mul = 0.75
            },
            AttackPower = {
                Add = 1
            }
        },
        GiftedPerk = {
            Type = "AbilityTokenLifespan",
            Value = 0.15,
            Op = "Add"
        },
        Abilities = { { "Pollen Mark", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Dandelion Field", "Pineapple patch" },
                Hates = { "Rose Field" }
            },
            Treats = {
                Likes = { "Strawberry" }
            }
        }
    },
    Shocked = {
        Description = "This bee is startled by everything it comes acrossed. It has learned special talents to cope.",
        FaceTexture = "rbxgameasset://Images/shocked",
        Rarity = "Epic",
        ID = 11,
        BonusesDesc = "+40% Movespeed, +50% Convert Speed, +1 Attack, -50% Sleep Time",
        GiftedPerkDesc = "x1.1 White Pollen",
        StripeColor = v9.White,
        Bonuses = {
            Movespeed = {
                Mul = 1.4
            },
            HoneyProductionTime = {
                Mul = 0.5
            },
            SleepTime = {
                Mul = 0.5
            },
            AttackPower = {
                Add = 1
            }
        },
        GiftedPerk = {
            Type = "PollenBonus",
            Value = 1.1,
            Op = "Mul",
            Params = {
                Color = "White"
            }
        },
        Abilities = { { "Haste", 1 }, { "Token Link", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Spider Field", "Pineapple Patch" },
                Hates = { "Mushroom Field" }
            },
            Treats = {
                Likes = { "Pineapple" }
            }
        }
    },
    Demo = {
        Description = "An elite Bomber Bee who has worked its way up the ranks. It is an expert in explosives.",
        FaceTexture = "rbxgameasset://Images/demo",
        Rarity = "Epic",
        ID = 12,
        GiftedPerkDesc = "x1.25 Buzz Bomb Pollen",
        BonusesDesc = "+20% Movespeed, +170 Convert Amount, +2 Attack",
        FaceColor = v9.Yellow,
        StripeColor = v9.Yellow,
        Bonuses = {
            Movespeed = {
                Mul = 1.2
            },
            HoneyProductionAmount = {
                Add = 250
            },
            AttackPower = {
                Add = 2
            }
        },
        GiftedPerk = {
            Type = "PollenBonus",
            Value = 1.25,
            Op = "Mul",
            Params = {
                Tag = "Buzz Bomb"
            }
        },
        Abilities = { { "Buzz Bomb+", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Cactus Field", "Dandelion Field" },
                Hates = { "Rose Field" }
            },
            Treats = {
                Likes = { "SunflowerSeed" }
            }
        }
    },
    Bubble = {
        Description = "As a larva, this bee lived in the ocean. It loves Blue flowers cause they remind it of home.",
        FaceTexture = "rbxgameasset://Images/BeeFaceBubble",
        Rarity = "Epic",
        ColorType = "Blue",
        ID = 13,
        BonusesDesc = "+15% Movespeed, +80 Convert Amount, +2 Attack.",
        GiftedPerkDesc = "x1.25 Bubble Pollen",
        FaceColor = v9.Blue,
        StripeColor = v9.Blue,
        Bonuses = {
            Movespeed = {
                Mul = 1.15
            },
            HoneyProductionAmount = {
                Add = 80
            },
            AttackPower = {
                Add = 2
            },
            GatherBubbleChance = {
                Add = 0.35
            }
        },
        GiftedBonues = {
            GatherBubbleChance = {
                Add = 0.15
            }
        },
        GiftedPerk = {
            Type = "PollenBonus",
            Value = 1.25,
            Op = "Mul",
            Params = {
                Tag = "Bubble"
            }
        },
        Abilities = { { "Blue Bomb", 1 } },
        PassiveAbilityDescriptions = { v11["Gathering Bubbles"] },
        Tastes = {
            Fields = {
                Likes = { "Pine Tree Forest", "Blue Flower Field" },
                Hates = { "Strawberry Field" }
            },
            Treats = {
                Likes = { "Blueberry" }
            }
        }
    },
    Rage = {
        Description = "A very angry bee who has been wronged its whole life. It harnesses its rage to become more powerful.",
        FaceTexture = "rbxgameasset://Images/rage",
        Rarity = "Epic",
        ColorType = "Red",
        ID = 14,
        BonusesDesc = "+4 Attack, +10% Movespeed",
        GiftedPerkDesc = "+10% Bee Attack",
        FaceColor = v9.Red,
        StripeColor = v9.Red,
        Bonuses = {
            Movespeed = {
                Mul = 1.1
            },
            AttackPower = {
                Add = 4
            }
        },
        GiftedPerk = {
            Type = "BeeAttackMultiplier",
            Value = 0.1,
            Op = "Add"
        },
        Abilities = { { "Rage", 1 }, { "Token Link", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Rose Field", "Spider Field" },
                Hates = { "Blue Flower Field" }
            },
            Treats = {
                Likes = { "Strawberry" }
            }
        }
    },
    Frosty = {
        Description = "A bee made of snow. It magically came to life after someone put a top hat on its head.",
        FaceTexture = "rbxgameasset://Images/frosty",
        Rarity = "Epic",
        ColorType = "Blue",
        ID = 15,
        BonusesDesc = "+25% Energy, -20% Movespeed, +1 Attack",
        GiftedPerkDesc = "x1.25 Blue Bomb Pollen",
        FaceColor = v9.Blue,
        StripeColor = v9.Blue,
        Bonuses = {
            MaxEnergy = {
                Mul = 1.25
            },
            Movespeed = {
                Mul = 0.8
            },
            AttackPower = {
                Add = 1
            }
        },
        GiftedPerk = {
            Type = "PollenBonus",
            Value = 1.25,
            Op = "Mul",
            Params = {
                Tag = "Blue Bomb"
            }
        },
        Abilities = { { "Blue Boost", 1 }, { "Blue Bomb+", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Blue Flower Field", "Mountain Top Field" },
                Hates = { "Mushroom Field", "Pepper Patch" }
            },
            Treats = {
                Likes = { "Blueberry" }
            }
        }
    },
    Exhausted = {
        Description = "This bee suffers from insomnia. It moves slowly, but it never has to sleep.",
        FaceTexture = "rbxgameasset://Images/exhausted",
        Rarity = "Epic",
        ID = 16,
        BonusesDesc = "-15% Movespeed and Gather Speed, +160 Convert Amount, +1 Attack.\n Doesn\'t require sleep.",
        GiftedPerkDesc = "+20% White Field Capacity",
        StripeColor = v9.Grey,
        Bonuses = {
            Movespeed = {
                Mul = 0.75
            },
            GatherTime = {
                Mul = 1.15
            },
            HoneyProductionAmount = {
                Add = 160
            },
            AttackPower = {
                Add = 1
            },
            MaxEnergy = {
                Mul = 999999999999,
                Desc = "Never has to sleep."
            }
        },
        GiftedPerk = {
            Type = "ContainerSpaceMultiplier",
            Value = 0.2,
            Op = "Add",
            Params = {
                Color = "White"
            }
        },
        Abilities = { { "Buzz Bomb", 1 }, { "Token Link", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Sunflower Field", "Dandelion Field", "Stump Field" },
                Hates = { "Cactus Field" }
            },
            Treats = {
                Likes = { "Pineapple" }
            }
        }
    },
    Bucko = {
        Description = "Leader of the Blue bees, and a long time rival of Riley Bee. Its tenacity is its greatest strength.",
        FaceTexture = "rbxgameasset://Images/BeeFaceBucko",
        Rarity = "Epic",
        ColorType = "Blue",
        ID = 17,
        GiftedPerkDesc = "+20% Blue Field Capacity",
        BonusesDesc = "+10% Movespeed, +50% Energy, +5 Attack, +7 Gather Amount, +25% Convert Speed",
        FaceColor = v9.Blue,
        StripeColor = v9.Blue,
        Bonuses = {
            Movespeed = {
                Mul = 1.1
            },
            MaxEnergy = {
                Mul = 1.5
            },
            AttackPower = {
                Add = 5
            },
            HoneyProductionTime = {
                Mul = 0.75
            },
            GatherAmount = {
                Add = 7
            }
        },
        GiftedPerk = {
            Type = "ContainerSpaceMultiplier",
            Value = 0.2,
            Op = "Add",
            Params = {
                Color = "Blue"
            }
        },
        Abilities = { { "Blue Boost", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Pine Tree Forest", "Bamboo Field", "Blue Flower Field" },
                Hates = { "Rose Field", "Strawberry Field" }
            },
            Treats = {
                Likes = { "Blueberry" }
            }
        }
    },
    Riley = {
        Description = "Leader of the Red bees, and a long time rival of Bucko Bee. Its fiery nature has elevated it above the rest.",
        FaceTexture = "rbxgameasset://Images/riley",
        Rarity = "Epic",
        ColorType = "Red",
        ID = 18,
        BonusesDesc = "+10% Movespeed, +25% Energy, +5 Attack, +50% Gather Speed, +60 Convert Amount",
        GiftedPerkDesc = "+20% Red Field Capacity",
        FaceColor = v9.Red,
        StripeColor = v9.Red,
        Bonuses = {
            Movespeed = {
                Mul = 1.1
            },
            MaxEnergy = {
                Mul = 1.25
            },
            AttackPower = {
                Add = 5
            },
            HoneyProductionAmount = {
                Add = 60
            },
            GatherTime = {
                Mul = 0.5
            }
        },
        GiftedPerk = {
            Type = "ContainerSpaceMultiplier",
            Value = 0.2,
            Op = "Add",
            Params = {
                Color = "Red"
            }
        },
        Abilities = { { "Red Boost", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Rose Field", "Strawberry Field", "Mushroom Field" },
                Hates = { "Pine Tree Forest", "Bamboo Field" }
            },
            Treats = {
                Likes = { "Strawberry" }
            }
        }
    },
    Honey = {
        Description = "A satisfied bee always full with the finest honey. If you\'re lucky it will share some.",
        Rarity = "Epic",
        ID = 19,
        BonusesDesc = "+280 Convert Amount, +50% Convert Speed, +1 Attack",
        GiftedPerkDesc = "x1.5 Honey From Tokens",
        FaceColor = v9.Black,
        StripeColor = v9.Black,
        Bonuses = {
            HoneyProductionAmount = {
                Add = 280
            },
            HoneyProductionTime = {
                Mul = 0.5
            },
            AttackPower = {
                Add = 1
            }
        },
        GiftedPerk = {
            Type = "HoneyFromTokens",
            Value = 1.5,
            Op = "Mul"
        },
        Abilities = { { "Honey Gift", 1 }, { "Honey Mark", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Mountain Top Field", "Pumpkin Patch" },
                Hates = { "Spider Field" }
            },
            Treats = {
                Likes = { "Pineapple" }
            }
        }
    },
    Fire = {
        Description = "As an egg, this bee was accidentally left in the trunk of a car in the middle of the summer for over 3 days!",
        FaceTexture = "",
        Rarity = "Epic",
        ColorType = "Red",
        ID = 20,
        BonusesDesc = "-20% Movespeed, +25% Energy, +3 Attack.",
        GiftedPerkDesc = "x1.25 Flame Pollen",
        FaceColor = v9.Yellow,
        StripeColor = v9.Red,
        Bonuses = {
            Movespeed = {
                Mul = 0.8
            },
            MaxEnergy = {
                Mul = 1.25
            },
            AttackPower = {
                Add = 3
            },
            GatherFlameSpireChance = {
                Add = 0.35
            }
        },
        GiftedBonuses = {
            GatherFlameSpireChance = {
                Add = 0.15
            }
        },
        GiftedPerk = {
            Type = "PollenBonus",
            Value = 1.25,
            Op = "Mul",
            Params = {
                Tag = "Flame"
            }
        },
        Abilities = { { "Red Bomb+", 1 } },
        PassiveAbilityDescriptions = { v11["Gathering Flames"] },
        Tastes = {
            Fields = {
                Likes = { "Mushroom Field", "Strawberry Field" },
                Hates = { "Pine Tree Forest" }
            },
            Treats = {
                Likes = { "Pineapple" }
            }
        }
    },
    Commander = {
        Description = "A strong, no-nonsense bee who stays level headed when things get rough.",
        Rarity = "Epic",
        ID = 21,
        BonusesDesc = "+50% Energy, +5 Gather Amount, +5% Critical Chance, +3 Attack",
        GiftedPerkDesc = "+3% Critical Chance",
        FaceColor = v9.Black,
        StripeColor = v9.Black,
        Bonuses = {
            MaxEnergy = {
                Mul = 1.5
            },
            GatherAmount = {
                Add = 5
            },
            AttackPower = {
                Add = 3
            },
            CriticalChance = {
                Add = 0.05
            }
        },
        GiftedPerk = {
            Type = "CriticalChance",
            Value = 0.03,
            Op = "Add"
        },
        Abilities = { { "Focus", 1 }, { "Buzz Bomb", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Cactus Field", "Spider Field" },
                Hates = { "Dandelion Field" }
            },
            Treats = {
                Likes = { "SunflowerSeed" }
            }
        }
    },
    Baby = {
        Description = "This little bee isn\'t very good at bee tasks yet, but it\'s guaranteed to bring you joy (and luck).",
        FaceTexture = "rbxgameasset://Images/baby",
        Rarity = "Legendary",
        ID = 22,
        Attackless = true,
        BonusesDesc = "-25% Speed and Energy. Can\'t attack.",
        GiftedPerkDesc = "+25% Loot Luck",
        StripeColor = v9.BabyBlue,
        Bonuses = {
            Movespeed = {
                Mul = 0.75
            },
            GatherTime = {
                Mul = 1.25
            },
            HoneyProductionTime = {
                Mul = 1.25
            },
            MaxEnergy = {
                Mul = 0.75
            },
            AttackPower = {
                Add = -1
            }
        },
        GiftedPerk = {
            Type = "Luck",
            Value = 0.25,
            Op = "Add"
        },
        Abilities = { { "Baby Love", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Dandelion Field", "Sunflower Field", "Mushroom Field", "Blue Flower Field" },
                Hates = { "Spider Field", "Cactus Field", "Pine Tree Forest", "Rose Field", "Stump Field", "Pepper Patch" }
            },
            Treats = {
                Likes = { "Strawberry" }
            }
        }
    },
    Diamond = {
        Description = "An extremely wealthy and pompous bee who has the money and talent to justify its attitude.",
        FaceTexture = "rbxgameasset://Images/diamond",
        Rarity = "Legendary",
        ColorType = "Blue",
        ID = 23,
        BonusesDesc = "+920 Convert Amount",
        GiftedPerkDesc = "x1.2 Convert Rate",
        StripeColor = v9.White,
        Bonuses = {
            HoneyProductionAmount = {
                Add = 920
            },
            HiveConvertBonusHoney = {
                Add = 0.25
            },
            HiveConvertBonusHoneyPerLvl = {
                Add = 0.025
            }
        },
        GiftedPerk = {
            Type = "BaseProductionRate",
            Value = 1.2,
            Op = "Mul"
        },
        Abilities = { { "Blue Boost", 1 }, { "Honey Gift+", 1 } },
        PassiveAbilityDescriptions = { v11["Shimmering Honey"] },
        Tastes = {
            Fields = {
                Likes = { "Blue Flower Field", "Pineapple Patch" },
                Hates = { "Rose Field" }
            },
            Treats = {
                Likes = { "Blueberry" }
            }
        }
    },
    Lion = {
        Description = "Half lion, half bee. This is the king of both the jungle and the bee hive.",
        FaceTexture = "rbxgameasset://Images/lion",
        Rarity = "Legendary",
        ID = 24,
        BonusesDesc = "+200% Energy, +40% Movespeed, +50% Convert Speed, +100 Convert Amount, +10 Gather Amount, +9 Attack",
        GiftedPerkDesc = "+5% Gifted Bee Pollen",
        FaceColor = v9.Black,
        StripeColor = v9.Yellow,
        Bonuses = {
            Movespeed = {
                Mul = 1.4
            },
            MaxEnergy = {
                Mul = 3
            },
            HoneyProductionTime = {
                Mul = 0.5
            },
            HoneyProductionAmount = {
                Add = 100
            },
            GatherAmount = {
                Add = 10
            },
            AttackPower = {
                Add = 9
            }
        },
        GiftedPerk = {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Gifted Bee"
            }
        },
        Abilities = { { "Buzz Bomb+", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Pineapple Patch", "Ant Field" },
                Hates = { "Clover Field" }
            },
            Treats = {
                Likes = { "Pineapple" }
            }
        }
    },
    Shy = {
        Description = "This talented bee doesn\'t like to socialize, it just wants to work and be left alone.",
        FaceTexture = "rbxgameasset://Images/shy",
        Rarity = "Legendary",
        ColorType = "Red",
        ID = 25,
        Stripped = false,
        BonusesDesc = "+100% Energy, +30% Movespeed, +50% Gather Speed, +240 Convert Amount, +1 Attack",
        GiftedPerkDesc = "+5% Bee Ability Pollen",
        StripeColor = v9.Red,
        Bonuses = {
            Movespeed = {
                Mul = 1.3
            },
            MaxEnergy = {
                Mul = 2
            },
            GatherTime = {
                Mul = 0.5
            },
            HoneyProductionAmount = {
                Add = 240
            },
            AttackPower = {
                Add = 1
            },
            PlanterVisitMultiplier = {
                Add = 1
            },
            PlanterNectarMultiplier = {
                Add = 1
            }
        },
        GiftedPerk = {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Bee Ability"
            }
        },
        Abilities = { { "Red Boost", 1 }, { "Red Bomb", 1 } },
        PassiveAbilityDescriptions = { v11["Nectar Lover"] },
        Tastes = {
            Fields = {
                Likes = { "Strawberry Field", "Pumpkin Patch" },
                Hates = { "Pine Tree Forest" }
            },
            Treats = {
                Likes = { "Strawberry" }
            }
        }
    },
    Demon = {
        Description = "A powerful bee with magical powers fueled by pure hatred.",
        FaceTexture = "rbxgameasset://Images/demon",
        Rarity = "Legendary",
        ColorType = "Red",
        ID = 26,
        BonusesDesc = "-25% Movespeed, +25 Gather Amount, -20 Convert Amount, +10% Instant Conversion (20% if Gifted), +6 Attack",
        GiftedPerkDesc = "+20% Instant Bomb Conversion",
        FaceColor = v9.Red,
        StripeColor = v9.Red,
        Bonuses = {
            Movespeed = {
                Mul = 0.75
            },
            AttackPower = {
                Add = 7
            },
            GatherAmount = {
                Add = 25
            },
            HoneyProductionAmount = {
                Add = -20
            },
            GatherFlameSpireChance = {
                Add = 0.65
            },
            InstantConversion = {
                Add = 0.2
            }
        },
        GiftedBonuses = {
            GatherFlameSpireChance = {
                Add = 0.2
            },
            InstantConversion = {
                Add = 0.1
            }
        },
        GiftedPerk = {
            Type = "PollenConversion",
            Value = 0.2,
            Op = "Add",
            Params = {
                Tag = "Bomb"
            }
        },
        Abilities = { { "Red Bomb", 1 }, { "Red Bomb+", 1 } },
        PassiveAbilityDescriptions = { v11["Gathering Flames+"] },
        Tastes = {
            Fields = {
                Likes = { "Mushroom Field", "Spider Field" },
                Hates = { "Mountain Top Field" }
            },
            Treats = {
                Likes = { "Pineapple" }
            }
        }
    },
    Ninja = {
        ColorType = "Blue",
        Description = "This bee trained vigorously for years to become the swiftest bee that has ever lived.",
        FaceTexture = "rbxgameasset://Images/ninja",
        Rarity = "Legendary",
        ID = 27,
        Stripped = false,
        BonusesDesc = "+50% Movespeed, Gather Speed, and Convert Speed, +3 Attack, +10% Critical Chance",
        GiftedPerkDesc = "+5% Bee Movespeed",
        FaceColor = v9.Blue,
        StripeColor = v9.Blue,
        Bonuses = {
            Movespeed = {
                Mul = 1.5
            },
            GatherTime = {
                Mul = 0.5
            },
            HoneyProductionTime = {
                Mul = 0.5
            },
            AttackPower = {
                Add = 3
            },
            CriticalChance = {
                Add = 0.1
            }
        },
        GiftedPerk = {
            Type = "BeeMovespeedMultiplier",
            Value = 0.05,
            Op = "Add"
        },
        Abilities = { { "Haste", 1 }, { "Blue Bomb+", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Bamboo Field", "Blue Flower Field" },
                Hates = { "Mushroom Field" }
            },
            Treats = {
                Likes = { "SunflowerSeed" }
            }
        }
    },
    Music = {
        Description = "This bee\'s buzz is so beautiful it can bring anyone to tears. It uses this gift to motivate others.",
        Rarity = "Legendary",
        ID = 28,
        BonusesDesc = "+15% Movespeed, +6 Gather Amount, +160 Convert Amount",
        GiftedPerkDesc = "+25% Pollen From Bee Gathering",
        FaceColor = v9.White,
        StripeColor = v9.White,
        Bonuses = {
            Movespeed = {
                Mul = 1.15
            },
            GatherAmount = {
                Add = 6
            },
            HoneyProductionAmount = {
                Add = 160
            }
        },
        GiftedPerk = {
            Type = "PollenBonus",
            Value = 0.25,
            Op = "Add",
            Params = {
                Tag = "Bee Gather"
            }
        },
        Abilities = { { "Melody", 1 }, { "Focus", 1 }, { "Token Link", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Clover Field", "Dandelion Field" },
                Hates = { "Cactus Field" }
            },
            Treats = {
                Likes = { "Blueberry" }
            }
        }
    },
    Carpenter = {
        Description = "A bee with a knack for construction. It built its own body out of wood.",
        Rarity = "Legendary",
        ID = 29,
        PrecoloredFace = true,
        BonusesDesc = "-20% Movespeed, +25% Energy, +25% Gather Speed, +40 Convert Amount, +4 Attack",
        GiftedPerkDesc = "x1.25 Tool Pollen",
        Bonuses = {
            Movespeed = {
                Mul = 0.8
            },
            MaxEnergy = {
                Mul = 1.25
            },
            GatherTime = {
                Mul = 0.75
            },
            HoneyProductionAmount = {
                Add = 40
            },
            AttackPower = {
                Add = 4
            }
        },
        GiftedPerk = {
            Type = "PollenBonus",
            Value = 1.25,
            Op = "Mul",
            Params = {
                Tag = "Tool"
            }
        },
        Abilities = { { "Honey Mark+", 1 }, { "Pollen Mark", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Pine Tree Forest", "Bamboo Field" },
                Hates = { "Mountain Top Field" }
            },
            Treats = {
                Likes = { "SunflowerSeed" }
            }
        }
    },
    Bear = {
        Description = "A friendly bee who periodically transforms you into a bear!",
        Rarity = "Event",
        Unique = true,
        Permanent = true,
        ID = 30,
        BonusesDesc = "+75% Energy, +50% Gather and Convert Speed, +5 Gather Amount, +120 Convert Amount, +4 Attack",
        GiftedPerkDesc = "+10% Pollen",
        FaceColor = v9.Black,
        StripeColor = v9.Black,
        Bonuses = {
            GatherTime = {
                Mul = 0.5
            },
            GatherAmount = {
                Add = 5
            },
            HoneyProductionAmount = {
                Add = 120
            },
            HoneyProductionTime = {
                Mul = 0.5
            },
            MaxEnergy = {
                Mul = 1.75
            },
            AttackPower = {
                Add = 4
            }
        },
        GiftedPerk = {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add"
        },
        Abilities = { { "Bear Morph", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Pumpkin Patch", "Pine Tree Forest" },
                Hates = { "Blue Flower Field" }
            },
            Treats = {
                Likes = {}
            }
        }
    },
    Photon = {
        Description = "An entity made of pure light temporarily taking on the form of a bee.",
        Rarity = "Event",
        ID = 31,
        PromoDescription = "An entity made of pure light! Fires beams from the sky to collect massive amounts of pollen at once.",
        Unique = true,
        Permanent = true,
        TicketCost = 500,
        BonusesDesc = "+50% Movespeed, +50% Gather and Convert Speed, +10 Gather Amount, +160 Convert Amount, +20% Instant Conversion, +3 Attack. Doesn\'t require sleep.",
        GiftedPerkDesc = "+5% Instant Conversion",
        FaceColor = v9.Black,
        StripeColor = v9.White,
        Bonuses = {
            Movespeed = {
                Mul = 1.5
            },
            GatherTime = {
                Mul = 0.5
            },
            GatherAmount = {
                Add = 10
            },
            HoneyProductionTime = {
                Mul = 0.5
            },
            HoneyProductionAmount = {
                Add = 160
            },
            AttackPower = {
                Add = 3
            },
            MaxEnergy = {
                Mul = 999999999999999,
                Desc = "Never has to sleep."
            }
        },
        GiftedPerk = {
            Type = "PollenConversion",
            Value = 0.05,
            Op = "Add"
        },
        Abilities = { { "Beamstorm", 1 }, { "Haste", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Pineapple Patch", "Pumpkin Patch" },
                Hates = { "Clover Field" }
            },
            Treats = {
                Likes = {}
            }
        }
    },
    Tabby = {
        Description = "This affectionate bee was raised by cats. It becomes a better worker as it warms up to you.",
        Rarity = "Event",
        ID = 32,
        PromoDescription = "An affectionate bee who becomes a harder worker as it warms up to you.",
        Unique = true,
        Permanent = true,
        TicketCost = 500,
        BonusesDesc = "+50% Energy, +15% Movespeed, +25% Convert Speed, +3 Attack, up to +1680 Convert Amount, up to +100 Gather Amount.",
        GiftedPerkDesc = "+50% Critical Power",
        FaceColor = v9.Black,
        StripeColor = v9.TabbyBrown,
        Bonuses = {
            MaxEnergy = {
                Mul = 1.4
            },
            Movespeed = {
                Mul = 1.15
            },
            HoneyProductionAmount = {
                Add = 80
            },
            HoneyProductionTime = {
                Mul = 0.75
            },
            AttackPower = {
                Add = 3
            }
        },
        GiftedPerk = {
            Type = "CriticalPower",
            Value = 0.5,
            Op = "Add"
        },
        Abilities = { { "Scratch", 1 }, { "Tabby Love", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Clover Field", "Spider Field" },
                Hates = { "Cactus Field" }
            },
            Treats = {
                Likes = {}
            }
        }
    },
    Gummy = {
        Description = "A squishy bee who\'s sweet as sugar. Covers flowers in goo to grant you bonus honey!",
        Rarity = "Event",
        ID = 33,
        PromoDescription = "A squishy bee who\'s sweet as sugar. Covers flowers in goo to grant you bonus honey!",
        Unique = true,
        Permanent = true,
        TicketCost = 500,
        BonusesDesc = "+150% Energy, +720 Convert Amount, +3 Attack",
        GiftedPerkDesc = "+5% Honey Per Pollen",
        FaceColor = v9.Teal,
        StripeColor = v9.Teal,
        Bonuses = {
            MaxEnergy = {
                Mul = 2.5
            },
            HoneyProductionAmount = {
                Add = 620
            },
            AttackPower = {
                Add = 3
            }
        },
        GiftedPerk = {
            Type = "PollenValue",
            Value = 0.05,
            Op = "Add"
        },
        Abilities = { { "Gumdrop Barrage", 1 }, { "Glob", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Mountain Top Field", "Pineapple Patch", "Stump Field" },
                Hates = { "Pumpkin Patch" }
            },
            Treats = {
                Likes = {}
            }
        }
    },
    Cobalt = {
        Description = "A superhero and defender of all things Blue! Together with Crimson Bee it works to unite bees of all colors.",
        Rarity = "Event",
        ColorType = "Blue",
        ID = 34,
        PromoDescription = "Defender of all things Blue! Excels in hives with many Blue Bees. Has enhanced abilities when working with Crimson Bee.",
        Unique = true,
        Permanent = true,
        TicketCost = 250,
        BonusesDesc = "+75% Energy, +30% Movespeed, +25% Convert Speed, +60 Convert Amount, +10% Instant Conversion, +6 Attack, +5% Critical Chance",
        GiftedPerkDesc = "+15% Instant Blue Conversion",
        FaceColor = v9.White,
        StripeColor = v9.White,
        Bonuses = {
            MaxEnergy = {
                Mul = 1.75
            },
            Movespeed = {
                Mul = 1.3
            },
            HoneyProductionAmount = {
                Add = 60
            },
            HoneyProductionTime = {
                Mul = 0.75
            },
            AttackPower = {
                Add = 6
            },
            CriticalChance = {
                Add = 0.05
            },
            InstantConversion = {
                Add = 0.1
            }
        },
        GiftedPerk = {
            Type = "PollenConversion",
            Value = 0.15,
            Op = "Add",
            Params = {
                Color = "Blue"
            }
        },
        Abilities = { { "Blue Pulse", 1 }, { "Blue Bomb Sync", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Pine Tree Forest", "Clover Field" },
                Hates = { "Pineapple Patch" }
            },
            Treats = {
                Likes = {}
            }
        }
    },
    Crimson = {
        Description = "A superhero and defender of all things Red! Together with Cobalt Bee it works to unite bees of all colors.",
        Rarity = "Event",
        ColorType = "Red",
        ID = 35,
        PromoDescription = "Defender of all things Red! Excels in hives with many Red Bees. Has enhanced abilities when working with Cobalt Bee.",
        Unique = true,
        Permanent = true,
        TicketCost = 250,
        BonusesDesc = "+75% Energy, +30% Movespeed, +25% Convert Speed, +60 Convert Amount, +10% Instant Conversion, +6 Attack, +5% Critical Chance",
        GiftedPerkDesc = "+15% Instant Red Conversion",
        FaceColor = v9.White,
        StripeColor = v9.White,
        Bonuses = {
            MaxEnergy = {
                Mul = 1.75
            },
            Movespeed = {
                Mul = 1.3
            },
            HoneyProductionAmount = {
                Add = 60
            },
            HoneyProductionTime = {
                Mul = 0.75
            },
            AttackPower = {
                Add = 6
            },
            CriticalChance = {
                Add = 0.05
            },
            InstantConversion = {
                Add = 0.1
            }
        },
        GiftedPerk = {
            Type = "PollenConversion",
            Value = 0.15,
            Op = "Add",
            Params = {
                Color = "Red"
            }
        },
        Abilities = { { "Red Pulse", 1 }, { "Red Bomb Sync", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Rose Field", "Clover Field" },
                Hates = { "Pineapple Patch" }
            },
            Treats = {
                Likes = {}
            }
        }
    },
    Puppy = {
        Rarity = "Event",
        Description = "A playful bee who only cares about two things, its tennis ball and you!",
        PromoDescription = "This bee loves to play! Throw it\'s tennis ball around to collect pollen! Keep the ball going to win Treats!",
        Unique = true,
        Permanent = true,
        ID = 36,
        TicketCost = 500,
        BonusesDesc = "+100% Energy, +15% Movespeed, +15 Gather Amount, +200 Convert Amount, +1 Attack",
        GiftedPerkDesc = "+20% Bond From Treats",
        Sale = {
            Expiration = 1537664400,
            Discount = 0.5
        },
        Bonuses = {
            MaxEnergy = {
                Mul = 2
            },
            GatherAmount = {
                Add = 15
            },
            Movespeed = {
                Mul = 1.15
            },
            HoneyProductionAmount = {
                Add = 200
            },
            AttackPower = {
                Add = 1
            }
        },
        GiftedPerk = {
            Type = "TreatBondMultiplier",
            Value = 0.2,
            Op = "Add"
        },
        Abilities = { { "Fetch", 1 }, { "Puppy Love", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Clover Field", "Pumpkin Field" },
                Hates = { "Rose Field" }
            },
            Treats = {
                Likes = {}
            }
        }
    },
    Vicious = {
        Rarity = "Event",
        Description = "This cold-blooded bee takes great pleasure in inflicting pain.",
        ColorType = "Blue",
        ID = 37,
        Unique = true,
        Permanent = true,
        TicketCost = 50000000000000,
        BonusesDesc = "+150% Energy, +25% Movespeed, +8 Attack",
        GiftedPerkDesc = "-15% Monster Respawn Times",
        Bonuses = {
            MaxEnergy = {
                Mul = 2.5
            },
            Movespeed = {
                Mul = 1.25
            },
            AttackPower = {
                Add = 8
            }
        },
        GiftedPerk = {
            Type = "MonsterCooldownReduction",
            Value = 0.15,
            Op = "Add"
        },
        PassivePerks = { {
                Type = "ShopCost",
                Value = -2,
                Op = "Add",
                Params = {
                    Item = "Stinger",
                    Currency = "Ticket"
                }
            }, {
                Type = "BrambleStingerChance",
                Value = 0.5,
                Op = "Add"
            } },
        GiftedPassivePerks = { {
                Type = "ShopCost",
                Value = -3,
                Op = "Add",
                Params = {
                    Item = "Stinger",
                    Currency = "Ticket"
                }
            }, {
                Type = "BrambleStingerChance",
                Value = 1,
                Op = "Add"
            } },
        Abilities = { { "Impale", 1 }, { "Blue Bomb+", 1 } },
        PassiveAbilityDescriptions = { v11["Stinger Seeker"] },
        Tastes = {
            Fields = {
                Likes = { "Cactus Field", "Rose Field" },
                Hates = { "Dandelion Field" }
            },
            Treats = {
                Likes = {}
            }
        }
    },
    Festive = {
        Description = "A jolly bee who loves giving gifts! It\'s purely motivated by the joy of others.",
        Rarity = "Event",
        PromoDescription = "A generous bee who hands out random gifts to every player on your server!",
        ID = 38,
        FirstEditionDeadline = 1549172804,
        ColorType = "Red",
        FlagOffset = Vector3.new(0, 0, 0.75),
        Unique = true,
        Permanent = true,
        TicketCost = 500,
        BonusesDesc = "+20% Movespeed, +30 Gather Amount, +70 Convert Amount, +75% Convert Speed",
        GiftedPerkDesc = "x1.25 Convert Rate at Hive",
        FirstEditionChecks = { {
                Type = "Bought Robux Deal",
                Name = "Festive Bee Pack"
            }, {
                Type = "Completed Quests",
                Quests = { "Festive Bee Workshop 3" }
            } },
        Bonuses = {
            Movespeed = {
                Mul = 1.15
            },
            GatherAmount = {
                Add = 30
            },
            HoneyProductionAmount = {
                Add = 70
            },
            HoneyProductionTime = {
                Mul = 0.25
            }
        },
        GiftedPerk = {
            Type = "ConversionAtHive",
            Value = 1.25,
            Op = "Mul"
        },
        Abilities = { { "Festive Gift", 1 }, { "Honey Mark", 1 }, { "Red Bomb+", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Mountain Top Field", "Pine Tree Forest", "Mushroom Field" },
                Hates = { "Blue Flower Field" }
            },
            Treats = {
                Likes = {}
            }
        }
    },
    Windy = {
        Description = "An ethereal bee as powerful and unpredictable as the weather.",
        Rarity = "Event",
        ID = 39,
        PromoDescription = "Placeholder",
        FirstEditionDeadline = 1572328800,
        Unique = true,
        Permanent = true,
        BonusesDesc = "+40% Movespeed, +50% Convert Speed, +25% Gather Speed, +100 Convert Amount, +3 Attack.",
        GiftedPerkDesc = "+15% Instant White Conversion, x2 Boosts From Clouds",
        FirstEditionChecks = { {
                Type = "Bought Robux Deal",
                Name = "Windy Bee"
            } },
        Bonuses = {
            Movespeed = {
                Mul = 1.4
            },
            GatherTime = {
                Mul = 0.75
            },
            HoneyProductionTime = {
                Mul = 0.5
            },
            HoneyProductionAmount = {
                Add = 100
            },
            AttackPower = {
                Add = 3
            }
        },
        GiftedPerk = {
            Type = "PollenConversion",
            Value = 0.15,
            Op = "Add",
            Params = {
                Color = "White"
            }
        },
        Abilities = { { "White Boost", 1 }, { "Rain Cloud", 1 }, { "Tornado", 1 } },
        Tastes = {
            Fields = {
                Likes = { "Dandelion Field", "Coconut Field" },
                Hates = { "Bamboo Field", "Strawberry Field" }
            },
            Treats = {
                Likes = {}
            }
        }
    },
    Digital = {
        Description = "A virtual bee with malfunctioning AI. It corrupts the game itself.",
        Rarity = "Event",
        ID = 46,
        FirstEditionDeadline = 1682838000,
        FlagOffset = Vector3.new(0, 0, 0.19),
        PromoDescription = "Placeholder",
        Unique = true,
        Permanent = true,
        BonusesDesc = "-15% Movespeed, +10% Critical Chance, up to +1000 Convert Amount, up to +125 Gather Amount, up to +15 Attack, up to +25% Ability Rate",
        GiftedPerkDesc = "+1% Ability Duplication Chance",
        BodyColor = Color3.fromRGB(22, 70, 31),
        GiftedBodyColor = Color3.fromRGB(14, 0, 213),
        Bonuses = {
            Movespeed = {
                Mul = 0.85
            },
            CriticalChance = {
                Add = 0.1
            }
        },
        GiftedPerk = {
            Type = "AbilityDupeChance",
            Value = 0.01,
            Op = "Add"
        },
        Abilities = { { "Glitch", 1 }, { "Mind Hack", 1 }, { "Map Corruption", 1, true } },
        PassiveAbilityDescriptions = { v11["Drive Expansion"] },
        Tastes = {
            Fields = {
                Likes = { "Coconut Field", "Mountain Top Field", "Dandelion Field" },
                Hates = { "Pine Tree Forest" }
            },
            Treats = {
                Likes = {}
            }
        }
    },
    Tadpole = {
        Description = "A tiny amphibious bee who wants to become a frog when it grows up.",
        Rarity = "Mythic",
        ColorType = "Blue",
        ID = 40,
        BonusesDesc = "+40 Convert Amount, -20% Movespeed, -50% Gather Speed and Energy.",
        GiftedPerkDesc = "+25% Bubble Duration",
        Bonuses = {
            Movespeed = {
                Mul = 0.8
            },
            GatherTime = {
                Mul = 1.5
            },
            MaxEnergy = {
                Mul = 0.5
            },
            GatherBubbleChance = {
                Add = 0.65
            },
            HoneyProductionAmount = {
                Add = 40
            }
        },
        GiftedBonues = {
            GatherBubbleChance = {
                Add = 0.2
            }
        },
        GiftedPerks = { {
                Type = "BubbleDurationMultiplier",
                Value = 0.25,
                Op = "Add"
            } },
        Abilities = { { "Blue Boost", 1 }, { "Summon Frog", 1 }, { "Baby Love", 1, true } },
        PassiveAbilityDescriptions = { v11["Gathering Bubbles+"] },
        Tastes = {
            Fields = {
                Likes = { "Pine Tree Forest", "Stump Field" },
                Hates = { "Cactus Field" }
            },
            Treats = {
                Likes = { "Blueberry" }
            }
        }
    },
    Vector = {
        Description = "A bee brought to life by an extremely complex trigonometric equation.",
        Rarity = "Mythic",
        ID = 41,
        BonusesDesc = "+4 Attack, +8 Gather Amount, +16% Movespeed, +32% Convert Speed, +64 Convert Amount, +128% Energy",
        GiftedPerkDesc = "+15% Mark Duration",
        Bonuses = {
            AttackPower = {
                Add = 4
            },
            GatherAmount = {
                Add = 8
            },
            Movespeed = {
                Mul = 1.16
            },
            HoneyProductionTime = {
                Mul = 0.68
            },
            HoneyProductionAmount = {
                Add = 64
            },
            MaxEnergy = {
                Mul = 2.28
            }
        },
        GiftedPerk = {
            Type = "MarkDurationMultiplier",
            Value = 0.15,
            Op = "Add"
        },
        Abilities = { { "Pollen Mark+", 1 }, { "Triangulate", 1 }, { "Mark Surge", 1, true } },
        Tastes = {
            Fields = {
                Likes = { "Coconut Field", "Spider Field" },
                Hates = { "Pineapple Patch" }
            },
            Treats = {
                Likes = { "SunflowerSeed" }
            }
        }
    },
    Spicy = {
        Description = "Some like it hot - this bee likes it scorching. Even the honey it makes is spicy.",
        Rarity = "Mythic",
        ColorType = "Red",
        ID = 42,
        BonusesDesc = "+220 Convert Amount, +50% Convert Speed, +4 Gather Amount, +4 Attack",
        GiftedPerkDesc = "+25% Flame Duration",
        Gifted2DColors = {
            Body = Color3.fromRGB(255, 75, 51),
            Face = Color3.fromRGB(86, 25, 17)
        },
        Bonuses = {
            AttackPower = {
                Add = 4
            },
            HoneyProductionTime = {
                Mul = 0.5
            },
            HoneyProductionAmount = {
                Add = 220
            },
            GatherAmount = {
                Add = 4
            }
        },
        GiftedPerk = {
            Type = "FlameDurationMultiplier",
            Value = 0.25,
            Op = "Add"
        },
        Abilities = { { "Inferno", 1 }, { "Rage", 1 }, { "Flame Fuel", 1, true } },
        PassiveAbilityDescriptions = { v11["Steam Engine"] },
        Tastes = {
            Fields = {
                Likes = { "Pepper Patch" },
                Hates = { "Stump Field" }
            },
            Treats = {
                Likes = { "Strawberry" }
            }
        }
    },
    Fuzzy = {
        Description = "This unkempt ball of fluff is actually a bee. Its fur aids in the pollination of flowers.",
        Rarity = "Mythic",
        ID = 43,
        BonusesDesc = "+150% Energy, -15% Movespeed, -50% Gather and Convert Speed, -40 Convert Amount, +90 Gather Amount, +2 Attack",
        GiftedPerkDesc = "x1.1 Bomb Power",
        Bonuses = {
            MaxEnergy = {
                Mul = 2.5
            },
            AttackPower = {
                Add = 2
            },
            GatherTime = {
                Mul = 1.5
            },
            GatherAmount = {
                Add = 90
            },
            Movespeed = {
                Mul = 0.85
            },
            HoneyProductionTime = {
                Mul = 1.5
            },
            HoneyProductionAmount = {
                Add = -40
            },
            GatherPollinateChance = {
                Add = 1
            }
        },
        GiftedPerk = {
            Type = "BombPower",
            Value = 1.1,
            Op = "Mul",
            Transient = true
        },
        Abilities = { { "Fuzz Bombs", 1 }, { "Buzz Bomb+", 1 }, { "Pollen Haze", 1, true } },
        PassiveAbilityDescriptions = { v11["Fuzzy Coat"] },
        Tastes = {
            Fields = {
                Likes = { "Dandelion Field", "Pine Tree Forest" },
                Hates = { "Pepper Patch" }
            },
            Treats = {
                Likes = { "Pineapple" }
            }
        }
    },
    Buoyant = {
        Description = "Just like a balloon, nothing can keep this bee down. It\'s always ready to party!",
        Rarity = "Mythic",
        ColorType = "Blue",
        ID = 44,
        BonusesDesc = "+200% Energy, +5 Gather Amount, -25% Gather Speed, +70 Convert Amount, +25% Convert Speed, +3 Attack",
        GiftedPerkDesc = "x1.2 Capacity",
        Gifted2DColors = {
            Body = Color3.fromRGB(89, 76, 230),
            Face = Color3.fromRGB(214, 213, 170)
        },
        Bonuses = {
            MaxEnergy = {
                Mul = 3
            },
            GatherAmount = {
                Add = 5
            },
            GatherTime = {
                Mul = 1.25
            },
            HoneyProductionAmount = {
                Add = 70
            },
            HoneyProductionTime = {
                Mul = 0.75
            },
            AttackPower = {
                Add = 3
            },
            BalloonConvertMul = {
                Add = 2
            }
        },
        GiftedPerk = {
            Type = "ContainerSpaceMultiplier",
            Value = 1.2,
            Op = "Mul"
        },
        Abilities = { { "Blue Bomb", 1 }, { "Inflate Balloons", 1 }, { "Surprise Party", 1, true } },
        PassiveAbilityDescriptions = { v11["Balloon Enthusiast"] },
        Tastes = {
            Fields = {
                Likes = { "Bamboo Field", "Blue Flower Field", "Mountain Top Field", "Coconut Field" },
                Hates = {}
            },
            Treats = {
                Likes = { "Blueberry" }
            }
        }
    },
    Precise = {
        Description = "This sharpshooting bee is always on point and expects the same of you.",
        Rarity = "Mythic",
        ColorType = "Red",
        ID = 45,
        BonusesDesc = "+100% Energy, -20% Movespeed, +10 Gather Amount, +5% Critical Chance, +3% Super-Crit Chance, +7 Attack",
        GiftedPerkDesc = "+3% Super-Crit Chance",
        Bonuses = {
            MaxEnergy = {
                Mul = 2
            },
            GatherAmount = {
                Add = 10
            },
            Movespeed = {
                Mul = 0.8
            },
            AttackPower = {
                Add = 7
            },
            CriticalChance = {
                Add = 0.05
            },
            SuperCritChance = {
                Add = 0.03
            }
        },
        GiftedPerk = {
            Type = "SuperCritChance",
            Value = 0.03,
            Op = "Add"
        },
        Abilities = { { "Target Practice", 1 } },
        PassiveAbilityDescriptions = { v11.Sniper },
        Tastes = {
            Fields = {
                Likes = { "Rose Field", "Mountain Top Field" },
                Hates = { "Bamboo Field", "Pine Tree Forest" }
            },
            Treats = {
                Likes = { "SunflowerSeed" }
            }
        }
    }
};
local v14 = 0;
local u15 = {};
local u16 = {};
script:WaitForChild("TopDecals");
script:WaitForChild("RightDecals");
script:WaitForChild("LeftDecals");
local Thumbnails = script:WaitForChild("Thumbnails");
local GiftedThumbnails = script:WaitForChild("GiftedThumbnails");
local BeeModels = game.ReplicatedStorage:WaitForChild("BeeModels");
local GiftedBeeModels = game.ReplicatedStorage:WaitForChild("GiftedBeeModels");

if not false then
    for i, v in pairs(u13) do
        v.Name = i;
        v14 = v14 + 1;
        u15[v14] = v;
        local v17 = i;
        local v18 = v;

        for i2, v2 in pairs(v12) do
            if v18[i2] == nil then
                v18[i2] = v2;
            end;
        end;

        for i2, v2 in pairs(v18.Bonuses) do
            local v19 = v18[i2];

            if v19 == nil then
                error("no stat named " .. i2);
            end;

            if v2.Add then
                v19 = v19 + v2.Add;
            end;

            if v2.Mul then
                v19 = v19 * v2.Mul;
            end;

            v18[i2] = v19;
        end;

        for i2, v2 in pairs(v18.GiftedBonuses) do
            local v20 = 0;

            if v2.Add then
                v20 = v20 + v2.Add;
            end;

            if v2.Mul then
                v20 = v20 * v2.Mul;
            end;

            v18.GiftedBonuses[i2] = v20;
        end;

        local v21 = 1;
        local v22 = 1;

        if v18.ColorType == "Blue" then
            v18.ColorTag = "Blue";
            v21 = 2;
        elseif v18.ColorType == "Red" then
            v18.ColorTag = "Red";
            v22 = 2;
        else
            v18.ColorTag = "Colorless";
        end;

        local GatherAmount = v18.GatherAmount;
        v18.GatherPowers = {
            White = GatherAmount,
            Red = math.floor(GatherAmount * v22 + 0.5),
            Blue = math.floor(GatherAmount * v21 + 0.5)
        };
        v18.GatherMultipliers = {
            White = 1,
            Red = v22,
            Blue = v21
        };

        if v18.ColorType ~= "None" then
            v18[v18.ColorType .. "GatherBonus"] = 2;
        end;

        v18.RarityColor3 = u2[v18.Rarity];
        v18.ColorType3 = u4[v18.ColorType];
        local v23 = Thumbnails:FindFirstChild(v17);

        if v23 then
            v18.Thumbnail = v23.Texture;
        else
            v18.Thumbnail = Thumbnails:FindFirstChild("Basic").Texture;
        end;

        local v24 = GiftedThumbnails:FindFirstChild(v17);

        if v24 then
            v18.GiftedThumbnail = v24.Texture;
        else
            v18.GiftedThumbnail = GiftedThumbnails:FindFirstChild("Basic").Texture;
        end;

        local v25 = BeeModels[v17]:Clone();
        v18.FaceOutline = v25.FaceTexture.Texture;

        if not v18.BodyColor then
            if v25:FindFirstChild("BodyColor") then
                v18.BodyColor = v25.BodyColor.Value;
            else
                v18.BodyColor = v25.Color;
            end;
        end;

        v18.FaceColor = v25.FaceTexture.Color3;
        require(game.ReplicatedStorage.Welder)(v25, {
            Lightweight = true,
            CastShadow = false,
            CanTouch = false
        });
        v25.BodyVelocity.P = 800;
        v25.BodyVelocity.MaxForce = Vector3.new(4000, 4000, 4000);
        local v26 = GiftedBeeModels[v17]:Clone();

        if not v18.GiftedBodyColor then
            if v26:FindFirstChild("BodyColor") then
                v18.GiftedBodyColor = v26.BodyColor.Value;
            else
                local v27;

                if v18.Gifted2DColors then
                    v27 = v18.Gifted2DColors.Body;
                else
                    v27 = v26.Color;
                end;

                v18.GiftedBodyColor = v27;
            end;
        end;

        local v28;

        if v18.Gifted2DColors then
            v28 = v18.Gifted2DColors.Face;
        else
            v28 = v26.FaceTexture.Color3;
        end;

        v18.GiftedFaceColor = v28;
        v18.Model = v25;

        if v18.DiscoveryOdds then
            table.insert(u10, v18);
        end;

        if v18.ID then
            u16[v18.ID] = v18;
        end;

        v18.Tags = {
            "Bee",
            v17 .. " Bee",
            v18.Rarity .. " Bee",
            v18.ColorTag .. " Bee"
        };
    end;
end;

local u29 = {};

function assembleRarityGroup(p30)
    -- upvalues: u13 (copy), u29 (copy)
    local v31 = {};

    for i, _ in pairs(u13) do
        if u13[i].Rarity == p30 then
            table.insert(v31, i);
        end;
    end;

    u29[p30] = v31;
end;

assembleRarityGroup("Common");
assembleRarityGroup("Rare");
assembleRarityGroup("Epic");
assembleRarityGroup("Legendary");
assembleRarityGroup("Mythic");
assembleRarityGroup("Event");

local function v34(p32, p33) -- Line: 3716
    return p32 < p33;
end;

for _, v in pairs(u29) do
    table.sort(v, v34);
end;

local u35 = {};

for _, v in ipairs(u29.Common) do
    table.insert(u35, v);
end;

for _, v in ipairs(u29.Rare) do
    table.insert(u35, v);
end;

for _, v in ipairs(u29.Epic) do
    table.insert(u35, v);
end;

for _, v in ipairs(u29.Legendary) do
    table.insert(u35, v);
end;

for _, v in ipairs(u29.Mythic) do
    table.insert(u35, v);
end;

for _, v in ipairs(u29.Event) do
    table.insert(u35, v);
end;

function u3.GetSorted(p36) -- Line: 3734
    -- upvalues: u35 (copy)
    return u35;
end;

function u3.GetTypes(p37) -- Line: 3745
    -- upvalues: u13 (copy)
    return u13;
end;

function u3.GetByID(p38, p39) -- Line: 3750
    -- upvalues: u16 (copy)
    return u16[p39];
end;

function u3.GetNumberedTypes(p40) -- Line: 3756
    -- upvalues: u15 (copy)
    return u15;
end;

function u3.GetType(p41, p42) -- Line: 3761
    -- upvalues: u13 (copy)
    return u13[p42];
end;

function u3.Get(p43, p44) -- Line: 3765
    -- upvalues: u13 (copy)
    return u13[p44];
end;

function u3.GetAllTypes(p45) -- Line: 3769
    -- upvalues: u13 (copy)
    return u13;
end;

function u3.GetTypesOfRarity(p46, p47) -- Line: 3773
    -- upvalues: u29 (copy)
    return u29[p47];
end;

function u3.GetStat(p48, p49, p50) -- Line: 3778
    -- upvalues: u13 (copy)
    local v51 = u13[p49];

    if v51 then
        return v51[p50];
    end;

    return nil;
end;

function u3.GetGiftedStat(p52, p53, p54) -- Line: 3787
    -- upvalues: u13 (copy)
    local v55 = u13[p53];

    if v55 then
        return v55.GiftedBonuses[p54];
    end;

    return nil;
end;

function u3.GetRarityNames() -- Line: 3796
    -- upvalues: u1 (copy)
    return u1;
end;

function u3.GetRarityColors(p56) -- Line: 3801
    -- upvalues: u2 (copy)
    return u2;
end;

function u3.RarityColor(p57) -- Line: 3806
    -- upvalues: u2 (copy)
    return u2[p57];
end;

function u3.ColorNameToColor3(p58) -- Line: 3810
    -- upvalues: u4 (copy)
    return u4[p58];
end;

function u3.GetColorNames() -- Line: 3814
    -- upvalues: u5 (copy)
    return u5;
end;

function u3.GetAbilityNames(p59) -- Line: 3819
    -- upvalues: u3 (copy)
    local v60 = u3:Get(p59);

    if not v60 then
        return {};
    end;

    if not v60.Abilities then
        return {};
    end;

    local v61 = {};

    for _, v in ipairs(v60.Abilities) do
        table.insert(v61, v[1]);
    end;

    return v61;
end;

function u3.GetTasteFor(p62, p63, p64) -- Line: 3835
    -- upvalues: u13 (copy)
    local v65 = u13[p62];

    if not v65 then
        return nil;
    end;

    local v66 = v65.Tastes[p63];

    if not v65 then
        return nil;
    end;

    for _, v in ipairs(v66.Likes) do
        if v == p64 then
            return "Like";
        end;
    end;

    for _, v in ipairs(v66.Hates) do
        if v == p64 then
            return "Hate";
        end;
    end;

    return nil;
end;

function u3.GetLvlStats(p67, p68) -- Line: 3858
    -- upvalues: u13 (copy)
    local v69 = u13[p67];

    if not v69 then
        return nil;
    end;

    local BonusesPerLevel = require(game.ReplicatedStorage.BeeStats).BonusesPerLevel;
    local v70 = p68 - 1;

    return {
        Gather = 1 + v70 * BonusesPerLevel.Gather,
        Conversion = math.floor(v69.HoneyProductionAmount * (1 + v70 * BonusesPerLevel.Conversion) + 0.5),
        Movespeed = v69.Movespeed * (1 + v70 * BonusesPerLevel.Movespeed),
        Energy = math.floor(v69.MaxEnergy * (1 + v70 * BonusesPerLevel.Energy) + 0.5)
    };
end;

u3.GetLvlStats("Basic", 5);

function u3.GetLvlSummary(p71, p72, p73) -- Line: 3897
    -- upvalues: u3 (copy), u13 (copy)
    local LvlStats = u3.GetLvlStats(p71, p72);

    if not LvlStats then
        return nil;
    end;

    local v74 = {
        Energy = LvlStats.Energy,
        Movespeed = LvlStats.Movespeed
    };
    local v75 = u13[p71];
    local BeeStats = require(game.ReplicatedStorage.BeeStats);
    local GatherAmount = v75.GatherAmount;
    local Conversion = LvlStats.Conversion;

    if p73 then
        GatherAmount = GatherAmount * (1 + BeeStats.GiftedBonuses.Gather);
        Conversion = Conversion * (1 + BeeStats.GiftedBonuses.Conversion);
    end;

    v74.GatherPerSecond = math.floor(GatherAmount * LvlStats.Gather + 0.5) / v75.GatherTime;
    v74.ConversionPerSecond = Conversion / v75.HoneyProductionTime;

    return v74;
end;

function u3.GetTags(p76) -- Line: 3942
    -- upvalues: u3 (copy)
    local v77 = u3:Get(p76);

    if not v77 then
        return { "Bee" };
    end;

    local Tags = v77.Tags;

    return {
        Tags[1],
        Tags[2],
        Tags[3],
        Tags[4]
    };
end;

return u3;