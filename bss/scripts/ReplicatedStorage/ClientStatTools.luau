-- Decompiled with Potassium's decompiler.

local v1 = {};
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);

function v1.GetCache() -- Line: 6
    -- upvalues: ClientStatCache (copy)
    return ClientStatCache:Get();
end;

function v1.GetEggCount(p2) -- Line: 11
    -- upvalues: ClientStatCache (copy)
    return ClientStatCache:Get().Eggs[p2] or 0;
end;

function v1.SetEggCount(p3, p4) -- Line: 17
    -- upvalues: ClientStatCache (copy)
    local v5 = ClientStatCache:Get();

    if (v5.Eggs[p3] or 0) == p4 then
        return;
    end;

    v5.Eggs[p3] = p4;
    require(game.ReplicatedStorage.Gui.EggMenu).Update();
end;

function v1.HasItem(p6) -- Line: 33
    -- upvalues: ClientStatCache (copy)
    local v7 = ClientStatCache:Get();

    return require(game.ReplicatedStorage.ItemPackages).PlayerHas(p6, v7);
end;

function v1.HasFlag(p8) -- Line: 40
    -- upvalues: ClientStatCache (copy)
    local v9 = ClientStatCache:Get();

    if v9 then
        return require(game.ReplicatedStorage.StatTools).HasFlag(v9, p8);
    end;

    return false;
end;

function v1.TakeItem(p10) -- Line: 48
    -- upvalues: ClientStatCache (copy)
    local v11 = ClientStatCache:Get();

    return require(game.ReplicatedStorage.ItemPackages).TakeItem(p10, v11);
end;

function v1.HasBadge(p12, p13) -- Line: 54
    -- upvalues: ClientStatCache (copy)
    local v14 = ClientStatCache:Get();

    if v14 then
        return require(game.ReplicatedStorage.StatTools).HasBadge(v14, p12, p13);
    end;

    return false;
end;

function v1.SetSetting(p15, p16) -- Line: 64
    -- upvalues: ClientStatCache (copy)
    local v17 = ClientStatCache:Get();

    if not v17 then
        return;
    end;

    if not v17.Settings then
        v17.Setting = {};
    end;

    v17.Settings[p15] = p16;
    require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", p15, p16);
end;

function v1.GetSetting(p18, p19) -- Line: 81
    -- upvalues: ClientStatCache (copy)
    local v20 = ClientStatCache:Get(nil, true);

    if not v20 then
        return p19;
    end;

    if not v20.Settings then
        return p19;
    end;

    local v21 = v20.Settings[p18];

    if v21 ~= nil then
        p19 = v21;
    end;

    return p19;
end;

function v1.CheckReqs(p22) -- Line: 104
    -- upvalues: ClientStatCache (copy)
    local StatReqs = require(game.ReplicatedStorage.StatReqs);
    local v23 = ClientStatCache:Get();

    return StatReqs.Check(v23, p22);
end;

function v1.CheckIfRoboBearChallengeIsActive() -- Line: 111
    -- upvalues: ClientStatCache (copy)
    local v24 = ClientStatCache:Get();

    if v24 then
        return require(game.ReplicatedStorage.StatTools).CheckIfRoboBearChallengeIsActive(v24);
    end;

    return false;
end;

function v1.CheckIfRoboBearChallengeRoundIsRunning() -- Line: 120
    -- upvalues: ClientStatCache (copy)
    local v25 = ClientStatCache:Get();

    if v25 then
        return require(game.ReplicatedStorage.StatTools).CheckIfRoboBearChallengeRoundIsRunning(v25);
    end;

    return false;
end;

function v1.ResolveStatMod(p26) -- Line: 128
    -- upvalues: ClientStatCache (copy)
    local v27 = ClientStatCache:Get();

    if v27 then
        return require(game.ReplicatedStorage.StatModifiers).Resolve(v27, nil, p26);
    end;

    return nil;
end;

function v1.CheckCooldown(p28, p29) -- Line: 137
    -- upvalues: ClientStatCache (copy)
    local v30 = ClientStatCache:Get();

    if v30 then
        return require(game.ReplicatedStorage.StatTools).CheckCooldown(v30, p28, p29);
    end;

    return nil;
end;

return v1;