-- Decompiled with Potassium's decompiler.

local Quests = require(game.ReplicatedStorage.Quests);
require(game.ReplicatedStorage.StatModifiers);
local TaskTypes = Quests:GetTaskTypes();
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
local u1 = {
    NumTiers = 4,
    MaxNumTiers = 5
};
local u2 = { "Junior", "Cadet", "Hotshot", "Ace", "Master", "Grandmaster" };
u1.TierTickets = { 5, 10, 15, 25, 40 };
local u3 = { 1, 10, 100, 1000, 20000 };
local u4 = {};
local u5 = {};

local function pushSet(p6, p7) -- Line: 47
    -- upvalues: u4 (copy), u5 (copy)
    p7.Name = p6;
    u4[p6] = p7;

    if not p7.Count then
        p7.Count = 4;
    end;

    table.insert(u5, p7);
end;

local v8 = {
    Count = 5,
    BonusName = "Convert Rate",
    Task = {
        Type = "Make Honey",
        Amount = 1000000
    },
    Bonus = {
        Type = "BaseProductionRate",
        Op = "Mul",
        Value = { 1.3, 1.6, 1.9, 2.2, 2.5 }
    },
    BonusLabels = { "x1.3", "x1.6", "x1.9", "x2.2", "x2.5" },
    BadgeIDs = { 1749468648, 1749519033, 1749523673, 1749534539, 2124426329 },
    Name = "Honey"
};
u4.Honey = v8;

if not v8.Count then
    v8.Count = 4;
end;

table.insert(u5, v8);
local v9 = {
    Count = 5,
    BonusName = "Capacity",
    Task = {
        Type = "Complete Quests",
        Amounts = { 10, 50, 250, 1000, 5000 }
    },
    Bonus = {
        Type = "ContainerSpaceMultiplier",
        Op = "Mul",
        Value = { 1.25, 1.5, 1.75, 2, 2.25 }
    },
    BonusLabels = { "x1.25", "x1.5", "x1.75", "x2.0", "x2.25" },
    BadgeIDs = { 1873772794, 1873774367, 1873775257, 1873779975, 2124464509 },
    Name = "Quest"
};
u4.Quest = v9;

if not v9.Count then
    v9.Count = 4;
end;

table.insert(u5, v9);
local v10 = {
    Count = 5,
    BonusName = "Critical Power",
    Task = {
        Type = "Earn Battle Points",
        Amount = 100,
        Amounts = { 100, 1000, 10000, 50000, 500000 }
    },
    Bonus = {
        Type = "CriticalPower",
        Op = "Add",
        Value = { 0.1, 0.2, 0.4, 0.7, 1 }
    },
    BonusLabels = { "+10%", "+20%", "+40%", "+70%", "+100%" },
    BadgeIDs = { 1749564142, 1749566481, 1749568562, 1749570424, 2124426330 },
    Name = "Battle"
};
u4.Battle = v10;

if not v10.Count then
    v10.Count = 4;
end;

table.insert(u5, v10);
local v11 = {
    Count = 5,
    BonusName = "Capacity",
    Task = {
        Type = "Collect Tokens",
        Tag = "Ability",
        Amounts = { 2500, 25000, 100000, 1000000, 5000000 }
    },
    Bonus = {
        Type = "ContainerSpace",
        Op = "Add",
        Value = { 25000, 50000, 100000, 150000, 250000 }
    },
    BonusLabels = { "+25k", "+50k", "+100k", "+150k", "+250k" },
    BadgeIDs = { 1874442964, 1874445609, 1874446720, 1874447816, 2124426331 },
    Name = "Ability"
};
u4.Ability = v11;

if not v11.Count then
    v11.Count = 4;
end;

table.insert(u5, v11);
local v12 = {
    Count = 5,
    BonusName = "Honey Per Pollen",
    Task = {
        Type = "Collect Goo",
        Tag = "Ability",
        Amount = 500000
    },
    Bonus = {
        Type = "PollenValue",
        Op = "Add",
        Value = { 0.02, 0.04, 0.06, 0.08, 0.1 }
    },
    BonusLabels = { "+2%", "+4%", "+6%", "+8%", "+10%" },
    BadgeIDs = { 1874484250, 1874485358, 1874486035, 1874487127, 2124426332 },
    Name = "Goo"
};
u4.Goo = v12;

if not v12.Count then
    v12.Count = 4;
end;

table.insert(u5, v12);
local v13 = {
    Count = 5,
    BonusName = "Bee Movespeed",
    Task = {
        Type = "Playtime",
        Amounts = { 28800, 86400, 604800, 2592000, 8640000 }
    },
    Bonus = {
        Type = "BeeMovespeedMultiplier",
        Op = "Add",
        Value = { 0.01, 0.02, 0.03, 0.04, 0.05 }
    },
    ValueString = require(game.ReplicatedStorage.MinuteString),
    BonusLabels = { "+1%", "+2%", "+3%", "+4%", "+5%" },
    BadgeIDs = { 2124443228, 2124443229, 2124443230, 2124443231, 2124443232 },
    Name = "Playtime"
};
u4.Playtime = v13;

if not v13.Count then
    v13.Count = 4;
end;

table.insert(u5, v13);
local v14 = {
    Count = 5,
    BonusName = "Pollen from Bee Gathering",
    Task = {
        Type = "Sticker Stack Height",
        Amounts = { 25, 50, 100, 250, 500 }
    },
    Bonus = {
        Type = "PollenBonus",
        Op = "Add",
        Value = { 0.05, 0.1, 0.15, 0.2, 0.25 },
        Params = {
            Tag = "Bee Gather"
        }
    },
    BonusLabels = { "+5%", "+10%", "+15%", "+20%", "+25%" },
    BadgeIDs = { 1816438215050824, 3832080365950522, 1043631905764417, 2330873832463422, 4168771208353755 },
    Name = "Sticker Stack"
};
u4["Sticker Stack"] = v14;

if not v14.Count then
    v14.Count = 4;
end;

table.insert(u5, v14);
local v15 = {
    Count = 5,
    BonusName = "Lob Pollen",
    Task = {
        Type = "Discover Hive Combos",
        Amounts = { 5, 20, 50, 100, 200 }
    },
    Bonus = {
        Type = "PollenBonus",
        Op = "Add",
        Value = { 0.1, 0.2, 0.3, 0.4, 0.5 },
        Params = {
            Tag = "Lob"
        }
    },
    BonusLabels = { "+10%", "+20%", "+30%", "+40%", "+50%" },
    BadgeIDs = { 1599730014801648, 2389833899589074, 269090762204844, 1676101355948473, 2129046049145373 },
    Name = "Hive Combo"
};
u4["Hive Combo"] = v15;

if not v15.Count then
    v15.Count = 4;
end;

table.insert(u5, v15);
local v16 = {
    Count = 5,
    BonusName = "Capacity",
    Task = {
        Type = "Collect Pollen",
        Zone = "Sunflower Field",
        Amount = 250000
    },
    Bonus = {
        Type = "ContainerSpaceMultiplier",
        Op = "Add",
        Value = { 0.1, 0.2, 0.3, 0.4, 0.5 }
    },
    BonusLabels = { "+10%", "+20%", "+30%", "+40%", "+50%" },
    BadgeIDs = { 1749604083, 1749606287, 1749608577, 1749610498, 2124426333 },
    Name = "Sunflower"
};
u4.Sunflower = v16;

if not v16.Count then
    v16.Count = 4;
end;

table.insert(u5, v16);
local v17 = {
    Count = 5,
    BonusName = "Honey At Hive",
    Task = {
        Type = "Collect Pollen",
        Zone = "Dandelion Field",
        Amount = 250000
    },
    Bonus = {
        Type = "HoneyAtHive",
        Op = "Add",
        Value = { 0.03, 0.06, 0.09, 0.12, 0.15 }
    },
    BonusLabels = { "+3%", "+6%", "+9%", "+12%", "+15%" },
    BadgeIDs = { 1749628495, 1749630489, 1749631489, 1749632737, 2124426334 },
    Name = "Dandelion"
};
u4.Dandelion = v17;

if not v17.Count then
    v17.Count = 4;
end;

table.insert(u5, v17);
local v18 = {
    Count = 5,
    BonusName = "Instant Red Conversion",
    Task = {
        Type = "Collect Pollen",
        Zone = "Mushroom Field",
        Amount = 250000
    },
    Bonus = {
        Type = "PollenConversion",
        Op = "Add",
        Value = { 0.03, 0.06, 0.09, 0.12, 0.15 },
        Params = {
            Color = "Red"
        }
    },
    BonusLabels = { "+3%", "+6%", "+9%", "+12%", "+15%" },
    BadgeIDs = { 1749673718, 1749675237, 1749676247, 1749677419, 2124426335 },
    Name = "Mushroom"
};
u4.Mushroom = v18;

if not v18.Count then
    v18.Count = 4;
end;

table.insert(u5, v18);
local v19 = {
    Count = 5,
    BonusName = "Instant Blue Conversion",
    Task = {
        Type = "Collect Pollen",
        Zone = "Blue Flower Field",
        Amount = 250000
    },
    Bonus = {
        Type = "PollenConversion",
        Op = "Add",
        Value = { 0.03, 0.06, 0.09, 0.12, 0.15 },
        Params = {
            Color = "Blue"
        }
    },
    BonusLabels = { "+3%", "+6%", "+9%", "+12%", "+15%" },
    BadgeIDs = { 1749679114, 1749680097, 1749680902, 1749681692, 2124426336 },
    Name = "Blue Flower"
};
u4["Blue Flower"] = v19;

if not v19.Count then
    v19.Count = 4;
end;

table.insert(u5, v19);
local v20 = {
    Count = 5,
    BonusName = "Loot Luck",
    Task = {
        Type = "Collect Pollen",
        Zone = "Clover Field",
        Amount = 250000
    },
    Bonus = {
        Type = "Luck",
        Op = "Add",
        Value = { 0.1, 0.2, 0.3, 0.4, 0.5 }
    },
    BonusLabels = { "+10%", "+20%", "+30%", "+40%", "+50%" },
    BadgeIDs = { 1749684261, 1749685928, 1749686750, 1749688211, 2124426337 },
    Name = "Clover"
};
u4.Clover = v20;

if not v20.Count then
    v20.Count = 4;
end;

table.insert(u5, v20);
local v21 = {
    Count = 5,
    BonusName = "White Pollen",
    Task = {
        Type = "Collect Pollen",
        Zone = "Spider Field",
        Amount = 250000
    },
    Bonus = {
        Type = "PollenBonus",
        Op = "Add",
        Value = { 0.1, 0.15, 0.2, 0.25, 0.3 },
        Params = {
            Color = "White"
        }
    },
    BonusLabels = { "+10%", "+15%", "+20%", "+25%", "+30%" },
    BadgeIDs = { 1749770193, 1749771674, 1749772538, 1749773617, 2124426338 },
    Name = "Spider"
};
u4.Spider = v21;

if not v21.Count then
    v21.Count = 4;
end;

table.insert(u5, v21);
local v22 = {
    Count = 5,
    BonusName = "Red Pollen",
    Task = {
        Type = "Collect Pollen",
        Zone = "Strawberry Field",
        Amount = 250000
    },
    Bonus = {
        Type = "PollenBonus",
        Op = "Add",
        Value = { 0.05, 0.1, 0.15, 0.2, 0.25 },
        Params = {
            Color = "Red"
        }
    },
    BonusLabels = { "+5%", "+10%", "+15%", "+20%", "+25%" },
    BadgeIDs = { 1749775523, 1749776451, 1749777194, 1749779193, 2124426339 },
    Name = "Strawberry"
};
u4.Strawberry = v22;

if not v22.Count then
    v22.Count = 4;
end;

table.insert(u5, v22);
local v23 = {
    Count = 5,
    BonusName = "Blue Pollen",
    Task = {
        Type = "Collect Pollen",
        Zone = "Bamboo Field",
        Amount = 250000
    },
    Bonus = {
        Type = "PollenBonus",
        Op = "Add",
        Value = { 0.05, 0.1, 0.15, 0.2, 0.25 },
        Params = {
            Color = "Blue"
        }
    },
    BonusLabels = { "+5%", "+10%", "+15%", "+20%", "+25%" },
    BadgeIDs = { 1749780645, 1749781861, 1749782542, 1749783500, 2124426340 },
    Name = "Bamboo"
};
u4.Bamboo = v23;

if not v23.Count then
    v23.Count = 4;
end;

table.insert(u5, v23);
local v24 = {
    Count = 5,
    BonusName = "Instant White Conversion",
    Task = {
        Type = "Collect Pollen",
        Zone = "Pineapple Patch",
        Amount = 250000
    },
    Bonus = {
        Type = "PollenConversion",
        Op = "Add",
        Value = { 0.03, 0.06, 0.09, 0.12, 0.15 },
        Params = {
            Color = "White"
        }
    },
    BonusLabels = { "+3%", "+6%", "+9%", "+12%", "+15%" },
    BadgeIDs = { 1749784769, 1749786138, 1749787209, 1749788323, 2124426341 },
    Name = "Pineapple"
};
u4.Pineapple = v24;

if not v24.Count then
    v24.Count = 4;
end;

table.insert(u5, v24);
local v25 = {
    Count = 5,
    BonusName = "Convert Rate at Hive",
    Task = {
        Type = "Collect Pollen",
        Zone = "Pumpkin Patch",
        Amount = 250000
    },
    Bonus = {
        Type = "ConversionAtHive",
        Op = "Mul",
        Value = { 1.2, 1.4, 1.6, 1.8, 2 }
    },
    BonusLabels = { "x1.2", "x1.4", "x1.6", "x1.8", "x2.0" },
    BadgeIDs = { 1749833884, 1749835166, 1749835972, 1749836699, 2124426342 },
    Name = "Pumpkin"
};
u4.Pumpkin = v25;

if not v25.Count then
    v25.Count = 4;
end;

table.insert(u5, v25);
local v26 = {
    Count = 5,
    BonusName = "Instant Conversion",
    Task = {
        Type = "Collect Pollen",
        Zone = "Cactus Field",
        Amount = 250000
    },
    Bonus = {
        Type = "PollenConversion",
        Op = "Add",
        Value = { 0.01, 0.02, 0.03, 0.04, 0.05 }
    },
    BonusLabels = { "+1%", "+2%", "+3%", "+4%", "+5%" },
    BadgeIDs = { 1749838495, 1749839078, 1749840246, 1749841052, 2124426343 },
    Name = "Cactus"
};
u4.Cactus = v26;

if not v26.Count then
    v26.Count = 4;
end;

table.insert(u5, v26);
local v27 = {
    Count = 5,
    BonusName = "Red Field Capacity",
    Task = {
        Type = "Collect Pollen",
        Zone = "Rose Field",
        Amount = 250000
    },
    Bonus = {
        Type = "ContainerSpaceMultiplier",
        Op = "Add",
        Value = { 0.05, 0.1, 0.15, 0.2, 0.25 },
        Params = {
            Color = "Red"
        }
    },
    BonusLabels = { "+5%", "+10%", "+15%", "+20%", "+25%" },
    BadgeIDs = { 1749842402, 1749843985, 1749844635, 1749845555, 2124426344 },
    Name = "Rose"
};
u4.Rose = v27;

if not v27.Count then
    v27.Count = 4;
end;

table.insert(u5, v27);
local v28 = {
    Count = 5,
    BonusName = "Blue Field Capacity",
    Task = {
        Type = "Collect Pollen",
        Zone = "Pine Tree Forest",
        Amount = 250000
    },
    Bonus = {
        Type = "ContainerSpaceMultiplier",
        Op = "Add",
        Value = { 0.05, 0.1, 0.15, 0.2, 0.25 },
        Params = {
            Color = "Blue"
        }
    },
    BonusLabels = { "+5%", "+10%", "+15%", "+20%", "+25%" },
    BadgeIDs = { 1749846876, 1749847825, 1749848603, 1749849756, 2124426345 },
    Name = "Pine Tree"
};
u4["Pine Tree"] = v28;

if not v28.Count then
    v28.Count = 4;
end;

table.insert(u5, v28);
local v29 = {
    Count = 5,
    BonusName = "Tool Pollen",
    Task = {
        Type = "Collect Pollen",
        Zone = "Stump Field",
        Amount = 250000
    },
    Bonus = {
        Type = "PollenBonus",
        Op = "Add",
        Value = { 0.05, 0.1, 0.15, 0.2, 0.25 },
        Params = {
            Tag = "Tool"
        }
    },
    BonusLabels = { "+5%", "+10%", "+15%", "+20%", "+25%" },
    BadgeIDs = { 2124442929, 2124442930, 2124442931, 2124442932, 2124442933 },
    Name = "Stump"
};
u4.Stump = v29;

if not v29.Count then
    v29.Count = 4;
end;

table.insert(u5, v29);
local v30 = {
    Count = 5,
    BonusName = "White Pollen",
    Task = {
        Type = "Collect Pollen",
        Zone = "Coconut Field",
        Amounts = { 50000000, 500000000, 5000000000, 50000000000, 1000000000000 }
    },
    Bonus = {
        Type = "PollenBonus",
        Op = "Mul",
        Value = { 1.04, 1.08, 1.12, 1.16, 1.2 },
        Params = {
            Color = "White"
        }
    },
    BonusLabels = { "x1.04", "x1.08", "x1.12", "x1.16", "x1.20" },
    BadgeIDs = { 2124483313, 2124483314, 2124483315, 2124483316, 2124483317 },
    Name = "Coconut"
};
u4.Coconut = v30;

if not v30.Count then
    v30.Count = 4;
end;

table.insert(u5, v30);
local v31 = {
    Count = 5,
    BonusName = "Flame Pollen",
    Task = {
        Type = "Collect Pollen",
        Zone = "Pepper Patch",
        Amounts = { 50000000, 500000000, 5000000000, 50000000000, 1000000000000 }
    },
    Bonus = {
        Type = "PollenBonus",
        Op = "Add",
        Value = { 0.05, 0.1, 0.15, 0.2, 0.25 },
        Params = {
            Tag = "Flame"
        }
    },
    BonusLabels = { "+5%", "+10%", "+15%", "+20%", "+25%" },
    BadgeIDs = { 2124483366, 2124483367, 2124483368, 2124483369, 2124483370 },
    Name = "Pepper"
};
u4.Pepper = v31;

if not v31.Count then
    v31.Count = 4;
end;

table.insert(u5, v31);
local v32 = {
    Count = 5,
    BonusName = "Instant Gifted Bee Conversion",
    Task = {
        Type = "Collect Pollen",
        Zone = "Hub Field",
        Amounts = { 10000000, 100000000, 1000000000, 10000000000, 100000000000 }
    },
    Bonus = {
        Type = "PollenConversion",
        Op = "Add",
        Value = { 0.02, 0.04, 0.06, 0.08, 0.1 },
        Params = {
            Tag = "Gifted Bee"
        }
    },
    BonusLabels = { "+2%", "+4%", "+6%", "+8%", "+10%" },
    BadgeIDs = { 2277766631578968, 1004859870887507, 1798036582894903, 4306688279772165, 272412157510801 },
    Name = "Hive Hub"
};
u4["Hive Hub"] = v32;

if not v32.Count then
    v32.Count = 4;
end;

table.insert(u5, v32);
local v33 = {
    Count = 5,
    BonusName = "Gifted Bee Pollen",
    Task = {
        Type = "Collect Pollen",
        Zone = "Mountain Top Field",
        Amounts = { 100000000, 10000000000, 1000000000000, 100000000000000, 1000000000000000 }
    },
    Bonus = {
        Type = "PollenBonus",
        Op = "Add",
        Value = { 0.01, 0.02, 0.03, 0.04, 0.05 },
        Params = {
            Tag = "Gifted Bee"
        }
    },
    BonusLabels = { "+1%", "+2%", "+3%", "+4%", "+5%" },
    BadgeIDs = { 3881408927508189, 2344504269751070, 4337039513419056, 740312413856621, 2455366474634025 },
    Name = "Mountain Top"
};
u4["Mountain Top"] = v33;

if not v33.Count then
    v33.Count = 4;
end;

table.insert(u5, v33);

local function setTaskAmount(p34, p35) -- Line: 1088
    -- upvalues: u4 (copy), u3 (copy)
    local v36 = u4[p34];

    if not v36 then
        return nil;
    end;

    if v36.Task.Amounts then
        return v36.Task.Amounts[p35];
    end;

    return v36.Task.Amount * u3[p35];
end;

local function getTask(p37, p38) -- Line: 1095
    -- upvalues: u4 (copy), u3 (copy)
    local v39 = u4[p37];

    if not v39 then
        return nil;
    end;

    if v39.Count < p38 then
        return nil;
    end;

    local v40 = {};

    for i, v in pairs(v39.Task) do
        v40[i] = v;
    end;

    local v41 = u4[p37];
    local v42;

    if v41 then
        if v41.Task.Amounts then
            v42 = v41.Task.Amounts[p38];
        else
            v42 = v41.Task.Amount * u3[p38];
        end;
    else
        v42 = nil;
    end;

    v40.Amount = v42;

    return v40;
end;

function u1.GetTask(p43, p44) -- Line: 1117
    -- upvalues: getTask (copy)
    return getTask(p43, p44);
end;

local function getStat(p45, p46) -- Line: 1123
    -- upvalues: u4 (copy), TaskTypes (copy)
    local v47 = u4[p45];

    if not v47 then
        return nil;
    end;

    local v48 = TaskTypes[v47.Task.Type];

    if not v48 then
        error("no task named " .. v47.Task.Type);
    end;

    return v48.GetStat(v47.Task, p46);
end;

local function getProgress(p49, p50, p51) -- Line: 1136
    -- upvalues: getTask (copy), u4 (copy), TaskTypes (copy)
    local v52 = getTask(p49, p50);
    local Amount = v52.Amount;
    local v53 = u4[p49];
    local v54;

    if v53 then
        local v55 = TaskTypes[v53.Task.Type];

        if not v55 then
            error("no task named " .. v53.Task.Type);
        end;

        v54 = v55.GetStat(v53.Task, p51);
    else
        v54 = nil;
    end;

    return v54, Amount, v52;
end;

local function getBonus(p56, p57) -- Line: 1146
    -- upvalues: u4 (copy)
    local v58 = u4[p56];

    if not v58 then
        return nil;
    end;

    local v59 = {};

    for i, v in pairs(v58.Bonus) do
        v59[i] = v;
    end;

    v59.Value = v59.Value[p57];

    return v59;
end;

local function setTierName(p60, p61, p62) -- Line: 1168
    -- upvalues: u2 (copy)
    local v63 = p60 .. " Badge - " .. u2[p61];

    if p62 then
        return v63;
    end;

    return v63;
end;

function u1.GetTierNames() -- Line: 1174
    -- upvalues: u2 (copy)
    return u2;
end;

function u1.GetName(p64, p65, p66) -- Line: 1178
    -- upvalues: u2 (copy)
    local v67 = p64 .. " Badge - " .. u2[p65];

    if p66 then
        return v67;
    end;

    return v67;
end;

function u1.CheckIfSetIsReadyToCollect(p68, p69) -- Line: 1184
    -- upvalues: u4 (copy), getTask (copy), TaskTypes (copy)
    local Badges = p69.Badges;

    if not Badges then
        return false;
    end;

    local v70 = (Badges[p68] or 0) + 1;

    if u4[p68].Count < v70 then
        return false;
    end;

    local Amount = getTask(p68, v70).Amount;
    local v71 = u4[p68];
    local v72;

    if v71 then
        local v73 = TaskTypes[v71.Task.Type];

        if not v73 then
            error("no task named " .. v71.Task.Type);
        end;

        v72 = v73.GetStat(v71.Task, p69);
    else
        v72 = nil;
    end;

    return Amount <= v72;
end;

local function setData(p74, p75) -- Line: 1210
    -- upvalues: u4 (copy), getBonus (copy), TaskTypes (copy), u2 (copy), NumberCommas (copy), getTask (copy)
    if not p75 then
        return nil;
    end;

    local v76 = u4[p74];
    local v77 = {
        Set = v76,
        PercentProgress = 0
    };
    local Badges = p75.Badges;

    if not Badges then
        Badges = {};
        p75.Badges = Badges;
    end;

    local v78 = Badges[p74] or 0;
    local v79;

    if v78 > 0 then
        v77.LastTier = v78;
        v79 = getBonus(p74, v78);
    else
        v79 = nil;
    end;

    v77.BonusLast = v79;
    local v80 = v78 + 1;

    if v76.Count < v80 then
        local v81 = u4[p74];
        local v82;

        if v81 then
            local v83 = TaskTypes[v81.Task.Type];

            if not v83 then
                error("no task named " .. v81.Task.Type);
            end;

            v82 = v83.GetStat(v81.Task, p75);
        else
            v82 = nil;
        end;

        v77.CurrentAmount = v82;
        v77.TierName = p74 .. " Badge - " .. u2[v80];
        local v84;

        if v76.ValueString then
            v84 = v76.ValueString(v82);
        else
            v84 = NumberCommas(v82);
        end;

        v77.TierDesc = "Complete! (Total: " .. v84 .. ")";
        v77.PercentProgress = 1;

        return v77;
    end;

    v77.NextTier = v80;
    v77.BonusNext = getBonus(p74, v80);
    v77.TierName = p74 .. " Badge - " .. u2[v80];
    local v85 = getTask(p74, v80);
    local Amount = v85.Amount;
    local v86 = u4[p74];
    local v87;

    if v86 then
        local v88 = TaskTypes[v86.Task.Type];

        if not v88 then
            error("no task named " .. v86.Task.Type);
        end;

        v87 = v88.GetStat(v86.Task, p75);
    else
        v87 = nil;
    end;

    v77.Task = v85;

    if Amount < v87 then
        v87 = Amount;
    end;

    v77.PercentProgress = v87 / Amount;
    v77.CurrentAmount = v87;
    v77.GoalAmount = Amount;
    v77.Collectible = v87 == Amount;
    local v89 = TaskTypes[v85.Type];
    local v90;

    if v76.ValueString then
        v90 = v76.ValueString(v87) .. " / " .. v76.ValueString(Amount);
    else
        v90 = NumberCommas(v87) .. " / " .. NumberCommas(Amount);
    end;

    local v91;

    if Amount <= v87 then
        v91 = v90 .. "\nComplete! Press To Collect.";
    else
        v91 = v90 .. " " .. v89.UnitName(v85);
    end;

    v77.TierDesc = v91;

    return v77;
end;

function u1.GetSets() -- Line: 1347
    -- upvalues: u4 (copy)
    return u4;
end;

function u1.GetOrderedSets() -- Line: 1351
    -- upvalues: u5 (copy)
    return u5;
end;

function u1.GetSet(p92) -- Line: 1355
    -- upvalues: u4 (copy)
    return u4[p92];
end;

function u1.GetSetData(p93, p94) -- Line: 1359
    -- upvalues: setData (copy)
    return setData(p93, p94);
end;

function u1.Test(p95) -- Line: 1365
    -- upvalues: u4 (copy), setData (copy)
    for i, _ in pairs(u4) do
        local v96 = setData(i, p95);
        local v97 = i .. ": ";

        if v96.LastTier then
            v97 = v97 .. " Last Tier: " .. v96.TierName;
        end;

        if v96.NextTier then
            v97 = v97 .. " Progress: " .. v96.TierDesc;
        end;

        print(v97);
    end;
end;

function u1.GetModifiers(p98, p99) -- Line: 1386
    -- upvalues: u4 (copy)
    if p98 then
        local Badges = p98.Badges;

        if not Badges then
            return {};
        end;

        local v100 = {};

        for i, v in pairs(Badges) do
            if (not p99 or i == p99) and v > 0 then
                local v101 = u4[i];

                if v101 then
                    local v102 = {};

                    for i2, v2 in pairs(v101.Bonus) do
                        v102[i2] = v2;
                    end;

                    v102.Value = v102.Value[v];
                    v102.Transient = true;
                    v102.Src = "Badge:" .. i;
                    table.insert(v100, v102);
                end;
            end;
        end;

        return v100;
    end;
end;

function u1.ApplyModifiers() -- Line: 1425
end;

function u1.GetID(p103, p104) -- Line: 1432
    -- upvalues: u4 (copy)
    local v105 = u4[p103];

    if not v105 then
        return nil;
    end;

    if v105.BadgeIDs then
        return v105.BadgeIDs[p104];
    end;

    return nil;
end;

function u1.SyncStats(p106, p107) -- Line: 1445
end;

function u1.Count(p108, p109, p110) -- Line: 1451
    if not p108.Badges then
        return 0;
    end;

    local v111 = 0;

    if p110 then
        if p108.Badges[p110] then
            v111 = p108.Badges[p110];

            if p109 then
                if p109 <= v111 then
                    return 1;
                end;

                v111 = 0;
            end;
        end;

        return v111;
    end;

    if p109 then
        for _, v in pairs(p108.Badges) do
            if p109 <= v then
                v111 = v111 + 1;
            end;
        end;

        return v111;
    end;

    for _, v in pairs(p108.Badges) do
        v111 = v111 + v;
    end;

    return v111;
end;

function u1.GetBadgeInfo(p112, p113) -- Line: 1497
    -- upvalues: u4 (copy)
    local v114 = u4[p112];

    if not v114 then
        return nil;
    end;

    local v115 = v114.BadgeIDs[p113];

    if v115 then
        return game:GetService("BadgeService"):GetBadgeInfoAsync(v115);
    end;

    return nil;
end;

function u1.GetImages(p116, p117) -- Line: 1515
    local v118 = script.RimDecals:FindFirstChild("Decal" .. p117);
    local v119;

    if v118 then
        v119 = v118.Texture;
    else
        v119 = nil;
    end;

    local v120 = script.SubjectDecals:FindFirstChild(p116 .. p117) or script.SubjectDecals:FindFirstChild(p116);
    local v121;

    if v120 then
        v121 = v120.Texture;
    else
        v121 = nil;
    end;

    return v119, v121;
end;

local u122 = {
    Honey = { 1749495710, 1749518850, 1749523382, 1749534436, 2324015705 },
    Quest = { 1873772487, 1873774250, 1873775206, 1873779855, 3076193541 },
    Battle = { 1749563932, 1749566338, 1749568390, 1749569903, 2324020877 },
    Ability = { 1874442756, 1874445543, 1874446624, 1874447730, 2324024986 },
    Goo = { 1874484100, 1874485133, 1874485943, 1874487063, 2324027341 },
    Playtime = { 2594488363, 2594488990, 2594489691, 2594490393, 2594491049 },
    ["Sticker Stack"] = { 15943612577, 15943614328, 15943615970, 15943621210, 15943622824 },
    ["Hive Hub"] = { 15934507799, 15960981886, 15960986852, 15934512722, 15934515809 },
    ["Mountain Top"] = { 15934464379, 15934467865, 15934469424, 15934471043, 15934473065 }
};

function u1.GetWholeImage(p123, p124) -- Line: 1562
    -- upvalues: u122 (copy)
    local v125 = u122[p123];

    if not v125 then
        return nil;
    end;

    local v126 = v125[p124];

    if v126 then
        return "rbxassetid://" .. v126;
    end;

    return nil;
end;

function u1.ClientCollect(p127) -- Line: 1581
    require(game.ReplicatedStorage.Events).ClientCall("BadgeEvent", "Collect", p127);
end;

function u1.StatsHas(p128, p129, p130) -- Line: 1590
    if p128.Badges then
        return p130 <= (p128.Badges[p129] or 0);
    end;

    return false;
end;

function u1.ServerGive(u131, u132) -- Line: 1601
    -- upvalues: u1 (copy)
    local Stats = require(game.ServerStorage.PlayerTools).GetStats(u131);
    local SetData = u1.GetSetData(u132, Stats);

    if not SetData then
        return;
    end;

    if not SetData.Collectible then
        return;
    end;

    if not Stats.Badges then
        Stats.Badges = {};
    end;

    local NextTier = SetData.NextTier;
    Stats.Badges[u132] = NextTier;
    local StatModManager = require(game.ServerStorage.StatModManager);
    StatModManager.FlagForRemovalBySource(u131, "Badge:" .. u132);
    local Modifiers = u1.GetModifiers(Stats, u132);

    for _, v in ipairs(Modifiers) do
        StatModManager.Apply(u131, v);
    end;

    local PlayerTools = require(game.ServerStorage.PlayerTools);
    PlayerTools.CacheReset(u131);
    local Name = u1.GetName(u132, NextTier + 1, true);
    PlayerTools.AlertAll("🏅 " .. u131.Name .. " earned the " .. Name .. " 🏅", "Badge");
    require(game.ReplicatedStorage.Events).ServerCall("BadgeEvent", u131, u132, NextTier);
    PlayerTools.UpdateTradeConfig(u131);
    local v133 = {
        Category = "Eggs",
        Type = "Ticket",
        Alert = true,
        Amount = u1.TierTickets[NextTier]
    };
    require(game.ReplicatedStorage.ItemPackages).Give(v133, Stats, u131);
    local ID = u1.GetID(u132, NextTier);

    if ID then
        task.spawn(function() -- Line: 1677
            -- upvalues: u131 (copy), ID (copy)
            pcall(function() -- Line: 1678
                -- upvalues: u131 (ref), ID (ref)
                game:GetService("BadgeService"):AwardBadge(u131.userId, ID);
            end);
        end);
    end;

    task.spawn(function() -- Line: 1688
        -- upvalues: u131 (copy), u132 (copy), NextTier (copy)
        pcall(function() -- Line: 1689
            -- upvalues: u131 (ref), u132 (ref), NextTier (ref)
            require(game.ServerStorage.RuneManager).OnBadge(u131, u132, NextTier);
        end);
    end);
end;

return u1;