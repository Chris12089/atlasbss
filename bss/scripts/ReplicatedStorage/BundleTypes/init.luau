-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {};
u1.Types = u2;
local _ = game.ReplicatedStorage.Xmas2020Deadline.Value;
local _ = game.ReplicatedStorage.Xmas2021Deadline.Value;
local _ = game.ReplicatedStorage.Xmas2022Deadline.Value;

for _, child in ipairs(script:GetChildren()) do
    local v3 = require(child);

    for i, v in pairs(v3) do
        u2[i] = v;
    end;
end;

local BeeBearsCatalog26 = script:FindFirstChild("BeeBearsCatalog26");

if BeeBearsCatalog26 and not game.ReplicatedFirst.IsBeesmas.Value then
    for _, v in pairs(require(BeeBearsCatalog26)) do
        if type(v) == "table" then
            v.Expiration = 0;
        end;
    end;
end;

u1.XMAS_SORTED_LIST_24B = { "Xmas Present 24B", "Xmas Starter Sampler Pack 24B", "Xmas Balloon Bundle 24B", "Xmas Basic Bean Bundle 24B", "Xmas Shiny Bundle 24B", "Xmas Tempting Treat Pack 24B", "Xmas Candlewax Bundle 24B", "Xmas Peppermint Bundle 24B", "Xmas Planter Sampler Pack 24B", "Xmas Poinsettia Pack 24B", "Xmas Critter Comforts Pack 24B", "Xmas Brilliant Beesmas Bundle 24B", "Xmas Island Bundle 24B", "Xmas Musical Megabundle 24B", "Xmas Royal Blue Bundle 24B", "Xmas Reindeer Games Pack 24B", "Xmas Beans-mas Boosting Bundle 24B", "Xmas Triumphant Turp Pack 24B", "Xmas Silver Egg 24B", "Xmas Gold Egg 24B", "Xmas Diamond Egg 24B", "Xmas Mythic Egg 24B", "Xmas Gifted Silver Egg 24B", "Xmas Gifted Gold Egg 24B", "Xmas Gifted Diamond Egg 24B", "Xmas Gifted Mythic Egg 24B", "Xmas Star Treat 24B", "Xmas Super Smoothies 24B", "Xmas Wavy Festive Hive Skin 24B", "Xmas Flying Festive Bee Sticker 24B" };
u1.XMAS_SORTED_LIST_24 = {
    "Xmas Present 24",
    "Xmas Ticket Planter 24",
    "Xmas Festive Planter 24",
    "Xmas Crafts Bundle 24",
    "Xmas Radioactive Bundle 24",
    "Xmas Quick Conversion Bundle 24",
    "Xmas Violet Bundle 24",
    "Xmas Dice Bundle 24",
    "Xmas Blinding Bundle 24",
    "Xmas Percussive Bundle 24",
    "Xmas Fanfare Bundle 24",
    "Xmas Royal Winter Bundle 24",
    "Xmas Sticker Bundle 24",
    "Xmas Festive Bundle 24",
    "Xmas Tropical Bundle 24",
    "Xmas Pea Bundle 24",
    "Xmas Blessed Bean Bundle 24",
    "Xmas Merry Mondo Bundle 24",
    "Xmas Royal Jelly 24",
    "Xmas Star Jelly 24",
    "Xmas Silver Egg 24",
    "Xmas Gold Egg 24",
    "Xmas Diamond Egg 24",
    "Xmas Mythic Egg 24",
    "Xmas Star Treat 24",
    "Xmas Reindeer Antlers 24",
    "Xmas Super Smoothies 24",
    "Xmas Rubber Duck 24",
    "Xmas Leaf Sticker 24",
    "Xmas Coffee Mug 24",
    "Xmas Simple Sun 24",
    "Xmas Simple Mountain 24",
    "Xmas Window 24",
    "Xmas Traffic Light 24",
    "Xmas Pale Heart 24",
    "Xmas Waxing Crescent Moon 24",
    "Xmas Tool Sticker 24",
    "Xmas Pink Cupcake 24",
    "Xmas Spore Covered Puffshroom 24",
    "Xmas Blob Bumble Bee 24",
    "Xmas Walking Stick Nymph 24",
    "Xmas Random Star Sign 24"
};
u1.XMAS_SORTED_LIST_22 = { "Xmas White Drive 22", "Xmas Present 22", "Xmas Ticket Planter 22", "Xmas Festive Planter 22", "Xmas Coconuts 22", "Xmas Glitter 22", "Xmas Whirling Bundle 22", "Xmas Booster Bundle 22", "Xmas Refreshing Bundle 22", "Xmas Balloon Bundle 22", "Xmas Brass Bundle 22", "Xmas Kazoo Bundle 22", "Xmas Anti-Ant Bundle 22", "Xmas Robotic Bundle 22", "Xmas Candlelight Bundle 22", "Xmas Charming Bundle 22", "Xmas Angelic Bundle 22", "Xmas Glitching Bundle 22", "Xmas Blessed Bean Bundle 22", "Xmas Hefty Honeyday Bundle 22", "Xmas Reindeer Antlers 22", "Xmas Royal Jelly 22", "Xmas Star Jelly 22", "Xmas Silver Egg 22", "Xmas Diamond Egg 22", "Xmas Mythic Egg 22", "Xmas Star Treat 22", "Xmas Super Smoothies 22" };
u1.XMAS_SORTED_LIST_21 = { "Xmas Present 21", "Xmas Ticket Planter 21", "Xmas Festive Planter 21", "Xmas Honeysuckle Bundle 21", "Xmas Extract Bundle 21", "Xmas Balloon Bundle 21", "Xmas Night Bundle 21", "Xmas Beequip Bundle 21", "Xmas Loaded Bundle 21", "Xmas Bean Bundle 21", "Xmas Waxy Bundle 21", "Xmas Festive Bundle 21", "Xmas Mondo Bundle 21", "Xmas Reindeer Antlers 2021", "Xmas Royal Jelly 21", "Xmas Star Jelly 21", "Xmas Silver Egg 21", "Xmas Gold Egg 21", "Xmas Diamond Egg 21", "Xmas Mythic Egg 21", "Xmas Glitter 21", "Xmas Atomic Treat 21", "Xmas Star Treat 21", "Xmas Super Smoothies 21" };
u1.XMAS_SORTED_LIST_25 = { "Xmas Present 25", "Xmas Cloud Bundle 25", "Xmas Bean Soup Bundle 25", "Xmas White Beesmas Bundle 25", "Xmas Festive Floral Bundle 25", "Xmas Night-Before Bundle 25", "Xmas Super Snowman Bundle 25", "Xmas Festive Fun Pack 25", "Xmas Poinsettia Bundle 25", "Xmas Saintly Puff Pack 25", "Xmas Pinecone Pack 25", "Xmas Season\'s Sharing Bundle 25", "Xmas Radioactive Bundle 25", "Xmas Snow Queen Bundle 25", "Xmas Rapid Reindeer Bundle 25", "Xmas Tempting Ticket Pack 25", "Xmas Triumphant Turp Pack 25", "Xmas Silver Egg 25", "Xmas Gold Egg 25", "Xmas Diamond Egg 25", "Xmas Mythic Egg 25", "Xmas Gifted Silver Egg 25", "Xmas Gifted Gold Egg 25", "Xmas Gifted Diamond Egg 25", "Xmas Gifted Mythic Egg 25", "Xmas Star Treat 25", "Xmas Super Smoothies 25", "Xmas Cyan Star 25", "Xmas Shining Star 25", "Xmas Black Star 25", "Xmas Wavy Festive Hive Skin 25", "Xmas Flying Festive Bee Sticker 25" };
u1.XMAS_SORTED_LIST_26 = { "Xmas Present 26", "Xmas Moondust Bundle 26", "Xmas Slot Swappers 26", "Xmas Red Balloon Bundle 26", "Xmas Gumdrops Bundle 26", "Xmas Season\'s Assortment 26", "Xmas Battlecry Bundle 26", "Xmas Festive Planter 26", "Xmas Beesmas Blooms 26", "Xmas Winter Princess Pack 26", "Xmas Drummer Boy Bundle 26", "Xmas Runes of Ruin 26", "Xmas Silent Night Bundle 26", "Xmas Beesmas Tree Bundle 26", "Xmas Big Boostin\' Bundle 26", "Xmas Purple Presents Pack 26", "Xmas Beesmas Bean Bundle 26", "Xmas Puppy\'s Reindeer Antlers 26", "Xmas Turpentine Trial 26", "Xmas Silver Egg 26", "Xmas Gold Egg 26", "Xmas Diamond Egg 26", "Xmas Mythic Egg 26", "Xmas Gifted Silver Egg 26", "Xmas Gifted Gold Egg 26", "Xmas Gifted Diamond Egg 26", "Xmas Gifted Mythic Egg 26", "Xmas Star Treat 26", "Xmas Super Smoothies 26", "Xmas Random Beesmas Light 26", "Xmas Wavy Festive Hive Skin 26", "Xmas Flying Festive Bee Sticker 26" };

for i = 1, 6 do
    u2["Dapper Bundle " .. i] = {
        Generator = "DapperShopGenerator",
        Tag = "DapBS" .. i
    };
    local _ = i;
end;

local function roboBearDriveCost(p4, p5, p6, p7) -- Line: 373
    -- upvalues: u1 (copy)
    if p7 and p7 > 1 then
        return nil;
    end;

    local v8 = (u1.PlayerStatsPurchaseCount(p4, p6) or 0) + 1;

    return {
        {
            Category = "Honey",
            Amount = 250000 * v8 * v8
        },
        {
            Category = "Eggs",
            Type = "Cog",
            Amount = 50
        }
    };
end;

local function roboBearGlitchedDriveCost(p9, p10, p11, p12) -- Line: 390
    -- upvalues: u1 (copy)
    if p12 and p12 > 1 then
        return nil;
    end;

    local v13 = (u1.PlayerStatsPurchaseCount(p9, p11) or 0) + 1;

    return {
        {
            Category = "Honey",
            Amount = 1000000 * v13 * v13
        },
        {
            Category = "Eggs",
            Type = "Cog",
            Amount = 100
        },
        {
            Category = "Eggs",
            Type = "RedDrive",
            Amount = 5
        },
        {
            Category = "Eggs",
            Type = "WhiteDrive",
            Amount = 5
        },
        {
            Category = "Eggs",
            Type = "BlueDrive",
            Amount = 5
        }
    };
end;

u2["Robo Bear White Drive"] = {
    Tag = "RBWDrive",
    DisplayName = "White Drive",
    Desc = "Grants the following boosts during a single round of Robo Bear\'s Challenge:\n\nx1.25 White Pollen\nx1.25 White Field Capacity\n+1 Colorless Bee Attack\n\n",
    ForwardCapacity = true,
    Icon = game.ReplicatedStorage.EggTypes.WhiteDriveIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "WhiteDrive",
            Amount = 1
        } },

    Cost = function(p14, p15) -- Line: 443, Name: Cost
        -- upvalues: roboBearDriveCost (copy)
        return roboBearDriveCost(p14, p15, "Robo Bear White Drive");
    end
};
u2["Robo Bear Red Drive"] = {
    Tag = "RBRDrive",
    DisplayName = "Red Drive",
    Desc = "Grants the following boosts during a single round of Robo Bear\'s Challenge:\n\nx1.25 Red Pollen\nx1.25 Red Field Capacity\n+1 Red Bee Attack\n\n",
    ForwardCapacity = true,
    Icon = game.ReplicatedStorage.EggTypes.WhiteDriveIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "RedDrive",
            Amount = 1
        } },

    Cost = function(p16, p17) -- Line: 464, Name: Cost
        -- upvalues: roboBearDriveCost (copy)
        return roboBearDriveCost(p16, p17, "Robo Bear Red Drive");
    end
};
u2["Robo Bear Blue Drive"] = {
    Tag = "RBBDrive",
    DisplayName = "Blue Drive",
    Desc = "Grants the following boosts during a single round of Robo Bear\'s Challenge:\n\nx1.25 Blue Pollen\nx1.25 Blue Field Capacity\n+1 Blue Bee Attack\n\n",
    ForwardCapacity = true,
    Icon = game.ReplicatedStorage.EggTypes.WhiteDriveIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "BlueDrive",
            Amount = 1
        } },

    Cost = function(p18, p19) -- Line: 486, Name: Cost
        -- upvalues: roboBearDriveCost (copy)
        return roboBearDriveCost(p18, p19, "Robo Bear Blue Drive");
    end
};
u2["Robo Bear Glitched Drive"] = {
    Tag = "RBGDrive",
    DisplayName = "Glitched Drive",
    Desc = "Grants the following boosts during a single round of Robo Bear\'s Challenge:\n\nx1.25 Pollen\nx1.25 Capacity\n+1 Bee Attack\n\n",
    ForwardCapacity = true,
    Requirements = { {
            Type = "Earned Gold Cog Amulet"
        } },
    Icon = game.ReplicatedStorage.EggTypes.WhiteDriveIcon.Texture,
    Packs = { {
            Category = "Eggs",
            Type = "GlitchedDrive",
            Amount = 1
        } },

    Cost = function(p20, p21) -- Line: 514, Name: Cost
        -- upvalues: roboBearGlitchedDriveCost (copy)
        return roboBearGlitchedDriveCost(p20, p21, "Robo Bear Glitched Drive");
    end
};
u2["Robo Bear Digital Bee"] = {
    Tag = "RBDigital",
    Limit = 1,
    Requirements = { {
            Type = "Earned Diamond Cog Amulet"
        } },

    DisplayName = function(p22, p23) -- Line: 529, Name: DisplayName
        local v24 = p22 or require(game.ReplicatedStorage.ClientStatCache):Get();

        return require(game.ReplicatedStorage.StatTools).HasEventBee(v24, "Digital") and "1000 Tickets" or "Digital Bee";
    end,

    Desc = function(p25, p26) -- Line: 546, Name: Desc
        local v27 = p25 or require(game.ReplicatedStorage.ClientStatCache):Get();

        return require(game.ReplicatedStorage.StatTools).HasEventBee(v27, "Digital") and "Because you already own Digital Bee, purchasing this will grant 1000 Tickets instead." or "A virtual bee with malfunctioning AI. Corrupts fields, hacks enemies, and duplicates the abilities of your hive!";
    end,

    Packs = function(p28, p29) -- Line: 562, Name: Packs
        if not p28 then
            if p29 then
                p28 = require(game.ServerStorage.PlayerTools).GetStats(p29);
            else
                p28 = require(game.ReplicatedStorage.ClientStatCache):Get();
            end;
        end;

        return require(game.ReplicatedStorage.StatTools).HasEventBee(p28, "Digital") and { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 1000
            } } or { {
                Category = "Eggs",
                Type = "DigitalBee",
                Amount = 1
            } };
    end,

    Cost = { {
            Category = "Honey",
            Type = "RedDrive",
            Amount = 7777777
        }, {
            Category = "Eggs",
            Type = "RedDrive",
            Amount = 5
        }, {
            Category = "Eggs",
            Type = "BlueDrive",
            Amount = 5
        }, {
            Category = "Eggs",
            Type = "WhiteDrive",
            Amount = 5
        }, {
            Category = "Eggs",
            Type = "GlitchedDrive",
            Amount = 5
        } }
};

for i, v in pairs(u2) do
    if v.Generator then
        local CyclingShopTools = require(game.ReplicatedStorage.ShopTools.CyclingShopTools);

        function v.Icon(p30, p31) -- Line: 611
            -- upvalues: CyclingShopTools (copy), i (copy)
            local BundleInfo = CyclingShopTools.GetBundleInfo(i, p31);

            if BundleInfo then
                return BundleInfo.Icon;
            end;

            return nil;
        end;

        function v.DisplayName(p32, p33) -- Line: 617
            -- upvalues: CyclingShopTools (copy), i (copy)
            local BundleInfo = CyclingShopTools.GetBundleInfo(i, p33);

            return BundleInfo and (BundleInfo.DisplayName or "Loading...") or "Loading...";
        end;

        function v.Packs(p34, p35) -- Line: 623
            -- upvalues: CyclingShopTools (copy), i (copy)
            local BundleInfo = CyclingShopTools.GetBundleInfo(i, p35);

            if BundleInfo then
                return BundleInfo.Packs;
            end;

            return nil;
        end;

        function v.Cost(p36, p37) -- Line: 644
            -- upvalues: CyclingShopTools (copy), i (copy)
            local BundleInfo = CyclingShopTools.GetBundleInfo(i, p37);

            if BundleInfo then
                return BundleInfo.Cost;
            end;

            return nil;
        end;

        function v.Desc(p38, p39) -- Line: 650
            -- upvalues: CyclingShopTools (copy), i (copy)
            local BundleInfo = CyclingShopTools.GetBundleInfo(i, p39);

            return not BundleInfo and "Error" or BundleInfo.Desc;
        end;
    end;
end;

local v40 = {};
v40.__index = v40;
local v41 = {};

for i, v in pairs(u2) do
    setmetatable(v, v40);
    v.Name = i;

    if not v.Tag then
        error("bundle " .. tostring(i) .. " has no tag");
    end;

    if v41[v.Tag] then
        error("multiple bundles share tag " .. tostring(v.Tag));
    end;

    v41[v.Tag] = v;

    if not v.Generator then
        if not v.Icon then
            v.Icon = "rbxassetid://1471846464";
        end;

        if not v.DisplayName then
            v.DisplayName = i;
        end;

        if not v.Cost then
            error("bundle " .. v.DisplayName .. " has no cost");
        end;
    end;
end;

function v40.GetDescription(p42, p43, p44) -- Line: 705
    local Desc = p42.Desc;

    if type(Desc) == "function" then
        Desc = Desc(p43, p44);
    end;

    return Desc;
end;

function v40.MakeCost(p45, p46, p47, p48, p49) -- Line: 727
    local Cost = p45.Cost;

    if not Cost then
        return nil;
    end;

    local v50;

    if type(Cost) == "function" then
        Cost = Cost(p46, p48, p49);

        if not Cost then
            return nil;
        end;

        v50 = false;
    else
        v50 = true;
    end;

    if not p47 then
        Cost = {};

        for _, v in ipairs(Cost) do
            local v51 = {};

            for i, v2 in pairs(v) do
                v51[i] = v2;
            end;

            v51.Alert = true;
            v51.Logged = true;
            v51.Mute = nil;
            table.insert(Cost, v51);
        end;

        if v50 and (p49 and p49 > 1) then
            for _, v in ipairs(Cost) do
                v.Amount = (v.Amount or 1) * p49;
            end;
        end;
    end;

    return Cost;
end;

function v40.MakePacks(p52, p53, p54, p55) -- Line: 779
    local Packs = p52.Packs;

    if not Packs then
        return nil;
    end;

    if type(Packs) == "function" then
        Packs = Packs(p53, p55);
    end;

    local v56;

    if p54 then
        v56 = Packs;
    else
        local DeepCopy = require(game.ReplicatedStorage.DeepCopy);
        v56 = {};

        for _, v in ipairs(Packs) do
            local v57 = DeepCopy(v);
            local _ = #Packs > 1;
            v57.Alert = true;
            v57.Logged = true;
            table.insert(v56, v57);
        end;
    end;

    return v56;
end;

function v40.PlayerStatsToCount(p58, p59) -- Line: 825
    -- upvalues: u1 (copy)
    return u1.PlayerStatsPurchaseCount(p59, p58.Name);
end;

function v40.PlayerStatsLimitExceeded(p60, p61, p62) -- Line: 829
    local BundleInfo = require(game.ReplicatedStorage.ShopTools.CyclingShopTools).GetBundleInfo(p60.Name, p62);

    if BundleInfo and BundleInfo.CycleCount >= BundleInfo.CycleLimit then
        return true;
    end;

    if p60.Limit then
        return p60:PlayerStatsToCount(p61) >= p60.Limit;
    end;

    return false;
end;

function v40.CanGiveToPlayerStats(p63, p64, p65) -- Line: 854
    return require(game.ReplicatedStorage.ItemPackages.Bundle).CanGive({
        Category = "Bundle",
        Amount = 1,
        Type = p63.Name
    }, p64, p65);
end;

function v40.PlayerStatsIncrement(p66, p67, p68, p69) -- Line: 863
    -- upvalues: u1 (copy)
    return u1.PlayerStatsIncrementPurchaseCount(p67, p68, p66.Name, p69);
end;

function v40.GetExpiration(p70, p71) -- Line: 870
    if p70.Expiration then
        return p70.Expiration, "Offer ends in:";
    end;

    if not p70.Generator then
        return nil;
    end;

    local BundleInfo = require(game.ReplicatedStorage.ShopTools.CyclingShopTools).GetBundleInfo(p70.Name, p71);
    local v72 = BundleInfo and BundleInfo.NextUpdate;

    if v72 then
        return v72, "Offer ends in:";
    end;

    return nil;
end;

function v40.GetPurchaseRequirements(p73, p74) -- Line: 896
    if not p73.Generator then
        return p73.Requirements;
    end;

    local BundleInfo = require(game.ReplicatedStorage.ShopTools.CyclingShopTools).GetBundleInfo(p73.Name, p74);

    if BundleInfo then
        return BundleInfo.Requirements;
    end;

    return nil;
end;

function u1.Get(p75) -- Line: 920
    -- upvalues: u2 (copy)
    return u2[p75];
end;

function u1.PlayerStatsCounts(p76) -- Line: 925
    local Bundles = p76.Totals.Bundles;

    if not Bundles then
        Bundles = {};
        p76.Totals.Bundles = Bundles;
    end;

    return Bundles;
end;

function u1.PlayerStatsPurchaseCount(p77, p78) -- Line: 937
    -- upvalues: u1 (copy)
    local v79 = u1.Get(p78);

    return v79 and (u1.PlayerStatsCounts(p77)[v79.Tag] or 0) or 0;
end;

function u1.PlayerStatsIncrementPurchaseCount(p80, p81, p82, p83) -- Line: 948
    -- upvalues: u1 (copy)
    local v84 = u1.Get(p82);

    if not v84 then
        return false;
    end;

    local v85 = u1.PlayerStatsCounts(p80);
    v85[v84.Tag] = (v85[v84.Tag] or 0) + (p83 or 1);

    if p81 then
        require(game.ServerStorage.ServerCyclingShopTools).IncrementPurchaseCount(p82, p81);
    end;

    return true;
end;

return u1;