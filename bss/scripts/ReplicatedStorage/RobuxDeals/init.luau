-- Decompiled with Potassium's decompiler.

local EggTypes = require(game.ReplicatedStorage.EggTypes);
local Texture = script:FindFirstChild("HoneyIcon").Texture;
local u1 = 0;
local u2 = {};

local function push(p3) -- Line: 16
    -- upvalues: u1 (ref), u2 (copy)
    p3.Order = u1 + 1;
    u1 = p3.Order;

    if not p3.DisplayName then
        p3.DisplayName = p3.Name;
    end;

    if type(p3.Items) ~= "function" then
        for _, v in ipairs(p3.Items) do
            v.Unfarmed = true;
        end;
    end;

    u2[p3.Name] = p3;
end;

local v4 = {
    Name = "Merry Mythic Megabundle",
    Cost = 4500,
    Unique = true,
    ForceScaledTitle = true,
    RowType = "LargeNew",
    ProductID = 3752008198,
    Icon = "rbxassetid://136537739343771",
    IconBundle = "VP26-Pack4500",
    InboxItemsKept = true,
    Description = "1 Choose-A-Mythic Egg, 1 Star Treat, 1 Turpentine, 10 Nectar Shower Vials, 25 Rune Shards, 25 Caustic and Swirled Waxes, 100 Gingerbread Bears, 1,500 Tickets",
    Subtext = "(Limit 1. Exclusive to this Beesmas event.)",
    Count = "",
    Expiration = game.ReplicatedStorage.Xmas2026Deadline.Value,
    PackColors = { Color3.fromRGB(140, 80, 235), Color3.fromRGB(255, 255, 255) },
    PackTitleColors = { Color3.fromRGB(245, 238, 255), Color3.fromRGB(72, 32, 150) },
    Items = { {
            Category = "Eggs",
            Type = "Choose-A-Mythic",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "StarTreat",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Turpentine",
            Amount = 1,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "NectarShowerVial",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "RuneShards",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "CausticWax",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "SwirledWax",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 100
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1500
        } },
    Order = u1 + 1
};
u1 = v4.Order;

if not v4.DisplayName then
    v4.DisplayName = v4.Name;
end;

if type(v4.Items) ~= "function" then
    for _, v in ipairs(v4.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v4.Name] = v4;
local v5 = {
    Name = "Snowy Starlight Special",
    Cost = 1700,
    Unique = true,
    ForceScaledTitle = true,
    RowType = "LargeNew",
    ProductID = 3752008776,
    PaidRandom = true,
    Icon = "rbxassetid://2007771339",
    IconBundle = "VP26-Pack1700",
    InboxItemsKept = true,
    PackWash = 0.05,
    PackPulse = 0.2,
    Description = "1 Star Egg, 1 Offline Voucher, 1 Pinecone, 10 Slot Swappers, 10 Loaded Dice, 25 Bloom Shakers, 50 Glitters, 1,000 Snowflakes",
    Subtext = "(Limit 1. Exclusive to this Beesmas event.)",
    Count = "",
    Expiration = game.ReplicatedStorage.Xmas2026Deadline.Value,
    OtherVersions = { "Snowy Starlight Special (Diamond)" },
    PackColors = { Color3.fromRGB(160, 10, 25), Color3.fromRGB(255, 255, 255) },
    PackTitleColors = { Color3.fromRGB(255, 241, 239), Color3.fromRGB(105, 5, 18) },
    Items = { {
            Category = "Eggs",
            Type = "Star",
            Amount = 1
        }, {
            Category = "Sticker",
            Type = "Offline Voucher",
            Amount = 1,
            OpenMenu = true
        }, {
            Category = "Beequip",
            Type = "Pinecone",
            Amount = 1,
            OpenMenu = false,
            Quality = { 0.6, 1 }
        }, {
            Category = "Eggs",
            Type = "Slot-Swapper",
            Amount = 10
        }, {
            Category = "Eggs",
            Type = "LoadedDice",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "BloomShaker",
            Amount = 25,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Glitter",
            Amount = 50
        }, {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 1000
        } },
    Order = u1 + 1
};
u1 = v5.Order;

if not v5.DisplayName then
    v5.DisplayName = v5.Name;
end;

if type(v5.Items) ~= "function" then
    for _, v in ipairs(v5.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v5.Name] = v5;
local v6 = {
    Name = "Snowy Starlight Special (Diamond)",
    DisplayName = "Snowy Starlight Special",
    Cost = 1700,
    Unique = true,
    ForceScaledTitle = true,
    RowType = "LargeNew",
    ProductID = 3752012224,
    PaidRandomRestrictedOnly = true,
    Icon = "rbxassetid://1471846464",
    IconBundle = "VP26-Pack1700-Diamond",
    InboxItemsKept = true,
    PackWash = 0.05,
    PackPulse = 0.2,
    Description = "1 Gifted Diamond Bee Egg, 1 Offline Voucher, 1 Pinecone, 10 Slot Swappers, 10 Loaded Dice, 25 Bloom Shakers, 50 Glitters, 1,000 Snowflakes",
    Subtext = "(Limit 1. Exclusive to this Beesmas event.)",
    Count = "",
    Expiration = game.ReplicatedStorage.Xmas2026Deadline.Value,
    OtherVersions = { "Snowy Starlight Special" },
    PackColors = { Color3.fromRGB(160, 10, 25), Color3.fromRGB(255, 255, 255) },
    PackTitleColors = { Color3.fromRGB(255, 241, 239), Color3.fromRGB(105, 5, 18) },
    Items = { {
            Category = "Eggs",
            Type = "GiftedDiamondBee",
            Amount = 1
        }, {
            Category = "Sticker",
            Type = "Offline Voucher",
            Amount = 1,
            OpenMenu = true
        }, {
            Category = "Beequip",
            Type = "Pinecone",
            Amount = 1,
            OpenMenu = false,
            Quality = { 0.6, 1 }
        }, {
            Category = "Eggs",
            Type = "Slot-Swapper",
            Amount = 10
        }, {
            Category = "Eggs",
            Type = "LoadedDice",
            Amount = 10,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "BloomShaker",
            Amount = 25,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Glitter",
            Amount = 50
        }, {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 1000
        } },
    Order = u1 + 1
};
u1 = v6.Order;

if not v6.DisplayName then
    v6.DisplayName = v6.Name;
end;

if type(v6.Items) ~= "function" then
    for _, v in ipairs(v6.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v6.Name] = v6;
local v7 = {
    Name = "Lion\'s Royal Riches",
    Cost = 800,
    Unique = true,
    ForceScaledTitle = true,
    RowType = "LargeNew",
    ProductID = 3752009187,
    Icon = "rbxassetid://1471846464",
    IconBundle = "VP26-Pack800",
    InboxItemsKept = true,
    PackWash = 0.2,
    Description = "1 Gifted Lion Bee Egg, 1 Toy Drum, 1 Paper Angel, 5 Super Smoothies, 5 Festive Planters, 25 Glues, 25 Gingerbread Bears, 500 Tickets",
    Subtext = "(Limit 1. Exclusive to this Beesmas event.)",
    Count = "",
    Expiration = game.ReplicatedStorage.Xmas2026Deadline.Value,
    PackColors = { Color3.fromRGB(255, 185, 0), Color3.fromRGB(228, 230, 236) },
    PackTitleColors = { Color3.fromRGB(255, 249, 226), Color3.fromRGB(140, 88, 0) },
    Items = { {
            Category = "Eggs",
            Type = "GiftedLionBee",
            Amount = 1
        }, {
            Category = "Beequip",
            Type = "Toy Drum",
            Amount = 1,
            OpenMenu = false,
            Quality = { 0.6, 1 }
        }, {
            Category = "Beequip",
            Type = "Paper Angel",
            Amount = 1,
            OpenMenu = true,
            Quality = { 0.6, 1 }
        }, {
            Category = "Eggs",
            Type = "SuperSmoothie",
            Amount = 5
        }, {
            Category = "Eggs",
            Type = "FestivePlanter",
            Amount = 5,
            IgnoreCap = true
        }, {
            Category = "Eggs",
            Type = "Glue",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 500
        } },
    Order = u1 + 1
};
u1 = v7.Order;

if not v7.DisplayName then
    v7.DisplayName = v7.Name;
end;

if type(v7.Items) ~= "function" then
    for _, v in ipairs(v7.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v7.Name] = v7;
local v8 = {
    Name = "Frosty\'s Fun Pack",
    Cost = 400,
    Unique = true,
    ForceScaledTitle = true,
    RowType = "LargeNew",
    ProductID = 3752009434,
    Icon = "rbxassetid://1471846464",
    IconBundle = "VP26-Pack400",
    InboxItemsKept = true,
    Description = "1 Gifted Frosty Bee Egg, 3 Festive Beans, 3 Ticket Vouchers, 5 Slot Swappers, 25 Glitters, 25 Enzymes, 500 Snowflakes",
    Subtext = "(Limit 1. Exclusive to this Beesmas event.)",
    Count = "",
    Expiration = game.ReplicatedStorage.Xmas2026Deadline.Value,
    PackColors = { Color3.fromRGB(70, 150, 255), Color3.fromRGB(255, 255, 255) },
    PackTitleColors = { Color3.fromRGB(236, 246, 255), Color3.fromRGB(22, 76, 165) },
    Items = { {
            Category = "Eggs",
            Type = "GiftedFrostyBee",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "FestiveBean",
            Amount = 3
        }, {
            Category = "Sticker",
            Type = "Ticket Voucher",
            Amount = 3,
            OpenMenu = true
        }, {
            Category = "Eggs",
            Type = "Slot-Swapper",
            Amount = 5
        }, {
            Category = "Eggs",
            Type = "Glitter",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "Enzymes",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "Snowflake",
            Amount = 500
        } },
    Order = u1 + 1
};
u1 = v8.Order;

if not v8.DisplayName then
    v8.DisplayName = v8.Name;
end;

if type(v8.Items) ~= "function" then
    for _, v in ipairs(v8.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v8.Name] = v8;
local v9 = {
    Name = "Bear Bee Voucher",
    Cost = 800,
    ProductID = 1849679574,
    Tradable = true,
    Count = "",
    RowType = "BearBeeVoucherRow",
    ImmutableRow = true,
    Icon = script.BearBeeIcon.Texture,
    Items = { {
            Category = "Sticker",
            Type = "Bear Bee Voucher",
            Amount = 1,
            Alert = true,
            Logged = true,
            OpenMenu = true
        } },
    Order = u1 + 1
};
u1 = v9.Order;

if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;

if type(v9.Items) ~= "function" then
    for _, v in ipairs(v9.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v9.Name] = v9;
local v10 = {
    Name = "Cub Buddy Voucher",
    Cost = 600,
    ProductID = 954621698,
    Tradable = true,
    RowType = "CubBuddyVoucherRow",
    ImmutableRow = true,
    Items = { {
            Category = "Sticker",
            Type = "Cub Buddy Voucher",
            Amount = 1,
            Alert = true,
            Logged = true,
            OpenMenu = true
        } },
    Order = u1 + 1
};
u1 = v10.Order;

if not v10.DisplayName then
    v10.DisplayName = v10.Name;
end;

if type(v10.Items) ~= "function" then
    for _, v in ipairs(v10.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v10.Name] = v10;
local v11 = {
    Name = "x2 Bee Gather Voucher",
    Cost = 400,
    ProductID = 1849679938,
    Tradable = true,
    Description = "Bees collect twice as much pollen when gathering.",
    Subtext = "(Grants a tradable voucher that can redeemed once per account)",
    Count = "",
    RowType = "BeeGatherVoucherRow",
    ImmutableRow = true,
    Icon = "rbxassetid://1537260771",
    Items = { {
            Category = "Sticker",
            Type = "x2 Bee Gather Voucher",
            Amount = 1,
            Alert = true,
            Logged = true,
            OpenMenu = true
        } },
    Order = u1 + 1
};
u1 = v11.Order;

if not v11.DisplayName then
    v11.DisplayName = v11.Name;
end;

if type(v11.Items) ~= "function" then
    for _, v in ipairs(v11.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v11.Name] = v11;
local v12 = {
    Name = "x2 Convert Speed Voucher",
    Cost = 250,
    ProductID = 1849681325,
    RowType = "ConvertVoucherRow",
    ImmutableRow = true,
    Description = "Bees convert pollen in half the time.",
    Subtext = "(Grants a tradable voucher that can redeemed once per account)",
    Tradable = true,
    Count = "",
    Icon = "rbxassetid://1537235536",
    Items = { {
            Category = "Sticker",
            Type = "x2 Convert Speed Voucher",
            Amount = 1,
            Alert = true,
            Logged = true,
            OpenMenu = true
        } },
    Order = u1 + 1
};
u1 = v12.Order;

if not v12.DisplayName then
    v12.DisplayName = v12.Name;
end;

if type(v12.Items) ~= "function" then
    for _, v in ipairs(v12.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v12.Name] = v12;
local v13 = {
    Name = "x2 Bee Gather Pollen Pass",
    Cost = 400,
    PassID = 4231126,
    Hidden = true,
    Icon = "rbxassetid://1537260771",
    Description = "Bees collect twice as much pollen when gathering.",
    Subtext = "(Permanent one time purchase)",
    Count = "",
    Items = { {
            Category = "Buff",
            Type = "x2 Bee Gather Voucher",
            Alert = false,
            Logged = false
        } },
    Order = u1 + 1
};
u1 = v13.Order;

if not v13.DisplayName then
    v13.DisplayName = v13.Name;
end;

if type(v13.Items) ~= "function" then
    for _, v in ipairs(v13.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v13.Name] = v13;
local v14 = {
    Name = "x2 Honey Speed Pass",
    Cost = 250,
    PassID = 4231119,
    Hidden = true,
    Icon = "rbxassetid://1537235536",
    Description = "Bees convert pollen into honey twice as fast.",
    Subtext = "(Permanent one time purchase)",
    Count = "",
    Items = { {
            Category = "Buff",
            Type = "x2 Convert Speed Voucher",
            Alert = false,
            Logged = false
        } },
    Order = u1 + 1
};
u1 = v14.Order;

if not v14.DisplayName then
    v14.DisplayName = v14.Name;
end;

if type(v14.Items) ~= "function" then
    for _, v in ipairs(v14.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v14.Name] = v14;
local v15 = {
    Name = "Silver Egg",
    Cost = 100,
    NoChina = true,
    PaidRandom = true,
    ProductID = 170762750,
    ChancesEggType = "Silver",
    Description = "Hatches into a special bee!",
    Subtext = "(64.9% Rare, 30% Epic, 5% Legendary, 0.1% Mythic)",
    Count = "",
    Icon = EggTypes.Get("Silver").Icon,
    Items = { {
            Category = "Eggs",
            Type = "Silver",
            Amount = 1
        } },
    Order = u1 + 1
};
u1 = v15.Order;

if not v15.DisplayName then
    v15.DisplayName = v15.Name;
end;

if type(v15.Items) ~= "function" then
    for _, v in ipairs(v15.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v15.Name] = v15;
local v16 = {
    Name = "Gold Egg",
    Cost = 200,
    NoChina = true,
    PaidRandom = true,
    ProductID = 170762945,
    ChancesEggType = "Gold",
    Description = "Always hatches into\nan Epic, Legendary or Mythic bee!",
    Subtext = "(79% Epic, 20% Legendary, 1% Mythic)",
    Count = "",
    Icon = EggTypes.Get("Gold").Icon,
    Items = { {
            Category = "Eggs",
            Type = "Gold",
            Amount = 1
        } },
    Order = u1 + 1
};
u1 = v16.Order;

if not v16.DisplayName then
    v16.DisplayName = v16.Name;
end;

if type(v16.Items) ~= "function" then
    for _, v in ipairs(v16.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v16.Name] = v16;
local v17 = {
    Name = "Diamond Egg",
    Cost = 400,
    NoChina = true,
    PaidRandom = true,
    ProductID = 170763077,
    ChancesEggType = "Diamond",
    Description = "Always hatches into\na Legendary or Mythic bee!",
    Subtext = "(95% Legendary, 5% Mythic)",
    Count = "",
    Icon = EggTypes.Get("Diamond").Icon,
    Items = { {
            Category = "Eggs",
            Type = "Diamond",
            Amount = 1
        } },
    Order = u1 + 1
};
u1 = v17.Order;

if not v17.DisplayName then
    v17.DisplayName = v17.Name;
end;

if type(v17.Items) ~= "function" then
    for _, v in ipairs(v17.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v17.Name] = v17;
local v18 = {
    Name = "Star Egg",
    Cost = 800,
    NoChina = true,
    ProductID = 303245304,
    ChancesEggType = "Star",
    Limit = 5,
    PaidRandom = true,
    Description = "Always hatches into a\nGifted bee you don\'t currently have in your hive!",
    Subtext = "(Limit 5 per player.)",
    Count = "",
    Icon = EggTypes.Get("Star").Icon,
    Items = { {
            Category = "Eggs",
            Type = "Star",
            Amount = 1
        } },
    Order = u1 + 1
};
u1 = v18.Order;

if not v18.DisplayName then
    v18.DisplayName = v18.Name;
end;

if type(v18.Items) ~= "function" then
    for _, v in ipairs(v18.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v18.Name] = v18;
local v19 = {
    Name = "Mythic Egg",
    Cost = 1200,
    NoChina = true,
    ProductID = 970942413,
    ChancesEggType = "Mythic",
    PaidRandom = true,
    Limit = 3,
    Description = "Always hatches into a\nrandom Mythic Bee!",
    Subtext = "(Limit 3 per player.)",
    Count = "",
    Icon = EggTypes.Get("Mythic").Icon,
    Items = { {
            Category = "Eggs",
            Type = "Mythic",
            Amount = 1
        } },
    Order = u1 + 1
};
u1 = v19.Order;

if not v19.DisplayName then
    v19.DisplayName = v19.Name;
end;

if type(v19.Items) ~= "function" then
    for _, v in ipairs(v19.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v19.Name] = v19;
local v20 = {
    Name = "Ticket",
    Cost = 10,
    ProductID = 202461905,
    Description = "Used to activate and purchase various things in the game.",
    Subtext = "",
    Count = "",
    Icon = EggTypes.Get("Ticket").Icon,
    Items = { {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        } },
    Order = u1 + 1
};
u1 = v20.Order;

if not v20.DisplayName then
    v20.DisplayName = v20.Name;
end;

if type(v20.Items) ~= "function" then
    for _, v in ipairs(v20.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v20.Name] = v20;
local v21 = {
    Name = "100 Tickets",
    Cost = 400,
    ProductID = 202465438,
    Description = "A value pack of tickets!",
    Subtext = "(x2.5 Value. 4 Per Ticket.)",
    Count = "x100",
    Icon = EggTypes.Get("Ticket").Icon,
    Items = { {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 100
        } },
    Order = u1 + 1
};
u1 = v21.Order;

if not v21.DisplayName then
    v21.DisplayName = v21.Name;
end;

if type(v21.Items) ~= "function" then
    for _, v in ipairs(v21.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v21.Name] = v21;
local v22 = {
    Name = "510 Tickets",
    Cost = 1700,
    ProductID = 227847161,
    Description = "A value pack of tickets!",
    Subtext = "(x3 Value. 3⅓ Per Ticket.)",
    Count = "x510",
    Icon = EggTypes.Get("Ticket").Icon,
    Items = { {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 510
        } },
    Order = u1 + 1
};
u1 = v22.Order;

if not v22.DisplayName then
    v22.DisplayName = v22.Name;
end;

if type(v22.Items) ~= "function" then
    for _, v in ipairs(v22.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v22.Name] = v22;
local v23 = {
    Name = "1800 Tickets",
    Cost = 4500,
    ProductID = 415655099,
    Description = "A value pack of tickets!",
    Subtext = "(x4 Value. 2.5 Per Ticket.)",
    Count = "x1800",
    Icon = EggTypes.Get("Ticket").Icon,
    Items = { {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1800
        } },
    Order = u1 + 1
};
u1 = v23.Order;

if not v23.DisplayName then
    v23.DisplayName = v23.Name;
end;

if type(v23.Items) ~= "function" then
    for _, v in ipairs(v23.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v23.Name] = v23;
local v24 = {
    Name = "Ticket Voucher",
    Cost = 400,
    ProductID = 3488694052,
    Icon = "rbxassetid://75051295977155",
    Description = "Can be redeemed for 100 Tickets. Only 1 may be redeemed per day.",
    Subtext = "(This is a tradable voucher.)",
    Count = "",
    Items = { {
            Category = "Sticker",
            Type = "Ticket Voucher",
            Amount = 1,
            OpenMenu = true
        } },
    Order = u1 + 1
};
u1 = v24.Order;

if not v24.DisplayName then
    v24.DisplayName = v24.Name;
end;

if type(v24.Items) ~= "function" then
    for _, v in ipairs(v24.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v24.Name] = v24;
local v25 = {
    Name = "Royal Jelly",
    Cost = 45,
    Order = 4,
    NoChina = true,
    PaidRandom = true,
    ProductID = 170765883,
    ChancesEggType = "RoyalJelly",
    Description = "Transforms a bee\'s type.",
    Subtext = "(69.996% Rare, 27% Epic, 3% Legendary, 0.004% Mythic)",
    Count = "",
    Icon = EggTypes.Get("RoyalJelly").Icon,
    Items = { {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 1
        } },
    Order = u1 + 1
};
u1 = v25.Order;

if not v25.DisplayName then
    v25.DisplayName = v25.Name;
end;

if type(v25.Items) ~= "function" then
    for _, v in ipairs(v25.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v25.Name] = v25;
local v26 = {
    Name = "10 Royal Jellies",
    Cost = 300,
    NoChina = true,
    PaidRandom = true,
    Order = 5,
    ProductID = 170766068,
    ChancesEggType = "RoyalJelly",
    Description = "A value pack of Royal Jellies.",
    Subtext = "(33% Discount)",
    Count = "x10",
    Icon = EggTypes.Get("RoyalJelly").Icon,
    Items = { {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 10
        } },
    Order = u1 + 1
};
u1 = v26.Order;

if not v26.DisplayName then
    v26.DisplayName = v26.Name;
end;

if type(v26.Items) ~= "function" then
    for _, v in ipairs(v26.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v26.Name] = v26;
local v27 = {
    Name = "Magic Bean",
    Cost = 30,
    ProductID = 415654788,
    PaidRandom = true,
    Description = "Activate to plant a random Sprout in a field. Collect pollen to make it grow - once it\'s done you win prizes!",
    Subtext = "",
    Count = "",
    Icon = EggTypes.Get("MagicBean").Icon,
    Items = { {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 1
        } },
    Order = u1 + 1
};
u1 = v27.Order;

if not v27.DisplayName then
    v27.DisplayName = v27.Name;
end;

if type(v27.Items) ~= "function" then
    for _, v in ipairs(v27.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v27.Name] = v27;
local v28 = {
    Name = "10 Magic Beans",
    Cost = 200,
    ProductID = 765937696,
    PaidRandom = true,
    Description = "A value pack of Magic Beans.",
    Subtext = "(33% Discount)",
    Count = "x10",
    Icon = EggTypes.Get("MagicBean").Icon,
    Items = { {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 10
        } },
    Order = u1 + 1
};
u1 = v28.Order;

if not v28.DisplayName then
    v28.DisplayName = v28.Name;
end;

if type(v28.Items) ~= "function" then
    for _, v in ipairs(v28.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v28.Name] = v28;
local v29 = {
    Name = "Sticker Planter",
    Cost = 100,
    ProductID = 1728457167,
    PaidRandom = true,
    Tradable = true,
    Description = "Grows in around 3 hours playtime. Grants Nectar, Stickers (at least 5), and more. Always spawns a Rare Puffshroom (or better)!",
    Subtext = "(Requires 20 bees to purchase. Limit 10.)",
    StatReqsMsg = "You must have 20 or more bees to purchase a Sticker Planter.",
    Limit = 10,
    Count = "",
    Icon = EggTypes.Get("StickerPlanter").Icon,
    StatReqs = { {
            Type = "Have Bees",
            Amount = 20
        } },
    Items = { {
            Category = "Eggs",
            Type = "StickerPlanter",
            Amount = 1,
            IgnoreCap = true
        } },
    Order = u1 + 1
};
u1 = v29.Order;

if not v29.DisplayName then
    v29.DisplayName = v29.Name;
end;

if type(v29.Items) ~= "function" then
    for _, v in ipairs(v29.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v29.Name] = v29;
local v30 = {
    Name = "Night Bell",
    Cost = 80,
    ProductID = 438400001,
    Description = "Summons nighttime. A Moon Sprout and a wild Vicious Bee are guaranteed to appear.",
    Subtext = "",
    Count = "",
    Icon = EggTypes.Get("NightBell").Icon,
    Items = { {
            Category = "Eggs",
            Type = "NightBell",
            Amount = 1
        } },
    Order = u1 + 1
};
u1 = v30.Order;

if not v30.DisplayName then
    v30.DisplayName = v30.Name;
end;

if type(v30.Items) ~= "function" then
    for _, v in ipairs(v30.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v30.Name] = v30;
local v31 = {
    Name = "Honey Pouch",
    Cost = 25,
    ProductID = 170763462,
    Description = "Instantly gain 10,000 Honey.",
    Subtext = "",
    Count = "x10,000",
    Icon = Texture,
    InvalidPlaceTypes = {
        ["Classic Minigame"] = true
    },
    Items = { {
            Category = "Honey",
            Amount = 10000,
            Alert = true,
            Logged = true
        } },
    Order = u1 + 1
};
u1 = v31.Order;

if not v31.DisplayName then
    v31.DisplayName = v31.Name;
end;

if type(v31.Items) ~= "function" then
    for _, v in ipairs(v31.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v31.Name] = v31;
local v32 = {
    Name = "Honey Sack",
    Cost = 300,
    ProductID = 170763818,
    Description = "Instantly gain 250,000 Honey.",
    Subtext = "",
    Count = "x250,000",
    Icon = Texture,
    InvalidPlaceTypes = {
        ["Classic Minigame"] = true
    },
    Items = { {
            Category = "Honey",
            Amount = 250000,
            Alert = true,
            Logged = true
        } },
    Order = u1 + 1
};
u1 = v32.Order;

if not v32.DisplayName then
    v32.DisplayName = v32.Name;
end;

if type(v32.Items) ~= "function" then
    for _, v in ipairs(v32.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v32.Name] = v32;
local v33 = {
    Name = "Honey Chest",
    Cost = 800,
    ProductID = 170764451,
    Description = "Instantly gain 1,000,000 Honey.",
    Subtext = "",
    Count = "x1,000,000",
    Icon = Texture,
    InvalidPlaceTypes = {
        ["Classic Minigame"] = true
    },
    Items = { {
            Category = "Honey",
            Amount = 1000000,
            Alert = true,
            Logged = true
        } },
    Order = u1 + 1
};
u1 = v33.Order;

if not v33.DisplayName then
    v33.DisplayName = v33.Name;
end;

if type(v33.Items) ~= "function" then
    for _, v in ipairs(v33.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v33.Name] = v33;
local v34 = {
    Name = "Honey Vault",
    Cost = 1700,
    ProductID = 170765430,
    Description = "Instantly gain 5,000,000 Honey.",
    Subtext = "",
    Count = "x5,000,000",
    Icon = Texture,
    InvalidPlaceTypes = {
        ["Classic Minigame"] = true
    },
    Items = { {
            Category = "Honey",
            Amount = 5000000,
            Alert = true,
            Logged = true
        } },
    Order = u1 + 1
};
u1 = v34.Order;

if not v34.DisplayName then
    v34.DisplayName = v34.Name;
end;

if type(v34.Items) ~= "function" then
    for _, v in ipairs(v34.Items) do
        v.Unfarmed = true;
    end;
end;

u2[v34.Name] = v34;
local PolicyService = game:GetService("PolicyService");
local LocalPlayer = game:GetService("Players").LocalPlayer;
local v35 = nil;
local v36 = nil;

if LocalPlayer then
    local success, result = pcall(function() -- Line: 3719
        -- upvalues: PolicyService (copy), LocalPlayer (copy)
        return PolicyService:GetPolicyInfoForPlayerAsync(LocalPlayer);
    end);

    if success then
        v35 = result.ArePaidRandomItemsRestricted and true or v35;

        if not result.IsPaidItemTradingAllowed then
            v36 = true;
        end;
    else
        warn("PolicyService error: " .. result);
        v35 = true;
        v36 = true;
    end;
end;

local PlaceType = require(game.ReplicatedFirst.PlaceInfo).PlaceType;

for i, v in pairs(u2) do
    v.Name = i;

    if v.PassId then
        v.PassID = v.PassId;
    end;

    if v.ProductId then
        v.ProductID = v.ProductId;
    end;

    v.PassId = v.PassID;
    v.ProductId = v.ProductID;

    if v.PassID then
        v.Unique = true;
    end;

    if v.InvalidPlaceTypes and v.InvalidPlaceTypes[PlaceType] then
        v.ProductID = 0;
        v.PassId = 0;
    end;

    if v35 and v.PaidRandom then
        v.Hidden = true;
    end;

    if v.PaidRandomRestrictedOnly and (LocalPlayer and not v35) then
        v.Hidden = true;
    end;

    if v36 and v.Tradable then
        v.Hidden = true;
    end;
end;

return u2;