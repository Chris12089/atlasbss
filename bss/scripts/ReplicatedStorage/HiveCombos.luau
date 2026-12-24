-- Decompiled with Potassium's decompiler.

local u1 = {
    Enabled = true,
    DiscoveryRewardsEnabled = true
};
local u2 = {
    Snowflake = true
};
local u3 = { "\"", "\"" };
local u4 = {};
local HiveComboList = game:GetService("ServerStorage"):FindFirstChild("HiveComboList");
local v5 = HiveComboList ~= nil;
local v6 = not v5 and game:GetService("RunService"):IsClient();

if not (v5 or v6) then
    warn("Hive Combos: ServerStorage.HiveComboList is missing, so there are no combos");
end;

local v7 = {
    Color3.fromRGB(255, 255, 255),
    Color3.fromRGB(243, 73, 45),
    Color3.fromRGB(59, 142, 209),
    Color3.fromRGB(110, 255, 96),
    Color3.fromRGB(255, 221, 51),
    Color3.fromRGB(255, 150, 50),
    Color3.fromRGB(189, 164, 255),
    Color3.fromRGB(255, 130, 200),
    Color3.fromRGB(75, 246, 224)
};

if v5 then
    local success, result = pcall(function() -- Line: 204
        -- upvalues: HiveComboList (copy)
        return require(HiveComboList.Roster).Combos;
    end);

    if success and type(result) == "table" then
        for i, v in ipairs(result) do
            if type(v) == "table" and not v.Color then
                v.Color = v7[(i - 1) % #v7 + 1];
            end;

            table.insert(u4, v);
        end;
    else
        warn("Hive Combos: the roster\'s combos were left out: " .. tostring(result));
    end;
end;

local function slotHeight(p8, p9) -- Line: 250
    if p8 % 2 == 0 then
        return p9 * 2 + 1;
    end;

    return p9 * 2;
end;

local function heightToRow(p10, p11) -- Line: 263
    if p10 % 2 == 0 then
        p11 = p11 - 1;
    end;

    if p11 % 2 == 0 then
        return p11 / 2;
    end;

    return nil;
end;

local function inHive(p12, p13) -- Line: 279
    if type(p12) ~= "number" or type(p13) ~= "number" then
        return false;
    end;

    local v14;

    if p12 >= 1 and (p12 <= 5 and (p13 >= 1 and (p13 <= 10 and p12 % 1 == 0))) then
        v14 = p13 % 1 == 0;
    else
        v14 = false;
    end;

    return v14;
end;

local function slotKey(p15, p16) -- Line: 285
    return p15 * 100 + p16;
end;

local u17 = { { 0, 2 }, { 0, -2 }, { 1, 1 }, { 1, -1 }, { -1, 1 }, { -1, -1 } };

local function readHive(p18) -- Line: 304
    local v19 = {};

    if type(p18) ~= "table" then
        return v19;
    end;

    for i, v in pairs(p18) do
        local v20;

        if type(i) == "string" then
            local string_sub_ret = string.sub(i, 2);
            v20 = tonumber(string_sub_ret);
        else
            v20 = false;
        end;

        if v20 and type(v) == "table" then
            for i2, v2 in pairs(v) do
                local v21;

                if type(i2) == "string" then
                    local string_sub_ret = string.sub(i2, 2);
                    v21 = tonumber(string_sub_ret);
                else
                    v21 = false;
                end;

                if v21 and (type(v2) == "table" and v2.Type) then
                    v19[v20 * 100 + v21] = v2;
                end;
            end;
        end;
    end;

    return v19;
end;

local function isGifted(p22) -- Line: 329
    if not p22.Traits then
        return false;
    end;

    for _, v in ipairs(p22.Traits) do
        if v == "Gifted" then
            return true;
        end;
    end;

    return false;
end;

local function hasMutationOf(p23, p24) -- Line: 341
    if type(p23.Mutas) ~= "table" then
        return false;
    end;

    local BeeMutations = require(game.ReplicatedStorage.BeeStats.BeeMutations);

    for i, _ in pairs(p23.Mutas) do
        local MutationDef = BeeMutations.GetMutationDef(i);

        if MutationDef and MutationDef.Group == p24 then
            return true;
        end;
    end;

    return false;
end;

local u25 = {};

local function placeSlots(p26, p27, p28) -- Line: 364
    local v29;

    if p27 % 2 == 0 then
        v29 = p28 * 2 + 1;
    else
        v29 = p28 * 2;
    end;

    local v30 = {};

    for i, v in ipairs(p26.Steps) do
        local v31 = p27 + v[1];
        local v32 = v29 + v[2];

        if v31 % 2 == 0 then
            v32 = v32 - 1;
        end;

        local v33;

        if v32 % 2 == 0 then
            v33 = v32 / 2;
        else
            v33 = nil;
        end;

        if not v33 then
            return nil;
        end;

        local v34;

        if type(v31) == "number" and type(v33) == "number" and (v31 >= 1 and (v31 <= 5 and (v33 >= 1 and (v33 <= 10 and v31 % 1 == 0)))) then
            v34 = v33 % 1 == 0;
        else
            v34 = false;
        end;

        if not v34 then
            return nil;
        end;

        v30[i] = { v31, v33 };
    end;

    return v30;
end;

local function checkSlots(p35, p36, p37) -- Line: 385
    -- upvalues: hasMutationOf (copy)
    local v38 = false;

    for i, v in ipairs(p37) do
        local v39 = p36.Slots[i];
        local v40 = p35[v[1] * 100 + v[2]];

        if not v40 or v40.Type ~= v39[3] then
            return nil;
        end;

        if v39.Gifted then
            local v41;

            if v40.Traits then
                v41 = false;

                for _, v2 in ipairs(v40.Traits) do
                    if v2 == "Gifted" then
                        v41 = true;
                        break;
                    end;
                end;
            else
                v41 = false;
            end;

            if not v41 then
                return nil;
            end;
        end;

        if p36.Mutation and not hasMutationOf(v40, p36.Mutation) then
            return nil;
        end;

        if (v40.Lvl or 1) < p36.Level then
            v38 = true;
        end;
    end;

    return v38 and "Locked" or "Active";
end;

local function slotsFree(p42, p43) -- Line: 416
    for _, v in ipairs(p42) do
        if p43[v[1] * 100 + v[2]] then
            return false;
        end;
    end;

    return true;
end;

local function takeSlots(p44, p45) -- Line: 427
    for _, v in ipairs(p44) do
        p45[v[1] * 100 + v[2]] = true;
    end;
end;

local function comesFirst(p46, p47) -- Line: 436
    local Def = p46.Def;
    local Def2 = p47.Def;

    if #Def.Slots ~= #Def2.Slots then
        return #Def.Slots > #Def2.Slots;
    end;

    if Def.Level ~= Def2.Level then
        return Def.Level > Def2.Level;
    end;

    if Def.Index ~= Def2.Index then
        return Def.Index < Def2.Index;
    end;

    if p46.Y == p47.Y then
        return p46.X < p47.X;
    end;

    return p46.Y < p47.Y;
end;

local function initCombo(p48, p49) -- Line: 453
    -- upvalues: u3 (copy), placeSlots (copy), u25 (copy)
    p49.Index = p48;

    if not p49.DisplayName then
        p49.DisplayName = p49.Name;
    end;

    if not p49.PlainName then
        p49.PlainName = p49.DisplayName;
        p49.DisplayName = u3[1] .. p49.PlainName .. u3[2];
    end;

    local v50 = p49.Slots[1];
    local v51 = v50[2];
    local v52;

    if v50[1] % 2 == 0 then
        v52 = v51 * 2 + 1;
    else
        v52 = v51 * 2;
    end;

    p49.Steps = {};

    for i, v in ipairs(p49.Slots) do
        local Steps = p49.Steps;
        local v53 = {};
        local v54 = v[2];
        local v55;

        if v[1] % 2 == 0 then
            v55 = v54 * 2 + 1;
        else
            v55 = v54 * 2;
        end;

        v53[1], v53[2] = v[1] - v50[1], v55 - v52;
        Steps[i] = v53;
    end;

    p49.Placements = {};

    for i = 1, 10 do
        local v56 = i;

        for i2 = 1, 5 do
            local v57 = placeSlots(p49, i2, v56);
            local v58;

            if v57 then
                table.insert(p49.Placements, {
                    X = i2,
                    Y = v56,
                    Slots = v57
                });
                v58 = i2;
            else
                v58 = i2;
            end;
        end;
    end;

    u25[p49.Name] = p49;
end;

local function findProblem(p59, p60) -- Line: 502
    -- upvalues: u17 (copy)
    if type(p59) ~= "table" then
        return "it isn\'t a table";
    end;

    if type(p59.Name) ~= "string" then
        return "it has no Name";
    end;

    if type(p59.Level) ~= "number" then
        return "it has no Level";
    end;

    if type(p59.Slots) ~= "table" or #p59.Slots < 3 then
        return "it has fewer than 3 slots";
    end;

    if p59.Mutation ~= nil then
        local v61 = false;

        if type(p59.Mutation) == "string" then
            local BeeMutations = require(game.ReplicatedStorage.BeeStats.BeeMutations);

            for _, v in pairs(BeeMutations.GetMutationTypes()) do
                if v.Group == p59.Mutation then
                    v61 = true;
                    break;
                end;
            end;
        end;

        if not v61 then
            return "its Mutation, \"" .. tostring(p59.Mutation) .. "\", isn\'t a group of mutations the game has";
        end;
    end;

    local v62 = {};

    for i, v in ipairs(p59.Slots) do
        if type(v) ~= "table" or (type(v[1]) ~= "number" or (type(v[2]) ~= "number" or type(v[3]) ~= "string")) then
            return "slot " .. i .. " isn\'t written {column, row, bee type}";
        end;

        local v63 = v[1];
        local v64 = v[2];
        local v65;

        if type(v63) == "number" and type(v64) == "number" and (v63 >= 1 and (v63 <= 5 and (v64 >= 1 and (v64 <= 10 and v63 % 1 == 0)))) then
            v65 = v64 % 1 == 0;
        else
            v65 = false;
        end;

        if not v65 then
            return "slot " .. i .. " is outside the hive";
        end;

        if v62[v[1] * 100 + v[2]] then
            return "slot " .. i .. " is written twice";
        end;

        v62[v[1] * 100 + v[2]] = true;

        if p60 and not p60(v[3]) then
            return "slot " .. i .. " names a bee that doesn\'t exist: " .. v[3];
        end;
    end;

    local v66 = {};
    local v67 = { p59.Slots[1] };
    v66[p59.Slots[1][1] * 100 + p59.Slots[1][2]] = true;
    local v68 = 0;

    while #v67 > 0 do
        local table_remove_ret = table.remove(v67);
        v68 = v68 + 1;
        local v69 = table_remove_ret[2];
        local v70;

        if table_remove_ret[1] % 2 == 0 then
            v70 = v69 * 2 + 1;
        else
            v70 = v69 * 2;
        end;

        for _, v in ipairs(u17) do
            local v71 = table_remove_ret[1] + v[1];
            local v72 = v70 + v[2];

            if v71 % 2 == 0 then
                v72 = v72 - 1;
            end;

            local v73;

            if v72 % 2 == 0 then
                v73 = v72 / 2;
            else
                v73 = nil;
            end;

            if v73 then
                local v74;

                if type(v71) == "number" and type(v73) == "number" and (v71 >= 1 and (v71 <= 5 and (v73 >= 1 and (v73 <= 10 and v71 % 1 == 0)))) then
                    v74 = v73 % 1 == 0;
                else
                    v74 = false;
                end;

                if v74 then
                    local v75 = v71 * 100 + v73;

                    if v62[v75] and not v66[v75] then
                        v66[v75] = true;
                        table.insert(v67, { v71, v73 });
                    end;
                end;
            end;
        end;
    end;

    return v68 < #p59.Slots and "its slots don\'t all touch" or nil;
end;

(function() -- Line: 577, Name: initAll
    -- upvalues: u4 (ref), findProblem (copy), initCombo (copy)
    local v76 = {};
    local v77 = {};

    for _, v in ipairs(u4) do
        local v78 = findProblem(v);
        local v79 = not v78 and v76[v.Name] and "another combo has the same Name" or v78;

        if v79 then
            local l_warn = warn;
            local v80;

            if type(v) == "table" then
                v80 = v.Name;
            else
                v80 = false;
            end;

            l_warn("Hive Combo " .. tostring(v80) .. " was left out: " .. v79);
        else
            v76[v.Name] = true;
            table.insert(v77, v);
        end;
    end;

    u4 = v77;

    for i, v in ipairs(u4) do
        initCombo(i, v);
    end;
end)();

local function resolveBees(p81, p82) -- Line: 612
    -- upvalues: u25 (copy), placeSlots (copy), slotsFree (copy), checkSlots (copy), u4 (ref), comesFirst (copy)
    local u83 = {
        Active = {},
        Locked = {},
        New = {},
        Lost = {}
    };
    local u84 = {};
    local u85 = {};

    local function activate(p86, p87, p88, p89) -- Line: 621
        -- upvalues: u84 (copy), u85 (copy), u83 (copy)
        local v90 = {
            Name = p86.Name,
            X = p87,
            Y = p88,
            Slots = p89
        };
        local v91 = u84;

        for _, v in ipairs(p89) do
            v91[v[1] * 100 + v[2]] = true;
        end;

        u85[p86.Name] = true;
        table.insert(u83.Active, v90);

        return v90;
    end;

    if type(p82) == "table" then
        for _, v in ipairs(p82) do
            if type(v) == "table" then
                local v92 = false;
                local v93 = u25[v.Name];
                local v94;

                if v93 and not u85[v93.Name] then
                    local X = v.X;
                    local Y = v.Y;
                    local v95;

                    if type(X) == "number" and type(Y) == "number" and (X >= 1 and (X <= 5 and (Y >= 1 and (Y <= 10 and X % 1 == 0)))) then
                        v95 = Y % 1 == 0;
                    else
                        v95 = false;
                    end;

                    if v95 then
                        local v96 = placeSlots(v93, v.X, v.Y);

                        if v96 and (slotsFree(v96, u84) and checkSlots(p81, v93, v96) == "Active") then
                            local v97 = {
                                Name = v93.Name,
                                X = v.X,
                                Y = v.Y,
                                Slots = v96
                            };
                            v94 = v;

                            for _, v2 in ipairs(v96) do
                                u84[v2[1] * 100 + v2[2]] = true;
                            end;

                            u85[v93.Name] = true;
                            table.insert(u83.Active, v97);
                            v92 = true;
                        else
                            v94 = v;
                        end;
                    else
                        v94 = v;
                    end;
                else
                    v94 = v;
                end;

                if not v92 then
                    table.insert(u83.Lost, {
                        Name = v94.Name,
                        X = v94.X,
                        Y = v94.Y
                    });
                end;
            end;
        end;
    end;

    local v98 = {};
    local v99 = {};

    for _, v in ipairs(u4) do
        if not (v.Hidden or u85[v.Name]) then
            local v100 = v;

            for _, v2 in ipairs(v.Placements) do
                local v101 = checkSlots(p81, v100, v2.Slots);

                if v101 == "Active" then
                    table.insert(v99, {
                        Def = v100,
                        X = v2.X,
                        Y = v2.Y,
                        Slots = v2.Slots
                    });
                elseif v101 == "Locked" then
                    table.insert(v98, {
                        Def = v100,
                        X = v2.X,
                        Y = v2.Y,
                        Slots = v2.Slots
                    });
                end;
            end;
        end;
    end;

    table.sort(v99, comesFirst);

    for _, v in ipairs(v99) do
        if not u85[v.Def.Name] and slotsFree(v.Slots, u84) then
            local Def = v.Def;
            local Slots = v.Slots;
            local v102 = {
                Name = Def.Name,
                X = v.X,
                Y = v.Y,
                Slots = Slots
            };

            for _, v2 in ipairs(Slots) do
                u84[v2[1] * 100 + v2[2]] = true;
            end;

            u85[Def.Name] = true;
            table.insert(u83.Active, v102);
            table.insert(u83.New, v102);
        end;
    end;

    table.sort(v98, comesFirst);
    local v103 = {};
    local v104 = {};

    for _, v in ipairs(v98) do
        local Name = v.Def.Name;

        if not (u85[Name] or (v103[Name] or not (slotsFree(v.Slots, u84) and slotsFree(v.Slots, v104)))) then
            local v105 = v;

            for _, v2 in ipairs(v.Slots) do
                v104[v2[1] * 100 + v2[2]] = true;
            end;

            v103[Name] = true;
            table.insert(u83.Locked, {
                Name = Name,
                X = v105.X,
                Y = v105.Y,
                Slots = v105.Slots
            });
        end;
    end;

    return u83;
end;

function u1.GetAll() -- Line: 707
    -- upvalues: u4 (ref)
    return u4;
end;

function u1.Get(p106) -- Line: 713
    -- upvalues: u25 (copy)
    return u25[p106];
end;

function u1.GetHiveSize() -- Line: 718
    return 5, 10;
end;

function u1.FindProblem(p107, p108) -- Line: 723
    -- upvalues: findProblem (copy)
    return findProblem(p107, p108);
end;

function u1.GetSlotHeight(p109, p110) -- Line: 728
    if p109 % 2 == 0 then
        return p110 * 2 + 1;
    end;

    return p110 * 2;
end;

local u111 = {};
local u112 = {};

local function shownSlots(p113) -- Line: 758
    -- upvalues: u25 (copy), placeSlots (copy)
    if type(p113.Slots) == "table" then
        return p113.Slots;
    end;

    local v114 = u25[p113.Name];

    if v114 and not v114.Hidden then
        local X = p113.X;
        local Y = p113.Y;
        local v115;

        if type(X) == "number" and type(Y) == "number" and (X >= 1 and (X <= 5 and (Y >= 1 and (Y <= 10 and X % 1 == 0)))) then
            v115 = Y % 1 == 0;
        else
            v115 = false;
        end;

        if v115 then
            return placeSlots(v114, p113.X, p113.Y);
        end;
    end;

    return nil;
end;

local function encodeList(p116, p117) -- Line: 774
    -- upvalues: u25 (copy), placeSlots (copy)
    local v118 = {};

    for _, v in ipairs(p116 or {}) do
        local v119;

        if type(v.Slots) == "table" then
            v119 = v.Slots;
        else
            local v120 = u25[v.Name];

            if v120 and not v120.Hidden then
                local X = v.X;
                local Y = v.Y;
                local v121;

                if type(X) == "number" and type(Y) == "number" and (X >= 1 and (X <= 5 and (Y >= 1 and (Y <= 10 and X % 1 == 0)))) then
                    v121 = Y % 1 == 0;
                else
                    v121 = false;
                end;

                if v121 then
                    v119 = placeSlots(v120, v.X, v.Y);
                else
                    v119 = nil;
                end;
            else
                v119 = nil;
            end;
        end;

        if v119 then
            local v122 = v;
            local v123 = {};

            for i, v2 in ipairs(v119) do
                v123[i] = v2[1] .. "." .. v2[2];
            end;

            local table_concat_ret = table.concat(v123, ",");
            local v124;

            if p117 then
                v124 = u25[v122.Name];
            else
                v124 = p117;
            end;

            if v124 and typeof(v124.Color) == "Color3" then
                table_concat_ret = table_concat_ret .. "#" .. v124.Color:ToHex();
            end;

            table.insert(v118, table_concat_ret);
        end;
    end;

    return table.concat(v118, ";");
end;

local function encodeNames(p125) -- Line: 804
    -- upvalues: u25 (copy), placeSlots (copy)
    local v126 = {};

    for _, v in ipairs(p125 or {}) do
        local v127;

        if type(v.Slots) == "table" then
            v127 = v.Slots;
        else
            local v128 = u25[v.Name];

            if v128 and not v128.Hidden then
                local X = v.X;
                local Y = v.Y;
                local v129;

                if type(X) == "number" and type(Y) == "number" and (X >= 1 and (X <= 5 and (Y >= 1 and (Y <= 10 and X % 1 == 0)))) then
                    v129 = Y % 1 == 0;
                else
                    v129 = false;
                end;

                if v129 then
                    v127 = placeSlots(v128, v.X, v.Y);
                else
                    v127 = nil;
                end;
            else
                v127 = nil;
            end;
        end;

        if v127 then
            local v130 = tostring(v.Name) .. "@" .. tostring(v.X) .. "," .. tostring(v.Y);
            table.insert(v126, v130);
        end;
    end;

    return table.concat(v126, ";");
end;

local function decodeList(p131) -- Line: 821
    local v132 = {};

    for i in string.gmatch(p131, "[^;]+") do
        local string_match_ret, v133 = string.match(i, "^([%d%.,]+)#?(%x*)$");
        local v134 = {};
        local v135 = string_match_ret ~= nil;
        local v136;

        if v135 then
            for i2 in string.gmatch(string_match_ret, "[^,]+") do
                local string_match_ret2, v137 = string.match(i2, "^(%d+)%.(%d+)$");
                local v138 = tonumber(string_match_ret2);
                local v139 = tonumber(v137);

                if v138 then
                    local v140;

                    if type(v138) == "number" and type(v139) == "number" and (v138 >= 1 and (v138 <= 5 and (v139 >= 1 and (v139 <= 10 and v138 % 1 == 0)))) then
                        v140 = v139 % 1 == 0;
                    else
                        v140 = false;
                    end;

                    if v140 then
                        table.insert(v134, { v138, v139 });
                    else
                        v135 = false;
                    end;
                else
                    v135 = false;
                end;
            end;

            if v135 and #v134 > 0 then
                if v133 and #v133 == 6 then
                    v136 = Color3.fromHex(v133);
                else
                    v136 = nil;
                end;

                table.insert(v132, {
                    Slots = v134,
                    Color = v136
                });
            else
                table.insert(v132, false);
            end;
        elseif v135 and #v134 > 0 then
            if v133 and #v133 == 6 then
                v136 = Color3.fromHex(v133);
            else
                v136 = nil;
            end;

            table.insert(v132, {
                Slots = v134,
                Color = v136
            });
        else
            table.insert(v132, false);
        end;
    end;

    return v132;
end;

local function decodeNames(p141) -- Line: 864
    local string_match_ret, v142 = string.match(p141, "^([^|]*)|([^|]*)$");

    if not string_match_ret then
        return nil;
    end;

    local function read(p143) -- Line: 871
        local v144 = {};

        for i in string.gmatch(p143, "[^;]+") do
            local string_match_ret2, v145, v146 = string.match(i, "^(.-)@(%d+),(%d+)$");
            local v147 = string_match_ret2 and {
                Name = string_match_ret2,
                X = tonumber(v145),
                Y = tonumber(v146)
            } or false;
            table.insert(v144, v147);
        end;

        return v144;
    end;

    return {
        Active = read(string_match_ret),
        Locked = read(v142)
    };
end;

local function nameList(p148, p149) -- Line: 885
    -- upvalues: u25 (copy)
    local v150 = {};
    local v151;

    if type(p149) == "table" then
        v151 = #p149 == #p148;
    else
        v151 = false;
    end;

    for i, v in ipairs(p148) do
        if v then
            local v152;

            if v151 then
                v152 = p149[i];
            else
                v152 = v151;
            end;

            if v152 and u25[v152.Name] then
                local X = v152.X;
                local Y = v152.Y;
                v.Name = v152.Name;
                v.X = X;
                v.Y = Y;
            end;

            table.insert(v150, v);
        end;
    end;

    return v150;
end;

function u1.EncodeShown(p153, p154, p155, p156, p157) -- Line: 908
    -- upvalues: encodeList (copy), encodeNames (copy)
    local v158 = tostring(p153) .. "|" .. encodeList(p154, not p156) .. "|" .. encodeList(p155, not p156);

    if p157 then
        v158 = v158 .. "|" .. encodeNames(p154) .. "|" .. encodeNames(p155);
    end;

    return v158;
end;

function u1.EncodeNames(p159, p160) -- Line: 938
    -- upvalues: encodeNames (copy)
    return encodeNames(p159) .. "|" .. encodeNames(p160);
end;

function u1.DecodeShown(p161) -- Line: 950
    -- upvalues: decodeNames (copy), u111 (copy), nameList (copy), decodeList (copy)
    if type(p161) ~= "string" then
        return nil;
    end;

    local string_match_ret, v162, v163, v164 = string.match(p161, "^(%-?%d+)|([^|]*)|([^|]*)(.*)$");

    if not string_match_ret then
        return nil;
    end;

    local v165;

    if v164 == "" then
        v165 = u111[p161];
    else
        v165 = decodeNames((string.sub(v164, 2)));

        if string.sub(v164, 1, 1) ~= "|" or not v165 then
            return nil;
        end;
    end;

    local v166 = tonumber(string_match_ret);
    local v167 = decodeList(v162);
    local v168;

    if v165 then
        v168 = v165.Active;
    else
        v168 = v165;
    end;

    local v169 = nameList(v167, v168);
    local v170 = decodeList(v163);

    if v165 then
        v165 = v165.Locked;
    end;

    return v166, v169, nameList(v170, v165);
end;

function u1.GetSlots(p171, p172, p173) -- Line: 980
    -- upvalues: u25 (copy), placeSlots (copy)
    local v174 = u25[p171];

    if not v174 then
        return nil;
    end;

    local v175;

    if type(p172) == "number" and type(p173) == "number" and (p172 >= 1 and (p172 <= 5 and (p173 >= 1 and (p173 <= 10 and p172 % 1 == 0)))) then
        v175 = p173 % 1 == 0;
    else
        v175 = false;
    end;

    if v175 then
        return placeSlots(v174, p172, p173);
    end;

    return nil;
end;

function u1.GetSlotNeighbors(p176, p177) -- Line: 994
    -- upvalues: u17 (copy)
    local v178 = {};
    local v179;

    if p176 % 2 == 0 then
        v179 = p177 * 2 + 1;
    else
        v179 = p177 * 2;
    end;

    for _, v in ipairs(u17) do
        local v180 = p176 + v[1];
        local v181 = v179 + v[2];

        if v180 % 2 == 0 then
            v181 = v181 - 1;
        end;

        local v182;

        if v181 % 2 == 0 then
            v182 = v181 / 2;
        else
            v182 = nil;
        end;

        if v182 then
            local v183;

            if type(v180) == "number" and type(v182) == "number" and (v180 >= 1 and (v180 <= 5 and (v182 >= 1 and (v182 <= 10 and v180 % 1 == 0)))) then
                v183 = v182 % 1 == 0;
            else
                v183 = false;
            end;

            if v183 then
                table.insert(v178, { v180, v182 });
            end;
        end;
    end;

    return v178;
end;

function u1.GetNeighborSlots(p184) -- Line: 1015
    -- upvalues: u1 (copy)
    local v185 = {};

    for _, v in ipairs(p184) do
        v185[v[1] * 100 + v[2]] = true;
    end;

    local v186 = {};
    local v187 = {};

    for _, v in ipairs(p184) do
        for _, v2 in ipairs(u1.GetSlotNeighbors(v[1], v[2])) do
            local v188 = v2[1] * 100 + v2[2];

            if not (v185[v188] or v186[v188]) then
                v186[v188] = true;
                table.insert(v187, v2);
            end;
        end;
    end;

    return v187;
end;

function u1.Resolve(p189, p190) -- Line: 1043
    -- upvalues: resolveBees (copy), readHive (copy)
    return resolveBees(readHive(p189), p190);
end;

function u1.ToSaved(p191) -- Line: 1062
    local v192 = {};

    for _, v in ipairs(p191) do
        table.insert(v192, {
            Name = v.Name,
            X = v.X,
            Y = v.Y
        });
    end;

    return v192;
end;

function u1.FromSaved(p193) -- Line: 1077
    -- upvalues: u1 (copy)
    local v194 = {};

    if type(p193) ~= "table" then
        return v194;
    end;

    for _, v in ipairs(p193) do
        if type(v) == "table" then
            local Slots = u1.GetSlots(v.Name, v.X, v.Y);

            if Slots then
                table.insert(v194, {
                    Name = v.Name,
                    X = v.X,
                    Y = v.Y,
                    Slots = Slots
                });
            end;
        end;
    end;

    return v194;
end;

function u1.FindAt(p195, p196, p197) -- Line: 1100
    for _, v in ipairs(p195) do
        local v198 = v;

        for _, v2 in ipairs(v.Slots) do
            if v2[1] == p196 and v2[2] == p197 then
                return v198;
            end;
        end;
    end;

    return nil;
end;

function u1.GetCompletingBees(p199, p200, p201, p202, p203) -- Line: 1117
    -- upvalues: readHive (copy), resolveBees (copy), u4 (ref), slotsFree (copy), checkSlots (copy), comesFirst (copy)
    local v204 = {};
    local v205;

    if type(p201) == "number" and type(p202) == "number" and (p201 >= 1 and (p201 <= 5 and (p202 >= 1 and (p202 <= 10 and p201 % 1 == 0)))) then
        v205 = p202 % 1 == 0;
    else
        v205 = false;
    end;

    if not v205 then
        return v204;
    end;

    local v206 = p201 * 100 + p202;
    local v207 = readHive(p199);
    local v208 = v207[v206];
    v207[v206] = nil;
    local v209 = resolveBees(v207, p200);
    local v210 = {};
    local v211 = {};

    for _, v in ipairs(v209.Active) do
        for _, v2 in ipairs(v.Slots) do
            v210[v2[1] * 100 + v2[2]] = true;
        end;

        v211[v.Name] = true;
    end;

    local v212 = {};

    for _, v in ipairs(u4) do
        if not (v.Hidden or (v211[v.Name] or v.Level > p203)) then
            local v213 = v;

            for _, v2 in ipairs(v.Placements) do
                local v214 = v2;
                local v215 = nil;

                for i, v3 in ipairs(v2.Slots) do
                    if v3[1] == p201 and v3[2] == p202 then
                        v215 = i;
                        break;
                    end;
                end;

                if v215 and slotsFree(v214.Slots, v210) then
                    local v216 = v213.Slots[v215];
                    local v217 = {
                        Type = v216[3],
                        Lvl = p203,
                        Traits = { "Gifted" }
                    };
                    local v218;

                    if v208 then
                        v218 = v208.Mutas;
                    else
                        v218 = v208;
                    end;

                    v217.Mutas = v218;
                    v207[v206] = v217;
                    local v219 = checkSlots(v207, v213, v214.Slots) == "Active";
                    v207[v206] = nil;

                    if v219 then
                        local v220 = {
                            Def = v213,
                            X = v214.X,
                            Y = v214.Y
                        };
                        local v221 = v212[v216[3]];

                        if not v221 then
                            v221 = {};
                            v212[v216[3]] = v221;
                        end;

                        if not v221.Gifted or comesFirst(v220, v221.Gifted) then
                            v221.Gifted = v220;
                        end;

                        if not (v216.Gifted or v221.Plain and not comesFirst(v220, v221.Plain)) then
                            v221.Plain = v220;
                        end;
                    end;
                end;
            end;
        end;
    end;

    for i, v in pairs(v212) do
        local v222 = {};
        v222.Plain = v.Plain and v.Plain.Def.Name;
        v222.Gifted = v.Gifted and v.Gifted.Def.Name;
        v204[i] = v222;
    end;

    return v204;
end;

local BindableEvent = Instance.new("BindableEvent");
u1.Changed = BindableEvent.Event;
local u223 = 0;
local u224 = 0;
local u225 = false;
local u226 = nil;

function u1.GetVersion() -- Line: 1249
    -- upvalues: u223 (ref)
    return u223;
end;

function u1.GetListVersion() -- Line: 1259
    -- upvalues: u224 (ref)
    return u224;
end;

function u1.RewardCanBeGivenNow(p227) -- Line: 1269
    -- upvalues: u2 (copy)
    if type(p227) ~= "table" then
        return false;
    end;

    if not u2[p227.Type] then
        return true;
    end;

    local IsBeesmas = game.ReplicatedFirst:FindFirstChild("IsBeesmas");
    local v228;

    if IsBeesmas == nil then
        v228 = false;
    else
        v228 = IsBeesmas.Value == true;
    end;

    return v228;
end;

local function plainCopy(p229) -- Line: 1292
    -- upvalues: plainCopy (copy)
    local v230 = typeof(p229);

    if v230 == "number" or (v230 == "string" or (v230 == "boolean" or v230 == "Color3")) then
        return p229;
    end;

    if v230 ~= "table" then
        return nil;
    end;

    local v231 = {};

    for i, v in pairs(p229) do
        if type(i) == "string" or type(i) == "number" then
            v231[i] = plainCopy(v);
        end;
    end;

    return v231;
end;

function u1.GetShapes() -- Line: 1313
    -- upvalues: u4 (ref)
    local v232 = {};

    for i, v in ipairs(u4) do
        local v233 = {};

        for i2, v2 in ipairs(v.Slots) do
            v233[i2] = { v2[1], v2[2] };
        end;

        v232[i] = v233;
    end;

    return v232;
end;

function u1.GetToSend(p234) -- Line: 1333
    -- upvalues: u25 (copy), plainCopy (copy)
    local v235 = u25[p234];

    if not v235 or v235.Hidden then
        return nil;
    end;

    local v236 = {};

    for i, v in ipairs(v235.Slots) do
        v236[i] = {
            v[1],
            v[2],
            v[3],
            v.Gifted == true
        };
    end;

    return {
        Index = v235.Index,
        Name = v235.Name,
        DisplayName = v235.PlainName,
        Level = v235.Level,
        Slots = v236,
        Display = plainCopy(v235.Display),
        Color = v235.Color,
        Mutation = v235.Mutation,
        Tester = v235.Tester,
        HiveBonus = plainCopy(v235.HiveBonus),
        BeeBonus = plainCopy(v235.BeeBonus),
        NeighborBonus = plainCopy(v235.NeighborBonus),
        DiscoveryReward = plainCopy(v235.DiscoveryReward)
    };
end;

function u1.GetBuffStatLines(p237, p238) -- Line: 1368
    -- upvalues: u226 (ref)
    if not u226 then
        return nil;
    end;

    local StatModifiers = require(game.ReplicatedStorage.StatModifiers);
    local v239 = {};

    for _, v in ipairs(u226) do
        if type(v) == "table" and (v.Buff == p237 or type(v.Buff) == "table" and table.find(v.Buff, p237)) then
            local math_max_ret = math.max(1, p238 or 1);
            local v240 = StatModifiers.Description({
                Type = v.Type,
                Value = v.Value,
                Op = v.Op,
                Params = v.Params
            }, v.Flat and 1 or math_max_ret);

            if v240 and v240 ~= "nil" then
                table.insert(v239, v240);
            end;
        end;
    end;

    if #v239 <= 0 then
        return nil;
    end;

    return table.concat(v239, "\n");
end;

local function hide(p241) -- Line: 1399
    -- upvalues: u25 (copy)
    if p241.Hidden then
        return false;
    end;

    u25[p241.Name] = nil;
    local Index = p241.Index;
    local v242 = {};

    for i, v in ipairs(p241.Slots) do
        v242[i] = { v[1], v[2] };
    end;

    table.clear(p241);
    p241.Hidden = true;
    p241.Index = Index;
    p241.Name = string.format("Undiscovered %d", Index);
    p241.Slots = v242;

    return true;
end;

local function setShapes(p243) -- Line: 1426
    -- upvalues: u4 (ref), u25 (copy), u224 (ref)
    local v244 = #p243 == #u4;

    if v244 then
        for i, v in ipairs(p243) do
            local Slots = u4[i].Slots;

            if type(v) == "table" and #v == #Slots then
                for i2, v2 in ipairs(v) do
                    if type(v2) ~= "table" or (v2[1] ~= Slots[i2][1] or v2[2] ~= Slots[i2][2]) then
                        v244 = false;
                        break;
                    end;
                end;
            else
                v244 = false;
            end;

            if not v244 then
                break;
            end;
        end;
    end;

    if v244 then
        return false;
    end;

    u4 = {};
    table.clear(u25);

    for i, v in ipairs(p243) do
        local v245 = {};
        local v246;

        if type(v) == "table" then
            v246 = i;

            for _, v2 in ipairs(v) do
                if type(v2) == "table" then
                    local v247 = v2[1];
                    local v248 = v2[2];
                    local v249;

                    if type(v247) == "number" and type(v248) == "number" and (v247 >= 1 and (v247 <= 5 and (v248 >= 1 and (v248 <= 10 and v247 % 1 == 0)))) then
                        v249 = v248 % 1 == 0;
                    else
                        v249 = false;
                    end;

                    if v249 then
                        table.insert(v245, { v2[1], v2[2] });
                    end;
                end;
            end;
        else
            v246 = i;
        end;

        u4[v246] = {
            Hidden = true,
            Index = v246,
            Name = string.format("Undiscovered %d", v246),
            Slots = v245
        };
    end;

    u224 = u224 + 1;

    return true;
end;

local function learn(p250) -- Line: 1478
    -- upvalues: u4 (ref), findProblem (copy), u25 (copy), hide (copy), initCombo (copy)
    if type(p250) ~= "table" then
        return false;
    end;

    local v251;

    if type(p250.Index) == "number" then
        v251 = u4[p250.Index];
    else
        v251 = false;
    end;

    if not v251 then
        return false;
    end;

    if not v251.Hidden and v251.Name == p250.Name then
        return false;
    end;

    local v252 = {};

    if type(p250.Slots) == "table" then
        for i, v in ipairs(p250.Slots) do
            if type(v) == "table" then
                v252[i] = {
                    v[1],
                    v[2],
                    v[3],
                    Gifted = v[4] == true and true or nil
                };
            end;
        end;
    end;

    local v253 = {
        Name = p250.Name,
        DisplayName = p250.DisplayName,
        Level = p250.Level,
        Slots = v252,
        Display = p250.Display
    };
    local v254;

    if typeof(p250.Color) == "Color3" then
        v254 = p250.Color or nil;
    else
        v254 = nil;
    end;

    v253.Color = v254;
    v253.Mutation = p250.Mutation;
    v253.Tester = p250.Tester;
    v253.HiveBonus = p250.HiveBonus;
    v253.BeeBonus = p250.BeeBonus;
    v253.NeighborBonus = p250.NeighborBonus;
    local v255;

    if type(p250.DiscoveryReward) == "table" then
        v255 = p250.DiscoveryReward or nil;
    else
        v255 = nil;
    end;

    v253.DiscoveryReward = v255;
    local v256 = findProblem(v253);
    local v257 = not v256 and u25[v253.Name] and "another combo has the same Name" or v256;

    if v257 then
        warn("Hive Combos: a combo the server sent was left out: " .. v257);

        return false;
    end;

    hide(v251);
    table.clear(v251);

    for i, v in pairs(v253) do
        v251[i] = v;
    end;

    initCombo(p250.Index, v251);

    return true;
end;

local function told(p258) -- Line: 1538
    -- upvalues: setShapes (copy), u4 (ref), hide (copy), u225 (ref), learn (copy), u25 (copy), decodeNames (copy), u111 (copy), u112 (copy), u226 (ref), u223 (ref), BindableEvent (copy)
    if type(p258) ~= "table" then
        return;
    end;

    local v259 = {};

    if type(p258.Shapes) == "table" and setShapes(p258.Shapes) then
        v259.List = true;
        v259.Defs = true;
    end;

    local v260 = type(p258.Defs) == "table" and (p258.Defs or {}) or {};

    if p258.Whole then
        local v261 = {};

        for _, v in ipairs(v260) do
            if type(v) == "table" then
                v261[v.Name] = true;
            end;
        end;

        for _, v in ipairs(u4) do
            if not (v.Hidden or v261[v.Name]) then
                hide(v);
                v259.Defs = true;
            end;
        end;

        u225 = true;
    end;

    for _, v in ipairs(v260) do
        if learn(v) then
            v259.Defs = true;
        end;
    end;

    if type(p258.Forget) == "table" then
        for _, v in ipairs(p258.Forget) do
            local v262 = u25[v];

            if v262 and hide(v262) then
                v259.Defs = true;
            end;
        end;
    end;

    local Own = p258.Own;

    if type(Own) == "table" and (type(Own.Line) == "string" and type(Own.Names) == "string") then
        local v263 = decodeNames(Own.Names);

        if v263 then
            if not u111[Own.Line] then
                table.insert(u112, Own.Line);

                while #u112 > 6 do
                    u111[table.remove(u112, 1)] = nil;
                end;
            end;

            u111[Own.Line] = v263;
            v259.Names = true;
        end;
    end;

    if p258.Buffs ~= nil then
        local v264;

        if type(p258.Buffs) == "table" then
            v264 = p258.Buffs or nil;
        else
            v264 = nil;
        end;

        u226 = v264;
        v259.Buffs = true;
    end;

    u223 = u223 + 1;
    BindableEvent:Fire(v259);
end;

if v6 then
    task.spawn(function() -- Line: 1622
        -- upvalues: told (copy), u225 (ref)
        local success, result = pcall(function() -- Line: 1624
            -- upvalues: told (ref), u225 (ref)
            local Events = require(game.ReplicatedStorage.Events);
            Events.ClientListen("HiveComboKnown", function(p265) -- Line: 1628
                -- upvalues: told (ref)
                local success, result = pcall(told, p265);

                if not success then
                    warn("Hive Combos: what the server sent could not be read: " .. tostring(result));
                end;
            end);

            for i = 1, 5 do
                if u225 then
                    break;
                end;

                Events.ClientCall("HiveComboKnown");
                task.wait(i * 6);
                local _ = i;
            end;
        end);

        if not success then
            warn("Hive Combos: this game could not ask the server for its combos: " .. tostring(result));
        end;
    end);
end;

return u1;