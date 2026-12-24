-- Decompiled with Potassium's decompiler.

local OsTime = require(game.ReplicatedStorage.OsTime);
local u1 = {};
local u2 = {};

for _, child in ipairs(script:GetChildren()) do
    u1[child.Name] = require(child);
end;

local function modsAreSame(p3, p4, p5) -- Line: 87
    if p3 == p4 then
        return true;
    end;

    if p5 then
        local v6 = p3.Start - p4.Start;

        if v6 > 0.1 or v6 < -0.1 then
            return false;
        end;
    end;

    for i, v in pairs(p3) do
        if i ~= "Start" and p4[i] ~= v then
            return false;
        end;
    end;

    for i, v in pairs(p4) do
        if i ~= "Start" and p3[i] ~= v then
            return false;
        end;
    end;

    return true;
end;

local function paramsTag(p7) -- Line: 115
    if p7 == nil then
        return "_";
    end;

    local v8 = "";

    for i, v in pairs(p7) do
        v8 = v8 .. i .. ":" .. v .. ",";
    end;

    return v8;
end;

local function extraComboStacks(p9, p10) -- Line: 129
    if not (p9 and p10) then
        return 0;
    end;

    local MaxComboStacks = p9.MaxComboStacks;

    if not MaxComboStacks then
        return 0;
    end;

    local v11 = {
        Buff = p10
    };
    local v12;

    if v11 == nil then
        v12 = "_";
    else
        v12 = "";

        for i, v in pairs(v11) do
            v12 = v12 .. i .. ":" .. v .. ",";
        end;
    end;

    local v13 = MaxComboStacks[v12];

    if type(v13) ~= "number" then
        return 0;
    end;

    local math_floor_ret = math.floor(v13 + 0.5);

    return math.max(0, math_floor_ret);
end;

local function tagToParams(p14) -- Line: 147
    if p14 == "_" then
        return nil;
    end;

    local string_split_ret = string.split(p14 .. ",");
    local v15 = {};

    for _, v in ipairs(string_split_ret) do
        local string_split_ret2 = string.split(v, ":");
        local v16 = string_split_ret2[2];
        v15[string_split_ret2[1]] = tonumber(v16) or v16;
    end;

    return v15;
end;

local function forEachMod(p17, p18, p19, p20, p21) -- Line: 177
    local Modifiers = p18.Modifiers;

    if not Modifiers then
        return;
    end;

    for i, v in pairs(Modifiers) do
        local v22 = i;

        for i2, v2 in pairs(v) do
            local v23 = i2;

            for _, v3 in ipairs(v2.Mods) do
                p17(v3, p18, p19, p20, v22, v23);

                if p21 and p21.Break then
                    return;
                end;
            end;
        end;
    end;
end;

function u2.ForEachMod(p24, p25, p26) -- Line: 194
    -- upvalues: forEachMod (copy)
    local v27, v28, v29 = p24();

    if not v27 then
        return;
    end;

    forEachMod(p25, v27, v28, v29);
end;

function u2.CullTransientMods(p30) -- Line: 201
    -- upvalues: u1 (copy)
    local v31, _, _ = p30();

    if not v31 then
        return;
    end;

    local v32 = {};

    for i, v in pairs(v31.Modifiers) do
        if u1[i] ~= nil then
            local v33 = i;
            local v34 = {};
            local v35 = false;

            for i2, v2 in pairs(v) do
                local v36 = i2;
                local v37 = v2;
                local v38 = {};

                for _, v3 in ipairs(v2.Mods) do
                    if not v3.Transient then
                        table.insert(v38, v3);
                    end;
                end;

                if #v38 > 0 then
                    v37.Mods = v38;
                    v34[v36] = v37;
                    v35 = true;
                end;
            end;

            if v35 then
                v32[v33] = v34;
            end;
        end;
    end;

    v31.Modifiers = v32;
end;

function u2.CullOfflineLimitMods(p39) -- Line: 238
    -- upvalues: u1 (copy)
    local v40 = p39.OfflineTime or 0;
    local v41 = v40 < 0 and 0 or v40;

    if not p39 then
        return;
    end;

    local v42 = {};

    for i, v in pairs(p39.Modifiers) do
        if u1[i] ~= nil then
            local v43 = i;
            local v44 = {};
            local v45 = false;

            for i2, v2 in pairs(v) do
                local v46 = i2;
                local v47 = v2;
                local v48 = {};

                for _, v3 in ipairs(v2.Mods) do
                    if not v3.OfflineLimit or v41 < v3.OfflineLimit then
                        table.insert(v48, v3);
                    end;
                end;

                if #v48 > 0 then
                    v47.Mods = v48;
                    v44[v46] = v47;
                    v45 = true;
                end;
            end;

            if v45 then
                v42[v43] = v44;
            end;
        end;
    end;

    p39.Modifiers = v42;
end;

function u2.CullLostOnDeathMods(p49) -- Line: 297
    -- upvalues: u1 (copy), u2 (copy)
    local v50, v51, v52, v53, v54 = p49();

    if not v50 then
        return;
    end;

    local v55 = {
        Remove = {},
        Change = {}
    };
    local v56 = {};

    for i, v in pairs(v50.Modifiers) do
        if u1[i] ~= nil then
            local v57 = i;
            local v58 = {};
            local v59 = false;

            for i2, v2 in pairs(v) do
                local Mods = v2.Mods;
                local v60 = i2;
                local v61 = v2;
                local v62 = {};

                for _, v3 in ipairs(Mods) do
                    if not v3.LostOnDeath then
                        table.insert(v62, v3);
                    end;
                end;

                if #v62 > 0 then
                    v59 = true;
                    v61.Mods = v62;
                    v58[v60] = v61;

                    if #v62 ~= #Mods then
                        table.insert(v55.Change, { v57, v60, v61.Params });
                    end;
                else
                    table.insert(v55.Remove, { v57, v60, v61.Params });
                end;
            end;

            if v59 then
                v56[v57] = v58;
            end;
        end;
    end;

    v50.Modifiers = v56;

    if v51 == nil then
        return;
    end;

    for i, v in pairs(v55) do
        local v63 = i;

        for _, v2 in ipairs(v) do
            local v64 = u2.Resolve(v50, v51, v2[1], v2[2], v53, v54);
            local v65 = u1[v2[1]];

            if v65.Effect ~= nil then
                v65.Effect(v63, v2[3], v52, v50, v64);
            end;
        end;
    end;
end;

local function removeExpiredMods(p66, p67, p68, p69, p70) -- Line: 364
    -- upvalues: u1 (copy), OsTime (copy), u2 (copy)
    if p66 ~= nil then
        if p67 and p66.ModifierCaches then
            p69 = p69 or p66.ModifierCaches.Base;
            p70 = p70 or p66.ModifierCaches.Multiplier;
        end;

        local Modifiers = p66.Modifiers;
        local v71 = {};
        p66.Modifiers = v71;
        local v72 = {
            Remove = {},
            Change = {}
        };

        for i, v in pairs(Modifiers) do
            if u1[i] ~= nil then
                local v73 = i;
                local v74 = {};
                local v75 = false;

                for i2, v2 in pairs(v) do
                    local Mods = v2.Mods;
                    local v76 = v2;
                    local v77 = i2;
                    local v78 = {};
                    local v79 = false;

                    for _, v3 in ipairs(Mods) do
                        local Dur = v3.Dur;

                        if not v3.Removed then
                            if Dur == nil then
                                table.insert(v78, v3);
                            elseif OsTime() - v3.Start < Dur then
                                v79 = v79 or v3.ScaleWithDur;
                                table.insert(v78, v3);
                            end;
                        end;
                    end;

                    if #v78 <= 0 then
                        table.insert(v72.Remove, { v73, v77, v76.Params });
                    else
                        v75 = true;
                        v76.Mods = v78;
                        v74[v77] = v76;

                        if v79 or #v78 ~= #Mods then
                            table.insert(v72.Change, { v73, v77, v76.Params });
                        end;
                    end;
                end;

                if v75 then
                    v71[v73] = v74;
                end;
            end;
        end;

        p66.Modifiers = v71;

        if p67 == nil then
            return v72;
        end;

        for i, v in pairs(v72) do
            local v80 = i;

            for _, v2 in ipairs(v) do
                local v81 = u2.Resolve(p66, p67, v2[1], v2[2], p69, p70);
                local v82 = u1[v2[1]];

                if v82.Effect ~= nil then
                    v82.Effect(v80, v2[3], p68, p66, v81);
                end;
            end;
        end;

        return v72;
    end;
end;

function u2.ParamsTag(p83) -- Line: 457
    if p83 == nil then
        return "_";
    end;

    local v84 = "";

    for i, v in pairs(p83) do
        v84 = v84 .. i .. ":" .. v .. ",";
    end;

    return v84;
end;

function u2.Find(p85, p86, p87) -- Line: 462
    local Type = p85.Type;
    local Params = p85.Params;
    local v88;

    if Params == nil then
        v88 = "_";
    else
        v88 = "";

        for i, v in pairs(Params) do
            v88 = v88 .. i .. ":" .. v .. ",";
        end;
    end;

    local v89 = p86.Modifiers[Type];

    if v89 == nil then
        return nil;
    end;

    local v90 = v89[v88];

    if v90 == nil then
        return nil;
    end;

    local Mods = v90.Mods;

    if Mods == nil or #Mods == 0 then
        return nil;
    end;

    local _ = p85.Stack == nil;
    local _ = p85.Op;
    local Src = p85.Src;
    local BuffID = p85.BuffID;
    local _ = p85.Value;

    for _, v in ipairs(Mods) do
        if not (Src ~= v.Src or not p87 and BuffID ~= p85.BuffID or v.Removed) then
            return v, v88;
        end;
    end;

    return nil;
end;

function u2.DeleteByType(p91, p92) -- Line: 519
    if p92.Modifiers[p91] == nil then
        return false;
    end;

    p92.Modifiers[p91] = nil;

    return true;
end;

function u2.DeleteByTypeAndParams(p93, p94) -- Line: 528
    local v95 = p94.Modifiers[p93.Type];

    if v95 == nil then
        return false;
    end;

    local Params = p93.Params;
    local v96;

    if Params == nil then
        v96 = "_";
    else
        v96 = "";

        for i, v in pairs(Params) do
            v96 = v96 .. i .. ":" .. v .. ",";
        end;
    end;

    local v97 = v95[v96];

    if v97 == nil then
        return false;
    end;

    v97[v96] = nil;

    return true;
end;

function u2.DeleteBySource(p98, p99) -- Line: 549
    local Type = p98.Type;
    local Params = p98.Params;
    local v100;

    if Params == nil then
        v100 = "_";
    else
        v100 = "";

        for i, v in pairs(Params) do
            v100 = v100 .. i .. ":" .. v .. ",";
        end;
    end;

    local v101 = p99.Modifiers[Type];

    if v101 == nil then
        return false;
    end;

    local v102 = v101[v100];

    if v102 == nil then
        return false;
    end;

    local Mods = v102.Mods;

    if Mods == nil or #Mods == 0 then
        return false;
    end;

    local _ = p98.Stack == nil;
    local _ = p98.Op;
    local Src = p98.Src;
    local _ = p98.BuffID;
    local _ = p98.Value;
    local v103 = {};
    local v104 = false;

    for _, v in ipairs(Mods) do
        if Src ~= v.Src then
            table.insert(v103, Src);
            v104 = true;
        end;
    end;

    if #v103 <= 0 then
        v103 = nil;
    end;

    v102.Mods = v103;

    return v104;
end;

function u2.AdjustCombo(p105, p106) -- Line: 601
    local v107 = p105.Combo or 1;
    p105.Combo = p106;

    if p105.Constant then
        return;
    end;

    if p105.ValuePerStack then
        p105.Value = p105.MinValue + p105.ValuePerStack * (p106 - 1);

        return;
    end;

    if p105.Op == "Add" then
        p105.Value = p105.Value / v107 * p106;

        return;
    end;

    if p105.Op == "Mul" then
        p105.Value = 1 + p106 * ((p105.Value - 1) / v107);
    end;
end;

function u2.Apply(p108, p109, p110) -- Line: 630
    -- upvalues: u1 (copy), u2 (copy), OsTime (copy), extraComboStacks (copy)
    local v111 = p110 or 1;

    if p108.Removed == true then
        return;
    end;

    local v112 = u1[p108.Type];

    if v112 == nil then
        return;
    end;

    local v113, v114, v115, v116, v117 = p109();

    if v113 ~= nil then
        local Stack = p108.Stack;
        local v118 = Stack == nil and "Parallel" or Stack;

        if v118 ~= "Parallel" then
            local v119, v120 = u2.Find(p108, v113, (v118 == "Refresh" or v118 == "Extend") and true or v118 == "Combo");

            if v119 then
                if (v119.Stack or "Parallel") == v118 then
                    if v119.Op and v119.Op ~= p108.Op then
                        v119.Op = p108.Op;
                        v119.Value = p108.Value;
                        v119.MinValue = p108.MinValue;
                        v119.MaxValue = p108.MaxValue;

                        if p108.FillDur then
                            local v121 = (v119.MinDurInc or 0) + v119.DurInc * v111;
                            local v122 = OsTime();
                            v119.Start = math.min(v122, v119.Start + v121);
                        end;

                        local Params = p108.Params;
                        local v123 = u2.Resolve(v113, v114, p108.Type, v120, v116, v117);

                        if v112.Effect ~= nil then
                            v112.Effect("Apply", Params, v115, v113, v123);
                        end;
                    else
                        local v124 = false;

                        if v118 == "Refresh" then
                            v119.Start = OsTime();
                            v124 = p108.Op == "Set" and true or v124;
                        elseif v118 == "Extend" then
                            if p108.FillDur then
                                local v125 = (v119.MinDurInc or 0) + v119.DurInc * v111;
                                local v126 = OsTime();
                                v119.Start = math.min(v126, v119.Start + v125);
                            else
                                local v127 = v119.Dur + p108.Dur * v111;

                                if p108.MaxDur and p108.MaxDur <= v127 then
                                    local v128 = v127 - p108.MaxDur;
                                    local v129 = OsTime();
                                    v119.Start = math.min(v129, v119.Start + v128);
                                    v127 = p108.MaxDur;
                                end;

                                v119.Dur = v127;
                            end;
                        elseif v118 == "Combo" then
                            if not v119.FixedDur and v119.Dur then
                                v119.Start = OsTime();
                            end;

                            local Combo = v119.Combo;
                            local v130 = (Combo == nil and 1 or Combo) + v111;
                            local MaxCombo = v119.MaxCombo;

                            if MaxCombo then
                                MaxCombo = MaxCombo + extraComboStacks(v114, p108.Src);
                            end;

                            if MaxCombo then
                                if MaxCombo >= v130 then
                                    MaxCombo = v130;
                                end;
                            else
                                MaxCombo = v130;
                            end;

                            v119.Combo = MaxCombo;

                            if v119.Constant then
                                v124 = true;
                            elseif p108.ValuePerStack then
                                v119.Value = p108.Value + p108.ValuePerStack * (MaxCombo - 1);
                                v124 = true;
                            elseif v119.Op == "Add" then
                                v119.Value = MaxCombo * p108.Value;
                                v124 = true;
                            elseif v119.Op == "Mul" then
                                v119.Value = 1 + MaxCombo * (p108.Value - 1);
                                v124 = true;
                            else
                                v124 = true;
                            end;
                        end;

                        if v124 then
                            local Params = p108.Params;
                            local v131 = u2.Resolve(v113, v114, p108.Type, v120, v116, v117);

                            if v112.Effect ~= nil then
                                v112.Effect("Apply", Params, v115, v113, v131);
                            end;
                        end;
                    end;
                else
                    print("mismatch of modifier stack, mod src " .. tostring(p108.Src));
                end;

                return v120, v119;
            end;
        end;

        if p108.FillDur then
            p108.Start = OsTime() - p108.Dur + p108.DurInc * 1 + (v111 > 1 and 0 or (p108.MinDurInc or 0));
        else
            p108.Start = OsTime();
        end;

        local v132;

        if v111 and v111 > 1 then
            v132 = {};

            for i, v in pairs(p108) do
                v132[i] = v;
            end;
        else
            v132 = nil;
        end;

        local Type = p108.Type;
        local Params = p108.Params;
        local v133;

        if Params == nil then
            v133 = "_";
        else
            v133 = "";

            for i, v in pairs(Params) do
                v133 = v133 .. i .. ":" .. v .. ",";
            end;
        end;

        p108.Type = nil;
        p108.Params = nil;
        local _ = v113.Modifiers;

        if v113.Modifiers[Type] == nil then
            v113.Modifiers[Type] = {};
        end;

        if v113.Modifiers[Type][v133] == nil then
            v113.Modifiers[Type][v133] = {
                Params = Params,
                Mods = {}
            };
        end;

        if v118 ~= "Parallel" then
            local Mods = v113.Modifiers[Type][v133].Mods;

            for i = #Mods, 1, -1 do
                local v134 = Mods[i];
                local v135;

                if v134.Removed and v134.Src == p108.Src then
                    table.remove(Mods, i);
                    v135 = i;
                else
                    v135 = i;
                end;
            end;
        end;

        table.insert(v113.Modifiers[Type][v133].Mods, p108);
        local v136 = u2.Resolve(v113, v114, Type, v133, v116, v117);

        if v112.Effect ~= nil then
            v112.Effect("Apply", Params, v115, v113, v136);
        end;

        p108.Removed = false;

        if v111 and v111 > 1 then
            return u2.Apply(v132, p109, v111 - 1);
        end;

        return v133, p108;
    end;
end;

function u2.Remove(p137, p138, p139, p140) -- Line: 943
    -- upvalues: u1 (copy), modsAreSame (copy), u2 (copy)
    if p139.Removed then
        return false;
    end;

    local v141, v142, v143, v144, v145 = p140();

    if v141 == nil then
        return false;
    end;

    local v146 = u1[p137];

    if v146 == nil then
        return false;
    end;

    if v141.Modifiers[p137] == nil then
        return false;
    end;

    local v147 = v141.Modifiers[p137][p138];

    if v147 == nil then
        return false;
    end;

    local Stack = p139.Stack;
    local v148 = (Stack == nil and "Parallel" or Stack) == "Parallel";
    local v149 = {};
    local v150 = false;

    for _, v in ipairs(v147.Mods) do
        if modsAreSame(p139, v, v148) then
            v150 = true;
        else
            table.insert(v149, v);
        end;
    end;

    if not v150 then
        print("i could not find the mod...");

        return false;
    end;

    p139.Removed = true;

    if #v149 > 0 then
        v147.Mods = v149;
    else
        v141.Modifiers[p137][p138] = nil;
    end;

    local v151 = u2.Resolve(v141, v142, p137, p138, v144, v145);

    if v146.Effect ~= nil then
        v146.Effect("Remove", v147.Params, v143, v141, v151);
    end;

    return true;
end;

function u2.ResolveModDurPercentRemaining(p152) -- Line: 1016
    -- upvalues: OsTime (copy)
    local Dur = p152.Dur;

    if not Dur then
        return 1;
    end;

    local Start = p152.Start;

    if not Start then
        return 1;
    end;

    local v153 = 1 - (OsTime() - Start) / Dur;

    return math.clamp(v153, 0, 1);
end;

function u2.ResolveModMaxValue(p154) -- Line: 1044
    return p154.MaxValue or p154.Value;
end;

function u2.ResolveModValue(p155) -- Line: 1050
    -- upvalues: u2 (copy)
    if not p155.ScaleWithDur then
        return p155.Value;
    end;

    local v156 = p155.Constant and 1 or u2.ResolveModDurPercentRemaining(p155);

    if p155.ScalingPower then
        v156 = math.pow(v156, p155.ScalingPower);
    end;

    local v157 = p155.MinValue or 0;

    return v157 + ((p155.MaxValue or p155.Value) - v157) * v156;
end;

function u2.ResolveFromCache(p158, p159, p160) -- Line: 1075
    -- upvalues: u2 (copy)
    if not p158 then
        return nil;
    end;

    local ModifierCaches = p158.ModifierCaches;

    if not ModifierCaches then
        return u2.Resolve(p158, nil, p159, p160);
    end;

    local v161 = ModifierCaches.Value[p159];

    if not v161 then
        return u2.Resolve(p158, nil, p159, p160);
    end;

    local v162 = v161[p160];

    if v162 then
        return v162, ModifierCaches.Base[p159][p160], ModifierCaches.Multiplier[p159][p160];
    end;

    return u2.Resolve(p158, nil, p159, p160);
end;

function u2.Resolve(p163, p164, p165, p166, p167, p168) -- Line: 1103
    -- upvalues: u1 (copy), u2 (copy)
    if not p163 then
        return nil;
    end;

    local v169 = u1[p165];
    local v170 = v169.Base(p163);
    local v171 = 1;
    local v172 = require(game.ReplicatedStorage.StatTools).CheckIfRoboBearChallengeRoundIsRunning(p163);
    local v173 = p163.Modifiers[p165];
    local v174;

    if v173 == nil then
        v174 = v170;
    else
        local v175 = v173[p166];

        if v175 == nil then
            v174 = v170;
        else
            local Mods = v175.Mods;

            if Mods == nil or #Mods <= 0 then
                v174 = v170;
            else
                local v176 = nil;

                for _, v in ipairs(Mods) do
                    if v.Op == "Set" then
                        if not (v172 and v.RBCDisable) then
                            if v176 == nil then
                                v176 = v;
                            elseif v.Start > v176.Start then
                                v176 = v;
                            end;
                        end;
                    end;
                end;

                if v176 then
                    v170 = v176.Value;
                end;

                for _, v in ipairs(Mods) do
                    if v.Op == "Add" then
                        if not (v172 and v.RBCDisable) then
                            v170 = v170 + u2.ResolveModValue(v);
                        end;
                    end;
                end;

                v174 = v170;

                for _, v in ipairs(Mods) do
                    if v.Op == "Mul" then
                        if not (v172 and v.RBCDisable) then
                            v171 = v171 * u2.ResolveModValue(v);
                        end;
                    end;
                end;

                if v171 ~= 1 then
                    v174 = v174 * v171;
                end;
            end;
        end;
    end;

    if v169.Max and v169.Max < v174 then
        v174 = v169.Max;
    elseif v169.Min and v174 < v169.Min then
        v174 = v169.Min;
    end;

    if p164 and p163.ModifierCaches then
        p167 = p167 or p163.ModifierCaches.Base;
        p168 = p168 or p163.ModifierCaches.Multiplier;
    end;

    if p164 ~= nil then
        if p164[p165] == nil then
            p164[p165] = {};
        end;

        p164[p165][p166] = v174;
    end;

    if p167 ~= nil then
        if p167[p165] == nil then
            p167[p165] = {};
        end;

        p167[p165][p166] = v170;
    end;

    if p168 ~= nil then
        if p168[p165] == nil then
            p168[p165] = {};
        end;

        p168[p165][p166] = v171;
    end;

    return v174, v170, v171;
end;

function u2.ReapplyEffects(p177) -- Line: 1229
    -- upvalues: u1 (copy), u2 (copy)
    local v178, v179, v180, v181, v182 = p177();

    if v178 == nil then
        return nil;
    end;

    for i, v in pairs(v178.Modifiers) do
        local v183 = u1[i];
        local v184 = i;

        for i2, v2 in pairs(v) do
            local v185 = u2.Resolve(v178, v179, v184, i2, v181, v182);

            if v183.Effect ~= nil then
                v183.Effect("Continue", v2.Params, v180, v178, v185);
            end;
        end;
    end;

    for i, v in pairs(u1) do
        if v.ForceEffect and not v178.Modifiers[i] then
            v.Effect("Continue", {}, v180, v178, v.Base(v178));
        end;
    end;
end;

function u2.Initiate(p186) -- Line: 1266
    -- upvalues: removeExpiredMods (copy), u2 (copy)
    local v187, _, _, _, _ = p186();

    if v187 == nil then
        return;
    end;

    removeExpiredMods(v187);
    u2.CullTransientMods(p186);
    u2.ReapplyEffects(p186);
end;

function u2.Description(p188, p189, p190) -- Line: 1286
    -- upvalues: u1 (copy), u2 (copy)
    local v191 = u1[p188.Type];

    if v191 == nil then
        return "nil";
    end;

    local v192 = u2.ResolveModValue(p188, true);
    local v193 = {};

    for i, v in pairs(p188) do
        v193[i] = v;
    end;

    if p189 and not p188.Constant then
        if p188.ValuePerStack then
            v192 = v192 + p188.ValuePerStack * (p189 - 1);
        else
            local v194;

            if p188.Op == "Mul" then
                v194 = v192 - 1;
            else
                v194 = v192;
            end;

            v192 = v192 + v194 * (p189 - 1);
        end;
    end;

    local v195 = p190 or 1000;
    local v196;

    if type(v192) == "number" then
        v193.Value = math.floor(v192 * v195 + 0.5) / v195;

        if p188.Op == "Add" then
            v196 = v192 < 0;
        else
            v196 = v192 < 1;
        end;
    else
        v196 = nil;
    end;

    if v191.NegativeIsGood then
        v196 = not v196;
    end;

    return v191.Description(v193, v193.Params), v196;
end;

function u2.FlagForRemovalBySource(u197, u198, u199) -- Line: 1395
    -- upvalues: u2 (copy), u1 (copy)
    local u200 = false;
    local u201 = false;
    local u202 = nil;
    local u203 = 0;
    local u204 = {};
    u2.ForEachMod(u197, function(p205, p206, p207, p208, p209, p210) -- Line: 1408
        -- upvalues: u198 (copy), u200 (ref), u203 (ref), u199 (copy), u202 (ref), u201 (ref), u2 (ref), u204 (copy)
        if p205.Src == u198 and not p205.Removed then
            u200 = true;
            u203 = u203 + 1;

            if u199 then
                u202 = p205.Combo or 1;
                u202 = u202 - u199;

                if u202 <= 0 then
                    p205.Removed = true;
                    u201 = true;

                    return;
                end;

                u2.AdjustCombo(p205, u202);
                table.insert(u204, { p209, p210 });

                return;
            end;

            p205.Removed = true;
            u201 = true;
        end;
    end);

    if #u204 > 0 then
        local success, result = pcall(function() -- Line: 1444
            -- upvalues: u197 (copy), u204 (copy), u1 (ref), u2 (ref)
            local v211, v212, v213, v214, v215 = u197();

            if v211 == nil or v212 == nil then
                return;
            end;

            for _, v in ipairs(u204) do
                local v216 = v[1];
                local v217 = v[2];
                local v218 = u1[v216];

                if v218 ~= nil then
                    local v219 = u2.Resolve(v211, v212, v216, v217, v214, v215);

                    if v218.Effect ~= nil then
                        local v220 = v211.Modifiers[v216] and v211.Modifiers[v216][v217];

                        if v220 then
                            v220 = v220.Params;
                        end;

                        v218.Effect("Change", v220, v213, v211, v219);
                    end;
                end;
            end;
        end);

        if not success then
            warn("StatModifiers.FlagForRemovalBySource: " .. tostring(u198) .. " could not be worked out again: " .. tostring(result));
        end;
    end;

    return u200, u201, u202;
end;

function u2.RemoveFromStatsBySource(p221, u222) -- Line: 1470
    -- upvalues: forEachMod (copy)
    forEachMod(function(p223, p224) -- Line: 1476, Name: remove
        -- upvalues: u222 (copy)
        if p223.Src == u222 and not p223.Removed then
            p223.Removed = true;
        end;
    end, p221);
end;

function u2.FlagForRemovalBySources(p225, u226) -- Line: 1503
    -- upvalues: u2 (copy)
    local u227 = false;
    local u228 = {};
    local u229 = 0;
    u2.ForEachMod(p225, function(p230, p231, p232, p233, p234, p235) -- Line: 1516
        -- upvalues: u226 (copy), u227 (ref), u229 (ref), u228 (copy)
        if u226[p230.Src] and not p230.Removed then
            u227 = true;
            u229 = u229 + 1;
            p230.Removed = true;
            u228[p230.Src] = p230.Combo or 1;
        end;
    end);

    return u227, u228;
end;

function u2.GetStacksBySource(p236, u237) -- Line: 1533
    -- upvalues: u2 (copy)
    local u238 = 0;
    local u239 = {
        Break = false
    };
    u2.ForEachMod(p236, function(p240, p241) -- Line: 1545
        -- upvalues: u237 (copy), u238 (ref), u239 (copy)
        if p240.Src == u237 and not p240.Removed then
            u238 = p240.Combo;

            if not p240.Combo then
                u238 = 1;
            end;

            u239.Break = true;
        end;
    end, u239);

    return u238;
end;

function u2.GetModsBySource(p242, u243) -- Line: 1570
    -- upvalues: forEachMod (copy), u2 (copy)
    local u244 = {};

    local function fetchMods(p245, p246) -- Line: 1577
        -- upvalues: u243 (copy), u244 (copy)
        if p245.Src == u243 and not p245.Removed then
            table.insert(u244, p245);
        end;
    end;

    if type(p242) == "table" then
        forEachMod(fetchMods, p242);

        return u244;
    end;

    u2.ForEachMod(p242, function(p247, p248) -- Line: 1588
        -- upvalues: u243 (copy), u244 (copy)
        if p247.Src == u243 and not p247.Removed then
            table.insert(u244, p247);
        end;
    end);

    return u244;
end;

function u2.FlagForRemovalByBuffID(p249, u250) -- Line: 1601
    -- upvalues: u2 (copy)
    local u251 = false;
    u2.ForEachMod(p249, function(p252, p253) -- Line: 1604
        -- upvalues: u250 (copy), u251 (ref)
        if p252.BuffID == u250 and not p252.Removed then
            p252.Removed = true;
            u251 = true;
        end;
    end);

    return u251;
end;

function u2.Update(p254) -- Line: 1614
    -- upvalues: removeExpiredMods (copy)
    local v255, v256, v257, v258, v259 = p254();

    if v255 == nil then
        return;
    end;

    removeExpiredMods(v255, v256, v257, v258, v259);
end;

function u2.GetBuffs(p260, p261) -- Line: 1626
    -- upvalues: tagToParams (copy), u1 (copy), extraComboStacks (copy), OsTime (copy)
    local v262 = p261 or p260();
    local v263 = {};
    local v264 = 0;

    if not v262 then
        return v263, v264;
    end;

    local Buffs = require(game.ReplicatedStorage.Buffs);
    local v265 = nil;
    local v266;

    if p260 then
        local v267, v268;
        v267, v268, v266 = pcall(p260);

        if not v267 then
            v266 = v265;
        end;
    else
        v266 = v265;
    end;

    local u269 = {};

    local function cachedPtagToParams(p270) -- Line: 1657
        -- upvalues: u269 (copy), tagToParams (ref)
        local v271 = u269[p270];

        if v271 then
            return v271;
        end;

        local v272 = tagToParams(p270);
        u269[p270] = v272;

        return v272;
    end;

    for i, v in pairs(v262.Modifiers) do
        if u1[i] then
            local v273 = i;

            for i2, v2 in pairs(v) do
                local v274 = i2;

                for _, v3 in ipairs(v2.Mods) do
                    local BuffID = v3.BuffID;

                    if BuffID then
                        if Buffs.Get(v3.Src) then
                            Buffs.AssertModToBuffType(v3, v3.Src, (extraComboStacks(v266, v3.Src)));
                            local v275 = v263[BuffID];

                            if not v275 then
                                local Dur = v3.Dur;
                                local v276;

                                if Dur then
                                    local Start = v3.Start;
                                    v276 = (OsTime() - Start) / Dur;
                                else
                                    v276 = 0;
                                end;

                                v275 = {
                                    Type = v3.Src,
                                    Start = v3.Start,
                                    Progress = v276,
                                    Dur = Dur,
                                    Combo = v3.Combo,
                                    Mods = {}
                                };
                                v263[BuffID] = v275;
                                v264 = v264 + 1;
                            end;

                            if v275 then
                                local v277 = {};

                                for i3, v4 in pairs(v3) do
                                    v277[i3] = v4;
                                end;

                                v277.Type = v273;
                                local v278 = u269[v274];

                                if not v278 then
                                    v278 = tagToParams(v274);
                                    u269[v274] = v278;
                                end;

                                v277.Params = v278;
                                table.insert(v275.Mods, v277);
                            end;
                        else
                            print("buff " .. tostring(v3.Src) .. " was removed from game");
                            v3.Removed = true;
                        end;
                    end;
                end;
            end;
        end;
    end;

    return v263, v264;
end;

function u2.FixPermStacks(p279, p280) -- Line: 1807
    -- upvalues: u2 (copy)
    local u281 = {
        ["Tabby Love"] = true,
        ["Polar Power"] = true
    };
    local u282 = {};
    u2.ForEachMod(p279, function(p283, p284) -- Line: 1819
        -- upvalues: u281 (copy), u282 (copy)
        if not (p283.Src and (u281[p283.Src] and p283.BuffID)) then
            return;
        end;

        local v285 = u282[p283.Src];

        if not v285 then
            v285 = {};
            u282[p283.Src] = v285;
        end;

        if v285["" .. p283.BuffID] then
            return;
        end;

        v285["" .. p283.BuffID] = p283.Combo or 1;
    end);

    for i, _ in pairs(u281) do
        u2.FlagForRemovalBySource(p279, i);
    end;

    u2.Update(p279);
    local Buffs = require(game.ReplicatedStorage.Buffs);
    local v286, _, _ = p279();

    for i, v in pairs(u282) do
        local v287 = 0;

        for _, v2 in pairs(v) do
            v287 = v287 + v2;
        end;

        local v288 = Buffs.Clone(i);
        local v289 = v286.Totals.BuffCount or 0;
        v286.Totals.BuffCount = v289 + 1;

        for _, v2 in ipairs(v288.Mods) do
            v2.BuffID = v289;
            local _, _ = u2.Apply(v2, p279, v287);
        end;
    end;

    local u290 = nil;
    u2.ForEachMod(p279, function(p291, p292) -- Line: 1880
        -- upvalues: u290 (ref)
        if u290 or p291.Src ~= "Science Enhancement" then
            return;
        end;

        u290 = p291.Combo;
    end);
    u290 = u290 or 0;
    local v293 = v286.Quests.Completed or {};
    local AllQuests = require(game.ReplicatedStorage.Quests):GetAllQuests();
    local v294 = 0;

    for _, v in ipairs(AllQuests) do
        if v.NPC == "Science Bear" and v.Rewards then
            local v295 = v;

            for _, v2 in ipairs(v.Rewards) do
                if v2.Category == "Buff" and v2.Type == "Science Enhancement" then
                    for _, v3 in ipairs(v293) do
                        if v3 == v295.Name then
                            v294 = v294 + 1;
                        end;
                    end;
                end;
            end;
        end;
    end;

    if u290 < v294 then
        local v296 = v294 - u290;

        if not v286.Flags then
            v286.Flags = {};
        end;

        v286.Flags.FixedScienceStacks = true;
        local v297 = Buffs.Clone("Science Enhancement");
        local v298 = v286.Totals.BuffCount or 0;
        v286.Totals.BuffCount = v298 + 1;

        for _, v in ipairs(v297.Mods) do
            v.BuffID = v298;
            local _, _ = u2.Apply(v, p279, v296);
        end;
    end;
end;

function u2.GetBase(p299) -- Line: 1940
    -- upvalues: u1 (copy)
    local v300 = u1[p299];

    if v300 then
        return v300.Base();
    end;

    error("no stat named " .. p299);

    return nil;
end;

function u2.GetStatOld(p301, p302, p303, p304) -- Line: 1954
    -- upvalues: u2 (copy)
    if p303 == nil then
        return p302;
    end;

    if p302 == nil then
        return nil;
    end;

    if p302[p303] == nil then
        return u2.GetBase(p303);
    end;

    local v305 = u2.ParamsTag(p304);
    local _ = p302[p303][v305];

    return p302[p303][v305];
end;

function u2.GetSummary(p306) -- Line: 1975
end;

function u2.RemoveUnsourcedMods(p307) -- Line: 1987
    local Modifiers = p307.Modifiers;

    if not Modifiers then
        return;
    end;

    local v308 = 0;
    local v309 = 0;
    local v310 = {};

    for i, v in pairs(Modifiers) do
        if v then
            local v311 = i;
            local v312 = 0;
            local v313 = {};

            for i2, v2 in pairs(v) do
                if v2 and v2.Mods then
                    local v314 = i2;
                    local v315 = v2;
                    local v316 = {};

                    for _, v3 in ipairs(v2.Mods) do
                        if v3.Src then
                            v308 = v308 + 1;
                            table.insert(v316, v3);
                        else
                            v309 = v309 + 1;
                        end;
                    end;

                    if #v316 > 0 then
                        v315.Mods = v316;
                        v312 = v312 + 1;
                        v313[v314] = v315;
                    end;
                end;
            end;

            if v312 > 0 then
                v310[v311] = v313;
            end;
        end;
    end;

    p307.Modifiers = v310;
end;

function u2.Clone(p317) -- Line: 2041
    local v318 = {};

    for i, v in pairs(p317) do
        v318[i] = v;
    end;

    return v318;
end;

function u2.CloneArray(p319) -- Line: 2049
    -- upvalues: u2 (copy)
    local v320 = {};

    for _, v in ipairs(p319) do
        table.insert(v320, u2.Clone(v));
    end;

    return v320;
end;

return u2;