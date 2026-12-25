-- Decompiled with Potassium's decompiler.

local u1 = {};
game:GetService("TweenService");
local u2 = {};

function u1.GetPlayerCollectiblePositionsByTag(p3) -- Line: 12
    -- upvalues: u2 (copy)
    return u2[p3];
end;

local Children = script:GetChildren();
local v4 = { "Validate", "Effect", "Description", "Visuals", "Sound" };

local function nilCall() -- Line: 20
    return nil;
end;

local u5 = {};

for _, v in ipairs(Children) do
    if v:IsA("ModuleScript") then
        local v6 = require(v);
        v6.Name = v.Name;

        for _, v2 in ipairs(v4) do
            if v6[v2] == nil then
                v6[v2] = nilCall;
            end;
        end;

        u5[v.Name] = v6;
    end;
end;

function u1.CategoryOf(p7) -- Line: 49
    -- upvalues: u5 (copy)
    if p7.Type then
        return u5[p7.Type];
    end;

    for _, v in pairs(u5) do
        if v.Validate(p7) then
            return v;
        end;
    end;

    return nil;
end;

for _, v in ipairs(v4) do
    u1[v] = function(p8, p9) -- Line: 65
        -- upvalues: u1 (copy), v (copy)
        local v10 = u1.CategoryOf(p8);

        if v10 == nil then
            return nil;
        end;

        return v10[v](p8, p9);
    end;
end;

local u11 = {};
local u12 = 0;

local function cTargets(p13) -- Line: 93
    local Targets = p13.Targets;

    if not Targets then
        if p13.Target then
            return { p13.Target };
        end;

        Targets = require(game.ServerStorage.PlayerTools).GetPlayers();
    end;

    return Targets;
end;

function u1.GetTargets(p14) -- Line: 108
    -- upvalues: cTargets (copy)
    return cTargets(p14);
end;

function u1.GetVisuals(p15) -- Line: 113
    -- upvalues: u1 (copy)
    local v16 = u1.CategoryOf(p15);

    if v16 == nil then
        return nil;
    end;

    return v16.Visuals(p15);
end;

function u1.ReserveID() -- Line: 125
    -- upvalues: u12 (ref)
    local v17 = u12;
    u12 = u12 + 1;

    return v17;
end;

function u1.Make(p18) -- Line: 136
    -- upvalues: u1 (copy), u12 (ref), cTargets (copy), u11 (ref)
    local v19 = u1.CategoryOf(p18);

    if v19 == nil then
        return nil;
    end;

    local v20 = {
        IsActive = true,
        Collected = false,
        ID = u12,
        Def = p18,
        Target = p18.Target,
        Targets = p18.Targets,
        OnCollect = p18.OnCollect,
        Start = tick(),
        GetTargets = cTargets
    };
    u12 = u12 + 1;

    for i, v in pairs(p18) do
        v20[i] = v;
    end;

    if not v20.Permanent then
        if not v20.Dur then
            v20.Dur = 10;
        end;

        v20.DespawnTime = tick() + v20.Dur;
    end;

    if v20.Item then
        if v20.Item.Category == "Eggs" then
            local v21 = require(game.ReplicatedStorage.EggTypes).Get(v20.Item.Type);

            if v21 then
                local v22 = true;

                if v20.Tags then
                    for _, v in ipairs(v20.Tags) do
                        if v == v21.DisplayName then
                            v22 = false;
                            break;
                        end;
                    end;
                else
                    v20.Tags = {};
                end;

                if v22 then
                    table.insert(v20.Tags, v21.DisplayName);
                end;
            end;
        elseif v20.Item.Category == "Sticker" then
            if not v20.Tags then
                v20.Tags = {};
            end;

            local v23 = true;

            for _, v in ipairs(v20.Tags) do
                if v == "Sticker" then
                    v23 = false;
                    break;
                end;
            end;

            if v23 then
                table.insert(v20.Tags, "Sticker");
            end;
        end;

        if v20.Item.TreasureID ~= nil then
            v20.TreasureID = v20.Item.TreasureID;
        end;

        if v20.Item.Tags then
            if not v20.Tags then
                v20.Tags = {};
            end;

            for _, v in ipairs(v20.Item.Tags) do
                table.insert(v20.Tags, v);
            end;
        end;

        if v20.Item.AlwaysCollect then
            v20.AlwaysCollect = true;
        end;
    end;

    local Color = p18.Color;
    local Icon = p18.Icon;
    local IconColor = p18.IconColor;
    local v24, v25, v26;

    if Color == nil or (Icon == nil or IconColor == nil) then
        local v27, v28;
        v24, v25, v26, v27, v28 = v19.Visuals(p18);

        if Color ~= nil then
            v24 = Color;
        end;

        if Icon ~= nil then
            v25 = Icon;
        end;

        if IconColor ~= nil then
            v26 = IconColor;
        end;

        if v27 then
            v20.Glow = true;
        end;

        if v28 then
            v20.Sparkles = true;
        end;
    else
        v26 = IconColor;
        v25 = Icon;
        v24 = Color;
    end;

    if v24 == nil then
        v24 = Color3.new(0, 0, 0);
    end;

    local v29 = {
        ID = v20.ID,
        Pos = v20.Pos,
        SpawnTime = tick(),
        Dur = v20.Dur,
        Color = v24,
        Icon = v25 == nil and "rbxassetid://107187190" or v25,
        IconColor = v26,
        Glow = v20.Glow or nil,
        Sparkles = v20.Sparkles or nil,
        SilentSpawn = v20.SilentSpawn or nil
    };

    if v20.Rainbow or v20.Item and v20.Item.Category == "Sticker" then
        v29.Rainbow = true;
    end;

    if v20.Item and v20.Item.Type == "GamesEventShine" then
        v29.Transparent = true;
    end;

    if v20.TreasureID then
        v29.TreasureID = v20.TreasureID;
    end;

    v20.SpawnParams = v29;
    local v30 = cTargets(v20);
    local Events = require(game.ReplicatedStorage.Events);

    for _, v in ipairs(v30) do
        if v.Parent then
            Events.ServerCall("CollectibleEvent", v, "Spawn", v29);
        end;
    end;

    table.insert(u11, v20);

    return v20;
end;

function u1.Destroy(p31, p32) -- Line: 321
    -- upvalues: u1 (copy), cTargets (copy)
    if not p31.IsActive then
        return;
    end;

    if p31.AlwaysCollect then
        print("DESTROYING an ALWAYS COLLECT collectible", p31);
    end;

    if p31.AlwaysCollect and (not p31.Collected and (p31.Target or p31.Targets and #p31.Targets >= 1)) then
        print("forcing player to collect ", p31);
        u1.Collect(p31, cTargets(p31)[1]);

        return;
    end;

    p31.IsActive = false;
    local v33 = cTargets(p31);

    if not p32 then
        local Events = require(game.ReplicatedStorage.Events);

        for _, v in ipairs(v33) do
            if v.Parent then
                Events.ServerCall("CollectibleEvent", v, "Destroy", p31.ID);
            end;
        end;
    end;

    if p31.RespawnDelay then
        local Def = p31.Def;
        spawn(function() -- Line: 352
            -- upvalues: Def (copy), u1 (ref)
            wait(Def.RespawnDelay);
            u1.Make(Def);
        end);
    end;
end;

function u1.GetLastCollectedPositionByTag(p34, p35) -- Line: 364
    -- upvalues: u2 (copy)
    local v36 = u2[p34];

    if v36 then
        return v36[p35];
    end;

    return nil;
end;

function u1.Collect(u37, u38) -- Line: 372
    local success, result = pcall(function() -- Line: 380
        -- upvalues: u37 (copy), u38 (copy)
        return require(game.ServerStorage.AnomalyRBC).IsTokenClosedTo(u37, u38);
    end);

    if success and result == true then
        return false;
    end;

    if u37 and u37.TreasureID ~= nil then
        local success2, result2 = pcall(function() -- Line: 393
            -- upvalues: u37 (copy), u38 (copy)
            return require(game.ServerStorage.TreasureRequirements).IsClosedTo(u37, u38);
        end);

        if success2 and result2 == true then
            return false;
        end;
    end;

    return require(game.ServerStorage.CollectiblesServer).Collect(u37, u38);
end;

function u1.FetchForTarget(p39) -- Line: 406
    -- upvalues: u11 (ref)
    local v40 = {};

    for _, v in ipairs(u11) do
        local Targets = v.Targets;

        if v.Target == p39 or Targets ~= nil and (#Targets == 1 and Targets[1] == p39) then
            table.insert(v40, v);
        end;
    end;

    return v40;
end;

function u1.GetActiveCollectibles() -- Line: 424
    -- upvalues: u11 (ref)
    return u11;
end;

function u1.FetchValidForTarget(p41) -- Line: 431
    -- upvalues: u11 (ref)
    local v42 = {};

    for _, v in ipairs(u11) do
        local Targets = v.Targets;
        local v43 = Targets == nil;
        local v44;

        if v43 then
            v44 = v;
        else
            v44 = v;

            for _, v2 in ipairs(Targets) do
                if v2 == p41 then
                    v43 = true;
                    break;
                end;
            end;
        end;

        if v43 then
            table.insert(v42, v44);
        end;
    end;

    return v42;
end;

local function privateUpdate() -- Line: 464
    -- upvalues: u11 (ref), cTargets (copy), u1 (copy)
    if #u11 <= 0 then
        return;
    end;

    local Positions, v45 = require(game.ServerStorage.PlayerTools).GetPositions();
    tick();
    local v46 = 0;
    local v47 = {};

    for _, v in ipairs(u11) do
        if v.IsActive then
            local v48 = cTargets(v);

            if v48 == nil then
                v48 = v45;
            end;

            local Pos = v.Pos;
            local v49 = v;
            local v50 = nil;
            local v51 = false;

            for _, v2 in ipairs(v48) do
                local v52 = Positions[v2];

                if v52 then
                    v51 = true;
                    local v53 = v52 - Pos;

                    if v53:Dot(v53) < 25 then
                        if v50 then
                            table.insert(v50, v2);
                        else
                            v50 = { v2 };
                        end;
                    end;
                end;
            end;

            if v50 then
                local v54;

                if #v50 > 1 then
                    v54 = v50[math.random(#v50)];
                else
                    v54 = v50[1];
                end;

                local v55 = Positions[v54];
                local v56;

                if v55 then
                    v56 = require(game.ServerStorage.CollectiblesServer).RegisterCollect(v54, v55, nil, v49);
                else
                    v56 = false;
                end;

                if v56 then
                    u1.Collect(v49, v54);
                end;
            end;

            if not v49.Collected then
                if v51 or v49.Permanent then
                    local v57;

                    if v49.Permanent or tick() - v49.Start < v49.Dur then
                        v57 = true;
                    else
                        u1.Destroy(v49, true);
                        v57 = false;
                    end;

                    if v57 then
                        v46 = v46 + 1;
                        v47[v46] = v49;
                    end;
                else
                    u1.Destroy(v49);
                end;
            end;
        end;
    end;

    u11 = v47;
end;

function u1.Update() -- Line: 576
    -- upvalues: privateUpdate (copy)
    local success, result = pcall(privateUpdate);

    if not success then
        print("sdfoiuhnwofew90efjw98ejf0i");
        print(result);
        warn(result);
    end;
end;

function u1.InitPlayer(p58) -- Line: 596
    -- upvalues: u2 (copy)
    u2[p58] = {};
end;

function u1.InitModelsForPlayer(u59) -- Line: 604
    -- upvalues: u11 (ref)
    task.spawn(function() -- Line: 608
        -- upvalues: u59 (copy), u11 (ref)
        task.wait();

        if not require(game.ServerStorage.PlayerTools).IsActive(u59) then
            return;
        end;

        local Events = require(game.ReplicatedStorage.Events);

        for _, v in ipairs(u11) do
            local v60 = v.Targets == nil;

            if not (v60 or (#v.Targets ~= 1 or v.Targets[1] ~= u59)) and true or v60 then
                Events.ServerCall("CollectibleEvent", u59, "Spawn", v.SpawnParams);
            end;
        end;
    end);
end;

function u1.RemovePlayer(p61) -- Line: 641
    -- upvalues: u1 (copy), u2 (copy)
    local v62 = u1.FetchForTarget(p61);

    if #v62 > 0 then
        for _, v in ipairs(v62) do
            if v.AlwaysCollect then
                u1.Collect(v, p61);
            end;
        end;
    end;

    u2[p61] = nil;
end;

function u1.DestroyBeeAbilitiesForPlayer(p63) -- Line: 662
    -- upvalues: u1 (copy)
    local v64 = u1.FetchForTarget(p63);

    if #v64 > 0 then
        for _, v in ipairs(v64) do
            if v.FromBeeAbility then
                u1.Destroy(v);
            end;
        end;
    end;
end;

return u1;