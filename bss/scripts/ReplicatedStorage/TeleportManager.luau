-- Decompiled with Potassium's decompiler.

local TeleportService = game:GetService("TeleportService");
local u1 = {
    ["601130232"] = {
        Main = 1537690962,
        ["Hive Hub"] = 15579077077,
        ["Classic Minigame"] = 17579225831,
        ["Retro Challenge Lobby"] = 17579226768
    },
    ["644059407"] = {
        Main = 1711225832,
        ["Hive Hub"] = 15476489646,
        ["Classic Minigame"] = 17506526270,
        ["Retro Challenge Lobby"] = 17573622029
    },
    ["1285891599"] = {
        Main = 3700201215,
        ["Hive Hub"] = 15571389450,
        ["Classic Minigame"] = 17582544260,
        ["Retro Challenge Lobby"] = 17582551139
    },
    ["1354624888"] = {
        Main = 4079902982,
        ["Hive Hub"] = 15679230881,
        ["Classic Minigame"] = 17584373364,
        ["Retro Challenge Lobby"] = 17584383523
    },
    ["1289954547"] = {
        Main = 3719762683,
        ["Hive Hub"] = 15763567572,
        ["Classic Minigame"] = 17584365319,
        ["Retro Challenge Lobby"] = 114856167985827
    },
    ["1595763241"] = {
        Main = 4761362334
    }
};
local u2 = {};
local u3 = {};
local u4 = {};
local u5 = {};
local u6 = {
    ["601130232"] = "Release",
    ["644059407"] = "Buzz",
    ["1285891599"] = "Buzztest2",
    ["1354624888"] = "Test Group",
    ["1289954547"] = "Public Test Realm",
    ["1595763241"] = "Roblox Test Place"
};

for i, v in pairs(u1) do
    local v7 = i;

    for i2, v2 in pairs(v) do
        local v8 = tostring(v2);
        u2[v8] = v7;
        u3[v8] = i2;
    end;
end;

function u4.GetPlaceType() -- Line: 85
    -- upvalues: u3 (copy)
    return u3[tostring(game.PlaceId)] or "Main";
end;

function u4.CheckExperienceWhitelist(p9) -- Line: 90
    -- upvalues: u4 (copy), u5 (copy)
    local v10 = u5[u4.GetExperienceName()];

    if not v10 then
        return true;
    end;

    local v11 = v10[tostring(p9.UserId)];
    print("userId", p9.UserId, "whitelist", u5);

    if not v11 then
        p9:Kick("You do not have permissions to access this experience");
    end;

    return v11;
end;

function u4.GetExperiencePlaceMap() -- Line: 112
    -- upvalues: u2 (copy), u1 (copy)
    return u1[u2[tostring(game.PlaceId)]];
end;

function u4.GetExperienceID() -- Line: 126
    -- upvalues: u2 (copy)
    local v12 = u2[tostring(game.PlaceId)];

    return tonumber(v12);
end;

function u4.GetExperienceName() -- Line: 133
    -- upvalues: u2 (copy), u6 (copy)
    return u6[u2[tostring(game.PlaceId)]];
end;

function u4.GetPlaceTypeID(p13) -- Line: 140
    -- upvalues: u4 (copy)
    return u4.GetExperiencePlaceMap()[p13];
end;

local u14 = {};

function u4.TeleportPlayer(u15, u16, p17) -- Line: 151
    -- upvalues: u14 (copy), u4 (copy), TeleportService (copy)
    local PlayerTools = require(game.ServerStorage.PlayerTools);
    local Stats = PlayerTools.GetStats(u15);

    if not Stats then
        return false;
    end;

    if not PlayerTools.IsLoaded(u15) then
        return false;
    end;

    if u14[u15] then
        return;
    end;

    local u18 = p17 or u4.GetExperiencePlaceMap()[u16];
    require(game.ReplicatedStorage.Events).ServerCall("TeleportingToPlace", u15, u16, u18);
    local u19 = nil;
    pcall(function() -- Line: 178
        -- upvalues: u19 (ref), u15 (copy), u16 (copy)
        u19 = require(game.ServerStorage.HiveHubHop).RecentServers(u15, u16);
    end);
    local _ = Stats.LiveSession;

    if not require(game.ServerStorage.PlayerSessionManager).RemovePlayer(u15, true) then
        warn("Could not teleport: PlayerManager could not remove player");

        return false;
    end;

    print("trying to teleport player");
    u14[u15] = true;
    task.spawn(function() -- Line: 220
        -- upvalues: u19 (ref), u15 (copy), u18 (ref), TeleportService (ref), u14 (ref)
        local u20 = nil;

        if u19 then
            task.spawn(function() -- Line: 226
                -- upvalues: u20 (ref), u19 (ref)
                pcall(function() -- Line: 227
                    -- upvalues: u20 (ref), u19 (ref)
                    u20 = require(game.ServerStorage.HiveHubHop).FindServer(u19);
                end);
            end);
        end;

        task.wait(3);
        local v21 = 20;

        while v21 > 0 do
            if not u15:IsDescendantOf(game) then
                warn("player is no longer descendant of the game");
                break;
            end;

            local success, result = pcall(function() -- Line: 243
                -- upvalues: u20 (ref), u15 (ref), u18 (ref), TeleportService (ref)
                if not u20 then
                    TeleportService:Teleport(u18, u15);

                    return;
                end;

                local v22 = u20;
                u20 = nil;
                require(game.ServerStorage.HiveHubHop).TeleportToServer(u15, u18, v22);
            end);

            if success then
                print("successfully teleported player");
                break;
            end;

            warn(result);
            task.wait(1);
            v21 = v21 - 1;
        end;

        u14[u15] = nil;
    end);
end;

return u4;