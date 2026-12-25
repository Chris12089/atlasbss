-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 3
    local PlayerTools = require(game.ServerStorage.PlayerTools);
    local v2 = PlayerTools.CheckStatReqs(u1, { {
            Type = "Completed Quests",
            Quests = { "HoneyBeeXmas26" }
        } });
    local GameEffectsServer = require(game.ServerStorage.GameEffectsServer);
    local u3;

    if v2 then
        GameEffectsServer.Run({
            Type = "SummonBee",
            BeeType = "Honey",
            BeeLvl = 20,
            Lifespan = 1800,
            Player = u1,
            Pos = game.Workspace.Toys["Honey Bee Wreath"].CameraTarget.Position
        });
        PlayerTools.Alert(u1, "Summoned Honey Bee (Lvl 20)");
        u3 = 2;
    else
        u3 = 1;
    end;

    task.spawn(function() -- Line: 30
        -- upvalues: PlayerTools (copy), u1 (copy), u3 (ref)
        task.wait(1.8);
        local Stats = PlayerTools.GetStats(u1);

        if not Stats then
            return;
        end;

        local v4 = script.Parent.Platform.Position + Vector3.new(0, 4, 0);
        require(game.ServerStorage.PollenTools).ConvertToHoneyTokens(u1, Stats.Pollen, 8, v4, 0.03333333333333333, "Honey Wreath", nil, nil, 100, 60, u3);
    end);
end;