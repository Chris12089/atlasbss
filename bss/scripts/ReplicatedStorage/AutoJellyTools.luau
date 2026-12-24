-- Decompiled with Potassium's decompiler.

local u1 = { "Common", "Rare", "Epic", "Legendary", "Mythic", "Event" };
local u2 = {};
local u3 = {
    SETTINGS_BOX_ENABLED = true,
    REMINDERS_ENABLED = true,
    STOPS_BOX_AT_QUESTION_ENABLED = true,

    GetMouseoverText = function() -- Line: 68, Name: GetMouseoverText
        local StarJelly = require(game.ReplicatedStorage.EggTypes):GetTypes().StarJelly;

        return StarJelly and StarJelly.AutoJelly and "Automatically use Royal Jellies (or Star Jellies) until certain features are found." or "Automatically use Royal Jellies until certain features are found.";
    end,

    BEE_TYPE_SETTING = "RollToBeeType",
    RARITY_SETTING = "RollToRarity",
    IGNORE_HIGHER_SETTING = "RollToBeeTypeIgnoreHigher",
    STOP_RARITY_SETTING = "RollToBeeTypeStopRarity",
    MUTATION_TYPE_SETTING = "RollToMutationType",
    ANY_RARITY = "Any"
};

for i, v in ipairs(u1) do
    u2[v] = i;
end;

function u3.GetRarityOrder() -- Line: 111
    -- upvalues: u1 (copy)
    return u1;
end;

function u3.GetRarityRank(p4) -- Line: 115
    -- upvalues: u2 (copy)
    return u2[p4] or 0;
end;

local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;

local function resolveTargetable() -- Line: 128
    -- upvalues: u5 (ref), u1 (copy), u6 (ref), u7 (ref), u8 (ref)
    if u5 then
        return;
    end;

    local EggTypes = require(game.ReplicatedStorage.EggTypes);
    local HCCellTypes = require(game.ReplicatedStorage.HCCellTypes);
    local v9 = {};

    for _, v in pairs(EggTypes:GetTypes()) do
        if v.AutoJelly and v.RarityRates then
            for i, v2 in pairs(v.RarityRates) do
                if v2 > 0 then
                    v9[i] = true;
                end;
            end;
        end;
    end;

    local v10 = {};
    local v11 = {};
    local v12 = {};
    local v13 = {};

    for _, v in ipairs(u1) do
        if v9[v] then
            local v14 = v;
            local v15 = {};

            for _, v2 in ipairs(HCCellTypes:GetRarityPool(v)) do
                table.insert(v15, HCCellTypes:GetBeeType(v2));
            end;

            table.sort(v15);

            if #v15 > 0 then
                table.insert(v11, v14);
                v12[v14] = #v15;
            end;

            for _, v2 in ipairs(v15) do
                local v16 = {
                    Name = v2,
                    Rarity = v14
                };
                table.insert(v13, v16);
                v10[v2] = v16;
            end;
        end;
    end;

    u5 = v13;
    u6 = v10;
    u7 = v11;
    u8 = v12;
end;

function u3.GetTargetableBeeTypes() -- Line: 183
    -- upvalues: resolveTargetable (copy), u5 (ref)
    resolveTargetable();

    return u5;
end;

function u3.IsTargetableBeeType(p17) -- Line: 189
    -- upvalues: resolveTargetable (copy), u6 (ref)
    if type(p17) ~= "string" then
        return false;
    end;

    resolveTargetable();

    return u6[p17] ~= nil;
end;

function u3.GetTargetableRarity(p18) -- Line: 195
    -- upvalues: resolveTargetable (copy), u6 (ref)
    if type(p18) ~= "string" then
        return nil;
    end;

    resolveTargetable();
    local v19 = u6[p18];

    if v19 then
        v19 = v19.Rarity;
    end;

    return v19;
end;

function u3.GetRollableRarities() -- Line: 203
    -- upvalues: resolveTargetable (copy), u7 (ref)
    resolveTargetable();

    return u7;
end;

function u3.IsRollableRarity(p20) -- Line: 209
    -- upvalues: resolveTargetable (copy), u7 (ref)
    if type(p20) ~= "string" then
        return false;
    end;

    resolveTargetable();

    return table.find(u7, p20) ~= nil;
end;

function u3.GetHighestRarity(p21) -- Line: 216
    -- upvalues: resolveTargetable (copy), u6 (ref), u2 (copy)
    resolveTargetable();
    local v22 = nil;

    for _, v in ipairs(p21) do
        local v23 = u6[v];

        if v23 and (not v22 or u2[v23.Rarity] > u2[v22]) then
            v22 = v23.Rarity;
        end;
    end;

    return v22;
end;

function u3.GetHigherRarities(p24) -- Line: 229
    -- upvalues: u3 (copy), u7 (ref), u2 (copy)
    local v25 = {};
    local v26 = type(p24) == "string" and { p24 } or p24;

    if type(v26) ~= "table" then
        return v25;
    end;

    local HighestRarity = u3.GetHighestRarity(v26);

    if not HighestRarity then
        return v25;
    end;

    for _, v in ipairs(u7) do
        if u2[v] > u2[HighestRarity] then
            table.insert(v25, v);
        end;
    end;

    return v25;
end;

function u3.GetStopRarityText(p27) -- Line: 248
    -- upvalues: resolveTargetable (copy), u7 (ref)
    resolveTargetable();

    if p27 == u7[#u7] then
        return p27;
    end;

    return p27 .. "+";
end;

function u3.ParseBeeTypes(p28) -- Line: 264
    -- upvalues: resolveTargetable (copy), u6 (ref), u5 (ref)
    local v29 = {};

    if type(p28) ~= "string" then
        return v29;
    end;

    resolveTargetable();
    local v30 = {};

    for i in string.gmatch(p28, "[^,]+") do
        if u6[i] then
            v30[i] = true;
        end;
    end;

    for _, v in ipairs(u5) do
        if v30[v.Name] then
            table.insert(v29, v.Name);
        end;
    end;

    return v29;
end;

function u3.JoinBeeTypes(p31) -- Line: 284
    if #p31 <= 0 then
        return false;
    end;

    return table.concat(p31, ",");
end;

function u3.IsValidBeeTypesValue(p32) -- Line: 290
    -- upvalues: resolveTargetable (copy), u6 (ref)
    if type(p32) ~= "string" then
        return false;
    end;

    if #p32 > 1000 then
        return false;
    end;

    resolveTargetable();
    local v33 = {};
    local v34 = 0;
    local v35 = 0;

    for i in string.gmatch(p32, "[^,]+") do
        if not u6[i] or v33[i] then
            return false;
        end;

        v33[i] = true;
        v34 = v34 + 1;
        v35 = v35 + #i;
    end;

    if v34 <= 0 then
        return false;
    end;

    return #p32 == v35 + v34 - 1;
end;

local function runsToHighest(p36) -- Line: 318
    -- upvalues: u7 (ref)
    local table_find_ret = table.find(u7, p36[1]);

    if not table_find_ret then
        return false;
    end;

    if table_find_ret + #p36 - 1 ~= #u7 then
        return false;
    end;

    for i, v in ipairs(p36) do
        if u7[table_find_ret + i - 1] ~= v then
            return false;
        end;
    end;

    return true;
end;

function u3.ParseRarities(p37) -- Line: 330
    -- upvalues: resolveTargetable (copy), u3 (copy), u7 (ref)
    local v38 = {};

    if type(p37) ~= "string" then
        return v38, false;
    end;

    resolveTargetable();

    if p37 == u3.ANY_RARITY then
        for _, v in ipairs(u7) do
            table.insert(v38, v);
        end;

        return v38, true;
    end;

    local v39 = {};

    for i in string.gmatch(p37, "[^,]+") do
        v39[i] = true;
    end;

    for _, v in ipairs(u7) do
        if v39[v] then
            table.insert(v38, v);
        end;
    end;

    return v38, false;
end;

function u3.JoinRarities(p40) -- Line: 354
    if #p40 <= 0 then
        return false;
    end;

    return table.concat(p40, ",");
end;

function u3.IsValidRaritiesValue(p41) -- Line: 360
    -- upvalues: u3 (copy), resolveTargetable (copy), u7 (ref)
    if type(p41) ~= "string" then
        return false;
    end;

    if #p41 > 100 then
        return false;
    end;

    if p41 == u3.ANY_RARITY then
        return true;
    end;

    resolveTargetable();
    local v42 = {};
    local v43 = 0;
    local v44 = 0;

    for i in string.gmatch(p41, "[^,]+") do
        if not table.find(u7, i) or v42[i] then
            return false;
        end;

        v42[i] = true;
        v43 = v43 + 1;
        v44 = v44 + #i;
    end;

    if v43 <= 0 then
        return false;
    end;

    return #p41 == v44 + v43 - 1;
end;

function u3.GetRaritiesText(p45, p46) -- Line: 380
    -- upvalues: u3 (copy), resolveTargetable (copy), runsToHighest (copy)
    if p46 then
        return u3.ANY_RARITY;
    end;

    resolveTargetable();
    local v47 = #p45;

    if v47 <= 0 then
        return "";
    end;

    if v47 == 1 then
        return p45[1];
    end;

    if runsToHighest(p45) then
        return p45[1] .. "+";
    end;

    if v47 == 2 then
        return p45[1] .. ", " .. p45[2];
    end;

    return v47 .. " Rarities";
end;

local u48 = nil;
local u49 = nil;
local u50 = nil;

local function resolveMutationGroups() -- Line: 403
    -- upvalues: u48 (ref), u49 (ref), u50 (ref)
    if u48 then
        return;
    end;

    local BeeMutations = require(game.ReplicatedStorage.BeeStats.BeeMutations);
    local v51 = {};
    local v52 = {};
    local v53 = 0;
    local v54 = {};

    for i, v in pairs(BeeMutations.GetMutationTypes()) do
        local v55 = v.Group or (v.DisplayName or i);
        local v56 = v.BaseChance or 1;
        local v57 = v52[v55];

        if not v57 then
            v57 = {
                Share = 0,
                Name = v55
            };
            v52[v55] = v57;
            table.insert(v51, v57);
        end;

        v57.Share = v57.Share + v56;
        v53 = v53 + v56;
        v54[i] = v55;
    end;

    for _, v in ipairs(v51) do
        v.Share = v53 <= 0 and 0 or v.Share / v53;
    end;

    table.sort(v51, function(p58, p59) -- Line: 436
        if p58.Share == p59.Share then
            return p58.Name < p59.Name;
        end;

        return p58.Share > p59.Share;
    end);
    u48 = v51;
    u49 = v52;
    u50 = v54;
end;

function u3.GetMutationGroups() -- Line: 447
    -- upvalues: resolveMutationGroups (copy), u48 (ref)
    resolveMutationGroups();

    return u48;
end;

function u3.IsMutationGroup(p60) -- Line: 454
    -- upvalues: resolveMutationGroups (copy), u49 (ref)
    if type(p60) ~= "string" then
        return false;
    end;

    resolveMutationGroups();

    return u49[p60] ~= nil;
end;

function u3.GetMutationShare(p61) -- Line: 460
    -- upvalues: resolveMutationGroups (copy), u49 (ref)
    if not p61 then
        return 1;
    end;

    resolveMutationGroups();
    local v62 = u49[p61];

    return v62 and v62.Share or 0;
end;

function u3.ParseMutationTypes(p63) -- Line: 471
    -- upvalues: resolveMutationGroups (copy), u49 (ref), u48 (ref)
    local v64 = {};

    if type(p63) ~= "string" then
        return v64;
    end;

    resolveMutationGroups();
    local v65 = {};

    for i in string.gmatch(p63, "[^,]+") do
        if u49[i] then
            v65[i] = true;
        end;
    end;

    for _, v in ipairs(u48) do
        if v65[v.Name] then
            table.insert(v64, v.Name);
        end;
    end;

    return v64;
end;

function u3.JoinMutationTypes(p66) -- Line: 492
    if #p66 <= 0 then
        return false;
    end;

    return table.concat(p66, ",");
end;

function u3.IsValidMutationTypesValue(p67) -- Line: 498
    -- upvalues: resolveMutationGroups (copy), u49 (ref)
    if type(p67) ~= "string" then
        return false;
    end;

    if #p67 > 300 then
        return false;
    end;

    resolveMutationGroups();
    local v68 = {};
    local v69 = 0;
    local v70 = 0;

    for i in string.gmatch(p67, "[^,]+") do
        if not u49[i] or v68[i] then
            return false;
        end;

        v68[i] = true;
        v69 = v69 + 1;
        v70 = v70 + #i;
    end;

    if v69 <= 0 then
        return false;
    end;

    return #p67 == v70 + v69 - 1;
end;

function u3.GetMutationTypesShare(p71) -- Line: 517
    -- upvalues: u3 (copy)
    if not p71 or #p71 <= 0 then
        return 1;
    end;

    local v72 = 0;

    for _, v in ipairs(p71) do
        v72 = v72 + u3.GetMutationShare(v);
    end;

    return math.min(1, v72);
end;

function u3.GetMutationTypesText(p73) -- Line: 527
    local v74 = #p73;

    if v74 <= 0 then
        return "Any";
    end;

    if v74 == 1 then
        return p73[1];
    end;

    local table_concat_ret = table.concat(p73, ", ");

    if #table_concat_ret <= 18 then
        return table_concat_ret;
    end;

    return v74 .. " Types";
end;

function u3.GetMutationGroupOf(p75) -- Line: 538
    -- upvalues: resolveMutationGroups (copy), u50 (ref)
    resolveMutationGroups();

    return u50[p75];
end;

function u3.GetSettings(p76) -- Line: 548
    -- upvalues: resolveTargetable (copy), u3 (copy), u7 (ref), u2 (copy)
    resolveTargetable();
    local v77 = p76 and p76.Settings or {};
    local v78 = u3.ParseBeeTypes(v77[u3.BEE_TYPE_SETTING]);
    local v79 = u3.ParseMutationTypes(v77[u3.MUTATION_TYPE_SETTING]);
    local v80, v81 = u3.ParseRarities(v77[u3.RARITY_SETTING]);

    if not u3.SETTINGS_BOX_ENABLED then
        v78 = #v78 > 1 and {} or v78;
        v80 = {};
        v79 = {};
        v81 = false;
    end;

    if #v80 <= 0 then
        local v82 = {};

        if v77.RollToLegendary == true then
            v82.Legendary = true;
            v82.Mythic = true;
        end;

        if v77.RollToMythic == true then
            v82.Mythic = true;
        end;

        for _, v in ipairs(u7) do
            if v82[v] then
                table.insert(v80, v);
            end;
        end;
    end;

    local v83 = {};

    for _, v in ipairs(v78) do
        v83[v] = true;
    end;

    local v84 = {};

    for _, v in ipairs(v80) do
        v84[v] = true;
    end;

    local v85 = {};

    for _, v in ipairs(v79) do
        v85[v] = true;
    end;

    local HighestRarity = u3.GetHighestRarity(v78);

    for _, v in ipairs(v80) do
        if not HighestRarity or u2[v] > u2[HighestRarity] then
            HighestRarity = v;
        end;
    end;

    local v86 = {};

    if HighestRarity then
        for _, v in ipairs(u7) do
            if u2[v] > u2[HighestRarity] then
                table.insert(v86, v);
            end;
        end;
    end;

    local v87 = v86[1];
    local v88 = v77[u3.STOP_RARITY_SETTING];

    if not table.find(v86, v88) then
        v88 = v87;
    end;

    local v89 = {
        Gifted = v77.RollToGifted == true,
        Mutation = v77.RollToMutation == true,
        MutationTypes = v79,
        MutationTypeSet = v85
    };
    local v90;

    if #v79 == 1 then
        v90 = v79[1];
    else
        v90 = nil;
    end;

    v89.MutationType = v90;
    v89.Rarities = v80;
    v89.RaritySet = v84;
    v89.AnyRarity = v81;
    v89.BeeTypes = v78;
    v89.BeeTypeSet = v83;
    local v91;

    if #v78 == 1 then
        v91 = v78[1];
    else
        v91 = nil;
    end;

    v89.BeeType = v91;
    v89.HighestRarity = HighestRarity;
    v89.HigherRarities = v86;
    v89.StopForHigher = v77[u3.IGNORE_HIGHER_SETTING] ~= true;
    v89.StopRarity = v88;
    v89.Legendary = v77.RollToLegendary == true;
    v89.Mythic = v77.RollToMythic == true;

    return v89;
end;

function u3.CopySettings(p92) -- Line: 671
    local v93 = {};

    for i, v in pairs(p92) do
        v93[i] = v;
    end;

    return v93;
end;

function u3.HasChoices(p94) -- Line: 680
    return (#p94.Rarities > 0 or (#p94.BeeTypes > 0 or p94.Gifted == true)) and true or p94.Mutation == true;
end;

function u3.StopsAtOnce(p95) -- Line: 685
    -- upvalues: resolveTargetable (copy), u5 (ref), u3 (copy)
    resolveTargetable();

    if p95.Gifted or p95.Mutation then
        return false;
    end;

    if #u5 <= 0 then
        return false;
    end;

    for _, v in ipairs(u5) do
        if u3.StopsFor(p95, v.Name, v.Rarity) ~= "Always" then
            return false;
        end;
    end;

    return true;
end;

function u3.IsOn(p96) -- Line: 699
    -- upvalues: u3 (copy)
    local v97 = u3.HasChoices(p96) and not u3.StopsAtOnce(p96);

    return v97;
end;

function u3.GetRequiredMutationGroups(p98) -- Line: 705
    -- upvalues: resolveMutationGroups (copy), u48 (ref)
    if not p98.Mutation then
        return nil;
    end;

    local v99 = #p98.MutationTypes;

    if v99 <= 0 then
        return nil;
    end;

    resolveMutationGroups();

    if #u48 <= v99 then
        return nil;
    end;

    local v100 = {};

    for _, v in ipairs(p98.MutationTypes) do
        v100[v] = true;
    end;

    return v100;
end;

function u3.DescribeTarget(p101) -- Line: 720
    local v102 = "";

    if p101.Gifted then
        v102 = v102 .. "Gifted ";
    end;

    if p101.Mutation then
        v102 = v102 .. "Mutated ";
    end;

    return v102 .. tostring(p101.BeeType) .. " Bee";
end;

function u3.StopsFor(p103, p104, p105) -- Line: 732
    -- upvalues: u2 (copy)
    local v106 = p103.HighestRarity ~= nil;

    if v106 and p103.StopForHigher then
        local v107 = u2[p105] or 0;

        if (u2[p103.HighestRarity] or 0) < v107 and (p103.StopRarity and (u2[p103.StopRarity] or 0) or 0) <= v107 then
            return "Always";
        end;
    end;

    local v108;

    if v106 then
        v108 = p103.RaritySet[p105] == true and true or p103.BeeTypeSet[p104] == true;
    else
        v108 = (p103.Gifted or p103.Mutation) == true;
    end;

    return v108 and ((p103.Gifted or p103.Mutation) and "WithTraits" or "Always") or nil;
end;

function u3.GetStopChances(p109, p110, p111) -- Line: 782
    -- upvalues: resolveTargetable (copy), u3 (copy), u1 (copy)
    resolveTargetable();
    local HCCellTypes = require(game.ReplicatedStorage.HCCellTypes);
    local v112 = {
        TotalHit = 0,
        TotalSafety = 0,
        Total = 0,
        InARoll = 0,
        Bees = {}
    };
    local v113 = p109.RarityRates or {};
    local math_min_ret = math.min(1, p109.TraitRates and p109.TraitRates.Gifted or 0);
    local u114 = 1;

    if p110.Gifted then
        u114 = u114 * math_min_ret;
    end;

    if p110.Mutation then
        u114 = u114 * math.min(1, p111 or 0) * u3.GetMutationTypesShare(p110.MutationTypes);
    end;

    local v115 = u3.CopySettings(p110);
    v115.StopForHigher = false;
    local v116 = 0;

    for _, v in ipairs(u1) do
        local v117 = v113[v] or 0;

        if v117 > 0 and #HCCellTypes:GetRarityPool(v) > 0 then
            v116 = v116 + v117;
        end;
    end;

    if v116 <= 0 then
        return v112;
    end;

    local function chanceOf(p118) -- Line: 838
        -- upvalues: u114 (ref)
        return p118 == "Always" and 1 or (p118 ~= "WithTraits" and 0 or u114);
    end;

    local v119 = {};

    for _, v in ipairs(u1) do
        local v120 = v113[v] or 0;
        local RarityPool = HCCellTypes:GetRarityPool(v);

        if v120 > 0 and #RarityPool > 0 then
            local v121 = v120 / v116 / #RarityPool;
            local v122 = v;

            for _, v2 in ipairs(RarityPool) do
                local BeeType = HCCellTypes:GetBeeType(v2);
                local v123 = u3.StopsFor(p110, BeeType, v122);
                local v124 = v123 == "Always" and 1 or (v123 ~= "WithTraits" and 0 or u114);
                local v125 = u3.StopsFor(v115, BeeType, v122);
                local math_min_ret2 = math.min(v124, v125 == "Always" and 1 or (v125 ~= "WithTraits" and 0 or u114));
                v112.TotalHit = v112.TotalHit + v121 * math_min_ret2;
                v112.TotalSafety = v112.TotalSafety + v121 * (v124 - math_min_ret2);
                table.insert(v119, {
                    BeeType = BeeType,
                    Rarity = v122,
                    Chance = v121,
                    Stops = v124,
                    Hit = math_min_ret2
                });
            end;
        end;
    end;

    v112.Total = v112.TotalHit + v112.TotalSafety;
    local v126 = 0;
    local v127 = 0;

    for _, v in ipairs(v119) do
        local v128 = v.Chance * (1 - v.Stops);

        if v128 > 0 and v.Chance < 1 then
            v126 = v126 + v128;
            v127 = v127 + v128 * (v112.Total - v.Chance * v.Stops) / (1 - v.Chance);
        end;
    end;

    if v126 > 0 then
        v112.InARoll = v127 / v126;
    else
        v112.InARoll = v112.Total;
    end;

    v112.Bees = v119;

    return v112;
end;

local function describeRarities(p129) -- Line: 913
    -- upvalues: runsToHighest (copy)
    if #p129 == 1 then
        return p129[1];
    end;

    if runsToHighest(p129) then
        return p129[1] .. "+";
    end;

    return table.concat(p129, " or ");
end;

function u3.GetStopSummary(p130) -- Line: 924
    -- upvalues: resolveTargetable (copy), u3 (copy), u6 (ref), u7 (ref), u8 (ref), u2 (copy), runsToHighest (copy)
    resolveTargetable();
    local v131 = {
        NotHigher = false,
        List = {},
        Wanted = {},
        Only = {},
        Also = {}
    };

    if not u3.HasChoices(p130) then
        return v131;
    end;

    local v132 = {};

    for _, v in ipairs(p130.BeeTypes) do
        local Rarity = u6[v].Rarity;

        if not p130.RaritySet[Rarity] then
            if not v132[Rarity] then
                v132[Rarity] = {};
            end;

            table.insert(v132[Rarity], v);
        end;
    end;

    local v133 = 0;

    for _, v in ipairs(u7) do
        local v134 = v132[v];

        if v134 and #v134 < u8[v] then
            v133 = v133 + #v134;
        end;
    end;

    if #p130.Rarities >= #u7 then
        table.insert(v131.List, {
            Text = "Any Bee"
        });
        table.insert(v131.Wanted, "Any Bee");
    else
        for _, v in ipairs(u7) do
            local v135 = v132[v];

            if p130.RaritySet[v] then
                table.insert(v131.List, {
                    Text = "Any " .. v .. " Bee"
                });
                table.insert(v131.Wanted, "Any " .. v .. " Bee");
            elseif v135 then
                local v136 = v;

                for _, v2 in ipairs(v135) do
                    table.insert(v131.List, {
                        Text = v2 .. " Bee",
                        BeeType = v2
                    });
                end;

                if #v135 >= u8[v136] then
                    table.insert(v131.Wanted, "Any " .. v136 .. " Bee");
                elseif v133 <= 6 or #v135 == 1 then
                    for _, v2 in ipairs(v135) do
                        table.insert(v131.Wanted, v2 .. " Bee");
                    end;
                else
                    table.insert(v131.Wanted, #v135 .. " " .. v136 .. " Bees");
                end;
            end;
        end;
    end;

    if #v131.List <= 0 then
        table.insert(v131.List, {
            Text = "Any Bee"
        });
        table.insert(v131.Wanted, "Any Bee");
    end;

    if p130.Gifted then
        table.insert(v131.Only, "Gifted");
    end;

    if p130.Mutation then
        if u3.GetRequiredMutationGroups(p130) then
            for i, v in ipairs(p130.MutationTypes) do
                table.insert(v131.Only, (i > 1 and "or " or "") .. v .. " Mutation");
            end;
        else
            table.insert(v131.Only, "Mutated");
        end;
    end;

    if #p130.HigherRarities > 0 then
        if p130.StopForHigher then
            local v137 = p130.StopRarity and (u2[p130.StopRarity] or 0) or 0;
            local v138 = {};

            for _, v in ipairs(p130.HigherRarities) do
                if v137 <= u2[v] then
                    table.insert(v138, v);
                end;
            end;

            if #v138 > 0 then
                local Also = v131.Also;
                local v139;

                if #v138 == 1 then
                    v139 = v138[1];
                elseif runsToHighest(v138) then
                    v139 = v138[1] .. "+";
                else
                    v139 = table.concat(v138, " or ");
                end;

                table.insert(Also, "Any " .. v139 .. " Bee");

                return v131;
            end;
        else
            v131.NotHigher = true;
        end;
    end;

    return v131;
end;

local function withArticle(p140) -- Line: 1064
    if string.match(p140, "^[AEIOUaeiou]") then
        return "an " .. p140;
    end;

    return "a " .. p140;
end;

local function joinWithOr(p141) -- Line: 1072
    local v142 = #p141;

    return v142 <= 1 and (p141[1] or "") or table.concat(p141, ", ", 1, v142 - 1) .. " or " .. p141[v142];
end;

function u3.DescribeStops(p143) -- Line: 1081
    -- upvalues: u3 (copy)
    local StopSummary = u3.GetStopSummary(p143);

    if #StopSummary.Wanted <= 0 then
        return nil;
    end;

    local v144 = {};
    local v145 = {};

    for _, v in ipairs(StopSummary.Wanted) do
        local string_match_ret = string.match(v, "^Any (.+) Bee$");

        if string_match_ret then
            table.insert(v144, string_match_ret);
        elseif v == "Any Bee" then
            table.insert(v145, "any Bee");
        else
            table.insert(v145, v);
        end;
    end;

    if #v144 > 0 then
        local v146 = #v144;
        local v147;

        if v146 <= 1 then
            v147 = v144[1] or "";
        else
            v147 = table.concat(v144, ", ", 1, v146 - 1) .. " or " .. v144[v146];
        end;

        table.insert(v145, "any " .. v147 .. " Bee");
    end;

    local v148 = {};

    for _, v in ipairs(StopSummary.Also) do
        local string_gsub_ret = string.gsub(v, "^Any ", "any ");
        table.insert(v148, string_gsub_ret);
    end;

    local v149 = {};
    local v150 = p143.Gifted == true;
    local v151 = p143.Mutation == true;
    local v152;

    if v151 and u3.GetRequiredMutationGroups(p143) then
        local MutationTypes = p143.MutationTypes;
        local v153 = #MutationTypes;
        local v154;

        if v153 <= 1 then
            v154 = MutationTypes[1] or "";
        else
            v154 = table.concat(MutationTypes, ", ", 1, v153 - 1) .. " or " .. MutationTypes[v153];
        end;

        v152 = v154 .. " Mutation";
    else
        v152 = nil;
    end;

    local v155;

    if #v145 == 1 and not string.match(v145[1], "^%d") then
        local v156 = "";

        if v150 then
            v156 = v156 .. "Gifted ";
        end;

        if v151 and not v152 then
            v156 = v156 .. "Mutated ";
        end;

        local v157 = v145[1];

        if string.sub(v157, 1, 4) == "any " then
            v155 = "any " .. v156 .. string.sub(v157, 5);
        else
            v155 = v156 .. v157;
        end;

        if v152 then
            local v158;

            if string.match(v152, "^[AEIOUaeiou]") then
                v158 = "an " .. v152;
            else
                v158 = "a " .. v152;
            end;

            v155 = v155 .. " with " .. v158;
        end;

        if #v148 > 0 and not v152 then
            local v159 = #v148;
            local v160;

            if v159 <= 1 then
                v160 = v148[1] or "";
            else
                v160 = table.concat(v148, ", ", 1, v159 - 1) .. " or " .. v148[v159];
            end;

            v155 = v155 .. " or " .. v160;
            v148 = {};
        end;
    else
        local v161 = #v145;

        if v161 <= 1 then
            v155 = v145[1] or "";
        else
            v155 = table.concat(v145, ", ", 1, v161 - 1) .. " or " .. v145[v161];
        end;

        if v150 or v151 then
            local v162 = "ONLY";

            if v150 and (v151 and not v152) then
                v162 = v162 .. " if Gifted and Mutated";
            elseif v150 then
                v162 = v162 .. " if Gifted";
            elseif not v152 then
                v162 = v162 .. " if Mutated";
            end;

            if v152 then
                local v163;

                if string.match(v152, "^[AEIOUaeiou]") then
                    v163 = "an " .. v152;
                else
                    v163 = "a " .. v152;
                end;

                v162 = v162 .. " with " .. v163;
            end;

            table.insert(v149, v162 .. ".");
        end;
    end;

    for _, v in ipairs(v148) do
        table.insert(v149, "Also stops for " .. v .. ".");
    end;

    return v155, v149;
end;

local function formatPercent(p164) -- Line: 1203
    local v165 = p164 * 100;

    if v165 >= 10 then
        return string.format("%d%%", (math.floor(v165 + 0.5)));
    end;

    if v165 >= 1 then
        return string.gsub(string.format("%.1f", v165), "%.0$", "") .. "%";
    end;

    return string.format("%.2g", v165) .. "%";
end;

local function roundToFigures(p166, p167) -- Line: 1215
    if p166 < 1 then
        return 1;
    end;

    local math_log10_ret = math.log10(p166);
    local v168 = 10 ^ (math.floor(math_log10_ret) + 1 - p167);
    local v169 = v168 < 1 and 1 or v168;

    return math.floor(p166 / v169 + 0.5) * v169;
end;

local function formatChance(p170) -- Line: 1225
    -- upvalues: formatPercent (copy)
    if p170 >= 0.0001 then
        return formatPercent(p170);
    end;

    local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
    local v171 = 1 / p170;
    local v172;

    if v171 < 1 then
        v172 = 1;
    else
        local math_log10_ret = math.log10(v171);
        local v173 = 10 ^ (math.floor(math_log10_ret) + 1 - 3);
        local v174 = v173 < 1 and 1 or v173;
        v172 = math.floor(v171 / v174 + 0.5) * v174;
    end;

    return "1 in " .. NumberCommas(v172);
end;

local function getSucceed(p175, p176) -- Line: 1234
    local v177;

    if p175 * p176 < 1e-6 then
        v177 = p175 * p176;
    elseif p175 >= 1 then
        v177 = 1;
    else
        local v178 = p176 * math.log(1 - p175);
        v177 = 1 - math.exp(v178);
    end;

    local math_floor_ret = math.floor(v177 * 100 + 0.5);

    if math_floor_ret > 99 then
        return math_floor_ret, "over 99%";
    end;

    if math_floor_ret < 1 then
        return math_floor_ret, "under 1%";
    end;

    return math_floor_ret, "~" .. math_floor_ret .. "%";
end;

function u3.DescribeOdds(p179, p180, p181, p182) -- Line: 1262
    -- upvalues: u3 (copy), formatPercent (copy)
    local InARoll = u3.GetStopChances(p179, p180, p181).InARoll;

    if InARoll <= 0 then
        return nil;
    end;

    local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
    local v183 = p179.DisplayName or "jelly";
    local v184 = 1 / InARoll;
    local v185;

    if v184 < 1 then
        v185 = 1;
    else
        local math_log10_ret = math.log10(v184);
        local v186 = 10 ^ (math.floor(math_log10_ret) + 1 - 3);
        local v187 = v186 < 1 and 1 or v186;
        v185 = math.floor(v184 / v187 + 0.5) * v187;
    end;

    local v188 = NumberCommas(v185);
    local v189;

    if InARoll >= 0.0001 then
        v189 = "About " .. formatPercent(InARoll) .. " chance per " .. v183 .. " (~" .. v188 .. " on average).";
    elseif InARoll >= 1e-6 then
        v189 = "About 1 in " .. v188 .. " chance per " .. v183 .. ".";
    else
        v189 = "EXTREMELY rare: about 1 in " .. v188 .. " chance per " .. v183 .. ".";
    end;

    if p182 and p182 > 0 then
        local v190;

        if InARoll * p182 < 1e-6 then
            v190 = InARoll * p182;
        elseif InARoll >= 1 then
            v190 = 1;
        else
            local v191 = p182 * math.log(1 - InARoll);
            v190 = 1 - math.exp(v191);
        end;

        local math_floor_ret = math.floor(v190 * 100 + 0.5);
        v189 = v189 .. " Warning: may use all " .. NumberCommas(p182) .. " (" .. (math_floor_ret > 99 and "over 99%" or (math_floor_ret < 1 and "under 1%" or "~" .. math_floor_ret .. "%")) .. " chance to succeed).";
    end;

    return v189;
end;

function u3.GetOdds(p192, p193, p194, p195) -- Line: 1306
    -- upvalues: resolveTargetable (copy), u3 (copy), u7 (ref), formatPercent (copy)
    resolveTargetable();
    local StopChances = u3.GetStopChances(p192, p193, p194);
    local InARoll = StopChances.InARoll;

    if InARoll <= 0 or StopChances.Total <= 0 then
        return nil;
    end;

    local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
    local StopSummary = u3.GetStopSummary(p193);
    local v196 = #p193.Rarities >= #u7;
    local v197 = p193.HighestRarity ~= nil;
    local u198 = {};
    local u199 = {};

    local function addTo(p200, p201) -- Line: 1340
        -- upvalues: u199 (copy), u198 (copy)
        if p201 <= 0 then
            return;
        end;

        local v202 = u199[p200];

        if not v202 then
            v202 = {
                Chance = 0,
                Text = p200
            };
            u199[p200] = v202;
            table.insert(u198, v202);
        end;

        v202.Chance = v202.Chance + p201;
    end;

    local v203 = InARoll / StopChances.Total;

    for _, v in ipairs(StopChances.Bees) do
        local v204;

        if v196 or not v197 then
            v204 = "Any Bee";
        elseif p193.RaritySet[v.Rarity] then
            v204 = "Any " .. v.Rarity .. " Bee";
        else
            v204 = v.BeeType .. " Bee";
        end;

        local v205 = v.Chance * v.Hit * v203;

        if v205 > 0 then
            local v206 = u199[v204];

            if not v206 then
                v206 = {
                    Chance = 0,
                    Text = v204
                };
                u199[v204] = v206;
                table.insert(u198, v206);
            end;

            v206.Chance = v206.Chance + v205;
        end;

        local v207 = StopSummary.Also[1] or "Higher rarity";
        local v208 = v.Chance * (v.Stops - v.Hit) * v203;

        if v208 > 0 then
            local v209 = u199[v207];

            if not v209 then
                v209 = {
                    Chance = 0,
                    Text = v207
                };
                u199[v207] = v209;
                table.insert(u198, v209);
            end;

            v209.Chance = v209.Chance + v208;
        end;
    end;

    table.sort(u198, function(p210, p211) -- Line: 1373
        if p210.Chance == p211.Chance then
            return p210.Text < p211.Text;
        end;

        return p210.Chance > p211.Chance;
    end);
    local v212 = {};

    for i = 1, math.min(#u198, 3) do
        local v213 = {
            Text = u198[i].Text
        };
        local Chance = u198[i].Chance;
        local v214;

        if Chance >= 0.0001 then
            v214 = formatPercent(Chance);
        else
            local NumberCommas2 = require(game.ReplicatedStorage.NumberCommas);
            local v215 = 1 / Chance;
            local v216;

            if v215 < 1 then
                v216 = 1;
            else
                local math_log10_ret = math.log10(v215);
                local v217 = 10 ^ (math.floor(math_log10_ret) + 1 - 3);
                local v218 = v217 < 1 and 1 or v217;
                v216 = math.floor(v215 / v218 + 0.5) * v218;
            end;

            v214 = "1 in " .. NumberCommas2(v216);
        end;

        v213.Value = v214;
        table.insert(v212, v213);
        local _ = i;
    end;

    if #u198 > 1 then
        local v219 = {
            Text = "Total"
        };
        local v220;

        if InARoll >= 0.0001 then
            v220 = formatPercent(InARoll);
        else
            local NumberCommas2 = require(game.ReplicatedStorage.NumberCommas);
            local v221 = 1 / InARoll;
            local v222;

            if v221 < 1 then
                v222 = 1;
            else
                local math_log10_ret = math.log10(v221);
                local v223 = 10 ^ (math.floor(math_log10_ret) + 1 - 3);
                local v224 = v223 < 1 and 1 or v223;
                v222 = math.floor(v221 / v224 + 0.5) * v224;
            end;

            v220 = "1 in " .. NumberCommas2(v222);
        end;

        v219.Value = v220;
        table.insert(v212, v219);
    end;

    local v225 = {
        Chance = InARoll,
        Caption = "Odds per " .. tostring(p192.DisplayName or "jelly") .. ":",
        Lines = v212
    };
    local v226 = 1 / InARoll;
    local v227;

    if v226 < 1 then
        v227 = 1;
    else
        local math_log10_ret = math.log10(v226);
        local v228 = 10 ^ (math.floor(math_log10_ret) + 1 - 3);
        local v229 = v228 < 1 and 1 or v228;
        v227 = math.floor(v226 / v229 + 0.5) * v229;
    end;

    v225.Average = "Uses ~" .. NumberCommas(v227) .. " on average";
    v225.ExtremelyRare = InARoll < 1e-6;

    if p195 and p195 > 0 then
        local v230;

        if InARoll * p195 < 1e-6 then
            v230 = InARoll * p195;
        elseif InARoll >= 1 then
            v230 = 1;
        else
            local v231 = p195 * math.log(1 - InARoll);
            v230 = 1 - math.exp(v231);
        end;

        local math_floor_ret = math.floor(v230 * 100 + 0.5);
        v225.SucceedPercent = math_floor_ret;
        v225.SucceedText = math_floor_ret > 99 and "over 99%" or (math_floor_ret < 1 and "under 1%" or "~" .. math_floor_ret .. "%");
    end;

    return v225;
end;

function u3.GetReminders(p232, p233, p234, p235, p236) -- Line: 1406
    -- upvalues: u3 (copy)
    local v237 = {
        IsOn = false,
        Short = nil,
        StopsBox = nil,
        Boxes = {}
    };

    if not p232.AutoJelly or (p235 or 0) <= 1 then
        return v237;
    end;

    if p233.Mutation and not p236 then
        p233 = u3.CopySettings(p233);
        p233.Mutation = false;

        if not u3.IsOn(p233) then
            local Boxes = v237.Boxes;
            local v238 = "☢️ Can\'t Auto-Jelly for Mutation unless bee is Radioactive. Use just 1 " .. tostring(p232.DisplayName) .. "? ☢️";
            table.insert(Boxes, v238);

            return v237;
        end;

        table.insert(v237.Boxes, "☢️ Can\'t Auto-Jelly for Mutation unless bee is Radioactive. Continue WITHOUT requiring a Mutation? ☢️");
    end;

    if not u3.IsOn(p233) then
        return v237;
    end;

    v237.IsOn = true;
    local v239 = u3.STOPS_BOX_AT_QUESTION_ENABLED == true;

    if v239 then
        v237.StopsBox = {
            Settings = p233,
            Summary = u3.GetStopSummary(p233),
            Odds = u3.GetOdds(p232, p233, p234, p235)
        };
    else
        local v240, v241 = u3.DescribeStops(p233);
        local v242 = {};

        if v240 then
            if #v240 <= 46 and #v241 <= 0 then
                v237.Short = "until " .. v240;
            else
                table.insert(v242, "Auto-Jelly stops for " .. v240 .. ".");
            end;

            for _, v in ipairs(v241) do
                table.insert(v242, v);
            end;
        end;

        local v243 = nil;

        for _, v in ipairs(v242) do
            if v243 and #v243 + 1 + #v <= 120 then
                v243 = v243 .. " " .. v;
            else
                if v243 then
                    table.insert(v237.Boxes, "⚙️ " .. v243 .. " Continue? ⚙️");
                end;

                v243 = v;
            end;
        end;

        if v243 then
            table.insert(v237.Boxes, "⚙️ " .. v243 .. " Continue? ⚙️");
        end;
    end;

    if u3.GetStopSummary(p233).NotHigher then
        local v244 = u3.CopySettings(p233);
        v244.StopForHigher = true;
        v244.StopRarity = p233.HigherRarities[1];

        if u3.GetStopChances(p232, v244, p234).TotalSafety > 0 then
            table.insert(v237.Boxes, "⚠️ Auto-Jelly will NOT stop for higher rarity bees. Continue? ⚠️");
        end;
    end;

    if v239 then
        local Odds = v237.StopsBox.Odds;

        if Odds and (Odds.SucceedPercent and Odds.SucceedPercent <= 99) then
            local v245 = require(game.ReplicatedStorage.NumberCommas)(p235) .. " " .. tostring(p232.PluralDisplayName or p232.DisplayName);

            if Odds.ExtremelyRare then
                table.insert(v237.Boxes, "⚠️ EXTREMELY rare: may use all " .. v245 .. " (" .. Odds.SucceedText .. " chance to succeed). Continue? ⚠️");

                return v237;
            end;

            table.insert(v237.Boxes, "⚠️ Warning: may use all " .. v245 .. " (" .. Odds.SucceedText .. " chance to succeed). Continue? ⚠️");

            return v237;
        end;
    else
        local v246 = u3.DescribeOdds(p232, p233, p234, p235);

        if v246 then
            table.insert(v237.Boxes, "⚠️ " .. v246 .. " Continue? ⚠️");
        end;
    end;

    return v237;
end;

function u3.GetBeeTypeWarnings(p247, p248, p249) -- Line: 1558
    -- upvalues: u3 (copy)
    local v250 = {};

    if not p248.BeeType then
        return v250;
    end;

    local StopChances = u3.GetStopChances(p247, p248, p249);

    if StopChances.TotalHit <= 0 then
        return v250;
    end;

    if not p248.StopForHigher then
        local v251 = u3.CopySettings(p248);
        v251.StopForHigher = true;

        if u3.GetStopChances(p247, v251, p249).TotalSafety > 0 then
            table.insert(v250, "⚠️Auto-Jelly will NOT stop for bees of a higher rarity than " .. p248.BeeType .. " Bee. Continue?⚠️");
        end;
    end;

    if StopChances.TotalHit < 1e-6 then
        local v252 = require(game.ReplicatedStorage.NumberCommas)((math.floor(1 / StopChances.TotalHit + 0.5)));
        local v253 = "⚠️A " .. u3.DescribeTarget(p248) .. " is extremely rare (about 1 in " .. v252 .. " jellies). Continue?⚠️";
        table.insert(v250, v253);
    end;

    return v250;
end;

return u3;