-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {};
local Stickers = require(game.ReplicatedStorage.Stickers);
require(game.ReplicatedStorage.HiveSkinTypes).PushStickers(u2, Stickers.ID_OFFSET_HIVE_SKINS);
require(game.ReplicatedStorage.Cubs.CubSkins).PushStickers(u2, Stickers.ID_OFFSET_CUB_SKINS);
u1.Types = u2;
u2["Test Sticker"] = {
    ID = 1,
    Test = true,
    Image = "rbxassetid://1755366097",
    Description = "This is just a sticker used for testing.",
    CosmeticType = "Sticker"
};
u2["Test Crimson"] = {
    ID = 2,
    Test = true,
    Image = "rbxassetid://1873723985",
    Description = "A squished sticker of Crimson Bee. Sometimes obtained when a Crimson\'s Red Pulse hops many times.",
    CosmeticType = "Sticker"
};
u2["Test Atomic Treat"] = {
    ID = 3,
    Test = true,
    Image = "rbxassetid://4520736128",
    Description = "A sticker representing a rotten looking cookie.",
    CosmeticType = "Sticker"
};
u2.Seeker = {
    ID = 4,
    System = true,
    Image = "rbxassetid://15859974319",
    Description = "A sticker hidden by the Sticker-Seeker.",
    CosmeticType = "Sticker"
};
u2["Yellow Right Arrow"] = {
    ID = 6,
    Image = "rbxassetid://15460472468",
    Description = "A directional indicator.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Instant Bee Gather Conversion",
    PlayerSpread = { 2, 0, 4 },
    DescSources = { "Completing 250 Sticker-Seequer ", "Using the Sticker-Seeker in any field" },
    StackBuffs = { {
            Type = "PollenConversion",
            Value = 0.1,
            Op = "Add",
            Params = {
                Tag = "Bee Gather"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Yellow Left Arrow"] = {
    ID = 7,
    Image = "rbxassetid://15460472604",
    Description = "A directional indicator.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Instant Bee Gather Conversion",
    PlayerSpread = { 2, 1, 4 },
    DescSources = { "Sticker-Seeker Quest Reward", "Using the Sticker-Seeker in any field" },
    StackBuffs = { {
            Type = "PollenConversion",
            Value = 0.1,
            Op = "Add",
            Params = {
                Tag = "Bee Gather"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Wobbly Looker Bee"] = {
    ID = 8,
    Image = "rbxassetid://15460472736",
    Description = "It looked a little too closely.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Critical Power",
    DescSources = { "Found by Looker Bee when gathering while very happy (Extremely Rare)", "Feeding a Neonberry to a Looker Bee (1 in 1,000 chance)" },
    StackBuffs = { {
            Type = "CriticalPower",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Neonberry",
        Amount = 3
    }
};
u2.Window = {
    ID = 9,
    Image = "rbxassetid://15460472901",
    Description = "Turn your hive into a home.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Honey At Hive",
    DescSources = { "Sticker Planter (Uncommon)", "Sticker Printer (Basic Egg, Gold Egg)", "Sticker Sprout (Rare)" },
    StackBuffs = { {
            Type = "HoneyAtHive",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "SoftWax",
        Amount = 3
    }
};
u2["Waxing Crescent Moon"] = {
    ID = 10,
    Image = "rbxassetid://15460473043",
    Description = "Earth\'s sidekick.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Capacity",
    DescSources = { "Chasing Fireflies" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "MoonCharm",
        Amount = 10
    }
};
u2["Walking Stick Nymph"] = {
    ID = 11,
    Image = "rbxassetid://15460473252",
    Description = "It was just born and it\'s coming for you.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Bee Attack",
    DescSources = { "Dropped by Stick Nymphs (Extremely Rare)" },
    StackBuffs = { {
            Type = "BeeAttackMultiplier",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Stinger",
        Amount = 3
    }
};
u2["Uplooking Bear"] = {
    ID = 12,
    Image = "rbxassetid://15460473405",
    Description = "Rolling its eyes? Or stuck in the clouds?",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Critical Power",
    DescSources = { "Using the Sticker-Seeker in any field (Very Rare)", "Sticker Sprout (Very Rare)", "Sticker Printer (Gold Egg)" },
    StackBuffs = { {
            Type = "CriticalPower",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Traffic Light"] = {
    ID = 13,
    Image = "rbxassetid://15460473581",
    Description = "It\'s sending mixed messages.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10,000 Capacity",
    DescSources = { "Found by Shocked Bee while gathering when very happy", "Sticker Sprout (Uncommon)" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Neonberry",
        Amount = 3
    }
};
u2.TNT = {
    ID = 14,
    Image = "rbxassetid://15460473734",
    Description = "Trinitrotoluene.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Bomb Pollen",
    DescSources = { "Found by Demo Bee when gathering while very happy (Uncommon)", "Using any Cannon (1 in 25,000 chance)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Bomb"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "SoftWax",
        Amount = 3
    }
};
u2["Tiny House"] = {
    ID = 15,
    Image = "rbxassetid://15460473858",
    Description = "Demands a minimalist lifestyle.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Convert Rate At Hive",
    DescSources = { "Using the Sticker-Seeker in the starter zone", "Sticker Sprout" },
    StackBuffs = { {
            Type = "ConversionAtHive",
            Value = 0.1,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "SunflowerSeed",
        Amount = 50
    }
};
u2["Thumbs Up Hand"] = {
    ID = 16,
    Image = "rbxassetid://15460473987",
    Description = "Good Job!",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10,000 Capacity",
    PlayerSpread = { 2, 0, 20 },
    DescSources = { "Sticker-Seeker Quest Reward", "Found by Gifted Cool Bee in the Stump Field (Rare)", "Sticker Sprout (Very Rare)" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2.Tadpole = {
    ID = 17,
    Image = "rbxassetid://15460474176",
    Description = "A strange Tadpole Bee without wings.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+3% Bubble Pollen",
    DescSources = { "1 in a million chance to spawn when a Bubble is popped", "Found by Tadpole Bee in the Mushroom Field (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.03,
            Op = "Add",
            Params = {
                Tag = "Bubble"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "BlueExtract",
        Amount = 1
    }
};
u2["Tabby Scratch"] = {
    ID = 18,
    Image = "rbxassetid://15460474326",
    Description = "A demonstration of feline ferocity.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Scratch Pollen",
    DescSources = { "Collecting Tabby Love after max stacks while a Stinger is active (Extremely Rare). The chance increases with Tabby Bee\'s level (From 1 in 10,000 to 1 in 100)." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Tag = "Scratch"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Standing Bean Bug"] = {
    ID = 19,
    Image = "rbxassetid://15460474562",
    Description = "It\'s done with jumping.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Bean Bugs (Very Rare)", "Sticker-Seeker Quest Reward (Extremely Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "JellyBeans",
        Amount = 5
    }
};
u2["Spore Covered Puffshroom"] = {
    ID = 20,
    Image = "rbxassetid://15460474729",
    Description = "Dapper Bear\'s favorite fungus.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Puffshrooms" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "SoftWax",
        Amount = 3
    }
};
u2["Small Shield"] = {
    ID = 21,
    Image = "rbxassetid://15460474929",
    Description = "Could deflect a pebble or two.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.5% Dodge Chance",
    DescSources = { "Dropped by Armored Aphid (Extremely Rare)", "Reward from Robo Bear Challenge (Very Rare)" },
    StackBuffs = { {
            Type = "DodgeChance",
            Value = 0.005,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "HardWax",
        Amount = 1
    }
};
u2["Small Flame"] = {
    ID = 22,
    Image = "rbxassetid://15460475166",
    Description = "Heat up your hive.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+3% Flame Pollen",
    DescSources = { "Found by Fire Bee when gathering while upset (Uncommon)", "Using the Scythe in the Blue Flower Field (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.03,
            Op = "Add",
            Params = {
                Tag = "Flame"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "RedExtract",
        Amount = 1
    }
};
u2["Sitting Green Shirt Bear"] = {
    ID = 23,
    Image = "rbxassetid://15460475388",
    Description = "Nothing interesting about this bear, apart from its shirt.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10,000 Capacity",
    DescSources = { "Found by Bubble Bee in the Clover Field (Uncommon)", "Tacky Planter in the Clover Field (Very Rare)", "Sticker Printer (Gold Egg)", "Sticker Sprout (Extremely Rare)" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Silly Tongue"] = {
    ID = 24,
    Image = "rbxassetid://15460475510",
    Description = "An irreverent gesture.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Honey From Tokens",
    DescSources = { "Found by Rascal Bee in the Pineapple Patch (Uncommon)", "Candy Planter in the Pineapple Patch (Very Rare)" },
    StackBuffs = { {
            Type = "HoneyFromTokens",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Gumdrops",
        Amount = 25
    }
};
u2["Shy Brown Bear"] = {
    ID = 25,
    Image = "rbxassetid://15460475675",
    Description = "He doesn\'t do well in crowds.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.25% Bee Ability Pollen",
    DescSources = { "Completing 123 Brown Bear Quests", "Sticker Printer (Gold Egg)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.0025,
            Op = "Add",
            Params = {
                Tag = "Bee Ability"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "RoyalJelly",
        Amount = 5
    }
};
u2.Saturn = {
    ID = 27,
    Image = "rbxassetid://15460475957",
    Description = "The sixth planet from our Sun.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Mark Ability Pollen",
    DescSources = { "Achievement: Connect 10 Marks at once", "Sticker Sprout (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.01,
            Op = "Add",
            Params = {
                Tag = "Mark Ability"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Round Green Critter"] = {
    ID = 28,
    Image = "rbxassetid://15460476117",
    Description = "A little creature that lives on Sprouts.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Bee Gather Pollen",
    DescSources = { "Sprouts in the Clover Field (Very Rare)", "Using the Sticker-Seeker in the Clover Field (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Bee Gather"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "MagicBean",
        Amount = 1
    }
};
u2["Right Gold Swirl Fleuron"] = {
    ID = 29,
    Image = "rbxassetid://15460476313",
    Description = "A decorative fleurish reserved for the greatest.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.5% Honey Per Pollen",
    PlayerSpread = { 2, 1, 74 },
    DescSources = { "Possible reward for finishing in the top 25 of the Daily Top Honeymaker Leaderboard", "Dropped by Stump Snail (Unfathomably Rare)", "Sticker Printer (Gold Egg, Gifted Gold Egg)" },
    StackBuffs = { {
            Type = "PollenValue",
            Value = 0.005,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Right Facing Stump Snail"] = {
    ID = 30,
    Image = "rbxassetid://15460476433",
    Description = "It scoots clockwise forever.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Stump Field Pollen",
    DescSources = { "Dropped by Stump Snail (Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Zone = "Stump Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Glue",
        Amount = 1
    }
};
u2.Pyramid = {
    ID = 31,
    Image = "rbxassetid://15460476565",
    Description = "This tomb withstands the test of time.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Cactus Field Capacity",
    DescSources = { "Found by Lion Bee in the Cactus Field (Rare)", "Hidden Sticker (Very Rare)", "Sticker Printer (Gold Egg)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.19,
            Op = "Add",
            Params = {
                Zone = "Cactus Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Purple Fleuron"] = {
    ID = 32,
    Image = "rbxassetid://15460476691",
    Description = "A vibrant decorative flourish.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Super Crit Power",
    DescSources = { "Sticker Printer (Mythic Egg, Gifted Mythic Egg)", "Sticker Planter (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "SuperCritPower",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "PurplePotion",
        Amount = 1
    }
};
u2["Pink Cupcake"] = {
    ID = 33,
    Image = "rbxassetid://15460476908",
    Description = "There\'s strawberry jam inside.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.5% Honey Per Goo",
    DescSources = { "Found by Gifted Stubborn Bee in the Strawberry Field (Rare)", "Using the Sticker-Seeker in the Strawberry Field (Extremely Rare)", "Candy Planter in the Strawberry Field (Extremely Rare)", "Sticker Printer (Gold Egg)" },
    StackBuffs = { {
            Type = "HoneyPerGoo",
            Value = 0.005,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Strawberry",
        Amount = 50
    }
};
u2["Peace Sign Hand"] = {
    ID = 34,
    Image = "rbxassetid://15460477173",
    Description = "Could also mean Victory.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Convert Rate",
    PlayerSpread = { 2, 1, 20 },
    DescSources = { "Sticker-Seeker Quest Reward", "Found by Gifted Cool Bee in the Pepper Patch (Rare)", "Sticker Sprout (Very Rare)" },
    StackBuffs = { {
            Type = "BaseProductionRate",
            Value = 0.1,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Panicked Science Bear"] = {
    ID = 35,
    Image = "rbxassetid://15460477388",
    Description = "There was a miscalculation.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Mutated Bee Convert Rate",
    DescSources = { "Found by Radioactive Bees in the Pineapple Patch", "Using a Micro-Converter in the Hive Hub (1 in 500 chance)", "Sticker Sprout (Extremely Rare)" },
    StackBuffs = { {
            Type = "BaseProductionRate",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Mutated Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Enzymes",
        Amount = 1
    }
};
u2["Palm Tree"] = {
    ID = 36,
    Image = "rbxassetid://15460477625",
    Description = "The fronds can weight over 100 pounds.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Coconut Field Capacity",
    DescSources = { "Using the Sticker-Seeker in the Coconut Field (Very Rare)", "Planters in the Coconut Field (Very Rare)", "Was included in the Tropical Bundle in Bee Bear\'s Catalog of Summer 2024" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Coconut Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Coconut",
        Amount = 10
    }
};
u2["Pale Heart"] = {
    ID = 37,
    Image = "rbxassetid://15460477801",
    Description = "A subtle hint of love.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Bee Gather Pollen",
    DescSources = { "Found by Gifted Baby Bee when gathering while very happy (Very Rare)", "Found by Puppy Bee when gathering while very happy (Uncommon)", "Petal Planter in the Strawberry Field (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Bee Gather"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Strawberry",
        Amount = 50
    }
};
u2.Nessie = {
    ID = 38,
    Image = "rbxassetid://15460477943",
    Description = "The lonely beast from Loch Ness.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Event Bee Pollen",
    DescSources = { "Hidden Sticker (Unfathomably Rare)", "Sticker-Seeker Quest Reward (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Event Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2.Moai = {
    ID = 39,
    Image = "rbxassetid://15460478123",
    Description = "One of many famous monolithic islanders.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Capacity",
    DescSources = { "Found by Exhausted Bee when gathering while very happy (Unbelievably Rare)", "Hidden Sticker (Unbelievably Rare)", "Sticker Printer (Silver Egg, Gifted Silver Egg)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Menacing Mantis"] = {
    ID = 40,
    Image = "rbxassetid://15460478252",
    Description = "It\'s praying for your doom.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Pineapple Patch Pollen",
    DescSources = { "Dropped by Mantis (Extremely Rare)", "Found by Rage Bee in the Pine Tree Forest (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Zone = "Pineapple Patch"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "BlueExtract",
        Amount = 1
    }
};
u2["Little Scorpion"] = {
    ID = 41,
    Image = "rbxassetid://15460478405",
    Description = "Sort of looks like a lobster.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Rose Field Pollen",
    DescSources = { "Dropped by Scorpion (Extremely Rare)", "Found by Basic Bee in the Rose Field (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Zone = "Rose Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "RedExtract",
        Amount = 1
    }
};
u2.Lightning = {
    ID = 42,
    Image = "rbxassetid://15460478559",
    Description = "A bolt from the heavens.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Tool Swing Speed",
    DescSources = { "Sticker-Seeker Quest Reward", "Using the Spark Staff in any field (Rare)", "Sticker Planter (Very Rare)" },
    StackBuffs = { {
            Type = "CollectorSpeed",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Micro-Converter",
        Amount = 3
    }
};
u2["Left Gold Swirl Fleuron"] = {
    ID = 43,
    Image = "rbxassetid://15460478724",
    Description = "A decorative fleurish reserved for the greatest.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.5% Honey Per Pollen",
    PlayerSpread = { 2, 0, 74 },
    DescSources = { "Possible reward for finishing in the top 25 of the Daily Top Honeymaker Leaderboard", "Dropped by Stump Snail (Unfathomably Rare)", "Sticker Printer (Gold Egg, Gifted Gold Egg)" },
    StackBuffs = { {
            Type = "PollenValue",
            Value = 0.005,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Launching Rocket"] = {
    ID = 44,
    Image = "rbxassetid://15460478837",
    Description = "The sky is not the limit.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+15,000 Capacity",
    DescSources = { "Found by Gummy Bee in the Clover Field", "Sticker Planter", "Hidden Sticker (Uncommon)", "Sticker Sprout (Uncommon)", "Sticker Printer (Basic Egg)" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 15000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Whirligig",
        Amount = 10
    }
};
u2.Hourglass = {
    ID = 45,
    Image = "rbxassetid://15460478976",
    Description = "A somewhat reliable timekeeping method.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+20,000 Capacity",
    DescSources = { "Using the Wealth Clock (1 in 250 chance)", "The Planter Of Plenty in the Clover Field (Very Rare)", "Sticker Printer (Gold Egg)" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 20000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Honey Bee Bear"] = {
    ID = 46,
    Image = "rbxassetid://15460479124",
    Description = "Its looks are as large as its appetite.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Honey From Tokens",
    DescSources = { "Found by Honey Bee in the Mountain Top Field (Extremely Rare)", "Sticker Planter (Extremely Rare)", "Sticker Printer (Gold Egg, Gifted Gold Egg)" },
    StackBuffs = { {
            Type = "HoneyFromTokens",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Enzymes",
        Amount = 1
    }
};
u2["Green Plus Sign"] = {
    ID = 47,
    Image = "rbxassetid://15460479248",
    Description = "May indicate addition or a pharmacy.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10,000 Capacity",
    DescSources = { "Using the Sticker-Seeker in any field", "Sticker-Seeker Quest Reward", "Sticker Planter", "Hidden Sticker", "Sticker Sprout", "Sticker Printer (Basic Egg)" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Green Check Mark"] = {
    ID = 48,
    Image = "rbxassetid://15460479436",
    Description = "A standard seal of approval.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10,000 Capacity",
    DescSources = { "Using the Sticker-Seeker in any field", "Sticker-Seeker Quest Reward", "Sticker Planter", "Hidden Sticker", "Sticker Sprout", "Sticker Printer (Basic Egg)" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Forward Facing Spider"] = {
    ID = 49,
    Image = "rbxassetid://15460479658",
    Description = "Not enough legs to technically be a spider.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Spider Field Capacity",
    DescSources = { "Dropped from Spider (Extremely Rare)", "Using the Sticker-Seeker in the Spider Field (Extremely Rare)", "Found by Demon Bee when gathering in the Spider Field (Very Rare)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Spider Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Enzymes",
        Amount = 1
    }
};
u2["Fork And Knife"] = {
    ID = 50,
    Image = "rbxassetid://15460479864",
    Description = "The dynamic duo of dining.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% White Field Capacity",
    DescSources = { "Rewarded from Polar Bear Quests (1 in 500 chance)", "Sticker Printer (Silver Egg)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.02,
            Op = "Add",
            Params = {
                Color = "White"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Treat",
        Amount = 500
    }
};
u2["Flying Rad Bee"] = {
    ID = 51,
    Image = "rbxassetid://15460480097",
    Description = "The sun can\'t stop this bee from soaring.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Red Pollen",
    DescSources = { "Found by Rad Bee when gathering while very happy (Extremely Rare)", "Sticker Printer (Silver Egg)", "Sticker Planter (Extremely Rare)", "Sticker Sprout (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Color = "Red"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "RedExtract",
        Amount = 1
    }
};
u2["Flying Ninja Bee"] = {
    ID = 52,
    Image = "rbxassetid://15460480244",
    Description = "A rare sight. Ninja Bee sticks to the shadows.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.25% Bee Movespeed",
    DescSources = { "Found by Ninja Bee when gathering while very happy (Extremely Rare)", "Sticker Printer (Diamond Egg)", "Sticker Planter (Extremely Rare)", "Sticker Sprout (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "BeeMovespeedMultiplier",
            Value = 0.005,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "BlueExtract",
        Amount = 1
    }
};
u2["Flying Magenta Critter"] = {
    ID = 53,
    Image = "rbxassetid://15460480420",
    Description = "A little creature that lives on Sprouts.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Bee Gather Pollen",
    DescSources = { "Sprouts in the Dandelion Field (Very Rare)", "Using the Sticker-Seeker in the Dandelion Field (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Bee Gather"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "MagicBean",
        Amount = 1
    }
};
u2["Flying Brave Bee"] = {
    ID = 54,
    Image = "rbxassetid://15460480608",
    Description = "What monsters see before they go away forever.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2 Rare Bee Attack",
    DescSources = { "Found by Brave Bee when gathering while very happy (Extremely Rare)", "Sticker Printer (Silver Egg)", "Sticker Planter (Extremely Rare)", "Sticker Sprout (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "BeeAttack",
            Value = 2,
            Op = "Add",
            Params = {
                Rarity = "Rare"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Stinger",
        Amount = 3
    }
};
u2["Flying Bee Bear"] = {
    ID = 55,
    Image = "rbxassetid://15460480800",
    Description = "He is flying at over 25,000 MPH.",
    CosmeticType = "Sticker",
    Beesmas = true,
    StackBuffDesc = "+1% Event Bee Pollen",
    DescSources = { "Festive Sprouts (Rare)", "Festive Planter (Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.01,
            Op = "Add",
            Params = {
                Tag = "Event Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2.Eviction = {
    ID = 56,
    Image = "rbxassetid://15460482962",
    Description = "Given to bees when their time is up.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+20,000 Capacity",
    DescSources = { "Discarding a Sticker (1 in 5,000 chance)", "Discarding a Beequip (1 in 2,500 chance)" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 20000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "HardWax",
        Amount = 1
    }
};
u2["Eighth Note"] = {
    ID = 57,
    Image = "rbxassetid://15460483169",
    Description = "Also known as a quaver.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Critical Power",
    DescSources = { "Found by Music Bee when gathering while very happy (Very Rare)", "Sticker Printer (Basic Egg)", "Sticker Planter (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "CriticalPower",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Drooping Stubborn Bee"] = {
    ID = 58,
    Image = "rbxassetid://15460483337",
    Description = "It was forced to go where it didn\'t want to go.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Ability Token Lifespan",
    DescSources = { "Found by Stubborn Bee when gathering while upset (Extremely Rare)", "Feeding a Neonberry to a Stubborn Bee (1 in 1,000 chance)", "Sticker Planter (Extremely Rare)" },
    StackBuffs = { {
            Type = "AbilityTokenLifespan",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Oil",
        Amount = 1
    }
};
u2["Cool Backpack"] = {
    ID = 59,
    Image = "rbxassetid://15460483597",
    Description = "Worn by self-sufficient folk.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Capacity",
    DescSources = { "Mythic Meteors (Extremely Rare)", "Blue Clay Planter in the Mountain Top Field (Extremely Rare)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "BlueExtract",
        Amount = 1
    }
};
u2["Colorful Buttons"] = {
    ID = 60,
    Image = "rbxassetid://15460483804",
    Description = "Resembles a famous gamepad layout.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Convert Rate",
    DescSources = { "Sticker Planter", "Tacky Planter (Rare)", "Hidden Sticker (Uncommon)", "Sticker Printer (Basic Egg)" },
    StackBuffs = { {
            Type = "BaseProductionRate",
            Value = 0.1,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "JellyBeans",
        Amount = 5
    }
};
u2["Chef Hat Polar Bear"] = {
    ID = 61,
    Image = "rbxassetid://15460484053",
    Description = "The hat, a Toque, dates back to the 16th century.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Instant Colorless Bee Conversion",
    DescSources = { "Reward from Polar Bear Quests (1 in 100 chance)" },
    StackBuffs = { {
            Type = "PollenConversion",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Colorless Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Bomber Bee Bear"] = {
    ID = 62,
    Image = "rbxassetid://15460484249",
    Description = "The Hero Bakudan Kuma.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Buzz Bomb Pollen",
    DescSources = { "Found by Bomber Bee in the Mountain Top Field (Extremely Rare)", "Sticker Planter (Extremely Rare)", "Sticker Printer (Silver Egg)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Buzz Bomb"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "LoadedDice",
        Amount = 1
    }
};
u2["Blue Triangle Critter"] = {
    ID = 63,
    Image = "rbxassetid://15460484453",
    Description = "A little creature that lives on Sprouts.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Bee Gather Pollen",
    DescSources = { "Sprouts in the Blue Flower Field (Very Rare)", "Using the Sticker-Seeker in the Blue Flower Field (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Bee Gather"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "MagicBean",
        Amount = 1
    }
};
u2["Blowing Leaf"] = {
    ID = 64,
    Image = "rbxassetid://15460484620",
    Description = "The answer my friend.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% White Pollen",
    DescSources = { "Gathering Leaves in any field (Extremely Rare)", "Dropped by Wild Windy Bee (Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.01,
            Op = "Add",
            Params = {
                Color = "White"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "CloudVial",
        Amount = 3
    }
};
u2["Black Diamond"] = {
    ID = 65,
    Image = "rbxassetid://15460484784",
    Description = "Not for novice skiers.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+3% Critical Power",
    DescSources = { "Dropped by Tunnel Bear (Unbelievably Rare)", "Found by Diamond Bee when gathering while upset (Extremely Rare)", "Sticker Planter (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "CriticalPower",
            Value = 0.03,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "CausticWax",
        Amount = 1
    }
};
u2["Baseball Swing"] = {
    ID = 66,
    Image = "rbxassetid://15460484934",
    Description = "Hit it out of the park.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Sticker-Seeker on fields in the starter zone (Uncommon)", "Sticker Planter", "Sticker Sprout (Uncommon)", "Sticker Printer (Basic Egg)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "JellyBeans",
        Amount = 5
    }
};
u2.Barcode = {
    ID = 67,
    Image = "rbxassetid://15460485138",
    Description = "An omnipresent method of representing data.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Convert Rate",
    DescSources = { "Found by Digital Bee when gathering while very happy (Rare)", "Using the Sticker-Seeker on fields in the 5 Bee Zone (Rare)", "Hidden Sticker (Very Rare)", "Sticker Printer (Silver Egg)" },
    StackBuffs = { {
            Type = "BaseProductionRate",
            Value = 0.1,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "SoftWax",
        Amount = 3
    }
};
u2["Diamond Cluster"] = {
    ID = 69,
    Image = "rbxassetid://15460486642",
    Description = "Bedazzle your hive.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+15% Convert Rate",
    DescSources = { "Found by Diamond Bee in the Mountain Top Field (Extremely Rare)", "Found by Gifted Diamond Bee in any field (Unbelievably Rare)", "Dropped by Diamond Aphid (Very Rare)", "Sticker Printer (Diamond Egg, Gifted Diamond Egg)" },
    StackBuffs = { {
            Type = "BaseProductionRate",
            Value = 0.15,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Yellow Hi"] = {
    ID = 70,
    Image = "rbxassetid://15482553370",
    Description = "English greeting.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Convert Rate",
    DescSources = { "Using the Sticker-Seeker on any field (Uncommon)", "Hidden Sticker (Rare)", "Sticker Planter (Rare)", "Sticker Printer (Basic Egg)" },
    StackBuffs = { {
            Type = "BaseProductionRate",
            Value = 0.1,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Enzymes",
        Amount = 1
    }
};
u2.Tornado = {
    ID = 71,
    Image = "rbxassetid://15482553467",
    Description = "A destructive force of nature.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Tornado Pollen",
    DescSources = { "Dropped by Wild Windy Bee (Extremely Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Tornado"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "CloudVial",
        Amount = 3
    }
};
u2["Tabby From Behind"] = {
    ID = 72,
    Image = "rbxassetid://15482553557",
    Description = "The first thing you see when you wake up.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Critical Power",
    DescSources = { "Feeding a Moon Charm to a Tabby Bee at max Tabby Love. Odds increase with Tabby Bee\'s level (from 1 in 100,000 to 1 in 10,000).", "Sticker Printer (Gold Egg, Gifted Gold Egg)", "Sticker Planter (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "CriticalPower",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Small White Daisy"] = {
    ID = 73,
    Image = "rbxassetid://15482553699",
    Description = "A simple perennial.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% White Pollen",
    DescSources = { "Using Clippers or Scissors in the Spider Field or Pineapple Patch (Rare)", "Found by Hasty Bee in the Spider Field or Pineapple Patch (Uncommon)", "Planters in the Spider Field (Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.01,
            Op = "Add",
            Params = {
                Color = "White"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Honeysuckle",
        Amount = 10
    }
};
u2["Small Pink Tulip"] = {
    ID = 74,
    Image = "rbxassetid://15482553910",
    Description = "Their bulbs can be very valuable.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Mushroom Field Pollen",
    DescSources = { "Using Clippers or Scissors in the Mushroom Field or Strawberry Field (Rare)", "Found by Riley Bee in the Mushroom Field or Strawberry Field (Uncommon)", "Planters in the Strawberry Field (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Zone = "Mushroom Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Honeysuckle",
        Amount = 10
    }
};
u2["Small Dandelion"] = {
    ID = 75,
    Image = "rbxassetid://15482554069",
    Description = "Scientic Name Taraxacum.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Dandelion Field Pollen",
    DescSources = { "Using Clippers or Scissors in the Dandelion Field or Clover Field (Rare)", "Found by Frosty Bee in the Dandelion Field or Clover Field (Uncommon)", "Planters in the Dandelion Field (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Zone = "Dandelion Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Honeysuckle",
        Amount = 10
    }
};
u2["Small Tickseed"] = {
    ID = 222,
    Image = "rbxassetid://15618201288",
    Description = "Much prettier than the name suggests.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Sunflower Field Pollen",
    DescSources = { "Using Clippers or Scissors in the Sunflower Field or Pumpkin Patch (Rare)", "Found by Bucko Bee in the Sunflower Field or Clover Field (Uncommon)", "Planters in the Sunflower Field (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Zone = "Sunflower Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Honeysuckle",
        Amount = 10
    }
};
u2["Red X"] = {
    ID = 76,
    Image = "rbxassetid://15482554400",
    Description = "Demonstrates disdain or a desire for removal.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Convert Rate",
    DescSources = { "Using the Sticker-Seeker on any field (Uncommon)", "Sticker Planter (Rare)", "Hidden Sticker (Uncommon)", "Sticker Printer (Basic Egg)" },
    StackBuffs = { {
            Type = "BaseProductionRate",
            Value = 0.1,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "RedExtract",
        Amount = 1
    }
};
u2["Purple Pointed Critter"] = {
    ID = 77,
    Image = "rbxassetid://15482554502",
    Description = "A little creature that lives on Sprouts.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Bee Gather Pollen",
    DescSources = { "Sprouts in the Cactus Field (Very Rare)", "Using the Sticker-Seeker in the Cactus Field (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Bee Gather"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "MagicBean",
        Amount = 1
    }
};
u2["Pearl Girl"] = {
    ID = 78,
    Image = "rbxassetid://15482554608",
    Description = "A study of a painting by a Dutch master of the Baroque period.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% White Field Capacity",
    DescSources = { "Sticker-Seeker Quest Reward (Extremely Rare)", "Sticker Planter (Unbelievably Rare)", "Sticker Sprout (Unfathomably Rare)", "Sticker Printer (Star Egg)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.03,
            Op = "Add",
            Params = {
                Color = "White"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "SwirledWax",
        Amount = 1
    }
};
u2["Orange Leg Critter"] = {
    ID = 79,
    Image = "rbxassetid://15482554735",
    Description = "A little creature that lives on Sprouts.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Bee Gather Pollen",
    DescSources = { "Sprouts in the Pumpkin Patch (Very Rare)", "Using the Sticker-Seeker in the Pumpkin Patch (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Bee Gather"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "MagicBean",
        Amount = 1
    }
};
u2["Jack-O-Lantern"] = {
    ID = 80,
    Image = "rbxassetid://15482554891",
    Description = "A pumpkin carved for a rarely mentioned Honeyday.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Pumpkin Patch Capacity",
    DescSources = { "Found by Rascal Bee in the Pumpkin Patch (Extremely Rare)", "Using the Sticker-Seeker in the Pumpkin Patch (Very Rare)", "Heat-Treated Planter in the Pumpkin Patch (Rare)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.05,
            Op = "Add",
            Params = {
                Zone = "Pumpkin Patch"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "SoftWax",
        Amount = 3
    }
};
u2["Green SELL"] = {
    ID = 81,
    Image = "rbxassetid://15482554967",
    Description = "Perfect for setting up your own sticker shop.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Convert Rate At Hive",
    DescSources = { "Using the Sticker-Seeker in the starter zone or Hub Field (Rare)", "Sticker Planter (Very Rare)", "Sticker Printer (Basic Egg)" },
    StackBuffs = { {
            Type = "ConversionAtHive",
            Value = 0.1,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Forward Facing Aphid"] = {
    ID = 82,
    Image = "rbxassetid://15482555065",
    Description = "A tiny sap-sipping bug staring you down.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Bee Attack",
    DescSources = { "Dropped by Aphids (Rare)" },
    StackBuffs = { {
            Type = "BeeAttackMultiplier",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "MagicBean",
        Amount = 1
    }
};
u2["Doodle S"] = {
    ID = 83,
    Image = "rbxassetid://15482555178",
    Description = "A really neat geometric shape that only cool people can draw.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10,000 Capacity",
    DescSources = { "Sticker-Seeker Quest Reward (Uncommon)", "Using the Sticker-Seeker on the Spider Field (Rare)", "Hidden Sticker (Uncommon)" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Abstract Color Painting"] = {
    ID = 84,
    Image = "rbxassetid://15482555269",
    Description = "The colored rectangles seem to blur together.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+20,000 Capacity",
    DescSources = { "Sticker-Seeker Quest Reward (Extremely Rare)", "Using the Sticker-Seeker in the Hub Field (Unbelievably Rare)", "Sticker Planter (Unbelievably Rare)", "Sticker Sprout (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 20000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "PurplePotion",
        Amount = 1
    }
};
u2["Black Star"] = {
    ID = 85,
    Image = "rbxassetid://15482555362",
    Description = "From a village in Norway.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+3% Bomb Pollen",
    DescSources = { "Dropped by Tunnel Bear (Unbelievably Rare)", "Sticker-Seeker Quest Reward (Extremely Rare)", "Using the Bronze Star Amulet Generator (1 in 100,000 chance)", "Sticker Printer (Gifted Silver Egg)", "Was purchased in Bee Bear\'s Catalog of 2025 for 10,000 Snowflakes" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.03,
            Op = "Add",
            Params = {
                Tag = "Bomb"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "BlackBalloon",
        Amount = 1
    }
};
u2["Atom Symbol"] = {
    ID = 86,
    Image = "rbxassetid://15482555511",
    Description = "Electrons orbiting a nucleus.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Instant Bomb Conversion",
    DescSources = { "Using the Pulsar in any field (Extremely Rare)", "Found by Radioactive Bees (Very Rare)", "Pesticide Planter (Unbelievably Rare)", "Sticker Printer (Gifted Silver Egg)" },
    StackBuffs = { {
            Type = "PollenConversion",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Bomb"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Neonberry",
        Amount = 5
    }
};
u2.AFK = {
    ID = 87,
    Image = "rbxassetid://15482555722",
    Description = "Away From Keyboard.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Convert Rate At Hive",
    DescSources = { "Awarded after every 24 hours spent in the Hive Hub", "Sticker Sprout (Extremely Rare)", "Sticker Planter (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "ConversionAtHive",
            Value = 0.1,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "RedExtract",
        Amount = 1
    }
};
u2["Killroy With Hair"] = {
    ID = 88,
    Image = "rbxassetid://15482556448",
    Description = "A variation of the proto-meme.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Convert Rate",
    DescSources = { "Hidden Sticker (Very Rare)" },
    StackBuffs = { {
            Type = "BaseProductionRate",
            Value = 0.1,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Alert Icon"] = {
    ID = 89,
    Image = "rbxassetid://15482493052",
    Description = "Let\'s you know something\'s up",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Red Bomb Pollen",
    DescSources = { "Using the Sticker-Seeker in any field (Rare)", "Sticker Planter (Extremely Rare)", "Sticker Sprout (Very Rare)", "Sticker Printer (Gold Egg)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Red Bomb"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Micro-Converter",
        Amount = 3
    }
};
u2["Blob Bumble Bee"] = {
    ID = 90,
    Image = "rbxassetid://15482492928",
    Description = "This fellow is getting a little too mellow.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Blue Bomb Pollen",
    DescSources = { "Found by Mutated Bumble Bees in the Sunflower Field (Very Rare)", "Feeding a Neonberry to a Bumble Bee (1 in 1,000 chance)", "Sticker Printer (Silver Egg, Gifted Silver Egg)", "Sticker Planter (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Blue Bomb"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "BlueExtract",
        Amount = 1
    }
};
u2["Blue And Green Marble"] = {
    ID = 91,
    Image = "rbxassetid://15482492783",
    Description = "A glass orb that kinda resembles the Earth.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Blue Pollen",
    PlayerSpread = { 3, 2 },
    DescSources = { "Sticker-Seeker Quest Reward (Very Rare)", "Using the Sticker-Seeker in any field (Unbelievably Rare)", "Using the Sticker-Seeker in the Hub Field (Extremely Rare)", "Sticker Printer (Silver Egg, Diamond Egg)", "Sticker Planter (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Color = "Blue"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "SmoothDice",
        Amount = 3
    }
};
u2["Blue Beesmas Light"] = {
    ID = 92,
    Image = "rbxassetid://15482492663",
    Description = "A magical LED that exudes the Beesmas aura.",
    CosmeticType = "Sticker",
    Beesmas = true,
    StackBuffDesc = "+2% Blue Pollen",
    DescSources = { "Catching a Blue Falling Beesmas Light (1 in 10,000 chance)", "Purchased in Bee Bear\'s Catalog as a Random Beesmas Light (1 in 4 chance)", "Was a possible reward in the Blinking Gift Box of 2025", "Was included in various previous Beesmas bundles and gift boxes" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Color = "Blue"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Neonberry",
        Amount = 3
    }
};
u2["Wall Crack"] = {
    ID = 93,
    Image = "rbxassetid://15482492393",
    Description = "There might be a problem with your foundation.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Colorless Bee Convert Rate",
    DescSources = { "Sticker-Seeker Quest Reward (Extremely Rare)", "Hidden Sticker (Unbelievably Rare)", "Sticker Printer (Basic Egg)" },
    StackBuffs = { {
            Type = "BaseProductionRate",
            Value = 0.1,
            Op = "Add",
            Params = {
                Color = "Colorless"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Dark Flame"] = {
    ID = 94,
    Image = "rbxassetid://15482492278",
    Description = "Someone\'s burning some cream of tartar.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+3% Flame Pollen",
    DescSources = { "Found by Demon Bee when gathering while upset (Extremely Rare)", "Heat-Treated Planter in the Pine Tree Forest (Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.03,
            Op = "Add",
            Params = {
                Tag = "Flame"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Stinger",
        Amount = 5
    }
};
u2["Desperate Booth"] = {
    ID = 95,
    Image = "rbxassetid://15482492184",
    Description = "Everyone needs a little help sometimes.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Honey From Tokens",
    PlayerSpread = { 5, 2, 5 },
    DescSources = { "Using the Sticker-Seeker in any field (Rare)", "Hidden Sticker", "Sticker Sprout (Rare)" },
    StackBuffs = { {
            Type = "HoneyFromTokens",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Evil Pig"] = {
    ID = 96,
    Image = "rbxassetid://15482492097",
    Description = "An innocuous cartoon gone crazy.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1 Epic Bee Attack",
    PlayerSpread = { 5, 3, 5 },
    DescSources = { "Using the Sticker-Seeker in any field", "Hidden Sticker", "Sticker Sprout (Rare)" },
    StackBuffs = { {
            Type = "BeeAttack",
            Value = 1,
            Op = "Add",
            Params = {
                Rarity = "Epic"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Yellow Coffee Mug"] = {
    ID = 97,
    Image = "rbxassetid://15529300429",
    Description = "The best part of waking up.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Convert Rate",
    DescSources = { "Using the Sticker-Seeker in any field", "Hidden Sticker", "Sticker Planter", "Sticker Printer (Basic Egg)" },
    StackBuffs = { {
            Type = "BaseProductionRate",
            Value = 0.1,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Oil",
        Amount = 1
    }
};
u2["Glowing Smile"] = {
    ID = 98,
    Image = "rbxassetid://15482492019",
    Description = "A happy little case of happenstance.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Capacity",
    DescSources = { "Reward for finishing in the top 25 of the Daily Firefly Chasers Leaderboard", "Chasing Fireflies (Extremely Rare)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Glitter",
        Amount = 1
    }
};
u2["Green Beesmas Light"] = {
    ID = 99,
    Image = "rbxassetid://15482491908",
    Description = "A magical LED that exudes the Beesmas aura.",
    CosmeticType = "Sticker",
    Beesmas = true,
    StackBuffDesc = "+1% Critical Power",
    DescSources = { "Catching a Green Falling Beesmas Light (1 in 10,000 chance)", "Purchased in Bee Bear\'s Catalog as a Random Beesmas Light (1 in 4 chance)", "Was a possible reward in the Blinking Gift Box of 2025", "Was included in various previous Beesmas bundles and gift boxes" },
    StackBuffs = { {
            Type = "CriticalPower",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Neonberry",
        Amount = 3
    }
};
u2["Grey Diamond Logo"] = {
    ID = 100,
    Image = "rbxassetid://15482491802",
    Description = "Fueling Ingenuity. Or something like that.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Event Bee Pollen",
    DescSources = { "Sticker-Seeker Quest Reward (Rare)", "Sticker Sprout (Extremely Rare)", "Sticker Printer (Silver Egg)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Event Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Micro-Converter",
        Amount = 3
    }
};
u2["Grey Shape Companion"] = {
    ID = 101,
    Image = "rbxassetid://15482491636",
    Description = "This peculiar creature subsists purely on a diet of coins.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Honey From Tokens",
    PlayerSpread = { 5, 4, 5 },
    DescSources = { "Using the Sticker-Seeker in any field (Rare)", "Hidden Sticker", "Sticker Sprout (Rare)" },
    StackBuffs = { {
            Type = "HoneyFromTokens",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Interrobang Block"] = {
    ID = 102,
    Image = "rbxassetid://15482491543",
    Description = "Whatever\'s inside will inspire both excitement and confusion.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Critical Power",
    PlayerSpread = { 5, 0, 10 },
    DescSources = { "Using the Sticker-Seeker in any field", "Hidden Sticker", "Sticker Sprout (Rare)" },
    StackBuffs = { {
            Type = "CriticalPower",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Orange Swirled Marble"] = {
    ID = 103,
    Image = "rbxassetid://15482491440",
    Description = "A small glass orb filled with orange-red streaks.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+3% Flame Pollen",
    PlayerSpread = { 3, 0 },
    DescSources = { "Sticker-Seeker Quest Reward (Very Rare)", "Using the Sticker-Seeker in any field (Unbelievably Rare)", "Using the Sticker-Seeker in the Hub Field (Extremely Rare)", "Sticker Printer (Silver Egg, Diamond Egg)", "Sticker Planter (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.03,
            Op = "Add",
            Params = {
                Tag = "Flame"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "SmoothDice",
        Amount = 3
    }
};
u2["Orphan Dog"] = {
    ID = 104,
    Image = "rbxassetid://15482491337",
    Description = "This golden retriever needs a home.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Bee Gather Pollen",
    PlayerSpread = { 5, 1, 10 },
    DescSources = { "Using the Sticker-Seeker in any field", "Hidden Sticker", "Sticker Sprout (Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Bee Gather"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Pizza Delivery Man"] = {
    ID = 105,
    Image = "rbxassetid://15482491192",
    Description = "He\'s hustling in this gig economy.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Red Bee Convert Rate",
    PlayerSpread = { 5, 2, 10 },
    DescSources = { "Using the Sticker-Seeker in any field (Rare)", "Hidden Sticker", "Sticker Sprout" },
    StackBuffs = { {
            Type = "BaseProductionRate",
            Value = 0.1,
            Op = "Add",
            Params = {
                Color = "Red"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Precise Eye"] = {
    ID = 106,
    Image = "rbxassetid://15482491096",
    Description = "An extremely judgemental glare.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Super Crit Power",
    DescSources = { "Spawned after activating all 3 Target Practice targets on the Clover Field (1 in 3,333 chance)", "Sticker Printer (Mythic Egg)" },
    StackBuffs = { {
            Type = "SuperCritPower",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "HardWax",
        Amount = 1
    }
};
u2["Red Beesmas Light"] = {
    ID = 107,
    Image = "rbxassetid://15482490996",
    Description = "A magical LED that exudes the Beesmas aura.",
    CosmeticType = "Sticker",
    Beesmas = true,
    StackBuffDesc = "+2% Red Pollen",
    DescSources = { "Catching a Red Falling Beesmas Light (1 in 10,000 chance)", "Purchased in Bee Bear\'s Catalog as a Random Beesmas Light (1 in 4 chance)", "Was a possible reward in the Blinking Gift Box of 2025", "Was included in various previous Beesmas bundles and gift boxes" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Color = "Red"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Neonberry",
        Amount = 3
    }
};
u2["Red Palm Hand"] = {
    ID = 108,
    Image = "rbxassetid://15482490904",
    Description = "This means it\'s time to stop.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Red Field Capacity",
    DescSources = { "Found by Rage Bee on the Stump Field (Uncommon)", "Using the Sticker-Seeker in any field (Extremely Rare)", "Sticker Planter (Extremely Rare)", "Sticker Printer (Basic Egg, Gifted Gold Egg)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.02,
            Op = "Add",
            Params = {
                Color = "Red"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "HardWax",
        Amount = 1
    }
};
u2["Round Basic Bee"] = {
    ID = 109,
    Image = "rbxassetid://15482490830",
    Description = "An unnaturally rotund sight.",
    CosmeticType = "Sticker",
    StackBuffDesc = "x3 Common Bee Pollen",
    DescSources = { "Reward for finishing in the top 5 of the Daily Basic Bee Pollen Leaderboard", "Found by Mutated Basic Bee in the Pumpkin Patch (Nearly Impossible)", "Feeding a Neonberry to a Basic Bee (Odds increase with level from 1 in 250,000 to 1 in 25,000)", "Sticker Planter (Unfathomably Rare)", "Sticker Printer (Basic Egg)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 3,
            Op = "Mul",
            Params = {
                Tag = "Common Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Basic",
        Amount = 1
    }
};
u2["Shocked Hive Slot"] = {
    ID = 110,
    Image = "rbxassetid://15482490715",
    Description = "It\'s totally real. The bee is lvl 1.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% White Pollen",
    DescSources = { "Found by Shocked Bee in the Mushroom Field (Very Rare)", "Feeding a Neonberry to a Shocked Bee (1 in 1,000 chance)", "Sticker Planter (Extremely Rare)", "Sticker Printer (Gold Egg)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.01,
            Op = "Add",
            Params = {
                Color = "White"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Pineapple",
        Amount = 50
    }
};
u2["Sitting Mother Bear"] = {
    ID = 111,
    Image = "rbxassetid://15482490589",
    Description = "She needs a rest from all that parenting.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.5% Gifted Bee Pollen",
    DescSources = { "Using the Sticker-Seeker in the Sunflower Field (Extremely Rare)", "Hydroponic Planter in the Sunflower Field (Extremely Rare)", "Sticker Printer (Gold Egg)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.01,
            Op = "Add",
            Params = {
                Color = "Gifted Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Small Blue Chick"] = {
    ID = 112,
    Image = "rbxassetid://15482490472",
    Description = "It hatched, yet it\'s still an egg.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Blue Pollen",
    DescSources = { "Dropped from Mondo Chick (Very Rare)", "Sticker Planter (Extremely Rare)", "Sticker Printer (Gold Egg)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Color = "Blue"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "BlueExtract",
        Amount = 1
    }
};
u2.Sprout = {
    ID = 113,
    Image = "rbxassetid://15482490363",
    Description = "Not all sprouts are magical giants.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Capacity",
    DescSources = { "Sprouts (Very Rare)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "MagicBean",
        Amount = 1
    }
};
u2["Squashed Head Bear"] = {
    ID = 114,
    Image = "rbxassetid://15482490209",
    Description = "It got hit by a Mythic Meteor. It\'ll never be the same.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Super Crit Power",
    DescSources = { "Mythic Meteors (Extremely Rare)", "Sticker-Seeker Quest Reward (Extremely Rare)", "Sticker Planter (Extremely Rare)", "Using the Sticker-Seeker in any field (Nearly Impossible)" },
    StackBuffs = { {
            Type = "SuperCritPower",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Bitterberry",
        Amount = 25
    }
};
u2["Taunting Doodle Person"] = {
    ID = 115,
    Image = "rbxassetid://15482490134",
    Description = "The disputed king of groove.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Critical Power",
    DescSources = { "Sticker-Seeker Quest Reward (Extremely Rare)", "Using the Sticker-Seeker in the 15 Bee Zone (Unbelievably Rare)", "Hidden Sticker (Unbelievably Rare)", "Sticker Sprout (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "CriticalPower",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Enzymes",
        Amount = 1
    }
};
u2["Theatrical Intruder"] = {
    ID = 116,
    Image = "rbxassetid://15482490039",
    Description = "It makes an unwelcome dramatic entrance.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Bee Attack",
    PlayerSpread = { 5, 3, 10 },
    DescSources = { "Using the Sticker-Seeker in any field (Rare)", "Hidden Sticker", "Sticker Sprout (Rare)" },
    StackBuffs = { {
            Type = "BeeAttackMultiplier",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Tough Potato"] = {
    ID = 117,
    Image = "rbxassetid://15482489925",
    Description = "It\'s a one-tuber army.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Bee Attack",
    DescSources = { "Sticker-Seeker Quest Reward (Uncommon)", "Hidden Sticker (Uncommon)", "Sticker Sprout (Rare)" },
    StackBuffs = { {
            Type = "BeeAttackMultiplier",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Stinger",
        Amount = 3
    }
};
u2["Triple Exclamation"] = {
    ID = 118,
    Image = "rbxassetid://15482489782",
    Description = "When one just doesn\'t get the point across.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Critical Power",
    DescSources = { "Rolling the same field 3 times in a row with Field Dice", "Sticker Planter (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "CriticalPower",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "LoadedDice",
        Amount = 1
    }
};
u2["Waving Townsperson"] = {
    ID = 119,
    Image = "rbxassetid://15482489671",
    Description = "He greets you to the Roblox top rated sort.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Blue Bee Convert Rate",
    PlayerSpread = { 5, 4, 10 },
    DescSources = { "Using the Sticker-Seeker in any field (Rare)", "Hidden Sticker", "Sticker Sprout (Rare)" },
    StackBuffs = { {
            Type = "BaseProductionRate",
            Value = 0.1,
            Op = "Add",
            Params = {
                Color = "Blue"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2.Wishbone = {
    ID = 120,
    Image = "rbxassetid://15482489588",
    Description = "Snap it for a 50% chance at good luck.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Critical Power",
    DescSources = { "Using the Scythe in the Cactus Field (Very Rare)", "Hidden Sticker (Uncommon)", "Sticker Planter (Uncommon)", "Sticker Printer (Basic Egg)" },
    StackBuffs = { {
            Type = "CriticalPower",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "FieldDice",
        Amount = 5
    }
};
u2["Yellow Beesmas Light"] = {
    ID = 121,
    Image = "rbxassetid://15482489441",
    Description = "A magical LED that exudes the Beesmas aura.",
    CosmeticType = "Sticker",
    Beesmas = true,
    StackBuffDesc = "+10% Convert Rate",
    DescSources = { "Catching a Yellow Falling Beesmas Light (1 in 10,000 chance)", "Purchased in Bee Bear\'s Catalog as a Random Beesmas Light (1 in 4 chance)", "Was a possible reward in the Blinking Gift Box of 2025", "Was included in various previous Beesmas bundles and gift boxes" },
    StackBuffs = { {
            Type = "BaseProductionRate",
            Value = 0.1,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Neonberry",
        Amount = 3
    }
};
u2["Yellow Sticky Hand"] = {
    ID = 122,
    Image = "rbxassetid://15482489237",
    Description = "Lets you grab things from afar maybe a couple times.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.5% Honey Per Goo",
    DescSources = { "Found by Gummy Bee in the Sunflower Field (Very Rare)", "Using Glue in the Hive Hub (1 in 100 chance)", "Sticker Sprout (Extremely Rare)", "Using the Sticker-Seeker in any field (Unbelievably Rare)", "Sticker Printer (Basic Egg, Gold Egg)" },
    StackBuffs = { {
            Type = "HoneyPerGoo",
            Value = 0.005,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Glue",
        Amount = 1
    }
};
u2["Yellow Swirled Marble"] = {
    ID = 123,
    Image = "rbxassetid://15482489075",
    Description = "A small glass orb with a yellow streak through the middle.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.5% Honey Per Pollen",
    PlayerSpread = { 3, 1 },
    DescSources = { "Sticker-Seeker Quest Reward (Very Rare)", "Using the Sticker-Seeker in any field (Unbelievably Rare)", "Using the Sticker-Seeker in the Hub Field (Extremely Rare)", "Sticker Printer (Silver Egg, Diamond Egg)" },
    StackBuffs = { {
            Type = "PollenValue",
            Value = 0.005,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "SmoothDice",
        Amount = 3
    }
};
u2["Yellow Walking Wiggly Person"] = {
    ID = 124,
    Image = "rbxassetid://15482553280",
    Description = "It struts around without a care in the world.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Movement Collection Pollen",
    DescSources = { "Achievement: Walk on a specific flower in the Starter Zone, 5 Bee Zone, or 10 Bee Zone with the Basic Boots (different flower for each player)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Movement Collection"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Gumdrops",
        Amount = 25
    }
};
u2["Bear Bee Offer"] = {
    ID = 125,
    Image = "rbxassetid://15482930304",
    Description = "Only available for a limited time! (your lifespan)",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Event Bee Pollen",
    DescSources = { "Found by Gifted Bear Bee in the Pineapple Patch (Extremely Rare)", "Feeding a Star Treat to an already Gifted Bear Bee (1 in 3 chance)", "Sticker Planter (Unbelievably Rare)", "Sticker Sprout (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Event Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Young Elf"] = {
    ID = 126,
    Image = "rbxassetid://15482934195",
    Description = "He\'ll gain more polygons as he ages.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Ungifted Bee Pollen",
    DescSources = { "Using the Sticker-Seeker in the Cactus Field (Very Rare)", "Sticker Planter on the Cactus Field (Uncommon)", "Hidden Sticker" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Ungifted Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "PaperPlanter",
        Amount = 5
    }
};
u2["Stretched Head Bear"] = {
    ID = 127,
    Image = "rbxassetid://15482934333",
    Description = "Its head was nearly blown off by a Windy Bee. It\'ll never be the same.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Super Crit Power",
    DescSources = { "Dropped by Wild Windy Bee (Extremely Rare)", "Sticker-Seeker Quest Reward (Extremely Rare)", "Sticker Planter (Extremely Rare)", "Using the Sticker-Seeker in any field (Nearly Impossible)" },
    StackBuffs = { {
            Type = "SuperCritPower",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Bitterberry",
        Amount = 25
    }
};
u2["Standing Beekeeper"] = {
    ID = 128,
    Image = "rbxassetid://15482934402",
    Description = "It\'s just standing there when it should be making honey.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% White Pollen",
    DescSources = { "Achievement: Equip certain gear from Top Bear\'s Shop, then wait a while", "Sticker Planter (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Color = "White"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Oil",
        Amount = 1
    }
};
u2["Simple Skyscraper"] = {
    ID = 129,
    Image = "rbxassetid://15482934482",
    Description = "High density living.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Honey At Hive",
    DescSources = { "Using the Sticker-Seeker on the Mountain Top Field (Rare)", "Sticker Planter (Uncommon)", "Sticker Printer (Basic Egg)", "Sticker Sprout (Rare)" },
    StackBuffs = { {
            Type = "HoneyAtHive",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Micro-Converter",
        Amount = 3
    }
};
u2["Simple Mountain"] = {
    ID = 130,
    Image = "rbxassetid://15482934581",
    Description = "It simply dominates the landscape.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Mountain Top Field Capacity",
    DescSources = { "Found by Basic Bee in the Mountain Top Field (Rare)", "Puffshrooms on the Mountain Top Field (Rare)", "Sticker Planter on the Mountain Top Field (Rare)", "Using the Sticker-Seeker on the Mountain Top Field (Rare)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.19,
            Op = "Add",
            Params = {
                Zone = "Mountain Top Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Whirligig",
        Amount = 10
    }
};
u2["Red Doodle Person"] = {
    ID = 131,
    Image = "rbxassetid://15482934708",
    Description = "Spontaneously shows up in subways.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Red Field Capacity",
    DescSources = { "Red Clay Planter (Unbelievably Rare)", "Using a Red Extract in the Hive Hub (1 in 1,000 chance)", "Hidden Sticker (Very Rare)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.02,
            Op = "Add",
            Params = {
                Color = "Red"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "RedExtract",
        Amount = 1
    }
};
u2["Prehistoric Hand"] = {
    ID = 132,
    Image = "rbxassetid://15482934870",
    Description = "The handprint of someone who sadly never got to play ROBLOX.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+20% Convert Rate",
    PlayerSpread = { 2, 0, 11 },
    DescSources = { "Sticker-Seeker Quest Reward (Extremely Rare)", "Using the Sticker-Seeker in the 35 Bee Zone (Very Rare)", "Sticker Planter in the 35 Bee Zone (Very Rare)", "Hidden Sticker (Extremely Rare)", "Sticker Printer (Gifted Gold Egg)" },
    StackBuffs = { {
            Type = "BaseProductionRate",
            Value = 0.2,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "HardWax",
        Amount = 1
    }
};
u2["Prehistoric Boar"] = {
    ID = 133,
    Image = "rbxassetid://15482935014",
    Description = "A drawing of a certified non-GMO pig.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Capacity",
    PlayerSpread = { 2, 1, 11 },
    DescSources = { "Sticker-Seeker Quest Reward (Extremely Rare)", "Using the Sticker-Seeker in the 35 Bee Zone (Very Rare)", "Sticker Planter in the 35 Bee Zone (Very Rare)", "Hidden Sticker (Extremely Rare)", "Sticker Printer (Gifted Gold Egg)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "HardWax",
        Amount = 1
    }
};
u2.Giraffe = {
    ID = 135,
    Image = "rbxassetid://15482935577",
    Description = "Its neck is long so that it can see over horses standing in front of it.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Convert Rate",
    DescSources = { "Using the Sticker-Seeker in the 15 Bee Zone", "Hidden Sticker (Uncommon)", "Sticker Planter (Uncommon)", "Sticker Printer (Basic Egg, Gold Egg)", "Sticker Sprout" },
    StackBuffs = { {
            Type = "BaseProductionRate",
            Value = 0.1,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Fuzz Bomb"] = {
    ID = 136,
    Image = "rbxassetid://15482935685",
    Description = "They look sharp and spikey, but it\'s just an illusion.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Buzz Bomb Pollen",
    DescSources = { "Found by Fuzzy Bee in the Bamboo Field (Extremely Rare)", "Popping Fuzz Bombs on the Bamboo Field (1 in 10,000 chance)", "Sticker Printer (Mythic Egg)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Buzz Bomb"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Oil",
        Amount = 1
    }
};
u2["Festive Pufferfish"] = {
    ID = 137,
    Image = "rbxassetid://15482935830",
    Description = "They call him ol\' Saint Puff.",
    CosmeticType = "Sticker",
    Beesmas = true,
    StackBuffDesc = "+2% Bomb Pollen",
    DescSources = { "Included in the Puffy Gift Box", "Was included in the Saint Puff\'s Pack in Bee Bear\'s Catalog of 2025", "Was included in the Pokey Gift Box of 2024", "Reward from Bee Bear\'s 17th quest of Winter 24/25" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Bomb"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Cyan Decorative Border"] = {
    ID = 138,
    Image = "rbxassetid://15482935937",
    Description = "Resembles a snazzy M. Works well on trims.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.5% Honey Per Pollen",
    DescSources = { "Mega Memory Match (Extremely Rare)", "Sticker Planter (Unbelievably Rare)", "Sticker Printer (Diamond Egg, Gifted Silver Egg, Gifted Diamond Egg)" },
    StackBuffs = { {
            Type = "PollenValue",
            Value = 0.005,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Cop And Robber"] = {
    ID = 139,
    Image = "rbxassetid://15482936051",
    Description = "The criminal modded a smartphone to sideload apps.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.5 Blue Bee Attack",
    PlayerSpread = { 5, 0, 5 },
    DescSources = { "Using the Sticker-Seeker in any field (Rare)", "Hidden Sticker" },
    StackBuffs = { {
            Type = "BeeAttack",
            Value = 0.5,
            Op = "Add",
            Params = {
                Color = "Blue"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["4-Pronged Vector Bee"] = {
    ID = 140,
    Image = "rbxassetid://15482936154",
    Description = "When the Mythic Egg gets the math wrong.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Mark Ability Pollen",
    DescSources = { "Sticker-Seeker Quest Reward (Extremely Rare)", "Feeding a Neonberry to a Vector Bee (1 in 2,500 chance)", "Sticker Printer (Mythic Egg, Gifted Mythic Egg)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.01,
            Op = "Add",
            Params = {
                Tag = "Mark Ability"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Purple 4-Point Flower"] = {
    ID = 141,
    Image = "rbxassetid://15482936837",
    Description = "A tall and angular indigo blossom.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Super Crit Power",
    DescSources = { "Using Clippers or Scissors in the Hub Field (Unbelievably Rare)", "Using a Purple Potion in the Hive Hub (1 in 250 chance)", "Sticker Printer (Mythic Egg)" },
    StackBuffs = { {
            Type = "SuperCritPower",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Classic Killroy"] = {
    ID = 142,
    Image = "rbxassetid://15482936952",
    Description = "The sneaky sniffing proto-meme.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% White Pollen",
    DescSources = { "Hidden Sticker" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.01,
            Op = "Add",
            Params = {
                Color = "White"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Simple Sun"] = {
    ID = 143,
    Image = "rbxassetid://15484768616",
    Description = "It sustains almost all life on Earth.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Convert Rate",
    DescSources = { "Using the Sticker-Seeker in any field", "Hidden Sticker", "Sticker Planter", "Sticker Printer (Basic Egg, Gold Egg)" },
    StackBuffs = { {
            Type = "BaseProductionRate",
            Value = 0.1,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["White Flag"] = {
    ID = 144,
    Image = "rbxassetid://15529300591",
    Description = "Let the world know you\'ve given up.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% White Pollen",
    DescSources = { "Using the Rake in the Spider Field (Rare)", "Sticker Planter on the Spider Field (Rare)", "Hidden Sticker" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Color = "White"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Oil",
        Amount = 1
    }
};
u2["Virgo Star Sign"] = {
    ID = 145,
    Image = "rbxassetid://15529300776",
    Description = "Analytical, meticulous, practical, superstitious.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Capacity",
    DescSources = { "Chasing Fireflies between August 23 and September 22 (Unbelievably Rare)", "Mythic Meteors between August 23 and September 22 (Unbelievably Rare)", "Using a Star Jelly between August 23 and September 22 (1 in 1,000 chance)", "Using the Sticker-Seeker in the Bamboo Field during Nighttime (Unfathomably Rare)", "Sticker Printer (Star Eggs, most Gifted Eggs)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Glitter",
        Amount = 1
    }
};
u2["Taurus Star Sign"] = {
    ID = 147,
    Image = "rbxassetid://15529300924",
    Description = "Stubborn, sensual, loyal, superstitious.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Capacity",
    DescSources = { "Chasing Fireflies between April 20 and May 20 (Unbelievably Rare)", "Mythic Meteors between April 20 and May 20 (Unbelievably Rare)", "Using a Star Jelly between April 20 and May 20 (1 in 1,000 chance)", "Using the Sticker-Seeker in the Rose Field during Nighttime (Unfathomably Rare)", "Sticker Printer (Star Eggs, most Gifted Eggs)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Glitter",
        Amount = 1
    }
};
u2["Standing Caterpillar"] = {
    ID = 148,
    Image = "rbxassetid://15529301041",
    Description = "Wiggling its way up in life.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Rare Bee Pollen",
    DescSources = { "Using Super-Scooper in the Pineapple Patch (Uncommon)", "Sticker Planter on the Pineapple Patch", "Hidden Sticker" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Rare Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Enzymes",
        Amount = 1
    }
};
u2["Shrugging Heart"] = {
    ID = 149,
    Image = "rbxassetid://15529301296",
    Description = "It doesn\'t know what it loves.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Red Pollen",
    DescSources = { "Using the Sticker-Seeker in the Rose Field (Very Rare)", "Hidden Sticker (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Color = "Red"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "RedExtract",
        Amount = 1
    }
};
u2["Shining Halo"] = {
    ID = 150,
    Image = "rbxassetid://15529301414",
    Description = "Bestowed upon the divine.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.5% Pollen",
    DescSources = { "Sticker-Seeker Quest Reward (Very Rare)", "Sticker Planter (Extremely Rare)", "Sticker Sprout (Extremely Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.005,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Glitter",
        Amount = 1
    }
};
u2["Scorpio Star Sign"] = {
    ID = 151,
    Image = "rbxassetid://15529301538",
    Description = "Intense, secretive, passionate, superstitious.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Capacity",
    DescSources = { "Chasing Fireflies between October 23 and November 21 (Unbelievably Rare)", "Mythic Meteors between October 23 and November 21 (Unbelievably Rare)", "Using a Star Jelly between October 23 and November 21 (1 in 1,000 chance)", "Using the Sticker-Seeker in the Spider Field during Nighttime (Unfathomably Rare)", "Sticker Printer (Star Eggs, most Gifted Eggs)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Glitter",
        Amount = 1
    }
};
u2["Sagittarius Star Sign"] = {
    ID = 152,
    Image = "rbxassetid://15529301645",
    Description = "Adventurous, optimistic, blunt, superstitious.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Capacity",
    DescSources = { "Chasing Fireflies between November 22 and December 21 (Unbelievably Rare)", "Mythic Meteors between November 22 and December 21 (Unbelievably Rare)", "Using a Star Jelly between November 22 and December 21 (1 in 1,000 chance)", "Using the Sticker-Seeker in the Mountain Top Field during Nighttime (Unfathomably Rare)", "Sticker Printer (Star Eggs, most Gifted Eggs)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Glitter",
        Amount = 1
    }
};
u2["Rubber Duck"] = {
    ID = 153,
    Image = "rbxassetid://15529301745",
    Description = "Squeeks instead of quacks.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Rare Bee Pollen",
    DescSources = { "Using the Sticker-Seeker in any field", "Hidden Sticker", "Sticker Planter", "Sticker Printer (Basic Egg)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Tag = "Rare Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Royal Symbol"] = {
    ID = 154,
    Image = "rbxassetid://15529301903",
    Description = "For when you can\'t be conveyed in words.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Super Crit Power",
    DescSources = { "Mythic Meteors (Unbelievably rare)", "Sticker Printer (Gifted Mythic Egg)" },
    StackBuffs = { {
            Type = "SuperCritPower",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "PurplePotion",
        Amount = 1
    }
};
u2["Royal Bear"] = {
    ID = 155,
    Image = "rbxassetid://15529302054",
    Description = "From before democracy revolutionized the mountain.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Super Crit Power",
    DescSources = { "Sticker-Seeker Quest Reward (Extremely Rare)", "Sticker Printer (Mythic Egg, Gifted Mythic Egg)" },
    StackBuffs = { {
            Type = "SuperCritPower",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "PurplePotion",
        Amount = 1
    }
};
u2["Right Shining Diamond Fleuron"] = {
    ID = 156,
    Image = "rbxassetid://15529302210",
    Description = "A pompous flourish.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.5% Honey Per Pollen",
    PlayerSpread = { 2, 1, 95 },
    DescSources = { "Possible reward for finishing in the top 25 of the Daily Blue Pollen Leaderboard", "Sticker Printer (Diamond Egg, Gifted Diamond Egg)" },
    StackBuffs = { {
            Type = "PollenValue",
            Value = 0.005,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Left Mythic Gem Fleuron"] = {
    ID = 157,
    Image = "rbxassetid://15529302363",
    Description = "An incredible statement piece.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.5% Honey Per Pollen",
    PlayerSpread = { 2, 0, 84 },
    DescSources = { "Possible reward for finishing in the top 25 of the Daily Red Pollen Leaderboard", "Sticker Printer (Mythic Egg, Gifted Mythic Egg)" },
    StackBuffs = { {
            Type = "PollenValue",
            Value = 0.005,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2.Rhubarb = {
    ID = 158,
    Image = "rbxassetid://15529302537",
    Description = "Good for pies and cobblers.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Bee Gather Pollen",
    DescSources = { "Using the Petal Wand in Pineapple Patch (Rare)", "Gathering Leaves in the Pineapple Patch (Extremely Rare)", "Sticker Printer (Basic Egg, Gold Egg)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Bee Gather"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Pineapple",
        Amount = 50
    }
};
u2["Red Wailing Cry"] = {
    ID = 159,
    Image = "rbxassetid://15529302667",
    Description = "Pure agony expressed.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Instant Red Bee Conversion",
    DescSources = { "Achievement: Use 100,000 Royal Jellies in a row without getting a Mythic Bee", "Dropped by Rage Aphid (Extremely Rare)" },
    StackBuffs = { {
            Type = "PollenConversion",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Red Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Stinger",
        Amount = 3
    }
};
u2["Grey Raining Cloud"] = {
    ID = 160,
    Image = "rbxassetid://15529302771",
    Description = "A storm\'s a-brewing.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Blue Pollen",
    DescSources = { "Using a Cloud Vial on the Clover Field (1 in 250 chance)", "Dropped by Wild Windy Bee (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Color = "Blue"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "CloudVial",
        Amount = 3
    }
};
u2["Prism Painting"] = {
    ID = 161,
    Image = "rbxassetid://15529302907",
    Description = "All colors you can see exists in white light.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Legendary Bee Pollen",
    PlayerSpread = { 2, 0, 13 },
    DescSources = { "Sticker-Seeker Quest Reward (Very Rare)", "Sticker Sprout (Extremely Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Legendary Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Pisces Star Sign"] = {
    ID = 162,
    Image = "rbxassetid://15529302996",
    Description = "Dreamy, empathetic, artistic, superstitious.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Capacity",
    DescSources = { "Chasing Fireflies between February 19 and March 20 (Unbelievably Rare)", "Mythic Meteors between February 19 and March 20 (Unbelievably Rare)", "Using a Star Jelly between February 19 and March 20 (1 in 1,000 chance)", "Using the Sticker-Seeker in the Pineapple Patch during Nighttime (Unfathomably Rare)", "Sticker Printer (Star Eggs, most Gifted Eggs)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Glitter",
        Amount = 1
    }
};
u2["Pink Chair"] = {
    ID = 163,
    Image = "rbxassetid://15529303094",
    Description = "Vibrant and functional.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.25% Bee Ability Pollen",
    DescSources = { "Sticker-Seeker Quest Reward (Very Rare)", "Found by Shy Bee when gathering while very happy (Extremely Rare)", "Sticker Planter (Extremely Rare)", "Sticker Printer (Basic Egg, Silver Egg)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.0025,
            Op = "Add",
            Params = {
                Tag = "Bee Ability"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Orange Step Array"] = {
    ID = 164,
    Image = "rbxassetid://15529303251",
    Description = "A structure from another world.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5 Convert Amount",
    PlayerSpread = { 2, 0, 17 },
    DescSources = { "Sticker-Seeker Quest Reward (Very Rare)", "Found by Hasty Bee when gathering while very happy (Very Rare)", "Using the Sticker-Seeker in the Sunflower Field or Pumpkin Patch (Extremely Rare)", "Sticker Planter (Extremely Rare)", "Sticker Printer (Gold Egg)" },
    StackBuffs = { {
            Type = "BaseConversionRate",
            Value = 5,
            Op = "Add",
            Transient = false
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Enzymes",
        Amount = 1
    }
};
u2["Orange Green Tri Deco"] = {
    ID = 165,
    Image = "rbxassetid://15529303377",
    Description = "Snazzy and sharp.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5 Convert Amount",
    PlayerSpread = { 2, 1, 17 },
    DescSources = { "Sticker-Seeker Quest Reward (Very Rare)", "Using the Sticker-Seeker in the Dandelion Field or Pumpkin Patch (Extremely Rare)", "Puffshrooms on the Pumpkin Patch (Extremely Rare)", "Sticker Planter (Extremely Rare)", "Sticker Printer (Gold Egg)" },
    StackBuffs = { {
            Type = "BaseConversionRate",
            Value = 5,
            Op = "Add",
            Transient = false
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Enzymes",
        Amount = 1
    }
};
u2["Mythic M"] = {
    ID = 166,
    Image = "rbxassetid://15529303572",
    Description = "The M stands for Most useful bee.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Mythic Bee Pollen",
    DescSources = { "Reward for finishing in the top 25 of the Daily Mythic Bee Pollen Leaderboard", "Sticker Printer (Mythic Egg, Gifted Mythic Egg)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.01,
            Op = "Add",
            Params = {
                Tag = "Mythic Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Libra Star Sign"] = {
    ID = 167,
    Image = "rbxassetid://15529303721",
    Description = "Diplomatic, elegant, social, superstitious.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Capacity",
    DescSources = { "Chasing Fireflies between September 23 and October 22 (Unbelievably Rare)", "Mythic Meteors between September 23 and October 22 (Unbelievably Rare)", "Using a Star Jelly between September 23 and October 22 (1 in 1,000 chance)", "Using the Sticker-Seeker in the Blue Flower Field during Nighttime (Unfathomably Rare)", "Sticker Printer (Star Eggs, most Gifted Eggs)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Glitter",
        Amount = 1
    }
};
u2["Leo Star Sign"] = {
    ID = 168,
    Image = "rbxassetid://15529303897",
    Description = "Dramatic, outgoing, vain, superstitious.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Capacity",
    DescSources = { "Chasing Fireflies between September July 23 and August 22 (Unbelievably Rare)", "Mythic Meteors between July 23 and August 22 (Unbelievably Rare)", "Using a Star Jelly between July 23 and August 22 (1 in 1,000 chance)", "Using the Sticker-Seeker in the Sunflower Field during Nighttime (Unfathomably Rare)", "Sticker Printer (Star Eggs, most Gifted Eggs)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Glitter",
        Amount = 1
    }
};
u2["Left Shining Diamond Fleuron"] = {
    ID = 169,
    Image = "rbxassetid://15529304062",
    Description = "A pompous flourish.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.5% Honey Per Pollen",
    PlayerSpread = { 2, 0, 95 },
    DescSources = { "Possible reward for finishing in the top 25 of the Daily Blue Pollen Leaderboard", "Sticker Printer (Diamond Egg, Gifted Diamond Egg)" },
    StackBuffs = { {
            Type = "PollenValue",
            Value = 0.005,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Right Mythic Gem Fleuron"] = {
    ID = 170,
    Image = "rbxassetid://15529304162",
    Description = "An incredible statement piece.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.5% Honey Per Pollen",
    PlayerSpread = { 2, 1, 84 },
    DescSources = { "Possible reward for finishing in the top 25 of the Daily Red Pollen Leaderboard", "Sticker Printer (Mythic Egg, Gifted Mythic Egg)" },
    StackBuffs = { {
            Type = "PollenValue",
            Value = 0.005,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Green Circle"] = {
    ID = 171,
    Image = "rbxassetid://15529304300",
    Description = "For novice skiers.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Critical Power",
    DescSources = { "Found by Commander Bee when gathering while very happy (Uncommon)", "Sticker Sprout (Uncommon)", "Sticker Planter (Rare)", "Sticker Printer (Basic Egg, Silver Egg, Gold Egg)" },
    StackBuffs = { {
            Type = "CriticalPower",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Gemini Star Sign"] = {
    ID = 172,
    Image = "rbxassetid://15529304439",
    Description = "Talkative, curious, intelligent, superstitious.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Capacity",
    DescSources = { "Chasing Fireflies between May 21 and June 20 (Unbelievably Rare)", "Mythic Meteors between May 21 and June 20 (Unbelievably Rare)", "Using a Star Jelly between May 21 and June 20  (1 in 1,000 chance)", "Using the Sticker-Seeker in the Dandelion Field during Nighttime (Unfathomably Rare)", "Sticker Printer (Star Eggs, most Gifted Eggs)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Glitter",
        Amount = 1
    }
};
u2["Diamond Trim"] = {
    ID = 173,
    Image = "rbxassetid://15529309006",
    Description = "For hives overflowing with wealth.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.5% Honey Per Pollen",
    DescSources = { "Dropped by Diamond Aphid (Uncommon)", "Sticker Printer (Diamond Egg, Gifted Diamond Egg)" },
    StackBuffs = { {
            Type = "PollenValue",
            Value = 0.005,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Diamond Diamond Bee"] = {
    ID = 174,
    Image = "rbxassetid://15529309170",
    Description = "It took its name too literally.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Mutated Bee Convert Rate",
    DescSources = { "Found by Gifted Diamond Bee on the Mountain Top Field (Unbelievably Rare)", "Feeding a Neonberry to a Diamond Bee (1 in 2,500 chance)", "Sticker Planter (Unbelievably Rare)", "Sticker Printer (Gifted Diamond Egg)" },
    StackBuffs = { {
            Type = "BaseProductionRate",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Mutated Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Dapper From Above"] = {
    ID = 175,
    Image = "rbxassetid://15529309333",
    Description = "What most others see when talking to him.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.5% Pollen",
    DescSources = { "Achievement: Tacky Planter chain involving 5 different fields...", "Awarded to the top 5 Daily Nectar Collectors", "Sticker-Seeker Quest Reward (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.005,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "TicketPlanter",
        Amount = 1
    }
};
u2["Cyan Hilted Sword"] = {
    ID = 176,
    Image = "rbxassetid://15529309468",
    Description = "Defend your hive in style.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Bee Attack",
    DescSources = { "Awarded to top 5 Daily Fastest Coconut Crab Slayers", "Dropped by Coconut Crab (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "BeeAttackMultiplier",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Stinger",
        Amount = 10
    }
};
u2["Capricorn Star Sign"] = {
    ID = 177,
    Image = "rbxassetid://15529309703",
    Description = "Disciplined, ambitious, cautious, superstitious.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Capacity",
    DescSources = { "Chasing Fireflies between December 22 and January 19 (Unbelievably Rare)", "Mythic Meteors between December 22 and January 19 (Unbelievably Rare)", "Using a Star Jelly between December 22 and January 19 (1 in 1,000 chance)", "Using the Sticker-Seeker in the Stump Field during Nighttime (Unfathomably Rare)", "Sticker Printer (Star Eggs, most Gifted Eggs)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Glitter",
        Amount = 1
    }
};
u2["Blue Square"] = {
    ID = 178,
    Image = "rbxassetid://15529309901",
    Description = "For the skiers inbetween.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Critical Power",
    DescSources = { "Found by Bumble Bee when gathering while very happy (Uncommon)", "Sticker Planter (Very Rare)", "Sticker Printer (Basic, Silver, and Gold Eggs)" },
    StackBuffs = { {
            Type = "CriticalPower",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Banana Painting"] = {
    ID = 179,
    Image = "rbxassetid://15529310090",
    Description = "Painted on a Sunday morning.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Legendary Bee Pollen",
    PlayerSpread = { 2, 1, 13 },
    DescSources = { "Sticker-Seeker Quest Reward (Very Rare)", "Sticker Sprout (Extremely Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Legendary Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Cancer Star Sign"] = {
    ID = 180,
    Image = "rbxassetid://15529310183",
    Description = "Emotional, nurturing, moody, superstitious.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Capacity",
    DescSources = { "Chasing Fireflies between June 22 and July 22 (Unbelievably Rare)", "Mythic Meteors between June 22 and July 22 (Unbelievably Rare)", "Using a Star Jelly between June 22 and July 22 (1 in 1,000 chance)", "Using the Sticker-Seeker in the Stump Field during Nighttime (Unfathomably Rare)", "Sticker Printer (Star Eggs, most Gifted Eggs)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Glitter",
        Amount = 1
    }
};
u2["Aries Star Sign"] = {
    ID = 181,
    Image = "rbxassetid://15529310326",
    Description = "Bold, energetic, confident, superstitious.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Capacity",
    DescSources = { "Chasing Fireflies between March 21 and April 19 (Unbelievably Rare)", "Mythic Meteors between March 21 and April 19 (Unbelievably Rare)", "Using a Star Jelly between March 21 and April 19 (1 in 1,000 chance)", "Using the Sticker-Seeker in the Pepper Patch (Unfathomably Rare)", "Sticker Printer (Star Eggs, most Gifted Eggs)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Glitter",
        Amount = 1
    }
};
u2["Aquarius Star Sign"] = {
    ID = 182,
    Image = "rbxassetid://15529310452",
    Description = "Innovative, detached, eccentric, superstitious.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Capacity",
    DescSources = { "Chasing Fireflies between January 20 and February 18 (Unbelievably Rare)", "Mythic Meteors between January 20 and February 18 (Unbelievably Rare)", "Using a Star Jelly between January 20 and February 18 (1 in 1,000 chance)", "Using the Sticker-Seeker in the Mushroom Field during Nighttime (Unfathomably Rare)", "Sticker Printer (Star Eggs, most Gifted Eggs)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Glitter",
        Amount = 1
    }
};
u2["Yellow Umbrella"] = {
    ID = 183,
    Image = "rbxassetid://15529633314",
    Description = "Make your own sun on a rainy day.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Instant Rare Bee Conversion",
    DescSources = { "Sticker-Seeker Quest Reward", "Sticker Sprout", "Sticker Planter" },
    StackBuffs = { {
            Type = "PollenConversion",
            Value = 0.1,
            Op = "Add",
            Params = {
                Tag = "Rare Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "CloudVial",
        Amount = 1
    }
};
u2["Simple Cloud"] = {
    ID = 184,
    Image = "rbxassetid://15529633409",
    Description = "Doing its best to lower the UV index.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% White Pollen",
    DescSources = { "Sticker-Seeker Quest Reward", "Dropped by Wild Windy Bee", "Sticker Printer (Basic Egg)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.01,
            Op = "Add",
            Params = {
                Color = "White"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "CloudVial",
        Amount = 1
    }
};
u2["Shining Star"] = {
    ID = 185,
    Image = "rbxassetid://15529633523",
    Description = "Slowly losing mass.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.5% Gifted Bee Pollen",
    DescSources = { "Found by Gifted Bees when very happy (Nearly Impossible)", "Chasing Fireflies (Nearly Impossible)", "Using the Gold Star Amulet Generator (1 in 100,000 chance)", "Sticker Printer (Star Egg, Gifted Silver Egg, Gifted Gold Egg, Gifted Diamond Egg)", "Was purchased in Bee Bear\'s Catalog of 2025 for 10,000 Snowflakes" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.005,
            Op = "Add",
            Params = {
                Tag = "Gifted Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Cyan Star"] = {
    ID = 186,
    Image = "rbxassetid://15529633649",
    Description = "Twinkle in teal.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+3% Instant Gifted Bee Conversion",
    DescSources = { "Chasing Fireflies (Nearly Impossible)", "Using the Diamond Star Amulet Generator (1 in 10,000 chance)", "Sticker Printer (Star Egg, Gifted Silver Egg, Gifted Gold Egg, Gifted Diamond Egg)", "Was purchased in Bee Bear\'s Catalog of 2025 for 10,000 Snowflakes" },
    StackBuffs = { {
            Type = "PollenConversion",
            Value = 0.03,
            Op = "Add",
            Params = {
                Tag = "Gifted Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Sideways Spirit Bear"] = {
    ID = 187,
    Image = "rbxassetid://15529301204",
    Description = "She\'s just sleeping, I promise.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Instant Tool Conversion",
    DescSources = { "Extreme Memory Match (Extremely Rare)", "Using the Petal Wand in the Hub Field (Unbelievably Rare)", "Using a Glitter on the Hub Field (1 in 500 chance)" },
    StackBuffs = { {
            Type = "PollenConversion",
            Value = 0.1,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Glitter",
        Amount = 1
    }
};
u2["Built Ship"] = {
    ID = 188,
    Image = "http://www.roblox.com/asset/?id=15482492521",
    Description = "Perfectly constructed for treasure hunting.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Blue Field Capacity",
    PlayerSpread = { 5, 1, 5 },
    DescSources = { "Using the Sticker-Seeker in any field (Rare)", "Hidden Sticker", "Sticker Sprout (Very Rare)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.02,
            Op = "Add",
            Params = {
                Color = "Blue"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Spatulate Leaf"] = {
    ID = 189,
    Image = "rbxassetid://15618107311",
    Description = "Spoon-like leaf, nature\'s kitchen tool.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Capacity",
    DescSources = { "Gathering Leaves in the Pineapple Patch or Pine Tree Forest", "Sticker Planter in the Pineapple Patch or Pine Tree Forest (Very Rare)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Rhomboid Leaf"] = {
    ID = 190,
    Image = "rbxassetid://15618107456",
    Description = "Diamond-shaped dazzler in yellow hues.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Capacity",
    DescSources = { "Gathering Leaves in the Cactus Field or Stump Field", "Sticker Planter in the Cactus Field or Stump Field (Very Rare)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Reniform Leaf"] = {
    ID = 191,
    Image = "rbxassetid://15618107558",
    Description = "Kidney-shaped leaf, nature\'s healthy organ.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Capacity",
    DescSources = { "Gathering Leaves in the Mushroom Field or Stump Field", "Sticker Planter in the Mushroom Field or Stump Field (Very Rare)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Oblique Leaf"] = {
    ID = 192,
    Image = "rbxassetid://15618107778",
    Description = "Asymmetry at its finest, uniquely tilted.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Capacity",
    DescSources = { "Gathering Leaves in the Hub Field or Coconut Field", "Sticker Planter in the Coconut Field (Very Rare)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Lyrate Leaf"] = {
    ID = 193,
    Image = "rbxassetid://15618107954",
    Description = "Musical curves in a lyre-shaped leaf.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Capacity",
    DescSources = { "Gathering Leaves in the Clover Field or Mountain Top Field", "Sticker Planter in the Clover Field or Mountain Top Field (Very Rare)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Lanceolate Leaf"] = {
    ID = 194,
    Image = "rbxassetid://15618108161",
    Description = "Long, slender like a green lance.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Capacity",
    DescSources = { "Gathering Leaves in the Dandelion Field or Bamboo Field", "Sticker Planter in the Dandelion Field or Bamboo Field (Very Rare)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Hastate Leaf"] = {
    ID = 195,
    Image = "rbxassetid://15618108366",
    Description = "Spear-pointed leaf, nature\'s valiant knight.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Capacity",
    DescSources = { "Gathering Leaves in the Spider Field or Pepper Patch", "Sticker Planter in the Spider Field or Pepper Patch (Very Rare)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Elliptic Leaf"] = {
    ID = 196,
    Image = "rbxassetid://15618108514",
    Description = "Oval elegance in every green whisper.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Capacity",
    DescSources = { "Gathering Leaves in the Blue Flower Field or Pine Tree Forest", "Sticker Planter in the Blue Flower Field or Pine Tree Forest (Very Rare)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Cordate Leaf"] = {
    ID = 197,
    Image = "rbxassetid://15618108724",
    Description = "Heart-shaped leaf, nature\'s love letter.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Capacity",
    DescSources = { "Gathering Leaves in the Sunflower Field or Rose Field", "Sticker Planter in the Sunflower Field or Rose Field (Very Rare)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["Cunate Leaf"] = {
    ID = 198,
    Image = "rbxassetid://15618109827",
    Description = "Leaf like a slender, tapering sunset.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Capacity",
    DescSources = { "Gathering Leaves in the Strawberry Field or Pumpkin Patch", "Sticker Planter in the Strawberry Field or Pumpkin Patch (Very Rare)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 5
    }
};
u2["White Button Mushroom"] = {
    ID = 199,
    Image = "rbxassetid://15618142445",
    Description = "Commonly sliced onto salads.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+25% Common Bee Pollen",
    DescSources = { "Puffshrooms in the 5 Bee Zone", "Sticker Planter in the 5 Bee Zone (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.25,
            Op = "Add",
            Params = {
                Tag = "Common Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "SoftWax",
        Amount = 3
    }
};
u2["Shiitake Mushroom"] = {
    ID = 200,
    Image = "rbxassetid://15618142562",
    Description = "A staple vegan umami source.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Event Bee Pollen",
    DescSources = { "Puffshrooms in the Starter Zone or 10 Bee Zone (Very Rare)", "Sticker Planter in the Starter Zone or 10 Bee Zone (Extremely Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.01,
            Op = "Add",
            Params = {
                Tag = "Event Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "HardWax",
        Amount = 1
    }
};
u2["Porcini Mushroom"] = {
    ID = 201,
    Image = "rbxassetid://15618142653",
    Description = "Thick, short and stout.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Epic Bee Pollen",
    DescSources = { "Puffshrooms in the 15 Bee Zone", "Sticker Planter in the 15 Bee Zone (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Epic Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "SoftWax",
        Amount = 3
    }
};
u2["Oiler Mushroom"] = {
    ID = 202,
    Image = "rbxassetid://15618142716",
    Description = "Grows on stumps and mosses.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Epic Bee Pollen",
    DescSources = { "Puffshrooms in the 10 Bee Zone", "Sticker Planter in the 10 Bee Zone (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Epic Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "SoftWax",
        Amount = 3
    }
};
u2["Morel Mushroom"] = {
    ID = 203,
    Image = "rbxassetid://15618142798",
    Description = "Delicious but may trigger trypophobia.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Rare Bee Pollen",
    DescSources = { "Puffshrooms on the Mountain Top Field", "Sticker Planter on the Mountain Top Field (Extremely Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Tag = "Rare Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "SoftWax",
        Amount = 3
    }
};
u2["Fly Agaric Mushroom"] = {
    ID = 204,
    Image = "rbxassetid://15618142912",
    Description = "An iconic looking red-capped shroom.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Rare Bee Pollen",
    DescSources = { "Puffshrooms in the Starter Zone", "Sticker Planter in the Starter Zone (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Tag = "Rare Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "SoftWax",
        Amount = 3
    }
};
u2["Chanterelle Mushroom"] = {
    ID = 205,
    Image = "rbxassetid://15618142972",
    Description = "A trumpet-shaped delicacy.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Epic Bee Pollen",
    DescSources = { "Puffshrooms in the 35 Bee Zone", "Sticker Planter in the 35 Bee Zone (Very Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Epic Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "SoftWax",
        Amount = 3
    }
};
u2["Black Truffle Mushroom"] = {
    ID = 206,
    Image = "rbxassetid://15618143079",
    Description = "Has a rich, early flavor that overpowers everything.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Legendary Bee Pollen",
    DescSources = { "Reward for finishing in the top 10 of the Daily Top Damage to A Single Puffshroom Leaderboard", "Epic+ Puffshrooms (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Legendary Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "HardWax",
        Amount = 1
    }
};
u2.Scooper = {
    ID = 26,
    Image = "rbxassetid://15460475809",
    Description = "A tool from our humble beginnings.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Scooper in any field (Extremely Rare). Higher chances in the Mountain Top Field or Hub Field." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Porcelain Dipper"] = {
    ID = 134,
    Image = "rbxassetid://15482935199",
    Description = "A tool weilded by those still in the so called early-mid game.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Porcelain Dipper in any field (Extremely Rare). Higher chances in the Sunflower Field or Hub Field." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "SoftWax",
        Amount = 3
    }
};
u2.Clippers = {
    ID = 5,
    Image = "rbxassetid://15460472333",
    CosmeticType = "Sticker",
    Description = "Don\'t run with these.",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Clippers in any field (Extremely Rare). Higher chances in the Pine Tree Forest or Hub Field." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2.Magnet = {
    ID = 68,
    Image = "rbxassetid://15460485365",
    Description = "Exaggerated Electromagnetism.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Magnet in any field (Extremely Rare). Higher chances in the Pineapple Patch or Hub Field." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Micro-Converter",
        Amount = 3
    }
};
u2.Vacuum = {
    ID = 207,
    Image = "rbxassetid://15617968516",
    Description = "It doesn\'t suck at sucking.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Vacuum in any field (Extremely Rare). Higher chances in the Rose Field or Hub Field." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Tide Popper"] = {
    ID = 208,
    Image = "rbxassetid://15617968590",
    Description = "Waving it around creates waves.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Tide Popper in any field (Unfathomably Rare). Higher chances in the Mushroom Field or Hub Field." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "BlueExtract",
        Amount = 1
    }
};
u2["Super-Scooper"] = {
    ID = 209,
    Image = "rbxassetid://15617968675",
    Description = "The blue and yellow paint job makes it more aerodynamic.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Super-Scooper in any field (Extremely Rare). Higher chances in the Clover Field or Hub Field." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Spark Staff"] = {
    ID = 210,
    Image = "rbxassetid://15617968799",
    Description = "Zap zap zap",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Spark Staff in any field (Extremely Rare). Higher chances in the Mountain Top Field or Hub Field." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Micro-Converter",
        Amount = 3
    }
};
u2.Scythe = {
    ID = 211,
    Image = "rbxassetid://15617968922",
    Description = "Slices and burns.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Scythe in any field (Extremely Rare). Higher chances in the Bamboo Field or Hub Field." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "RedExtract",
        Amount = 1
    }
};
u2.Scissors = {
    ID = 212,
    Image = "rbxassetid://15617969016",
    Description = "Snips and snaps.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Scissors in any field (Extremely Rare). Higher chances in the Pumpkin Patch or Hub Field." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2.Rake = {
    ID = 213,
    Image = "rbxassetid://15617969092",
    Description = "Gently scrapes pollen from flowers without harming their stems.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Rake in any field (Extremely Rare). Higher chances in the Coconut Field or Hub Field." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2.Pulsar = {
    ID = 214,
    Image = "rbxassetid://15617969167",
    Description = "Might be radioactive.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Pulsar in any field (Extremely Rare). Higher chances in the Spider Field or Hub Field." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Neonberry",
        Amount = 3
    }
};
u2["Petal Wand"] = {
    ID = 215,
    Image = "rbxassetid://15617969251",
    Description = "Spirit Bear\'s sun shade.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Petal Wand in any field (Extremely Rare). Higher chances in the Dandelion Field or Hub Field." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "MoonCharm",
        Amount = 10
    }
};
u2["Honey Dipper"] = {
    ID = 216,
    Image = "rbxassetid://15617969350",
    Description = "The prototypical Honeymaking tool.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Honey Dipper in any field (Extremely Rare). Higher chances in the Pepper Patch or Hub Field." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Oil",
        Amount = 1
    }
};
u2.Gummyballer = {
    ID = 217,
    Image = "rbxassetid://15617969456",
    Description = "A Gummy Soldier\'s weapon of choice.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Gummyballer in any field (Unfathomably Rare). Higher chances in the Clover Field or Hub Field." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Gumdrops",
        Amount = 25
    }
};
u2["Golden Rake"] = {
    ID = 218,
    Image = "rbxassetid://15617969558",
    Description = "A superflous piece of yard work equipment.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Golden Rake in any field (Extremely Rare). Higher chances in the Cactus Field or Hub Field." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Electro-Magnet"] = {
    ID = 219,
    Image = "rbxassetid://15617969675",
    Description = "Two magnets in one for twice the pollen.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Electro-Magnet in any field (Extremely Rare). Higher chances in the Stump Field or Hub Field." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Dark Scythe"] = {
    ID = 220,
    Image = "rbxassetid://15617969867",
    Description = "For flame reaping.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Dark Scythe in any field (Unfathomably Rare). Higher chances in the Blue Flower Field or Hub Field." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "RedExtract",
        Amount = 1
    }
};
u2["Bubble Wand"] = {
    ID = 221,
    Image = "rbxassetid://15617969951",
    Description = "For covering flowers in soapy water.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Tool Pollen",
    DescSources = { "Using the Bubble Wand in any field (Extremely Rare). Higher chances in the Strawberry Field or Hub Field." },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Tool"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "BlueExtract",
        Amount = 1
    }
};
u2["Round Rascal Bee"] = {
    ID = 223,
    Image = "rbxassetid://15618201411",
    Description = "Built for rolling in laughter.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Red Bomb Pollen",
    DescSources = { "Found by Mutated Rascal Bees in the Sunflower Field (Very Rare)", "Feeding a Neonberry to a Rascal Bee (1 in 1,000 chance)", "Sticker Printer (Silver Egg, Gifted Silver Egg)", "Sticker Planter (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Red Bomb"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "RedExtract",
        Amount = 1
    }
};
u2["Ionic Column Top"] = {
    ID = 224,
    Image = "rbxassetid://15618201469",
    Description = "Definitely not Doric.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+20,000 Capacity",
    PlayerSpread = { 2, 0, 83 },
    DescSources = { "Sticker-Seeker Quest Reward (Very Rare)", "Sticker Planter in the 15 Bee Zone (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 20000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "HardWax",
        Amount = 1
    }
};
u2["Ionic Column Middle"] = {
    ID = 225,
    Image = "rbxassetid://15618201536",
    Description = "Just a segment of a shaft.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+20,000 Capacity",
    DescSources = { "Sticker-Seeker Quest Reward (Rare)", "Sticker Planter in the 5 Bee Zone (Extremely Rare)" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 20000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "HardWax",
        Amount = 1
    }
};
u2["Ionic Column Base"] = {
    ID = 226,
    Image = "rbxassetid://15618201612",
    Description = "A solid foundation.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+20,000 Capacity",
    PlayerSpread = { 2, 1, 83 },
    DescSources = { "Sticker-Seeker Quest Reward (Very Rare)", "Sticker Planter in the starter zone (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 20000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "HardWax",
        Amount = 1
    }
};
u2["Happy Fish"] = {
    ID = 227,
    Image = "rbxassetid://15618201673",
    Description = "When you smile at it, it smiles at you.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+3% Bubble Pollen",
    DescSources = { "Using the Sticker-Seeker in any field (Very Rare)", "Sticker Planter (Very Rare)", "Sticker Sprout", "Sticker Printer (Gold Egg)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.03,
            Op = "Add",
            Params = {
                Tag = "Bubble"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 3
    }
};
u2["Flying Photon Bee"] = {
    ID = 228,
    Image = "rbxassetid://15618201755",
    Description = "Doing what it does best.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+5% Instant Event Bee Conversion",
    DescSources = { "Found by Photon Bee when gathering while very happy (Extremely Rare)", "Sticker Sprout (Unbelievably Rare)", "Sticker Planter (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "PollenConversion",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Event Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Oil",
        Amount = 1
    }
};
u2["Festive Pea"] = {
    ID = 229,
    Image = "rbxassetid://15618201849",
    Description = "The unassuming VIP of the honeyday arsenal.",
    CosmeticType = "Sticker",
    Beesmas = true,
    StackBuffDesc = "+1% Gifted Bee Attack",
    DescSources = { "Supreme Sprouts during Beesmas", "Was included in the Pea Power Bundle in Bee Bear\'s Catalog of Summer 2024" },
    StackBuffs = { {
            Type = "BeeAttackMultiplier",
            Value = 0.01,
            Op = "Add",
            Params = {
                Tag = "Gifted"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "MagicBean",
        Amount = 1
    }
};
u2["Critter In A Stocking"] = {
    ID = 230,
    Image = "rbxassetid://15618201919",
    Description = "It\'s stealing your goodies.",
    CosmeticType = "Sticker",
    Beesmas = true,
    StackBuffDesc = "+3% Bee Gather Pollen",
    DescSources = { "Brown Bear\'s Stockings (Extremely Rare)", "Was included in the Critter Comforts Pack in Bee Bear\'s Catalog", "Was included in the Purple Planter Pack of Summer 2024", "Was included in the Stocking-Stuffer Stuff pack of 2025" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.03,
            Op = "Add",
            Params = {
                Tag = "Bee Gather"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "MagicBean",
        Amount = 1
    }
};
u2["Coiled Snake"] = {
    ID = 231,
    Image = "rbxassetid://15618202004",
    Description = "Don\'t tread on this.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1 Epic Bee Attack",
    DescSources = { "Sticker-Seeker Quest Reward (Rare)", "Sticker Planter (Very Rare)", "Sticker Sprout (Uncommon)" },
    StackBuffs = { {
            Type = "BeeAttack",
            Value = 1,
            Op = "Add",
            Params = {
                Rarity = "Epic"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Stinger",
        Amount = 3
    }
};
u2["Sunflower Field Stamp"] = {
    ID = 232,
    Image = "rbxassetid://15617805255",
    Description = "Sent on letters from the Sunflower Field.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Sunflower Field Pollen",
    DescSources = { "Awarded to the top 25 Daily Sunflower Field Pollen Collectors", "Using the Sticker-Seeker in the Sunflower Field (Unfathomably Rare)", "Planters on the Sunflower Field (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Sunflower Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Stump Field Stamp"] = {
    ID = 233,
    Image = "rbxassetid://15617805381",
    Description = "Sent on letters from the Stump Field.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Stump Field Pollen",
    DescSources = { "Awarded to the top 25 Daily Stump Field Pollen Collectors", "Using the Sticker-Seeker in the Stump Field (Unfathomably Rare)", "Planters on the Stump Field (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Stump Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Strawberry Field Stamp"] = {
    ID = 234,
    Image = "rbxassetid://15617805499",
    Description = "Sent on letters from the Strawberry Field.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Strawberry Field Pollen",
    DescSources = { "Awarded to the top 25 Daily Strawberry Field Pollen Collectors", "Using the Sticker-Seeker in the Strawberry Field (Unfathomably Rare)", "Planters on the Strawberry Field (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Strawberry Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Spider Field Stamp"] = {
    ID = 235,
    Image = "rbxassetid://15617805611",
    Description = "Sent on letters from the Spider Field.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Spider Field Pollen",
    DescSources = { "Awarded to the top 25 Daily Spider Field Pollen Collectors", "Using the Sticker-Seeker in the Spider Field (Unfathomably Rare)", "Planters on the Spider Field (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Spider Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Rose Field Stamp"] = {
    ID = 236,
    Image = "rbxassetid://15617805712",
    Description = "Sent on letters from the Rose Field.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Rose Field Pollen",
    DescSources = { "Awarded to the top 25 Daily Rose Field Pollen Collectors", "Using the Sticker-Seeker in the Rose Field (Unfathomably Rare)", "Planters on the Rose Field (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Rose Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Pumpkin Patch Stamp"] = {
    ID = 237,
    Image = "rbxassetid://15617805864",
    Description = "Sent on letters from the Pumpkin Patch.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Pumpkin Patch Pollen",
    DescSources = { "Awarded to the top 25 Daily Pumpkin Patch Pollen Collectors", "Using the Sticker-Seeker in the Pumpkin Patch (Unfathomably Rare)", "Planters on the Pumpkin Patch (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Pumpkin Patch"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Pineapple Patch Stamp"] = {
    ID = 238,
    Image = "rbxassetid://15617805930",
    Description = "Sent on letters from the Pineapple Patch.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Pineapple Patch Pollen",
    DescSources = { "Awarded to the top 25 Daily Pineapple Patch Pollen Collectors", "Using the Sticker-Seeker in the Pineapple Patch (Unfathomably Rare)", "Planters on the Pineapple Patch (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Pineapple Patch"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Pine Tree Forest Stamp"] = {
    ID = 239,
    Image = "rbxassetid://15617805993",
    Description = "Sent on letters from the Pine Tree Forest.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Pine Tree Forest Pollen",
    DescSources = { "Awarded to the top 25 Daily Pine Tree Forest Pollen Collectors", "Using the Sticker-Seeker in the Pine Tree Forest (Unfathomably Rare)", "Planters on the Pine Tree Forest (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Pine Tree Forest"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Pepper Patch Stamp"] = {
    ID = 240,
    Image = "rbxassetid://15617806096",
    Description = "Sent on letters from the Pepper Patch.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Pepper Patch Pollen",
    DescSources = { "Awarded to the top 25 Daily Pepper Patch Pollen Collectors", "Using the Sticker-Seeker in the Pepper Patch (Unfathomably Rare)", "Planters on the Pepper Patch (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Pepper Patch"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Mushroom Field Stamp"] = {
    ID = 241,
    Image = "rbxassetid://15617806189",
    Description = "Sent on letters from the Mushroom Field.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Mushroom Field Pollen",
    DescSources = { "Awarded to the top 25 Daily Mushroom Field Pollen Collectors", "Using the Sticker-Seeker in the Mushroom Field (Unfathomably Rare)", "Planters on the Mushroom Field (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Mushroom Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Mountain Top Field Stamp"] = {
    ID = 242,
    Image = "rbxassetid://15617806273",
    Description = "Sent on letters from the Mountain Top Field.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Mountain Top Field Pollen",
    DescSources = { "Awarded to the top 25 Daily Mountain Top Field Pollen Collectors", "Using the Sticker-Seeker in the Mountain Top Field (Unfathomably Rare)", "Planters on the Mountain Top Field (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Mountain Top Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Hub Field Stamp"] = {
    ID = 243,
    Image = "rbxassetid://15617806342",
    Description = "Sent on letters from the Hub Field.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Hub Field Pollen",
    DescSources = { "Awarded to the top 25 Daily Hub Field Pollen Collectors", "Using the Sticker-Seeker in the Hub Field (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Hub Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Sunflower Field Stamp"] = {
    ID = 244,
    Image = "rbxassetid://15617806418",
    Description = "Sent on letters from the Sunflower Field.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Sunflower Field Pollen",
    DescSources = { "Awarded to the top 25 Daily Sunflower Field Pollen Collectors", "Using the Sticker-Seeker in the Sunflower Field (Unfathomably Rare)", "Planters on the Sunflower Field (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Sunflower Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Spider Field Stamp"] = {
    ID = 245,
    Image = "rbxassetid://15617805611",
    Description = "Sent on letters from the Spider Field.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Spider Pollen",
    DescSources = { "Awarded to the top 25 Daily Spider Field Pollen Collectors", "Using the Sticker-Seeker in the Spider Field (Unfathomably Rare)", "Planters on the Spider Field (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Spider Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Clover Field Stamp"] = {
    ID = 246,
    Image = "rbxassetid://15617806641",
    Description = "Sent on letters from the Clover Field.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Clover Field Pollen",
    DescSources = { "Awarded to the top 25 Daily Clover Field Pollen Collectors", "Using the Sticker-Seeker in the Clover Field (Unfathomably Rare)", "Planters on the Clover Field (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Clover Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Cactus Field Stamp"] = {
    ID = 247,
    Image = "rbxassetid://15617806727",
    Description = "Sent on letters from the Cactus Field.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Cactus Field Pollen",
    DescSources = { "Awarded to the top 25 Daily Cactus Field Pollen Collectors", "Using the Sticker-Seeker in the Cactus Field (Unfathomably Rare)", "Planters on the Cactus Field (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Cactus Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Blue Flower Field Stamp"] = {
    ID = 248,
    Image = "rbxassetid://15617806925",
    Description = "Sent on letters from the Blue Flower Field.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Blue Flower Field Pollen",
    DescSources = { "Awarded to the top 25 Daily Blue Flower Field Pollen Collectors", "Using the Sticker-Seeker in the Blue Flower Field (Unfathomably Rare)", "Planters on the Blue Flower Field (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Blue Flower Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Bamboo Field Stamp"] = {
    ID = 249,
    Image = "rbxassetid://15617807109",
    Description = "Sent on letters from the Bamboo Field.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Bamboo Field Pollen",
    DescSources = { "Awarded to the top 25 Daily Bamboo Field Pollen Collectors", "Using the Sticker-Seeker in the Bamboo Field (Unfathomably Rare)", "Planters on the Bamboo Field (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Bamboo Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Dandelion Field Stamp"] = {
    ID = 250,
    Image = "rbxassetid://15617826387",
    Description = "Sent on letters from the Dandelion Field.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Dandelion Field Pollen",
    DescSources = { "Awarded to the top 25 Daily Dandelion Field Pollen Collectors", "Using the Sticker-Seeker in the Dandelion Field (Unfathomably Rare)", "Planters on the Dandelion Field (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Dandelion Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Ant Field Stamp"] = {
    ID = 251,
    Image = "rbxassetid://15617807338",
    Description = "Sent on letters from the Ant Field.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Bee Attack",
    DescSources = { "Awarded to the top 25 Daily Ant Challenge Scorers each day", "Ant Challenge Reward (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "BeeAttackMultiplier",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Coconut Field Stamp"] = {
    ID = 253,
    Image = "http://www.roblox.com/asset/?id=15617838168",
    Description = "Sent on letters from the Coconut Field.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+10% Coconut Field Pollen",
    DescSources = { "Awarded to the top 25 Daily Coconut Field Pollen Collectors", "Using the Sticker-Seeker in the Coconut Field (Unfathomably Rare)", "Planters on the Coconut Field (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {
                Zone = "Coconut Field"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Robot Head"] = {
    ID = 252,
    Image = "rbxassetid://15482554195",
    Description = "Beeps and boops.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Duped Ability Pollen",
    DescSources = { "Reward from Robo Bear Challenge (Extremely Rare)", "Using a Micro-Converter in the Hive Hub (1 in 2,500 chance)", "Sticker Sprout (Extremely Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.01,
            Op = "Add",
            Params = {
                Tag = "Duped Ability"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "RoboPass",
        Amount = 1
    }
};
u2["Satisfying Nectar Icon"] = {
    ID = 254,
    Image = "rbxassetid://15742510252",
    Description = "Sweet stuff that hits the spot.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% White Pollen",
    DescSources = { "Condensing Satisfying Nectar with the Nectar Condenser (1 in 25 chance)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Color = "White"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "SatisfyingVial",
        Amount = 1
    }
};
u2["Motivating Nectar Icon"] = {
    ID = 255,
    Image = "rbxassetid://15742510646",
    Description = "Psychoactive syrup that inspires work.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+0.25% Bee Ability Rate",
    DescSources = { "Condensing Motivating Nectar with the Nectar Condenser (1 in 25 chance)" },
    StackBuffs = { {
            Type = "BeeAbilityRate",
            Value = 0.0025,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "MotivatingVial",
        Amount = 1
    }
};
u2["Refreshing Nectar Icon"] = {
    ID = 256,
    Image = "rbxassetid://15742510384",
    Description = "The cure to feeling parched.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Unique Instant Conversion",
    DescSources = { "Condensing Refreshing Nectar with the Nectar Condenser (1 in 25 chance)" },
    StackBuffs = { {
            Type = "PollenPreserved",
            Value = 0.99,
            Op = "Mul"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "RefreshingVial",
        Amount = 1
    }
};
u2["Invigorating Nectar Icon"] = {
    ID = 257,
    Image = "rbxassetid://15742510808",
    Description = "Spicy syrup that gets your blood flowing.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Red Pollen",
    DescSources = { "Condensing Invigorating Nectar with the Nectar Condenser (1 in 25 chance)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Color = "Red"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "InvigoratingVial",
        Amount = 1
    }
};
u2["Comforting Nectar Icon"] = {
    ID = 258,
    Image = "rbxassetid://15742511004",
    Description = "The syrup that settles you down.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+2% Blue Pollen",
    DescSources = { "Condensing Comforting Nectar with the Nectar Condenser (1 in 25 chance)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Color = "Blue"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "ComfortingVial",
        Amount = 1
    }
};
u2["Left Facing Ant"] = {
    ID = 259,
    Image = "rbxassetid://15742510713",
    Description = "The bane of picnics.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1 Legendary Bee Attack",
    DescSources = { "Reward from Ant Challenge (Very Rare)", "Found by Lion Bee in the Ant Field" },
    StackBuffs = { {
            Type = "BeeAttack",
            Value = 1,
            Op = "Add",
            Params = {
                Rarity = "Legendary"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "AntPass",
        Amount = 1
    }
};
u2.Auryn = {
    ID = 260,
    Image = "rbxassetid://15742511120",
    Description = "A weary and neverending cycle, automated.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+3% Capacity",
    DescSources = { "Achievement: Remain in game for 7 days straight (15 minute grace period between sessions)", "Sticker-Seeker Quest Reward (Unbelievably Rare)", "Sticker Planter (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "ContainerSpaceMultiplier",
            Value = 0.03,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "SwirledWax",
        Amount = 1
    }
};
u2["Play Button"] = {
    ID = 261,
    Image = "rbxassetid://15742510568",
    Description = "For being a loyal viewer.",
    CosmeticType = "Sticker",
    HiddenFromIndex = true,
    TradeLimit = 1,
    StackBuffDesc = "+10,000 Capacity",
    DescSources = { "Can be given out by certain video content creators" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Gamer Chat Icon"] = {
    ID = 262,
    Image = "rbxassetid://15742510907",
    Description = "For positively contributing to BSS discorse.",
    CosmeticType = "Sticker",
    HiddenFromIndex = true,
    TradeLimit = 1,
    StackBuffDesc = "+10,000 Capacity",
    DescSources = { "Can be given out by official Bee Swarm Simulator Discord staff" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["Prismatic Mushroom"] = {
    ID = 263,
    Image = "rbxassetid://15742510461",
    Description = "It can show us colors we\'ve never seen before.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Mythic Bee Pollen",
    DescSources = { "Awarded after sticking all other mushrooms to the Sticker Stack", "Mythic Puffshrooms (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.01,
            Op = "Add",
            Params = {
                Tag = "Mythic Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "CausticWax",
        Amount = 1
    }
};
u2["Flying Festive Bee"] = {
    ID = 264,
    Image = "rbxassetid://17047441010",
    Description = "On its way to give out gifts!",
    CosmeticType = "Sticker",
    Beesmas = true,
    StackBuffDesc = "+10% Red Bee Convert Rate",
    DescSources = { "Festive Gifts and Festive Wreaths in Red Fields during Beesmas (Unbelievably Rare, odds increase with level)", "Purchased in Bee Bear\'s Catalog", "Was included in the Gifted Giga-Bundle of 2024" },
    StackBuffs = { {
            Type = "BaseProductionRate",
            Value = 0.1,
            Op = "Add",
            Params = {
                Color = "Red"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "RedExtract",
        Amount = 1
    }
};
u2["Party Robo Bear"] = {
    ID = 265,
    Image = "rbxassetid://17047440768",
    Description = "Celebrate our manufacturing date!",
    CosmeticType = "Sticker",
    Beesmas = true,
    StackBuffDesc = "+1% Duped Ability Pollen",
    DescSources = { "Reward for completing rank 32 of the Robo Party Cake", "Dropped by Party Mega Mechsquito (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.01,
            Op = "Add",
            Params = {
                Tag = "Duped Ability"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "RoboPass",
        Amount = 1
    }
};
u2["Glowering Gummy Bear"] = {
    ID = 266,
    Image = "rbxassetid://17047440899",
    Description = "He oozes an aura of pure determination for conquest.",
    CosmeticType = "Sticker",
    StackBuffDesc = "+1% Honey Per Goo",
    DescSources = { "Awarded to the #1 Daily Top Gummy Soldier", "Rewarded for completing Gummy Bear\'s Beesmas Quest of 2026", "Was rewarded for completing Gummy Bear\'s Beesmas Quest of Summer 2024" },
    StackBuffs = { {
            Type = "HoneyPerGoo",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Glue",
        Amount = 1
    }
};
u2["BBM From Below"] = {
    ID = 267,
    Image = "rbxassetid://17047441929",
    Description = "Gaze into this abyss, and.. it\'ll gaze too... at you...",
    CosmeticType = "Sticker",
    Beesmas = true,
    StackBuffDesc = "x1.01 Pollen",
    DescSources = { "Reward from the Mondo Gift Box" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 1.01,
            Op = "Mul"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Box-O-Frogs",
        Amount = 1
    }
};
u2["Stranded Sun Bear"] = {
    ID = 268,
    Image = "rbxassetid://70614540118942",
    Description = "No gas, signal, or search party...",
    CosmeticType = "Sticker",
    Limited = true,
    StackBuffDesc = "+10,000 Capacity",
    DescSources = { "Reward for completing all 6 \"Waiting With Sun Bear\" quests of Fall 2024" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "JellyBeans",
        Amount = 10,
        IgnoreCap = true
    }
};
u2["Cub Buddy Voucher"] = {
    Image = "rbxassetid://17153568399",
    Description = "Can be redeemed for a Cub Buddy (if you don\'t already have one).",
    CosmeticType = "Voucher",
    Voucher = true,
    RedeemPromptMessage = "Redeem the Voucher for a Cub Buddy?",
    StackBuffDesc = "+2% Honey From Tokens",
    ID = Stickers.ID_OFFSET_VOUCHER + 0,
    RedeemReqs = { {
            Type = "Have Items",
            Negate = true,
            Items = { {
                    Category = "CubBuddy",
                    Type = "Black",
                    Amount = 1
                } }
        } },

    RedeemEffect = function(p3) -- Line: 6319, Name: RedeemEffect
        local PlayerTools = require(game.ServerStorage.PlayerTools);
        PlayerTools.Alert(p3, "Redeemed Cub Buddy Voucher!", "Gold");
        PlayerTools.GiveItem(p3, {
            Category = "CubBuddy",
            Type = "Black",
            Amount = 1,
            Alert = true,
            Logged = true
        });
    end,

    DescSources = { "Rewarded from Bee Bear\'s 15th Quest (if you already own a Cub Buddy)", "Purchased for 600 (if you already own a Cub Buddy)", "Reward from Robo Bear Challenge (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "HoneyFromTokens",
            Value = 0.02,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Micro-Converter",
        Amount = 3
    }
};
u2["Bear Bee Voucher"] = {
    Image = "rbxassetid://17845773325",
    Description = "Can be redeemed for a Bear Bee Egg (once per account).",
    CosmeticType = "Voucher",
    Voucher = true,
    RedeemPromptMessage = "Redeem the Voucher for a Bear Bee Egg?",
    StackBuffDesc = "+0.5% Pollen",
    ID = Stickers.ID_OFFSET_VOUCHER + 1,
    RedeemReqs = { {
            Type = "Has Event Bee",
            Negate = true,
            BeeType = "Bear"
        } },

    RedeemEffect = function(p4) -- Line: 6357, Name: RedeemEffect
        local PlayerTools = require(game.ServerStorage.PlayerTools);
        PlayerTools.Alert(p4, "Redeemed Bear Bee Voucher!", "Gold");
        PlayerTools.GiveItem(p4, {
            Category = "Eggs",
            Type = "BearBee",
            Amount = 1,
            Alert = true,
            Logged = true
        });
    end,

    DescSources = { "Purchased for 800", "Reward from Retro Swarm Challenge (Nearly Impossible)", "Dropped by Tunnel Bear (Nearly Impossible)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.005,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
};
u2["x2 Bee Gather Voucher"] = {
    Image = "rbxassetid://17845773108",
    Description = "Redeem to activate x2 Bee Gather Pollen (once per account).",
    CosmeticType = "Voucher",
    Voucher = true,
    RedeemPromptMessage = "Redeem the Voucher to permanently activate x2 Bee Gather Pollen?",
    StackBuffDesc = "+2% Bee Gather Pollen",
    ID = Stickers.ID_OFFSET_VOUCHER + 2,
    RedeemReqs = { {
            Type = "Have Items",
            Negate = true,
            Items = { {
                    Category = "Buff",
                    Type = "x2 Bee Gather Voucher"
                } }
        } },

    RedeemEffect = function(p5) -- Line: 6396, Name: RedeemEffect
        local PlayerTools = require(game.ServerStorage.PlayerTools);
        PlayerTools.Alert(p5, "Redeemed x2 Bee Gather Voucher!", "Gold");
        PlayerTools.GiveItem(p5, {
            Category = "Buff",
            Type = "x2 Bee Gather Voucher",
            Alert = true,
            Logged = true
        });
    end,

    DescSources = { "Purchased for 400", "Reward from Retro Swarm Challenge (Nearly Impossible)", "Dropped by Wild Windy Bee (Nearly Impossible)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.02,
            Op = "Add",
            Params = {
                Tag = "Bee Gather"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Glue",
        Amount = 1
    }
};
u2["x2 Convert Speed Voucher"] = {
    Image = "rbxassetid://17845772962",
    Description = "Redeem to activate x2 Convert Speed (once per account).",
    CosmeticType = "Voucher",
    Voucher = true,
    RedeemPromptMessage = "Redeem the Voucher to permanently activate x2 Convert Speed?",
    StackBuffDesc = "+10% Convert Rate",
    ID = Stickers.ID_OFFSET_VOUCHER + 3,
    RedeemReqs = { {
            Type = "Have Items",
            Negate = true,
            Items = { {
                    Category = "Buff",
                    Type = "x2 Convert Speed Voucher"
                } }
        } },

    RedeemEffect = function(p6) -- Line: 6434, Name: RedeemEffect
        local PlayerTools = require(game.ServerStorage.PlayerTools);
        PlayerTools.Alert(p6, "Redeemed x2 Convert Speed Voucher!", "Gold");
        PlayerTools.GiveItem(p6, {
            Category = "Buff",
            Type = "x2 Convert Speed Voucher",
            Alert = true,
            Logged = true
        });
    end,

    DescSources = { "Purchased for 250", "Reward from Retro Swarm Challenge (Nearly Impossible)", "Reward from Ant Challenge (Nearly Impossible)" },
    StackBuffs = { {
            Type = "BaseProductionRate",
            Value = 0.1,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Enzymes",
        Amount = 1
    }
};
u2["Offline Voucher"] = {
    Image = "rbxassetid://110984231511232",
    Description = "Permanently allows Planters and Blender to progress offline (24 hours per session).",
    CosmeticType = "Voucher",
    Voucher = true,
    RedeemPromptMessage = "Redeem the Voucher? This will allow Planters, the Blender, and the Gingerbread House to progress while offline (up to 24 hours at a time).",
    StackBuffDesc = "+5% Epic Bee Pollen",
    ID = Stickers.ID_OFFSET_VOUCHER + 4,
    RedeemReqs = { {
            Type = "Have Flags",
            Negate = true,
            Flags = { "RedeemedOfflineVoucher" }
        } },

    RedeemEffect = function(p7) -- Line: 6477, Name: RedeemEffect
        require(game.ServerStorage.OfflineVoucherUtils).Redeem(p7);
    end,

    DescSources = { "Included in the Snowy Starlight Special", "Included in the Corrugated Gift Box", "Was included in the Seasonal Slumber Special of 2025", "Was included in the Restful Gift Box of 2025", "Reward from Stick Bug Challenge (Unfathomably Rare)", "Reward from Robo Bear Challenge (Unfathomably Rare)", "Sticker Planter (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.05,
            Op = "Add",
            Params = {
                Tag = "Epic Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "NectarShowerVial",
        Amount = 1,
        IgnoreCap = true
    }
};
u2["Ticket Voucher"] = {
    Image = "rbxassetid://75051295977155",
    Description = "Can be redeemed for 100 Tickets (max 1 redeemed per day).",
    CosmeticType = "Voucher",
    Voucher = true,
    MultiRedeem = true,
    RedeemCooldown = 72000,
    RedeemPromptMessage = "Redeem the Voucher for 100 Tickets?",
    StackBuffDesc = "+1% Ticket Chance",
    ID = Stickers.ID_OFFSET_VOUCHER + 5,
    RedeemReqs = { {
            Type = "System Cooldown",
            Tag = "RedeemedTicket Voucher",
            Length = 72000
        } },

    RedeemEffect = function(p8) -- Line: 6522, Name: RedeemEffect
        local PlayerTools = require(game.ServerStorage.PlayerTools);

        if PlayerTools.CheckCooldown(p8, "RedeemedTicket Voucher", 72000) then
            PlayerTools.SetCooldown(p8, "RedeemedTicket Voucher");
            PlayerTools.GiveItem(p8, {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 100,
                Alert = true,
                Logged = true,
                Source = "Ticket Voucher"
            });
        end;
    end,

    DescSources = { "Purchased for 400", "Included in various Beesmas bundles, gift boxes and quest rewards", "Reward for completing 250 Sticker-Seeker quests", "Reward for finishing in the top 100 of the following Daily Leaderboards: Ant Challenge, Stick Bug Challenge, Robo Bear Challenge, Retro Swarm Challenge, Damage to a Single Puffshroom", "Ticket Planter (Unfathomably Rare)" },
    StackBuffs = { {
            Type = "TicketChance",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "TicketPlanter",
        Amount = 1
    }
};

if require(game.ReplicatedFirst.PlaceInfo).IsTestPlace then
    u2["PTR Test Voucher"] = {
        Image = "rbxassetid://17845772962",
        Description = "Redeem to get a some random items.",
        CosmeticType = "Voucher",
        Voucher = true,
        HiddenFromIndex = true,
        RedeemPromptMessage = "Redeem the Voucher?",
        StackBuffDesc = "+10% Convert Rate",
        ID = Stickers.ID_OFFSET_VOUCHER + 8,
        RedeemReqs = { {
                Type = "Before Deadline",
                Deadline = 999999999999999
            } },

        RedeemEffect = function(p9) -- Line: 6587, Name: RedeemEffect
            if require(game.ReplicatedFirst.PlaceInfo).IsReleaseGame then
                return;
            end;

            local v10 = {
                {
                    Category = "Eggs",
                    Type = "DebugWax",
                    Amount = 1,
                    Alert = true,
                    Logged = true
                },
                {
                    Category = "Eggs",
                    Type = "LoadedDice",
                    Amount = 3,
                    Alert = true,
                    Logged = true
                },
                {
                    Category = "Eggs",
                    Type = "CausticWax",
                    Amount = 5,
                    Alert = true,
                    Logged = true
                },
                {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 5,
                    Alert = true,
                    Logged = true
                },
                {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 10,
                    Alert = true,
                    Logged = true
                },
                {
                    Category = "Eggs",
                    Type = "RedExtract",
                    Amount = 25,
                    Alert = true,
                    Logged = true
                },
                {
                    Category = "Eggs",
                    Type = "BlueExtract",
                    Amount = 25,
                    Alert = true,
                    Logged = true
                },
                {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 25,
                    Alert = true,
                    Logged = true
                },
                {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 25,
                    Alert = true,
                    Logged = true
                },
                {
                    Category = "Eggs",
                    Type = "SoftWax",
                    Amount = 25,
                    Alert = true,
                    Logged = true
                },
                {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 10,
                    Alert = true,
                    Logged = true
                },
                {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 10,
                    Alert = true,
                    Logged = true
                },
                {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 10,
                    Alert = true,
                    Logged = true
                },
                {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 10,
                    Alert = true,
                    Logged = true
                },
                {
                    Category = "Eggs",
                    Type = "NectarShowerVial",
                    Amount = 5,
                    Alert = true,
                    Logged = true
                },
                {
                    Category = "Beequip",
                    Type = "Beesmas Tree Hat",
                    Amount = 1,
                    Alert = true,
                    Logged = true,
                    OpenMenu = true
                }
            };
            local v11 = {};

            for i = 1, 3 do
                local math_random_ret = math.random(#v10);
                local v12 = v10[math_random_ret];
                table.remove(v10, math_random_ret);
                table.insert(v11, v12);
                local _ = i;
            end;

            local PlayerTools = require(game.ServerStorage.PlayerTools);
            PlayerTools.Alert(p9, "Redeemed PTR Test Voucher!", "Gold");
            PlayerTools.GiveItems(p9, v11);
        end,

        DescSources = {},
        StackBuffs = { {
                Type = "BaseProductionRate",
                Value = 0.1,
                Op = "Add"
            } },
        StackReward = {
            Category = "Eggs",
            Type = "JellyBeans",
            Amount = 100,
            IgnoreCap = true
        }
    };
end;

local u13 = {};

for i, v in pairs(u2) do
    v.Name = i;
    u13[tostring(v.ID)] = v;
end;

require(script.StickerTypeGroups)._AssignSortIDs(u2);

function u1.Get(p14) -- Line: 6681
    -- upvalues: u2 (copy)
    return u2[p14];
end;

function u1.GetByID(p15) -- Line: 6685
    -- upvalues: u13 (copy)
    return u13[tostring(p15)];
end;

function u1.NameToID(p16) -- Line: 6690
    -- upvalues: u1 (copy)
    local v17 = u1.Get(p16);

    if v17 then
        return v17.ID;
    end;

    return nil;
end;

function u1.GetTypes() -- Line: 6696
    -- upvalues: u2 (copy)
    return u2;
end;

function u1.DisplayName(p18) -- Line: 6701
    -- upvalues: u1 (copy)
    local v19 = u1.Get(p18);

    if not v19 then
        return "error";
    end;

    if (v19.CosmeticType or "Sticker") == "Sticker" then
        p18 = p18 .. " Sticker";
    end;

    return p18;
end;

function u1._PrintNameArray() -- Line: 6716
    -- upvalues: u2 (copy)
    local v20 = {};

    for _, v in pairs(u2) do
        table.insert(v20, v);
    end;

    table.sort(v20, function(p21, p22) -- Line: 6723
        return p21.ID < p22.ID;
    end);
    local v23 = "{\n";

    for _, v in pairs(v20) do
        v23 = v23 .. "\"" .. v.Name .. "\",\n";
    end;

    local v24 = v23 .. "}";
    print(v24);

    return v24;
end;

return u1;