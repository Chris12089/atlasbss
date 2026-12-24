-- Decompiled with Potassium's decompiler.

local u1 = {};
local script_BeeMutations = require(script.BeeMutations);
local u2 = { 0, 10, 50, 250, 1000, 5000, 20000, 80000, 350000, 800000, 2000000, 4000000, 8000000, 15000000, 30000000, 150000000, 600000000, 2500000000, 10000000000, 25000000000, 500000000000, 5000000000000, 100000000000000, 1000000000000000, 1e16 };

function u1.LvlToTotalBond(p3) -- Line: 159
    -- upvalues: u2 (copy)
    return u2[p3];
end;

u1.MaxLevel = #u2;
u1.LevelBondReqs = u2;

function u1.New(p4) -- Line: 169
    local BeeTypes = require(game.ReplicatedStorage.BeeTypes);

    return {
        Lvl = 1,
        Mood = 0.5,
        Bond = 0,
        Equips = nil,
        Type = p4,
        Birth = os.time(),
        Energy = BeeTypes:GetStat(p4, "MaxEnergy"),
        Traits = {}
    };
end;

function u1.HasTrait(p5, p6) -- Line: 187
    if p5 == nil then
        return false;
    end;

    for _, v in ipairs(p5.Traits) do
        if v == p6 then
            return true;
        end;
    end;

    return false;
end;

function u1.GiveTrait(p7, p8) -- Line: 196
    table.insert(p7.Traits, p8);
end;

u1.BonusesPerLevel = {
    Gather = 0.05,
    Conversion = 0.1,
    Energy = 0.05,
    Movespeed = 0.03
};
u1.GiftedBonuses = {
    Gather = 0.5,
    Conversion = 0.5,
    Attack = 0.5
};

local function getDefaultStatModFetcher(u9) -- Line: 221
    local StatModifiers = require(game.ReplicatedStorage.StatModifiers);

    return function(p10, p11, p12, p13) -- Line: 225
        -- upvalues: StatModifiers (copy), u9 (copy)
        local v14 = not p11 and "_" or StatModifiers.ParamsTag(p11);

        return StatModifiers.Resolve(u9, nil, p10, v14);
    end;
end;

local BeeStatMods = require(game.ReplicatedStorage.BeeStats.BeeStatMods);

function u1._ApplyBeequipMul(p15, p16, p17) -- Line: 249
    -- upvalues: BeeStatMods (copy)
    if not BeeStatMods.TagToName(p17) then
        error("Invalid BeeStatMod tag " .. tostring(p17));
    end;

    local BeequipMods = p15.BeequipMods;

    if not BeequipMods then
        return p16;
    end;

    local v18 = BeequipMods[p17];

    if v18 then
        return p16 * v18;
    end;

    return p16;
end;

function u1._ApplyBeequipAdd(p19, p20, p21) -- Line: 262
    -- upvalues: BeeStatMods (copy)
    if not BeeStatMods.TagToName(p21) then
        error("Invalid BeeStatMod tag " .. tostring(p21));
    end;

    local BeequipMods = p19.BeequipMods;

    if not BeequipMods then
        return p20;
    end;

    local v22 = BeequipMods[p21];

    if v22 then
        return p20 + v22;
    end;

    return p20;
end;

function u1._GetStatModFetcher() -- Line: 301
end;

function u1.RollCrit(p23, p24, u25, p26, p27) -- Line: 306
    -- upvalues: u1 (copy)
    if not p26 then
        local StatModifiers = require(game.ReplicatedStorage.StatModifiers);

        p26 = function(p28, p29, p30, p31) -- Line: 225
            -- upvalues: StatModifiers (copy), u25 (copy)
            local v32 = not p29 and "_" or StatModifiers.ParamsTag(p29);

            return StatModifiers.Resolve(u25, nil, p28, v32);
        end;
    end;

    local v33 = false;
    local CriticalChance = u1.GetCriticalChance(p23, u25, p26);
    local v34;

    if CriticalChance and (CriticalChance > 0 and math.random() < CriticalChance) then
        v34 = true;
        p24 = p24 * u1.GetCriticalPower(p23, u25, p26);
        local SuperCritChance = u1.GetSuperCritChance(p23, u25, p26);

        if SuperCritChance and SuperCritChance > 0 then
            v33 = math.random() < SuperCritChance;

            if v33 then
                local SuperCritPower = u1.GetSuperCritPower(p23, u25, p26);

                if p27 and SuperCritPower > 1 then
                    SuperCritPower = 1 + (SuperCritPower - 1) * 0.33333;
                end;

                p24 = p24 * SuperCritPower;
            end;
        end;
    else
        v34 = false;
    end;

    return p24, v34, v33;
end;

function u1.GetAttack(p35, u36, p37, p38, p39) -- Line: 346
    -- upvalues: script_BeeMutations (copy), u1 (copy)
    if not p38 then
        local StatModifiers = require(game.ReplicatedStorage.StatModifiers);

        p38 = function(p40, p41, p42, p43) -- Line: 225
            -- upvalues: StatModifiers (copy), u36 (copy)
            local v44 = not p41 and "_" or StatModifiers.ParamsTag(p41);

            return StatModifiers.Resolve(u36, nil, p40, v44);
        end;
    end;

    if not (p35 and p35.Type) then
        return 0;
    end;

    local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
    local Stat = BeeTypes:GetStat(p35.Type, "AttackPower");

    if Stat == 0 then
        return 0;
    end;

    local v45 = script_BeeMutations.CalculateStat(p35, Stat, "AttackPowerAdd");

    if p35.Type == "Buoyant" then
        local v46 = p38("BalloonBlessing") or 0;

        if v46 > 0 then
            v45 = v45 * (1 + 2 * v46);
        end;
    elseif p35.Type == "Digital" and u36 then
        local DigitalBeeConstants = require(game.ReplicatedStorage.DigitalBeeConstants);
        local DriveEnhancementCount = DigitalBeeConstants.GetDriveEnhancementCount(u36, "RedDrive");
        local math_min_ret = math.min(DriveEnhancementCount, DigitalBeeConstants.MAX_DRIVE_ENHANCEMENTS);
        v45 = v45 + DigitalBeeConstants.STAT_BONUS_VALUE_PER_DRIVE.RedDrive * math_min_ret;
    end;

    local v47 = u1._ApplyBeequipAdd(p35, v45, "AA");
    local v48 = p38("BeeAttack");

    if v48 then
        v47 = v47 + v48;
    end;

    local Stat2 = BeeTypes:GetStat(p35.Type, "ColorTag");
    local v49 = p38("BeeAttack", {
        Color = Stat2
    });

    if v49 then
        v47 = v47 + v49;
    end;

    local Stat3 = BeeTypes:GetStat(p35.Type, "Rarity");
    local v50 = p38("BeeAttack", {
        Rarity = Stat3
    });

    if v50 then
        v47 = v47 + v50;
    end;

    local v51 = p38("BeeAttack", {
        Type = p35.Type
    });

    if v51 then
        v47 = v47 + v51;
    end;

    if p35.Type == "Gummy" then
        local v52 = p38("GummyPower");

        if v52 ~= nil and v52 > 0 then
            v47 = v47 + v52 / 2 * 300;
        end;
    end;

    local v53 = u1.HasTrait(p35, "Gifted");

    if v53 then
        v47 = v47 * (1 + u1.GiftedBonuses.Attack);
    end;

    local v54 = script_BeeMutations.CalculateStat(p35, v47, "AttackPowerMul");
    local v55 = u1._ApplyBeequipMul(p35, v54, "AM") * BeeTypes:GetStat(p35.Type, "AttackMultiplier");

    if not p39 then
        local v56 = p38("BeeAttackMultiplier");

        if v56 then
            v55 = v55 * v56;
        end;

        local v57 = p38("BeeAttackMultiplier", {
            Color = Stat2
        });

        if v57 then
            v55 = v55 * v57;
        end;

        local v58 = p38("BeeAttackMultiplier", {
            Rarity = Stat3
        });

        if v58 then
            v55 = v55 * v58;
        end;

        local v59;

        if v53 then
            v59 = p38("BeeAttackMultiplier", {
                Tag = "Gifted"
            });
        else
            v59 = p38("BeeAttackMultiplier", {
                Tag = "Ungifted"
            });
        end;

        v55 = v55 * (v59 or 1);
    end;

    local v60, v61;

    if p37 then
        v55, v60, v61 = u1.RollCrit(p35, v55, u36, p38, true);
    else
        v60 = false;
        v61 = false;
    end;

    return v55, v60, v61;
end;

function u1.GetConversionRate(p62, u63, p64, p65, p66) -- Line: 479
    -- upvalues: script_BeeMutations (copy), u1 (copy)
    if not p64 then
        local StatModifiers = require(game.ReplicatedStorage.StatModifiers);

        p64 = function(p67, p68, p69, p70) -- Line: 225
            -- upvalues: StatModifiers (copy), u63 (copy)
            local v71 = not p68 and "_" or StatModifiers.ParamsTag(p68);

            return StatModifiers.Resolve(u63, nil, p67, v71);
        end;
    end;

    local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
    local Stat = BeeTypes:GetStat(p62.Type, "HoneyProductionAmount");

    if not Stat then
        print("no HoneyProductionAmount for " .. p62.Type);
    end;

    local v72 = script_BeeMutations.HasMutation(p62);

    if v72 then
        Stat = script_BeeMutations.CalculateStat(p62, Stat, "BaseConversionRate");
    end;

    local v73 = u1._ApplyBeequipAdd(p62, Stat, "CA");

    if p65 then
        v73 = u1._ApplyBeequipAdd(p62, v73, "CAHA");
    end;

    if p62.Type == "Tabby" then
        local v74 = p64("TabbyPower");

        if v74 ~= nil then
            v73 = v73 * v74;
        end;
    elseif p62.Type == "Digital" and u63 then
        local DigitalBeeConstants = require(game.ReplicatedStorage.DigitalBeeConstants);
        local DriveEnhancementCount = DigitalBeeConstants.GetDriveEnhancementCount(u63, "BlueDrive");
        local math_min_ret = math.min(DriveEnhancementCount, DigitalBeeConstants.MAX_DRIVE_ENHANCEMENTS);
        v73 = v73 + DigitalBeeConstants.STAT_BONUS_VALUE_PER_DRIVE.BlueDrive * math_min_ret;
    end;

    local v75 = p64("BaseConversionRate");

    if v75 then
        v73 = v73 + v75;
    end;

    if u1.HasTrait(p62, "Gifted") then
        v73 = v73 * (1 + u1.GiftedBonuses.Conversion);
    end;

    local v76 = p64("BaseProductionRate") or 1;

    if v76 then
        v73 = v73 * v76;
    end;

    local v77 = u1._ApplyBeequipMul(p62, v73, "CM");

    if p65 then
        v77 = u1._ApplyBeequipMul(p62, v77, "CAHM");
        local v78 = p64("ConversionAtHive");

        if v78 then
            v77 = v77 * v78;
        end;
    end;

    if p66 then
        local Stat2 = BeeTypes:GetStat(p62.Type, "BalloonConvertMul");

        if Stat2 > 1 then
            v77 = v77 * Stat2;
        end;
    end;

    if v72 then
        local v79 = p64("BaseProductionRate", {
            Tag = "Mutated Bee"
        });

        if v79 then
            v77 = v77 * v79;
        end;

        v77 = script_BeeMutations.CalculateStat(p62, v77, "ConversionRateMultiplier");
    end;

    local Stat2 = BeeTypes:GetStat(p62.Type, "ColorType");
    local v80 = p64("BaseProductionRate", {
        Color = Stat2 == "None" and "Colorless" or Stat2
    });

    if v80 and v80 > 1 then
        v77 = v77 * v80;
    end;

    return math.floor(v77 + v77 * ((p62.Lvl - 1) * u1.BonusesPerLevel.Conversion) + 0.5);
end;

u1.GetConvertAmount = u1.GetConversionRate;

function u1.GetConversionSpeed(p81, u82, p83) -- Line: 614
    if not p83 then
        local StatModifiers = require(game.ReplicatedStorage.StatModifiers);

        p83 = function(p84, p85, p86, p87) -- Line: 225
            -- upvalues: StatModifiers (copy), u82 (copy)
            local v88 = not p85 and "_" or StatModifiers.ParamsTag(p85);

            return StatModifiers.Resolve(u82, nil, p84, v88);
        end;
    end;

    local Stat = require(game.ReplicatedStorage.BeeTypes):GetStat(p81.Type, "HoneyProductionTime");
    local v89 = p83("HoneymakingSpeed");

    if v89 ~= nil then
        Stat = Stat / v89;
    end;

    return Stat;
end;

function u1.GetGatherAmounts(p90, u91, p92, p93) -- Line: 634
    -- upvalues: script_BeeMutations (copy), u1 (copy)
    if not p92 then
        local StatModifiers = require(game.ReplicatedStorage.StatModifiers);

        p92 = function(p94, p95, p96, p97) -- Line: 225
            -- upvalues: StatModifiers (copy), u91 (copy)
            local v98 = not p95 and "_" or StatModifiers.ParamsTag(p95);

            return StatModifiers.Resolve(u91, nil, p94, v98);
        end;
    end;

    local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
    local Stat = BeeTypes:GetStat(p90.Type, "GatherPowers");
    local Stat2 = BeeTypes:GetStat(p90.Type, "GatherMultipliers");
    local v99 = {};

    for i, v in pairs(Stat) do
        v99[i] = v;
    end;

    local v100 = script_BeeMutations.CalculateStat(p90, 0, "GatherAmountAdd");

    if v100 > 0 then
        for i, v in pairs(v99) do
            v99[i] = v + v100;
        end;
    end;

    local v101 = u1._ApplyBeequipAdd(p90, 0, "GA");

    if v101 > 0 then
        for i, v in pairs(v99) do
            local v102 = u1._ApplyBeequipAdd(p90, 0, "G" .. string.sub(i, 1, 1) .. "A") * Stat2[i];
            v99[i] = math.floor(v + v101 + v102 + 0.5);
        end;
    end;

    local v103 = 1 * script_BeeMutations.CalculateStat(p90, 1, "GatherAmountMul");
    local v104 = u1._ApplyBeequipMul(p90, v103, "GM") + (p90.Lvl - 1) * u1.BonusesPerLevel.Gather;

    if u1.HasTrait(p90, "Gifted") then
        v104 = v104 * (1 + u1.GiftedBonuses.Gather);
    end;

    if p90.Type == "Tabby" then
        local v105 = p92("TabbyPower");

        if v105 ~= nil then
            v104 = v104 * v105;
        end;
    elseif p90.Type == "Gummy" then
        local v106 = p92("GummyPower");

        if v106 ~= nil and v106 > 0 then
            v104 = v104 * v106 * 7.5;
        end;
    elseif p90.Type == "Digital" and u91 then
        local DigitalBeeConstants = require(game.ReplicatedStorage.DigitalBeeConstants);
        local DriveEnhancementCount = DigitalBeeConstants.GetDriveEnhancementCount(u91, "WhiteDrive");
        local math_min_ret = math.min(DriveEnhancementCount, DigitalBeeConstants.MAX_DRIVE_ENHANCEMENTS);
        local v107 = DigitalBeeConstants.STAT_BONUS_VALUE_PER_DRIVE.WhiteDrive * math_min_ret;

        for i, v in pairs(v99) do
            v99[i] = v + v107;
        end;
    end;

    if p93 then
        local v108 = p92("PollenBonus", {
            Tag = "Bee Gather"
        });

        if v108 ~= nil then
            v104 = v104 * v108;
        end;
    end;

    return v99, {
        White = u1._ApplyBeequipMul(p90, v104, "GWM"),
        Blue = u1._ApplyBeequipMul(p90, v104, "GBM"),
        Red = u1._ApplyBeequipMul(p90, v104, "GRM")
    };
end;

function u1.GetGatherSpeed(p109, u110, p111) -- Line: 745
    if not p111 then
        local StatModifiers = require(game.ReplicatedStorage.StatModifiers);

        p111 = function(p112, p113, p114, p115) -- Line: 225
            -- upvalues: StatModifiers (copy), u110 (copy)
            local v116 = not p113 and "_" or StatModifiers.ParamsTag(p113);

            return StatModifiers.Resolve(u110, nil, p112, v116);
        end;
    end;

    local Stat = require(game.ReplicatedStorage.BeeTypes):GetStat(p109.Type, "GatherTime");

    if p109.Type == "Gummy" then
        local v117 = p111("GummyPower");

        if v117 ~= nil and v117 > 0 then
            return 0;
        end;
    elseif p109.Type == "Spicy" then
        local v118 = p111("FlameHeat");

        if v118 and v118 > 0 then
            Stat = Stat * (1 - v118);
        end;
    end;

    return Stat;
end;

function u1.GetMaxEnergy(p119, u120, p121) -- Line: 772
    -- upvalues: u1 (copy), script_BeeMutations (copy)
    if not p121 then
        local StatModifiers = require(game.ReplicatedStorage.StatModifiers);

        p121 = function(p122, p123, p124, p125) -- Line: 225
            -- upvalues: StatModifiers (copy), u120 (copy)
            local v126 = not p123 and "_" or StatModifiers.ParamsTag(p123);

            return StatModifiers.Resolve(u120, nil, p122, v126);
        end;
    end;

    local Stat = require(game.ReplicatedStorage.BeeTypes):GetStat(p119.Type, "MaxEnergy");
    local v127 = u1._ApplyBeequipAdd(p119, Stat, "EA");
    local v128 = u1._ApplyBeequipMul(p119, v127, "EM");
    local v129 = script_BeeMutations.CalculateStat(p119, v128, "MaxEnergy") * (1 + (p119.Lvl - 1) * u1.BonusesPerLevel.Energy);
    local v130 = p121("MaxBeeEnergy");

    if v130 then
        v129 = v129 * v130;
    end;

    return math.floor(v129 + 0.5);
end;

function u1.GetMovespeed(p131, u132, p133) -- Line: 808
    -- upvalues: script_BeeMutations (copy), u1 (copy)
    if not p133 then
        local StatModifiers = require(game.ReplicatedStorage.StatModifiers);

        p133 = function(p134, p135, p136, p137) -- Line: 225
            -- upvalues: StatModifiers (copy), u132 (copy)
            local v138 = not p135 and "_" or StatModifiers.ParamsTag(p135);

            return StatModifiers.Resolve(u132, nil, p134, v138);
        end;
    end;

    local Stat = require(game.ReplicatedStorage.BeeTypes):GetStat(p131.Type, "Movespeed");

    if p131.Type == "Digital" then
        local GetDriveEnhancementCount = require(game.ReplicatedStorage.DigitalBeeConstants).GetDriveEnhancementCount;

        if GetDriveEnhancementCount(u132, "GlitchedDrive") + GetDriveEnhancementCount(u132, "RedDrive") + GetDriveEnhancementCount(u132, "BlueDrive") + GetDriveEnhancementCount(u132, "WhiteDrive") >= 2000 then
            Stat = Stat + 10;
        end;
    end;

    local v139 = script_BeeMutations.CalculateStat(p131, Stat, "Movespeed");
    local v140 = u1._ApplyBeequipAdd(p131, v139, "MA") * (1 + (p131.Lvl - 1) * u1.BonusesPerLevel.Movespeed);
    local v141 = p133("BeeMovespeedMultiplier");

    if v141 then
        v140 = v140 * v141;
    end;

    local v142 = p133("BeeMovespeedMultiplier", {
        Type = p131.Type
    });

    if v142 then
        v140 = v140 * v142;
    end;

    local v143 = u1._ApplyBeequipMul(p131, v140, "MM");

    if p131.Type == "Gummy" then
        local v144 = p133("GummyPower");

        if v144 ~= nil and v144 > 0 then
            v143 = v143 * v144;
        end;
    elseif p131.Type == "Spicy" then
        local v145 = p133("FlameHeat");

        if v145 and v145 > 0 then
            v143 = v143 * (1 + v145);
        end;
    end;

    return v143 < 0 and 0 or v143;
end;

function u1.GetCriticalChance(p146, u147, p148) -- Line: 878
    -- upvalues: script_BeeMutations (copy), u1 (copy)
    if not p148 then
        local StatModifiers = require(game.ReplicatedStorage.StatModifiers);

        p148 = function(p149, p150, p151, p152) -- Line: 225
            -- upvalues: StatModifiers (copy), u147 (copy)
            local v153 = not p150 and "_" or StatModifiers.ParamsTag(p150);

            return StatModifiers.Resolve(u147, nil, p149, v153);
        end;
    end;

    local _, v154, v155 = p148("CriticalChance", nil, true, true);
    local v156 = (v154 or 0) + (require(game.ReplicatedStorage.BeeTypes):GetStat(p146.Type, "CriticalChance") or 0);
    local v157 = script_BeeMutations.CalculateStat(p146, v156, "CriticalChance");

    return u1._ApplyBeequipAdd(p146, v157, "CRC") * (v155 or 1);
end;

function u1.GetSuperCritChance(p158, u159, p160) -- Line: 903
    -- upvalues: u1 (copy)
    if not p160 then
        local StatModifiers = require(game.ReplicatedStorage.StatModifiers);

        p160 = function(p161, p162, p163, p164) -- Line: 225
            -- upvalues: StatModifiers (copy), u159 (copy)
            local v165 = not p162 and "_" or StatModifiers.ParamsTag(p162);

            return StatModifiers.Resolve(u159, nil, p161, v165);
        end;
    end;

    local _, v166, v167 = p160("SuperCritChance", nil, true, true);
    local v168 = (v166 or 0) + (require(game.ReplicatedStorage.BeeTypes):GetStat(p158.Type, "SuperCritChance") or 0);

    return u1._ApplyBeequipAdd(p158, v168, "SCC") * (v167 or 1);
end;

function u1.GetCriticalPower(p169, u170, p171) -- Line: 926
    -- upvalues: u1 (copy)
    if not p171 then
        local StatModifiers = require(game.ReplicatedStorage.StatModifiers);

        p171 = function(p172, p173, p174, p175) -- Line: 225
            -- upvalues: StatModifiers (copy), u170 (copy)
            local v176 = not p173 and "_" or StatModifiers.ParamsTag(p173);

            return StatModifiers.Resolve(u170, nil, p172, v176);
        end;
    end;

    local _, v177, v178 = p171("CriticalPower", nil, true, true);

    return u1._ApplyBeequipAdd(p169, v177 or 1, "CRP") * (v178 or 1);
end;

function u1.GetSuperCritPower(p179, u180, p181) -- Line: 952
    -- upvalues: u1 (copy)
    if not p181 then
        local StatModifiers = require(game.ReplicatedStorage.StatModifiers);

        p181 = function(p182, p183, p184, p185) -- Line: 225
            -- upvalues: StatModifiers (copy), u180 (copy)
            local v186 = not p183 and "_" or StatModifiers.ParamsTag(p183);

            return StatModifiers.Resolve(u180, nil, p182, v186);
        end;
    end;

    local _, v187, v188 = p181("SuperCritPower", nil, true, true);

    return (u1._ApplyBeequipAdd(p179, v187, "SCP") or 1) * (v188 or 1);
end;

function u1.GetCooldownReduction(p189, u190, p191) -- Line: 971
    -- upvalues: u1 (copy), script_BeeMutations (copy)
    if not p191 then
        local StatModifiers = require(game.ReplicatedStorage.StatModifiers);

        p191 = function(p192, p193, p194, p195) -- Line: 225
            -- upvalues: StatModifiers (copy), u190 (copy)
            local v196 = not p193 and "_" or StatModifiers.ParamsTag(p193);

            return StatModifiers.Resolve(u190, nil, p192, v196);
        end;
    end;

    local v197 = p191("BeeAbilityRate") or 0;
    local Stat = require(game.ReplicatedStorage.BeeTypes):GetStat(p189.Type, "Rarity");

    if Stat then
        local v198 = p191("BeeAbilityRate", {
            Rarity = Stat
        });

        if v198 then
            v197 = v197 + v198;
        end;
    end;

    local v199 = 1 + v197;

    if p189.Type == "Digital" and u190 then
        local DigitalBeeConstants = require(game.ReplicatedStorage.DigitalBeeConstants);
        local DriveEnhancementCount = DigitalBeeConstants.GetDriveEnhancementCount(u190, "GlitchedDrive");
        local math_min_ret = math.min(DriveEnhancementCount, DigitalBeeConstants.MAX_DRIVE_ENHANCEMENTS);
        v199 = v199 + DigitalBeeConstants.STAT_BONUS_VALUE_PER_DRIVE.GlitchedDrive * math_min_ret;
    end;

    local v200 = u1._ApplyBeequipMul(p189, v199, "AR");
    local v201 = script_BeeMutations.CalculateStat(p189, v200, "AbilityRate") - 1;

    return math.clamp(v201, 0, 1);
end;

function u1.GetGatherBubbleChance(p202, p203, p204) -- Line: 1015
    -- upvalues: u1 (copy)
    local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
    local Stat = BeeTypes:GetStat(p202.Type, "GatherBubbleChance");
    local v205 = u1._ApplyBeequipAdd(p202, Stat, "BUC");

    if u1.HasTrait(p202, "Gifted") then
        v205 = v205 + (BeeTypes:GetGiftedStat(p202.Type, "GatherBubbleChance") or 0);
    end;

    return v205;
end;

function u1.GetGatherFlameSpireChance(p206, p207, p208) -- Line: 1035
    -- upvalues: u1 (copy)
    local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
    local v209 = BeeTypes:GetStat(p206.Type, "GatherFlameSpireChance") or 0;
    local v210 = u1._ApplyBeequipAdd(p206, v209, "FLC");
    local v211 = u1.HasTrait(p206, "Gifted");

    if v211 then
        v210 = v210 + (BeeTypes:GetGiftedStat(p206.Type, "GatherFlameSpireChance") or 0);
    end;

    return v210, v211;
end;

function u1.GetGatherPollinateChance(p212, p213, p214) -- Line: 1060
    -- upvalues: u1 (copy)
    local v215 = require(game.ReplicatedStorage.BeeTypes):GetStat(p212.Type, "GatherPollinateChance") or 0;
    local v216 = u1._ApplyBeequipAdd(p212, v215, "GPC");

    if v216 > 0 then
        v216 = v216 + (p212.Lvl - 1) * 0.01;
    end;

    return v216;
end;

function u1.GetAbilityPollenMultiplier(p217) -- Line: 1085
    -- upvalues: u1 (copy)
    return u1._ApplyBeequipMul(p217, 1, "ABP");
end;

function u1.GetMarkDurationMultiplier(p218) -- Line: 1100
    -- upvalues: u1 (copy)
    return u1._ApplyBeequipMul(p218, 1, "MD");
end;

function u1.GetPlanterGrowthMultiplier(p219) -- Line: 1113
    return require(game.ReplicatedStorage.BeeTypes):GetStat(p219.Type, "PlanterGrowthMultiplier") or 1;
end;

function u1.GetPlanterNectarMultiplier(p220) -- Line: 1126
    return require(game.ReplicatedStorage.BeeTypes):GetStat(p220.Type, "PlanterNectarMultiplier") or 1;
end;

function u1.GetPlanterVisitMultiplier(p221) -- Line: 1141
    return require(game.ReplicatedStorage.BeeTypes):GetStat(p221.Type, "PlanterVisitMultiplier") or 1;
end;

function u1.GetInstantConversion(p222) -- Line: 1156
    -- upvalues: u1 (copy), script_BeeMutations (copy)
    local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
    local v223 = BeeTypes:GetStat(p222.Type, "InstantConversion") or 0;

    if u1.HasTrait(p222, "Gifted") then
        v223 = v223 + (BeeTypes:GetGiftedStat(p222.Type, "InstantConversion") or 0);
    end;

    local v224 = script_BeeMutations.CalculateStat(p222, v223, "InstantConversion");

    return u1._ApplyBeequipAdd(p222, v224, "IC");
end;

function u1.GetMutations(p225) -- Line: 1188
    return require(script.BeeMutations).GetMutations(p225);
end;

function u1.GetTags(p226) -- Line: 1207
    -- upvalues: u1 (copy)
    local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
    local Tags = BeeTypes.GetTags(p226.Type);

    if u1.HasTrait(p226, "Gifted") then
        table.insert(Tags, "Gifted Bee");
    else
        table.insert(Tags, "Ungifted Bee");
    end;

    if p226.Summon then
        local v227 = "Summoned " .. BeeTypes:Get(p226.Type).Rarity .. " Bee";
        table.insert(Tags, v227);
    end;

    return Tags;
end;

function u1.GetBeequips(p228) -- Line: 1238
    return not p228.Equips and {} or p228.Equips;
end;

function u1.GetBeequip(p229) -- Line: 1248
    if not p229.Equips then
        return nil;
    end;

    if #p229.Equips <= 0 then
        return nil;
    end;

    return require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(p229.Equips[1]);
end;

function u1.GetTypeDef(p230) -- Line: 1269
    if not p230 then
        return nil;
    end;

    local Type = p230.Type;

    return require(game.ReplicatedStorage.BeeTypes):Get(Type);
end;

return u1;