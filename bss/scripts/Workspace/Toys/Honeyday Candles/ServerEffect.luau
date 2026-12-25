-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 3
    task.spawn(function() -- Line: 5
        -- upvalues: u1 (copy)
        task.wait(0.5);
        local PlayerTools = require(game.ServerStorage.PlayerTools);

        if not PlayerTools.GetStats(u1) then
            return;
        end;

        local GameEffectsServer = require(game.ServerStorage.GameEffectsServer);
        local v2 = require(game.ReplicatedStorage.RandomPools:Clone());
        local v3 = {
            Fire = 12,
            Demon = 4,
            Spicy = 1
        };

        for i = 1, 3 do
            local WorldPosition = script.Parent.Platform:FindFirstChild("SpawnPos" .. i).WorldPosition;
            local v4 = v2.SelectFromMap(v3);
            GameEffectsServer.Run({
                Type = "SummonBee",
                BeeLvl = 10,
                Lifespan = 1800,
                Player = u1,
                Pos = WorldPosition,
                BeeType = v4
            });
            PlayerTools.Alert(u1, "Summoned " .. v4 .. " Bee (Lvl 10)");
            task.wait(0.5);

            if not PlayerTools.IsActive(u1) then
                return;
            end;

            local _ = i;
        end;

        task.wait(0.25);

        if not PlayerTools.IsActive(u1) then
            return;
        end;

        require(game.ReplicatedStorage.RandomPools);
        local v5 = {
            Category = "Eggs",
            Amount = 3,
            IgnoreCap = true,
            Type = v2.SelectFromMap({
                Caustic = 0.05,
                Swirled = 0.1,
                Hard = 1,
                Soft = 5
            }) .. "Wax"
        };
        require(game.ReplicatedStorage.Collectibles).Make({
            Dur = 120,
            Pos = script.Parent.Platform.WaxPosition.WorldPosition,
            Item = v5,
            Targets = { u1 },
            Tags = { "Honeyday Candles" }
        });
    end);
end;