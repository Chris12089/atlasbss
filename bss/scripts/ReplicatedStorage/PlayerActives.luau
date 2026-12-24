-- Decompiled with Potassium's decompiler.

local v1 = {};
local RunService = game:GetService("RunService");
local OsTime = require(game.ReplicatedStorage.OsTime);
local Events = require(game.ReplicatedStorage.Events);
local PlaceInfo = require(game.ReplicatedFirst.PlaceInfo);
local u7 = {
    CanActivate = function(p2, p3, p4) -- Line: 34
        local v5, v6 = p2:IsOnCooldown(p3, p4);

        if v5 then
            return false, v6;
        end;

        return p2:CanAfford(p3) and true or false;
    end
};

if RunService:IsServer() then
    local InstanceFuncs = require(game.ServerStorage.PlayerActivesServer).GetInstanceFuncs();

    for i, v in pairs(InstanceFuncs) do
        u7[i] = v;
    end;
else
    function u7.ClientActivate(p8, p9) -- Line: 65
        -- upvalues: PlaceInfo (copy), Events (copy)
        if not (p9 or p8:CanActivate()) then
            return;
        end;

        if p8.HiveHubDisable and PlaceInfo.IsHiveHub then
            local v10 = "Cannot use " .. p8.Name .. " in the Hive Hub";
            require(game.ReplicatedStorage.AlertBoxes):Push(v10, nil, "Red");

            return;
        end;

        if p8.Tile then
            p8.Tile:Pop();
        end;

        if p8.ClientEffect then
            p8.ClientEffect();
        end;

        Events.ClientCall("PlayerActivesCommand", {
            Name = p8.Name
        });
    end;

    function u7.ClientRegisterUse(p11, p12) -- Line: 98
        -- upvalues: OsTime (copy)
        p11.LastUseTime = OsTime();
        local v13 = require(game.ReplicatedStorage.ClientStatCache):Get();
        local PlayerActiveTimes = v13.PlayerActiveTimes;

        if not PlayerActiveTimes then
            PlayerActiveTimes = {};
            v13.PlayerActiveTimes = PlayerActiveTimes;
        end;

        PlayerActiveTimes[p11.Name] = p11.LastUseTime;

        if p11.Tile then
            p11.Tile:Refresh();
        end;
    end;

    function u7.ClientLoad(p14) -- Line: 130
        p14.LastUseTime = (require(game.ReplicatedStorage.ClientStatCache):Get().PlayerActiveTimes or {})[p14.Name] or 0;

        if p14.Tile then
            p14.Tile:Refresh();
        end;
    end;

    function u7.IsOnCooldown(p15, p16) -- Line: 144
        -- upvalues: OsTime (copy)
        if not p15.Cooldown or p15.Cooldown <= 0 then
            return false;
        end;

        if not p15.LastUseTime then
            return false;
        end;

        local v17 = OsTime() - p15.LastUseTime;
        local v18 = p15.Cooldown - (v17 + (p16 or 0.0001));

        return v18 > -0.0001, v18;
    end;

    function u7.CanAfford(p19) -- Line: 161
        return not p19.Cost and true or require(game.ReplicatedStorage.ClientStatTools).HasItem(p19.Cost);
    end;
end;

local u20 = {};

function v1.new(p21) -- Line: 176
    -- upvalues: RunService (copy), u7 (copy), u20 (copy)
    local v22 = p21 or {};
    local v23 = {};

    for i, v in pairs(v22) do
        v23[i] = v;
    end;

    v23.BaseCooldown = v22.Cooldown;
    local Cost = v23.Cost;

    if Cost and (Cost.Category == "Eggs" and (Cost.Amount == 1 and RunService:IsClient())) then
        function v23.CountFetch() -- Line: 229
            -- upvalues: Cost (copy)
            return require(game.ReplicatedStorage.ClientStatTools).GetEggCount(Cost.Type);
        end;

        function v23.CountSet(p24) -- Line: 235
            -- upvalues: Cost (copy)
            if not p24.NextCount then
                return;
            end;

            require(game.ReplicatedStorage.ClientStatTools).SetEggCount(Cost.Type, p24.NextCount);
        end;
    end;

    for i, v in pairs(u7) do
        v23[i] = v;
    end;

    u20[v23.Name] = v23;

    return v23;
end;

function v1.Get(p25) -- Line: 302
    -- upvalues: u20 (copy)
    return u20[p25];
end;

function v1.ClientInit() -- Line: 309
    -- upvalues: u20 (copy), Events (copy)
    local u28 = {
        Use = function(p26) -- Line: 314
            -- upvalues: u20 (ref)
            local v27 = u20[p26.Name];

            if v27 then
                v27:ClientRegisterUse();

                return;
            end;

            error("no playeractive by name " .. tostring(p26.Name));
        end
    };
    Events.ClientListen("PlayerActivesCommand", function(p29) -- Line: 329
        -- upvalues: u28 (copy)
        local v30 = u28[p29.Action];

        if not v30 then
            return;
        end;

        v30(p29);
    end);
end;

function v1.ServerInit() -- Line: 346
    require(game.ServerStorage.PlayerActivesServer).Init();
end;

if RunService:IsServer() then
    v1.ServerInit();

    return v1;
end;

v1.ClientInit();

return v1;