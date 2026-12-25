-- Decompiled with Potassium's decompiler.

local u1 = {
    ["Honey Jar"] = {
        Source = "Black Bear",
        Desc = "A replica of an expensive jar of artisanal honey.",
        ID = 1,
        Slot = 1,
        Buffs2019 = { {
                Type = "ContainerSpaceMultiplier",
                Value = 0.1,
                Op = "Add"
            }, {
                Type = "PollenValue",
                Value = 0.05,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 1.25,
                Op = "Mul",
                Params = {
                    Zone = "Sunflower Field"
                }
            } },
        Buffs = { {
                Type = "BaseProductionRate",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Zone = "Sunflower Field"
                }
            }, {
                Type = "PollenValue",
                Value = 0.05,
                Op = "Add"
            } }
    },
    ["Stuffed Heart"] = {
        Source = "Mother Bear",
        ID = 2,
        Slot = 2,
        Desc = "A silky heart with lacy frills, representing the bond between you and your bees.",
        Buffs = { {
                Type = "BaseProductionRate",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Zone = "Strawberry Field"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.1,
                Op = "Add",
                Params = {
                    Tag = "Bee Gather"
                }
            } }
    },
    ["Royal Jelly"] = {
        Source = "Brown Bear",
        ID = 3,
        Slot = 3,
        Desc = "A plastic replica of a Royal Jelly jar with Brown Bear\'s face on it.",
        Buffs = { {
                Type = "BaseProductionRate",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Zone = "Clover Field"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.2,
                Op = "Add",
                Params = {
                    Tag = "Bomb"
                }
            } }
    },
    ["Boxing Glove"] = {
        Source = "Panda Bear",
        ID = 4,
        Slot = 4,
        Desc = "A miniature boxing glove with the word \"POW\" engraved on it.",
        Buffs = { {
                Type = "BaseProductionRate",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Zone = "Bamboo Field"
                }
            }, {
                Type = "BeeAttackMultiplier",
                Value = 0.05,
                Op = "Add",
                KeepRBC = true
            } }
    },
    ["Conical Flask"] = {
        Source = "Science Bear",
        Desc = "A small replica of an Erlenmeyer flask - a glass vessel used in precise laboratory experiments.",
        ID = 5,
        Slot = 5,
        Buffs = { {
                Type = "BaseProductionRate",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Zone = "Pineapple Patch"
                }
            }, {
                Type = "ConversionAtHive",
                Value = 0.25,
                Op = "Add"
            } }
    },
    ["Cast Iron Skillet"] = {
        Source = "Polar Bear",
        Desc = "A miniature cast iron skillet - a type of pan that\'s naturally non-stick and great for browning.",
        ID = 6,
        Slot = 6,
        Buffs = { {
                Type = "BaseProductionRate",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Zone = "Pumpkin Patch"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.03,
                Op = "Add",
                Params = {
                    Tag = "Colorless Bee"
                }
            } }
    },
    Potpourri = {
        Source = "Dapper Bear",
        Desc = "A sheer mesh pouch webbed with decorative wire, filled with fragrant dried petals, leaves and pinecones.",
        ID = 7,
        Slot = 7,
        Buffs = { {
                Type = "BaseProductionRate",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Zone = "Dandelion Field"
                }
            }, {
                Type = "NectarMultiplier",
                Value = 0.05,
                Op = "Add"
            } }
    },
    ["Candy Cane Reindeer"] = {
        Source = "Onett",
        Desc = "A peppermint candy cane with plastic googly-eyes and antlers made of pipe-cleaners.",
        ID = 8,
        Slot = 8,
        Buffs = { {
                Type = "BaseProductionRate",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Zone = "Mountain Top Field"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.2,
                Op = "Add",
                Params = {
                    Tag = "Tool"
                }
            } }
    },
    ["Memory Match"] = {
        Source = "Spirit Bear",
        Desc = "A glass ornament given to the top 100 Memory Match players in 1983.",
        ID = 9,
        Slot = 9,
        Buffs = { {
                Type = "BaseProductionRate",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Zone = "Stump Field"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.05,
                Op = "Add",
                Params = {
                    Tag = "Bee Ability"
                }
            } }
    },
    ["Digital Pet"] = {
        Source = "Robo Bear",
        SourceHidden = true,
        Desc = "A holiday edition of a virtual keychain pet. It\'s got a low resolution LCD screen and only 3 buttons.",
        ID = 16,
        Slot = 10,
        OrnamentSuffix = "",
        Buffs = { {
                Type = "ContainerSpaceMultiplier",
                Value = 0.1,
                Op = "Add"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Zone = "Spider Field"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.1,
                Op = "Add",
                Params = {
                    Tag = "Event Bee"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.05,
                Op = "Add",
                Params = {
                    Tag = "Duped Ability"
                }
            } }
    },
    ["Electric Candle"] = {
        Source = "Gifted Riley Bee",
        Desc = "A light-up replica of a holiday candle. It\'s powered by a single AA battery.",
        ID = 10,
        Slot = 11,
        Buffs = { {
                Type = "BaseProductionRate",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Zone = "Mushroom Field"
                }
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Zone = "Rose Field"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.15,
                Op = "Add",
                Params = {
                    Tag = "Flame"
                }
            } }
    },
    Snowman = {
        Source = "Gifted Bucko Bee",
        Desc = "A felt snow man with a face resembling Frosty Bee.",
        ID = 11,
        Slot = 12,
        Buffs = { {
                Type = "BaseProductionRate",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Zone = "Blue Flower Field"
                }
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Zone = "Pine Tree Forest"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.15,
                Op = "Add",
                Params = {
                    Tag = "Bubble"
                }
            } }
    },
    ["Partridge In A Stick Bug"] = {
        Source = "Stick Bug",
        Desc = "A clearly hand-crafted ornament representing the first of the \"12 Days of Beesmas\".",
        ID = 12,
        Slot = 13,
        Buffs = { {
                Type = "BaseProductionRate",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Zone = "Cactus Field"
                }
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Zone = "Pepper Patch"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.05,
                Op = "Add",
                Params = {
                    Tag = "Gifted Bee"
                }
            } }
    },
    ["Bag Of Honey"] = {
        Source = "Honey Bee",
        SourceHidden = true,
        Desc = "A sandwich bag filled with honey. A very happy Honey Bee floats inside.",
        ID = 13,
        Slot = 15,
        OrnamentSuffix = "",
        Buffs = { {
                Type = "BaseProductionRate",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.1,
                Op = "Add",
                Params = {
                    Tag = "Epic Bee"
                }
            }, {
                Type = "HoneyFromTokens",
                Value = 0.1,
                Op = "Add"
            }, {
                Type = "HoneyPerGoo",
                Value = 0.01,
                Op = "Add"
            } }
    },
    ["Gummy Globe"] = {
        Source = "Gummy Bear",
        SourceHidden = true,
        Desc = "A figurine of the ideal planet covered entirely in goo.",
        ID = 14,
        Slot = 16,
        OrnamentSuffix = "",
        Buffs = { {
                Type = "ContainerSpaceMultiplier",
                Value = 0.1,
                Op = "Add"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Zone = "Coconut Field"
                }
            }, {
                Type = "GooAmount",
                Value = 0.1,
                Op = "Add"
            }, {
                Type = "SuperCritChance",
                Value = 0.01,
                Op = "Add"
            } }
    },
    ["Bread Climp"] = {
        Source = "Bubble Bee Man",
        SourceHidden = true,
        Desc = "A small device used to keep plastic bread bags closed.",
        ID = 15,
        Slot = 17,
        OrnamentSuffix = "",
        Buffs = { {
                Type = "ContainerSpaceMultiplier",
                Value = 0.1,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.1,
                Op = "Add",
                Params = {
                    Tag = "Bubble"
                }
            }, {
                Type = "PollenConversion",
                Value = 0.1,
                Op = "Add",
                Params = {
                    Tag = "Bee Gather"
                }
            }, {
                Type = "PollenBonus",
                Value = 5,
                Op = "Mul",
                Params = {
                    Tag = "Bumble Bee"
                }
            }, {
                Type = "SuperCritPower",
                Value = 0.05,
                Op = "Add"
            } }
    },
    ["Steering Wheel"] = {
        Source = "Sun Bear",
        SourceHidden = true,
        Desc = "A resin replica of an RV\'s steering wheel. Represents a freewheelin\' nomadic lifestyle.",
        ID = 17,
        Slot = 14,
        OrnamentSuffix = "",
        Buffs = { {
                Type = "BaseProductionRate",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.05,
                Op = "Add",
                Params = {
                    Tag = "Legendary Bee"
                }
            }, {
                Type = "AbilityTokenLifespan",
                Value = 0.05,
                Op = "Add"
            } }
    }
};
local v2 = {};

for i, v in pairs(u1) do
    local v3 = script.Icons:FindFirstChild(i);

    if v3 then
        v.Icon = v3.Texture;
    else
        v.Icon = "http://www.roblox.com/asset/?id=4520882195";
    end;

    for _, v4 in ipairs(v.Buffs) do
        v4.RBCDisable = true;
    end;
end;

local u4 = {};
local u5 = {};

local function prepType(p6) -- Line: 431
    -- upvalues: u4 (copy), u5 (copy)
    u4[p6.Slot] = p6;
    u5[p6.Source] = p6;
end;

local v7 = 0;

for i, v in pairs(u1) do
    v.Name = i;
    u4[v.Slot] = v;
    u5[v.Source] = v;
    v7 = v7 + 1;
end;

v2.NUM_TYPES = v7;

function v2.GetTypes() -- Line: 447
    -- upvalues: u1 (copy)
    return u1;
end;

function v2.GetBySlotIndex(p8) -- Line: 451
    -- upvalues: u4 (copy)
    return u4[p8];
end;

function v2.GetByNPC(p9) -- Line: 455
    -- upvalues: u4 (copy)
    return u4[p9];
end;

function v2.GetByName(p10) -- Line: 459
    -- upvalues: u1 (copy)
    return u1[p10];
end;

return v2;