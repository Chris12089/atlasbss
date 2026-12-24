-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
u1.REQ_INVALID_COLOR = 1;
u1.REQ_INVALID_LVL = 2;
u1.REQ_INVALID_BEE_TYPE = 3;
u1.REQ_INVALID_BEE_ABILITIES = 4;
u1.REQ_NOT_GIFTED = 5;
u1.REQ_INVALID_MUTATIONS = 6;
u1.REQ_INVALID_RARITY = 7;
local u2 = {};
u1.Types = u2;
u2.Thimble = {
    Description = "A tiny cup that usually protects our fingers. Bees can wear it as a hat.",
    Rarity = "Common",
    EquipLimit = 3,
    Requirements = {
        Lvl = 3
    },
    Modifiers = { {
            Stat = "ConvertAdd",
            Resolution = 1,
            Chance = 1,
            Value = { 20, 40 }
        }, {
            Stat = "ConvertMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.01, 1.05 }
        } },
    HiveBonuses = { {
            Type = "BaseProductionRate",
            Op = "Add",
            Value = 0.01,
            Chance = {
                ScalingPower = 2,
                Value = { 0.1, 1 }
            }
        } },
    Upgrades = { {
            BeeStat = "ConvertAdd",
            Max = 20,
            Chance = 0.75,
            Value = {
                Resolution = 1,
                Value = { 1, 2 },
                Bias = { 3, 1 }
            }
        }, {
            BeeStat = "ConvertMul",
            Max = 5,
            Value = 0.01,
            Chance = 0.5
        }, {
            HiveBonusStat = "BaseProductionRate",
            Op = "Add",
            Max = 9,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.25 }
            }
        }, {
            HiveBonusStat = "BaseProductionRate",
            Op = "Mul",
            CausticOnly = true,
            Value = 1.01,
            Max = 1,
            Chance = {
                Linear = true,
                Value = { 0.001, 0.01 }
            }
        } }
};
u2.Bandage = {
    Description = "Heals cuts in no time and make a bee look tough.",
    Rarity = "Common",
    EquipLimit = 3,
    Requirements = {
        Lvl = 3
    },
    Modifiers = { {
            Stat = "GatherAdd",
            Resolution = 1,
            Chance = 1,
            Value = { 3, 6 }
        }, {
            Stat = "EnergyMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.05, 1.1 }
        }, {
            Stat = "AttackMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.01, 1.03 },
            Bias = { 3, 1 }
        } },
    HiveBonuses = {},
    Upgrades = { {
            BeeStat = "GatherAdd",
            Max = 10,
            Value = 1,
            Chance = 0.5
        }, {
            BeeStat = "EnergyMul",
            Max = 10,
            Value = 0.01,
            Chance = 0.5
        }, {
            HiveBonusStat = "BeeAttackMultiplier",
            Op = "Mul",
            CausticOnly = true,
            Value = 1.01,
            Max = 1,
            Chance = {
                Linear = true,
                Value = { 0.001, 0.01 }
            }
        }, {
            BeeStat = "AttackAdd",
            CausticOnly = true,
            Max = 1,
            Value = 1,
            Chance = {
                ScalingPower = 2,
                Value = { 0.01, 0.1 }
            }
        } }
};
u2.Thumbtack = {
    Description = "A small pin used to fasten stuff down or as a makeshift stinger.",
    Rarity = "Common",
    EquipLimit = 2,
    Requirements = {
        Lvl = 6,
        Color = "Red"
    },
    Modifiers = { {
            Stat = "GatherAdd",
            Resolution = 1,
            Chance = 1,
            Value = { 1, 3 },
            Bias = { 3, 1 }
        }, {
            Stat = "CriticalPower",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.05, 0.1 },
            Bias = { 3, 1 }
        }, {
            Stat = "AttackMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.02, 1.05 },
            Bias = { 3, 1 }
        }, {
            Stat = "AttackAdd",
            Value = 1,
            Chance = {
                ScalingPower = 3,
                Value = { 0.002, 0.1 }
            }
        } },
    HiveBonuses = { {
            Type = "BeeAttackMultiplier",
            Op = "Add",
            Params = {
                Color = "Red"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.03 },
                Bias = { 3, 1 }
            },
            Chance = {
                ScalingPower = 2,
                Value = { 0.01, 0.1 }
            }
        } },
    Upgrades = { {
            BeeStat = "GatherAdd",
            Max = 15,
            Chance = 0.2,
            Value = {
                Resolution = 1,
                Value = { 1, 2 },
                Bias = { 4, 1 }
            }
        }, {
            BeeStat = "CriticalPower",
            Max = 15,
            Chance = 0.4,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 5, 1 }
            }
        }, {
            BeeStat = "AttackMul",
            Max = 15,
            Chance = 0.4,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 5, 1 }
            }
        }, {
            BeeStat = "AttackAdd",
            Max = 1,
            Value = 1,
            Chance = {
                ScalingPower = 2,
                Value = { 0.001, 0.01 }
            }
        }, {
            HiveBonusStat = "BeeAttackMultiplier",
            Max = 3,
            Op = "Add",
            Params = {
                Color = "Red"
            },
            Value = {
                Value = 0.01
            },
            Chance = {
                ScalingPower = 2,
                Value = { 0.0004, 0.01 }
            }
        }, {
            HiveBonusStat = "BeeAttackMultiplier",
            CausticOnly = true,
            Max = 3,
            Op = "Add",
            Value = 0.01,
            Chance = {
                ScalingPower = 2,
                Value = { 0.0004, 0.01 }
            }
        } }
};
u2["Bottle Cap"] = {
    Description = "The discarded top from a bottle of pop.",
    Rarity = "Common",
    EquipLimit = 3,
    Requirements = {
        Lvl = 4,
        Rarities = { "Common", "Rare" }
    },
    Modifiers = { {
            Stat = "ConvertAdd",
            Resolution = 1,
            Chance = 1,
            Value = { 10, 20 },
            Bias = { 3, 1 }
        }, {
            Stat = "CriticalChance",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.01, 0.02 },
            Bias = { 5, 1 }
        }, {
            Stat = "CriticalPower",
            Resolution = 0.01,
            Chance = 0.01,
            Value = { 0.05, 0.1 },
            Bias = { 2, 1 }
        } },
    Upgrades = { {
            BeeStat = "ConvertAdd",
            Max = 15,
            Chance = 0.5,
            Value = {
                Resolution = 1,
                Value = { 3, 5 },
                Bias = { 2, 1 }
            }
        }, {
            BeeStat = "CriticalPower",
            Max = 10,
            Chance = 0.3,
            Value = {
                Resolution = 0.01,
                Value = { 0.02, 0.05 },
                Bias = { 2, 1 }
            }
        }, {
            BeeStat = "CriticalChance",
            Max = 5,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 10, 1 }
            },
            Chance = {
                ScalingPower = 1,
                Value = { 0.05, 0.2 }
            }
        }, {
            HiveBonusStat = "CriticalPower",
            Op = "Add",
            Max = 5,
            Value = {
                Resolution = 0.01,
                Value = { 0.02, 0.03 },
                Bias = { 3, 1 }
            },
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.001, 0.01 }
            }
        }, {
            BeeAbility = "Buzz Bomb",
            CausticOnly = true,
            Max = 1,
            Value = 1,
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.001, 0.01 }
            }
        } }
};
u2.Paperclip = {
    Description = "A helpful trinket that keeps stacks of paper together without staples, tape, or glue.",
    Rarity = "Common",
    EquipLimit = 2,
    Requirements = {
        Lvl = 7,
        Rarities = { "Rare", "Epic" }
    },
    Modifiers = { {
            Stat = "AbilityRate",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.01, 1.03 },
            Bias = { 4, 1 }
        }, {
            Stat = "AbilityPollen",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.05, 1.15 },
            Bias = { 4, 1 }
        } },
    HiveBonuses = { {
            Type = "AbilityTokenLifespan",
            Op = "Add",
            Chance = 1,
            Resolution = 0.01,
            Value = { 0.01, 0.03 },
            Bias = { 5, 1 }
        } },
    Upgrades = { {
            BeeStat = "ConvertAtHiveMul",
            Max = 20,
            Chance = 1,
            Value = { 0.02, 0.03 }
        }, {
            BeeStat = "AbilityPollen",
            Max = 20,
            Value = { 0.01, 0.02 },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.25 }
            }
        }, {
            BeeStat = "AbilityRate",
            Max = 3,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 3,
            Value = 0.01,
            Params = {
                Tag = "Bee Ability"
            },
            Chance = {
                Linear = true,
                Value = { 0.004, 0.02 }
            }
        }, {
            HiveBonusStat = "AbilityTokenLifespan",
            Op = "Add",
            Max = 3,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 3, 1 }
            },
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.002, 0.01 }
            }
        }, {
            BeeAbility = "Token Link",
            CausticOnly = true,
            Max = 1,
            Value = 1,
            Chance = {
                Linear = true,
                Value = { 0.0006666666666666666, 0.006666666666666667 }
            }
        } }
};
u2.Whistle = {
    Description = "Bees can blow into this to startle everyone around them.",
    Rarity = "Common",
    EquipLimit = 1,
    Requirements = {
        Lvl = 8,
        Types = { "Brave", "Commander", "Rascal", "Demo", "Cool", "Rage" }
    },
    Modifiers = { {
            Stat = "MovespeedMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.05, 1.1 }
        }, {
            Stat = "CriticalPower",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.15, 0.25 },
            Bias = { 2, 1 }
        }, {
            Stat = "EnergyMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.45, 0.55 }
        } },
    Abilities = { {
            Name = "Haste"
        } },
    Upgrades = { {
            BeeStat = "MovespeedMul",
            Max = 15,
            Chance = 0.33,
            Value = {
                Value = { 0.01, 0.02 }
            }
        }, {
            BeeStat = "CriticalPower",
            Max = 20,
            Chance = 0.66,
            Value = {
                Resolution = 0.01,
                Value = { 0.02, 0.03 }
            }
        }, {
            HiveBonusStat = "PlayerMovespeed",
            Op = "Mul",
            Max = 1,
            Value = 1.01,
            Chance = {
                Linear = true,
                Value = { 0.001, 0.004 }
            }
        }, {
            HiveBonusStat = "BeeMovespeedMultiplier",
            Op = "Add",
            CausticOnly = true,
            Max = 1,
            Value = 0.01,
            Chance = {
                Linear = true,
                Value = { 0.002, 0.01 }
            }
        }, {
            HiveBonusStat = "SuperCritPower",
            Op = "Add",
            CausticOnly = true,
            Max = 10,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 }
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        }, {
            BeeAbility = "Melody",
            CausticOnly = true,
            Max = 1,
            Value = 1,
            Chance = {
                ScalingPower = 2,
                Value = { 0.0001, 0.001 }
            }
        } }
};
u2.Sweatband = {
    Description = "This absorbant strap keeps sweat out of your eyes while looking vaguely patriotic.",
    Rarity = "Common",
    EquipLimit = 3,
    Requirements = {
        Lvl = 5
    },
    Modifiers = { {
            Stat = "EnergyMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.15, 1.2 }
        }, {
            Stat = "GatherRedMul",
            Resolution = 0.01,
            Value = { 1.15, 1.2 },
            Chance = {
                Linear = true,
                Value = { 0.4, 0.6 }
            }
        }, {
            Stat = "GatherWhiteMul",
            Resolution = 0.01,
            Value = { 1.15, 1.2 },
            Chance = {
                Linear = true,
                Value = { 0.4, 0.6 }
            }
        }, {
            Stat = "GatherBlueMul",
            Resolution = 0.01,
            Value = { 1.15, 1.2 },
            Chance = {
                Linear = true,
                Value = { 0.4, 0.6 }
            }
        } },
    HiveBonuses = { {
            Type = "PollenBonus",
            Op = "Add",
            Value = 0.01,
            Params = {
                Color = "Red"
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.25 }
            }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Value = 0.01,
            Params = {
                Color = "White"
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.25 }
            }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Value = 0.01,
            Params = {
                Color = "Blue"
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.25 }
            }
        } },
    Upgrades = {
        {
            BeeStat = "EnergyMul",
            Max = 20,
            Chance = 0.5,
            Value = {
                Value = { 0.01, 0.03 }
            }
        },
        {
            BeeStat = "GatherRedMul",
            Max = 20,
            Chance = 0.15,
            Value = {
                Value = { 0.01, 0.02 }
            }
        },
        {
            BeeStat = "GatherWhiteMul",
            Max = 20,
            Chance = 0.15,
            Value = {
                Value = { 0.01, 0.02 }
            }
        },
        {
            BeeStat = "GatherBlueMul",
            Max = 20,
            Chance = 0.15,
            Value = {
                Value = { 0.01, 0.02 }
            }
        },
        {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Value = 0.01,
            Max = 1,
            Params = {
                Color = "Red"
            },
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.0002, 0.01 }
            }
        },
        {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Value = 0.01,
            Max = 1,
            Params = {
                Color = "White"
            },
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.0001, 0.01 }
            }
        },
        {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Value = 0.01,
            Max = 1,
            Params = {
                Color = "Blue"
            },
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.0001, 0.01 }
            }
        },
        {
            HiveBonusStat = "MaxBeeEnergy",
            Op = "Add",
            Max = 5,
            Value = 0.01,
            Chance = {
                Linear = true,
                Value = { 0.0001, 0.02 }
            }
        },
        {
            HiveBonusStat = "PollenBonus",
            CausticOnly = true,
            Op = "Add",
            Value = 0.01,
            Max = 1,
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.0001, 0.001 }
            }
        }
    }
};
u2["Pink Shades"] = {
    Description = "Flamboyant glasses that protect your eyes while making you look like a rock star.",
    Rarity = "Common",
    EquipLimit = 1,
    Requirements = {
        Lvl = 10,
        Gifted = true,
        Types = { "Basic", "Rad", "Bomber", "Demo", "Honey", "Shy" }
    },
    Modifiers = { {
            Stat = "AbilityPollen",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.15, 1.25 }
        }, {
            Stat = "CriticalPower",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.25, 0.5 }
        }, {
            Stat = "CriticalChance",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.2, 0.3 }
        }, {
            Stat = "SuperCritChance",
            Resolution = 0.01,
            Value = { 0.1, 0.15 },
            Chance = {
                Linear = true,
                Value = { 0.25, 0.75 }
            }
        } },
    Upgrades = { {
            BeeStat = "CriticalChance",
            Max = 19,
            Chance = 0.55,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 }
            }
        }, {
            BeeStat = "SuperCritChance",
            Max = 20,
            Chance = 0.3,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 }
            }
        }, {
            BeeStat = "AbilityPollen",
            Max = 20,
            Chance = 0.15,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 }
            }
        }, {
            HiveBonusStat = "SuperCritPower",
            Op = "Add",
            Max = 10,
            Value = {
                Resolution = 0.01,
                Value = { 0.02, 0.03 }
            },
            Chance = {
                Linear = true,
                Value = { 0.025, 0.1 }
            }
        }, {
            HiveBonusStat = "SuperCritChance",
            Op = "Add",
            CausticOnly = true,
            Value = 0.01,
            Max = 1,
            Chance = {
                Linear = true,
                Value = { 0.025, 0.1 }
            }
        }, {
            BeeAbility = "Focus",
            CausticOnly = true,
            Max = 1,
            Value = 1,
            Chance = {
                Linear = true,
                Value = { 0.05, 0.25 }
            }
        } }
};
u2["Charm Bracelet"] = {
    Description = "Bedazzles your bees with a shimmering assortment of symbols that are lucky somehow.",
    Rarity = "Common",
    EquipLimit = 1,
    Requirements = {
        Lvl = 12,
        Rarities = { "Legendary" }
    },
    Modifiers = { {
            Stat = "ConvertMul",
            Chance = 1,
            Value = { 1.15, 1.2 }
        }, {
            Stat = "CriticalChance",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.1, 0.15 }
        }, {
            Stat = "MarkDur",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.04, 1.08 }
        }, {
            Stat = "AbilityRate",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.03, 1.06 }
        } },
    HiveBonuses = { {
            Type = "Luck",
            Op = "Add",
            Value = 0.01,
            Chance = 1
        }, {
            Type = "HoneyAtHive",
            Op = "Add",
            Value = 0.01,
            Chance = {
                Linear = true,
                Value = { 0.1, 0.2 }
            }
        }, {
            Type = "HoneyFromTokens",
            Op = "Add",
            Value = 0.01,
            Chance = {
                Linear = true,
                Value = { 0.1, 0.2 }
            }
        }, {
            Type = "ConversionAtHive",
            Op = "Add",
            Value = 0.01,
            Chance = {
                Linear = true,
                Value = { 0.1, 0.2 }
            }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Value = 0.01,
            Params = {
                Zone = "Mushroom Field"
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.2 }
            }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Value = 0.01,
            Params = {
                Zone = "Blue Flower Field"
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.2 }
            }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Value = 0.01,
            Params = {
                Zone = "Sunflower Field"
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.2 }
            }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Value = 0.01,
            Params = {
                Zone = "Dandelion Field"
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.2 }
            }
        } },
    Upgrades = { {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 20,
            Chance = 0.25,
            Params = {
                Zone = "Dandelion Field"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 2, 1 }
            },
            Bias = { 3, 1 }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 20,
            Chance = 0.25,
            Params = {
                Zone = "Mushroom Field"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 2, 1 }
            },
            Bias = { 3, 1 }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 20,
            Chance = 0.25,
            Params = {
                Zone = "Blue Flower Field"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 2, 1 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 20,
            Chance = 0.25,
            Params = {
                Zone = "Sunflower Field"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 2, 1 }
            },
            Bias = { 3, 1 }
        }, {
            BeeAbility = "Melody",
            CausticOnly = true,
            Max = 1,
            Value = 1,
            Chance = {
                ScalingPower = 2,
                Value = { 0.001, 0.02 }
            }
        } }
};
u2["Bead Lizard"] = {
    Description = "Threaded plastic beads arranged to look like a reptile. Would make a good keychain.",
    Rarity = "Common",
    EquipLimit = 1,
    Requirements = {
        Lvl = 9,
        Rarities = { "Common", "Rare" }
    },
    Modifiers = { {
            Stat = "ConvertMul",
            Chance = 1,
            Value = { 1.2, 1.3 }
        }, {
            Stat = "FlameChance",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.08, 0.12 }
        }, {
            Stat = "BubbleChance",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.08, 0.12 }
        } },
    Upgrades = { {
            BeeStat = "ConvertMul",
            Max = 20,
            Chance = 0.33,
            Value = {
                Value = { 0.02, 0.04 },
                Bias = { 3, 1 }
            }
        }, {
            BeeStat = "FlameChance",
            Max = 20,
            Chance = 0.33,
            Value = {
                Value = { 0.01, 0.02 },
                Bias = { 3, 1 }
            }
        }, {
            BeeStat = "BubbleChance",
            Max = 20,
            Chance = 0.33,
            Value = {
                Value = { 0.01, 0.02 },
                Bias = { 3, 1 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Value = 0.01,
            Max = 10,
            Params = {
                Tag = "Bubble"
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Value = 0.01,
            Max = 10,
            Params = {
                Tag = "Flame"
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        }, {
            BeeAbility = "Token Link",
            CausticOnly = true,
            Max = 1,
            Value = 1,
            Chance = {
                Linear = true,
                Value = { 0.05, 0.33 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            CausticOnly = true,
            Op = "Add",
            Value = 0.01,
            Max = 5,
            Params = {
                Tag = "Bee Ability"
            },
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.001, 0.05 }
            }
        } }
};
u2["Smiley Sticker"] = {
    Description = "This happy seal of approval is only for the brightest of bees.",
    Rarity = "Common",
    EquipLimit = 2,
    Requirements = {
        Lvl = 7,
        Gifted = true
    },
    Modifiers = { {
            Stat = "EnergyMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.15, 1.25 }
        }, {
            Stat = "BombPollen",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.1, 1.2 }
        }, {
            Stat = "MarkDur",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.05, 1.1 }
        } },
    HiveBonuses = { {
            Type = "MarkDurationMultiplier",
            Op = "Add",
            Value = 0.01,
            Chance = {
                Linear = true,
                Value = { 0.025, 0.1 }
            }
        } },
    Upgrades = { {
            BeeStat = "EnergyMul",
            Max = 20,
            Chance = 0.33,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.03 },
                Bias = { 2, 1 }
            }
        }, {
            BeeStat = "BombPollen",
            Max = 20,
            Chance = 0.33,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 2, 1 }
            }
        }, {
            BeeStat = "MarkDur",
            Max = 20,
            Value = 0.01,
            Chance = 0.33
        }, {
            HiveBonusStat = "MaxBeeEnergy",
            Op = "Add",
            Max = 3,
            Value = 0.01,
            Chance = {
                Linear = true,
                Value = { 0.01, 0.05 }
            }
        }, {
            HiveBonusStat = "MarkDurationMultiplier",
            Op = "Add",
            Max = 1,
            Value = 0.01,
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.001, 0.01 }
            }
        }, {
            BeeAbility = "Blue Bomb",
            CausticOnly = true,
            Max = 1,
            Value = 1,
            Chance = {
                ScalingPower = 0.5,
                Value = { 0.0002, 0.002 }
            }
        }, {
            BeeAbility = "Honey Mark",
            CausticOnly = true,
            Max = 1,
            Value = 1,
            Chance = {
                ScalingPower = 0.5,
                Value = { 0.0002, 0.002 }
            }
        } }
};
u2.Kazoo = {
    Description = "A plastic instrument that\'s kind of like a recorder, but more obnoxious.",
    Rarity = "Common",
    EquipLimit = 1,
    Requirements = {
        Lvl = 9,
        Types = { "Brave", "Bumble", "Bubble", "Riley", "Shocked", "Buoyant" }
    },
    Modifiers = { {
            Stat = "ConvertMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.2, 1.3 }
        }, {
            Stat = "CriticalPower",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.2, 0.3 }
        }, {
            Stat = "EnergyMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.45, 0.55 }
        } },
    HiveBonuses = { {
            Type = "CriticalPower",
            Op = "Add",
            Value = {
                Resolution = 0.01,
                Value = { 0.02, 0.05 },
                Bias = { 3, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.25 }
            }
        } },
    Abilities = { {
            Name = "Melody"
        } },
    Upgrades = { {
            BeeStat = "ConvertMul",
            Max = 20,
            Chance = 0.5,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.03 },
                Bias = { 2, 1 }
            }
        }, {
            BeeStat = "CriticalPower",
            Max = 20,
            Chance = 0.5,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.03 },
                Bias = { 2, 1 }
            }
        }, {
            HiveBonusStat = "CriticalPower",
            Op = "Add",
            Max = 5,
            Value = 0.01,
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.01, 0.05 }
            }
        }, {
            HiveBonusStat = "SuperCritPower",
            Op = "Add",
            CausticOnly = true,
            Max = 5,
            Value = 0.01,
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.02, 0.08 }
            }
        } }
};
u2["Camo Bandana"] = {
    Description = "For any bee that wants to be seen looking like it wants to be unseen.",
    Rarity = "Common",
    EquipLimit = 3,
    Requirements = {
        Lvl = 8,
        AbilityTags = { "Bomb" }
    },
    Modifiers = { {
            Stat = "GatherMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.1, 1.15 }
        }, {
            Stat = "BuzzBombPollen",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.15, 1.25 }
        }, {
            Stat = "AttackAdd",
            Resolution = 1,
            Value = { 1, 1 },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.5 }
            }
        } },
    HiveBonuses = { {
            Type = "PollenBonus",
            Op = "Add",
            Chance = 1,
            Params = {
                Tag = "Buzz Bomb"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.02, 0.05 },
                Bias = { 2, 1 }
            }
        }, {
            Type = "ContainerSpaceMultiplier",
            Op = "Add",
            Params = {
                Zone = "Pumpkin Patch"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.04, 0.08 },
                Bias = { 2, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.25 }
            }
        }, {
            Type = "ContainerSpaceMultiplier",
            Op = "Add",
            Params = {
                Zone = "Coconut Field"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.04, 0.08 },
                Bias = { 2, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.25 }
            }
        } },
    Upgrades = {
        {
            BeeStat = "GatherMul",
            Max = 20,
            Chance = 0.33,
            Value = {
                Resolution = 0.01,
                Value = { 0.02, 0.04 },
                Bias = { 2, 1 }
            }
        },
        {
            BeeStat = "BuzzBombPollen",
            Max = 20,
            Chance = 0.33,
            Value = {
                Resolution = 0.01,
                Value = { 0.02, 0.04 },
                Bias = { 2, 1 }
            }
        },
        {
            BeeStat = "CriticalPower",
            Max = 20,
            Chance = 0.33,
            Value = {
                Resolution = 0.01,
                Value = { 0.02, 0.04 },
                Bias = { 2, 1 }
            }
        },
        {
            BeeStat = "SuperCritPower",
            CausticOnly = true,
            Max = 20,
            Chance = 0.33,
            Value = {
                Resolution = 0.01,
                Value = { 0.1, 0.15 },
                Bias = { 2, 1 }
            }
        },
        {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 5,
            Params = {
                Tag = "Buzz Bomb"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 }
            },
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.05, 0.33 }
            }
        },
        {
            HiveBonusStat = "ContainerSpaceMultiplier",
            Op = "Add",
            Value = 0.01,
            Max = 5,
            Params = {
                Zone = "Coconut Field"
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.1 }
            }
        },
        {
            HiveBonusStat = "ContainerSpaceMultiplier",
            Op = "Add",
            Max = 5,
            Value = 0.01,
            Params = {
                Zone = "Pumpkin Patch"
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.1 }
            }
        },
        {
            HiveBonusStat = "SuperCritPower",
            Op = "Add",
            CausticOnly = true,
            Max = 5,
            Value = 0.01,
            Chance = {
                Linear = true,
                Value = { 0.05, 0.1 }
            }
        }
    }
};
u2["Bang Snap"] = {
    Description = "These are the only explosives suitable for young bees and beekeepers.",
    Rarity = "Common",
    EquipLimit = 1,
    Requirements = {
        Lvl = 10,
        Rarities = { "Common", "Rare", "Epic" }
    },
    Modifiers = { {
            Stat = "BombPollen",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.1, 1.15 }
        }, {
            Stat = "CriticalChance",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.01, 0.03 },
            Bias = { 3, 1 }
        } },
    Abilities = { {
            NamePool = { { "Buzz Bomb", 1 }, { "Red Bomb", 1 }, { "Blue Bomb", 1 } }
        } },
    Upgrades = {
        {
            BeeStat = "BombPollen",
            Max = 20,
            Chance = 0.5,
            Value = {
                Resolution = 0.01,
                Value = { 0.02, 0.04 }
            }
        },
        {
            BeeStat = "CriticalChance",
            Max = 10,
            Chance = 0.5,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 2, 1 }
            }
        },
        {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 5,
            Params = {
                Tag = "Bomb"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 3, 1 }
            },
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.005, 0.05 }
            }
        },
        {
            CausticOnly = true,
            Max = 1,
            Value = 1,
            BeeAbilityPool = { { "Buzz Bomb+", 1 }, { "Red Bomb+", 1 }, { "Blue Bomb+", 1 } },
            Chance = {
                ScalingPower = 0.5,
                Value = { 0.001, 0.01 }
            }
        },
        {
            HiveBonusStat = "PollenConversion",
            Op = "Add",
            CausticOnly = true,
            Value = 0.01,
            Max = 1,
            Params = {
                Tag = "Bomb"
            },
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.01, 0.05 }
            }
        },
        {
            HiveBonusStat = "PollenConversion",
            Op = "Add",
            CausticOnly = true,
            Value = 0.01,
            Max = 1,
            Params = {
                Tag = "Buzz Bomb"
            },
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.01, 0.1 }
            }
        },
        {
            HiveBonusStat = "PollenConversion",
            Op = "Add",
            CausticOnly = true,
            Value = 0.01,
            Max = 1,
            Params = {
                Tag = "Blue Bomb"
            },
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.01, 0.1 }
            }
        },
        {
            HiveBonusStat = "PollenConversion",
            Op = "Add",
            CausticOnly = true,
            Value = 0.01,
            Max = 1,
            Params = {
                Tag = "Red Bomb"
            },
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.01, 0.1 }
            }
        }
    }
};
u2.Beret = {
    Description = "Only the blue bees are cool enough to don this comfy cap.",
    Rarity = "Common",
    EquipLimit = 2,
    Requirements = {
        Lvl = 11,
        Color = "Blue"
    },
    Modifiers = { {
            Stat = "ConvertAdd",
            Resolution = 1,
            Chance = 1,
            Value = { 10, 20 }
        }, {
            Stat = "ConvertMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.05, 1.1 }
        }, {
            Stat = "AbilityPollen",
            Resolution = 0.01,
            Value = { 1.01, 1.05 },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.5 }
            }
        } },
    HiveBonuses = { {
            Type = "ContainerSpace",
            Op = "Add",
            Resolution = 1000,
            Chance = 1,
            Value = { 10000, 20000 },
            Bias = { 2, 1 }
        } },
    Upgrades = { {
            BeeStat = "ConvertAdd",
            Max = 20,
            Chance = 0.5,
            Value = {
                Resolution = 1,
                Value = { 1, 2 },
                Bias = { 2, 1 }
            }
        }, {
            BeeStat = "ConvertMul",
            Max = 20,
            Chance = 0.5,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 3, 1 }
            }
        }, {
            HiveBonusStat = "ContainerSpace",
            Op = "Add",
            Max = 5,
            Value = {
                Resolution = 500,
                Value = { 2000, 3000 },
                Bias = { 2, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.25, 0.5 }
            }
        }, {
            HiveBonusStat = "ContainerSpaceMultiplier",
            Op = "Add",
            Value = 0.01,
            Max = 5,
            Params = {
                Color = "Blue"
            },
            Chance = {
                Linear = true,
                Value = { 0.02, 0.1 }
            }
        }, {
            HiveBonusStat = "ContainerSpaceMultiplier",
            Op = "Add",
            CausticOnly = true,
            Value = 0.01,
            Max = 5,
            Chance = {
                Linear = true,
                Value = { 0.001, 0.05 }
            }
        }, {
            BeeAbility = "Blue Boost",
            CausticOnly = true,
            Max = 1,
            Value = 1,
            Chance = {
                ScalingPower = 0.5,
                Value = { 0.0002, 0.002 }
            }
        } }
};
u2.Lei = {
    Description = "Threaded petals to drape around your décolletage.",
    Rarity = "Common",
    EquipLimit = 1,
    Requirements = {
        Lvl = 14,
        Types = { "Basic", "Looker", "Stubborn", "Hasty", "Exhausted" }
    },
    Modifiers = { {
            Stat = "GatherAdd",
            Resolution = 1,
            Chance = 1,
            Value = { 10, 20 }
        }, {
            Stat = "GatherMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.1, 1.2 }
        }, {
            Stat = "GatherPollinationChance",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.2, 0.3 }
        }, {
            Stat = "AbilityRate",
            Value = 1.01,
            Chance = {
                Linear = true,
                Value = { 0.1, 0.5 }
            }
        } },
    HiveBonuses = { {
            Type = "PollenBonus",
            Op = "Add",
            Params = {
                Zone = "Sunflower Field"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.03, 0.05 },
                Bias = { 2, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.25 }
            }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Params = {
                Zone = "Blue Flower Field"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.03, 0.05 },
                Bias = { 2, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.25 }
            }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Params = {
                Zone = "Rose Field"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.03, 0.05 },
                Bias = { 2, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.25 }
            }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Params = {
                Zone = "Coconut Field"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.03, 0.05 },
                Bias = { 2, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.1 }
            }
        } },
    Upgrades = {
        {
            BeeStat = "GatherAdd",
            Max = 20,
            Chance = 0.33,
            Value = {
                Resolution = 1,
                Value = { 1, 2 },
                Bias = { 3, 1 }
            }
        },
        {
            BeeStat = "GatherMul",
            Max = 20,
            Chance = 0.33,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 2, 1 }
            }
        },
        {
            BeeStat = "GatherPollinationChance",
            Max = 20,
            Value = 0.01,
            Chance = 0.33
        },
        {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 10,
            Params = {
                Zone = "Sunflower Field"
            },
            Value = {
                Resolution = 0.02,
                Value = { 0.01, 0.02 }
            },
            Chance = {
                Linear = true,
                Value = { 0.02, 0.1 }
            }
        },
        {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 10,
            Params = {
                Zone = "Blue Flower Field"
            },
            Value = {
                Resolution = 0.02,
                Value = { 0.01, 0.02 }
            },
            Chance = {
                Linear = true,
                Value = { 0.02, 0.1 }
            }
        },
        {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 10,
            Params = {
                Zone = "Rose Field"
            },
            Value = {
                Resolution = 0.02,
                Value = { 0.01, 0.02 }
            },
            Chance = {
                Linear = true,
                Value = { 0.02, 0.1 }
            }
        },
        {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 10,
            Params = {
                Zone = "Coconut Field"
            },
            Value = {
                Resolution = 0.02,
                Value = { 0.01, 0.02 }
            },
            Chance = {
                Linear = true,
                Value = { 0.02, 0.1 }
            }
        },
        {
            CausticOnly = true,
            Max = 1,
            Value = 1,
            BeeAbilityPool = { { "Blue Boost", 1 }, { "Red Boost", 1 } },
            Chance = {
                ScalingPower = 0.5,
                Value = { 0.001, 0.01 }
            }
        }
    }
};
u2["Elf Cap"] = {
    Description = "A darling cap fitted with a bell to keep the laborer alert.",
    Rarity = "Common",
    EquipLimit = 2,
    Beesmas = true,
    OldRNG = true,
    Requirements = {
        Lvl = 3
    },
    Modifiers = { {
            Stat = "ConvertAdd",
            Resolution = 1,
            Chance = 1,
            Value = { 25, 50 }
        }, {
            Stat = "ConvertAtHiveMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.1, 1.2 }
        } },
    HiveBonuses = { {
            Type = "ConversionAtHive",
            Op = "Add",
            Value = { 0.01, 0.03 }
        } },
    Upgrades = { {
            BeeStat = "ConvertAdd",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 1,
                Value = { 2, 3 },
                Bias = { 3, 1 }
            }
        }, {
            BeeStat = "ConvertAtHiveMul",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 2, 1 }
            }
        }, {
            HiveBonusStat = "ConversionAtHive",
            Op = "Add",
            Max = 5,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 4, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.2 }
            }
        }, {
            HiveBonusStat = "HoneyAtHive",
            Op = "Add",
            Max = 10,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 3, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        } }
};
u2["Beesmas Top"] = {
    Description = "Younger bees enjoy giving this traditional Beesmas toy a spin.",
    Rarity = "Common",
    EquipLimit = 3,
    Beesmas = true,
    OldRNG = true,
    Requirements = {
        Lvl = 4,
        Rarities = { "Common", "Rare" }
    },
    Modifiers = { {
            Stat = "CriticalChance",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.05, 0.1 }
        }, {
            Stat = "AbilityRate",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.05, 1.1 }
        }, {
            Stat = "EnergyMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.75, 0.85 }
        }, {
            Stat = "AttackAdd",
            Resolution = 1,
            Chance = 0.1,
            Value = { 1, 1 }
        } },
    HiveBonuses = { {
            Type = "CriticalPower",
            Op = "Add",
            Resolution = 0.01,
            Value = { 0.02, 0.05 }
        } },
    Upgrades = { {
            BeeStat = "EnergyMul",
            Max = 15,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.05, 0.1 },
                Bias = { 2, 1 }
            }
        }, {
            BeeStat = "AbilityRate",
            Max = 10,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.3, 1 }
            }
        }, {
            BeeStat = "CriticalChance",
            Max = 10,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.3, 1 }
            }
        }, {
            HiveBonusStat = "CriticalPower",
            Op = "Add",
            Max = 10,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        } }
};
u2["Warm Scarf"] = {
    Description = "This winter scarf keeps bees warm in the field.",
    Rarity = "Rare",
    EquipLimit = 3,
    Beesmas = true,
    OldRNG = true,
    Requirements = {
        Lvl = 5,
        Types = { "Basic", "Rad", "Exhausted", "Frosty", "Shy" }
    },
    Modifiers = { {
            Stat = "ConvertMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.25, 1.35 }
        }, {
            Stat = "EnergyMul",
            Chance = 1,
            Value = { 1.25, 1.35 }
        } },
    HiveBonuses = { {
            Type = "ContainerSpaceMultiplier",
            Op = "Add",
            Params = {
                Color = "Red"
            },
            Value = { 0.01, 0.03 }
        }, {
            Type = "ContainerSpaceMultiplier",
            Op = "Add",
            Params = {
                Color = "White"
            },
            Value = { 0.01, 0.03 }
        } },
    Upgrades = { {
            BeeStat = "ConvertMul",
            Op = "Add",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 4, 1 }
            }
        }, {
            BeeStat = "EnergyMul",
            Op = "Add",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 4, 1 }
            }
        }, {
            HiveBonusStat = "ContainerSpaceMultiplier",
            Op = "Add",
            Max = 10,
            Params = {
                Color = "Red"
            },
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.02, 0.1 }
            }
        }, {
            HiveBonusStat = "ContainerSpaceMultiplier",
            Op = "Add",
            Max = 10,
            Params = {
                Color = "White"
            },
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.02, 0.1 }
            }
        }, {
            HiveBonusStat = "ContainerSpaceMultiplier",
            Op = "Add",
            Max = 10,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.001, 0.01 }
            }
        } }
};
u2["Single Mitten"] = {
    Description = "This winter-themed mitten is missing its partner.",
    Rarity = "Common",
    EquipLimit = 3,
    Beesmas = true,
    OldRNG = true,
    Requirements = {
        Lvl = 6,
        Rarities = { "Rare", "Epic", "Legendary" }
    },
    Modifiers = { {
            Stat = "GatherAdd",
            Resolution = 1,
            Chance = 1,
            Value = { 5, 10 }
        }, {
            Stat = "BombPollen",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.1, 1.15 }
        } },
    HiveBonuses = { {
            Type = "ContainerSpace",
            Op = "Add",
            Resolution = 500,
            Value = { 7500, 10000 }
        } },
    Upgrades = { {
            BeeStat = "GatherAdd",
            Op = "Add",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 1,
                Value = { 1, 2 },
                Bias = { 5, 1 }
            }
        }, {
            BeeStat = "BombPollen",
            Op = "Add",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.03 },
                Bias = { 5, 1 }
            }
        }, {
            HiveBonusStat = "ContainerSpace",
            Op = "Add",
            Max = 10,
            Value = {
                Resolution = 50,
                Value = { 100, 500 },
                Bias = { 3, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.25, 1 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 3,
            Params = {
                Color = "Red"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.03 },
                Bias = { 3, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        } }
};
u2.Poinsettia = {
    Description = "A gorgeous red flower so vibrant it is reserved for a special time of the year.",
    Rarity = "Rare",
    EquipLimit = 2,
    Beesmas = true,
    OldRNG = true,
    Requirements = {
        Lvl = 6,
        AbilityTags = { "Boost" }
    },
    Modifiers = { {
            Stat = "GatherRedMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.1, 1.2 }
        }, {
            Stat = "GatherPollinationChance",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.1, 0.2 }
        } },
    HiveBonuses = { {
            Type = "PollenBonus",
            Op = "Add",
            Resolution = 0.01,
            Params = {
                Tag = "Bee Gather"
            },
            Value = { 0.01, 0.01 },
            Chance = { 0.2, 0.5 }
        } },
    Upgrades = { {
            BeeStat = "GatherRedMul",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 3, 1 }
            }
        }, {
            BeeStat = "GatherPollinationChance",
            Max = 20,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.25, 0.75 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 10,
            Params = {
                Tag = "Bee Gather"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.03 },
                Bias = { 2, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.35 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 5,
            Params = {
                Color = "Red"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.02, 0.05 }
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        } }
};
u2["Electric Candle"] = {
    Description = "A battery powered candle that produces an acceptible flicker.",
    Rarity = "Epic",
    EquipLimit = 3,
    Beesmas = true,
    OldRNG = true,
    Requirements = {
        Lvl = 6,
        Color = "Red"
    },
    Modifiers = { {
            Stat = "GatherRedMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.05, 1.1 }
        }, {
            Stat = "FlamePollen",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.05, 1.1 }
        }, {
            Stat = "FlameChance",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.01, 0.05 }
        }, {
            Stat = "EnergyMul",
            Chance = 1,
            Value = { 1.05, 1.1 }
        } },
    HiveBonuses = { {
            Type = "PollenBonus",
            Op = "Add",
            Resolution = 0.01,
            Params = {
                Tag = "Flame"
            },
            Value = { 0.01, 0.01 },
            Chance = { 0.01, 0.05 }
        } },
    Upgrades = { {
            BeeStat = "GatherRedMul",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 3, 1 }
            }
        }, {
            BeeStat = "FlamePollen",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 3, 1 }
            }
        }, {
            BeeStat = "FlameChance",
            Max = 20,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.5 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 10,
            Params = {
                Tag = "Flame"
            },
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.05 }
            }
        } }
};
u2["Toy Drum"] = {
    Description = "A small percussion instrument that keeps you in step.",
    Rarity = "Epic",
    EquipLimit = 2,
    Beesmas = true,
    OldRNG = true,
    Requirements = {
        Lvl = 7,
        Types = { "Brave", "Demo", "Bucko", "Riley" }
    },
    Modifiers = { {
            Stat = "GatherAdd",
            Resolution = 1,
            Chance = 1,
            Value = { 10, 20 }
        }, {
            Stat = "AttackMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.01, 1.05 }
        }, {
            Stat = "EnergyMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.8, 0.9 }
        }, {
            Stat = "CriticalChance",
            Value = { 0.01, 0.01 },
            Chance = { 0.05, 0.9 }
        } },
    Abilities = { {
            Name = "Haste"
        } },
    Upgrades = { {
            BeeStat = "GatherAdd",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 1,
                Value = { 1, 2 },
                Bias = { 4, 1 }
            }
        }, {
            BeeStat = "AttackMul",
            Max = 10,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 4, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.5, 0.75 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 5,
            Params = {
                Tag = "Bee Ability"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 4, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        } }
};
u2["Peppermint Antennas"] = {
    Description = "These grant a soothing cooling sensation to the bee who wears them.",
    Rarity = "Common",
    EquipLimit = 3,
    Beesmas = true,
    OldRNG = true,
    Requirements = {
        Lvl = 7
    },
    Modifiers = { {
            Stat = "ConvertMul",
            Chance = 1,
            Value = { 1.02, 1.04 }
        }, {
            Stat = "GatherMul",
            Chance = 1,
            Value = { 1.02, 1.04 }
        }, {
            Stat = "MovespeedMul",
            Value = 1.01,
            Chance = 1
        }, {
            Stat = "AbilityPollen",
            Value = 1.01,
            Chance = { 0.2, 0.6 }
        }, {
            Stat = "AbilityRate",
            Value = 1.01,
            Chance = { 0.2, 0.6 }
        } },
    Upgrades = { {
            BeeStat = "ConvertMul",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 4, 1 }
            }
        }, {
            BeeStat = "GatherMul",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 4, 1 }
            }
        }, {
            BeeStat = "AbilityPollen",
            Max = 5,
            Value = {
                Value = 0.01
            },
            Chance = { 0.01, 0.1 }
        }, {
            BeeStat = "AbilityRate",
            Max = 5,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        }, {
            HiveBonusStat = "BeeAbilityRate",
            Op = "Add",
            Max = 1,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.001, 0.01 }
            }
        } }
};
u2["Paper Angel"] = {
    Description = "Designs for this folded paper doll came to you in a dream.",
    Rarity = "Common",
    EquipLimit = 2,
    Beesmas = true,
    OldRNG = true,
    Requirements = {
        Lvl = 8,
        Types = { "Bomber", "Rascal", "Shy", "Photon" }
    },
    Modifiers = { {
            Stat = "GatherWhiteMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.1, 1.2 }
        }, {
            Stat = "AbilityPollen",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.01, 1.03 }
        } },
    Abilities = { {
            Name = "Token Link"
        } },
    Upgrades = { {
            BeeStat = "GatherWhiteMul",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 4, 1 }
            }
        }, {
            BeeStat = "AbilityPollen",
            Max = 20,
            Value = {
                Value = 0.01,
                Resolution = 0.01,
                Bias = { 4, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.2 }
            }
        }, {
            HiveBonusStat = "AbilityTokenLifespan",
            Op = "Add",
            Max = 5,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.05 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 3,
            Params = {
                Tag = "Bee Ability"
            },
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.005, 0.05 }
            }
        } }
};
u2.Pinecone = {
    Description = "A seed-producing organ produced by Conifer trees.",
    Rarity = "Epic",
    EquipLimit = 2,
    Beesmas = true,
    OldRNG = true,
    Requirements = {
        Lvl = 9,
        Types = { "Bumble", "Stubborn", "Bucko", "Frosty", "Carpenter", "Bear" }
    },
    Modifiers = { {
            Stat = "ConvertMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.2, 1.3 }
        }, {
            Stat = "AbilityRate",
            Resolution = 0.01,
            Value = { 1.01, 1.01 },
            Chance = { 0.1, 0.25 }
        } },
    HiveBonuses = { {
            Type = "ContainerSpaceMultiplier",
            Op = "Add",
            Resolution = 0.01,
            Params = {
                Zone = "Pine Tree Forest"
            },
            Value = { 0.08, 0.15 }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Resolution = 0.01,
            Params = {
                Zone = "Pine Tree Forest"
            },
            Value = { 0.05, 0.1 }
        } },
    Upgrades = { {
            BeeStat = "ConvertMul",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 1, 1 }
            }
        }, {
            BeeStat = "AbilityRate",
            Max = 1,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        }, {
            HiveBonusStat = "ContainerSpaceMultiplier",
            Op = "Add",
            Max = 10,
            Params = {
                Zone = "Pine Tree Forest"
            },
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.2 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 10,
            Params = {
                Zone = "Pine Tree Forest"
            },
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.03, 0.1 }
            }
        } }
};
u2["Horn Ornament"] = {
    DisplayName = "Toy Horn",
    Description = "This tiny brass instrument can be heard from miles away.",
    Rarity = "Rare",
    EquipLimit = 2,
    Beesmas = true,
    OldRNG = true,
    Requirements = {
        Lvl = 9,
        Types = { "Brave", "Rage", "Lion", "Cobalt", "Crimson" }
    },
    Modifiers = { {
            Stat = "ConvertAdd",
            Chance = 1,
            Value = { 30, 60 }
        }, {
            Stat = "AbilityPollen",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.01, 1.05 }
        }, {
            Stat = "EnergyMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.8, 0.9 }
        }, {
            Stat = "AbilityRate",
            Value = { 1.01, 1.01 },
            Chance = { 0.05, 0.9 }
        } },
    Abilities = { {
            Name = "Melody"
        } },
    Upgrades = { {
            BeeStat = "ConvertAdd",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 1,
                Value = { 3, 6 },
                Bias = { 3, 1 }
            }
        }, {
            BeeStat = "AbilityPollen",
            Max = 20,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.25 }
            }
        }, {
            BeeStat = "AbilityRate",
            Max = 3,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        }, {
            HiveBonusStat = "BaseProductionRate",
            Op = "Add",
            Max = 20,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.1 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 5,
            Params = {
                Tag = "Bee Ability"
            },
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.02, 0.05 }
            }
        } }
};
u2["Beesmas Tree Hat"] = {
    Description = "A party hat that\'s been painted to look like a Beesmas Tree.",
    Rarity = "Epic",
    EquipLimit = 3,
    Beesmas = true,
    OldRNG = true,
    Requirements = {
        Lvl = 10,
        Mutation = true
    },
    Modifiers = { {
            Stat = "ConvertMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.1, 1.2 }
        }, {
            Stat = "CriticalChance",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.02, 0.05 }
        }, {
            Stat = "AbilityPollen",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.02, 1.05 }
        }, {
            Stat = "AbilityRate",
            Resolution = 0.01,
            Value = { 1.01, 1.01 },
            Chance = { 0.05, 0.5 }
        } },
    HiveBonuses = { {
            Type = "ContainerSpace",
            Op = "Add",
            Resolution = 5000,
            Value = { 10000, 25000 }
        }, {
            Type = "ConversionAtHive",
            Op = "Add",
            Value = { 0.03, 0.05 }
        } },
    Upgrades = { {
            BeeStat = "ConvertMul",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 3, 1 }
            }
        }, {
            BeeStat = "CriticalChance",
            Max = 5,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.2, 0.5 }
            }
        }, {
            BeeStat = "AbilityPollen",
            Max = 5,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.2, 0.5 }
            }
        }, {
            BeeStat = "AbilityRate",
            Max = 1,
            Value = {
                Value = 0.01,
                Resolution = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        }, {
            HiveBonusStat = "ConversionAtHive",
            Op = "Add",
            Max = 10,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.1 }
            }
        }, {
            HiveBonusStat = "ContainerSpace",
            Op = "Add",
            Max = 10,
            Value = {
                Resolution = 250,
                Value = { 250, 1000 },
                Bias = { 2, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.1 }
            }
        } }
};
u2["Bubble Light"] = {
    Description = "The incandescent light bulb in this ornament brings methylene chloride to a magical boil.",
    Rarity = "Epic",
    EquipLimit = 3,
    Beesmas = true,
    OldRNG = true,
    Requirements = {
        Lvl = 8,
        Mutation = "Energy"
    },
    Modifiers = { {
            Stat = "ConvertAdd",
            Resolution = 1,
            Chance = 1,
            Value = { 30, 50 }
        }, {
            Stat = "MovespeedAdd",
            Resolution = 1,
            Chance = 1,
            Value = { 3, 5 }
        }, {
            Stat = "BubblePollen",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.15, 1.3 }
        }, {
            Stat = "MarkDur",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.05, 1.15 }
        } },
    HiveBonuses = { {
            Type = "PollenBonus",
            Op = "Add",
            Resolution = 0.01,
            Params = {
                Tag = "Bubble"
            },
            Value = { 0.01, 0.01 },
            Chance = { 0.01, 0.1 }
        } },
    Upgrades = { {
            BeeStat = "ConvertAdd",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 1,
                Value = { 2, 6 },
                Bias = { 2, 1 }
            }
        }, {
            BeeStat = "MovespeedAdd",
            Max = 5,
            Value = {
                Value = 1
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.1 }
            }
        }, {
            BeeStat = "BubblePollen",
            Max = 10,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.03 },
                Bias = { 2, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.25 }
            }
        }, {
            BeeStat = "MarkDur",
            Max = 10,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.25 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 10,
            Params = {
                Tag = "Bubble"
            },
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        }, {
            HiveBonusStat = "BeeMovespeedMultiplier",
            Op = "Add",
            Max = 1,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.001, 0.01 }
            }
        } }
};
u2.Icicles = {
    Description = "Incredibly cold and incredibly sharp.",
    Rarity = "Epic",
    EquipLimit = 2,
    Beesmas = true,
    OldRNG = true,
    Requirements = {
        Lvl = 10,
        Color = "Blue",
        AbilityTags = { "Blue Bomb" }
    },
    Modifiers = { {
            Stat = "AttackMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.03, 1.05 }
        }, {
            Stat = "BlueBombPollen",
            Chance = 1,
            Value = { 1.2, 1.3 }
        } },
    HiveBonuses = { {
            Type = "PollenBonus",
            Op = "Add",
            Params = {
                Zone = "Cactus Field"
            },
            Value = { 0.05, 0.1 }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Params = {
                Tag = "Blue Bomb"
            },
            Value = { 0.03, 0.05 }
        } },
    Upgrades = { {
            BeeStat = "AttackMul",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 5, 1 }
            }
        }, {
            BeeStat = "BlueBombPollen",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.02, 0.04 },
                Bias = { 3, 1 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 10,
            Params = {
                Zone = "Cactus Field"
            },
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.02, 0.1 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 10,
            Params = {
                Tag = "Blue Bomb"
            },
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.02, 0.1 }
            }
        }, {
            HiveBonusStat = "MonsterCooldownReduction",
            Op = "Add",
            Max = 5,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.001, 0.01 }
            }
        } }
};
u2.Snowglobe = {
    Description = "Keep a little ball of winter wonder with you all year long.",
    Rarity = "Epic",
    EquipLimit = 2,
    Beesmas = true,
    OldRNG = true,
    Requirements = {
        Lvl = 7,
        Types = { "Basic", "Bumble", "Cool", "Bucko", "Frosty", "Windy" }
    },
    Modifiers = { {
            Stat = "BombPollen",
            Chance = 1,
            Value = { 1.3, 1.5 }
        } },
    Abilities = { {
            Name = "Snowglobe Shake"
        } },
    Upgrades = { {
            BeeStat = "BombPollen",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 1, 1 }
            }
        }, {
            BeeStat = "AbilityRate",
            Max = 1,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        }, {
            HiveBonusStat = "BombPollen",
            Op = "Add",
            Max = 5,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        } }
};
u2["Snow Tiara"] = {
    Description = "A beautiful crown perfect for occasions where you build snowbears with your sister.",
    Rarity = "Epic",
    EquipLimit = 1,
    Beesmas = true,
    OldRNG = true,
    Requirements = {
        Lvl = 12,
        Gifted = true,
        Types = { "Cool", "Stubborn", "Shocked", "Frosty", "Diamond", "Windy" }
    },
    Modifiers = { {
            Stat = "ConvertMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.1, 1.25 }
        }, {
            Stat = "ConvertAtHiveMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.1, 1.25 }
        }, {
            Stat = "GatherBlueMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.1, 1.25 }
        }, {
            Stat = "GatherWhiteMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.1, 1.25 }
        }, {
            Stat = "CriticalChance",
            Value = 0.01,
            Resolution = 0.01,
            Chance = 1
        } },
    HiveBonuses = { {
            Type = "ContainerSpaceMultiplier",
            Op = "Add",
            Params = {
                Color = "Blue"
            },
            Value = { 0.02, 0.05 }
        }, {
            Type = "ContainerSpaceMultiplier",
            Op = "Add",
            Params = {
                Color = "White"
            },
            Value = { 0.02, 0.05 }
        }, {
            Type = "HoneyFromTokens",
            Op = "Add",
            Value = { 0.02, 0.05 }
        } },
    Upgrades = { {
            BeeStat = "ConvertAtHiveMul",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 2, 1 }
            }
        }, {
            BeeStat = "GatherBlueMul",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 2, 1 }
            }
        }, {
            BeeStat = "GatherWhiteMul",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 2, 1 }
            }
        }, {
            BeeStat = "ConvertMul",
            Max = 20,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 1, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.3, 0.6 }
            }
        }, {
            HiveBonusStat = "ContainerSpaceMultiplier",
            Op = "Add",
            Max = 10,
            Params = {
                Color = "Blue"
            },
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        }, {
            HiveBonusStat = "ContainerSpaceMultiplier",
            Op = "Add",
            Max = 10,
            Params = {
                Color = "White"
            },
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        } }
};
u2["Lump Of Coal"] = {
    Description = "Naughty bees are forced to carry this burdensome load.",
    Rarity = "Legendary",
    EquipLimit = 3,
    Beesmas = true,
    OldRNG = true,
    Requirements = {
        Lvl = 13
    },
    Modifiers = { {
            Stat = "EnergyMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.2, 0.3 }
        }, {
            Stat = "MovespeedMul",
            Chance = 1,
            Value = { 0.5, 0.6 }
        } },
    HiveBonuses = { {
            Type = "PollenBonus",
            Op = "Add",
            Chance = 0.05,
            Value = { 0.01, 0.01 }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Chance = 0.1,
            Params = {
                Color = "White"
            },
            Value = { 0.01, 0.02 }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Chance = 0.1,
            Params = {
                Color = "Red"
            },
            Value = { 0.01, 0.02 }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Chance = 0.1,
            Params = {
                Color = "Blue"
            },
            Value = { 0.01, 0.02 }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Chance = 1,
            Params = {
                Tag = "Bomb"
            },
            Value = { 0.01, 0.03 }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Chance = 0.15,
            Params = {
                Tag = "Buzz Bomb"
            },
            Value = { 0.01, 0.03 }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Chance = 0.15,
            Params = {
                Tag = "Red Bomb"
            },
            Value = { 0.01, 0.03 }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Chance = 0.15,
            Params = {
                Tag = "Blue Bomb"
            },
            Value = { 0.01, 0.03 }
        } },
    Upgrades = { {
            BeeStat = "BombPollen",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 2, 1 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 10,
            Params = {
                Tag = "Bomb"
            },
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.2 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 10,
            Params = {
                Tag = "Buzz Bomb"
            },
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.2 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 10,
            Params = {
                Tag = "Red Bomb"
            },
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.2 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 10,
            Params = {
                Tag = "Blue Bomb"
            },
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.2 }
            }
        } }
};
u2["Festive Wreath"] = {
    Description = "This ornate wreath was specially made to suit Festive Bee\'s tastes.",
    Rarity = "Legendary",
    EquipLimit = 1,
    Beesmas = true,
    OldRNG = true,
    Requirements = {
        Lvl = 10,
        Color = "Red",
        Types = { "Festive" }
    },
    Modifiers = { {
            Stat = "GatherAdd",
            Resolution = 1,
            Chance = 1,
            Value = { 5, 15 }
        }, {
            Stat = "ConvertAdd",
            Resolution = 1,
            Chance = 1,
            Value = { 15, 30 }
        }, {
            Stat = "RedBombPollen",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.2, 1.4 }
        }, {
            Stat = "MarkDur",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.02, 1.08 }
        }, {
            Stat = "AbilityRate",
            Resolution = 0.01,
            Chance = 0.1,
            Value = { 1.01, 1.01 }
        } },
    HiveBonuses = { {
            Type = "ContainerSpace",
            Op = "Add",
            Resolution = 1000,
            Value = { 10000, 15000 }
        } },
    Abilities = { {
            Name = "Festive Mark"
        } },
    Upgrades = { {
            BeeStat = "GatherAdd",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 1,
                Value = { 1, 2 },
                Bias = { 3, 1 }
            }
        }, {
            BeeStat = "ConvertAdd",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 1,
                Value = { 2, 4 },
                Bias = { 3, 1 }
            }
        }, {
            BeeStat = "MarkDur",
            Max = 5,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        }, {
            HiveBonusStat = "ContainerSpace",
            Op = "Add",
            Max = 20,
            Value = {
                Resolution = 500,
                Value = { 1000, 5000 },
                Bias = { 2, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.1 }
            }
        }, {
            HiveBonusStat = "TicketChance",
            Op = "Add",
            Max = 5,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.0001, 0.0005 }
            }
        }, {
            HiveBonusStat = "BaseProductionRate",
            CausticOnly = true,
            Op = "Add",
            Value = 0.02,
            Max = 5,
            Params = {
                Color = "Red"
            },
            Chance = {
                Linear = true,
                Value = { 0.04, 0.15 }
            }
        }, {
            HiveBonusStat = "HoneyAtHive",
            CausticOnly = true,
            Op = "Add",
            Value = 0.01,
            Max = 10,
            Chance = {
                Linear = true,
                Value = { 0.08, 0.3 }
            }
        } },

    ModelAdd = function(p3) -- Line: 4694, Name: ModelAdd
        require(script.FestiveWreath).AddParts(p3);
    end
};
u2["Reindeer Antlers"] = {
    Description = "These magic antlers and glowing-red nose help Puppy Bee guide you through darkness!",
    Rarity = "Legendary",
    EquipLimit = 1,
    Beesmas = true,
    OldRNG = true,
    Requirements = {
        Lvl = 8,
        Types = { "Puppy" }
    },
    Modifiers = { {
            Stat = "ConvertMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.1, 1.15 }
        }, {
            Stat = "AbilityPollen",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.1, 1.15 }
        } },
    Abilities = { {
            Name = "Focus"
        }, {
            Name = "Reindeer Fetch"
        } },
    Upgrades = { {
            BeeStat = "ConvertMul",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.02, 0.04 },
                Bias = { 2, 1 }
            }
        }, {
            BeeStat = "AbilityPollen",
            Max = 20,
            Chance = 1,
            Value = {
                Resolution = 0.01,
                Value = { 0.02, 0.04 },
                Bias = { 2, 1 }
            }
        }, {
            HiveBonusStat = "ContainerSpaceMultiplier",
            Op = "Add",
            Max = 10,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 2, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.1 }
            }
        }, {
            HiveBonusStat = "TreatBondMultiplier",
            Op = "Add",
            Max = 3,
            Value = {
                Value = 0.01
            },
            Chance = {
                Linear = true,
                Value = { 0.0001, 0.0005 }
            }
        }, {
            BeeAbility = "Baby Love",
            CausticOnly = true,
            Max = 1,
            Value = 1,
            Chance = {
                Linear = true,
                Value = { 0.00016666666666666666, 0.0005 }
            }
        } },

    ModelAdd = function(p4) -- Line: 4822, Name: ModelAdd
        require(script.ReindeerPuppy).AddParts(p4);
    end
};

for _, child in ipairs(script.BeequipTypeDefs:GetChildren()) do
    local v5 = require(child);

    if not v5.Unready then
        u2[v5.Name or child.Name] = v5;
    end;
end;

local script_Icons = script.Icons;

for i, v in pairs(u2) do
    v.Name = i;

    if not v.DisplayName then
        v.DisplayName = i;
    end;

    local function validateValue(p6) -- Line: 4868
        -- upvalues: validateValue (copy)
        if not p6 then
            return false, "nil value";
        end;

        if type(p6) == "number" then
            return true;
        end;

        local v7 = true;

        if p6.Value then
            v7 = validateValue(p6.Value);
        else
            if not p6[1] then
                return false, "No value min";
            end;

            if not p6[2] then
                return false, "No value max";
            end;

            local math_abs_ret = math.abs(p6[2] - p6[1]);

            if math_abs_ret ~= 0 then
                local Resolution = p6.Resolution;

                if Resolution and math_abs_ret < Resolution then
                    return false, "Invalid resolution";
                end;
            end;
        end;

        if p6.Bias then
            if not p6.Bias[1] then
                return false, "Invalid bias min";
            end;

            if not p6.Bias[2] then
                return false, "Invalid bias max";
            end;

            if p6.Bias[2] > p6.Bias[1] then
                return false, "Bias min is greater than bias max";
            end;
        end;

        return v7;
    end;

    local Types = require(game.ReplicatedStorage.BeeStats.BeeStatMods).GetTypes();
    local v8, v9;

    if v.Modifiers then
        v8 = v;
        v9 = i;

        for _, v2 in ipairs(v.Modifiers) do
            if not v2.Stat then
                warn("Beequip " .. v9 .. " has invalid modifier with no stat");
            end;

            if not Types[v2.Stat] then
                warn("Beequip " .. v9 .. " has invalid modifier types " .. tostring(v2.Stat));
            end;

            local Value = v2.Value;

            if not Value then
                warn("Beequip " .. v9 .. " : modifier " .. tostring(v2.Stat) .. " has no value");
            end;

            if type(Value) == "table" then
                if Value.Value then
                    Value = Value.Value;
                end;

                if Value[1] and Value[2] then
                    local math_abs_ret = math.abs(Value[2] - Value[1]);

                    if math_abs_ret ~= 0 then
                        local Resolution = v2.Resolution;

                        if Resolution and math_abs_ret < Resolution then
                            warn("Beequip " .. v9 .. " : modifier " .. tostring(v2.Stat) .. " has invalid value resolution " .. tostring(Resolution));
                        end;
                    end;
                end;
            end;
        end;
    else
        v9 = i;
        v8 = v;
    end;

    if v8.Upgrades then
        for _, v2 in ipairs(v8.Upgrades) do
            local v10, v11 = validateValue(v2.Chance);

            if not v10 then
                warn("Beequip " .. v9 .. " upgrade has invalid chance: " .. tostring(v11));
                print(v2);
            end;

            if v2.BeeStat then
                if not Types[v2.BeeStat] then
                    warn("Beequip " .. v9 .. " has invalid BeeStat upgrade of type  " .. tostring(v2.BeeStat));
                end;

                local v12, v13 = validateValue(v2.Value);

                if not v12 then
                    warn("Beequip " .. v9 .. " BeeStat upgrade of type  " .. tostring(v2.BeeStat) .. " has invalid value: " .. tostring(v13));
                end;
            elseif v2.HiveBonusStat then
                local HiveBonusStat = v2.HiveBonusStat;
                game.ReplicatedStorage.StatModifiers:FindFirstChild(HiveBonusStat);

                if not HiveBonusStat then
                    warn("Beequip " .. v9 .. " has invalid HiveBonusStat upgrade " .. tostring(HiveBonusStat));
                end;

                local Op = v2.Op;

                if not (Op and (Op == "Add" or (Op == "Mul" or Op == "Set"))) then
                    warn("Beequip " .. v9 .. " has invalid HiveBonusStat upgrade " .. tostring(HiveBonusStat) .. " operator " .. tostring(Op));
                end;

                local v14, v15 = validateValue(v2.Value);

                if not v14 then
                    warn("Beequip " .. v9 .. " HiveBonusStat upgrade of type  " .. tostring(HiveBonusStat) .. " has invalid value: " .. tostring(v15));
                end;
            elseif v2.BeeAbility or v2.BeeAbilityPool then
                local v16 = {};

                if v2.BeeAbility then
                    table.insert(v16, { v2.BeeAbility, 1 });
                end;

                local v17;

                if v2.BeeAbilityPool then
                    v17 = v2;

                    for _, v3 in ipairs(v2.BeeAbilityPool) do
                        table.insert(v16, v3);
                    end;
                else
                    v17 = v2;
                end;

                local v18 = require(game.ReplicatedStorage.BeeAbilityDefs)();

                for _, v3 in ipairs(v16) do
                    local v19 = v3[1];

                    if not v18[v19] then
                        warn("Beequip " .. v9 .. " has upgrade with invalid ability " .. tostring(v19));
                    end;
                end;

                local v20, v21 = validateValue(v17.Value);

                if not v20 then
                    warn("Beequip " .. v9 .. " BeeAbility upgrade has invalid value: " .. tostring(v21));
                end;
            else
                warn("Beequip " .. v9 .. " upgrade has not been assigned a valid category");
            end;
        end;
    end;

    if not v8.Icon then
        local v22 = script_Icons:FindFirstChild(v8.DisplayName);

        if v22 then
            v8.Icon = v22.Texture;
        else
            v8.Icon = "rbxassetid://2594434716";
        end;
    end;

    setmetatable(v8, u1);
    local Requirements = v8.Requirements;

    if Requirements then
        if Requirements.Type then
            if Requirements.Types then
                table.insert(Requirements.Types, Requirements.Type);
            else
                Requirements.Types = { Requirements.Type };
            end;
        end;

        if Requirements.AbilityTag then
            if Requirements.AbilityTags then
                table.insert(Requirements.AbilityTags, Requirements.AbilityTag);
            else
                Requirements.AbilityTags = { Requirements.AbilityTag };
            end;
        end;

        if Requirements.Rarity then
            if Requirements.Rarities then
                table.insert(Requirements.Rarities, Requirements.Rarity);
            else
                Requirements.Rarities = { Requirements.Rarity };
            end;
        end;
    end;
end;

function u1.Get(p23) -- Line: 5201
    -- upvalues: u2 (copy)
    return u2[p23];
end;

function u1.GetTypes() -- Line: 5206
    -- upvalues: u2 (copy)
    return u2;
end;

function u1.Exists(p24) -- Line: 5210
    -- upvalues: u1 (copy)
    return u1.Get(p24) ~= nil;
end;

function u1.GetEligableBeeTypes(p25) -- Line: 5215
    if not p25.Requirements then
        return nil;
    end;

    local v26 = {};
    local Requirements = p25.Requirements;

    if Requirements.Type then
        table.insert(v26, Requirements.Type);
    end;

    if Requirements.Types then
        for _, v in ipairs(Requirements.Types) do
            table.insert(v26, v);
        end;
    end;

    if #v26 <= 0 then
        return nil;
    end;

    return v26;
end;

function u1._CheckReqs(p27, p28) -- Line: 5246
    -- upvalues: u1 (copy)
    if not p28 then
        return false;
    end;

    if not p27 then
        return true;
    end;

    local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
    local v29 = BeeTypes:Get(p28.Type);

    if not v29 then
        return false, 55;
    end;

    if p27.Lvl and p28.Lvl < p27.Lvl then
        return false;
    end;

    if p27.Color then
        if p27.Color == "None" then
            if v29.ColorType ~= nil then
                return false, u1.REQ_INVALID_COLOR;
            end;
        elseif v29.ColorType ~= p27.Color then
            return false, u1.REQ_INVALID_COLOR;
        end;
    end;

    if p27.Rarities then
        local Rarity = v29.Rarity;
        local v30 = false;

        for _, v in ipairs(p27.Rarities) do
            if v == Rarity then
                v30 = true;
                break;
            end;
        end;

        if not v30 then
            return false, u1.REQ_INVALID_RARITY;
        end;
    end;

    local Types = p27.Types;

    if Types then
        local v31 = false;

        for _, v in ipairs(Types) do
            if v == p28.Type then
                v31 = true;
                break;
            end;
        end;

        if not v31 then
            return false, u1.REQ_INVALID_BEE_TYPE;
        end;
    end;

    local AbilityTags = p27.AbilityTags;

    if AbilityTags then
        require(game.ReplicatedStorage.BeeAbilityDefs);
        local AbilityNames = BeeTypes.GetAbilityNames(p28.Type);
        local v32 = require(game.ReplicatedStorage.BeeAbilityDefs)();
        local v33 = false;

        for _, v in ipairs(AbilityNames) do
            local v34 = v32[v];
            local v35 = v;

            for _, v2 in ipairs(AbilityTags) do
                if v35 == v2 then
                    v33 = true;
                end;

                if v34.Collectible then
                    if typeof(v34.Collectible) ~= "function" then
                        local Tags = v34.Collectible.Tags;

                        if Tags then
                            local v36 = v2;

                            for _, v3 in ipairs(Tags) do
                                if v3 == v36 then
                                    v33 = true;
                                    break;
                                end;
                            end;

                            if v33 == true then
                                break;
                            end;
                        end;
                    end;
                end;
            end;

            if v33 == true then
                break;
            end;
        end;

        if not v33 then
            return false, u1.REQ_INVALID_BEE_ABILITIES;
        end;
    end;

    if p27.Gifted and not require(game.ReplicatedStorage.BeeStats).HasTrait(p28, "Gifted") then
        return false, u1.REQ_NOT_GIFTED;
    end;

    if p27.Mutation then
        if not p28.Mutas then
            return false, u1.REQ_INVALID_MUTATIONS;
        end;

        local Mutation = p27.Mutation;
        local v37 = typeof(Mutation);

        if v37 == "boolean" then
            local v38 = false;

            for _, _ in pairs(p28.Mutas) do
                v38 = true;
                break;
            end;

            if not v38 then
                return false, u1.REQ_INVALID_MUTATIONS;
            end;
        else
            for _, v in ipairs(v37 == "string" and { Mutation } or Mutation) do
                if not p28.Mutas[v] then
                    return false, u1.REQ_INVALID_MUTATIONS;
                end;
            end;
        end;
    end;

    if p27.MutationGroup then
        if not p28.Mutas then
            return false, u1.REQ_INVALID_MUTATIONS;
        end;

        local MutationTypes = require(game.ReplicatedStorage.BeeStats.BeeMutations).GetMutationTypes();
        local v39 = false;

        for i, _ in pairs(p28.Mutas) do
            if MutationTypes[i].Group == p27.MutationGroup then
                v39 = true;
                break;
            end;
        end;

        if not v39 then
            return false, u1.REQ_INVALID_MUTATIONS;
        end;
    end;

    return true;
end;

function u1.CheckReqs(p40, p41) -- Line: 5501
    -- upvalues: u1 (copy)
    return u1._CheckReqs(p40.Requirements, p41);
end;

function u1.GetAbilitiesForBee(p42, p43) -- Line: 5510
    -- upvalues: u1 (copy)
    local Abilities = p42.Abilities;

    if not Abilities then
        return nil;
    end;

    local v44 = {};

    for _, v in ipairs(Abilities) do
        if not (v.NamePool or v.Reqs and not u1._CheckReqs(v.Reqs, p43)) then
            table.insert(v44, { v.Name, false });
        end;
    end;

    if #v44 <= 0 then
        return nil;
    end;

    return v44;
end;

return u1;