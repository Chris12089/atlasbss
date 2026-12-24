-- Decompiled with Potassium's decompiler.

local u1 = {};
local Events = require(game.ReplicatedStorage.Events);
local StatTools = require(game.ReplicatedStorage.StatTools);
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = false;
local u6 = {};

local function copyTable(p7) -- Line: 25
    return { table.unpack(p7) };
end;

local function equals(p8, p9, p10) -- Line: 29
    -- upvalues: equals (copy)
    if p8 == p9 then
        return true;
    end;

    local v11 = type(p8);

    if v11 ~= type(p9) then
        return false;
    end;

    if v11 ~= "table" then
        return false;
    end;

    if not p10 then
        local v12 = getmetatable(p8);

        if v12 and v12.__eq then
            return p8 == p9;
        end;
    end;

    local v13 = {};

    for i, v in pairs(p8) do
        local v14 = p9[i];

        if v14 == nil or equals(v, v14, p10) == false then
            return false;
        end;

        v13[i] = true;
    end;

    for i, _ in pairs(p9) do
        if not v13[i] then
            return false;
        end;
    end;

    return true;
end;

function u1.Update(p15, p16) -- Line: 62
    -- upvalues: u2 (ref), u5 (ref), Events (copy), u1 (copy), u3 (ref), StatTools (copy)
    if u2 ~= nil and p16 ~= nil then
        local v17 = Events.ClientCall("RetrievePlayerStat", p16);
        u1:Set(p16, v17);

        return v17;
    end;

    if u5 then
        while u5 do
            task.wait();
        end;

        return u2;
    end;

    u5 = true;
    u2 = Events.ClientCall("RetrievePlayerStats");

    if u2 then
        u2.ServerSide = nil;
        u1:FullReset(u2);
    end;

    u5 = false;
    u3 = tick();

    if p16 then
        return StatTools.Get(u2, p16);
    end;

    return u2;
end;

function u1.UpdateIfOlderThan(p18, p19) -- Line: 102
    -- upvalues: u3 (ref), u1 (copy), u2 (ref)
    if u3 == nil then
        return u1:Update();
    end;

    if p19 <= tick() - u3 then
        return u1:Update();
    end;

    return u2;
end;

function u1.SpawnBufferedUpdate(p20, p21) -- Line: 117
    -- upvalues: u3 (ref), u1 (copy)
    local u22 = p21 == nil and 60 or p21;
    local u23 = u22 - 0.1;
    task.spawn(function() -- Line: 123
        -- upvalues: u3 (ref), u1 (ref), u23 (copy), u22 (ref)
        task.wait();

        if u3 == nil then
            u1:Update();
        end;

        while true do
            local v24;

            while true do
                v24 = tick() - u3;

                if u23 > v24 then
                    break;
                end;

                print("updating stat cache " .. tick());
                u1:Update();
                task.wait(u22);
            end;

            task.wait(u22 - v24);
        end;
    end);
end;

function u1.Get(p25, p26) -- Line: 147
    -- upvalues: u2 (ref), u1 (copy), StatTools (copy)
    if u2 == nil then
        u1:Update(nil);
    end;

    if p26 == nil then
        return u2;
    end;

    return StatTools.Get(u2, p26);
end;

function u1.WaitUntilLoad() -- Line: 179
    -- upvalues: u1 (copy)
    local v27 = u1:Get();

    while v27 == nil do
        task.wait();
        v27 = u1:Get();
    end;

    return v27;
end;

function u1.YieldUntilLoaded(p28) -- Line: 191
end;

function u1.Set(p29, p30, p31) -- Line: 199
    -- upvalues: u2 (ref)
    if p30 == nil then
        u2 = p31;

        return;
    end;

    if type(p30) == "string" then
        if u2 == nil then
            return;
        end;

        u2[p30] = p31;

        return;
    end;

    local v32 = u2;
    local v33 = 1;

    while v33 < #p30 do
        local v34 = v32[p30[v33]];

        if v34 == nil then
            v34 = {};
            v32[p30[v33]] = v34;
        end;

        v33 = v33 + 1;
        v32 = v34;
    end;

    v32[p30[#p30]] = p31;
end;

function u1.Encode(p35, p36) -- Line: 233
    -- upvalues: u2 (ref)
    local v37 = p36 or u2;

    return not v37 and "" or game:GetService("HttpService"):JSONEncode(v37);
end;

function u1.Print(p38) -- Line: 240
    -- upvalues: u1 (copy)
    print(u1:Encode());
end;

function u1.OnFullReset(p39, p40) -- Line: 245
    -- upvalues: u6 (copy)
    table.insert(u6, p40);
end;

function u1.OnRefresh(p41, p42) -- Line: 249
    -- upvalues: u6 (copy)
    table.insert(u6, p42);
end;

function u1.FullReset(p43, p44) -- Line: 253
    -- upvalues: u2 (ref), u1 (copy), u6 (copy)
    if p44 then
        u2 = p44;
    else
        u1:Update(nil);
    end;

    for _, v in ipairs(u6) do
        v(u2);
    end;
end;

function u1.DoPostRefreshCalls() -- Line: 270
    -- upvalues: u2 (ref), u6 (copy)
    if not u2 then
        return;
    end;

    for _, v in ipairs(u6) do
        v(u2);
    end;
end;

function u1.Validate(p45) -- Line: 281
end;

local function followTotalsPath(p46, p47) -- Line: 313
    local v48 = type(p47) == "string" and { p47 } or p47;
    local v49 = #v48;
    local v50 = 1;

    while v50 < v49 do
        p46 = p46[v48[v50]];

        if p46 == nil then
            return 0;
        end;

        v50 = v50 + 1;
    end;

    return p46[v48[v49]] or 0;
end;

function u1.GetIntervalBackups() -- Line: 336
    -- upvalues: u4 (ref), Events (copy)
    if u4 then
        return u4;
    end;

    Events.ClientListen("EpochIntervalBackupUpdate", function(p51) -- Line: 343
        -- upvalues: u4 (ref)
        print("Client has received epoch interval backups");
        u4 = p51;
    end);
    u4 = Events.ClientCall("RetrievePlayerStatsIntervalBackups");

    return u4;
end;

function u1.ReloadIntervalBackups() -- Line: 355
    -- upvalues: u4 (ref), Events (copy)
    u4 = Events.ClientCall("RetrievePlayerStatsIntervalBackups");
end;

function u1.GetIntervalBackup(p52) -- Line: 360
    -- upvalues: u1 (copy)
    local v53 = u1.GetIntervalBackups()[p52];

    if v53 then
        return v53.Stats, v53.ID;
    end;

    warn("No interval backup for epoch interval " .. tostring(p52), debug.traceback());

    return nil;
end;

function u1.GetDailyTotal(p54, p55) -- Line: 372
    -- upvalues: u1 (copy), followTotalsPath (copy)
    local v56 = u1:Get();
    local v57 = followTotalsPath(u1.GetIntervalBackup("Day").Totals, p55);

    return followTotalsPath(v56.Totals, p55) - v57;
end;

return u1;