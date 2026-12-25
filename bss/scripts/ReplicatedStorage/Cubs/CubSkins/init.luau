-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {};
local u3 = {};

local function pushType(p4) -- Line: 10
    -- upvalues: u2 (copy), u3 (copy)
    u2[p4.Name] = p4;
    p4.Order = #u3 + 1;
    p4.Model = script:FindFirstChild(p4.Name) or script:FindFirstChild("Black");
    p4.StickerType = p4.Name .. " Cub Skin";
    p4.Thumbnail = script.Thumbnails:FindFirstChild(p4.Name).Texture;
    table.insert(u3, p4);
end;

pushType({
    Name = "Black",
    ID = 1,
    StickerDesc = "A precious baby Black Bear!",
    Description = "A precious baby Black Bear!\n\nThis is the default skin given to all Cub Buddy owners.",
    DescTextScaled = false,
    StackBuffDesc = "+10,000 Capacity",
    DescSources = { "This is the default skin given to all Cub Buddy owners" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
});
pushType({
    Name = "Brown",
    ID = 2,
    StickerDesc = "A slightly chubby cub that got into the Royal Jelly.",
    Description = "A slightly chubby cub that got into the Royal Jelly.\n\nRewarded after completing 300 Brown Bear Quests!",
    DescTextScaled = false,
    StackBuffDesc = "+1% Pollen",
    DescSources = { "Rewarded after completing 300 Brown Bear Quests" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
});
pushType({
    Name = "Robo",
    ID = 3,
    StickerDesc = "They forgot a few drives when constructing this Robo Bear.",
    DescTextScaled = true,
    StackBuffDesc = "+1% Duped Ability Pollen",
    DescSources = { "Reward for finishing in the top 5 of the Daily Robo Bear Challenge Leaderboard", "Reward for winning round 25 of Robo Bear\'s Challenge for the first time...", "Or: Rewarded after collecting 250,000 Cogs" },

    Description = function() -- Line: 105, Name: Description
        local v5 = require(game.ReplicatedStorage.ClientStatCache):Get();

        if not v5 then
            return "error";
        end;

        local v6 = v5.Totals.EggsReceived.Cog or 0;
        local v7 = "They forgot a few drives when constructing this Robo Bear.\n\nRewarded after beating round 25 of Robo Bear\'s Challenge or collecting 250,000 Cogs.";

        if v6 < 250000 then
            v7 = v7 .. "\n(" .. require(game.ReplicatedStorage.NumberCommas)(v6) .. " / 250,000)";
        end;

        return v7;
    end,

    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.01,
            Op = "Add",
            Params = {
                Tag = "Duped Ability"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
});
pushType({
    Name = "Stick",
    ID = 9,
    StickerDesc = "This stick nymph evolved to camouflage itself as a bear.",
    Description = "This stick nymph evolved to camouflage itself as a bear.\n\nAwarded to the top 50 Daily Top Stick Bug scores. Dropped by Stick Bug (Unbelievably Rare).",
    DescTextScaled = true,
    StackBuffDesc = "+1% Bee Attack",
    DescSources = { "Reward for finishing in the top 5 of the Daily Stick Bug Challenge Leaderboard", "Dropped by Stick Bug (Unbelievably Rare)", "Stick Bug Challenge Reward (Unbelievably Rare)" },
    StackBuffs = { {
            Type = "BeeAttackMultiplier",
            Value = 0.01,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
});
pushType({
    Name = "Star",
    ID = 10,
    StickerDesc = "A cosmic cub visiting from another galaxy.",
    Description = "A cosmic cub visiting from another galaxy.\n\nAwarded after sticking all 12 Star Signs to the Sticker Stack or obtained from the Sticker Printer.",
    DescTextScaled = true,
    StackBuffDesc = "+1% Gifted Bee Pollen",
    DescSources = { "Awarded after sticking all 12 Star Signs to the Sticker Stack", "Using the Diamond Star Amulet Generator (1 in a million chance)", "Sticker Printer (Star Egg, All Gifted Eggs)" },
    StackBuffs = { {
            Type = "PollenBonus",
            Value = 0.01,
            Op = "Add",
            Params = {
                Tag = "Gifted Bee"
            }
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
});
pushType({
    Name = "Noob",
    ID = 4,
    DisplayTag = "Limited Edition",
    StickerDesc = "This little noob doesn\'t know the first thing about running a shop.",
    Description = "This little noob doesn\'t know the first thing about running a shop.\n\nThis was included in the Cub Buddy Launch Pack.",
    DescTextScaled = true,
    StackBuffDesc = "+10,000 Capacity",
    DescSources = { "This was included in the Cub Buddy Launch Pack" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
});
pushType({
    Name = "Bee",
    ID = 5,
    DisplayTag = "Limited Edition",
    StickerDesc = "A young polar bear going through an identity crisis.",
    Description = "A young polar bear going through an identity crisis.\n\n This was the final reward of Bee Bear\'s 2019 quests.",
    DescTextScaled = false,
    StackBuffDesc = "+10,000 Capacity",
    DescSources = { "This was the final reward of Bee Bear\'s 2019 quests" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
});
pushType({
    Name = "Gingerbread",
    ID = 6,
    DisplayTag = "Limited Edition",
    StickerDesc = "A cub made of cookies, brought to life by Honeyday Magic!",
    Description = "A cub made of cookies, brought to life by Honeyday Magic!\n\n Purchased in Bee Bear\'s 2020 Catalog.",
    DescTextScaled = false,
    StackBuffDesc = "+10,000 Capacity",
    DescSources = { "Purchased in Bee Bear\'s 2020 Catalog for 250 Gingerbread Bears" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
});
pushType({
    Name = "Snow",
    ID = 7,
    DisplayTag = "Limited Edition",
    StickerDesc = "This cruel cub was carved from a Lvl 20 Snowbear\'s snowball.",
    Description = "This cruel cub was carved from a Lvl 20 Snowbear\'s snowball.\n\nThis was the final reward of Bee Bear\'s March 2022 quests.",
    DescTextScaled = false,
    StackBuffDesc = "+10,000 Capacity",
    DescSources = { "This was the final reward of Bee Bear\'s March 2022 quests" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
});
pushType({
    Name = "Peppermint Robo",
    ID = 8,
    DisplayTag = "Limited Edition",
    StickerDesc = "A clockwork cub composed of cogs and candycanes.",
    Description = "A clockwork cub composed of cogs and candycanes.\n\nThis was the final reward of Bee Bear\'s April 2023 quests.",
    DescTextScaled = false,
    StackBuffDesc = "+10,000 Capacity",
    DescSources = { "This was the final reward of Bee Bear\'s April 2023 quests" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
});
pushType({
    Name = "Doodle",
    ID = 11,
    DisplayTag = "Limited Edition",
    StickerDesc = "Cut from cardboard and scribbled up with magic crayons.",
    Description = "Cut from cardboard and scribbled up with magic crayons.\n\nThis was the final reward of Bee Bear\'s Summer 2024 quests.",
    DescTextScaled = false,
    StackBuffDesc = "+10,000 Capacity",
    DescSources = { "This was the final reward of Bee Bear\'s Summer 2024 quests" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
});
pushType({
    Name = "Gloomy",
    ID = 12,
    DisplayTag = "Limited Edition",
    StickerDesc = "This crybaby\'s pessimism is reified as a permanent cloud.",
    Description = "This crybaby\'s pessimism is reified as a permanent cloud.\n\nThis is the final reward of Bee Bear\'s March 2025 quests.",
    DescTextScaled = false,
    StackBuffDesc = "+10,000 Capacity",
    DescSources = { "This was the final reward of Bee Bear\'s March 2025 quests" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
});
pushType({
    Name = "Petal",
    ID = 13,
    DisplayTag = "Limited Edition",
    StickerDesc = "A delicate floral cub who\'s blooming with beauty.",
    Description = "A delicate floral cub who\'s blooming with beauty.\n\nThis is the final reward of Bee Bear\'s April 2026 quests.",
    DescTextScaled = false,
    StackBuffDesc = "+10,000 Capacity",
    DescSources = { "This was the final reward of Bee Bear\'s April 2026 quests" },
    StackBuffs = { {
            Type = "ContainerSpace",
            Value = 10000,
            Op = "Add"
        } },
    StackReward = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 10
    }
});

function v1.GetOrderedTypes() -- Line: 411
    -- upvalues: u3 (copy)
    return u3;
end;

function v1.GetTypes() -- Line: 417
    -- upvalues: u2 (copy)
    return u2;
end;

function v1.GetType(p8) -- Line: 421
    -- upvalues: u2 (copy)
    return u2[p8];
end;

function v1.MakeModel(p9) -- Line: 426
    -- upvalues: u2 (copy)
    local v10 = u2[p9];

    if v10 then
        return v10.Model:Clone();
    end;

    return nil;
end;

function v1.StickerToTypeName(p11) -- Line: 434
    local string_find_ret = string.find(p11, " Cub Skin");

    if not string_find_ret then
        return nil;
    end;

    local string_sub_ret = string.sub(p11, 1, string_find_ret - 1);
    print("stickerType ", p11, " is for cub type ", string_sub_ret);

    return string_sub_ret;
end;

function v1.PushStickers(p12, p13) -- Line: 443
    -- upvalues: u2 (copy)
    for i, v in pairs(u2) do
        local v14 = {
            CosmeticType = "Cub Skin",
            Name = i .. " Cub Skin",
            ID = p13 + v.ID,
            Image = v.Thumbnail,
            Limited = v.DisplayTag == "Limited Edition",
            Description = v.StickerDesc,
            DescSources = v.DescSources,
            CubSkinType = i,
            StackBuffDesc = v.StackBuffDesc,
            StackBuffs = v.StackBuffs,
            StackReward = {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 10
            },
            System = i == "Black"
        };
        v.StickerID = v14.ID;
        p12[v14.Name] = v14;
    end;
end;

return v1;