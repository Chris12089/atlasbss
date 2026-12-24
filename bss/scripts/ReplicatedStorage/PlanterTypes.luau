-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {};
local u3 = {};
v1.INVENTORY_ORDER = { "Paper", "Ticket", "Sticker", "Festive", "Plastic", "Candy", "Red Clay", "Blue Clay", "Tacky", "Pesticide", "Heat-Treated", "Hydroponic", "Petal", "Plenty" };
u2.Plastic = {
    ID = 1,
    Description = "Grows in about 2 hours. Harvest to collect pollen, items, and Nectar boosts!",
    PromoDescription = "A reusable planter that grows in about 2 hours. Stores around 250k Pollen. Harvest to collect random items and Nectar boosts!",
    PurchaseLimit = 1,
    PollenCapacity = 250000,
    MaxGrowth = 7200,
    BulbSizeFactor = 1,
    RewardCapacity = 12,
    PuffshroomChance = 0.14285714285714285,
    SipEnergyCost = 1,
    SipConvertMultiplier = 1,
    Reusable = true,
    Cost = { {
            Category = "Honey",
            Amount = 750000
        }, {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 3
        }, {
            Category = "Eggs",
            Type = "SoftWax",
            Amount = 1
        } },
    PuffshroomLevels = { 3, 4 },
    FirstPuffshroomRarityOdds = {
        Common = 1,
        Rare = 0.25
    },
    GrowthMultipliers = {
        Colors = {
            Red = 1,
            White = 1,
            Blue = 1
        },
        Zones = {}
    },
    BeeColorVisitChances = {
        None = 1,
        Red = 1,
        Blue = 1
    },
    PollenMultipliers = {
        Colors = {
            Red = 1,
            White = 1,
            Blue = 1
        },
        Zones = {}
    },
    NectarMultipliers = {
        Refreshing = 1,
        Motivating = 1,
        Invigorating = 1,
        Satisfying = 1,
        Comforting = 1
    },
    WeevilChanceMultipliers = {
        Weevil = 1
    },
    WeevilMaxHealthMultipliers = {
        Weevil = 1
    },
    SpecialRewards = {}
};
u2.Debug = {
    ID = 3,
    Description = "Test planter.",
    MaxGrowth = 28800,
    BulbSizeFactor = 2,
    PurchaseLimit = 0,
    PollenCapacity = 100000000000,
    SipConvertMultiplier = 1,
    SipEnergyCostMultiplier = 1,
    RewardCapacity = 50,
    Reusable = false,
    Cost = { {
            Category = "Honey",
            Amount = 750000
        }, {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 5
        } },
    GrowthMultipliers = {
        Colors = {
            Red = 1,
            White = 1,
            Blue = 1
        },
        Zones = {}
    },
    BeeColorVisitChances = {
        None = 1,
        Red = 1,
        Blue = 1
    },
    PollenMultipliers = {
        Colors = {
            Red = 1,
            White = 1,
            Blue = 1
        },
        Zones = {}
    },
    NectarMultipliers = {
        Refreshing = 3,
        Motivating = 3,
        Invigorating = 3,
        Satisfying = 3,
        Comforting = 3
    },
    WeevilChanceMultipliers = {
        Weevil = 1
    },
    WeevilMaxHealthMultipliers = {
        Weevil = 1
    },
    SpecialRewards = {}
};
u2.Test = {
    ID = 2,
    Description = "Test planter.",
    PurchaseLimit = 0,
    MaxGrowth = 3600,
    BulbSizeFactor = 0.75,
    PollenCapacity = 1000000,
    SipConvertMultiplier = 1,
    SipEnergyCostMultiplier = 1,
    RewardCapacity = 10,
    Reusable = false,
    Cost = { {
            Category = "Honey",
            Amount = 750000
        }, {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 5
        } },
    GrowthMultipliers = {
        Colors = {
            Red = 1,
            White = 1,
            Blue = 1
        },
        Zones = {}
    },
    BeeColorVisitChances = {
        None = 1,
        Red = 1,
        Blue = 1
    },
    PollenMultipliers = {
        Colors = {
            Red = 1,
            White = 1,
            Blue = 1
        },
        Zones = {}
    },
    NectarMultipliers = {},
    WeevilChanceMultipliers = {
        Weevil = 1
    },
    WeevilMaxHealthMultipliers = {
        Weevil = 1
    },
    SpecialRewards = {}
};
u2.Paper = {
    Description = "A biodegradable pot that grows in about 1hr. Harvest to collect pollen, items, and Nectar boosts!",
    PromoDescription = "When placed in a flower field, this grows in about 1 hour of playtime. Harvest it to gain around 50,000 Pollen, random items, and Nectar boosts!\n\n• Rewards are based on the field you place it on.\n\n• Only grows while in game, but remains on the field and will still be there if you leave the game and come back.",
    ID = 5,
    Reusable = false,
    BulbSizeFactor = 1,
    MaxGrowth = 3600,
    PollenCapacity = 50000,
    InventoryCapacity = 100,
    RewardCapacity = 10,
    PuffshroomChance = 0.1,
    PurchaseLimit = 999999999,
    PuffshroomLevels = { 1, 1 },
    FirstPuffshroomRarityOdds = {
        Common = 1
    },
    PotColor = Color3.fromRGB(173, 139, 106),
    Cost = { {
            Category = "Honey",
            Amount = 25000
        }, {
            Category = "Eggs",
            Type = "SunflowerSeed",
            Amount = 1
        } },
    NectarMultipliers = {
        Motivating = 0.75,
        Satisfying = 0.75,
        Comforting = 0.75,
        Invigorating = 0.75,
        Refreshing = 0.75
    }
};
u2.Candy = {
    ID = 8,
    Description = "Grows in about 4hrs. Grants bonus Gumdrops, Jellybeans, and x1.2 Motivating Nectar.",
    PromoDescription = "Reusable with a base growth time of 4 hours. Stores around 1 million Pollen. Grants bonus Gumdrops and Jellybeans.\n• Grows 25% faster in the Strawberry Field, Pineapple Patch, and Coconut Field.\n• Gives 10% bonus White pollen from harvests.\n• Grants +20% Motivating Nectar",
    Reusable = true,
    BulbSizeFactor = 1.2,
    MaxGrowth = 14400,
    PollenCapacity = 1000000,
    RewardCapacity = 14,
    SipEnergyCost = 3,
    PuffshroomChance = 0.14285714285714285,
    PurchaseLimit = 1,
    PuffshroomLevels = { 4, 5 },
    FirstPuffshroomRarityOdds = {
        Common = 1,
        Rare = 0.2,
        Epic = 0.05
    },
    PotColor = Color3.fromRGB(255, 167, 232),
    Cost = { {
            Category = "Honey",
            Amount = 5000000
        }, {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 5
        }, {
            Category = "Eggs",
            Type = "Gumdrops",
            Amount = 30
        }, {
            Category = "Eggs",
            Type = "JellyBeans",
            Amount = 3
        }, {
            Category = "Eggs",
            Type = "SoftWax",
            Amount = 5
        } },
    EnsureGiveOnFull = {
        Gumdrops = 5,
        JellyBeans = 1,
        Ticket = 1
    },
    GrowthMultipliers = {
        Zones = {
            ["Strawberry Field"] = 1.25,
            ["Pineapple Patch"] = 1.25,
            ["Coconut Field"] = 1.25
        }
    },
    PollenMultipliers = {
        Zones = {
            White = 1.1
        }
    },
    NectarMultipliers = {
        Motivating = 1.2
    },
    WeevilChanceMultipliers = {
        Weevil = 1
    }
};
u2["Red Clay"] = {
    ID = 6,
    Description = "Grows in about 6hrs, but faster near Red flowers. Grants bonus Red Extract, Waxes, and x1.2 Invigorating and Satisfying Nectar.",
    PromoDescription = "Reusable with a base growth time of 6 hours. Stores around 3 million Pollen. Grants bonus Red Extracts and Waxes.\n\n• Grows up to 25% faster in fields with Red flowers.\n• Gives 50% bonus Red pollen from harvests.\n• Red Bees are 25% more likely to sip Nectar from this, but Blue Bees avoid it.\n• Grants +20% Invigorating and Satisfying Nectar",
    Reusable = true,
    BulbSizeFactor = 1.2,
    MaxGrowth = 21600,
    PollenCapacity = 3000000,
    RewardCapacity = 16,
    SipEnergyCostMultiplier = 2,
    PuffshroomChance = 0.16666666666666666,
    PurchaseLimit = 1,
    PuffshroomLevels = { 4, 5 },
    FirstPuffshroomRarityOdds = {
        Common = 1,
        Rare = 0.25,
        Epic = 0.06,
        Legendary = 0.001
    },
    Cost = { {
            Category = "Honey",
            Amount = 10000000
        }, {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 5
        }, {
            Category = "Eggs",
            Type = "RedExtract",
            Amount = 15
        }, {
            Category = "Eggs",
            Type = "SoftWax",
            Amount = 20
        } },
    EnsureGiveOnFull = {
        RedExtract = 1,
        SoftWax = 2,
        Ticket = 1
    },
    GrowthMultipliers = {
        Colors = {
            Red = 1.25
        }
    },
    PollenMultipliers = {
        Colors = {
            Red = 1.5,
            Blue = 0.5
        }
    },
    BeeColorVisitChances = {
        Red = 1.25,
        Blue = 0
    },
    NectarMultipliers = {
        Invigorating = 1.2,
        Satisfying = 1.2
    }
};
u2["Blue Clay"] = {
    ID = 7,
    Description = "Grows in about 6hrs, but faster near Blue flowers. Grants bonus Blue Extract, Micro-Converters, and x1.2 Refreshing and Comforting Nectar.",
    PromoDescription = "Reusable with a base growth time of 6 hours. Stores around 3 million Pollen. Grants bonus Blue Extracts, Micro-Converters, and Honeysuckles.\n\n• Grows up to 25% faster in fields with Blue flowers.\n• Gives 50% bonus Blue pollen from harvests.\n• Blue Bees are 25% more likely to sip Nectar from this, but Red Bees avoid it.\n• Grants +20% Refreshing and Comforting Nectar",
    Reusable = true,
    BulbSizeFactor = 1.2,
    MaxGrowth = 21600,
    PollenCapacity = 3000000,
    RewardCapacity = 16,
    SipEnergyCostMultiplier = 2,
    PuffshroomChance = 0.16666666666666666,
    PurchaseLimit = 1,
    PuffshroomLevels = { 4, 5 },
    FirstPuffshroomRarityOdds = {
        Common = 1,
        Rare = 0.25,
        Epic = 0.06,
        Legendary = 0.001
    },
    Cost = { {
            Category = "Honey",
            Amount = 10000000
        }, {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 5
        }, {
            Category = "Eggs",
            Type = "BlueExtract",
            Amount = 15
        }, {
            Category = "Eggs",
            Type = "SoftWax",
            Amount = 20
        } },
    EnsureGiveOnFull = {
        BlueExtract = 1,
        ["Micro-Converter"] = 1,
        Honeysuckle = 3,
        Ticket = 1
    },
    GrowthMultipliers = {
        Colors = {
            Blue = 1.25
        }
    },
    PollenMultipliers = {
        Colors = {
            Blue = 1.25,
            Red = 0.75
        }
    },
    BeeColorVisitChances = {
        Red = 0,
        Blue = 1.25
    },
    NectarMultipliers = {
        Refreshing = 1.2,
        Comforting = 1.2
    }
};
u2.Tacky = {
    ID = 8,
    Description = "Grows in about 8hrs, but faster near the hives. Grants bonus Field Dice, Sunflower Seeds, and x1.25 Satisfying and Comforting Nectar.",
    PromoDescription = "Alone, grows in about 8 hours. Stores around 15 million Pollen. Grants bonus Field Dice and Sunflower Seeds.\n• Grows 25% faster and grants +100% pollen on harvest in the starting zone.\n• Grants +25% Satisfying and Comforting Nectar",
    Reusable = true,
    BulbSizeFactor = 1.2,
    MaxGrowth = 28800,
    PollenCapacity = 15000000,
    RewardCapacity = 22,
    SipEnergyCostMultiplier = 3,
    PuffshroomChance = 0.2,
    PurchaseLimit = 1,
    PuffshroomLevels = { 5, 5 },
    FirstPuffshroomRarityOdds = {
        Common = 1,
        Rare = 0.3,
        Epic = 0.065,
        Legendary = 0.002
    },
    PotColor = Color3.fromRGB(255, 190, 99),
    Cost = { {
            Category = "Honey",
            Amount = 50000000
        }, {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 10
        }, {
            Category = "Eggs",
            Type = "PurplePotion",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "HardWax",
            Amount = 5
        }, {
            Category = "Eggs",
            Type = "SoftWax",
            Amount = 20
        } },
    GrowthMultipliers = {
        Zones = {
            ["Sunflower Field"] = 1.25,
            ["Dandelion Field"] = 1.25,
            ["Mushroom Field"] = 1.25,
            ["Blue Flower Field"] = 1.25,
            ["Clover Field"] = 1.25
        }
    },
    PollenMultipliers = {
        Zones = {
            ["Sunflower Field"] = 2,
            ["Dandelion Field"] = 2,
            ["Mushroom Field"] = 2,
            ["Blue Flower Field"] = 2,
            ["Clover Field"] = 2
        }
    },
    EnsureGiveOnFull = {
        FieldDice = 1,
        Ticket = 1
    },
    NectarMultipliers = {
        Comforting = 1.25,
        Satisfying = 1.25
    },
    WeevilChanceMultipliers = {
        Weevil = 1.25
    }
};
u2.Pesticide = {
    ID = 9,
    Description = "Grows in about 10hrs, but faster in the 5 Bee Zone. Grants bonus Bitterberries, Neonberries, and x1.25 Motivating and Satisfying Nectar.",
    PromoDescription = "Reusable with a base growth time of 10 hours. Stores around 200m Pollen. Grants bonus Bitterberries and Neonberries.\n• Grows 30% faster and grants +50% pollen on harvest in the 5 Bee Zone.\n• Bees with Mutations are 25% more likely to sip Nectar from this.\n• Grants +30% Satisfying and Motivating Nectar",
    Reusable = true,
    BulbSizeFactor = 1.4,
    MaxGrowth = 36000,
    PollenCapacity = 200000000,
    RewardCapacity = 28,
    SipEnergyCost = 15,
    PuffshroomChance = 0.2,
    PurchaseLimit = 1,
    PuffshroomLevels = { 5, 6 },
    FirstPuffshroomRarityOdds = {
        Common = 1,
        Rare = 0.3,
        Epic = 0.075,
        Legendary = 0.0025,
        Mythic = 0.0001
    },
    PotColor = Color3.fromRGB(142, 235, 80),
    Cost = { {
            Category = "Honey",
            Amount = 750000000
        }, {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "Neonberry",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "Glue",
            Amount = 15
        }, {
            Category = "Eggs",
            Type = "CausticWax",
            Amount = 3
        }, {
            Category = "Eggs",
            Type = "HardWax",
            Amount = 10
        } },
    EnsureGiveOnFull = {
        Neonberry = 1,
        Ticket = 2
    },
    GrowthMultipliers = {
        Zones = {
            ["Strawberry Field"] = 1.3,
            ["Spider Field"] = 1.3,
            ["Bamboo Field"] = 1.3
        }
    },
    PollenMultipliers = {
        Zones = {
            ["Strawberry Field"] = 1.5,
            ["Spider Field"] = 1.5,
            ["Bamboo Field"] = 1.5
        }
    },
    BeeVisitChances = {
        Mutated = 1.25
    },
    NectarMultipliers = {
        Motivating = 1.3,
        Satisfying = 1.3
    },
    WeevilMaxHealthMultipliers = {
        Weevil = 0.66666667
    }
};
u2.Hydroponic = {
    ID = 10,
    Description = "Grows in about 12hrs, but faster near Blue flowers. Grants bonus Blue Extracts, Oils, x1.4 Refreshing and Comforting Nectar.",
    PromoDescription = "Reusable with a base growth time of 12 hours. Stores around 10 billion Pollen. Grants bonus Blue Extracts and Oils.\n• Grows up to 50% faster in fields with Blue flowers.\n• Blue bees are 50% more likely to sip Nectar from this, but Red Bees are 50% less likely.\n•Grants 50% bonus Blue pollen on harvest.\n• Grants +40% Refreshing and Comforting Nectar",
    Reusable = true,
    BulbSizeFactor = 1.5,
    MaxGrowth = 43200,
    PollenCapacity = 25000000000,
    RewardCapacity = 35,
    SipEnergyCost = 25,
    PuffshroomChance = 0.2222222222222222,
    PurchaseLimit = 1,
    PuffshroomLevels = { 6, 7 },
    FirstPuffshroomRarityOdds = {
        Common = 1,
        Rare = 0.3,
        Epic = 0.075,
        Legendary = 0.0025,
        Mythic = 0.0001
    },
    PurchaseRequirements = { {
            Type = "Completed Quests",
            Pool = "Bucko Bee",
            Amount = 150
        } },
    PotColor = Color3.fromRGB(137, 209, 235),
    Cost = { {
            Category = "Honey",
            Amount = 750000000000
        }, {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 75
        }, {
            Category = "Eggs",
            Type = "BlueExtract",
            Amount = 750
        }, {
            Category = "Eggs",
            Type = "SoftWax",
            Amount = 500
        }, {
            Category = "Eggs",
            Type = "CausticWax",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "Turpentine",
            Amount = 1
        } },
    EnsureGiveOnFull = {
        BlueExtract = 1,
        Oil = 1,
        Ticket = 3
    },
    GrowthMultipliers = {
        Colors = {
            Blue = 1.5
        }
    },
    PollenMultipliers = {
        Colors = {
            Blue = 1.5,
            Red = 0.5
        }
    },
    BeeColorVisitChances = {
        Red = 0.5,
        Blue = 1.333
    },
    NectarMultipliers = {
        Refreshing = 1.4,
        Comforting = 1.4
    }
};
u2["Heat-Treated"] = {
    ID = 11,
    Description = "Grows in about 12hrs, but faster near Red flowers. Grants bonus Red Extracts, Enzymes, x1.4 Invigorating and Motivating Nectar.",
    PromoDescription = "Reusable with a base growth time of 12 hours. Stores around 10 billion Pollen. Grants Red Extracts and Enzymes.\n• Grows up to 50% faster in fields with Red flowers.\n• Red bees are 50% more likely to sip Nectar from this, but Blue Bees are 50% less likely.\n•Grants 50% bonus Red pollen on harvest.\n• Grants +40% Invigorating and Motivating Nectar",
    Reusable = true,
    BulbSizeFactor = 1.5,
    MaxGrowth = 43200,
    PollenCapacity = 25000000000,
    RewardCapacity = 35,
    SipEnergyCost = 25,
    PuffshroomChance = 0.2222222222222222,
    PurchaseLimit = 1,
    PurchaseRequirements = { {
            Type = "Completed Quests",
            Pool = "Riley Bee",
            Amount = 150
        } },
    PuffshroomLevels = { 6, 7 },
    FirstPuffshroomRarityOdds = {
        Common = 1,
        Rare = 0.3,
        Epic = 0.075,
        Legendary = 0.0025,
        Mythic = 0.0001
    },
    PotColor = Color3.fromRGB(162, 61, 62),
    Cost = { {
            Category = "Honey",
            Amount = 750000000000
        }, {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 75
        }, {
            Category = "Eggs",
            Type = "RedExtract",
            Amount = 750
        }, {
            Category = "Eggs",
            Type = "HardWax",
            Amount = 150
        }, {
            Category = "Eggs",
            Type = "SwirledWax",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "Turpentine",
            Amount = 1
        } },
    EnsureGiveOnFull = {
        RedExtract = 1,
        Enzymes = 1,
        Ticket = 3
    },
    GrowthMultipliers = {
        Colors = {
            Red = 1.5
        }
    },
    PollenMultipliers = {
        Colors = {
            Red = 1.5,
            Blue = 0.5
        }
    },
    BeeColorVisitChances = {
        Red = 1.333,
        Blue = 0.5
    },
    NectarMultipliers = {
        Invigorating = 1.4,
        Motivating = 1.4
    }
};
u2.Petal = {
    ID = 12,
    Description = "Grows in about 14 hours, but faster near White flowers. Grants bonus Jelly Beans, Dice, Glitter, and x1.5 Satisfying and Comforting Nectar.",
    PromoDescription = "Reusable with a base growth time of 14 hours. Stores around 100b Pollen. Grants bonus Jelly Beans, Field Dice, and Glitter.\n• Grows up to 50% faster in fields with White flowers.\n• Colorless bees are 50% more likely to sip Nectar from this.\n•Grants 33% bonus White pollen on harvest.\n• Grants +50% Comforting and Satisfying Nectar",
    Reusable = true,
    BulbSizeFactor = 1.6,
    MaxGrowth = 50400,
    PollenCapacity = 100000000000,
    RewardCapacity = 45,
    SipEnergyCost = 25,
    PuffshroomChance = 0.25,
    PurchaseLimit = 1,
    PuffshroomLevels = { 7, 8 },
    FirstPuffshroomRarityOdds = {
        Rare = 1,
        Epic = 0.1,
        Legendary = 0.02,
        Mythic = 0.0001
    },
    PotColor = Color3.fromRGB(235, 235, 235),
    Cost = { {
            Category = "Honey",
            Amount = 5000000000000
        }, {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 100
        }, {
            Category = "Eggs",
            Type = "Glitter",
            Amount = 100
        }, {
            Category = "Eggs",
            Type = "SoftWax",
            Amount = 250
        }, {
            Category = "Eggs",
            Type = "SwirledWax",
            Amount = 50
        }, {
            Category = "Eggs",
            Type = "SuperSmoothie",
            Amount = 25
        } },
    EnsureGiveOnFull = {
        Glitter = 1,
        Ticket = 5
    },
    GrowthMultipliers = {
        Colors = {
            White = 1.5
        }
    },
    PollenMultipliers = {
        Colors = {
            White = 1.5
        }
    },
    BeeColorVisitChances = {
        None = 1.333
    },
    NectarMultipliers = {
        Comforting = 1.5,
        Satisfying = 1.5
    },
    WeevilChanceMultipliers = {
        Weevil = 1.5
    }
};
u2.Plenty = {
    ID = 13,
    Description = "Grows in about 16 hours, but faster in late-game fields. Grants many bonus items and x1.5 of all Nectar.",
    PromoDescription = "Reusable with a base growth time of 16 hours. Stores around 1 trillion Pollen. Grants many bonus items, including Neonberries, Waxes, and Turpentine.\n• Grows 50% faster and grants 50% more pollen on harvest in the Pepper Patch and the Stump, Coconut, and Mountain Top Fields.\n• Gifted bees are 50% more likely to sip Nectar from this.\n• Grants +50% of all Nectar types.",
    DisplayName = "The Planter Of Plenty",
    Reusable = true,
    BulbSizeFactor = 2,
    MaxGrowth = 57600,
    PollenCapacity = 1000000000000,
    RewardCapacity = 60,
    SipEnergyCost = 50,
    PuffshroomChance = 0.3333333333333333,
    PurchaseLimit = 1,
    PuffshroomLevels = { 9, 10 },
    FirstPuffshroomRarityOdds = {
        Rare = 1,
        Epic = 0.33,
        Legendary = 0.04,
        Mythic = 0.001
    },
    PotColor = Color3.fromRGB(37, 37, 43),
    Cost = { {
            Category = "Honey",
            Amount = 100000000000000
        }, {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 500
        }, {
            Category = "Eggs",
            Type = "SuperSmoothie",
            Amount = 100
        }, {
            Category = "Eggs",
            Type = "SwirledWax",
            Amount = 100
        }, {
            Category = "Eggs",
            Type = "CausticWax",
            Amount = 100
        }, {
            Category = "Eggs",
            Type = "Turpentine",
            Amount = 25
        } },
    GrowthMultipliers = {
        Zones = {
            ["Stump Field"] = 1.5,
            ["Pepper Patch"] = 1.5,
            ["Coconut Field"] = 1.5,
            ["Mountain Top Field"] = 1.5
        }
    },
    PollenMultipliers = {
        Color = {
            ["Mountain Top Field"] = 1.333
        }
    },
    BeeVisitChances = {
        Gifted = 1.5
    },
    EnsureGiveOnFull = {
        Neonberry = 5,
        Ticket = 10
    },
    NectarMultipliers = {
        Motivating = 1.5,
        Satisfying = 1.5,
        Comforting = 1.5,
        Invigorating = 1.5,
        Refreshing = 1.5
    },
    WeevilChanceMultipliers = {
        Weevil = 2
    }
};
u2.Festive = {
    ID = 13,
    Description = "Grows in about 4 hours of playtime. Grants many rewards and x3 Nectar!",
    Reusable = false,
    BulbSizeFactor = 1.6,
    MaxGrowth = 14400,
    PollenCapacity = 250000,
    InventoryCapacity = 100,
    SipEnergyCost = 1,
    RewardCapacity = 80,
    PuffshroomChance = 0.1,
    PurchaseLimit = 0,
    PuffshroomLevels = { 1, 2 },
    PotColor = Color3.fromRGB(235, 235, 235),
    Cost = {},
    GrowthMultipliers = {
        Color = {}
    },
    PollenMultipliers = {
        Color = {}
    },
    EnsureGiveOnFull = {
        Ticket = 15
    },
    NectarMultipliers = {
        Motivating = 3,
        Satisfying = 3,
        Comforting = 3,
        Invigorating = 3,
        Refreshing = 3
    }
};
u2.Ticket = {
    ID = 13,
    Description = "Grows in about 2 hours of playtime. Grants Tickets and spawns a Puffshroom!",
    Reusable = false,
    BulbSizeFactor = 1.1,
    MaxGrowth = 7200,
    PollenCapacity = 50000,
    InventoryCapacity = 100,
    SipEnergyCost = 1,
    RewardCapacity = 25,
    PuffshroomChance = 1,
    PurchaseLimit = 0,
    PuffshroomLevels = { 1, 2 },
    PotColor = Color3.fromRGB(235, 206, 99),
    Cost = {},
    GrowthMultipliers = {
        Color = {}
    },
    PollenMultipliers = {
        Color = {}
    },
    EnsureGiveOnFull = {
        Ticket = 10
    },
    NectarMultipliers = {
        Motivating = 2,
        Satisfying = 2,
        Comforting = 2,
        Invigorating = 2,
        Refreshing = 2
    }
};
u2.Sticker = {
    ID = 14,
    Description = "Grows in about 3 hours of playtime. Always grants some Stickers and spawns a Puffshroom (Rare+)!",
    Reusable = false,
    BulbSizeFactor = 1.4,
    MaxGrowth = 10800,
    PollenCapacity = 200000,
    InventoryCapacity = 25,
    SipEnergyCost = 1,
    RewardCapacity = 50,
    PuffshroomChance = 1,
    PurchaseLimit = 0,
    PuffshroomLevels = { 5, 7 },
    PotColor = Color3.fromRGB(235, 206, 99),
    Cost = {},
    NectarMultipliers = {
        Motivating = 2,
        Satisfying = 2,
        Comforting = 2,
        Invigorating = 2,
        Refreshing = 2
    },
    FirstPuffshroomRarityOdds = {
        Rare = 1,
        Epic = 0.2,
        Legendary = 0.01,
        Mythic = 0.0001
    },
    FieldRewardCategoryChanceMultipliers = {
        Sticker = 1.25
    },
    GrowthMultipliers = {
        Color = {}
    },
    PollenMultipliers = {
        Color = {}
    },
    EnsureGiveOnFull = {
        Ticket = 3,
        SmoothDice = 1,
        Neonberry = 1,
        SoftWax = 1,
        Whirligig = 1
    },
    EnsureGiveStickers = { {
            Amount = 3,
            Types = {
                ["Simple Sun"] = 1,
                ["Colorful Buttons"] = 1,
                ["Rubber Duck"] = 2,
                ["Yellow Coffee Mug"] = 2,
                ["Green Plus Sign"] = 2,
                ["Green Check Mark"] = 2,
                Window = 0.5,
                Giraffe = 0.5,
                ["Simple Skyscraper"] = 0.5,
                ["Launching Rocket"] = 0.5,
                ["Red X"] = 0.5,
                ["Yellow Hi"] = 0.5,
                ["Happy Fish"] = 0.5,
                ["Green SELL"] = 0.5,
                ["Coiled Snake"] = 0.5,
                ["Alert Icon"] = 0.5
            }
        }, {
            Amount = 2,
            Types = {
                Window = 1,
                Giraffe = 1,
                ["Simple Skyscraper"] = 1,
                ["Launching Rocket"] = 1,
                ["Red X"] = 1,
                ["Yellow Hi"] = 1,
                ["Colorful Buttons"] = 1,
                ["Happy Fish"] = 1,
                ["Green SELL"] = 1,
                ["Coiled Snake"] = 1,
                ["Simple Sun"] = 1,
                ["Alert Icon"] = 1,
                ["White Flag"] = 0.33,
                ["Shining Halo"] = 0.33,
                ["Pink Chair"] = 0.33,
                ["Blue And Green Marble"] = 0.2,
                ["Yellow Swirled Marble"] = 0.2,
                ["Orange Swirled Marble"] = 0.2,
                ["Blob Bumble Bee"] = 0.05,
                ["Round Rascal Bee"] = 0.05,
                ["Purple Fleuron"] = 0.02,
                Auryn = 0.01,
                ["Offline Voucher"] = 0.005
            }
        } }
};

if game:GetService("RunService"):IsServer() then
    local PlanterTypeRewards = require(game.ServerStorage.Planters.PlanterTypeRewards);

    for i, v in pairs(u2) do
        v.SpecialRewards = PlanterTypeRewards[i];
    end;
end;

local Size = game.ReplicatedStorage.LocalPlanters.PlanterBulbStart.Size;
local Size2 = game.ReplicatedStorage.LocalPlanters.PlanterBulb.Size;

for i, v in pairs(u2) do
    v.Name = i;
    u3[v.ID] = v;

    if not v.RewardCapacity then
        v.RewardCapacity = v.MaxGrowth * 0.0006944444444444445;
    end;

    if not v.DisplayName then
        v.DisplayName = i .. " Planter";
    end;

    v.InvMaxGrowth = 1 / v.MaxGrowth;

    if not v.PollenMultipliers then
        v.PollenMultipliers = {
            Colors = {},
            Zones = {}
        };
    end;

    if not v.PollenMultipliers.Colors then
        v.PollenMultipliers.Colors = {};
    end;

    if not v.PollenMultipliers.Zones then
        v.PollenMultipliers.Zones = {};
    end;

    if not v.GrowthMultipliers then
        v.GrowthMultipliers = {
            Colors = {},
            Zones = {}
        };
    end;

    if not v.GrowthMultipliers.Colors then
        v.GrowthMultipliers.Colors = {};
    end;

    if not v.GrowthMultipliers.Zones then
        v.GrowthMultipliers.Zones = {};
    end;

    if not v.BulbSizeFactor then
        v.BulbSizeFactor = 1;
    end;

    local v4 = game.ReplicatedStorage.LocalPlanters["Planter Pots"]:FindFirstChild(v.DisplayName) or game.ReplicatedStorage.LocalPlanters["Planter Pots"]:FindFirstChild("Plastic Planter"):Clone();
    local Position = v4.Soil.BulbAttach.Position;
    v4:Clone();
    Size:Lerp(Size2 * (v.BulbSizeFactor or 1), 1);
    local _, v5 = v4:GetBoundingBox();
    v.PotHeight = v5.Y + Position.Y + 1;
    v.MaxBulbHeight = game.ReplicatedStorage.LocalPlanters.PlanterBulb.Size.Y * v.BulbSizeFactor;
    v.PotModel = v4;
    local Y = game.ReplicatedStorage.LocalPlanters.PlanterBulbStart.Size.Y;
    v.MinVisitHeight = v.PotHeight + Y;
    v.MaxVisitHeightAdd = v.MaxBulbHeight - Y;
end;

function v1.GetTypes() -- Line: 1658
    -- upvalues: u2 (copy)
    return u2;
end;

function v1.Get(p6) -- Line: 1663
    -- upvalues: u2 (copy)
    return u2[p6];
end;

function v1.GetByID(p7) -- Line: 1667
    -- upvalues: u3 (copy)
    return u3[p7];
end;

function v1.NameToID(p8) -- Line: 1671
    -- upvalues: u2 (copy)
    return u2[p8].ID;
end;

function v1.IDToName(p9) -- Line: 1676
    -- upvalues: u3 (copy)
    return u3[p9].Name;
end;

return v1;