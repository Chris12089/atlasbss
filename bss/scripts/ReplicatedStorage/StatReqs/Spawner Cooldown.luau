-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 5, Name: Description
        return "";
    end,

    Check = function(p2, p3) -- Line: 9, Name: Check
        local Spawner = p2.Spawner;
        local v4 = game.Workspace:WaitForChild("MonsterSpawners"):FindFirstChild(Spawner);

        if not v4 then
            return false;
        end;

        local v5 = p3.MonsterTimes[Spawner];

        if not v5 then
            return false;
        end;

        local MonsterType = v4:FindFirstChild("MonsterType");

        if not MonsterType then
            print("spawner has no monster type defined");

            return false;
        end;

        local v6 = require(game.ReplicatedStorage.MonsterTypes).Get(MonsterType.Value);

        if not v6 then
            print("invalid monster type " .. tostring(MonsterType.Value));

            return false;
        end;

        local RespawnCooldown = v6.Stats.RespawnCooldown;

        if not RespawnCooldown then
            return false;
        end;

        local v7 = require(game.ReplicatedStorage.StatModifiers).ParamsTag();
        local Value = p3.ModifierCaches.Value;

        if Value and (Value.MonsterCooldownReduction and Value.MonsterCooldownReduction[v7]) then
            RespawnCooldown = RespawnCooldown * (1 - Value.MonsterCooldownReduction[v7]);
        end;

        return require(game.ReplicatedStorage.OsTime)() - v5 <= RespawnCooldown;
    end
};