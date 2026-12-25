-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {};
local _ = Enum.Font.Arimo;
v1.Types = u2;
v1.TypesByID = {};
u2.Basic = {
    ID = 1,
    Image = "rbxassetid://15451172765",
    System = true,
    StackBuffDesc = "+1% Honey At Hive",
    StackBuffs = { {
            Type = "HoneyAtHive",
            Value = 0.01,
            Op = "Add"
        } }
};
u2["Basic Red"] = {
    ID = 2,
    Image = "rbxassetid://15451172073",
    StackBuffDesc = "+1% Honey At Hive",
    Description = "A recolored version of your everyday hive.",
    StackBuffs = { {
            Type = "HoneyAtHive",
            Value = 0.01,
            Op = "Add"
        } },
    DescSources = { "Completing 64 Riley Bee Quests", "Dropped by King Beetle (Unbelievably Rare)", "Sticker-Seeker Quest Reward (Very Rare)", "Sticker Planter in the Rose Field or Pepper Patch (Extremely Rare)", "Sticker Printer (Basic, Silver, Gold, and Diamond Egg)" }
};
u2["Basic Blue"] = {
    ID = 3,
    Image = "rbxassetid://15451172479",
    StackBuffDesc = "+1% Honey At Hive",
    Description = "A recolored version of your everyday hive.",
    StackBuffs = { {
            Type = "HoneyAtHive",
            Value = 0.01,
            Op = "Add"
        } },
    DescSources = { "Completing 64 Bucko Bee Quests", "Dropped by King Beetle (Unbelievably Rare)", "Sticker-Seeker Quest Reward (Very Rare)", "Sticker Planter in the Blue Flower Field or Bamboo Field (Extremely Rare)", "Sticker Printer (Basic, Silver, Gold, and Diamond Egg)" }
};
u2["Basic Pink"] = {
    ID = 4,
    Image = "rbxassetid://15451172191",
    StackBuffDesc = "+1% Honey At Hive",
    Description = "A recolored version of your everyday hive.",
    StackBuffs = { {
            Type = "HoneyAtHive",
            Value = 0.01,
            Op = "Add"
        } },
    DescSources = { "Reward for finishing in the top 25 of the Daily Haste Tokens Leaderboard", "Dropped by Mondo Chick (Extremely Rare)", "Sticker-Seeker Quest Reward (Extremely Rare)", "Sticker Planter in the Strawberry Field or Pineapple Patch (Extremely Rare)", "Sticker Printer (Basic, Silver, Gold, and Diamond Egg)" }
};
u2["Basic Green"] = {
    ID = 5,
    Image = "rbxassetid://15451172333",
    StackBuffDesc = "+1% Honey At Hive",
    Description = "A recolored version of your everyday hive.",
    StackBuffs = { {
            Type = "HoneyAtHive",
            Value = 0.01,
            Op = "Add"
        } },
    DescSources = { "Reward for finishing in the top 25 of the Daily Sprout Tokens Leaderboard", "Dropped by Stump Snail (Extremely Rare)", "Sticker-Seeker Quest Reward (Extremely Rare)", "Sticker Planter in the Clover Field or Cactus Field (Extremely Rare)", "Sticker Printer (Basic, Silver, Gold, and Diamond Egg)" }
};
u2["Basic White"] = {
    ID = 6,
    Image = "rbxassetid://15451171951",
    StackBuffDesc = "+1% Honey At Hive",
    Description = "A recolored version of your everyday hive.",
    StackBuffs = { {
            Type = "HoneyAtHive",
            Value = 0.01,
            Op = "Add"
        } },
    DescSources = { "Reward for finishing in the top 10 of the Daily White Pollen Leaderboard", "Dropped by Coconut Crab (Extremely Rare)", "Sticker-Seeker Quest Reward (Extremely Rare)", "Sticker Planter in the Dandelion Field or Coconut Field (Unbelievably Rare)", "Sticker Printer (Basic, Gold, Diamond, Star, Gifted Silver, and Gifted Diamond Eggs)" }
};
u2["Basic Black"] = {
    ID = 7,
    Image = "rbxassetid://15451172610",
    StackBuffDesc = "+1% Honey At Hive",
    Description = "A recolored version of your everyday hive.",
    StackBuffs = { {
            Type = "HoneyAtHive",
            Value = 0.01,
            Op = "Add"
        } },
    DescSources = { "Reward for finishing in the top 10 of the Daily Buzz Bomb Pollen Leaderboard", "Dropped by Tunnel Bear (Extremely Rare)", "Sticker-Seeker Quest Reward (Extremely Rare)", "Sticker Planter in the Sunflower Field or Stump Field (Unbelievably Rare)", "Sticker Printer (Basic, Gold, Diamond, Mythic, Gifted Gold, and Gifted Mythic Eggs)" }
};
u2["Wavy Yellow"] = {
    ID = 8,
    Image = "rbxassetid://17047452307",
    StackBuffDesc = "+1% Honey At Hive",
    StackBuffs = { {
            Type = "HoneyAtHive",
            Value = 0.01,
            Op = "Add"
        } },
    Description = "A hive with curvy, undulating edges.",
    {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    },
    DescSources = { "Dropped by Golden Cogmower (Unbelievably Rare)", "Epic Puffshrooms+ in the Sunflower Field or Pineapple Patch (Unfathomably Rare)", "Sticker Printer (Gold Egg, Gifted Gold Egg)" }
};
u2["Wavy Cyan"] = {
    ID = 9,
    Image = "rbxassetid://17047452700",
    StackBuffDesc = "+1% Honey At Hive",
    StackBuffs = { {
            Type = "HoneyAtHive",
            Value = 0.01,
            Op = "Add"
        } },
    Description = "A hive with curvy, undulating edges.",
    {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    },
    DescSources = { "Dropped by Diamond Aphid (Unbelievably Rare)", "Reward for finishing in the top 5 of the Daily Aphid Exterminators Leaderboard", "Legendary+ Puffshrooms in Blue fields (Unfathomably Rare)", "Sticker Printer (Diamond Egg, Gifted Diamond Egg)" }
};
u2["Wavy Purple"] = {
    ID = 10,
    Image = "rbxassetid://17047452423",
    StackBuffDesc = "+1% Honey At Hive",
    StackBuffs = { {
            Type = "HoneyAtHive",
            Value = 0.01,
            Op = "Add"
        } },
    Description = "A hive with curvy, undulating edges.",
    {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    },
    DescSources = { "Mythic Puffshrooms (Unfathomably Rare)", "Sticker Printer (Mythic Egg, Gifted Mythic Egg)" }
};
u2["Wavy Festive"] = {
    ID = 11,
    Image = "rbxassetid://17047452521",
    Font = Enum.Font.Fondamento,
    StackBuffDesc = "+1% Honey At Hive",
    StackBuffs = { {
            Type = "HoneyAtHive",
            Value = 0.01,
            Op = "Add"
        } },
    Description = "A hive with undulating edges in the color scheme of Festive Bee.",
    Beesmas = true,
    {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    },
    DescSources = { "Purchased in Bee Bear\'s Catalog", "Was a reward for completing Bee Bear\'s 10th quest of Summer 2024" }
};
u2["Wavy Doodle"] = {
    ID = 12,
    Image = "rbxassetid://17047452612",
    Font = Enum.Font.PermanentMarker,
    StackBuffDesc = "+10,000 Capacity",
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    Description = "A hive with undulating edges that\'s been drawn on in crayon.",
    Limited = true,
    {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    },
    DescSources = { "Exclusive to the Wavy Doodle Hive Bundle of Summer 2024" }
};
u2["Icy Crowned"] = {
    ID = 13,
    Image = "rbxassetid://93142744406707",
    Font = Enum.Font.Merriweather,
    StackBuffDesc = "+10,000 Capacity",
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    Description = "A hive adorned with curved ascending peaks carved from ice.",
    Limited = true,
    {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    },
    DescSources = { "Exclusive to the Royal Winter Wonder Haul of Winter 2024/25" }
};
u2["Black Crowned"] = {
    ID = 14,
    Image = "rbxassetid://129640729461526",
    Font = Enum.Font.Merriweather,
    StackBuffDesc = "+1% Honey At Hive",
    StackBuffs = { {
            Type = "HoneyAtHive",
            Value = 0.01,
            Op = "Add"
        } },
    Description = "A hive adorned with curved ascending peaks.",
    {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    },
    DescSources = { "???" }
};
u2["Hex Trim"] = {
    ID = 17,
    Image = "rbxassetid://133845936079927",
    StackBuffDesc = "+10,000 Capacity",
    Description = "A hexagonal edged hive skin with a pulsing rainbow trim.",
    BuiltToFit = "HexTrimHiveSkin",
    Limited = true,
    Font = Enum.Font.Sarpanch,
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    DescSources = { "Exclusively obtained from receiving all 4 of the Special Offers of Beesmas 2026" }
};

for i, v in pairs(u2) do
    v.Name = i;
    v.Model = script.HiveModels:FindFirstChild("HiveModel" .. i);
    v.Model.OriginPart.PlatformOffset.Value = script.PlatformOffset.Value;
    v1.TypesByID[v.ID] = v;
end;

function v1.Get(p3) -- Line: 428
    -- upvalues: u2 (copy)
    return u2[p3];
end;

function v1.PushStickers(p4, p5) -- Line: 432
    -- upvalues: u2 (copy)
    for i, v in pairs(u2) do
        local v6 = {
            CosmeticType = "Hive Skin",
            Name = i .. " Hive Skin",
            ID = p5 + v.ID,
            Image = v.Image,
            Description = v.Description,
            DescSources = v.DescSources,
            HiveSkinType = i,
            StackBuffDesc = v.StackBuffDesc,
            Beesmas = v.Beesmas,
            Limited = v.Limited,
            StackBuffs = v.StackBuffs,
            StackReward = v.StackReward or {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            },
            System = v.System
        };
        v.StickerID = v6.ID;
        p4[v6.Name] = v6;
    end;
end;

return v1;