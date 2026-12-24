-- Decompiled with Potassium's decompiler.

local v1 = {};
local Value = game.ReplicatedStorage.Xmas2024BDeadline.Value;
local StickerTypes = require(game.ReplicatedStorage.Stickers.StickerTypes);
v1["Xmas Present 24B"] = {
    Tag = "XMPRS24B",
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
v1["Xmas Brilliant Beesmas Bundle 24B"] = {
    Tag = "XMBBB24B",
    DisplayName = "Brilliant Beesmas Bundle",
    Desc = "1 Beesmas Tree Hat Beequip, 1 Random Beesmas Light Sticker, 10 Glitters, 5 Caustic Wax",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Beesmas Tree Hat"].Texture,
    Packs = { {
            Category = "Beequip",
            Type = "Beesmas Tree Hat",
            Amount = 1,
            OpenMenu = true
        }, {
            Category = "Sticker",
            Amount = 1,
            IgnoreCap = true,
            OpenMenu = true,
            Type = { "Green Beesmas Light", "Red Beesmas Light", "Blue Beesmas Light", "Yellow Beesmas Light" }
        }, {
            Category = "Eggs",
            Type = "Glitter",
            Amount = 10
        }, {
            Category = "Eggs",
            Type = "CausticWax",
            Amount = 5
        } },
    Cost = { {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 50
        } }
};
v1["Xmas Starter Sampler Pack 24B"] = {
    Tag = "XMSSP24B",
    DisplayName = "Starter Sampler Pack",
    Desc = "3 Whirligigs, 3 Field Dice, 3 Micro-Converters, 3 Glues",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.WhirligigIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "Whirligig",
            Amount = 3,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "FieldDice",
            Amount = 3
        }, {
            Category = "Eggs",
            Type = "Micro-Converter",
            Amount = 3,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Glue",
            Amount = 3
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 50
        } }
};
v1["Xmas Tempting Treat Pack 24B"] = {
    Tag = "XMTmTP24B",
    DisplayName = "Tempting Treat Pack",
    Desc = "3 Atomic Treats, 100 Sunflower Seeds, 100 Pineapples, 100 Bitterberries, 50 Moon Charms",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.AtomicTreatIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "AtomicTreat",
            Amount = 3
        }, {
            Category = "Eggs",
            Type = "SunflowerSeed",
            Amount = 100
        }, {
            Category = "Eggs",
            Type = "Pineapple",
            Amount = 100
        }, {
            Category = "Eggs",
            Type = "Bitterberry",
            Amount = 100
        }, {
            Category = "Eggs",
            Type = "MoonCharm",
            Amount = 50
        } },
    Cost = { {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 10
        } }
};
v1["Xmas Musical Megabundle 24B"] = {
    Tag = "XMMMB24B",
    DisplayName = "Musical Mega-Bundle",
    Desc = "1 Music Bee Egg, 1 Toy Horn Beequip, 1 Toy Drum Beequip, 5 Night Bells, 10 Swirled Wax",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Horn Ornament"].Texture,
    Packs = { {
            Category = "Eggs",
            Type = "MusicBee",
            Amount = 1
        }, {
            Category = "Beequip",
            Type = "Toy Drum",
            Amount = 1,
            OpenMenu = true
        }, {
            Category = "Beequip",
            Type = "Horn Ornament",
            Amount = 1,
            OpenMenu = true
        }, {
            Category = "Eggs",
            Type = "NightBell",
            Amount = 5
        }, {
            Category = "Eggs",
            Type = "SwirledWax",
            Amount = 10
        } },
    Cost = { {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 123
        } }
};
v1["Xmas Reindeer Games Pack 24B"] = {
    Tag = "XMRGP24B",
    DisplayName = "Reindeer Games Pack",
    Desc = "1 Puppy Bee\'s Reindeer Antlers Beequip, 3 Festive Beans, 10 Smooth Dice, 10 Ant Passes, 10 Robo Passes",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Reindeer Antlers"].Texture,
    Packs = { {
            Category = "Beequip",
            Type = "Reindeer Antlers",
            Amount = 1,
            OpenMenu = true
        }, {
            Category = "Eggs",
            Type = "FestiveBean",
            Amount = 3
        }, {
            Category = "Eggs",
            Type = "SmoothDice",
            Amount = 10
        }, {
            Category = "Eggs",
            Type = "AntPass",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "RoboPass",
            Amount = 10,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 2000
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 200
        } }
};
v1["Xmas Peppermint Bundle 24B"] = {
    Tag = "XMPB24B",
    DisplayName = "Peppermint Bundle",
    Desc = "1 Peppermint Antennas Beequip, 5 Tropical Drinks, 15 Enzymes, 250 Gumdrops",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Peppermint Antennas"].Texture,
    Packs = { {
            Category = "Beequip",
            Type = "Peppermint Antennas",
            Amount = 1,
            OpenMenu = true
        }, {
            Category = "Eggs",
            Type = "TropicalDrink",
            Amount = 5
        }, {
            Category = "Eggs",
            Type = "Enzymes",
            Amount = 15
        }, {
            Category = "Eggs",
            Type = "Gumdrops",
            Amount = 250
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 750
        } }
};
v1["Xmas Royal Blue Bundle 24B"] = {
    Tag = "XMRBB24B",
    DisplayName = "Royal Blue Bundle",
    Desc = "1 Snow Tiara Beequip, 4 Purple Potions, 44 Blue Extracts, 44 Royal Jellies, 444 Blueberries",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Snow Tiara"].Texture,
    Packs = { {
            Category = "Beequip",
            Type = "Snow Tiara",
            Amount = 1,
            OpenMenu = true
        }, {
            Category = "Eggs",
            Type = "PurplePotion",
            Amount = 4
        }, {
            Category = "Eggs",
            Type = "BlueExtract",
            Amount = 44
        }, {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 44
        }, {
            Category = "Eggs",
            Type = "Blueberry",
            Amount = 444
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 4444
        } }
};
v1["Xmas Beans-mas Boosting Bundle 24B"] = {
    Tag = "XMBnBB24B",
    DisplayName = "Beans-mas Boosting Bundle",
    Desc = "5 Festive Beans, 5 Marshmallow Bees, 25 Purple Potions, 100 Jelly Beans",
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
            Type = "MarshmallowBee",
            Amount = 5,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "PurplePotion",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "JellyBeans",
            Amount = 100,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 50000
        } }
};
v1["Xmas Shiny Bundle 24B"] = {
    Tag = "XMSB24B",
    DisplayName = "Shiny Bundle",
    Desc = "1 Star Jelly, 10 Oils, 10 Neonberries, 25 Moon Charms",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.StarJellyIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "StarJelly",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Oil",
            Amount = 10
        }, {
            Category = "Eggs",
            Type = "Neonberry",
            Amount = 10
        }, {
            Category = "Eggs",
            Type = "MoonCharm",
            Amount = 25
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 200
        } }
};
v1["Xmas Island Bundle 24B"] = {
    Tag = "XMIB24B",
    DisplayName = "Island Bundle",
    Desc = "1 Lei Beequip, 1 Refreshing Vial, 25 Tropical Drinks, 250 Coconuts",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons.Lei.Texture,
    Packs = { {
            Category = "Beequip",
            Type = "Lei",
            Amount = 1,
            OpenMenu = true
        }, {
            Category = "Eggs",
            Type = "RefreshingVial",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "TropicalDrink",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "Coconut",
            Amount = 250
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 1250
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 50
        } }
};
v1["Xmas Basic Bean Bundle 24B"] = {
    Tag = "XMBsB24B",
    DisplayName = "Basic Bean Bundle",
    Desc = "10 Jelly Beans, 5 Magic Beans, 5 Soft Wax",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.JellyBeansIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "JellyBeans",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 5
        }, {
            Category = "Eggs",
            Type = "SoftWax",
            Amount = 5
        } },
    Cost = { {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 5
        } }
};
v1["Xmas Candlewax Bundle 24B"] = {
    Tag = "XMCWB24B",
    DisplayName = "Candlewax Bundle",
    Desc = "1 Electric Candle Beequip, 1 Caustic Wax, 1 Swirled Wax, 5 Hard Wax",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Electric Candle"].Texture,
    Packs = { {
            Category = "Beequip",
            Type = "Electric Candle",
            Amount = 1,
            OpenMenu = true
        }, {
            Category = "Eggs",
            Type = "CausticWax",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "SwirledWax",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "HardWax",
            Amount = 5
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 333
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 3
        } }
};
v1["Xmas Planter Sampler Pack 24B"] = {
    Tag = "XMPSP24B",
    DisplayName = "Planter Sampler Pack",
    Desc = "1 Festive Planter, 1 Sticker Planter, 1 Ticket Planter",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.FestivePlanterIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "FestivePlanter",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "StickerPlanter",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "TicketPlanter",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 400
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 8
        } }
};
v1["Xmas Critter Comforts Pack 24B"] = {
    Tag = "XMCCP24B",
    DisplayName = "Critter Comforts Pack",
    Desc = "1 Critter In A Stocking Sticker, 1 Festive Bean, 50 Magic Beans, 3 Comforting Vials",
    Limit = 1,
    Expiration = Value,
    Icon = StickerTypes.Get("Critter In A Stocking").Image,
    Packs = { {
            Category = "Sticker",
            Type = "Critter In A Stocking",
            Amount = 1,
            IgnoreCap = true,
            OpenMenu = true
        }, {
            Category = "Eggs",
            Type = "FestiveBean",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 50
        }, {
            Category = "Eggs",
            Type = "ComfortingVial",
            Amount = 3,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 4000
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 25
        } }
};
v1["Xmas Balloon Bundle 24B"] = {
    Tag = "XMBlB24B",
    DisplayName = "Balloon Bundle",
    Desc = "1 Black Balloon, 1 White Balloon, 1 Red Balloon, 1 Pink Balloon",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.BlackBalloonIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "BlackBalloon",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "WhiteBalloon",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "RedBalloon",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "PinkBalloon",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 100
        } }
};
v1["Xmas Poinsettia Pack 24B"] = {
    Tag = "XMPnP24B",
    DisplayName = "Poinsettia Pack",
    Desc = "1 Poinsettia Beequip, 25 Red Extracts, 50 Honeysuckles",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons.Poinsettia.Texture,
    Packs = { {
            Category = "Beequip",
            Type = "Poinsettia",
            Amount = 1,
            OpenMenu = true
        }, {
            Category = "Eggs",
            Type = "RedExtract",
            Amount = 25,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Honeysuckle",
            Amount = 50,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 500
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 15
        } }
};
v1["Xmas Triumphant Turp Pack 24B"] = {
    Tag = "XMTTP24B",
    DisplayName = "Triumphant Turp Pack",
    Desc = "1 Turpentine, 10 Festive Planters, 10 Super Smoothies, 10 Caustic Wax, 10 Swirled Wax, 10 Loaded Dice",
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
            Type = "SuperSmoothie",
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
            Type = "LoadedDice",
            Amount = 10,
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
v1["Xmas Silver Egg 24B"] = {
    Tag = "XMSEG24B",
    DisplayName = "Silver Egg",
    Desc = "Hatches into a Rare, Epic, Legendary, or Mythic Bee!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.SilverIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "Silver",
            Amount = 1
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
v1["Xmas Gold Egg 24B"] = {
    Tag = "XGEG24B",
    DisplayName = "Gold Egg",
    Desc = "Hatches into an Epic, Legendary, or Mythic Bee!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.GoldIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "Gold",
            Amount = 1
        } },
    Cost = { {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 10
        } }
};
v1["Xmas Diamond Egg 24B"] = {
    Tag = "XDME24B",
    DisplayName = "Diamond Egg",
    Desc = "Hatches into a Legendary or Mythic Bee!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.DiamondIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "Diamond",
            Amount = 1
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 1000
        } }
};
v1["Xmas Mythic Egg 24B"] = {
    Tag = "XMYE24B",
    DisplayName = "Mythic Egg",
    Desc = "Hatches into a random Mythic Bee!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.MythicIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "Mythic",
            Amount = 1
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
v1["Xmas Gifted Silver Egg 24B"] = {
    Tag = "XMGSEG24B",
    DisplayName = "Gifted Silver Egg",
    Desc = "Hatches into a Gifted Rare, Epic, Legendary, or Mythic Bee!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.GiftedSilverIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "GiftedSilver",
            Amount = 1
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
v1["Xmas Gifted Gold Egg 24B"] = {
    Tag = "XMGGEG24B",
    DisplayName = "Gifted Gold Egg",
    Desc = "Hatches into a Gifted Epic, Legendary, or Mythic Bee!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.GiftedGoldIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "GiftedGold",
            Amount = 1
        } },
    Cost = { {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 100
        } }
};
v1["Xmas Gifted Diamond Egg 24B"] = {
    Tag = "XMGDEG24B",
    DisplayName = "Gifted Diamond Egg",
    Desc = "Hatches into a Gifted Legendary or Mythic Bee!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.GiftedDiamondIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "GiftedDiamond",
            Amount = 1
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 15000
        } }
};
v1["Xmas Gifted Mythic Egg 24B"] = {
    Tag = "XMGMEG24B",
    DisplayName = "Gifted Mythic Egg",
    Desc = "Hatches into a random Gifted Mythic Bee!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.GiftedMythicIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "GiftedMythic",
            Amount = 1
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
v1["Xmas Star Treat 24B"] = {
    Tag = "XMSTRT24B",
    DisplayName = "Star Treat",
    Desc = "Turns a bee into a Gifted Bee!",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.StarTreatIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "StarTreat",
            Amount = 1
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 10000
        } }
};
v1["Xmas Super Smoothies 24B"] = {
    Tag = "XMHSS24B",
    DisplayName = "50 Super Smoothies",
    Desc = "50 Super Smoothies! Grants many boosts for 20 minutes. ",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.SuperSmoothieIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "SuperSmoothie",
            Amount = 50
        } },
    Cost = { {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 500
        } }
};
v1["Xmas Flying Festive Bee Sticker 24B"] = {
    Tag = "XMFFBS24B",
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
v1["Xmas Wavy Festive Hive Skin 24B"] = {
    Tag = "XMWFHS4B",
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
            Amount = 5555
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 5
        } }
};

for _, v in pairs(v1) do
    for _, v2 in pairs(v.Packs) do
        v2.IgnoreCap = true;
    end;
end;

return v1;