-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {};
local StatModifiers = require(game.ReplicatedStorage.StatModifiers);
local u3 = { {
        Type = "BaseProductionRate",
        Op = "Mul",
        Value = { 1.05, 1.15 }
    }, {
        Type = "PollenBonus",
        Op = "Add",
        Value = { 0.05, 0.15 }
    }, {
        Type = "PollenBonus",
        Op = "Add",
        Value = { 0.15, 0.5 },
        Params = {
            Color = "White"
        }
    }, {
        Type = "PollenBonus",
        Op = "Add",
        Value = { 0.15, 0.5 },
        Params = {
            Color = "Red"
        }
    }, {
        Type = "PollenBonus",
        Op = "Add",
        Value = { 0.15, 0.5 },
        Params = {
            Color = "Blue"
        }
    }, {
        Type = "BeeAbilityRate",
        Op = "Add",
        Value = { 0.01, 0.05 }
    }, {
        Type = "CriticalChance",
        Op = "Add",
        Value = { 0.01, 0.05 }
    }, {
        Type = "PollenBonus",
        Op = "Add",
        Value = { 0.15, 0.5 },
        Params = {
            Tag = "Bee Gather"
        }
    }, {
        Type = "PollenConversion",
        Op = "Add",
        Value = { 0.03, 0.1 }
    } };
local u4 = { {
        Type = "PlayerAbility",
        Op = "Add",
        Value = { 1 },
        Params = {
            Ability = "Guiding Star"
        }
    }, {
        Type = "PlayerAbility",
        Op = "Add",
        Value = { 1 },
        Params = {
            Ability = "Pop Star"
        }
    }, {
        Type = "PlayerAbility",
        Op = "Add",
        Value = { 1 },
        Params = {
            Ability = "Star Shower"
        }
    }, {
        Type = "PlayerAbility",
        Op = "Add",
        Value = { 1 },
        Params = {
            Ability = "Gummy Star"
        }
    }, {
        Type = "PlayerAbility",
        Op = "Add",
        Value = { 1 },
        Params = {
            Ability = "Scorching Star"
        }
    }, {
        Type = "PlayerAbility",
        Op = "Add",
        Value = { 1 },
        Params = {
            Ability = "Star Saw"
        }
    } };

local function createStarAmuletMods() -- Line: 93
    -- upvalues: u3 (copy)
    local v5 = {};

    for _, v in ipairs(u3) do
        local v6 = {};

        for i, v2 in pairs(v) do
            v6[i] = v2;
        end;

        table.insert(v5, v6);
    end;

    return v5;
end;

u2["Bronze Star Amulet"] = {
    Group = "Star",
    Model = "Bronze Star",
    Mods = {
        {
            Type = "ContainerSpaceMultiplier",
            Op = "Mul",
            Value = { 1.25 }
        },
        {
            Select = 2,
            Pool = createStarAmuletMods()
        }
    }
};
u2["Silver Star Amulet"] = {
    Group = "Star",
    Model = "Silver Star",
    Mods = {
        {
            Type = "ContainerSpaceMultiplier",
            Op = "Mul",
            Value = { 1.5 }
        },
        {
            Select = 3,
            Pool = createStarAmuletMods()
        }
    }
};
u2["Gold Star Amulet"] = {
    Group = "Star",
    Model = "Gold Star",
    Mods = {
        {
            Type = "ContainerSpaceMultiplier",
            Op = "Mul",
            Value = { 1.75 }
        },
        {
            Select = 4,
            Pool = createStarAmuletMods()
        }
    }
};
u2["Diamond Star Amulet"] = {
    Group = "Star",
    Model = "Diamond Star",
    Mods = {
        {
            Type = "ContainerSpaceMultiplier",
            Op = "Mul",
            Value = { 2 }
        },
        {
            Select = 5,
            Pool = createStarAmuletMods()
        },
        {
            Chance = 0.01,
            Select = 1,
            Pool = { {
                    Type = "PlayerAbility",
                    Op = "Add",
                    Value = { 1 },
                    Params = {
                        Ability = "Guiding Star"
                    }
                }, {
                    Type = "PlayerAbility",
                    Op = "Add",
                    Value = { 1 },
                    Params = {
                        Ability = "Star Shower"
                    }
                } }
        }
    }
};
u2["Supreme Star Amulet"] = {
    Group = "Star",
    Model = "Supreme Star",
    Mods = {
        {
            Type = "ContainerSpaceMultiplier",
            Op = "Mul",
            Value = { 2.5 }
        },
        {
            Select = 5,
            Pool = { {
                    Type = "BaseProductionRate",
                    Op = "Mul",
                    Value = { 1.05, 1.25 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.05, 0.2 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.7 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.7 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.7 },
                    Params = {
                        Color = "Blue"
                    }
                }, {
                    Type = "BeeAbilityRate",
                    Op = "Add",
                    Value = { 0.01, 0.07 }
                }, {
                    Type = "CriticalChance",
                    Op = "Add",
                    Value = { 0.01, 0.07 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.7 },
                    Params = {
                        Tag = "Bee Gather"
                    }
                }, {
                    Type = "PollenConversion",
                    Op = "Add",
                    Value = { 0.03, 0.12 }
                } }
        },
        {
            Select = function(p7, p8) -- Line: 169, Name: Select
                return p7.Transient and p7.Transient.GenerateSupremeDualPassive and 2 or (math.random() < 0.02 and 2 or 1);
            end,

            Pool = (function() -- Line: 108, Name: createStarAmuletPassives
                -- upvalues: u4 (copy)
                local v9 = {};

                for _, v in ipairs(u4) do
                    local v10 = {};

                    for i, v2 in pairs(v) do
                        v10[i] = v2;
                    end;

                    table.insert(v9, v10);
                end;

                return v9;
            end)()
        }
    }
};
u2["King Beetle Amulet"] = {
    Group = "King Beetle",
    Model = "King Beetle",
    Mods = { {
            Type = "BaseProductionRate",
            Op = "Add",
            Value = { 0.25, 1 }
        }, {
            Select = 1,
            Pool = { {
                    Type = "BeeAttack",
                    Op = "Add",
                    Resolution = 1,
                    Params = {
                        Color = "Red"
                    },
                    Value = { 0, 1 },
                    Bias = { 1.5, 1 }
                }, {
                    Type = "BeeAttack",
                    Op = "Add",
                    Resolution = 1,
                    Params = {
                        Color = "Blue"
                    },
                    Value = { 0, 1 },
                    Bias = { 1.5, 1 }
                }, {
                    Type = "BeeAttack",
                    Op = "Add",
                    Resolution = 1,
                    Value = { 0, 1 },
                    Bias = { 3, 1 }
                } }
        }, {
            Select = 2,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 1 },
                    Params = {
                        Zone = "Mushroom Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 1 },
                    Params = {
                        Zone = "Blue Flower Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 1 },
                    Params = {
                        Zone = "Clover Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 1 },
                    Params = {
                        Zone = "Strawberry Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 1 },
                    Params = {
                        Zone = "Bamboo Field"
                    }
                } }
        } }
};
u2["Moon Amulet"] = {
    Group = "Moon",
    Model = "Moon",
    Mods = {
        {
            Type = "ContainerSpace",
            Op = "Add",
            LinearWithQuality = 0.24874999999999997,
            Resolution = 25000,
            Value = { 25000, 250000 }
        },
        {
            Type = "TicketChance",
            Op = "Add",
            Chance = 0.01,
            Value = { 0.01, 0.05 },
            Bias = { 20, 1 }
        },
        {
            Type = "MovementCollection",
            Op = "Add",
            Chance = 0.02,
            Resolution = 1,
            Value = { 1, 3 },
            Bias = { 20, 1 }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "TreatBondMultiplier",
                    Op = "Add",
                    Value = { 0.03, 0.1 },
                    Bias = { 5, 1 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.5 },
                    Params = {
                        Color = "White"
                    }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.01, 0.05 },
                    Bias = { 10, 1 }
                }, {
                    Type = "PollenValue",
                    Op = "Add",
                    Value = { 0.02, 0.08 },
                    Bias = { 10, 1 }
                }, {
                    Type = "PollenConversion",
                    Op = "Add",
                    Value = { 0.01, 0.05 },
                    Bias = { 10000, 1 }
                }, {
                    Type = "BattleBondMultiplier",
                    Op = "Add",
                    Value = { 0.05, 0.12 },
                    Bias = { 5, 1 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Tool"
                    },
                    Value = { 0.1, 0.2 },
                    Bias = { 10, 1 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.1, 0.25 },
                    Params = {
                        Tag = "Bee Gather"
                    },
                    Bias = { 10, 1 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.5, 1.5 },
                    Params = {
                        Zone = "Pineapple Patch"
                    }
                } }
        }
    }
};
u2["Moon Test Amulet"] = {
    Group = "Moon",
    Model = "Moon",
    Mods = { {
            Type = "PollenBonus",
            Op = "Add",
            Value = { 0.01, 0.05 },
            Bias = { 20, 1 }
        } }
};
u2["Bronze Ant Amulet"] = {
    Group = "Ant",
    Model = "Bronze Ant",
    Mods = { {
            Type = "BaseProductionRate",
            Op = "Add",
            Value = { 0.15, 0.35 }
        }, {
            Select = 2,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.01, 0.05 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.01, 0.05 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.01, 0.05 },
                    Params = {
                        Color = "Blue"
                    }
                } }
        } }
};
u2["Silver Ant Amulet"] = {
    Group = "Ant",
    Model = "Silver Ant",
    Mods = { {
            Type = "BaseProductionRate",
            Op = "Add",
            Value = { 0.4, 0.6 }
        }, {
            Select = 1,
            Pool = { {
                    Type = "PlayerMovespeed",
                    Op = "Add",
                    Resolution = 1,
                    Value = { 1 }
                }, {
                    Type = "CriticalChance",
                    Op = "Add",
                    Value = { 0.01 }
                }, {
                    Type = "CriticalPower",
                    Op = "Add",
                    Value = { 0.05, 0.1 },
                    Bias = { 3, 1 }
                } }
        }, {
            Select = 2,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.05, 0.1 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.05, 0.1 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.05, 0.1 },
                    Params = {
                        Color = "Blue"
                    }
                } }
        } }
};
u2["Gold Ant Amulet"] = {
    Group = "Ant",
    Model = "Gold Ant",
    Mods = { {
            Type = "BaseProductionRate",
            Op = "Add",
            Value = { 0.6, 0.8 }
        }, {
            Type = "BeeAttack",
            Op = "Add",
            Resolution = 1,
            Chance = 0.05,
            Value = { 0, 1 },
            Bias = { 20, 1 }
        }, {
            Select = 1,
            Pool = { {
                    Type = "PlayerMovespeed",
                    Op = "Add",
                    Resolution = 1,
                    Value = { 1, 2 }
                }, {
                    Type = "CriticalChance",
                    Op = "Add",
                    Value = { 0.01, 0.02 },
                    Bias = { 3, 1 }
                }, {
                    Type = "CriticalPower",
                    Op = "Add",
                    Value = { 0.1, 0.25 },
                    Bias = { 3, 1 }
                } }
        }, {
            Select = 2,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.1, 0.15 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.1, 0.15 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.1, 0.15 },
                    Params = {
                        Color = "Blue"
                    }
                } }
        } }
};
u2["Diamond Ant Amulet"] = {
    Group = "Ant",
    Model = "Diamond Ant",
    Mods = { {
            Type = "BaseProductionRate",
            Op = "Add",
            Value = { 0.8, 0.9 }
        }, {
            Select = 2,
            Pool = { {
                    Type = "PlayerMovespeed",
                    Op = "Add",
                    Resolution = 1,
                    Value = { 2 }
                }, {
                    Type = "CriticalChance",
                    Op = "Add",
                    Value = { 0.01, 0.02 },
                    Bias = { 3, 1 }
                }, {
                    Type = "CriticalPower",
                    Op = "Add",
                    Value = { 0.25, 0.4 },
                    Bias = { 3, 1 }
                } }
        }, {
            Select = 2,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Color = "Blue"
                    }
                } }
        } }
};
u2["Supreme Ant Amulet"] = {
    Group = "Ant",
    Model = "Supreme Ant",
    Mods = { {
            Type = "BaseProductionRate",
            Op = "Add",
            Value = { 0.9, 1.1 }
        }, {
            Select = 3,
            Pool = { {
                    Type = "PlayerMovespeed",
                    Op = "Add",
                    Resolution = 1,
                    Value = { 2, 3 },
                    Bias = { 20, 1 }
                }, {
                    Type = "CriticalChance",
                    Op = "Add",
                    Value = { 0.02, 0.03 },
                    Bias = { 10, 1 }
                }, {
                    Type = "CriticalPower",
                    Op = "Add",
                    Value = { 0.35, 0.5 },
                    Bias = { 3, 1 }
                }, {
                    Type = "BeeAttack",
                    Op = "Add",
                    Resolution = 1,
                    Value = { 1 },
                    Bias = { 20, 1 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.01, 0.05 },
                    Bias = { 10, 1 }
                } }
        }, {
            Select = 2,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.3 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.3 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.3 },
                    Params = {
                        Color = "Blue"
                    }
                } }
        } }
};
u2["Bronze Shell Amulet"] = {
    Group = "Shell",
    Model = "Bronze Shell",
    Mods = {
        {
            Type = "GooAmount",
            Op = "Add",
            Value = { 0.01, 0.02 }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "HoneyFromTokens",
                    Op = "Add",
                    Value = { 0.1, 0.15 }
                }, {
                    Type = "BattleBondMultiplier",
                    Op = "Add",
                    Value = { 0.01, 0.05 }
                }, {
                    Type = "BaseConversionRate",
                    Op = "Add",
                    Resolution = 1,
                    Value = { 2, 6 }
                }, {
                    Type = "DamageReduction",
                    Op = "Add",
                    Value = { 0.02, 0.03 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Tool"
                    },
                    Value = { 0.01, 0.03 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.01, 0.01 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.08, 0.14 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "GooConversion",
                    Op = "Add",
                    Value = { 0.02, 0.03 }
                } }
        },
        {
            Type = "PollenBonus",
            Op = "Add",
            Value = { 0.1, 0.25 },
            Params = {
                Zone = "Stump Field"
            }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.05, 0.1 },
                    Params = {
                        Zone = "Cactus Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.05, 0.1 },
                    Params = {
                        Zone = "Pineapple Patch"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.05, 0.1 },
                    Params = {
                        Zone = "Pumpkin Patch"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.05, 0.1 },
                    Params = {
                        Zone = "Dandelion Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.05, 0.1 },
                    Params = {
                        Zone = "Clover Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.05, 0.1 },
                    Params = {
                        Zone = "Spider Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.05, 0.1 },
                    Params = {
                        Zone = "Sunflower Field"
                    }
                } }
        }
    }
};
u2["Silver Shell Amulet"] = {
    Group = "Shell",
    Model = "Silver Shell",
    Mods = {
        {
            Type = "GooAmount",
            Op = "Add",
            Value = { 0.02, 0.04 }
        },
        {
            Select = 2,
            Pool = { {
                    Type = "HoneyFromTokens",
                    Op = "Add",
                    Value = { 0.15, 0.25 }
                }, {
                    Type = "BattleBondMultiplier",
                    Op = "Add",
                    Value = { 0.03, 0.08 }
                }, {
                    Type = "BaseConversionRate",
                    Op = "Add",
                    Resolution = 1,
                    Value = { 6, 10 }
                }, {
                    Type = "DamageReduction",
                    Op = "Add",
                    Value = { 0.03, 0.04 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Tool"
                    },
                    Value = { 0.03, 0.06 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.01, 0.02 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "GooConversion",
                    Op = "Add",
                    Value = { 0.03, 0.04 }
                } }
        },
        {
            Type = "PollenBonus",
            Op = "Add",
            Value = { 0.26, 0.35 },
            Params = {
                Zone = "Stump Field"
            }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.08, 0.15 },
                    Params = {
                        Zone = "Cactus Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.08, 0.15 },
                    Params = {
                        Zone = "Pineapple Patch"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.08, 0.15 },
                    Params = {
                        Zone = "Pumpkin Patch"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.08, 0.15 },
                    Params = {
                        Zone = "Dandelion Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.08, 0.15 },
                    Params = {
                        Zone = "Clover Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.08, 0.15 },
                    Params = {
                        Zone = "Spider Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.08, 0.15 },
                    Params = {
                        Zone = "Sunflower Field"
                    }
                } }
        }
    }
};
u2["Gold Shell Amulet"] = {
    Group = "Shell",
    Model = "Gold Shell",
    Mods = {
        {
            Type = "GooAmount",
            Op = "Add",
            Value = { 0.05, 0.08 }
        },
        {
            Select = 2,
            Pool = { {
                    Type = "HoneyFromTokens",
                    Op = "Add",
                    Value = { 0.25, 0.35 }
                }, {
                    Type = "BattleBondMultiplier",
                    Op = "Add",
                    Value = { 0.08, 0.12 }
                }, {
                    Type = "BaseConversionRate",
                    Op = "Add",
                    Resolution = 1,
                    Value = { 12, 15 }
                }, {
                    Type = "DamageReduction",
                    Op = "Add",
                    Value = { 0.04, 0.05 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Tool"
                    },
                    Value = { 0.06, 0.1 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.02, 0.03 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.21, 0.25 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "GooConversion",
                    Op = "Add",
                    Value = { 0.04, 0.06 }
                } }
        },
        {
            Type = "PollenBonus",
            Op = "Add",
            Value = { 0.36, 0.45 },
            Params = {
                Zone = "Stump Field"
            }
        },
        {
            Select = 2,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Zone = "Cactus Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Zone = "Pineapple Patch"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Zone = "Pumpkin Patch"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Zone = "Dandelion Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Zone = "Clover Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Zone = "Spider Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Zone = "Sunflower Field"
                    }
                } }
        }
    }
};
u2["Diamond Shell Amulet"] = {
    Group = "Shell",
    Model = "Diamond Shell",
    Mods = {
        {
            Type = "GooAmount",
            Op = "Add",
            Value = { 0.08, 0.1 }
        },
        {
            Select = 2,
            Pool = { {
                    Type = "HoneyFromTokens",
                    Op = "Add",
                    Value = { 0.35, 0.4 }
                }, {
                    Type = "BattleBondMultiplier",
                    Op = "Add",
                    Value = { 0.12, 0.15 }
                }, {
                    Type = "BaseConversionRate",
                    Op = "Add",
                    Resolution = 1,
                    Value = { 15, 20 }
                }, {
                    Type = "DamageReduction",
                    Op = "Add",
                    Value = { 0.05, 0.05 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Tool"
                    },
                    Value = { 0.1, 0.15 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.03, 0.04 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.26, 0.3 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "GooConversion",
                    Op = "Add",
                    Value = { 0.06, 0.08 }
                } }
        },
        {
            Type = "PollenBonus",
            Op = "Add",
            Value = { 0.46, 0.55 },
            Bias = { 5, 1 },
            Params = {
                Zone = "Stump Field"
            }
        },
        {
            Select = 2,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.25 },
                    Params = {
                        Zone = "Cactus Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.25 },
                    Params = {
                        Zone = "Pineapple Patch"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.25 },
                    Params = {
                        Zone = "Pumpkin Patch"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.25 },
                    Params = {
                        Zone = "Dandelion Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.25 },
                    Params = {
                        Zone = "Clover Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.25 },
                    Params = {
                        Zone = "Spider Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.25 },
                    Params = {
                        Zone = "Sunflower Field"
                    }
                } }
        }
    }
};
u2["Supreme Shell Amulet"] = {
    Group = "Shell",
    Model = "Supreme Shell",
    Mods = {
        {
            Type = "GooAmount",
            Op = "Add",
            Value = { 0.11, 0.15 }
        },
        {
            Select = 2,
            Pool = { {
                    Type = "HoneyFromTokens",
                    Op = "Add",
                    Value = { 0.41, 0.5 }
                }, {
                    Type = "BattleBondMultiplier",
                    Op = "Add",
                    Value = { 0.16, 0.2 }
                }, {
                    Type = "BaseConversionRate",
                    Op = "Add",
                    Resolution = 1,
                    Value = { 21, 25 }
                }, {
                    Type = "DamageReduction",
                    Op = "Add",
                    Value = { 0.05, 0.05 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Tool"
                    },
                    Value = { 0.16, 0.2 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.04, 0.05 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.32, 0.4 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "GooConversion",
                    Op = "Add",
                    Value = { 0.08, 0.1 }
                } }
        },
        {
            Type = "PollenBonus",
            Op = "Add",
            Value = { 0.56, 0.65 },
            Bias = { 5, 1 },
            Params = {
                Zone = "Stump Field"
            }
        },
        {
            Select = 3,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.26, 0.3 },
                    Params = {
                        Zone = "Cactus Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.26, 0.3 },
                    Params = {
                        Zone = "Pineapple Patch"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.26, 0.3 },
                    Params = {
                        Zone = "Pumpkin Patch"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.26, 0.3 },
                    Params = {
                        Zone = "Dandelion Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.26, 0.3 },
                    Params = {
                        Zone = "Clover Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.26, 0.3 },
                    Params = {
                        Zone = "Spider Field"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.26, 0.3 },
                    Params = {
                        Zone = "Sunflower Field"
                    }
                } }
        }
    }
};
u2["Bronze Stick Bug Amulet"] = {
    Group = "Stick Bug",
    Model = "Bronze Stick Bug",
    Mods = {
        {
            Type = "ContainerSpace",
            Op = "Add",
            Resolution = 25000,
            Value = { 25000, 100000 }
        },
        {
            Type = "BaseProductionRate",
            Op = "Mul",
            Value = { 1.05, 1.1 }
        },
        {
            Type = "PollenBonus",
            Op = "Add",
            Chance = 0.01,
            Params = {
                Tag = "Tool"
            },
            Value = { 0.01, 0.04 }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "BeeAttack",
                    Resolution = 1,
                    Op = "Add",
                    Chance = 0.02,
                    Value = { 1, 1 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "BeeAttack",
                    Resolution = 1,
                    Op = "Add",
                    Chance = 0.02,
                    Value = { 1, 1 },
                    Params = {
                        Color = "Blue"
                    }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.1, 0.15 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.1, 0.15 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.1, 0.15 },
                    Params = {
                        Color = "Blue"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.01, 0.03 }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "HoneyFromTokens",
                    Op = "Add",
                    Value = { 0.2, 0.4 }
                }, {
                    Type = "BeeAttackMultiplier",
                    Op = "Add",
                    Value = { 0.03, 0.05 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Blue Bomb"
                    },
                    Value = { 0.1, 0.15 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Red Bomb"
                    },
                    Value = { 0.1, 0.15 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Buzz Bomb"
                    },
                    Value = { 0.1, 0.15 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Bomb"
                    },
                    Value = { 0.05, 0.08 }
                } }
        }
    }
};
u2["Silver Stick Bug Amulet"] = {
    Group = "Stick Bug",
    Model = "Silver Stick Bug",
    Mods = {
        {
            Type = "ContainerSpace",
            Op = "Add",
            Resolution = 25000,
            Value = { 100000, 150000 }
        },
        {
            Type = "BaseProductionRate",
            Op = "Mul",
            Value = { 1.1, 1.15 }
        },
        {
            Type = "PollenBonus",
            Op = "Add",
            Chance = 0.01,
            Params = {
                Tag = "Tool"
            },
            Value = { 0.05, 0.1 }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "MonsterCooldownReduction",
                    Op = "Add",
                    Chance = 0.3333333333333333,
                    Value = { 0.01, 0.03 }
                }, {
                    Type = "BattleBondMultiplier",
                    Op = "Add",
                    Chance = 0.3333333333333333,
                    Value = { 0.02, 0.03 }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "BeeAttack",
                    Resolution = 1,
                    Op = "Add",
                    Chance = 0.1,
                    Value = { 1, 1 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "BeeAttack",
                    Resolution = 1,
                    Op = "Add",
                    Chance = 0.1,
                    Value = { 1, 1 },
                    Params = {
                        Color = "Blue"
                    }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Color = "Blue"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.03, 0.05 }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "HoneyFromTokens",
                    Op = "Add",
                    Value = { 0.41, 0.6 }
                }, {
                    Type = "BeeAttackMultiplier",
                    Op = "Add",
                    Value = { 0.05, 0.07 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Blue Bomb"
                    },
                    Value = { 0.15, 0.2 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Red Bomb"
                    },
                    Value = { 0.15, 0.2 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Buzz Bomb"
                    },
                    Value = { 0.15, 0.2 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Bomb"
                    },
                    Value = { 0.08, 0.12 }
                } }
        }
    }
};
u2["Gold Stick Bug Amulet"] = {
    Group = "Stick Bug",
    Model = "Gold Stick Bug",
    Mods = {
        {
            Type = "ContainerSpace",
            Op = "Add",
            Resolution = 25000,
            Value = { 150000, 200000 }
        },
        {
            Type = "BaseProductionRate",
            Op = "Mul",
            Value = { 1.15, 1.2 }
        },
        {
            Type = "PollenBonus",
            Op = "Add",
            Chance = 0.01,
            Params = {
                Tag = "Tool"
            },
            Value = { 0.1, 0.15 }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "MonsterCooldownReduction",
                    Op = "Add",
                    Value = { 0.03, 0.04 }
                }, {
                    Type = "BattleBondMultiplier",
                    Op = "Add",
                    Value = { 0.04, 0.06 }
                }, {
                    Type = "BeeAttack",
                    Op = "Add",
                    Chance = 0.25,
                    Value = { 1, 1 }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "BeeAttack",
                    Resolution = 1,
                    Op = "Add",
                    Chance = 0.3333333333333333,
                    Value = { 1, 1 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "BeeAttack",
                    Resolution = 1,
                    Op = "Add",
                    Chance = 0.3333333333333333,
                    Value = { 1, 1 },
                    Params = {
                        Color = "Blue"
                    }
                }, {
                    Type = "BeeAttack",
                    Resolution = 1,
                    Op = "Add",
                    Chance = 0.1,
                    Value = { 1, 2 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "BeeAttack",
                    Resolution = 1,
                    Op = "Add",
                    Chance = 0.1,
                    Value = { 1, 2 },
                    Params = {
                        Color = "Blue"
                    }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.25 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.25 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.25 },
                    Params = {
                        Color = "Blue"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.05, 0.08 }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "HoneyFromTokens",
                    Op = "Add",
                    Value = { 0.61, 0.8 }
                }, {
                    Type = "BeeAttackMultiplier",
                    Op = "Add",
                    Value = { 0.07, 0.09 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Blue Bomb"
                    },
                    Value = { 0.2, 0.25 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Red Bomb"
                    },
                    Value = { 0.2, 0.25 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Buzz Bomb"
                    },
                    Value = { 0.2, 0.25 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Bomb"
                    },
                    Value = { 0.12, 0.15 }
                } }
        }
    }
};
u2["Diamond Stick Bug Amulet"] = {
    Group = "Stick Bug",
    Model = "Diamond Stick Bug",
    Mods = {
        {
            Type = "ContainerSpace",
            Op = "Add",
            Resolution = 25000,
            Value = { 200000, 300000 },
            Bias = { 3, 1 }
        },
        {
            Type = "BaseProductionRate",
            Op = "Mul",
            Value = { 1.2, 1.25 }
        },
        {
            Type = "PollenBonus",
            Op = "Add",
            Chance = 0.01,
            Params = {
                Tag = "Tool"
            },
            Value = { 0.15, 0.2 }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "MonsterCooldownReduction",
                    Op = "Add",
                    Value = { 0.05, 0.1 },
                    Bias = { 5, 1 }
                }, {
                    Type = "BattleBondMultiplier",
                    Op = "Add",
                    Value = { 0.08, 0.15 }
                }, {
                    Type = "BeeAttack",
                    Op = "Add",
                    Value = { 1, 1 }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "BeeAttack",
                    Resolution = 1,
                    Op = "Add",
                    Chance = 1,
                    Value = { 1, 1 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "BeeAttack",
                    Resolution = 1,
                    Op = "Add",
                    Chance = 1,
                    Value = { 1, 1 },
                    Params = {
                        Color = "Blue"
                    }
                }, {
                    Type = "BeeAttack",
                    Resolution = 1,
                    Op = "Add",
                    Chance = 1,
                    Value = { 2, 2 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "BeeAttack",
                    Resolution = 1,
                    Op = "Add",
                    Chance = 1,
                    Value = { 2, 2 },
                    Params = {
                        Color = "Blue"
                    }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.25, 0.3 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.25, 0.3 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.25, 0.3 },
                    Params = {
                        Color = "Blue"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.08, 0.1 }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "HoneyFromTokens",
                    Op = "Add",
                    Value = { 0.81, 1 }
                }, {
                    Type = "BeeAttackMultiplier",
                    Op = "Add",
                    Value = { 0.09, 0.1 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Blue Bomb"
                    },
                    Value = { 0.25, 0.3 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Red Bomb"
                    },
                    Value = { 0.25, 0.3 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Buzz Bomb"
                    },
                    Value = { 0.25, 0.3 }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Params = {
                        Tag = "Bomb"
                    },
                    Value = { 0.15, 0.15 }
                } }
        }
    }
};
u2["Bronze Cog Amulet"] = {
    Group = "Cog",
    Model = "Bronze Cog",
    Mods = {
        {
            Type = "ContainerSpace",
            Op = "Add",
            Resolution = 500,
            Value = { 22500, 27500 }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "BeeAttackMultiplier",
                    Op = "Add",
                    Value = { 0.03, 0.06 },
                    Bias = { 3, 1 }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.05, 0.1 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.05, 0.1 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.05, 0.1 },
                    Params = {
                        Color = "Blue"
                    }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.04, 0.08 },
                    Params = {
                        Tag = "Bubble"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.04, 0.08 },
                    Params = {
                        Tag = "Flame"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.04, 0.08 },
                    Params = {
                        Tag = "Bee Gather"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.03, 0.05 },
                    Params = {
                        Tag = "Event Bee"
                    }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenConversion",
                    Op = "Add",
                    Value = { 0.01, 0.02 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenConversion",
                    Op = "Add",
                    Value = { 0.01, 0.02 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenConversion",
                    Op = "Add",
                    Value = { 0.01, 0.02 },
                    Params = {
                        Color = "Blue"
                    }
                } }
        }
    }
};
u2["Silver Cog Amulet"] = {
    Group = "Cog",
    Model = "Silver Cog",
    Mods = {
        {
            Type = "ContainerSpace",
            Op = "Add",
            Resolution = 500,
            Value = { 45000, 55000 }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "BeeAttackMultiplier",
                    Op = "Add",
                    Value = { 0.05, 0.08 },
                    Bias = { 3, 1 }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.1, 0.15 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.1, 0.15 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.1, 0.15 },
                    Params = {
                        Color = "Blue"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.01, 0.02 }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.1, 0.15 },
                    Params = {
                        Tag = "Bubble"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.1, 0.15 },
                    Params = {
                        Tag = "Flame"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.1, 0.15 },
                    Params = {
                        Tag = "Bee Gather"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.06, 0.1 },
                    Params = {
                        Tag = "Event Bee"
                    }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenConversion",
                    Op = "Add",
                    Value = { 0.02, 0.03 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenConversion",
                    Op = "Add",
                    Value = { 0.02, 0.03 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenConversion",
                    Op = "Add",
                    Value = { 0.02, 0.03 },
                    Params = {
                        Color = "Blue"
                    }
                } }
        }
    }
};
u2["Gold Cog Amulet"] = {
    Group = "Cog",
    Model = "Gold Cog",
    Mods = {
        {
            Type = "ContainerSpace",
            Op = "Add",
            Resolution = 1000,
            Value = { 90000, 110000 }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "BeeAttackMultiplier",
                    Op = "Add",
                    Value = { 0.08, 0.1 },
                    Bias = { 3, 1 }
                }, {
                    Type = "BeeAttack",
                    Op = "Add",
                    RandomizedParams = true,
                    Params = {
                        Color = { "Red", "Colorless", "Blue" }
                    },
                    Value = { 1, 1 }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Color = "Blue"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.02, 0.03 }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Tag = "Bubble"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Tag = "Flame"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Tag = "Bee Gather"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.08, 0.1 },
                    Params = {
                        Tag = "Mark Ability"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.08, 0.1 },
                    Params = {
                        Tag = "Event Bee"
                    }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenConversion",
                    Op = "Add",
                    Value = { 0.03, 0.04 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenConversion",
                    Op = "Add",
                    Value = { 0.03, 0.04 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenConversion",
                    Op = "Add",
                    Value = { 0.03, 0.04 },
                    Params = {
                        Color = "Blue"
                    }
                } }
        }
    }
};
u2["Diamond Cog Amulet"] = {
    Group = "Cog",
    Model = "Diamond Cog",
    Mods = {
        {
            Type = "ContainerSpace",
            Op = "Add",
            Resolution = 2500,
            Value = { 125000, 175000 }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "BeeAttackMultiplier",
                    Op = "Add",
                    Value = { 0.09, 0.12 },
                    Bias = { 3, 1 }
                }, {
                    Type = "BeeAttack",
                    Op = "Add",
                    RandomizedParams = true,
                    Params = {
                        Color = { "Red", "Colorless", "Blue" }
                    },
                    Value = { 1, 1 }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.25 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.25 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.25 },
                    Params = {
                        Color = "Blue"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.03, 0.05 }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.25 },
                    Params = {
                        Tag = "Bubble"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.25 },
                    Params = {
                        Tag = "Flame"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.2, 0.25 },
                    Params = {
                        Tag = "Bee Gather"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.1, 0.15 },
                    Params = {
                        Tag = "Mark Ability"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.1, 0.15 },
                    Params = {
                        Tag = "Event Bee"
                    }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "SuperCritPower",
                    Op = "Add",
                    Value = { 0.1, 0.15 }
                }, {
                    Type = "HoneyFromTokens",
                    Op = "Add",
                    Value = { 0.25, 0.5 }
                }, {
                    Type = "NectarMultiplier",
                    Op = "Add",
                    Value = { 0.05, 0.05 }
                }, {
                    Type = "AbilityTokenLifespan",
                    Op = "Add",
                    Value = { 0.05, 0.05 }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenConversion",
                    Op = "Add",
                    Value = { 0.04, 0.05 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenConversion",
                    Op = "Add",
                    Value = { 0.04, 0.05 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenConversion",
                    Op = "Add",
                    Value = { 0.04, 0.05 },
                    Params = {
                        Color = "Blue"
                    }
                } }
        }
    }
};
u2["Supreme Cog Amulet"] = {
    Group = "Cog",
    Model = "Supreme Cog",
    Mods = {
        {
            Type = "ContainerSpace",
            Op = "Add",
            Resolution = 5000,
            Value = { 200000, 250000 }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "BeeAttackMultiplier",
                    Op = "Add",
                    Value = { 0.1, 0.15 },
                    Bias = { 3, 1 }
                }, {
                    Type = "BeeAttack",
                    Resolution = 1,
                    Op = "Add",
                    RandomizedParams = true,
                    Params = {
                        Color = { "Red", "Colorless", "Blue" }
                    },
                    Value = { 1, 2 }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.25, 0.3 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.25, 0.3 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.25, 0.3 },
                    Params = {
                        Color = "Blue"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.06, 0.1 }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.25, 0.3 },
                    Params = {
                        Tag = "Bubble"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.25, 0.3 },
                    Params = {
                        Tag = "Flame"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.25, 0.3 },
                    Params = {
                        Tag = "Bee Gather"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Tag = "Mark Ability"
                    }
                }, {
                    Type = "PollenBonus",
                    Op = "Add",
                    Value = { 0.15, 0.2 },
                    Params = {
                        Tag = "Event Bee"
                    }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "SuperCritPower",
                    Op = "Add",
                    Value = { 0.15, 0.25 }
                }, {
                    Type = "HoneyFromTokens",
                    Op = "Add",
                    Value = { 0.5, 0.75 }
                }, {
                    Type = "NectarMultiplier",
                    Op = "Add",
                    Value = { 0.05, 0.05 }
                }, {
                    Type = "AbilityTokenLifespan",
                    Op = "Add",
                    Value = { 0.05, 0.1 }
                } }
        },
        {
            Select = 1,
            Pool = { {
                    Type = "PollenConversion",
                    Op = "Add",
                    Value = { 0.04, 0.05 },
                    Params = {
                        Color = "White"
                    }
                }, {
                    Type = "PollenConversion",
                    Op = "Add",
                    Value = { 0.04, 0.05 },
                    Params = {
                        Color = "Red"
                    }
                }, {
                    Type = "PollenConversion",
                    Op = "Add",
                    Value = { 0.04, 0.05 },
                    Params = {
                        Color = "Blue"
                    }
                } }
        }
    }
};
local u11 = false;
(function() -- Line: 1235, Name: initTypes
    -- upvalues: u11 (ref), u2 (copy)
    if u11 then
        return;
    end;

    u11 = true;
    require(game.ReplicatedStorage.Welder);

    for i, v in pairs(u2) do
        local v12 = script.Icons:FindFirstChild(i);

        if v12 then
            v.Icon = v12.Texture;
        else
            v.Icon = script.Icons:FindFirstChild("Bronze Ant Amulet").Texture;
        end;

        local v13 = v;
        local v14 = i;

        for _, v2 in ipairs(v.Mods) do
            if v2.Select == nil then
                v2.Src = v14;
                v2.Stack = "Refresh";
                v2.Transient = true;
            else
                for _, v3 in ipairs(v2.Pool) do
                    v3.Src = v14;
                    v3.Stack = "Refresh";
                    v3.Transient = true;
                end;
            end;
        end;

        require(game.ReplicatedStorage.Buffs).AddType({
            Stack = "Refresh",
            Mute = true,
            Equip = true,
            DisplayPermanent = true,
            BackgroundTransparency = 1,
            Name = v14,
            Color = Color3.fromRGB(0, 241, 255),
            Icon = v13.Icon,
            Mods = {}
        });

        if not v13.Icon then
            v13.Icon = "http://www.roblox.com/asset/?id=400591438";
        end;
    end;
end)();
local RandomBias = require(game.ReplicatedStorage.RandomBias);

function u1.InitiateModels() -- Line: 1441
    -- upvalues: u2 (copy)
    local v15 = {};

    for _, v in pairs(u2) do
        local v16 = script.Models:FindFirstChild(v.Model);

        if not v16 then
            error("no amulet model named " .. v.Model);
        end;

        if not v15[v16] then
            v15[v16] = true;
            local v17;

            if v16:FindFirstChild("Rotate") then
                local Rotate = v16.Rotate;
                local Value = Rotate.Value;
                Rotate:Destroy();
                v17 = Instance.new("CFrameValue");
                v17.Name = "Rotate";
                v17.Value = CFrame.Angles(Value.X, Value.Y, Value.Z);
                v17.Parent = v16;
            else
                v17 = nil;
            end;

            local PrimaryPart = v16.PrimaryPart;
            local v18 = PrimaryPart and PrimaryPart:FindFirstChild("Forward");

            if v18 then
                local v19, v20, v21 = CFrame.new(Vector3.new(0, 0, 0), v18.Position.Unit):toEulerAnglesXYZ();
                local v22 = v17 or Instance.new("CFrameValue");
                print(v19 .. "," .. v20 .. "," .. v21);
                v22.Name = "Rotate";
                v22.Value = CFrame.Angles(v19, v20, v21);
                v22.Parent = v16;
            end;

            require(game.ReplicatedStorage.Welder)(v16, {
                Anchored = false,
                CanCollide = false,
                Lightweight = true
            });
            local BodyPosition = Instance.new("BodyPosition", v16.PrimaryPart);
            BodyPosition.D = 200;
            BodyPosition.MaxForce = Vector3.new(30, 30, 30);
            BodyPosition.P = 1000;
            local BodyGyro = Instance.new("BodyGyro", v16.PrimaryPart);
            BodyGyro.D = 200;
            BodyGyro.MaxTorque = Vector3.new(40, 40, 40);
            BodyGyro.P = 1000;
        end;
    end;
end;

function u1.GetTypeDef(p23) -- Line: 1517
    -- upvalues: u2 (copy)
    return u2[p23];
end;

function u1.GetGroup(p24) -- Line: 1522
    -- upvalues: u2 (copy)
    local v25 = u2[p24];

    if v25 then
        return v25.Group;
    end;

    return nil;
end;

function u1.Generate(p26, p27, p28, u29) -- Line: 1529
    -- upvalues: u2 (copy), RandomBias (copy), StatModifiers (copy)
    local v30 = u2[p26];

    if not v30 then
        return nil;
    end;

    local u31 = p27 or 0;
    local u32 = {};

    local function pushTemplates(p33) -- Line: 1557
        -- upvalues: u32 (copy), u29 (copy), u31 (ref)
        if not p33.Select then
            table.insert(u32, p33);

            return;
        end;

        if p33.Chance and math.random() >= p33.Chance then
            return;
        end;

        local Select = p33.Select;

        if typeof(Select) == "function" then
            Select = Select(u29, u31);
        end;

        local v34 = {};

        for _, v in ipairs(p33.Pool) do
            table.insert(v34, v);
        end;

        local v35 = 0;

        while v35 < Select do
            local math_random_ret = math.random(#v34);
            local v36 = v34[math_random_ret];
            local v37;

            if v36.RandomizedParams then
                v37 = require(game.ReplicatedStorage.DeepCopy)(v36);

                for i, v in pairs(v37) do
                    v37[i] = v;
                end;

                for i, v in pairs(v36.Params) do
                    v37.Params[i] = v[math.random(#v)];
                end;
            else
                v37 = v36;
            end;

            table.remove(v34, math_random_ret);
            table.insert(u32, v37);
            v35 = v35 + 1;
        end;
    end;

    for _, v in ipairs(v30.Mods) do
        pushTemplates(v);
    end;

    local v38 = {};

    for _, v in ipairs(u32) do
        local v39;

        if (not v.Chance or math.random() < v.Chance) and true or false then
            if #v.Value > 1 then
                local v40 = v.Value[1];
                local v41 = v.Value[2];
                local v42;

                if v.LinearWithQuality then
                    v42 = v40 + (v41 - v40) * math.min(1, u31 / v.LinearWithQuality);
                else
                    local v43 = v.Bias or { 1, 1 };
                    local v44 = v43[2] * u31 / math.max(1, v43[1] * (1 - u31));
                    v42 = RandomBias(v40, v41, v40 + (v41 - v40) * v44, 1);
                end;

                local v45 = v.Resolution or 0.01;
                v39 = math.floor(v42 / v45 + 0.5) * v45;
            else
                v39 = v.Value[1];
            end;
        else
            v39 = 0;
        end;

        if v39 ~= 0 then
            local v46 = StatModifiers.Clone(v);
            v46.Bias = nil;
            v46.Resolution = nil;
            v46.Value = v39;
            table.insert(v38, v46);
        end;
    end;

    local v47 = {
        Type = p26,
        Mods = v38
    };

    if p28 then
        v47.Category = "Amulet";
    end;

    return v47;
end;

function u1.Test(p48) -- Line: 1802
    -- upvalues: u1 (copy)
    local v49 = u1.Generate("Diamond Ant Pendant", 1);
    require(game.ReplicatedStorage.Buffs).Apply("Diamond Ant Pendant", p48, v49);
end;

function u1.Give() -- Line: 1813
end;

function u1.ModsDescription(p50) -- Line: 1817
    -- upvalues: StatModifiers (copy)
    local v51 = "";

    for _, v in ipairs(p50.Mods) do
        v51 = v51 .. "\n" .. StatModifiers.Description(v);
    end;

    return v51;
end;

function u1.Init(p52, p53) -- Line: 1826
    local Pendant = p53.Pendant;

    if not Pendant then
        Pendant = {
            Type = "None",
            Mods = {}
        };
        p53.Pendant = Pendant;
    end;

    if Pendant.Type ~= "None" then
        require(game.ReplicatedStorage.Buffs).Apply(Pendant.Type, p52, Pendant.Mods);
    end;
end;

function u1.Exists(p54) -- Line: 1846
    -- upvalues: u2 (copy)
    return u2[p54] ~= nil;
end;

function u1.CreateModel(p55) -- Line: 1850
    -- upvalues: u2 (copy)
    local v56 = u2[p55];

    if not v56 then
        print("Theres no amulet of type " .. p55);

        return nil;
    end;

    local v57 = script.Models:FindFirstChild(v56.Model);

    if v57 then
        return v57:Clone();
    end;

    print("theres no model of type " .. v56.Model);

    return nil;
end;

return u1;