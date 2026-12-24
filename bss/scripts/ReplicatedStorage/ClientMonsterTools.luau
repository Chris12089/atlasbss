-- Decompiled with Potassium's decompiler.

local u1 = {};
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local StatModifiers = require(game.ReplicatedStorage.StatModifiers);
local MonsterTypes = require(game.ReplicatedStorage.MonsterTypes);
local MonsterSpawners = game.Workspace:WaitForChild("MonsterSpawners");

function u1.GetSpawner(p2) -- Line: 11
    -- upvalues: MonsterSpawners (copy)
    return MonsterSpawners:FindFirstChild(p2);
end;

function u1.GetMonsterCooldownReduction() -- Line: 20
    -- upvalues: ClientStatCache (copy), StatModifiers (copy)
    local Value = ClientStatCache:Get().ModifierCaches.Value;

    if not Value then
        return nil;
    end;

    local v3 = StatModifiers.ParamsTag();
    local MonsterCooldownReduction = Value.MonsterCooldownReduction;

    if MonsterCooldownReduction then
        return MonsterCooldownReduction[v3];
    end;

    return nil;
end;

function u1.GetSpawnerCooldown(p4) -- Line: 42
    -- upvalues: u1 (copy), ClientStatCache (copy), MonsterTypes (copy)
    local Spawner = u1.GetSpawner(p4);

    if not Spawner then
        return nil;
    end;

    ClientStatCache:Get();
    local v5 = MonsterTypes.Get(Spawner.MonsterType.Value);

    if not v5 then
        return nil;
    end;

    local RespawnCooldown = v5.Stats.RespawnCooldown;

    if not RespawnCooldown then
        return 0;
    end;

    local MonsterCooldownReduction = u1.GetMonsterCooldownReduction();

    if MonsterCooldownReduction then
        RespawnCooldown = RespawnCooldown * (1 - MonsterCooldownReduction);
    end;

    return RespawnCooldown;
end;

function u1.CheckSpawnerCooldown(p6) -- Line: 75
    -- upvalues: u1 (copy), ClientStatCache (copy)
    local SpawnerCooldown = u1.GetSpawnerCooldown(p6);

    if not SpawnerCooldown then
        print("invalid spawner, no cooldown");

        return false;
    end;

    local v7 = ClientStatCache:Get().MonsterTimes[p6];

    if v7 then
        return require(game.ReplicatedStorage.OsTime)() - v7 <= SpawnerCooldown;
    end;

    print("havent killed it yet");

    return false;
end;

return u1;