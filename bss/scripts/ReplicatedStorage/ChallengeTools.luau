-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {
    StickBug = "StickBug2",
    CoconutCrab = "CCrab4",
    AntHill2 = "Ant2"
};
local u3 = {
    Ant2 = "Ant",
    Ant3 = "Ant",
    StickBug = "Stick Bug",
    StickBug2 = "Stick Bug",
    CoconutCrab = "Coconut Crab"
};
local u4 = {
    Ant2 = { "Ant" },
    Ant3 = { "Ant", "Ant2" },
    StickBug2 = { "StickBug" }
};

function v1.BoardNameToChallengeTag(p5) -- Line: 26
    -- upvalues: u2 (copy)
    return u2[p5];
end;

function v1.ChallengeTagToDisplayName(p6) -- Line: 32
    -- upvalues: u3 (copy)
    return u3[p6] or p6;
end;

function v1.ChallengeTagToAliases(p7) -- Line: 39
    -- upvalues: u4 (copy)
    return u4[p7] or {};
end;

local u8 = { "Hour", "Day", "Week", "Month" };
local CentralTime = require(game.ReplicatedStorage.CentralTime);
local u9 = {
    Hour = "H",
    Day = "D",
    Week = "W",
    Month = "M"
};

local function challengeIntervalTag(p10, p11) -- Line: 66
    -- upvalues: CentralTime (copy), u9 (copy)
    local EpochID = CentralTime.GetEpochID(p11);

    return p10 .. ":" .. u9[p11] .. tostring(EpochID);
end;

function v1.RegisterScore(p12, p13, p14, p15, p16) -- Line: 73
    -- upvalues: u8 (copy), CentralTime (copy), u9 (copy)
    if not p12.Challenges then
        p12.Challenges = {};
    end;

    local v17 = p16 and (1 / 0) or 0;
    local v18 = p12.Challenges[p13] or v17;
    local v19;

    if not p16 and v18 < p14 or p16 and p14 < v18 then
        p12.Challenges[p13] = p14;
        v19 = true;
    else
        v19 = false;
    end;

    for _, v in ipairs(u8) do
        local EpochID = CentralTime.GetEpochID(v);
        local v20 = p13 .. ":" .. u9[v] .. tostring(EpochID);
        local v21 = p12.Challenges[v20] or v17;

        if not p16 and v21 < p14 or p16 and p14 < v21 then
            p12.Challenges[v20] = p14;
            v19 = true;
        end;
    end;

    if v19 and p15 then
        require(game.ServerStorage.LeaderboardManager).SavePlayerToBoards(p15);
        require(game.ServerStorage.PlayerTools).CacheResetStat(p12, "Challenges", {
            UpdateQuestMenu = true
        });
    end;
end;

function v1.GetScore(p22, p23, p24, p25, p26) -- Line: 133
    -- upvalues: u9 (copy), CentralTime (copy)
    local v27 = p26 and (1 / 0) or 0;

    if not p22 then
        return v27;
    end;

    local Challenges = p22.Challenges;

    if not Challenges then
        return v27;
    end;

    if not p24 then
        return Challenges[p23] or v27;
    end;

    local v28 = u9[p24];
    local v29 = p25 or CentralTime.GetEpochID(p24);

    return Challenges[p23 .. ":" .. v28 .. tostring(v29)] or v27;
end;

function v1.ResetScore(p30, p31, p32) -- Line: 163
    local Challenges = p30.Challenges;

    if not Challenges then
        return;
    end;

    Challenges[p31] = nil;

    if p32 then
        return;
    end;

    for i, _ in pairs(Challenges) do
        if string.find(i, p31) then
            Challenges[i] = nil;
        end;
    end;
end;

return v1;