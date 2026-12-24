-- Decompiled with Potassium's decompiler.

local Buffs = require(game.ReplicatedStorage.Buffs);
local u1 = {};
local u2 = {};

for i, _ in pairs({
    Hat = {
        Attachment = { "Head", "HatAttachment" }
    },
    ["Right Shoulder"] = {
        Attachment = { "RightUpperArm", "RightShoulderAttachment" }
    },
    ["Left Shoulder"] = {
        Attachment = { "LeftUpperArm", "LeftShoulderAttachment" }
    },
    ["Left Wing"] = {
        Attachment = { "UpperTorso", "BodyBackAttachment" }
    },
    ["Right Wing"] = {
        Attachment = { "UpperTorso", "BodyBackAttachment" }
    },
    Belt = {
        Attachment = { "LowerTorso", "WaistCenterAttachment" }
    },
    Boots = {
        Attachment = { "LeftFoot", "LeftFootAttachment" }
    },
    Container = {
        Attachment = { "BodyBackAttachment" }
    }
}) do
    table.insert(u1, i);
end;

function u2.GetSlotNames() -- Line: 52
    -- upvalues: u1 (copy)
    return u1;
end;

local u6 = {
    ["Strange Goggles"] = {
        Cost = 77,
        Description = "This futuristic looking headset doesn\'t seem to do very much...",
        Slot = "Hat",
        BuffHidden = true,
        Buff = { {
                Type = "ContainerSpace",
                Value = 77,
                Op = "Add"
            }, {
                Type = "DamageReduction",
                Value = 0.07,
                Op = "Add"
            } },
        Ingredients = { { "Micro-Converter", 1 }, { "7ProngedCog", 7 } },

        PurchaseEffect = function(p3, p4, p5) -- Line: 85, Name: PurchaseEffect
        end
    },
    Helmet = {
        Cost = 30000,
        Description = "A hard hat that grants bonus pollen and helps prevent head injuries.",
        Slot = "Hat",
        Buff = { {
                Type = "PollenBonus",
                Value = 0.1,
                Op = "Add"
            }, {
                Type = "DamageReduction",
                Value = 0.25,
                Op = "Add"
            } },
        Ingredients = { { "Pineapple", 5 }, { "MoonCharm", 1 } }
    },
    ["Propeller Hat"] = {
        Cost = 2500000,
        Description = "A playful hat that keeps the sun out of your eyes.",
        Slot = "Hat",
        Buff = { {
                Type = "PollenBonus",
                Value = 0.15,
                Op = "Add",
                Transient = false
            }, {
                Type = "BeeAbilityRate",
                Value = 0.05,
                Op = "Add",
                Transient = false
            }, {
                Type = "DamageReduction",
                Value = 0.1,
                Op = "Add"
            }, {
                Type = "JumpPower",
                Value = 10,
                Op = "Add"
            } },
        Ingredients = { { "Gumdrops", 25 }, { "Pineapple", 100 }, { "MoonCharm", 5 } }
    },
    ["Beekeeper\'s Mask"] = {
        Cost = 20000000,
        Description = "A veiled hat only worn by real-deal beekeepers.",
        Slot = "Hat",
        Buff = { {
                Type = "PollenBonus",
                Value = 0.2,
                Op = "Add",
                Transient = false
            }, {
                Type = "PollenBonus",
                Value = 0.2,
                Op = "Add",
                Transient = false,
                Params = {
                    Tag = "Bee Gather"
                }
            }, {
                Type = "BeeAbilityRate",
                Value = 0.1,
                Op = "Add",
                Transient = false
            }, {
                Type = "DamageReduction",
                Value = 0.25,
                Op = "Add",
                Transient = false
            } },
        Ingredients = { { "Enzymes", 5 }, { "Glue", 3 }, { "Glitter", 1 } }
    },
    ["B.B.M. Mask"] = {
        Cost = 999999999999,
        Restricted = true,
        Description = "A strange looking hat brought back from ROBLOX retirement.",
        Slot = "Hat",
        Buff = { {
                Type = "ContainerSpace",
                Value = 75000,
                Op = "Add"
            }, {
                Type = "BaseConversionRate",
                Value = 25,
                Op = "Add",
                Transient = false
            }, {
                Type = "HoneyFromTokens",
                Value = 0.5,
                Op = "Add"
            }, {
                Type = "BeeAttack",
                Value = 1,
                Op = "Add",
                Params = {
                    Color = "Blue"
                }
            } }
    },
    ["Mondo B.B.M. Mask"] = {
        Cost = 999999999999,
        Restricted = true,
        Description = "A strange looking hat brought back from ROBLOX retirement.",
        Slot = "Hat",
        Buff = { {
                Type = "ContainerSpace",
                Value = 500000,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.1,
                Op = "Add",
                Transient = false
            }, {
                Type = "PollenBonus",
                Value = 0.1,
                Op = "Add",
                Transient = false,
                Params = {
                    Tag = "Bee Gather"
                }
            }, {
                Type = "BaseConversionRate",
                Value = 50,
                Op = "Add",
                Transient = false
            }, {
                Type = "HoneyFromTokens",
                Value = 0.5,
                Op = "Add"
            }, {
                Type = "BeeAttack",
                Value = 1,
                Op = "Add"
            } }
    },
    ["Demon Mask"] = {
        Cost = 5000000000,
        Description = "Embrace hate to take on the form of a Demon Bee. Become both extremely unpleasant and powerful.",
        Slot = "Hat",
        Ingredients = { { "Stinger", 500 }, { "RedExtract", 250 }, { "Enzymes", 150 }, { "Glue", 100 }, { "InvigoratingVial", 1 } },
        Buff = { {
                Type = "PollenBonus",
                Value = 1.5,
                Op = "Mul",
                Params = {
                    Color = "Red"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.25,
                Op = "Add",
                Transient = false
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 1.5,
                Op = "Mul"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 1.5,
                Op = "Mul",
                Params = {
                    Color = "Red"
                }
            }, {
                Type = "PollenConversion",
                Value = 0.2,
                Op = "Add",
                Params = {
                    Color = "Red"
                }
            }, {
                Type = "PollenConversion",
                Value = 0.5,
                Op = "Add",
                Params = {
                    Tag = "Flame"
                }
            }, {
                Type = "PollenBonus",
                Value = 1.25,
                Op = "Mul",
                Params = {
                    Tag = "Flame"
                }
            }, {
                Type = "BeeAttackMultiplier",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "DamageReduction",
                Value = 0.35,
                Op = "Add"
            }, {
                Type = "BeeAbilityRate",
                Value = 0.2,
                Op = "Add"
            }, {
                Type = "PlayerAbility",
                Value = 1,
                Op = "Add",
                Params = {
                    Ability = "Ignite",
                    RequiredAccessory = "Fire Mask"
                }
            }, {
                Type = "PlayerAbility",
                Value = 1,
                Op = "Add",
                Params = {
                    Ability = "X-Flame"
                }
            } }
    },
    ["Diamond Mask"] = {
        Cost = 5000000000,
        Description = "Proudly show your extreme wealth to the world. Shine so brightly that others will complain.",
        Slot = "Hat",
        Ingredients = { { "BlueExtract", 250 }, { "Oil", 150 }, { "Glitter", 100 }, { "Diamond", 5 }, { "ComfortingVial", 1 } },
        Buff = { {
                Type = "PollenBonus",
                Value = 1.5,
                Op = "Mul",
                Params = {
                    Color = "Blue"
                }
            }, {
                Type = "PollenConversion",
                Value = 0.15,
                Op = "Add",
                Params = {
                    Color = "Blue"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 3,
                Op = "Mul"
            }, {
                Type = "PollenBonus",
                Value = 1.5,
                Op = "Mul",
                Params = {
                    Tag = "Bubble"
                }
            }, {
                Type = "DamageReduction",
                Value = 0.35,
                Op = "Add",
                Transient = false
            }, {
                Type = "BeeAbilityRate",
                Value = 0.2,
                Op = "Add"
            }, {
                Type = "PlayerAbility",
                Value = 1,
                Op = "Add",
                Params = {
                    Ability = "Bubble Bombs",
                    RequiredAccessory = "Bubble Mask"
                }
            }, {
                Type = "PlayerAbility",
                Value = 1,
                Op = "Add",
                Params = {
                    Ability = "Diamond Drain"
                }
            } }
    },
    ["Gummy Mask"] = {
        Cost = 5000000000,
        Description = "The official mask of a Gummy Soldier.",
        Slot = "Hat",
        Ingredients = { { "Glue", 250 }, { "Enzymes", 100 }, { "Oil", 100 }, { "Glitter", 100 }, { "SatisfyingVial", 1 } },
        Buff = { {
                Type = "GooAmount",
                Value = 0.75,
                Op = "Add"
            }, {
                Type = "GooConversion",
                Value = 0.1,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 1.25,
                Op = "Mul",
                Params = {
                    Color = "White"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.25,
                Op = "Add",
                Transient = false
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 1.5,
                Op = "Mul"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 1.5,
                Op = "Mul",
                Params = {
                    Color = "White"
                }
            }, {
                Type = "DamageReduction",
                Value = 0.3,
                Op = "Add"
            }, {
                Type = "BeeAbilityRate",
                Value = 0.2,
                Op = "Add"
            }, {
                Type = "PlayerAbility",
                Value = 1,
                Op = "Add",
                Params = {
                    Ability = "Coin Scatter",
                    RequiredAccessory = "Honey Mask"
                }
            }, {
                Type = "PlayerAbility",
                Value = 1,
                Op = "Add",
                Params = {
                    Ability = "Gummy Morph"
                }
            } }
    },
    ["Honey Mask"] = {
        Cost = 100000000,
        Description = "This handsome mask is guaranteed to bring satisfaction into your life.",
        Slot = "Hat",
        Ingredients = { { "Treat", 9999 }, { "Oil", 50 }, { "Enzymes", 25 }, { "Gold", 5 } },
        Buff = { {
                Type = "PollenBonus",
                Value = 0.25,
                Op = "Add",
                Transient = false
            }, {
                Type = "PollenBonus",
                Value = 0.25,
                Op = "Add",
                Transient = false,
                Params = {
                    Tag = "Bee Gather"
                }
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 1.25,
                Op = "Mul"
            }, {
                Type = "HoneyFromTokens",
                Value = 0.5,
                Op = "Add"
            }, {
                Type = "BaseConversionRate",
                Value = 80,
                Op = "Add",
                Transient = false
            }, {
                Type = "DamageReduction",
                Value = 0.3,
                Op = "Add",
                Transient = false
            }, {
                Type = "BeeAbilityRate",
                Value = 0.15,
                Op = "Add",
                Transient = false
            }, {
                Type = "PlayerAbility",
                Value = 1,
                Op = "Add",
                Params = {
                    Ability = "Coin Scatter"
                }
            } }
    },
    ["Bubble Mask"] = {
        Cost = 100000000,
        Description = "Harness the power of the sea to enhance your Blue pollen gathering.",
        Slot = "Hat",
        Ingredients = { { "Blueberry", 500 }, { "BlueExtract", 50 }, { "Oil", 25 }, { "Glitter", 15 } },
        Buff = { {
                Type = "PollenBonus",
                Value = 1.5,
                Op = "Mul",
                Params = {
                    Color = "Blue"
                }
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 1.5,
                Op = "Mul"
            }, {
                Type = "ContainerSpaceMultiplier",
                Color = "Blue",
                Value = 1.25,
                Op = "Mul",
                Params = {
                    Color = "Blue"
                }
            }, {
                Type = "PollenBonus",
                Value = 1.25,
                Op = "Mul",
                Params = {
                    Tag = "Bubble"
                }
            }, {
                Type = "DamageReduction",
                Value = 0.3,
                Op = "Add",
                Transient = false
            }, {
                Type = "BeeAbilityRate",
                Value = 0.15,
                Op = "Add",
                Transient = false
            }, {
                Type = "PlayerAbility",
                Value = 1,
                Op = "Add",
                Params = {
                    Ability = "Bubble Bombs"
                }
            } }
    },
    ["Fire Mask"] = {
        Cost = 100000000,
        Description = "Ignite your mind to enhance your Red bees.",
        Slot = "Hat",
        Ingredients = { { "Strawberry", 500 }, { "RedExtract", 50 }, { "Enzymes", 25 }, { "Glue", 15 } },
        Buff = { {
                Type = "PollenBonus",
                Value = 1.5,
                Op = "Mul",
                Params = {
                    Color = "Red"
                }
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 1.5,
                Op = "Mul"
            }, {
                Type = "PollenConversion",
                Value = 0.15,
                Op = "Add",
                Params = {
                    Color = "Red"
                }
            }, {
                Type = "PollenConversion",
                Value = 0.5,
                Op = "Add",
                Params = {
                    Tag = "Flame"
                }
            }, {
                Type = "BeeAttackMultiplier",
                Value = 0.15,
                Op = "Add"
            }, {
                Type = "DamageReduction",
                Value = 0.35,
                Op = "Add",
                Transient = false
            }, {
                Type = "BeeAbilityRate",
                Value = 0.15,
                Op = "Add",
                Transient = false
            }, {
                Type = "PlayerAbility",
                Value = 1,
                Op = "Add",
                Params = {
                    Ability = "Ignite"
                }
            } }
    },
    ["Brave Guard"] = {
        Cost = 300000,
        Description = "A right shoulder pad crafted by a Brave Bee.",
        Slot = "Right Shoulder",
        Buff = { {
                Type = "ContainerSpace",
                Value = 15000,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.05,
                Op = "Add",
                Params = {
                    Color = "White"
                }
            }, {
                Type = "BeeAttack",
                Value = 1,
                Op = "Add",
                Params = {
                    Color = "Colorless"
                }
            } },
        Ingredients = { { "Stinger", 3 } }
    },
    ["Hasty Guard"] = {
        Cost = 300000,
        Description = "A right shoulder pad crafted by a Hasty Bee.",
        Slot = "Right Shoulder",
        Buff = { {
                Type = "ContainerSpace",
                Value = 15000,
                Op = "Add"
            }, {
                Type = "BeeMovespeedMultiplier",
                Value = 0.01,
                Op = "Add"
            }, {
                Type = "PlayerMovespeed",
                Value = 1.1,
                Op = "Mul"
            } },
        Ingredients = { { "MoonCharm", 5 } }
    },
    ["Bomber Guard"] = {
        Cost = 300000,
        Description = "A left shoulder pad crafted by a Bomber Bee.",
        Slot = "Left Shoulder",
        Buff = { {
                Type = "ContainerSpace",
                Value = 15000,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.05,
                Op = "Add",
                Params = {
                    Color = "White"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.15,
                Op = "Add",
                Params = {
                    Tag = "Bomb"
                }
            } },
        Ingredients = { { "SunflowerSeed", 25 } }
    },
    ["Looker Guard"] = {
        Cost = 300000,
        Description = "A left shoulder pad crafted by a Looker Bee.",
        Slot = "Left Shoulder",
        Buff = { {
                Type = "ContainerSpace",
                Value = 15000,
                Op = "Add"
            }, {
                Type = "CriticalChance",
                Value = 0.01,
                Op = "Add"
            }, {
                Type = "CriticalPower",
                Value = 0.25,
                Op = "Add"
            } },
        Ingredients = { { "SunflowerSeed", 25 } }
    },
    ["Blue Guard"] = {
        Cost = 1000000,
        Description = "A durable pad worn on the right shoulder of Blue Beekeepers.",
        Slot = "Right Shoulder",
        Buff = { {
                Type = "ContainerSpace",
                Value = 25000,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.15,
                Op = "Add",
                Params = {
                    Color = "Blue"
                }
            }, {
                Type = "DamageReduction",
                Value = 0.05,
                Op = "Add"
            }, {
                Type = "BeeAttack",
                Value = 1,
                Op = "Add",
                Params = {
                    Color = "Blue"
                }
            } },
        Ingredients = { { "Blueberry", 50 }, { "RoyalJelly", 1 }, { "MoonCharm", 3 } }
    },
    ["Elite Blue Guard"] = {
        Cost = 5000000,
        Description = "A Blue Guard reserved for the most dedicated Blue Beekeepers.",
        Slot = "Right Shoulder",
        Buff = { {
                Type = "ContainerSpace",
                Value = 75000,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Color = "Blue"
                }
            }, {
                Type = "DamageReduction",
                Value = 0.07,
                Op = "Add"
            }, {
                Type = "CriticalPower",
                Value = 0.5,
                Op = "Add"
            }, {
                Type = "BeeAttack",
                Value = 1,
                Op = "Add",
                Params = {
                    Color = "Blue"
                }
            } },
        Ingredients = { { "BlueExtract", 3 }, { "Blueberry", 50 }, { "RoyalJelly", 5 }, { "MoonCharm", 15 } }
    },
    ["Bucko Guard"] = {
        Cost = 30000000,
        Description = "A piece of armor forged by the leader of the Blue Bees!",
        Slot = "Right Shoulder",
        Buff = { {
                Type = "ContainerSpace",
                Value = 150000,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.35,
                Op = "Add",
                Params = {
                    Color = "Blue"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.1,
                Op = "Add",
                Params = {
                    Tag = "Blue Bomb"
                }
            }, {
                Type = "DamageReduction",
                Value = 0.1,
                Op = "Add"
            }, {
                Type = "CriticalPower",
                Value = 0.75,
                Op = "Add"
            }, {
                Type = "BeeAttack",
                Value = 2,
                Op = "Add",
                Params = {
                    Color = "Blue"
                }
            } },
        Ingredients = { { "BlueExtract", 10 }, { "Blueberry", 100 }, { "Glue", 5 }, { "MoonCharm", 75 } }
    },
    ["Cobalt Guard"] = {
        Cost = 200000000,
        Description = "A guard bestowed with the heroic power of Cobalt Bee - Defender of the Blue Bees.",
        Slot = "Right Shoulder",
        Ingredients = { { "BlueExtract", 100 }, { "Stinger", 100 }, { "Enzymes", 50 }, { "Glitter", 25 } },
        Buff = { {
                Type = "ContainerSpace",
                Value = 250000,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.5,
                Op = "Add",
                Params = {
                    Color = "Blue"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.2,
                Op = "Add",
                Params = {
                    Tag = "Blue Bomb"
                }
            }, {
                Type = "DamageReduction",
                Value = 0.1,
                Op = "Add"
            }, {
                Type = "CriticalPower",
                Value = 1,
                Op = "Add"
            }, {
                Type = "BeeAttack",
                Value = 3,
                Op = "Add",
                Params = {
                    Color = "Blue"
                }
            }, {
                Type = "PlayerAbility",
                Value = 1,
                Op = "Add",
                Params = {
                    Ability = "Haste Pulser"
                }
            } }
    },
    ["Red Guard"] = {
        Cost = 750000,
        Description = "A durable pad worn on the left shoulder of Red Beekeepers.",
        Slot = "Left Shoulder",
        Buff = { {
                Type = "ContainerSpace",
                Value = 25000,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.15,
                Op = "Add",
                Params = {
                    Color = "Red"
                }
            }, {
                Type = "DamageReduction",
                Value = 0.05,
                Op = "Add"
            }, {
                Type = "BeeAttack",
                Value = 1,
                Op = "Add",
                Params = {
                    Color = "Red"
                }
            } },
        Ingredients = { { "Strawberry", 50 }, { "RoyalJelly", 1 }, { "Stinger", 1 } }
    },
    ["Elite Red Guard"] = {
        Cost = 5000000,
        Description = "A Red Guard reserved for the most dedicated Red Beekeepers.",
        Slot = "Left Shoulder",
        Buff = { {
                Type = "ContainerSpace",
                Value = 75000,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Color = "Red"
                }
            }, {
                Type = "DamageReduction",
                Value = 0.07,
                Op = "Add"
            }, {
                Type = "CriticalChance",
                Value = 0.05,
                Op = "Add"
            }, {
                Type = "BeeAttack",
                Value = 1,
                Op = "Add",
                Params = {
                    Color = "Red"
                }
            } },
        Ingredients = { { "RedExtract", 3 }, { "Strawberry", 50 }, { "RoyalJelly", 5 }, { "Stinger", 5 } }
    },
    ["Riley Guard"] = {
        Cost = 30000000,
        Description = "A piece of armor forged by the leader of the Red Bees!",
        Slot = "Left Shoulder",
        Buff = { {
                Type = "ContainerSpace",
                Value = 150000,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.35,
                Op = "Add",
                Params = {
                    Color = "Red"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.1,
                Op = "Add",
                Params = {
                    Tag = "Red Bomb"
                }
            }, {
                Type = "DamageReduction",
                Value = 0.1,
                Op = "Add"
            }, {
                Type = "CriticalChance",
                Value = 0.08,
                Op = "Add"
            }, {
                Type = "BeeAttack",
                Value = 2,
                Op = "Add",
                Params = {
                    Color = "Red"
                }
            } },
        Ingredients = { { "RedExtract", 10 }, { "Strawberry", 100 }, { "Glue", 5 }, { "Stinger", 25 } }
    },
    ["Crimson Guard"] = {
        Cost = 200000000,
        Description = "A guard bestowed with the heroic power of Crimson Bee - Defender of the Red Bees.",
        Slot = "Left Shoulder",
        Ingredients = { { "RedExtract", 100 }, { "Stinger", 100 }, { "Oil", 50 }, { "Glitter", 25 } },
        Buff = { {
                Type = "ContainerSpace",
                Value = 250000,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.5,
                Op = "Add",
                Params = {
                    Color = "Red"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.2,
                Op = "Add",
                Params = {
                    Tag = "Red Bomb"
                }
            }, {
                Type = "DamageReduction",
                Value = 0.1,
                Op = "Add"
            }, {
                Type = "CriticalChance",
                Value = 0.1,
                Op = "Add"
            }, {
                Type = "BeeAttack",
                Value = 3,
                Op = "Add",
                Params = {
                    Color = "Red"
                }
            }, {
                Type = "PlayerAbility",
                Value = 1,
                Op = "Add",
                Params = {
                    Ability = "Focus Pulser"
                }
            } }
    },
    ["Belt Pocket"] = {
        Cost = 14000,
        Description = "Attaches to your waist to expand the size of your container.",
        Slot = "Belt",
        Buff = { {
                Type = "ContainerSpace",
                Value = 5000,
                Op = "Add"
            }, {
                Type = "BaseConversionRate",
                Value = 10,
                Op = "Add",
                Transient = false
            }, {
                Type = "Luck",
                Value = 0.25,
                Op = "Add",
                Transient = false
            } },
        Ingredients = { { "SunflowerSeed", 10 } }
    },
    ["Belt Bag"] = {
        Cost = 440000,
        Description = "A convenient pouch designed for easy access.",
        Slot = "Belt",
        Buff = { {
                Type = "ContainerSpace",
                Value = 25000,
                Op = "Add"
            }, {
                Type = "BaseConversionRate",
                Value = 20,
                Op = "Add",
                Transient = false
            }, {
                Type = "Luck",
                Value = 0.5,
                Op = "Add",
                Transient = false
            } },
        Ingredients = { { "Pineapple", 50 }, { "SunflowerSeed", 50 }, { "Stinger", 3 } }
    },
    ["Mondo Belt Bag"] = {
        Cost = 12400000,
        Description = "A highly-embelished Belt Bag imported from a far away land.",
        Slot = "Belt",
        Buff = { {
                Type = "ContainerSpace",
                Value = 100000,
                Op = "Add"
            }, {
                Type = "BaseConversionRate",
                Value = 50,
                Op = "Add",
                Transient = false
            }, {
                Type = "Luck",
                Value = 0.75,
                Op = "Add",
                Transient = false
            }, {
                Type = "PollenBonus",
                Value = 0.1,
                Op = "Add",
                Params = {
                    Tag = "Buzz Bomb"
                }
            }, {
                Type = "BeeAttack",
                Value = 1,
                Op = "Add",
                Params = {
                    Color = "Colorless"
                }
            } },
        Ingredients = { { "SoftWax", 1 }, { "Pineapple", 150 }, { "SunflowerSeed", 150 }, { "Stinger", 10 } }
    },
    ["Honeycomb Belt"] = {
        Cost = 75000000,
        Description = "A luxurious faux honeycomb you can wear as a belt to greatly enhance your pollen capacity.",
        Slot = "Belt",
        Buff = { {
                Type = "ContainerSpace",
                Value = 150000,
                Op = "Add"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "BaseConversionRate",
                Value = 75,
                Op = "Add",
                Transient = false
            }, {
                Type = "Luck",
                Value = 1,
                Op = "Add",
                Transient = false
            }, {
                Type = "PollenBonus",
                Value = 0.2,
                Op = "Add",
                Params = {
                    Tag = "Buzz Bomb"
                }
            }, {
                Type = "HoneyFromTokens",
                Value = 0.5,
                Op = "Add"
            }, {
                Type = "BeeAttack",
                Value = 1,
                Op = "Add",
                Params = {
                    Color = "Colorless"
                }
            } },
        Ingredients = { { "Enzymes", 50 }, { "Glue", 50 }, { "Oil", 25 } }
    },
    ["Petal Belt"] = {
        Cost = 15000000000,
        Description = "Drape these petals about your waist to harness unlimited flower power.",
        Slot = "Belt",
        Buff = { {
                Type = "ContainerSpace",
                Value = 250000,
                Op = "Add"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.5,
                Op = "Add"
            }, {
                Type = "BaseConversionRate",
                Value = 100,
                Op = "Add",
                Transient = false
            }, {
                Type = "Luck",
                Value = 1.01,
                Op = "Add",
                Transient = false
            }, {
                Type = "HoneyFromTokens",
                Value = 0.75,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.3,
                Op = "Add",
                Params = {
                    Tag = "Buzz Bomb"
                }
            }, {
                Type = "BeeAttack",
                Value = 1,
                Op = "Add",
                Params = {
                    Color = "Colorless"
                }
            }, {
                Type = "PlayerAbility",
                Value = 1,
                Op = "Add",
                Params = {
                    Ability = "Petal Storm"
                }
            } },
        Ingredients = { { "SpiritPetal", 1 }, { "StarJelly", 25 }, { "Glitter", 50 }, { "Glue", 100 } }
    },
    ["Coconut Belt"] = {
        Cost = 7500000000000,
        Description = "This cumberbund creates Combo Coconuts that can be juggled for massive boosts!",
        Slot = "Belt",
        Buff = { {
                Type = "ContainerSpace",
                Value = 350000,
                Op = "Add"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 0.75,
                Op = "Add"
            }, {
                Type = "BaseConversionRate",
                Value = 120,
                Op = "Add",
                Transient = false
            }, {
                Type = "Luck",
                Value = 1.02,
                Op = "Add",
                Transient = false
            }, {
                Type = "HoneyFromTokens",
                Value = 1,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 1.1,
                Op = "Mul",
                Params = {
                    Zone = "Coconut Field"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.1,
                Op = "Add",
                Params = {
                    Tag = "Gifted Bee"
                }
            }, {
                Type = "BeeAttack",
                Value = 1,
                Op = "Add"
            }, {
                Type = "PlayerAbility",
                Value = 1,
                Op = "Add",
                Params = {
                    Ability = "Petal Storm",
                    RequiredAccessory = "Petal Belt"
                }
            }, {
                Type = "PlayerAbility",
                Value = 1,
                Op = "Add",
                Params = {
                    Ability = "Combo Coconuts"
                }
            } },
        Ingredients = { { "Coconut", 500 }, { "TropicalDrink", 1500 }, { "PurplePotion", 200 }, { "HardWax", 200 }, { "RefreshingVial", 3 }, { "Turpentine", 3 } }
    },
    ["Basic Boots"] = {
        Cost = 4400,
        Description = "Collect pollen as you walk through flowers!",
        Slot = "Boots",
        Buff = { {
                Type = "PlayerMovespeed",
                Value = 4,
                Op = "Add"
            }, {
                Type = "MovementCollection",
                Value = 2,
                Op = "Add"
            } },
        Ingredients = { { "SunflowerSeed", 3 }, { "Blueberry", 3 } }
    },
    ["Hiking Boots"] = {
        Cost = 2200000,
        Description = "A durable pair of boots helpful for traversing the mountain.",
        Slot = "Boots",
        Buff = { {
                Type = "BeeAttack",
                Value = 1,
                Op = "Add"
            }, {
                Type = "PlayerMovespeed",
                Value = 5,
                Op = "Add"
            }, {
                Type = "JumpPower",
                Value = 10,
                Op = "Add"
            }, {
                Type = "MovementCollection",
                Value = 6,
                Op = "Add"
            } },
        Ingredients = { { "Blueberry", 50 }, { "Strawberry", 50 } }
    },
    ["Beekeeper\'s Boots"] = {
        Cost = 15000000,
        Description = "Practical and stylish boots that aid in the beekeeping process.",
        Slot = "Boots",
        Buff = { {
                Type = "PollenBonus",
                Value = 0.25,
                Op = "Add",
                Transient = false,
                Params = {
                    Tag = "Bee Gather"
                }
            }, {
                Type = "BeeAttack",
                Value = 1,
                Op = "Add"
            }, {
                Type = "PlayerMovespeed",
                Value = 6,
                Op = "Add"
            }, {
                Type = "JumpPower",
                Value = 20,
                Op = "Add"
            }, {
                Type = "MovementCollection",
                Value = 10,
                Op = "Add"
            } },
        Ingredients = { { "Oil", 5 }, { "BlueExtract", 3 }, { "RedExtract", 3 } }
    },
    ["Coconut Clogs"] = {
        Cost = 10000000000,
        Description = "Kick around Coconuts with this pair of clunky kicks for a surge of speed.",
        Slot = "Boots",
        Buff = { {
                Type = "PollenBonus",
                Value = 0.15,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 1.15,
                Op = "Mul",
                Params = {
                    Zone = "Coconut Field"
                }
            }, {
                Type = "HoneyFromTokens",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "BeeAttack",
                Value = 2,
                Op = "Add"
            }, {
                Type = "PlayerMovespeed",
                Value = 7,
                Op = "Add"
            }, {
                Type = "JumpPower",
                Value = 22,
                Op = "Add"
            }, {
                Type = "MovementCollection",
                Value = 14,
                Op = "Add"
            }, {
                Type = "PlayerAbility",
                Value = 1,
                Op = "Add",
                Params = {
                    Ability = "Coconut Haste"
                }
            } },
        Ingredients = { { "Coconut", 150 }, { "TropicalDrink", 50 }, { "Glue", 100 }, { "Oil", 100 }, { "RefreshingVial", 1 } }
    },
    ["Gummy Boots"] = {
        Cost = 100000000000,
        Description = "Squishy boots that leave a trail of Goo wherever you go.",
        Slot = "Boots",
        Buff = { {
                Type = "GooAmount",
                Value = 0.25,
                Op = "Add",
                Transient = false
            }, {
                Type = "PollenBonus",
                Value = 0.2,
                Op = "Add"
            }, {
                Type = "HoneyFromTokens",
                Value = 0.5,
                Op = "Add",
                Transient = false
            }, {
                Type = "BeeAttack",
                Value = 3,
                Op = "Add"
            }, {
                Type = "PlayerMovespeed",
                Value = 9,
                Op = "Add"
            }, {
                Type = "JumpPower",
                Value = 22,
                Op = "Add"
            }, {
                Type = "MovementCollection",
                Value = 16,
                Op = "Add"
            }, {
                Type = "PlayerAbility",
                Value = 1,
                Op = "Add",
                RequiredAccessory = "Coconut Clogs",
                Params = {
                    Ability = "Coconut Haste"
                }
            }, {
                Type = "MovementGoo",
                Value = 1,
                Op = "Add"
            } },
        Ingredients = { { "Glue", 500 }, { "RedExtract", 250 }, { "BlueExtract", 250 }, { "Glitter", 250 }, { "SatisfyingVial", 1 }, { "MotivatingVial", 1 } }
    },
    Pouch = {
        Cost = 0,
        Description = "A small bag.",
        Slot = "Container",
        Buff = { {
                Type = "ContainerSpace",
                Value = 200,
                Op = "Add"
            } }
    },
    Jar = {
        Cost = 650,
        Description = "A durable plastic jar. Holds over twice as much as the Pouch!",
        Slot = "Container",
        Buff = { {
                Type = "ContainerSpace",
                Value = 750,
                Op = "Add"
            } }
    },
    Backpack = {
        Cost = 5500,
        Description = "A heavy-duty backpack.",
        Slot = "Container",
        Buff = { {
                Type = "ContainerSpace",
                Value = 3500,
                Op = "Add"
            } }
    },
    Canister = {
        Cost = 22000,
        Description = "A high-tech container that improves conversion speed.",
        Slot = "Container",
        Buff = { {
                Type = "ContainerSpace",
                Value = 10000,
                Op = "Add"
            }, {
                Type = "BaseProductionRate",
                Value = 0.3,
                Op = "Add"
            } }
    },
    ["Mega-Jug"] = {
        Cost = 50000,
        Description = "A humongous jug!",
        Slot = "Container",
        Buff = { {
                Type = "ContainerSpace",
                Value = 25000,
                Op = "Add"
            }, {
                Type = "BaseProductionRate",
                Value = 0.4,
                Op = "Add"
            } }
    },
    Compressor = {
        Cost = 160000,
        Description = "A machine which packs pollen to increase space.",
        Slot = "Container",
        Buff = { {
                Type = "ContainerSpace",
                Value = 50000,
                Op = "Add"
            }, {
                Type = "BaseProductionRate",
                Value = 0.55,
                Op = "Add"
            } }
    },
    ["Elite Barrel"] = {
        Cost = 650000,
        Description = "The worlds most advanced barrel. Increases pollen from certain fields.",
        Slot = "Container",
        Buff = { {
                Type = "ContainerSpace",
                Value = 125000,
                Op = "Add"
            }, {
                Type = "BaseProductionRate",
                Value = 0.7,
                Op = "Add"
            } }
    },
    ["Port-O-Hive"] = {
        Cost = 1250000,
        Description = "A miniature hive you can wear on your back! Instantly converts some pollen to honey.",
        Slot = "Container",
        Buff = { {
                Type = "ContainerSpace",
                Value = 250000,
                Op = "Add"
            }, {
                Type = "BaseProductionRate",
                Value = 1,
                Op = "Add"
            }, {
                Type = "PollenConversion",
                Value = 0.05,
                Op = "Add"
            } }
    },
    ["Red Port-O-Hive"] = {
        Cost = 12500000,
        Description = "A Port-O-Hive dipped in shiney red paint.",
        Slot = "Container",
        Ingredients = { { "RedExtract", 2 }, { "SoftWax", 2 } },
        Buff = { {
                Type = "ContainerSpace",
                Value = 400000,
                Op = "Add"
            }, {
                Type = "BaseProductionRate",
                Value = 1.5,
                Op = "Add"
            }, {
                Type = "BaseProductionRate",
                Value = 0.1,
                Op = "Add",
                Params = {
                    Color = "Red"
                }
            }, {
                Type = "PollenConversion",
                Value = 0.1,
                Op = "Add",
                Params = {
                    Color = "Red"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.1,
                Op = "Add",
                Params = {
                    Color = "Red"
                }
            } }
    },
    ["Blue Port-O-Hive"] = {
        Cost = 12500000,
        Description = "A Port-O-Hive dipped in shiney blue paint.",
        Slot = "Container",
        Ingredients = { { "BlueExtract", 2 }, { "SoftWax", 2 } },
        Buff = { {
                Type = "ContainerSpace",
                Value = 400000,
                Op = "Add"
            }, {
                Type = "BaseProductionRate",
                Value = 1.5,
                Op = "Add"
            }, {
                Type = "BaseProductionRate",
                Value = 0.1,
                Op = "Add",
                Params = {
                    Color = "Blue"
                }
            }, {
                Type = "PollenConversion",
                Value = 0.1,
                Op = "Add",
                Params = {
                    Color = "Blue"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.1,
                Op = "Add",
                Params = {
                    Color = "Blue"
                }
            } }
    },
    ["Porcelain Port-O-Hive"] = {
        Cost = 250000000,
        Description = "A rare and precious Port-O-Hive that boosts white pollen.",
        Slot = "Container",
        Buff = { {
                Type = "ContainerSpace",
                Value = 600000,
                Op = "Add"
            }, {
                Type = "BaseProductionRate",
                Value = 2.5,
                Op = "Add"
            }, {
                Type = "ConversionAtHive",
                Value = 1.25,
                Op = "Mul"
            }, {
                Type = "PollenConversion",
                Value = 0.1,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.5,
                Op = "Add",
                Params = {
                    Color = "White"
                }
            } },
        Ingredients = { { "Glitter", 3 }, { "SoftWax", 3 }, { "MoonCharm", 10 } }
    },
    ["Coconut Canister"] = {
        Cost = 25000000000,
        Description = "A back-mounted coconut that protects you during emergencies.",
        Slot = "Container",
        Ingredients = { { "Coconut", 250 }, { "TropicalDrink", 150 }, { "RedExtract", 150 }, { "BlueExtract", 150 }, { "RefreshingVial", 2 } },
        Buff = { {
                Type = "ContainerSpace",
                Value = 1000000,
                Op = "Add"
            }, {
                Type = "ContainerSpaceMultiplier",
                Value = 1.25,
                Op = "Mul",
                Params = {
                    Zone = "Coconut Field"
                }
            }, {
                Type = "BaseProductionRate",
                Value = 4,
                Op = "Add"
            }, {
                Type = "ConversionAtHive",
                Value = 1.5,
                Op = "Mul"
            }, {
                Type = "PollenConversion",
                Value = 0.1,
                Op = "Add"
            }, {
                Type = "PollenConversion",
                Value = 0.1,
                Op = "Add",
                Params = {
                    Color = "White"
                }
            }, {
                Type = "PollenBonus",
                Value = 1,
                Op = "Add",
                Params = {
                    Color = "White"
                }
            }, {
                Type = "PlayerAbility",
                Value = 1,
                Op = "Add",
                Params = {
                    Ability = "Inspire Coconuts"
                }
            }, {
                Type = "PlayerAbility",
                Value = 1,
                Op = "Add",
                Params = {
                    Ability = "Emergency Coconut Shield"
                }
            } }
    }
};

local function unanchor(p7) -- Line: 1458
    -- upvalues: unanchor (copy)
    if p7:IsA("BasePart") then
        p7.CanCollide = false;
        p7.Anchored = false;
        p7.Massless = true;
    end;

    for _, child in ipairs(p7:GetChildren()) do
        unanchor(child);
    end;
end;

local Welder = require(game.ReplicatedStorage.Welder);

local function prepModel(p8) -- Line: 1474
    -- upvalues: unanchor (copy), Welder (copy)
    unanchor(p8);
    Welder(p8);
    p8.DescendantAdded:Connect(unanchor);
    p8.DescendantRemoving:Connect(unanchor);
end;

for i, v in pairs(u6) do
    v.Name = i;
    local v9, u10;

    if v.Buff then
        if typeof(v.Buff) == "function" then
            if not v.MaxLevel then
                v.MaxLevel = 10;
            end;

            v.LevelToBuffs = {};
            v9 = i;
            u10 = v;

            for i2 = 1, v.MaxLevel do
                local v11 = u10.Buff(i2);
                local v12 = u10.Name .. " (Lvl " .. i2 .. ")";
                Buffs.AddType({
                    Stack = "Refresh",
                    DisplayPermanent = true,
                    Mute = true,
                    Transient = true,
                    Equip = true,
                    BackgroundTransparency = 1,
                    Name = v12,
                    VisualCount = i2,
                    Color = Color3.fromRGB(255, 241, 128),
                    Mods = v11,
                    Hidden = u10.BuffHidden
                });
                u10.LevelToBuffs[i2] = {
                    { v12, 1 }
                };
                local _ = i2;
            end;
        else
            v9 = i;
            u10 = v;

            for _, v2 in ipairs(v.Buff) do
                v2.Transient = true;
            end;

            Buffs.AddType({
                Stack = "Refresh",
                Mute = true,
                Transient = true,
                DisplayPermanent = true,
                Equip = true,
                BackgroundTransparency = 1,
                Name = u10.Name,
                Hidden = u10.Slot == "Container" and true or u10.BuffHidden,
                Color = Color3.fromRGB(255, 241, 128),
                Mods = u10.Buff
            });

            if not u10.Buffs then
                u10.Buffs = {};
            end;

            table.insert(u10.Buffs, { u10.Name, 1 });
        end;
    else
        u10 = v;
        v9 = i;
    end;

    local v13 = script:FindFirstChild(v9);

    if not v13 then
        error("no model defined for accessory " .. v9);
    end;

    if v13:IsA("Folder") then
        local Children = v13:GetChildren();

        for _, v2 in ipairs(Children) do
            unanchor(v2);
            Welder(v2);
            v2.DescendantAdded:Connect(unanchor);
            v2.DescendantRemoving:Connect(unanchor);
        end;

        u10.Models = Children;
    else
        unanchor(v13);
        Welder(v13);
        v13.DescendantAdded:Connect(unanchor);
        v13.DescendantRemoving:Connect(unanchor);
        u10.Model = v13;

        if u10.Slot == "Container" then
            script.UpdateMeter:Clone().Parent = v13;
            local BoolValue = Instance.new("BoolValue");
            BoolValue.Name = "NoMorph";
            BoolValue.Value = true;
            BoolValue.Parent = v13;
        end;
    end;

    u10.Description = u10.Description .. "\n\n[" .. u10.Slot .. "]";
    local v14 = u10.Buffs or u10.LevelToBuffs[1];

    if #v14 == 1 then
        local v15 = v14[1][1];
        local Desc = Buffs.GetDesc(v15, nil, true);

        if not Desc then
            error("no desc for " .. v15);
        end;

        u10.Description = u10.Description .. Desc;
    end;

    if u10.UpgradeQuestTasks then
        for i2 = 1, (u10.MaxLevel or 10) - 1 do
            local v16 = u10.UpgradeQuestTasks(i2);
            require(game.ReplicatedStorage.Quests):Create({
                Name = "Upgrade: " .. u10.Name .. " (Lvl " .. i2 + 1 .. ")",
                Tasks = v16,
                Rewards = {},

                OnComplete = function(p17) -- Line: 1639, Name: OnComplete
                    -- upvalues: u10 (copy)
                    local AccessoryTools = require(game.ServerStorage.AccessoryTools);
                    local v18 = AccessoryTools.GetLevel(p17, u10.Name) + 1;
                    AccessoryTools.SetLevel(p17, u10.Name, v18);
                end
            });
            local _ = i2;
        end;
    end;
end;

function u2.Exists(p19) -- Line: 1662
    -- upvalues: u6 (copy)
    return u6[p19] ~= nil;
end;

function u2.Get(p20) -- Line: 1666
    -- upvalues: u6 (copy)
    return u6[p20];
end;

function u2.GetTypes() -- Line: 1670
    -- upvalues: u6 (copy)
    return u6;
end;

function u2.GetStat(p21, p22) -- Line: 1674
    -- upvalues: u2 (copy)
    local v23 = u2.Get(p21);

    if v23 then
        return v23[p22];
    end;

    return nil;
end;

function u2.Make(p24) -- Line: 1682
    -- upvalues: u6 (copy)
    local v25 = u6[p24];

    if not v25 then
        return nil;
    end;

    if not v25.Models then
        return v25.Model:Clone();
    end;

    local v26 = {};

    for _, v in ipairs(v25.Models) do
        table.insert(v26, v:Clone());
    end;

    return v26, true;
end;

return u2;