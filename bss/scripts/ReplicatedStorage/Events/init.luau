-- Decompiled with Potassium's decompiler.

local Children = script:GetChildren();
local u1 = {};
local u2 = {};

for _, v in pairs(Children) do
    u1[v.Name] = v;
end;

local function safeInvokeClient(u3, u4, ...) -- Line: 17
    local u5 = nil;
    local u6 = false;
    local u7 = { ... };
    task.spawn(function() -- Line: 23
        -- upvalues: u3 (copy), u4 (copy), u7 (copy), u5 (ref), u6 (ref)
        task.wait();
        local success, result = pcall(function() -- Line: 26
            -- upvalues: u3 (ref), u4 (ref), u7 (ref)
            return u3:InvokeClient(u4, unpack(u7));
        end);

        if success then
            u5 = result;
        end;

        u6 = true;
    end);
    local os_clock_ret = os.clock();

    while not u6 do
        if os.clock() - os_clock_ret > 10 then
            warn("TIMEOUT: Client " .. u4.Name .. " failed to return data for " .. u3.Name);

            return nil;
        end;

        task.wait();
    end;

    return u5;
end;

local function isServer() -- Line: 48
    return game:GetService("RunService"):IsServer();
end;

local function isClient() -- Line: 52
    return game:GetService("RunService"):IsClient();
end;

function u2.Create(p8, p9) -- Line: 60
    -- upvalues: u1 (copy)
    if u1[p8] then
        warn("Events.Create: There is already an event named " .. p8);

        return;
    end;

    local Instance_new_ret = Instance.new(p9 and "RemoteFunction" or "RemoteEvent");
    Instance_new_ret.Name = p8;
    Instance_new_ret.Parent = script;
    u1[p8] = Instance_new_ret;
end;

function u2.ClientCall(p10, ...) -- Line: 74
    -- upvalues: u1 (copy)
    if not game:GetService("RunService"):IsClient() then
        return nil;
    end;

    local v11 = u1[p10];

    if v11 == nil then
        error("Events.ClientCall: No event named \"" .. p10 .. "\"");

        return nil;
    end;

    if v11:IsA("RemoteFunction") then
        return v11:InvokeServer(...);
    end;

    v11:FireServer(...);

    return nil;
end;

function u2.ServerCall(p12, ...) -- Line: 91
    -- upvalues: u1 (copy), safeInvokeClient (copy)
    if not game:GetService("RunService"):IsServer() then
        return nil;
    end;

    local v13 = u1[p12];

    if v13 == nil then
        error("Events.ServerCall: No event named \"" .. tostring(p12) .. "\"");

        return nil;
    end;

    if not v13:IsA("RemoteFunction") then
        v13:FireClient(...);

        return nil;
    end;

    local v14 = { ... };
    local table_remove_ret = table.remove(v14, 1);

    if typeof(table_remove_ret) ~= "Instance" or not table_remove_ret:IsA("Player") then
        error("Events.ServerCall: First argument must be a Player for RemoteFunctions");
    end;

    return safeInvokeClient(v13, table_remove_ret, unpack(v14));
end;

function u2.ServerCallToAll(p15, ...) -- Line: 119
    -- upvalues: u1 (copy), safeInvokeClient (copy)
    if not game:GetService("RunService"):IsServer() then
        return nil;
    end;

    local v16 = u1[p15];

    if v16 == nil then
        error("Events.ServerCallToAll: No event named \"" .. tostring(p15) .. "\"");

        return nil;
    end;

    if not v16:IsA("RemoteFunction") then
        v16:FireAllClients(...);

        return nil;
    end;

    warn("Events.ServerCallToAll used on RemoteFunction \'" .. p15 .. "\'. This is bad practice.");
    local Players = game.Players:GetPlayers();
    local v17 = {};

    for _, v in ipairs(Players) do
        table.insert(v17, safeInvokeClient(v16, v, ...));
    end;

    return v17;
end;

function u2.ServerCallToPlayers(p18, p19, ...) -- Line: 144
    -- upvalues: u2 (copy), u1 (copy), safeInvokeClient (copy)
    if not p19 then
        return u2.ServerCallToAll(p18, ...);
    end;

    if not game:GetService("RunService"):IsServer() then
        return nil;
    end;

    local v20 = u1[p18];

    if v20 == nil then
        error("Events.ServerCallToPlayers: No event named \"" .. p18 .. "\"");

        return nil;
    end;

    if not v20:IsA("RemoteFunction") then
        for _, v in pairs(p19) do
            v20:FireClient(v, ...);
        end;

        return nil;
    end;

    local v21 = {};

    for _, v in pairs(p19) do
        local v22 = safeInvokeClient(v20, v, ...);
        table.insert(v21, v22);
    end;

    return v21;
end;

function u2.ClientListen(p23, ...) -- Line: 173
    -- upvalues: u1 (copy)
    if not game:GetService("RunService"):IsClient() then
        return nil;
    end;

    local v24 = u1[p23];

    if v24 == nil then
        error("Events.ClientListen: No event named \"" .. tostring(p23) .. "\"");

        return nil;
    end;

    if v24:IsA("RemoteFunction") then
        v24.OnClientInvoke = ...;

        return;
    end;

    v24.OnClientEvent:Connect(...);
end;

function u2.ServerListen(p25, p26, p27) -- Line: 189
    -- upvalues: u1 (copy)
    if not game:GetService("RunService"):IsServer() then
        return nil;
    end;

    local v28 = u1[p25];

    if v28 == nil then
        error("Events.ServerListen: No event named \"" .. tostring(p25) .. "\"");

        return nil;
    end;

    local v29;

    if type(p26) == "number" then
        v29 = p26;
        p26 = p27;
    else
        v29 = 0;
    end;

    if type(p26) ~= "function" then
        error("Events.ServerListen: Expected function for event \'" .. p25 .. "\', got " .. type(p26));
    end;

    return require(game.ServerStorage.ServerSideEvents).ServerListen(v28, p25, v29, p26);
end;

return u2;