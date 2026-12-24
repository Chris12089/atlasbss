-- Decompiled with Potassium's decompiler.

local u27 = {
    Get = function(p1, p2) -- Line: 6, Name: Get
        if p1 == nil then
            return nil;
        end;

        if type(p2) == "string" then
            return p1[p2];
        end;

        local v3 = 1;

        while v3 <= #p2 do
            p1 = p1[p2[v3]];

            if p1 == nil then
                return nil;
            end;

            v3 = v3 + 1;
        end;

        return p1;
    end,

    Set = function(p4, p5, p6) -- Line: 31, Name: Set
        if p4 == nil then
            return;
        end;

        if type(p5) == "string" then
            p4[p5] = p6;

            return;
        end;

        local v7 = 1;

        while v7 < #p5 do
            local v8 = p4[p5[v7]];

            if v8 == nil then
                v8 = {};
                p4[p5[v7]] = v8;
            end;

            v7 = v7 + 1;
            p4 = v8;
        end;

        p4[p5[#p5]] = p6;
    end,

    DiscoveredBeeCount = function(p9, p10, p11, p12) -- Line: 62, Name: DiscoveredBeeCount
        if not p9 then
            return 0;
        end;

        local DiscoveredBees = p9.DiscoveredBees;

        if not DiscoveredBees then
            return 0;
        end;

        if p10 == nil and (p11 == nil and p12 == nil) then
            return #DiscoveredBees;
        end;

        local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
        local v13 = 0;

        for _, v in ipairs(DiscoveredBees) do
            BeeTypes:GetStat(v, "ColorType");
            local v14 = (not p10 or BeeTypes:GetStat(v, "ColorType") == p10) and true or false;

            if v14 and (p11 and BeeTypes:GetStat(v, "Rarity") ~= p11) then
                v14 = false;
            end;

            if v14 and (p12 and v ~= p12) then
                v14 = false;
            end;

            if v14 then
                v13 = v13 + 1;
            end;
        end;

        return v13;
    end,

    HasEventBee = function(p15, p16) -- Line: 94, Name: HasEventBee
        local v17 = require(game.ReplicatedStorage.BeeTypes):Get(p16);

        if not v17 then
            return false;
        end;

        if v17.Rarity ~= "Event" then
            return false;
        end;

        local v18 = p16 .. "Bee";
        local v19 = p15.Eggs[v18 .. "Jelly"];

        if v19 ~= nil and v19 > 0 then
            return true;
        end;

        local v20 = p15.Eggs[v18];

        if v20 ~= nil and v20 > 0 then
            return true;
        end;

        local v21 = require(game.ReplicatedStorage.StatTools).DiscoveredBeeCount(p15, nil, nil, p16);

        return v21 ~= nil and v21 > 0;
    end,

    GetSystemTimes = function(p22, p23, p24) -- Line: 133, Name: GetSystemTimes
        local v25;

        if p23 then
            v25 = p22.ServerSide.SystemTimes;

            if not v25 then
                v25 = {};
                p22.ServerSide.SystemTimes = v25;
            end;
        else
            v25 = p22.SystemTimes;

            if not v25 then
                v25 = {};
                p22.SystemTimes = v25;
            end;
        end;

        local v26;

        if p24 then
            v26 = v25[p24];

            if not v26 then
                v26 = {};
                v25[p24] = v26;
            end;
        else
            v26 = v25;
        end;

        return v26;
    end
};

function u27.SetCooldown(p28, p29, p30, p31) -- Line: 167
    -- upvalues: u27 (copy)
    u27.GetSystemTimes(p28, p30, p31)[p29] = require(game.ReplicatedStorage.OsTime)();
end;

function u27.CheckCooldown(p32, p33, p34, p35, p36) -- Line: 182
    -- upvalues: u27 (copy)
    local SystemTimes = u27.GetSystemTimes(p32, p35, p36);
    local v37 = SystemTimes[p33];

    if not v37 then
        return true;
    end;

    local v38 = p34 <= require(game.ReplicatedStorage.OsTime)() - v37;

    if v38 then
        SystemTimes[p33] = nil;
    end;

    return v38, v37;
end;

function u27.GetLastCooldownTime(p39, p40, p41, p42) -- Line: 206
    -- upvalues: u27 (copy)
    return u27.GetSystemTimes(p39, p41, p42)[p40] or 0;
end;

function u27.PrintCooldownTagsSubArray(p43, p44, p45) -- Line: 221
    -- upvalues: u27 (copy)
    local SystemTimes = u27.GetSystemTimes(p43, p44, p45);
    local v46 = game:GetService("HttpService"):JSONEncode(SystemTimes);
    print("Str len " .. string.len(v46));
    print(v46);
end;

function u27.GetFlags(p47, p48) -- Line: 234
    local v49;

    if p48 then
        v49 = p47.ServerSide.Flags;

        if not v49 then
            local v50 = {};
            p47.ServerSide.Flags = v50;

            return v50;
        end;
    else
        v49 = p47.Flags;

        if not v49 then
            v49 = {};
            p47.Flags = v49;
        end;
    end;

    return v49;
end;

function u27.HasFlag(p51, p52, p53) -- Line: 254
    -- upvalues: u27 (copy)
    local Flags = u27.GetFlags(p51, p53);

    for i, v in ipairs(Flags) do
        if v == p52 then
            return true, i;
        end;
    end;

    return false;
end;

function u27.HasFlags(p54, p55, p56) -- Line: 267
    -- upvalues: u27 (copy)
    local Flags = u27.GetFlags(p54, p56);

    for _, v in ipairs(p55) do
        local v57 = v;
        local v58 = false;

        for _, v2 in ipairs(Flags) do
            if v57 == v2 then
                v58 = true;
                break;
            end;
        end;

        if not v58 then
            return false;
        end;
    end;

    return true;
end;

function u27.SetFlag(p59, p60, p61) -- Line: 294
    -- upvalues: u27 (copy)
    if u27.HasFlag(p59, p60, p61) then
        return;
    end;

    local Flags = u27.GetFlags(p59, p61);
    table.insert(Flags, p60);
end;

function u27.RemoveFlag(p62, p63, p64) -- Line: 305
    -- upvalues: u27 (copy)
    local v65, v66 = u27.HasFlag(p62, p63, p64);

    if not v65 then
        return false;
    end;

    local Flags = u27.GetFlags(p62, p64);
    table.remove(Flags, v66);

    return true, v66;
end;

function u27.CheckReqs(p67, p68, p69) -- Line: 326
    return require(game.ReplicatedStorage.StatReqs).Check(p67, p68, p69);
end;

u27.HasReqs = u27.CheckReqs;

function u27.GetSetting(p70, p71) -- Line: 334
    if not p70.Settings then
        p70.Settings = {};
    end;

    return p70.Settings[p71];
end;

function u27.GetBadgeTier(p72, p73) -- Line: 344
    require(game.ReplicatedStorage.Badges);

    return p72.Badges and (p72.Badges[p73] or 0) or 0;
end;

function u27.HasBadge(p74, p75, p76) -- Line: 358
    return require(game.ReplicatedStorage.Badges).StatsHas(p74, p75, p76);
end;

function u27.GetCubInfo(p77) -- Line: 372
    local Cubs = p77.Cubs;

    if not Cubs then
        Cubs = {
            TotalGiven = 0,
            Active = true,
            EquippedID = nil,
            Skins = {},
            Files = {}
        };
        p77.Cubs = Cubs;
    end;

    return Cubs;
end;

function u27.GetEquippedCubFile(p78) -- Line: 395
    -- upvalues: u27 (copy)
    local CubInfo = u27.GetCubInfo(p78);

    if not CubInfo then
        return nil;
    end;

    if CubInfo.EquippedID then
        return CubInfo.Files[tostring(CubInfo.EquippedID)];
    end;

    return nil;
end;

function u27.HasCubBuddy(p79) -- Line: 420
    -- upvalues: u27 (copy)
    return u27.GetEquippedCubFile(p79) ~= nil;
end;

function u27.CubIsActive(p80) -- Line: 427
    -- upvalues: u27 (copy)
    local CubInfo = u27.GetCubInfo(p80);

    if CubInfo then
        return CubInfo.Active;
    end;

    return false;
end;

function u27.HasCubSkin(p81, p82) -- Line: 440
    -- upvalues: u27 (copy)
    if p82 == "Black" then
        return u27.HasCubBuddy(p81);
    end;

    local CubInfo = u27.GetCubInfo(p81);

    if not CubInfo then
        return false;
    end;

    for _, v in ipairs(CubInfo.Skins or {}) do
        if v == p82 then
            return true;
        end;
    end;

    return false;
end;

function u27.GiveCubSkin(p83, p84) -- Line: 474
    -- upvalues: u27 (copy)
    if u27.HasCubSkin(p83, p84) then
        return;
    end;

    if p84 == "Black" then
        warn("trying to give cub skin: Black Cub");

        return;
    end;

    local CubInfo = u27.GetCubInfo(p83);

    if not CubInfo.Skins then
        CubInfo.Skins = {};
    end;

    table.insert(CubInfo.Skins, p84);
end;

function u27.RemoveCubSkin(p85, p86) -- Line: 496
    -- upvalues: u27 (copy)
    local CubInfo = u27.GetCubInfo(p85);

    if not CubInfo then
        return;
    end;

    if p86 == "Black" then
        warn("trying to remove Black Cub Skin from inventory");

        return;
    end;

    local v87 = {};

    for _, v in ipairs(CubInfo.Skins) do
        if v ~= p86 then
            table.insert(v87, v);
        end;
    end;

    CubInfo.Skins = v87;
end;

function u27.GetTotal(p88, p89) -- Line: 520
    local Totals = p88.Totals;

    if type(p89) ~= "string" then
        local v90 = #p89;

        for i = 1, v90 - 1 do
            Totals = Totals[p89[i]];

            if Totals == nil then
                return 0;
            end;

            local _ = i;
        end;

        p89 = p89[v90];
    end;

    return Totals[p89] or 0;
end;

function u27.IncrementTotalOld(p91, p92, p93) -- Line: 543
    local v94 = (p91.Totals[p92] or 0) + (p93 or 1);
    p91.Totals[p92] = v94;

    return v94;
end;

function u27.IncrementTotal(p95, p96, p97) -- Line: 557
    local Totals = p95.Totals;

    if type(p96) ~= "string" then
        local v98 = #p96;

        for i = 1, v98 - 1 do
            local v99 = p96[i];
            local v100 = Totals[v99];
            local v101;

            if v100 then
                Totals = v100;
                v101 = i;
            else
                local v102 = {};
                Totals[v99] = v102;
                Totals = v102;
                v101 = i;
            end;
        end;

        p96 = p96[v98];
    end;

    local v103 = (Totals[p96] or 0) + (p97 or 1);
    Totals[p96] = v103;

    return v103;
end;

function u27.CountBees(p104, p105) -- Line: 595
    return not (p104 and p104.Honeycomb) and 0 or require(game.ReplicatedStorage.HoneycombFileTools).Count(p104.Honeycomb, p105);
end;

function u27.GetDiscoveredGiftedTypesCount(p106) -- Line: 603
    -- upvalues: u27 (copy)
    return u27.ResolveDiscoveredGiftedTypesCount(p106);
end;

function u27.GetBeeFile(p107, p108, p109) -- Line: 622
    local HoneycombFileTools = require(game.ReplicatedStorage.HoneycombFileTools);

    if type(p108) == "string" then
        local string_sub_ret = string.sub(p108, 2);
        p108 = tonumber(string_sub_ret);
    end;

    if type(p109) == "string" then
        local string_sub_ret = string.sub(p109, 2);
        p109 = tonumber(string_sub_ret);
    end;

    return HoneycombFileTools.GetBeeFile(p107.Honeycomb, p108, p109);
end;

function u27.ResolveDiscoveredGiftedTypesCount(p110) -- Line: 640
    if not p110.DiscGiftTypes then
        p110.DiscGiftTypes = {};
    end;

    local GiftedMap = require(game.ReplicatedStorage.HoneycombFileTools).GetGiftedMap(p110.Honeycomb);
    local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
    local v111 = false;

    for _, v in ipairs(p110.DiscGiftTypes) do
        local ByID = BeeTypes:GetByID(v);

        if not GiftedMap[ByID.Name] then
            GiftedMap[ByID.Name] = true;
            v111 = true;
        end;
    end;

    local v112 = {};

    for i, _ in pairs(GiftedMap) do
        local ID = BeeTypes:Get(i).ID;
        table.insert(v112, ID);
    end;

    p110.DiscGiftTypes = v112;

    return #p110.DiscGiftTypes, v111;
end;

function u27.AddDiscoveredGiftedType(p113, p114) -- Line: 683
    -- upvalues: u27 (copy)
    if not p113.DiscGiftTypes then
        u27.ResolveDiscoveredGiftedTypesCount(p113);
    end;

    local ID = require(game.ReplicatedStorage.BeeTypes):Get(p114).ID;
    local v115 = false;

    for _, v in ipairs(p113.DiscGiftTypes) do
        if v == ID then
            v115 = true;
            break;
        end;
    end;

    if v115 then
        return false;
    end;

    table.insert(p113.DiscGiftTypes, ID);

    return true;
end;

function u27.GetDiscoveredGiftedTypesMap(p116) -- Line: 723
    if not p116.DiscGiftTypes then
        p116.DiscGiftTypes = {};
    end;

    local GiftedMap = require(game.ReplicatedStorage.HoneycombFileTools).GetGiftedMap(p116.Honeycomb);
    local BeeTypes = require(game.ReplicatedStorage.BeeTypes);

    for _, v in ipairs(p116.DiscGiftTypes) do
        local ByID = BeeTypes:GetByID(v);

        if not GiftedMap[ByID.Name] then
            GiftedMap[ByID.Name] = true;
        end;
    end;

    return GiftedMap;
end;

function u27.GetSessionTime(p117) -- Line: 753
    return require(game.ReplicatedStorage.OsTime)() - (p117.LoadTime or 0);
end;

function u27.GetTotalPlaytime(p118, p119) -- Line: 763
    -- upvalues: u27 (copy)
    local v120 = p118.PlaytimeAtLoad + u27.GetSessionTime(p118);

    if p119 then
        v120 = v120 + (p118.OfflineProgressTime or 0);
    end;

    return v120;
end;

local u121 = {
    Common = 1,
    Rare = 2,
    Epic = 3,
    Legendary = 4,
    Mythic = 5
};
local v122 = {};

for i, v in pairs(u121) do
    v122[v] = i;
end;

function u27.GetShroomTotals(p123) -- Line: 797
    local Puffshrooms = p123.Totals.Puffshrooms;

    if not Puffshrooms then
        Puffshrooms = {
            Total = 0,
            ByLvl = {},
            ByZone = {},
            ByRarity = {}
        };
        p123.Totals.Puffshrooms = Puffshrooms;
    end;

    return Puffshrooms;
end;

function u27.GetShroomZoneRarityTotal(p124, p125, p126, p127) -- Line: 814
    -- upvalues: u27 (copy), u121 (copy)
    local ByZone = u27.GetShroomTotals(p124).ByZone;
    local v128 = ByZone[p126];

    if not v128 then
        v128 = {};
        ByZone[p126] = v128;
    end;

    local v129 = "r" .. (u121[p125 or "Common"] or 1);
    local v130 = v128[v129] or 0;

    if p127 ~= nil then
        v128[v129] = v130 + p127;
    end;

    return v130;
end;

function u27.ResetShroomTotals(p131) -- Line: 842
    p131.Totals.Puffshrooms = {
        Total = 0,
        ByLvl = {},
        ByZone = {},
        ByRarity = {}
    };
end;

function u27.IncrementShroomTotal(p132, p133, p134, p135, p136) -- Line: 853
    -- upvalues: u27 (copy)
    local v137 = p136 or 1;
    local ShroomTotals = u27.GetShroomTotals(p132);

    if p135 then
        u27.GetShroomZoneRarityTotal(p132, p134, p135, v137);
    end;

    ShroomTotals.Total = ShroomTotals.Total + v137;

    if p133 ~= nil then
        local v138 = "_" .. math.clamp(p133, 1, 30);
        local ByLvl = ShroomTotals.ByLvl;
        ByLvl[v138] = (ByLvl[v138] or 0) + v137;
    end;

    if p134 then
        local ByRarity = p132.Totals.Puffshrooms.ByRarity;
        ByRarity[p134] = (ByRarity[p134] or 0) + v137;
    end;
end;

function u27.GetShroomLevelCount(p139, p140) -- Line: 889
    -- upvalues: u27 (copy)
    local ByLvl = u27.GetShroomTotals(p139).ByLvl;
    local v141 = 0;

    for i = p140 > 30 and 30 or p140, 30 do
        local v142 = ByLvl["_" .. i];
        local v143;

        if v142 == nil then
            v143 = i;
        else
            v141 = v141 + v142;
            v143 = i;
        end;
    end;

    return v141;
end;

function u27.GetShroomRarityCount(p144, p145) -- Line: 920
    -- upvalues: u27 (copy), u121 (copy)
    local ByRarity = u27.GetShroomTotals(p144).ByRarity;
    local v146 = u121[p145] or 1;
    local v147 = 0;

    for i, v in pairs(u121) do
        if v146 <= v then
            v147 = v147 + (ByRarity[i] or 0);
        end;
    end;

    return v147;
end;

function u27.GetShroomZoneCount(p148, p149, p150) -- Line: 953
    -- upvalues: u27 (copy), u121 (copy)
    local ByZone = u27.GetShroomTotals(p148).ByZone;
    local v151 = ByZone[p149];

    if not v151 then
        v151 = {};
        ByZone[p149] = v151;
    end;

    local v152 = 0;

    for i = p150 == nil and 1 or (u121[p150] or 1), 5 do
        local v153 = v151["r" .. i];
        local v154;

        if v153 == nil then
            v154 = i;
        else
            v152 = v152 + v153;
            v154 = i;
        end;
    end;

    return v152;
end;

function u27.GetTotalShroomCount(p155) -- Line: 1008
    -- upvalues: u27 (copy)
    return u27.GetShroomTotals(p155).Total;
end;

function u27.GetRoboChallengeLog(p156) -- Line: 1020
    return p156.RoboChallenges;
end;

function u27.GetActiveRoboBearChallenge(p157) -- Line: 1024
    local RoboChallenges = p157.RoboChallenges;

    if RoboChallenges then
        return RoboChallenges.ActiveChallenge;
    end;

    return nil;
end;

function u27.CheckIfRoboBearChallengeIsActive(p158) -- Line: 1031
    local RoboChallenges = p158.RoboChallenges;

    if RoboChallenges then
        return RoboChallenges.ActiveChallenge ~= nil;
    end;

    return false;
end;

function u27.CheckIfRoboBearChallengeRoundIsRunning(p159) -- Line: 1038
    local RoboChallenges = p159.RoboChallenges;

    if not RoboChallenges then
        return false;
    end;

    local ActiveChallenge = RoboChallenges.ActiveChallenge;

    if not ActiveChallenge then
        return false;
    end;

    local RoundState = ActiveChallenge.RoundState;

    if RoundState then
        if ActiveChallenge.RoundState == "Complete" then
            RoundState = false;
        else
            RoundState = ActiveChallenge.RoundState ~= "Lost";
        end;
    end;

    return RoundState;
end;

function u27.GetRoboBearChallengeRound(p160) -- Line: 1049
    local RoboChallenges = p160.RoboChallenges;

    if not RoboChallenges then
        return nil;
    end;

    local ActiveChallenge = RoboChallenges.ActiveChallenge;

    if ActiveChallenge then
        return ActiveChallenge.Round;
    end;

    return nil;
end;

function u27.IsInBoostingChallenge(p161) -- Line: 1058
    -- upvalues: u27 (copy)
    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        return true, true;
    end;

    return u27.CheckIfRoboBearChallengeRoundIsRunning(p161), false;
end;

local function _getPollenTotal(p162, p163) -- Line: 1079
    if p163.Zone ~= nil then
        if p163.Color == nil then
            return p162.Zones[p163.Zone] or 0;
        end;

        local v164 = p162.ZoneColors[p163.Zone];

        return v164 and (v164[p163.Color] or 0) or 0;
    end;

    if p163.Color ~= nil then
        return p162.Colors[p163.Color];
    end;

    if p163.Tag then
        return p162.ByTag[p163.Tag] or 0;
    end;

    if not p163.Tags then
        return p162.All;
    end;

    local v165 = 0;

    for _, _ in ipairs(p163.Tags) do
        v165 = v165 + (p162.ByTag[p163.Tag] or 0);
    end;

    return v165;
end;

function u27.GetRawPollenTotal(p166, p167, p168) -- Line: 1109
    -- upvalues: _getPollenTotal (copy)
    return _getPollenTotal(p166.Totals.Pollen, p167);
end;

function u27.GetPollenTotal(p169, p170, p171) -- Line: 1127
    -- upvalues: _getPollenTotal (copy)
    local v172;

    if p171 or p170.Challenge then
        v172 = p169.Totals.ChallengePollen;

        if not v172 then
            return 0;
        end;
    else
        v172 = p169.Totals.Pollen;
    end;

    return _getPollenTotal(v172, p170);
end;

function u27.HasItem(p173, p174) -- Line: 1152
    return require(game.ReplicatedStorage.ItemPackages).PlayerHas(p174, p173);
end;

function u27.HasItems(p175, p176) -- Line: 1158
    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

    for _, v in ipairs(p176) do
        if not ItemPackages.PlayerHas(v, p175) then
            return false;
        end;
    end;

    return true;
end;

function u27.ValidateIndexFormat(p177) -- Line: 1168
    local v178 = type(p177);

    if v178 == "string" then
        return true;
    end;

    if v178 ~= "table" then
        return false;
    end;

    local v179 = #p177;

    if v179 > 20 then
        return false;
    end;

    for i = 1, v179 do
        if type(p177[i]) ~= "string" then
            return false;
        end;

        local _ = i;
    end;

    return true;
end;

function u27.GetIntervalBackup(p180, p181) -- Line: 1198
    if not p180 then
        return nil;
    end;

    if not p180.ServerSide then
        return nil;
    end;

    if p181 == "All-Time" then
        return p180;
    end;

    local IntervalBackups = p180.ServerSide.IntervalBackups;

    if not IntervalBackups then
        warn("nil interval backups", debug.traceback());

        return nil;
    end;

    local v182 = IntervalBackups[p181];

    if v182 then
        return v182.Stats, v182.ID;
    end;

    warn("no interval backup for interval name " .. tostring(p181), debug.traceback());

    return nil;
end;

return u27;