-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {};

local function questOnComplete(u3) -- Line: 7
    task.spawn(function() -- Line: 8
        -- upvalues: u3 (copy)
        task.wait(1);
        local Stats = require(game.ServerStorage.PlayerTools).GetStats(u3);

        if not Stats then
            return;
        end;

        local _ = Stats.Totals.QuestPoolCounts["Polar Bear"] or 1;

        for _, v in ipairs({ {
                Sticker = "Fork And Knife",
                Chance = 0.002
            }, {
                Sticker = "Chef Hat Polar Bear",
                Chance = 0.01
            } }) do
            local Chance = v.Chance;
            local Value = game.ReplicatedStorage.StickerChanceMultiplier.Value;

            if Value ~= 1 then
                Chance = 1 - math.pow(1 - Chance, Value);
            end;

            if math.random() < Chance then
                local Position = workspace.NPCs["Polar Bear"]["Polar Bear"].Head.Position;
                local v4 = { "Pumpkin Patch", "Cactus Field" };
                local Zone = require(game.ServerStorage.FlowerTools):GetZone(v4[math.random(#v4)]);
                require(game.ServerStorage.GameEffectsServer).Run({
                    Type = "StickerTokenEvent",
                    Dur = 120,
                    Source = "Polar Bear",
                    Sticker = v.Sticker,
                    Target = u3,
                    Pos = Position,
                    Zone = Zone,
                    Msg = "Oh! Polar Bear spawned something in the " .. Zone.Name .. "."
                });
            end;
        end;
    end);
end;

local function addQuest(p5, p6, p7, p8, p9, p10) -- Line: 58
    -- upvalues: questOnComplete (copy), u1 (copy), u2 (copy)
    local v11 = {};

    for _, v in pairs(p6) do
        table.insert(v11, {
            Type = "Collect Pollen",
            Zone = v[1],
            Amount = v[2]
        });
    end;

    if p10 then
        for _, v in pairs(p10) do
            table.insert(v11, v);
        end;
    end;

    for _, v in pairs(p7) do
        table.insert(v11, {
            Type = "Defeat Monsters",
            MonsterType = v[1],
            Amount = v[2]
        });
    end;

    local v12 = {
        Repeatable = true,
        Pool = "Polar Bear",
        NPC = "Polar Bear",
        Name = "Polar Bear: " .. p5,
        Tasks = v11,
        Rewards = {
            {
                Category = "Honey",
                Amount = p8
            },
            {
                Category = "Buff",
                Type = "Polar Power"
            },
            {
                Category = "Eggs",
                Type = "Treat",
                Amount = 10
            },
            {
                Category = "Eggs",
                Type = "Enzymes",
                Amount = 1,
                Chance = 0.06666666666666667
            },
            {
                Category = "Eggs",
                Type = "Oil",
                Amount = 1,
                Chance = 0.06666666666666667
            },
            {
                Category = "Eggs",
                Type = "MagicBean",
                Amount = 1,
                Chance = 0.04
            },
            {
                Category = "Eggs",
                Type = "Glitter",
                Amount = 1,
                Chance = 0.02
            }
        },
        OnComplete = questOnComplete
    };

    if p9 then
        table.insert(v12.Rewards, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = p9
        });
    end;

    table.insert(u1, v12);
    table.insert(u2, v12.Name);
end;

addQuest(
    "Pumpkin Pie",
    { { "Pumpkin Patch", 150000 }, { "Sunflower Field", 60000 } },
    { { "Mantis", 8 } },
    132000
);
addQuest(
    "Strawberry Skewers",
    { { "Strawberry Field", 120000 }, { "Bamboo Field", 90000 } },
    { { "Scorpion", 8 } },
    132000
);
addQuest(
    "Spooky Stew",
    { { "Spider Field", 90000 }, { "Mushroom Field", 65000 } },
    { { "Spider", 2 }, { "Werewolf", 1 } },
    125000,
    1
);
addQuest(
    "Exotic Salad",
    { { "Cactus Field", 80000 }, { "Rose Field", 60000 }, { "Blue Flower Field", 40000 }, { "Clover Field", 40000 } },
    {},
    135000
);
addQuest(
    "Beetle Brew",
    { { "Pineapple Patch", 140000 }, { "Dandelion Field", 40000 } },
    { { "Ladybug", 8 }, { "Rhino Beetle", 8 } },
    155000
);
addQuest(
    "Aromatic Pie",
    { { "Rose Field", 120000 }, { "Pine Tree Forest", 120000 } },
    { { "Mantis", 6 }, { "Ladybug", 6 } },
    163000
);
addQuest("Trail Mix", { { "Sunflower Field", 50000 }, { "Pineapple Patch", 160000 } }, {}, 120000);
addQuest(
    "Spiced Kebab",
    { { "Clover Field", 50000 }, { "Bamboo Field", 120000 } },
    { { "Werewolf", 2 } },
    150000,
    1
);
addQuest("Scorpion Salad", { { "Rose Field", 300000 } }, { { "Scorpion", 12 } }, 160000);
addQuest(
    "Candied Beetles",
    { { "Strawberry Field", 150000 }, { "Blue Flower Field", 25000 } },
    { { "Rhino Beetle", 16 } },
    150000
);
addQuest("Spider Pot-Pie", { { "Mushroom Field", 160000 } }, { { "Spider", 3 } }, 100000, 1);
addQuest("Mantis Meatballs", { { "Pine Tree Forest", 300000 } }, { { "Mantis", 12 } }, 160000);
addQuest(
    "Extreme Stir-Fry",
    { { "Cactus Field", 220000 }, { "Bamboo Field", 160000 }, { "Dandelion Field", 80000 } },
    { { "Spider", 2 }, { "Scorpion", 6 }, { "Werewolf", 2 } },
    260000,
    2
);
addQuest(
    "Teriyaki Jerky",
    { { "Pineapple Patch", 110000 }, { "Spider Field", 80000 } },
    { { "Werewolf", 1 } },
    190000
);
addQuest("Thick Smoothie", { { "Strawberry Field", 85000 }, { "Pumpkin Patch", 85000 } }, {}, 85000);
addQuest("Ladybug Poppers", { { "Blue Flower Field", 220000 } }, { { "Ladybug", 30 } }, 182000, 1);
addQuest(
    "High Protein Bug Bar",
    { { "Sunflower Field", 180000 } },
    { { "Mantis", 4 }, { "Scorpion", 4 }, { "Spider", 1 } },
    230000
);
addQuest("Prickly Pears", { { "Cactus Field", 430000 } }, {}, 155000);
addQuest(
    "Petal Tabbouleh",
    {},
    { { "Rhino Beetle", 4 } },
    142000,
    1,
    { {
            Type = "Have Total",
            Temporary = true,
            Amount = 50,
            Description = "Catch 50 Green Bloom Petals.",
            Tag = { "Petals", "Caught", "Green" }
        }, {
            Type = "Have Total",
            Temporary = true,
            Amount = 10,
            Description = "Catch 10 Pink Bloom Petals.",
            Tag = { "Petals", "Caught", "Pink" }
        } }
);
addQuest(
    "Mashed Blooms",
    { { "Pumpkin Patch", 90000 } },
    { { "Spider", 1 } },
    195000,
    2,
    { {
            Type = "Have Total",
            Temporary = true,
            Amount = 100,
            Description = "Catch 100 White Bloom Petals.",
            Tag = { "Petals", "Caught", "White" }
        }, {
            Type = "Have Total",
            Temporary = true,
            Amount = 10,
            Description = "Catch 10 Cyan Bloom Petals.",
            Tag = { "Petals", "Caught", "Cyan" }
        } }
);

return {
    Cooldown = 0,
    Quests = u1,
    QuestNames = u2
};