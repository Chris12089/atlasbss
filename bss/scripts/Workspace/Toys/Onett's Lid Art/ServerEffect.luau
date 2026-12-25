-- Decompiled with Potassium's decompiler.

local function getLootPool() -- Line: 2
    return { {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1,
            Chance = 5
        }, {
            Category = "Eggs",
            Type = "MoonCharm",
            Amount = 10,
            Chance = 3
        }, {
            Category = "Eggs",
            Type = "Glitter",
            Amount = 1,
            Chance = 1
        }, {
            Category = "Eggs",
            Type = "Glue",
            Amount = 1,
            Chance = 1
        }, {
            Category = "Eggs",
            Type = "StarJelly",
            Amount = 1,
            Chance = 0.1
        }, {
            Category = "Beequip",
            Type = "Horn Ornament",
            Amount = 1,
            Chance = 0.01
        }, {
            Category = "Beequip",
            Type = "Paper Angel",
            Amount = 1,
            Chance = 0.01
        }, {
            Category = "Eggs",
            Type = "Box-O-Frogs",
            Amount = 1,
            Chance = 0.004
        }, {
            Category = "Eggs",
            Type = "FestiveBean",
            Amount = 1,
            Chance = 0.001
        } };
end;

return function(u1) -- Line: 19
    -- upvalues: getLootPool (copy)
    task.spawn(function() -- Line: 21
        -- upvalues: u1 (copy), getLootPool (ref)
        task.wait(0.5);
        local PlayerTools = require(game.ServerStorage.PlayerTools);

        if not PlayerTools.GetStats(u1) then
            return;
        end;

        local v2 = {
            Lion = 4,
            Music = 4,
            Crimson = 3,
            Cobalt = 3,
            Festive = 1,
            Tabby = 1
        };
        local GameEffectsServer = require(game.ServerStorage.GameEffectsServer);
        GameEffectsServer.Run({
            Type = "SummonBee",
            BeeType = "Bumble",
            BeeLvl = 20,
            Lifespan = 1800,
            Player = u1,
            Pos = script.Parent.Platform.SpawnPos1.WorldPosition
        });
        PlayerTools.Alert(u1, "Summoned Bumble Bee (Lvl 20)");
        task.wait(0.25);

        if not PlayerTools.IsActive(u1) then
            return;
        end;

        require(game.ReplicatedStorage.RandomPools:Clone());
        GameEffectsServer.Run({
            Type = "SummonBee",
            BeeType = "Baby",
            BeeLvl = 1,
            Lifespan = 1800,
            Player = u1,
            Pos = script.Parent.Platform.SpawnPos2.WorldPosition
        });
        PlayerTools.Alert(u1, "Summoned Baby Bee (Lvl 1)");
        task.wait(0.25);

        if not PlayerTools.IsActive(u1) then
            return;
        end;

        local v3 = require(game.ReplicatedStorage.RandomPools:Clone());
        local WorldPosition = script.Parent.Platform.SpawnPos3.WorldPosition;
        local v4 = v3.SelectFromMap(v2);
        GameEffectsServer.Run({
            Type = "SummonBee",
            BeeLvl = 8,
            Lifespan = 1800,
            Player = u1,
            Pos = WorldPosition,
            BeeType = v4
        });
        PlayerTools.Alert(u1, "Summoned " .. v4 .. " Bee (Lvl 8)");
        task.wait(0.25);

        if not PlayerTools.IsActive(u1) then
            return;
        end;

        task.wait(0.75);

        if not PlayerTools.IsActive(u1) then
            return;
        end;

        local v5 = {};
        table.insert(v5, {
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = 1
        });
        table.insert(v5, {
            Category = "Eggs",
            Type = "Strawberry",
            Amount = 5
        });
        table.insert(v5, {
            Category = "Eggs",
            Type = "Blueberry",
            Amount = 5
        });
        table.insert(v5, {
            Category = "Eggs",
            Type = "Pineapple",
            Amount = 5
        });
        table.insert(v5, {
            Category = "Eggs",
            Type = "SunflowerSeed",
            Amount = 5
        });
        local v6 = getLootPool();
        local v7 = {};

        for _, v in ipairs(v6) do
            v7[v.Type] = v.Chance;
            v.Chance = nil;
        end;

        for i = 1, 2 do
            local v8 = v3.SelectFromMap(v7);
            v7[v8] = nil;
            local _ = i;

            for _, v in ipairs(v6) do
                if v.Type == v8 then
                    table.insert(v5, v);
                    break;
                end;
            end;
        end;

        for _, v in ipairs(v5) do
            v.Source = "Lid Art";
        end;

        local WorldPosition2 = script.Parent.Platform.LootPos.WorldPosition;
        local v9 = { u1 };
        require(game.ServerStorage.LootRing).Spawn(v5, WorldPosition2, v9, true, 120, false, 0.05);
        require(game.ServerStorage.GameEffectsServer).Run({
            Type = "GuidingStar",
            Player = u1
        });
    end);
end;