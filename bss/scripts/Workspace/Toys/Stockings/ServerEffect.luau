-- Decompiled with Potassium's decompiler.

local function getLootPool() -- Line: 2
    return {
        {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1,
            Chance = 5
        },
        {
            Category = "Eggs",
            Type = "Micro-Converter",
            Amount = 1,
            Chance = 5
        },
        {
            Category = "Eggs",
            Type = "FieldDice",
            Amount = 1,
            Chance = 4
        },
        {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 1,
            Chance = 3
        },
        {
            Category = "Eggs",
            Type = "Gumdrops",
            Amount = 5,
            Chance = 3
        },
        {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 1,
            Chance = 2
        },
        {
            Category = "Eggs",
            Type = "Oil",
            Amount = 1,
            Chance = 1
        },
        {
            Category = "Eggs",
            Type = "Enzymes",
            Amount = 1,
            Chance = 1
        },
        {
            Category = "Eggs",
            Type = "RedExtract",
            Amount = 1,
            Chance = 1
        },
        {
            Category = "Eggs",
            Type = "BlueExtract",
            Amount = 1,
            Chance = 1
        },
        {
            Category = "Eggs",
            Type = "MoonCharm",
            Amount = 10,
            Chance = 1
        },
        {
            Category = "Sticker",
            Type = "Critter In A Stocking",
            Amount = 1,
            Chance = 0.02
        },
        {
            Category = "Eggs",
            Type = "Silver",
            Amount = 1,
            Chance = 0.02
        },
        {
            Category = "Eggs",
            Type = "Gold",
            Amount = 1,
            Chance = 0.01
        },
        {
            Category = "Eggs",
            Type = "NightBell",
            Amount = 1,
            Chance = 0.01
        },
        {
            Category = "Eggs",
            Type = "Box-O-Frogs",
            Amount = 1,
            Chance = 0.005
        },
        {
            Category = "Eggs",
            Type = "Diamond",
            Amount = 1,
            Chance = 0.001
        },
        {
            Category = "Eggs",
            Type = "FestiveBean",
            Amount = 1,
            Chance = 0.0002
        },
        {
            Category = "Eggs",
            Type = "Mythic",
            Amount = 1,
            Chance = 0.0001
        },
        {
            Category = "Eggs",
            Type = "StarTreat",
            Amount = 1,
            Chance = 0.00001
        }
    };
end;

local function simulatePrizes() -- Line: 29
    -- upvalues: getLootPool (copy)
    local v1 = require(game.ReplicatedStorage.RandomPools:Clone());
    local v2 = getLootPool();
    local v3 = {};

    for _, v in ipairs(v2) do
        v3[v.Type] = v.Chance;
        v.Chance = nil;
    end;

    local v4 = require(game.ReplicatedStorage.DeepCopy:Clone());
    local v5 = {};

    for i = 1, 10000 do
        local v6 = v4(v3);
        local v7 = v1.SelectFromMap(v6);
        v6[v7] = nil;
        v5[v7] = (v5[v7] or 0) + 1;
        local v8 = v1.SelectFromMap(v6);
        v6[v8] = nil;
        v5[v8] = (v5[v8] or 0) + 1;
        local _ = i;
    end;

    local v9 = {};

    for i, v in pairs(v5) do
        table.insert(v9, {
            Type = i,
            Amount = v
        });
    end;

    table.sort(v9, function(p10, p11) -- Line: 58
        return p10.Amount > p11.Amount;
    end);
    print("----------------------------------");

    for _, v in ipairs(v9) do
        print(v.Type .. ": " .. v.Amount);
    end;
end;

local RandomPools = require(game.ReplicatedStorage.RandomPools);

return function(u12) -- Line: 71
    -- upvalues: RandomPools (copy), getLootPool (copy)
    local PlayerTools = require(game.ServerStorage.PlayerTools);

    if not PlayerTools.GetStats(u12) then
        return;
    end;

    local v13 = {};
    local v14 = (PlayerTools.CountBees(u12) or 0) / 50;
    local math_clamp_ret = math.clamp(v14, 0, 1);
    local math_pow_ret = math.pow(math_clamp_ret, 1.5);
    local v15 = {
        Category = "Beequip",
        Amount = 1,
        Type = RandomPools.SelectFromMap({
            ["Warm Scarf"] = 4,
            ["Single Mitten"] = 3,
            ["Beesmas Top"] = 3,
            ["Elf Cap"] = 2,
            ["Electric Candle"] = 0.01,
            ["Bubble Light"] = 0.01,
            ["Toy Drum"] = 0.004,
            ["Beesmas Tree Hat"] = 0.00005
        }),
        Quality = { math_pow_ret * 0.1 + 0, math_pow_ret * 0.4 + 0.5 }
    };
    table.insert(v13, v15);
    local v16 = getLootPool();
    local v17 = {};

    for _, v in ipairs(v16) do
        v17[v.Type] = v.Chance;
        v.Chance = nil;
    end;

    for i = 1, 2 do
        local v18 = RandomPools.SelectFromMap(v17);
        v17[v18] = nil;
        local _ = i;

        for _, v in ipairs(v16) do
            if v.Type == v18 then
                table.insert(v13, v);
                break;
            end;
        end;
    end;

    local u19 = require(game.ReplicatedStorage.Shuffle)(v13);
    local Platform = script.Parent.Platform;
    local Collectibles = require(game.ReplicatedStorage.Collectibles);
    task.spawn(function() -- Line: 169
        -- upvalues: u19 (ref), PlayerTools (copy), u12 (copy), Platform (copy), Collectibles (copy)
        task.wait(0.05);

        for i, v in ipairs(u19) do
            if not PlayerTools.IsActive(u12) then
                return;
            end;

            v.VisibleSource = "Stocking";
            local WorldPosition = Platform:FindFirstChild("RewardPos" .. i).WorldPosition;
            Collectibles.Make({
                Type = "Item",
                Dur = 30,
                Item = v,
                Pos = WorldPosition,
                Tags = { "Stocking" },
                Targets = { u12 }
            });
            task.wait(0.3);
        end;
    end);
end;