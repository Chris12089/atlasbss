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
v1["Xmas Cloud Bundle 26"] = {
    Tag = "XM26_ClB",
    DisplayName = "Winter Winds Bundle",
    Desc = "3 Cloud Vials, 3 Whirligigs, 33 Gumdrops",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.CloudVialIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "CloudVial",
            Amount = 3,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Whirligig",
            Amount = 3,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Gumdrops",
            Amount = 33,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 33
        } }
};
v1["Xmas Bean Soup Bundle 26"] = {
    Tag = "XM26_BoBB",
    DisplayName = "Bowl-Of-Beans Bundle",
    Desc = "5 Magic Beans, 5 Royal Jellies, 10 Jelly Beans, 50 Bitterberries",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.MagicBeanIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 5,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 5,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "JellyBeans",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Bitterberry",
            Amount = 50,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 250
        } }
};
v1["Xmas White Beesmas Bundle 26"] = {
    Tag = "XM26_WBB",
    DisplayName = "White Beesmas Bundle",
    Desc = "2 White Balloons, 3 Glitters, 4 Soft Wax, 5 Royal Jellies",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.WhiteBalloonIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "WhiteBalloon",
            Amount = 2,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Glitter",
            Amount = 3,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "SoftWax",
            Amount = 4,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 5,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 100
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 3
        } }
};
v1["Xmas Festive Floral Bundle 26"] = {
    Tag = "XM26_FFlB",
    DisplayName = "Festive Floral Bundle",
    Desc = "1 Bloom Shaker, 10 Oils, 10 Field Dice, 40 Honeysuckles",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.BloomShakerIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "BloomShaker",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Oil",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "FieldDice",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Honeysuckle",
            Amount = 40,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 400
        } }
};
v1["Xmas Night-Before Bundle 26"] = {
    Tag = "XM26_NBB",
    DisplayName = "Night-Before Bundle",
    Desc = "1 Night Bell, 10 Enzymes, 50 Moon Charms, 1 Gifted Exhausted Bee Egg",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.NightBellIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "NightBell",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Enzymes",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "MoonCharm",
            Amount = 50,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "GiftedExhaustedBee",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 10
        } }
};
v1["Xmas Super Snowman Bundle 26"] = {
    Tag = "XM26_SSMB",
    DisplayName = "Super Snowman Bundle",
    Desc = "1 Snowglobe Beequip, 25 Blue Extracts, 25 Stingers, 1 Gifted Frosty Bee Egg",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons.Snowglobe.Texture,
    Packs = { {
            Category = "Beequip",
            Type = "Snowglobe",
            Amount = 1,
            OpenMenu = true
        }, {
            Category = "Eggs",
            Type = "BlueExtract",
            Amount = 25,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Stinger",
            Amount = 25,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "GiftedFrostyBee",
            Amount = 1,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 800
        } }
};
v1["Xmas Festive Fun Pack 26"] = {
    Tag = "XM26_PlPP",
    DisplayName = "Festive Fun Pack",
    Desc = "1 Festive Planter, 1 Red Balloon, 5 Hard Wax, 5 Loaded Dice",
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
            Type = "RedBalloon",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "HardWax",
            Amount = 5,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "LoadedDice",
            Amount = 5,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 1000
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 5
        } }
};
v1["Xmas Poinsettia Bundle 26"] = {
    Tag = "XM26_PnB",
    DisplayName = "Poinsettia Bundle",
    Desc = "1 Poinsettia Beequip, 5 Ant Passes, 25 Red Extract, 250 Pineapples",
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
            Type = "AntPass",
            Amount = 5,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "RedExtract",
            Amount = 25,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Pineapple",
            Amount = 250,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 250
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 25
        } }
};
v1["Xmas Saintly Puff Pack 26"] = {
    Tag = "XM26_SnPP",
    DisplayName = "Saint Puff\'s Pack",
    Desc = "1 Festive Pufferfish Sticker, 1 Star Jelly, 1 Black Balloon, 1 Sticker Planter, 10 Glues",
    Limit = 1,
    Expiration = Value,
    Icon = StickerTypes.Get("Festive Pufferfish").Image,
    Packs = { {
            Category = "Sticker",
            Type = "Festive Pufferfish",
            Amount = 1,
            IgnoreCap = true,
            OpenMenu = true
        }, {
            Category = "Eggs",
            Type = "StarJelly",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "BlackBalloon",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "StickerPlanter",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Glue",
            Amount = 10,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 50
        } }
};
v1["Xmas Pinecone Pack 26"] = {
    Tag = "XM26_PncP",
    DisplayName = "Frozen Forest Pack",
    Desc = "1 Pinecone Beequip, 1 Comforting Vial, 5 Swirled Wax, 50 Whirligigs, 500 Sunflower Seeds",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons.Pinecone.Texture,
    Packs = { {
            Category = "Beequip",
            Type = "Pinecone",
            Amount = 1,
            OpenMenu = true
        }, {
            Category = "Eggs",
            Type = "ComfortingVial",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "SwirledWax",
            Amount = 5,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Whirligig",
            Amount = 50,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "SunflowerSeed",
            Amount = 500,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 1200
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 40
        } }
};
v1["Xmas Season\'s Sharing Bundle 26"] = {
    Tag = "XM26_SnShB",
    DisplayName = "Season\'s Sharing Bundle",
    Desc = "1 Nectar Shower Vial, 25 Magic Beans, 50 Jelly Beans, 1,000 Gumdrops",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.EggTypes.NectarShowerVialIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "NectarShowerVial",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 25,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "JellyBeans",
            Amount = 50,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Gumdrops",
            Amount = 1000,
            IgnoreCap = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 600
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 60
        } }
};
v1["Xmas Radioactive Bundle 26"] = {
    Tag = "XM26_RdaB",
    DisplayName = "Radioactive Bundle",
    Desc = "1 Beesmas Tree Hat, 5 Atomic Treats, 10 Caustic Waxes, 15 Micro-Converters, 50 Neonberries",
    Limit = 1,
    Expiration = Value,
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Beesmas Tree Hat"].Texture,
    Packs = { {
            Category = "Beequip",
            Type = "Beesmas Tree Hat",
            Amount = 1,
            OpenMenu = true
        }, {
            Category = "Eggs",
            Type = "AtomicTreat",
            Amount = 5,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "CausticWax",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Micro-Converter",
            Amount = 15,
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
v1["Xmas Snow Queen Bundle 26"] = {
    Tag = "XM26_SQB",
    DisplayName = "Snow Queen Bundle",
    Desc = "1 Snow Tiara, 1 Festive Bean, 5 Swirled Wax, 25 Blue Extracts, 1 Gifted Diamond Bee Egg",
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
            Type = "FestiveBean",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "SwirledWax",
            Amount = 5
        }, {
            Category = "Eggs",
            Type = "BlueExtract",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "GiftedDiamondBee",
            Amount = 1
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 11111
        } }
};
v1["Xmas Rapid Reindeer Bundle 26"] = {
    Tag = "XM26_RndB",
    DisplayName = "Reindeer Bundle",
    Desc = "1 Puppy Bee\'s Reindeer Antlers, 1 Super Smoothie, 25 Oils, 25 Glitters, 100 Coconuts",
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
            Type = "SuperSmoothie",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Oil",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "Glitter",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "Coconut",
            Amount = 100
        } },
    Cost = { {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 250
        } }
};
v1["Xmas Tempting Ticket Pack 26"] = {
    Tag = "XM26_TmTP",
    DisplayName = "Tempting Ticket Pack",
    Desc = "1 Ticket Voucher, 5 Festive Beans, 5 Ticket Planters, 5 Robo Passes, 555 Tickets",
    Limit = 1,
    Expiration = Value,
    Icon = StickerTypes.Get("Ticket Voucher").Image,
    Packs = { {
            Category = "Sticker",
            Type = "Ticket Voucher",
            Amount = 1,
            IgnoreCap = true,
            OpenMenu = true
        }, {
            Category = "Eggs",
            Type = "FestiveBean",
            Amount = 5
        }, {
            Category = "Eggs",
            Type = "TicketPlanter",
            Amount = 5,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "RoboPass",
            Amount = 5,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 555
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 55555
        } }
};
v1["Xmas Triumphant Turp Pack 26"] = {
    Tag = "XM26_PpTMP",
    DisplayName = "Purple-Turple Mega Pack",
    Desc = "1 Turpentine, 10 Festive Planters, 10 Caustic Wax, 10 Swirled Wax, 100 Purple Potions",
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
            Type = "PurplePotion",
            Amount = 100,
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
            Amount = 1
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
            Amount = 1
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
            Amount = 1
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
            Amount = 1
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
            Amount = 1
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
            Amount = 50
        } },
    Cost = { {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 500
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
v1["Xmas Black Star 26"] = {
    Tag = "XMBlSt26",
    DisplayName = "Black Star Sticker",
    Desc = "A Sticker that can be stuck to your hive.",
    Limit = 1,
    Expiration = Value,
    Icon = StickerTypes.Get("Black Star").Image,
    Packs = { {
            Category = "Sticker",
            Type = "Black Star",
            Amount = 1,
            IgnoreCap = true,
            OpenMenu = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 10000
        } }
};
v1["Xmas Shining Star 26"] = {
    Tag = "XMShSt26",
    DisplayName = "Shining Star Sticker",
    Desc = "A Sticker that can be stuck to your hive.",
    Limit = 1,
    Expiration = Value,
    Icon = StickerTypes.Get("Shining Star").Image,
    Packs = { {
            Category = "Sticker",
            Type = "Shining Star",
            Amount = 1,
            IgnoreCap = true,
            OpenMenu = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 10000
        } }
};
v1["Xmas Cyan Star 26"] = {
    Tag = "XMCySt26",
    DisplayName = "Cyan Star Sticker",
    Desc = "A Sticker that can be stuck to your hive.",
    Limit = 1,
    Expiration = Value,
    Icon = StickerTypes.Get("Cyan Star").Image,
    Packs = { {
            Category = "Sticker",
            Type = "Cyan Star",
            Amount = 1,
            IgnoreCap = true,
            OpenMenu = true
        } },
    Cost = { {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 10000
        } }
};

for _, v in pairs(v1) do
    v.AlertOnPurchase = true;

    for _, v2 in pairs(v.Packs) do
        v2.IgnoreCap = true;
    end;
end;

return v1;