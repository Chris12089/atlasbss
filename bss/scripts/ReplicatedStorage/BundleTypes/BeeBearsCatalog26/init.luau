-- Decompiled with Potassium's decompiler.

local v1 = {};
local Value = game.ReplicatedStorage.Xmas2026Deadline.Value;
local StickerTypes = require(game.ReplicatedStorage.Stickers.StickerTypes);
v1["Xmas Present 26"] = {
    Tag = "XM26_P",
    DisplayName = "Present",
    Desc = "A festively wrapped gift. Exchange it with an NPC for prizes!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.PresentIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "Present",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 250
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 10
        } }
};
v1["Xmas Moondust Bundle 26"] = {
    Tag = "XM26_MdB",
    DisplayName = "Moondust Bundle",
    IconBundle = "BBC26-MoondustBundle",
    Desc = "1 Glitter, 10 Moon Charms, 1 Royal Jelly.",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.GlitterIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "Glitter",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "MoonCharm",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 25
        } }
};
v1["Xmas Gumdrops Bundle 26"] = {
    Tag = "XM26_GdB",
    DisplayName = "Sticky Bundle",
    IconBundle = "BBC26-GumdropsBundle",
    Desc = "1 Marshmallow Bee (Candy), 3 Glues, 5 Royal Jellies, 200 Gumdrops",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.GumdropsIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "Glue",
            Amount = 3,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "MarshmallowBee",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 5,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Gumdrops",
            Amount = 200,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 100
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 4
        } }
};
v1["Xmas Red Balloon Bundle 26"] = {
    Tag = "XM26_RBlB",
    DisplayName = "Red Balloon Bundle",
    IconBundle = "BBC26-RedBalloonBundle",
    Desc = "3 Red Balloons, 10 Red Extracts, 100 Strawberries, 1 Rascal Bee Jelly",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.RedBalloonIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "RedBalloon",
            Amount = 3,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "RedExtract",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Strawberry",
            Amount = 100,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "RascalBeeJelly",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 5
        } }
};
v1["Xmas Slot Swappers 26"] = {
    Tag = "XM26_SlSw",
    DisplayName = "Slot Swappers",
    Desc = "3 Slot Swappers. Used to swap the position of 2 bees in the hive.",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes["Slot-SwapperIcon"].Texture,
    Packs = { {
            Category = "Eggs",
            Type = "Slot-Swapper",
            Amount = 3,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 33
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 3
        } }
};
v1["Xmas Season\'s Assortment 26"] = {
    Tag = "XM26_SnAs",
    DisplayName = "Season\'s Assortment",
    IconBundle = "BBC26-SeasonsAssortment",
    Desc = "5 Oils, 5 Enzymes, 5 Hard Waxes, 5 Field Dice, 5 Micro-Converters",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.OilIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "Oil",
            Amount = 5,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Enzymes",
            Amount = 5,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "HardWax",
            Amount = 5,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "FieldDice",
            Amount = 5,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Micro-Converter",
            Amount = 5,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 50
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 5
        } }
};
v1["Xmas Festive Planter 26"] = {
    Tag = "XM26_FsPl",
    DisplayName = "Festive Planter",
    Desc = "Grows in about 4 hours of playtime. Grants many rewards and x3 Nectar!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.FestivePlanterIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "FestivePlanter",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 750
        } }
};
v1["Xmas Drummer Boy Bundle 26"] = {
    Tag = "XM26_DrBB",
    DisplayName = "Drummer Boy Bundle",
    IconBundle = "BBC26-DrummerBoyBundle",
    Desc = "1 Toy Drum, 10 Loaded Dice, 25 Tropical Drinks, 50 Neonberries, 1 Gifted Demo Bee Egg",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Toy Drum"].Texture,
    Packs = { {
            Category = "Beequip",
            Type = "Toy Drum",
            Amount = 1,
            OpenMenu = true,
            Quality = { 0.1, 1, 0.5, 0.7 }
        }, {
            Category = "Eggs",
            Type = "LoadedDice",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "TropicalDrink",
            Amount = 25,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Neonberry",
            Amount = 50,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "GiftedDemoBee",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 1000
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 100
        } }
};
v1["Xmas Beesmas Blooms 26"] = {
    Tag = "XM26_BsBl",
    DisplayName = "Beesmas Blooms",
    Desc = "25 Bloom Shakers. Grows Blooms in the field you\'re standing in, which grant buff-giving Petals.",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.BloomShakerIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "BloomShaker",
            Amount = 25,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 75
        } }
};
v1["Xmas Winter Princess Pack 26"] = {
    Tag = "XM26_WPrP",
    DisplayName = "Winter Princess Pack",
    IconBundle = "BBC26-WinterPrincessPack",
    Desc = "1 Snow Tiara, 1 Nectar Shower Vial, 3 Star Jellies, 3 White Balloons, 1 Diamond Bee Jelly",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Snow Tiara"].Texture,
    Packs = { {
            Category = "Beequip",
            Type = "Snow Tiara",
            Amount = 1,
            OpenMenu = true,
            Quality = { 0.5, 1, 3 }
        }, {
            Category = "Eggs",
            Type = "NectarShowerVial",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "StarJelly",
            Amount = 3,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "WhiteBalloon",
            Amount = 3,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "DiamondBeeJelly",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 3000
        } }
};
v1["Xmas Battlecry Bundle 26"] = {
    Tag = "XM26_BtcB",
    DisplayName = "Battlecry Bundle",
    IconBundle = "BBC26-BattlecryBundle",
    Desc = "1 Toy Horn, 25 Stingers, 5 Ant Passes, 3 Robo Passes, 1 Gifted Rage Bee Egg",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Horn Ornament"].Texture,
    Packs = { {
            Category = "Beequip",
            Type = "Horn Ornament",
            Amount = 1,
            OpenMenu = true,
            Quality = { 0.5, 1, 3 }
        }, {
            Category = "Eggs",
            Type = "Stinger",
            Amount = 25,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "AntPass",
            Amount = 5,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "RoboPass",
            Amount = 3,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "GiftedRageBee",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 25
        } }
};
v1["Xmas Runes of Ruin 26"] = {
    Tag = "XM26_RoR",
    DisplayName = "Runes of Ruin",
    IconBundle = "BBC26-RunesOfRuin",
    Desc = "10 Rune Shards, 10 Caustic Waxes, 10 Atomic Treats, 1 Invigorating Vial, 1 Demon Bee Jelly",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.RuneShardsIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "RuneShards",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "CausticWax",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "AtomicTreat",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "InvigoratingVial",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "DemonBeeJelly",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 200
        } }
};
v1["Xmas Silent Night Bundle 26"] = {
    Tag = "XM26_SlNB",
    DisplayName = "Silent Night Bundle",
    IconBundle = "BBC26-SilentNightBundle",
    Desc = "10 Night Bells, 10 Swirled Waxes, 100 Honeysuckles, 1 Black Balloon, 1 Gifted Exhausted Bee Egg",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.NightBellIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "NightBell",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "SwirledWax",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Honeysuckle",
            Amount = 100,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "BlackBalloon",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "GiftedExhaustedBee",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 7500
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 75
        } }
};
v1["Xmas Beesmas Tree Bundle 26"] = {
    Tag = "XM26_BTrB",
    DisplayName = "Beesmas Tree Bundle",
    IconBundle = "BBC26-BeesmasTreeBundle",
    Desc = "1 Beesmas Tree Hat, 10 Super Smoothies, 10 Glitters, 50 Whirligigs, 50 Neonberries",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Beesmas Tree Hat"].Texture,
    Packs = { {
            Category = "Beequip",
            Type = "Beesmas Tree Hat",
            Amount = 1,
            OpenMenu = true,
            Quality = { 0.5, 1, 3 }
        }, {
            Category = "Eggs",
            Type = "SuperSmoothie",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Glitter",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Whirligig",
            Amount = 50,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Neonberry",
            Amount = 50,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 150
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 150
        } }
};
v1["Xmas Big Boostin\' Bundle 26"] = {
    Tag = "XM26_BgBB",
    DisplayName = "Big Boostin\' Bundle",
    IconBundle = "BBC26-BigBoostinBundle",
    Desc = "5 Marshmallow Bees, 5 White Balloons, 10 Purple Potions, 10 Bloom Shakers, 10 Glitters",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.MarshmallowBeeIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "MarshmallowBee",
            Amount = 5,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "WhiteBalloon",
            Amount = 5,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "PurplePotion",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "BloomShaker",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Glitter",
            Amount = 10,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 1000
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 50
        } }
};
v1["Xmas Purple Presents Pack 26"] = {
    Tag = "XM26_PPrP",
    DisplayName = "Purpleasant Pack",
    IconBundle = "BBC26-PurplePresentsPack",
    Desc = "25 Purple Potions, 50 Red Extracts, 50 Blue Extracts, 10 Slot Swappers, 1 Motivating Vial",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.PurplePotionIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "PurplePotion",
            Amount = 25,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "RedExtract",
            Amount = 50,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "BlueExtract",
            Amount = 50,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Slot-Swapper",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "MotivatingVial",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 10000
        } }
};
v1["Xmas Beesmas Bean Bundle 26"] = {
    Tag = "XM26_BBnB",
    DisplayName = "Beesmas Bean Bundle",
    IconBundle = "BBC26-BeesmasBeanBundle",
    Desc = "5 Festive Beans, 25 Magic Beans, 100 Jelly Beans",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.FestiveBeanIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "FestiveBean",
            Amount = 5,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 25,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "JellyBeans",
            Amount = 100,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 25000
        } }
};
v1["Xmas Puppy\'s Reindeer Antlers 26"] = {
    Tag = "XM26_PRA",
    DisplayName = "Puppy\'s Reindeer Antlers",
    Desc = "A magical Beequip that enhances Puppy Bee\'s \"Fetch\" and teaches it \"Focus\"!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Reindeer Antlers"].Texture,
    Packs = { {
            Category = "Beequip",
            Type = "Reindeer Antlers",
            Amount = 1,
            OpenMenu = true,
            Quality = { 0.5, 1, 3 }
        } },
    Cost = { {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 150
        } }
};
v1["Xmas Turpentine Trial 26"] = {
    Tag = "XM26_TrpT",
    DisplayName = "Wonderful Turpentine",
    IconBundle = "BBC26-TurpentineTrial",
    Desc = "1 Turpentine, 10 Festive Planters, 10 Caustic Waxes, 10 Swirled Waxes, 25 Rune Shards, 50 Bloom Shakers",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.TurpentineIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "Turpentine",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "FestivePlanter",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "CausticWax",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "SwirledWax",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "RuneShards",
            Amount = 25,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "BloomShaker",
            Amount = 50,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 25000
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 250
        } }
};
v1["Xmas Silver Egg 26"] = {
    Tag = "XMSEG26",
    DisplayName = "Silver Egg",
    Desc = "Hatches into a Rare, Epic, Legendary, or Mythic Bee!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.SilverIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "Silver",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 5
        } }
};
v1["Xmas Gold Egg 26"] = {
    Tag = "XGEG26",
    DisplayName = "Gold Egg",
    Desc = "Hatches into an Epic, Legendary, or Mythic Bee!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.GoldIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "Gold",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 10
        } }
};
v1["Xmas Diamond Egg 26"] = {
    Tag = "XDME26",
    DisplayName = "Diamond Egg",
    Desc = "Hatches into a Legendary or Mythic Bee!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.DiamondIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "Diamond",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 1000
        } }
};
v1["Xmas Mythic Egg 26"] = {
    Tag = "XMYE26",
    DisplayName = "Mythic Egg",
    Desc = "Hatches into a random Mythic Bee!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.MythicIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "Mythic",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 500
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 100
        } }
};
v1["Xmas Gifted Silver Egg 26"] = {
    Tag = "XMGSEG26",
    DisplayName = "Gifted Silver Egg",
    Desc = "Hatches into a Gifted Rare, Epic, Legendary, or Mythic Bee!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.GiftedSilverIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "GiftedSilver",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 2500
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 10
        } }
};
v1["Xmas Gifted Gold Egg 26"] = {
    Tag = "XMGGEG26",
    DisplayName = "Gifted Gold Egg",
    Desc = "Hatches into a Gifted Epic, Legendary, or Mythic Bee!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.GiftedGoldIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "GiftedGold",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 100
        } }
};
v1["Xmas Gifted Diamond Egg 26"] = {
    Tag = "XMGDEG26",
    DisplayName = "Gifted Diamond Egg",
    Desc = "Hatches into a Gifted Legendary or Mythic Bee!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.GiftedDiamondIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "GiftedDiamond",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 15000
        } }
};
v1["Xmas Gifted Mythic Egg 26"] = {
    Tag = "XMGMEG26",
    DisplayName = "Gifted Mythic Egg",
    Desc = "Hatches into a random Gifted Mythic Bee!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.GiftedMythicIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "GiftedMythic",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 10000
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 150
        } }
};
v1["Xmas Star Treat 26"] = {
    Tag = "XMSTRT26",
    DisplayName = "Star Treat",
    Desc = "Turns a bee into a Gifted Bee!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.StarTreatIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "StarTreat",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 10000
        } }
};
v1["Xmas Super Smoothies 26"] = {
    Tag = "XMHSS26",
    DisplayName = "50 Super Smoothies",
    Desc = "50 Super Smoothies! Grants many boosts for 20 minutes. ",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.SuperSmoothieIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "SuperSmoothie",
            Amount = 50,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 500
        } }
};
v1["Xmas Random Beesmas Light 26"] = {
    Tag = "XM26_RBL",
    DisplayName = "Random Beesmas Light",
    Desc = "A Beesmas Light sticker that can be stuck to the hive. Color is chosen at random.",
    Limit = 1,
    Expiration = Value,
    Icon = StickerTypes.Get("Green Beesmas Light").Image,
    IconCycle = {
        StickerTypes.Get("Green Beesmas Light").Image,
        StickerTypes.Get("Blue Beesmas Light").Image,
        StickerTypes.Get("Yellow Beesmas Light").Image,
        StickerTypes.Get("Red Beesmas Light").Image
    },
    Packs = { {
            Category = "Sticker",
            Amount = 1,
            IgnoreCap = true,
            OpenMenu = true,
            Type = { "Yellow Beesmas Light", "Red Beesmas Light", "Green Beesmas Light", "Blue Beesmas Light" }
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 400
        } }
};
v1["Xmas Wavy Festive Hive Skin 26"] = {
    Tag = "XMWFHS26",
    DisplayName = "Wavy Festive Hive Skin",
    Desc = "A hive skin with undulating edges in the color scheme of Festive Bee!",
    Limit = 1,
    Expiration = Value,
    Icon = StickerTypes.Get("Wavy Festive Hive Skin").Image,
    Packs = { {
            Category = "Sticker",
            Type = "Wavy Festive Hive Skin",
            Amount = 1,
            IgnoreCap = true,
            OpenMenu = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 2500
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 10
        } }
};
v1["Xmas Flying Festive Bee Sticker 26"] = {
    Tag = "XMFFBS26",
    DisplayName = "Flying Festive Bee Sticker",
    Desc = "A Sticker that can be stuck to your hive.",
    Limit = 1,
    Expiration = Value,
    Icon = StickerTypes.Get("Flying Festive Bee").Image,
    Packs = { {
            Category = "Sticker",
            Type = "Flying Festive Bee",
            Amount = 1,
            IgnoreCap = true,
            OpenMenu = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 20000
        } }
};

for _, v in pairs(v1) do
    v.AlertOnPurchase = true;

    for _, v2 in pairs(v.Packs) do
        v2.IgnoreCap = true;
    end;
end;

return v1;