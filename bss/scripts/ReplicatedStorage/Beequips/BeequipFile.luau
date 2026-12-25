-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local script_Parent = require(script.Parent);
local BeequipTypes = require(script.Parent.BeequipTypes);
local RQValue = require(game.ReplicatedStorage.RQValue);
local Random_new_ret = Random.new();

function u1.new(p2, p3, p4) -- Line: 36
    -- upvalues: BeequipTypes (copy), u1 (copy)
    if not BeequipTypes.Get(p2) then
        warn("there is no beequip type named " .. tostring(p2));

        return nil;
    end;

    if type(p3) == "table" then
        if p3[4] then
            p3 = require(game.ReplicatedStorage.RandomBias)(unpack(p3));
        else
            local math_random_ret = math.random();

            if p3[3] then
                math_random_ret = math.pow(math_random_ret, p3[3]);
            end;

            p3 = (p3[2] - p3[1]) * math_random_ret + p3[1];
        end;
    end;

    local v5 = {
        S = nil,
        OS = nil,
        UC = nil,
        RC = nil,
        W = nil,
        TC = nil,
        T = p2,
        Q = p3 or math.random(),
        IDs = { 0, 0, 0, 0 }
    };
    setmetatable(v5, u1);
    v5:SetCreationTime(os.time());
    v5:GenerateSeed();
    v5:GenerateRandomID();

    if p4 then
        v5:AssignCreator(p4);
    end;

    return v5;
end;

function u1.NewEmpty() -- Line: 122
    -- upvalues: u1 (copy)
    local v6 = {
        T = nil,
        Q = nil,
        S = nil,
        W = nil,
        IT = nil,
        IDs = { 0, 0, 0, 0 }
    };
    setmetatable(v6, u1);

    return v6;
end;

function u1.FromData(p7) -- Line: 158
    -- upvalues: u1 (copy)
    setmetatable(p7, u1);

    return p7;
end;

function u1.SetUserID(p8, p9) -- Line: 167
    p8.IDs[1] = p9;
end;

function u1.GetUserID(p10) -- Line: 171
    return p10.IDs[1];
end;

function u1.SetCreationID(p11, p12) -- Line: 175
    p11.IDs[2] = p12;
end;

function u1.GetCreationID(p13, p14) -- Line: 180
    return p13.IDs[2];
end;

function u1.SetRandomID(p15, p16) -- Line: 185
    p15.IDs[3] = p16;
end;

function u1.GetRandomID(p17) -- Line: 190
    return p17.IDs[3];
end;

function u1.SetSeed(p18, p19) -- Line: 195
    p18.S = p19;
end;

function u1.GetSeed(p20) -- Line: 200
    if not p20.S then
        warn("beequip file did not have a seed,assigning random one");
        p20:GenerateSeed();
    end;

    return p20.S;
end;

function u1.SetOriginalSeed(p21, p22) -- Line: 209
    if p21.OS ~= nil then
        return;
    end;

    p21.OS = p22;
end;

function u1.GetOriginalSeed(p23) -- Line: 215
    return p23.OS or p23.S;
end;

function u1.GetWaxHistory(p24) -- Line: 220
    return p24.W;
end;

function u1.SetWaxHistory(p25, p26) -- Line: 224
    p25.W = p26;
end;

function u1.GetWaxUseCount(p27) -- Line: 228
    local WaxHistory = p27:GetWaxHistory();

    return WaxHistory and #WaxHistory or 0;
end;

function u1.SetCreationTime(p28, p29) -- Line: 236
    p28.IDs[4] = p29;
end;

function u1.GetCreationTime(p30) -- Line: 242
    return p30.IDs[4];
end;

function u1.GetInboxTime(p31) -- Line: 247
    if p31.IT == nil then
        return p31:GetCreationTime();
    end;

    return p31.IT;
end;

function u1.SetInboxTime(p32, p33) -- Line: 254
    p32.IT = p33;
end;

function u1.GenerateRandomID(p34) -- Line: 258
    -- upvalues: Random_new_ret (copy)
    p34:SetRandomID(Random_new_ret:NextInteger(1, 9007199254740991));
end;

function u1.GenerateSeed(p35) -- Line: 265
    -- upvalues: Random_new_ret (copy)
    local v36 = Random_new_ret:NextInteger(1, 2199023255551);
    p35:SetSeed(v36);

    return v36;
end;

function u1.AssignCreator(p37, p38) -- Line: 272
    return require(game.ServerStorage.BeequipManager).AssignBeequipFileCreator(p37, p38);
end;

function u1.GetQuality(p39) -- Line: 280
    return p39.Q;
end;

function u1.GetType(p40) -- Line: 285
    return p40.T;
end;

function u1.GetTypeDef(p41) -- Line: 289
    -- upvalues: BeequipTypes (copy)
    return BeequipTypes.Get(p41.T);
end;

function u1.GetEligableBeeTypes(p42) -- Line: 294
    return p42:GetTypeDef():GetEligableBeeTypes();
end;

function u1.GetTotalUpgradeCount(p43) -- Line: 300
    return p43.UC or 0;
end;

function u1.IncrementTotalUpgradeCount(p44) -- Line: 306
    p44.UC = p44:GetTotalUpgradeCount() + 1;
end;

function u1.GetTurpentineUpgradeCount(p45) -- Line: 311
    return p45.RC or 0;
end;

function u1.RegisterTurpentineUpgradeCount(p46) -- Line: 316
    p46.RC = p46:GetTotalUpgradeCount();
end;

function u1.GetTradeCount(p47) -- Line: 320
    return p47.TC or 0;
end;

function u1.SetTradeCount(p48, p49) -- Line: 324
    p48.TC = p49;
end;

local function _appendTagParams(p50, p51) -- Line: 330
    local v52 = p50 .. "|P:";

    for i, v in pairs(p51) do
        v52 = v52 .. i .. ":" .. tostring(v) .. "|";
    end;

    return v52;
end;

local function _ugDefToTag(p53) -- Line: 338
    local v54 = nil;

    if p53.BeeStat then
        v54 = "B:" .. p53.BeeStat;
    elseif p53.HiveBonusStat then
        v54 = ("H:" .. p53.HiveBonusStat) .. "|O:" .. (p53.Op or "Add");
    elseif p53.BeeAbility then
        v54 = "A:" .. p53.BeeAbility;
    elseif p53.BeeAbilityPool then
        local v55 = "";

        for _, v in ipairs(p53.BeeAbilityPool) do
            v55 = v55 .. v[1] .. "/";
        end;

        v54 = "AP:" .. v55;
    end;

    if p53.Params then
        v54 = v54 .. "|P:";

        for i, v in pairs(p53.Params) do
            v54 = v54 .. i .. ":" .. tostring(v) .. "|";
        end;
    end;

    return v54;
end;

local function _beeStatModToTag(p56) -- Line: 380
    local v57 = "B:" .. p56.Stat;

    if p56.Params then
        v57 = v57 .. "|P:";

        for i, v in pairs(p56.Params) do
            v57 = v57 .. i .. ":" .. tostring(v) .. "|";
        end;
    end;

    return v57;
end;

local function _hiveBonusModToTag(p58) -- Line: 391
    local v59 = ("H:" .. p58.Type) .. "|O:" .. p58.Op;

    if p58.Params then
        v59 = v59 .. "|P:";

        for i, v in pairs(p58.Params) do
            v59 = v59 .. i .. ":" .. tostring(v) .. "|";
        end;
    end;

    return v59;
end;

function u1.GenerateModifiers(p60) -- Line: 403
    -- upvalues: RQValue (copy), _ugDefToTag (copy)
    local function debugPrint(p61) -- Line: 409
    end;

    local Seed = p60:GetSeed();
    local _ = "SEED: " .. tostring(Seed);
    local Random_new_ret2 = Random.new(Seed);

    local function u63() -- Line: 423
        -- upvalues: Random_new_ret2 (copy)
        local v62 = Random_new_ret2:NextNumber();
        local _ = " rng " .. 0 .. ": " .. tostring(v62);

        return v62;
    end;

    local TypeDef = p60:GetTypeDef();

    if TypeDef then
        local Modifiers = TypeDef.Modifiers;
        local OldRNG = TypeDef.OldRNG;
        local u64 = p60:GetQuality() or 0;
        local v65 = {};

        for _, v in ipairs(Modifiers) do
            local v66 = RQValue.Resolve(v, u64, u63, OldRNG);

            if v66 then
                table.insert(v65, {
                    Stat = v.Stat,
                    Value = v66
                });
            end;
        end;

        local v67 = nil;
        local HiveBonuses = TypeDef.HiveBonuses;

        if HiveBonuses then
            for _, v in ipairs(HiveBonuses) do
                local v68 = RQValue.Resolve(v, u64, u63, OldRNG);

                if v68 then
                    v67 = v67 or {};
                    table.insert(v67, {
                        Type = v.Type,
                        Op = v.Op,
                        Params = v.Params,
                        Value = v68
                    });
                end;
            end;
        end;

        local TurpentineUpgradeCount = p60:GetTurpentineUpgradeCount();

        while TurpentineUpgradeCount > 0 do
            local v69 = Random_new_ret2:NextNumber();
            local _ = " rng " .. 0 .. ": " .. tostring(v69);
            TurpentineUpgradeCount = TurpentineUpgradeCount - 1;
        end;

        local RandomPools = require(game.ReplicatedStorage.RandomPools);
        local u70 = {};
        local u71 = {};

        local function addAbility(p72, p73) -- Line: 504
            -- upvalues: u71 (copy), u70 (copy)
            if u71[p72] then
                return;
            end;

            u71[p72] = true;
            table.insert(u70, { p72, p73 });
        end;

        if TypeDef.Abilities then
            for _, v in ipairs(TypeDef.Abilities) do
                local v74;

                if v.NamePool then
                    v74 = RandomPools.SelectFromOrderedList(v.NamePool, u63);
                else
                    v74 = v.Name;
                end;

                if v74 then
                    if not u71[v74] then
                        u71[v74] = true;
                        table.insert(u70, { v74, false });
                    end;
                end;
            end;
        end;

        local Upgrades = TypeDef.Upgrades;

        if Upgrades then
            local WaxTypes = require(game.ReplicatedStorage.WaxTypes);
            local WaxHistory = p60:GetWaxHistory();

            if WaxHistory and #WaxHistory > 0 then
                local v75 = 0;

                for _, v in ipairs(WaxHistory) do
                    local _ = v[1];

                    if v[2] then
                        v75 = v75 + (WaxTypes.TypeByID[v[1]].Upgrades or 0);
                    end;
                end;

                if v75 > 0 then
                    local u76 = {};
                    local v77 = {};
                    local u78 = {};
                    local v79 = {};
                    local u80 = {};
                    local u81 = {};
                    local u82 = {};

                    for _, v in ipairs(Upgrades) do
                        local v83 = _ugDefToTag(v);

                        if not v83 then
                            print("nil table index for " .. TypeDef.Name);
                            print(v);
                        end;

                        v79[v] = v83;
                        u80[v83] = v;
                        u81[v83] = 0;
                        u82[v83] = 0;
                        table.insert(v77, v83);
                        local v84 = RQValue.Resolve(v.Chance, u64, u63, OldRNG) or 0;

                        if not v.CausticOnly then
                            table.insert(u76, { v83, v84 });
                        end;

                        table.insert(u78, { v83, v84 });
                    end;

                    local function rollUpgrade(p85) -- Line: 638
                        -- upvalues: u78 (copy), u76 (copy), RandomPools (copy), u63 (copy), u80 (copy), RQValue (ref), u64 (copy), OldRNG (copy), u82 (copy), u81 (copy)
                        local v86;

                        if p85 == "Caustic" or p85 == "Debug" then
                            v86 = u78;
                        else
                            v86 = u76;
                        end;

                        local v87 = RandomPools.SelectFromOrderedList(v86, u63);

                        if v87 then
                            local v88 = u80[v87];
                            local v89 = RQValue.Resolve(v88.Value, u64, u63, OldRNG);
                            local v90 = u82;
                            v90[v87] = v90[v87] + v89;
                            local v91 = (u81[v87] or 0) + 1;
                            u81[v87] = v91;

                            if v88.Max <= v91 then
                                local v92 = nil;

                                for i, v in ipairs(u76) do
                                    if v[1] == v87 then
                                        v92 = i;
                                        break;
                                    end;
                                end;

                                if v92 then
                                    table.remove(u76, v92);
                                end;

                                local v93 = nil;

                                for i, v in ipairs(u78) do
                                    if v[1] == v87 then
                                        v93 = i;
                                        break;
                                    end;
                                end;

                                if v93 then
                                    table.remove(u78, v93);
                                end;
                            end;
                        end;
                    end;

                    for _, v in ipairs(WaxHistory) do
                        local _ = v[1];

                        if v[2] then
                            local v94 = v[3];
                            local v95;

                            if v94 and v94 > 0 then
                                v95 = v;

                                while v94 > 0 do
                                    local v96 = Random_new_ret2:NextNumber();
                                    local _ = " rng " .. 0 .. ": " .. tostring(v96);
                                    v94 = v94 - 1;
                                end;
                            else
                                v95 = v;
                            end;

                            local v97 = WaxTypes.TypeByID[v95[1]];
                            local v98 = v97.Upgrades or 0;

                            while v98 > 0 do
                                rollUpgrade(v97.Name);
                                v98 = v98 - 1;
                            end;
                        end;
                    end;

                    local v99 = {};

                    for _, v in ipairs(v65) do
                        local v100 = "B:" .. v.Stat;
                        local v101;

                        if v.Params then
                            v100 = v100 .. "|P:";
                            v101 = v;

                            for i, v2 in pairs(v.Params) do
                                v100 = v100 .. i .. ":" .. tostring(v2) .. "|";
                            end;
                        else
                            v101 = v;
                        end;

                        v99[v100] = v101;
                    end;

                    if v67 then
                        for _, v in ipairs(v67) do
                            local v102 = ("H:" .. v.Type) .. "|O:" .. v.Op;
                            local v103;

                            if v.Params then
                                v102 = v102 .. "|P:";
                                v103 = v;

                                for i, v2 in pairs(v.Params) do
                                    v102 = v102 .. i .. ":" .. tostring(v2) .. "|";
                                end;
                            else
                                v103 = v;
                            end;

                            v99[v102] = v103;
                        end;
                    end;

                    for _, v in ipairs(v77) do
                        local v104 = u82[v] or 0;

                        if v104 > 0 then
                            local v105 = v99[v];

                            if v105 then
                                v105.UpgradeValue = v104;
                                v105.Value = v105.Value + v104;
                                v105.FromUpgrade = v104;
                            else
                                local v106 = u80[v];

                                if v106.BeeStat then
                                    local v107;

                                    if require(game.ReplicatedStorage.BeeStats.BeeStatMods).GetType(v106.BeeStat).Op == "Mul" then
                                        v107 = v104 + 1;
                                    else
                                        v107 = v104;
                                    end;

                                    table.insert(v65, {
                                        Stat = v106.BeeStat,
                                        Value = v107,
                                        FromUpgrade = v104
                                    });
                                elseif v106.HiveBonusStat then
                                    local v108 = {
                                        Type = v106.HiveBonusStat,
                                        Op = v106.Op,
                                        Params = v106.Params,
                                        Value = v104,
                                        FromUpgrade = v104
                                    };

                                    if v67 then
                                        table.insert(v67, v108);
                                    else
                                        v67 = { v108 };
                                    end;
                                elseif v106.BeeAbility then
                                    local BeeAbility = v106.BeeAbility;

                                    if not u71[BeeAbility] then
                                        u71[BeeAbility] = true;
                                        table.insert(u70, { BeeAbility, true });
                                    end;
                                elseif v106.BeeAbilityPool then
                                    local v109 = RandomPools.SelectFromOrderedList(v106.BeeAbilityPool, u63);

                                    if v109 then
                                        if not u71[v109] then
                                            u71[v109] = true;
                                            table.insert(u70, { v109, true });
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        return v65, v67, u70;
    end;

    warn("invalid beequip", p60);
end;

function u1.CloneIDs(p110) -- Line: 875
    local IDs = p110.IDs;

    return {
        IDs[1],
        IDs[2],
        IDs[3],
        IDs[4]
    };
end;

function u1.Clone(p111) -- Line: 882
    -- upvalues: u1 (copy)
    local v112 = require(game.ReplicatedStorage.DeepCopy)(p111);

    return u1.FromData(v112);
end;

function u1.Equals(p113, p114) -- Line: 888
    if not p114 then
        return false;
    end;

    if p113 == p114 then
        return true;
    end;

    local IDs = p114.IDs;

    if not IDs then
        return false;
    end;

    for i, v in ipairs(p113.IDs) do
        if v ~= IDs[i] then
            return false;
        end;
    end;

    return true;
end;

function u1.ToUniqueTag(p115) -- Line: 909
    local v116 = "";

    for _, v in ipairs(p115.IDs) do
        v116 = v116 .. "_" .. tostring(v);
    end;

    return v116;
end;

u1.GetIDString = u1.ToUniqueTag;

function u1.GetDisplayName(p117) -- Line: 920
    local TypeDef = p117:GetTypeDef();

    if not TypeDef then
        print("no type def ??? type " .. tostring(p117.T));
    end;

    return TypeDef.DisplayName;
end;

function u1.GetDupeFlag(p118) -- Line: 929
    return p118.DF ~= nil;
end;

function u1.SetDupeFlag(p119: table, p120: boolean) -- Line: 934
    if p120 then
        p119.DF = 1;

        return;
    end;

    p119.DF = nil;
end;

function u1.GetValidatedFlag(p121) -- Line: 942
    return p121.VF ~= nil;
end;

function u1.SetValidatedFlag(p122: table, p123: boolean) -- Line: 946
    if p123 then
        p122.VF = 1;

        return;
    end;

    p122.VF = nil;
end;

function u1.BeeFileMeetsReqs(p124, p125) -- Line: 960
    local TypeDef = p124:GetTypeDef();

    if not TypeDef then
        return false;
    end;

    local v126, v127 = TypeDef:CheckReqs(p125);

    return v126, v127;
end;

function u1.GetIndexInBeeFile(p128, p129) -- Line: 978
    if not p129.Equips then
        return nil;
    end;

    for i, v in ipairs(p129.Equips) do
        if p128:Equals(v) then
            return i;
        end;
    end;

    return nil;
end;

function u1.IsEquippedToBeeFile(p130, p131) -- Line: 998
    return p130:GetIndexInBeeFile(p131) ~= nil;
end;

local function dynamicBeeResolve(p132) -- Line: 1010
    if require(game.ReplicatedStorage.IsServer) then
        local BeeManager = require(game.ServerStorage.BeeManager);
        local v133 = BeeManager:BeeByFile(p132);
        local v134;

        if v133 then
            BeeManager:RefreshByFile(p132);
            v134 = v133.Owner;
        else
            local BeeStatsManager = require(game.ServerStorage.BeeStatsManager);
            BeeStatsManager.UpdateBeeAppearance(p132);
            v134 = BeeStatsManager.FileToOwner(p132);
        end;

        if v134 then
            require(game.ServerStorage.BeequipManager.BeequipHiveBonuses).Update(v134);
        end;
    else
        require(game.ReplicatedStorage.Beequips.BeequipHiveView).Update(true, false);
        require(game.ReplicatedStorage.Gui.BeeInspector).UpdateStatBoxToActiveSlot();
    end;
end;

function u1.Equip(p135, p136, p137, p138) -- Line: 1069
    -- upvalues: dynamicBeeResolve (copy)
    if not (p138 or p135:CanEquipToBee(p136)) then
        return false;
    end;

    if p136.Equips then
        table.insert(p136.Equips, p135);
    else
        p136.Equips = { p135 };
    end;

    if not p137 then
        require(script.Parent).ResolveBeeFileStatMods(p136);
        dynamicBeeResolve(p136);
    end;

    return true;
end;

function u1.CanEquipToBee(p139, p140) -- Line: 1106
    if not p139:BeeFileMeetsReqs(p140) then
        return false, "The bee does not meet the equip requirements";
    end;

    if not p140.Equips then
        return true;
    end;

    if not require(script.Parent).BeeFileHasSpace(p140) then
        return false, "The bee already has a Beequip";
    end;

    if p139:GetIndexInBeeFile(p140) then
        return false, "This Beequip is already equipped";
    end;

    return true;
end;

function u1.GetAbilitiesForBee(p141, p142) -- Line: 1136
    local TypeDef = p141:GetTypeDef();

    if not TypeDef:CheckReqs(p142) then
        return nil;
    end;

    local AbilitiesForBee = TypeDef:GetAbilitiesForBee(p142);
    local _, _, v143 = p141:GenerateModifiers();

    if AbilitiesForBee then
        for _, v in ipairs(AbilitiesForBee) do
            table.insert(v143, v);
        end;
    end;

    if #v143 <= 0 then
        v143 = nil;
    end;

    return v143;
end;

function u1.Unequip(p144, p145, p146, p147) -- Line: 1162
    -- upvalues: dynamicBeeResolve (copy)
    local v148 = p147 or p144:GetIndexInBeeFile(p145);

    if not v148 then
        return false;
    end;

    table.remove(p145.Equips, v148);

    if not p146 then
        require(script.Parent).ResolveBeeFileStatMods(p145);
        dynamicBeeResolve(p145);
    end;

    return true;
end;

function u1.LocationInPlayerStats(p149, p150, p151) -- Line: 1201
    -- upvalues: script_Parent (copy)
    local Beequips = p150.Beequips;
    local BeequipCaseEntry = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);

    for i, v in ipairs(Beequips.Case) do
        if BeequipCaseEntry.FromData(v):BeequipEquals(p149) then
            return true, "Case", i;
        end;
    end;

    if p151 then
        return false;
    end;

    for _, v in ipairs(script_Parent.STORAGE_ARRAY_NAMES) do
        local v152 = v;

        for i, v2 in ipairs(Beequips[v]) do
            if p149:Equals(v2) then
                return true, v152, i;
            end;
        end;
    end;

    return false;
end;

function u1.ToCaseEntry(p153, p154) -- Line: 1232
    local v155, v156, v157 = p153:LocationInPlayerStats(p154, true);

    if v155 and v156 == "Case" then
        return p154.Beequips.Case[v157], v157;
    end;

    return nil;
end;

function u1.GiveToPlayerStats(p158, p159) -- Line: 1244
    -- upvalues: script_Parent (copy)
    return script_Parent.GiveBeequipToPlayerStats(p159, p158);
end;

local function getClientStats() -- Line: 1258
    return require(game.ReplicatedStorage.ClientStatCache):Get();
end;

function u1.ToClientCaseEntry(p160) -- Line: 1263
    local v161 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if v161 then
        return p160:ToCaseEntry(v161);
    end;

    return nil;
end;

function u1.ClientIsEquipped(p162) -- Line: 1269
    local v163 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v163 then
        return false;
    end;

    local v164 = p162:ToCaseEntry(v163);

    if v164 then
        return v164:IsEquipped();
    end;

    return false;
end;

u1.MAX_WAXES = 5;

function u1.CanApplyWaxes(p165, p166) -- Line: 1317
    -- upvalues: u1 (copy)
    local WaxHistory = p165:GetWaxHistory();

    if not WaxHistory then
        return true;
    end;

    if #WaxHistory >= u1.MAX_WAXES then
        return false, "This Beequip already has " .. u1.MAX_WAXES .. " Waxes", true, false;
    end;

    return true;
end;

function u1.AppendWaxHistory(p167, p168) -- Line: 1334
    local WaxHistory = p167:GetWaxHistory();

    if not WaxHistory then
        WaxHistory = {};
        p167:SetWaxHistory(WaxHistory);
    end;

    table.insert(WaxHistory, p168);
end;

function u1.ApplyUpgradeWax(p169, p170, p171, p172, p173) -- Line: 1347
    -- upvalues: u1 (copy)
    local v174 = p172 == nil and 1 or p172;
    local TypeDef = p169:GetTypeDef();

    if not TypeDef then
        return false, "Invalid Beequip type", false;
    end;

    if v174 < 1 and (p173 and TypeDef.Permanent) then
        return false, "Cannot use this wax on a Permanent Beequip", true, false;
    end;

    local WaxHistory = p169:GetWaxHistory();

    if not WaxHistory then
        WaxHistory = {};
        p169:SetWaxHistory(WaxHistory);
    end;

    if #WaxHistory >= u1.MAX_WAXES then
        return false, "This Beequip already has " .. u1.MAX_WAXES .. " Waxes", true, false;
    end;

    local v175 = { p170, false };
    table.insert(WaxHistory, v175);

    if v174 < 1 and v174 < math.random() then
        return false, p173 and "The Wax destroyed the Beequip..." or "The Wax didn\'t seem to help...", false, p173;
    end;

    v175[2] = true;
    v175[3] = math.random(32);

    return true, "The Wax improved the Beequip!", false, false;
end;

function u1.RemoveWaxes(p176, p177, p178, p179, p180) -- Line: 1423
    p176:SetWaxHistory(nil);

    return true, nil, false, false;
end;

return u1;