-- Decompiled with Potassium's decompiler.

local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
local FlowerZoneTools = require(game.ReplicatedStorage.FlowerZoneTools);

local function _numStrMulStat(p1) -- Line: 20
    if p1 >= 1 then
        return math.floor((p1 - 1) * 100 + 0.5);
    end;

    return math.floor(p1 * 100 + 0.5);
end;

local function _addStatDesc(u2, u3) -- Line: 31
    -- upvalues: NumberCommas (copy)
    return function(p4, p5) -- Line: 33
        -- upvalues: NumberCommas (ref), u3 (copy), u2 (copy)
        local v6 = p4.Value or 0;
        local v7, v8, v9;

        if v6 >= 0 then
            v7 = NumberCommas(v6);
            v8 = true;
            v9 = "+";
        else
            v7 = NumberCommas((math.abs(v6)));
            v8 = false;
            v9 = "-";
        end;

        if u3 then
            v8 = not v8;
        end;

        local _ = p4.Reqs;
        local v10 = v9 .. v7 .. " " .. u2;

        if p4.FromUpgrade and p4.FromUpgrade > 0 then
            local math_floor_ret = math.floor(v6 - p4.FromUpgrade + 0.5);
            v10 = v10 .. " (" .. tostring(math_floor_ret) .. "+" .. tostring(p4.FromUpgrade) .. ")";
        end;

        return v10, v8;
    end;
end;

local function _addPercentStatDesc(u11, u12) -- Line: 84
    -- upvalues: NumberCommas (copy)
    return function(p13, p14) -- Line: 86
        -- upvalues: NumberCommas (ref), u12 (copy), u11 (copy)
        local v15 = p13.Value or 0;
        local math_floor_ret = math.floor(v15 * 100 + 0.5);
        local v16, v17, v18;

        if math_floor_ret >= 0 then
            v16 = NumberCommas(math_floor_ret);
            v17 = true;
            v18 = "+";
        else
            v16 = NumberCommas((math.abs(math_floor_ret)));
            v17 = false;
            v18 = "-";
        end;

        if u12 then
            v17 = not v17;
        end;

        local _ = p13.Reqs;
        local v19 = v18 .. v16 .. "%" .. " " .. u11;

        if p13.FromUpgrade and p13.FromUpgrade > 0 then
            local v20 = v15 - p13.FromUpgrade;
            local v21;

            if v20 >= 1 then
                v21 = math.floor((v20 - 1) * 100 + 0.5);
            else
                v21 = math.floor(v20 * 100 + 0.5);
            end;

            local FromUpgrade = p13.FromUpgrade;
            local v22;

            if FromUpgrade >= 1 then
                v22 = math.floor((FromUpgrade - 1) * 100 + 0.5);
            else
                v22 = math.floor(FromUpgrade * 100 + 0.5);
            end;

            v19 = v19 .. " (" .. v21 .. "+" .. v22 .. ")";
        end;

        return v19, v17;
    end;
end;

local function _mulStatDesc(u23, u24) -- Line: 143
    return function(p25, p26) -- Line: 145
        -- upvalues: u24 (copy), u23 (copy)
        local v27 = p25.Value or 0;
        local v28, v29, v30;

        if v27 >= 1 then
            v28 = math.floor((v27 - 1) * 100 + 0.5);
            v29 = true;
            v30 = "+";
        else
            v28 = math.floor((1 - v27) * 100 + 0.5);
            v29 = false;
            v30 = "-";
        end;

        if u24 then
            v29 = not v29;
        end;

        local _ = p25.Reqs;
        local v31 = (v30 .. v28 .. "%") .. " " .. u23;

        if p25.FromUpgrade and p25.FromUpgrade > 0 then
            local v32 = v27 - p25.FromUpgrade;
            local v33;

            if v32 >= 1 then
                v33 = math.floor((v32 - 1) * 100 + 0.5);
            else
                v33 = math.floor(v32 * 100 + 0.5);
            end;

            local FromUpgrade = p25.FromUpgrade;
            local v34;

            if FromUpgrade >= 1 then
                v34 = math.floor((FromUpgrade - 1) * 100 + 0.5);
            else
                v34 = math.floor(FromUpgrade * 100 + 0.5);
            end;

            v31 = v31 .. " (" .. v33 .. "+" .. v34 .. ")";
        end;

        return v31, v29;
    end;
end;

local u35 = {
    AttackAdd = {
        DisplayName = "Attack",
        Op = "Add",
        Tag = "AA"
    },
    AttackMul = {
        DisplayName = "Attack",
        Op = "Mul",
        Tag = "AM"
    },
    AbilityPollen = {
        DisplayName = "Ability Pollen",
        Op = "Mul",
        Tag = "ABP"
    }
};
local v36 = {
    DisplayName = "Critical Chance",
    Op = "Add",
    Tag = "CRC"
};
local u37 = nil;
local u38 = "Critical Chance";

function v36.Desc(p39, p40) -- Line: 86
    -- upvalues: NumberCommas (copy), u37 (copy), u38 (copy)
    local v41 = p39.Value or 0;
    local math_floor_ret = math.floor(v41 * 100 + 0.5);
    local v42, v43, v44;

    if math_floor_ret >= 0 then
        v42 = NumberCommas(math_floor_ret);
        v43 = true;
        v44 = "+";
    else
        v42 = NumberCommas((math.abs(math_floor_ret)));
        v43 = false;
        v44 = "-";
    end;

    if u37 then
        v43 = not v43;
    end;

    local _ = p39.Reqs;
    local v45 = v44 .. v42 .. "%" .. " " .. u38;

    if p39.FromUpgrade and p39.FromUpgrade > 0 then
        local v46 = v41 - p39.FromUpgrade;
        local v47;

        if v46 >= 1 then
            v47 = math.floor((v46 - 1) * 100 + 0.5);
        else
            v47 = math.floor(v46 * 100 + 0.5);
        end;

        local FromUpgrade = p39.FromUpgrade;
        local v48;

        if FromUpgrade >= 1 then
            v48 = math.floor((FromUpgrade - 1) * 100 + 0.5);
        else
            v48 = math.floor(FromUpgrade * 100 + 0.5);
        end;

        v45 = v45 .. " (" .. v47 .. "+" .. v48 .. ")";
    end;

    return v45, v43;
end;

u35.CriticalChance = v36;
local v49 = {
    DisplayName = "Super-Crit Chance",
    Op = "Add",
    Tag = "SCC"
};
local u50 = nil;
local u51 = "Super-Crit Chance";

function v49.Desc(p52, p53) -- Line: 86
    -- upvalues: NumberCommas (copy), u50 (copy), u51 (copy)
    local v54 = p52.Value or 0;
    local math_floor_ret = math.floor(v54 * 100 + 0.5);
    local v55, v56, v57;

    if math_floor_ret >= 0 then
        v55 = NumberCommas(math_floor_ret);
        v56 = true;
        v57 = "+";
    else
        v55 = NumberCommas((math.abs(math_floor_ret)));
        v56 = false;
        v57 = "-";
    end;

    if u50 then
        v56 = not v56;
    end;

    local _ = p52.Reqs;
    local v58 = v57 .. v55 .. "%" .. " " .. u51;

    if p52.FromUpgrade and p52.FromUpgrade > 0 then
        local v59 = v54 - p52.FromUpgrade;
        local v60;

        if v59 >= 1 then
            v60 = math.floor((v59 - 1) * 100 + 0.5);
        else
            v60 = math.floor(v59 * 100 + 0.5);
        end;

        local FromUpgrade = p52.FromUpgrade;
        local v61;

        if FromUpgrade >= 1 then
            v61 = math.floor((FromUpgrade - 1) * 100 + 0.5);
        else
            v61 = math.floor(FromUpgrade * 100 + 0.5);
        end;

        v58 = v58 .. " (" .. v60 .. "+" .. v61 .. ")";
    end;

    return v58, v56;
end;

u35.SuperCritChance = v49;
local v62 = {
    DisplayName = "Super-Crit Power",
    Op = "Add",
    Tag = "SCP"
};
local u63 = nil;
local u64 = "Super-Crit Power";

function v62.Desc(p65, p66) -- Line: 86
    -- upvalues: NumberCommas (copy), u63 (copy), u64 (copy)
    local v67 = p65.Value or 0;
    local math_floor_ret = math.floor(v67 * 100 + 0.5);
    local v68, v69, v70;

    if math_floor_ret >= 0 then
        v68 = NumberCommas(math_floor_ret);
        v69 = true;
        v70 = "+";
    else
        v68 = NumberCommas((math.abs(math_floor_ret)));
        v69 = false;
        v70 = "-";
    end;

    if u63 then
        v69 = not v69;
    end;

    local _ = p65.Reqs;
    local v71 = v70 .. v68 .. "%" .. " " .. u64;

    if p65.FromUpgrade and p65.FromUpgrade > 0 then
        local v72 = v67 - p65.FromUpgrade;
        local v73;

        if v72 >= 1 then
            v73 = math.floor((v72 - 1) * 100 + 0.5);
        else
            v73 = math.floor(v72 * 100 + 0.5);
        end;

        local FromUpgrade = p65.FromUpgrade;
        local v74;

        if FromUpgrade >= 1 then
            v74 = math.floor((FromUpgrade - 1) * 100 + 0.5);
        else
            v74 = math.floor(FromUpgrade * 100 + 0.5);
        end;

        v71 = v71 .. " (" .. v73 .. "+" .. v74 .. ")";
    end;

    return v71, v69;
end;

u35.SuperCritPower = v62;
local v75 = {
    DisplayName = "Critical Power",
    Op = "Add",
    Tag = "CRP"
};
local u76 = nil;
local u77 = "Critical Power";

function v75.Desc(p78, p79) -- Line: 86
    -- upvalues: NumberCommas (copy), u76 (copy), u77 (copy)
    local v80 = p78.Value or 0;
    local math_floor_ret = math.floor(v80 * 100 + 0.5);
    local v81, v82, v83;

    if math_floor_ret >= 0 then
        v81 = NumberCommas(math_floor_ret);
        v82 = true;
        v83 = "+";
    else
        v81 = NumberCommas((math.abs(math_floor_ret)));
        v82 = false;
        v83 = "-";
    end;

    if u76 then
        v82 = not v82;
    end;

    local _ = p78.Reqs;
    local v84 = v83 .. v81 .. "%" .. " " .. u77;

    if p78.FromUpgrade and p78.FromUpgrade > 0 then
        local v85 = v80 - p78.FromUpgrade;
        local v86;

        if v85 >= 1 then
            v86 = math.floor((v85 - 1) * 100 + 0.5);
        else
            v86 = math.floor(v85 * 100 + 0.5);
        end;

        local FromUpgrade = p78.FromUpgrade;
        local v87;

        if FromUpgrade >= 1 then
            v87 = math.floor((FromUpgrade - 1) * 100 + 0.5);
        else
            v87 = math.floor(FromUpgrade * 100 + 0.5);
        end;

        v84 = v84 .. " (" .. v86 .. "+" .. v87 .. ")";
    end;

    return v84, v82;
end;

u35.CriticalPower = v75;
u35.Nectar = {
    DisplayName = "Nectar From Sips",
    Op = "Mul",
    Tag = "NM"
};
u35.GatherAdd = {
    DisplayName = "Gather Amount",
    Op = "Add",
    Tag = "GA"
};
u35.GatherMul = {
    DisplayName = "Gather Amount",
    Op = "Mul",
    Tag = "GM"
};
u35.GatherRedAdd = {
    DisplayName = "Red Gather Amount",
    Op = "Add",
    Tag = "GRA"
};
u35.GatherRedMul = {
    DisplayName = "Red Gather Amount",
    Op = "Mul",
    Tag = "GRM"
};
u35.GatherBlueAdd = {
    DisplayName = "Blue Gather Amount",
    Op = "Add",
    Tag = "GBA"
};
u35.GatherBlueMul = {
    DisplayName = "Blue Gather Amount",
    Op = "Mul",
    Tag = "GBM"
};
u35.GatherWhiteAdd = {
    DisplayName = "White Gather Amount",
    Op = "Add",
    Tag = "GWA"
};
u35.GatherWhiteMul = {
    DisplayName = "White Gather Amount",
    Op = "Mul",
    Tag = "GWM"
};
u35.ConvertAdd = {
    DisplayName = "Convert Amount",
    Op = "Add",
    Tag = "CA"
};
u35.ConvertMul = {
    DisplayName = "Convert Amount",
    Op = "Mul",
    Tag = "CM"
};
u35.ConvertAtHiveAdd = {
    DisplayName = "Convert At Hive",
    Op = "Add",
    Tag = "CAHA"
};
u35.ConvertAtHiveMul = {
    DisplayName = "Convert At Hive",
    Op = "Mul",
    Tag = "CAHM"
};
local v88 = {
    DisplayName = "Instant Conversion",
    Op = "Add",
    Tag = "IC"
};
local u89 = nil;
local u90 = "Instant Conversion";

function v88.Desc(p91, p92) -- Line: 86
    -- upvalues: NumberCommas (copy), u89 (copy), u90 (copy)
    local v93 = p91.Value or 0;
    local math_floor_ret = math.floor(v93 * 100 + 0.5);
    local v94, v95, v96;

    if math_floor_ret >= 0 then
        v94 = NumberCommas(math_floor_ret);
        v95 = true;
        v96 = "+";
    else
        v94 = NumberCommas((math.abs(math_floor_ret)));
        v95 = false;
        v96 = "-";
    end;

    if u89 then
        v95 = not v95;
    end;

    local _ = p91.Reqs;
    local v97 = v96 .. v94 .. "%" .. " " .. u90;

    if p91.FromUpgrade and p91.FromUpgrade > 0 then
        local v98 = v93 - p91.FromUpgrade;
        local v99;

        if v98 >= 1 then
            v99 = math.floor((v98 - 1) * 100 + 0.5);
        else
            v99 = math.floor(v98 * 100 + 0.5);
        end;

        local FromUpgrade = p91.FromUpgrade;
        local v100;

        if FromUpgrade >= 1 then
            v100 = math.floor((FromUpgrade - 1) * 100 + 0.5);
        else
            v100 = math.floor(FromUpgrade * 100 + 0.5);
        end;

        v97 = v97 .. " (" .. v99 .. "+" .. v100 .. ")";
    end;

    return v97, v95;
end;

u35.InstantConversion = v88;
u35.EnergyAdd = {
    DisplayName = "Energy",
    Op = "Add",
    Tag = "EA"
};
u35.EnergyMul = {
    DisplayName = "Energy",
    Op = "Mul",
    Tag = "EM"
};
u35.MovespeedAdd = {
    DisplayName = "Movespeed",
    Op = "Add",
    Tag = "MA"
};
u35.MovespeedMul = {
    DisplayName = "Movespeed",
    Op = "Mul",
    Tag = "MM"
};
u35.AbilityRate = {
    DisplayName = "Ability Rate",
    Op = "Mul",
    Tag = "AR"
};
u35.BombPollen = {
    DisplayName = "Bomb Pollen",
    Op = "Mul",
    Tag = "BP"
};
u35.RedBombPollen = {
    DisplayName = "Red Bomb Pollen",
    Op = "Mul",
    Tag = "BPR"
};
u35.BlueBombPollen = {
    DisplayName = "Blue Bomb Pollen",
    Op = "Mul",
    Tag = "BPB"
};
u35.BuzzBombPollen = {
    DisplayName = "Buzz Bomb Pollen",
    Op = "Mul",
    Tag = "BPZ"
};
u35.MarkDur = {
    DisplayName = "Mark Duration",
    Op = "Mul",
    Tag = "MD"
};
u35.BubblePollen = {
    DisplayName = "Bubble Pollen",
    Op = "Mul",
    Tag = "BUP"
};
local v101 = {
    DisplayName = "Gathering Bubbles Chance",
    Op = "Add",
    Tag = "BUC"
};
local u102 = nil;
local u103 = "Gathering Bubbles Chance";

function v101.Desc(p104, p105) -- Line: 86
    -- upvalues: NumberCommas (copy), u102 (copy), u103 (copy)
    local v106 = p104.Value or 0;
    local math_floor_ret = math.floor(v106 * 100 + 0.5);
    local v107, v108, v109;

    if math_floor_ret >= 0 then
        v107 = NumberCommas(math_floor_ret);
        v108 = true;
        v109 = "+";
    else
        v107 = NumberCommas((math.abs(math_floor_ret)));
        v108 = false;
        v109 = "-";
    end;

    if u102 then
        v108 = not v108;
    end;

    local _ = p104.Reqs;
    local v110 = v109 .. v107 .. "%" .. " " .. u103;

    if p104.FromUpgrade and p104.FromUpgrade > 0 then
        local v111 = v106 - p104.FromUpgrade;
        local v112;

        if v111 >= 1 then
            v112 = math.floor((v111 - 1) * 100 + 0.5);
        else
            v112 = math.floor(v111 * 100 + 0.5);
        end;

        local FromUpgrade = p104.FromUpgrade;
        local v113;

        if FromUpgrade >= 1 then
            v113 = math.floor((FromUpgrade - 1) * 100 + 0.5);
        else
            v113 = math.floor(FromUpgrade * 100 + 0.5);
        end;

        v110 = v110 .. " (" .. v112 .. "+" .. v113 .. ")";
    end;

    return v110, v108;
end;

u35.BubbleChance = v101;
u35.FlamePollen = {
    DisplayName = "Flames Pollen",
    Op = "Mul",
    Tag = "FLP"
};
local v114 = {
    DisplayName = "Gathering Flames Chance",
    Op = "Add",
    Tag = "FLC"
};
local u115 = nil;
local u116 = "Gathering Flames Chance";

function v114.Desc(p117, p118) -- Line: 86
    -- upvalues: NumberCommas (copy), u115 (copy), u116 (copy)
    local v119 = p117.Value or 0;
    local math_floor_ret = math.floor(v119 * 100 + 0.5);
    local v120, v121, v122;

    if math_floor_ret >= 0 then
        v120 = NumberCommas(math_floor_ret);
        v121 = true;
        v122 = "+";
    else
        v120 = NumberCommas((math.abs(math_floor_ret)));
        v121 = false;
        v122 = "-";
    end;

    if u115 then
        v121 = not v121;
    end;

    local _ = p117.Reqs;
    local v123 = v122 .. v120 .. "%" .. " " .. u116;

    if p117.FromUpgrade and p117.FromUpgrade > 0 then
        local v124 = v119 - p117.FromUpgrade;
        local v125;

        if v124 >= 1 then
            v125 = math.floor((v124 - 1) * 100 + 0.5);
        else
            v125 = math.floor(v124 * 100 + 0.5);
        end;

        local FromUpgrade = p117.FromUpgrade;
        local v126;

        if FromUpgrade >= 1 then
            v126 = math.floor((FromUpgrade - 1) * 100 + 0.5);
        else
            v126 = math.floor(FromUpgrade * 100 + 0.5);
        end;

        v123 = v123 .. " (" .. v125 .. "+" .. v126 .. ")";
    end;

    return v123, v121;
end;

u35.FlameChance = v114;
local v127 = {
    DisplayName = "Gather Pollination Chance",
    Op = "Add",
    Tag = "GPC"
};
local u128 = nil;
local u129 = "Gather Pollination Chance";

function v127.Desc(p130, p131) -- Line: 86
    -- upvalues: NumberCommas (copy), u128 (copy), u129 (copy)
    local v132 = p130.Value or 0;
    local math_floor_ret = math.floor(v132 * 100 + 0.5);
    local v133, v134, v135;

    if math_floor_ret >= 0 then
        v133 = NumberCommas(math_floor_ret);
        v134 = true;
        v135 = "+";
    else
        v133 = NumberCommas((math.abs(math_floor_ret)));
        v134 = false;
        v135 = "-";
    end;

    if u128 then
        v134 = not v134;
    end;

    local _ = p130.Reqs;
    local v136 = v135 .. v133 .. "%" .. " " .. u129;

    if p130.FromUpgrade and p130.FromUpgrade > 0 then
        local v137 = v132 - p130.FromUpgrade;
        local v138;

        if v137 >= 1 then
            v138 = math.floor((v137 - 1) * 100 + 0.5);
        else
            v138 = math.floor(v137 * 100 + 0.5);
        end;

        local FromUpgrade = p130.FromUpgrade;
        local v139;

        if FromUpgrade >= 1 then
            v139 = math.floor((FromUpgrade - 1) * 100 + 0.5);
        else
            v139 = math.floor(FromUpgrade * 100 + 0.5);
        end;

        v136 = v136 .. " (" .. v138 .. "+" .. v139 .. ")";
    end;

    return v136, v134;
end;

u35.GatherPollinationChance = v127;
local u140 = {};

local function initStatType(p141, p142) -- Line: 514
    -- upvalues: NumberCommas (copy), u140 (copy)
    p142.Name = p141;

    if not p142.DisplayName then
        p142.DisplayName = p141;
    end;

    local DisplayName = p142.DisplayName;
    local Op = p142.Op;

    if not p142.Desc then
        if Op == "Add" then
            local u143 = nil;

            function p142.Desc(p144, p145) -- Line: 33
                -- upvalues: NumberCommas (ref), u143 (copy), DisplayName (copy)
                local v146 = p144.Value or 0;
                local v147, v148, v149;

                if v146 >= 0 then
                    v147 = NumberCommas(v146);
                    v148 = true;
                    v149 = "+";
                else
                    v147 = NumberCommas((math.abs(v146)));
                    v148 = false;
                    v149 = "-";
                end;

                if u143 then
                    v148 = not v148;
                end;

                local _ = p144.Reqs;
                local v150 = v149 .. v147 .. " " .. DisplayName;

                if p144.FromUpgrade and p144.FromUpgrade > 0 then
                    local math_floor_ret = math.floor(v146 - p144.FromUpgrade + 0.5);
                    v150 = v150 .. " (" .. tostring(math_floor_ret) .. "+" .. tostring(p144.FromUpgrade) .. ")";
                end;

                return v150, v148;
            end;
        elseif Op == "Mul" then
            local u151 = nil;

            function p142.Desc(p152, p153) -- Line: 145
                -- upvalues: u151 (copy), DisplayName (copy)
                local v154 = p152.Value or 0;
                local v155, v156, v157;

                if v154 >= 1 then
                    v155 = math.floor((v154 - 1) * 100 + 0.5);
                    v156 = true;
                    v157 = "+";
                else
                    v155 = math.floor((1 - v154) * 100 + 0.5);
                    v156 = false;
                    v157 = "-";
                end;

                if u151 then
                    v156 = not v156;
                end;

                local _ = p152.Reqs;
                local v158 = (v157 .. v155 .. "%") .. " " .. DisplayName;

                if p152.FromUpgrade and p152.FromUpgrade > 0 then
                    local v159 = v154 - p152.FromUpgrade;
                    local v160;

                    if v159 >= 1 then
                        v160 = math.floor((v159 - 1) * 100 + 0.5);
                    else
                        v160 = math.floor(v159 * 100 + 0.5);
                    end;

                    local FromUpgrade = p152.FromUpgrade;
                    local v161;

                    if FromUpgrade >= 1 then
                        v161 = math.floor((FromUpgrade - 1) * 100 + 0.5);
                    else
                        v161 = math.floor(FromUpgrade * 100 + 0.5);
                    end;

                    v158 = v158 .. " (" .. v160 .. "+" .. v161 .. ")";
                end;

                return v158, v156;
            end;
        elseif Op == "Set" then
            p142.Desc = p142.Desc;
        end;
    end;

    if not p142.Base then
        if Op == "Add" then
            p142.Base = 0;
        elseif Op == "Mul" then
            p142.Base = 1;
        end;
    end;

    u140[p142.Tag] = p142;
end;

local u162 = {};
local v163 = {};

for i, v in pairs(u35) do
    initStatType(i, v);

    if u162[v.Tag] then
        error("there are BeeStatMods with tag " .. v.Tag);
    end;

    u162[v.Tag] = i;
end;

function v163.GetTypes() -- Line: 557
    -- upvalues: u35 (copy)
    return u35;
end;

function v163.GetTags(p164, p165) -- Line: 562
    -- upvalues: u35 (copy), FlowerZoneTools (copy)
    local v166 = u35[p164];

    if not v166 then
        return nil;
    end;

    local Tag = v166.Tag;

    if not p165 then
        return { Tag };
    end;

    if p165.Color then
        Tag = Tag .. "_C" .. string.sub(p165.Color, 1, 1);
    end;

    local Zones = p165.Zones;

    if p165.Zone then
        if Zones then
            table.insert(p165.Zone);
        else
            Zones = { p165.Zone };
        end;
    end;

    if #Zones <= 0 then
        return { Tag };
    end;

    local v167 = {};

    for _, v in ipairs(Zones) do
        local Zone = FlowerZoneTools.GetZone(v);

        if not Zone then
            warn("no zone definition for zone name " .. v);

            return nil;
        end;

        table.insert(v167, Zone.ID);
    end;

    if #Zones > 1 then
        table.sort(v167, function(p168, p169) -- Line: 603
            return p168 < p169;
        end);
    end;

    local v170 = {};

    for _, v in ipairs(v167) do
        table.insert(v170, Tag .. "_Z" .. v);
    end;

    return v170;
end;

function v163.GetType(p171) -- Line: 624
    -- upvalues: u35 (copy)
    return u35[p171];
end;

function v163.TagToName(p172) -- Line: 629
    -- upvalues: u162 (copy)
    return u162[p172];
end;

function v163.TagToStatMod(p173) -- Line: 634
    -- upvalues: u140 (copy)
    local string_find_ret = string.find(p173, "_");

    if string_find_ret then
        p173 = string.sub(p173, 1, string_find_ret - 1);
    end;

    return u140[p173];
end;

return v163;