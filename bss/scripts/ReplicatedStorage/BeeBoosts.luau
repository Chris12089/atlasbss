-- Decompiled with Potassium's decompiler.

local u1 = {};
local BeeStats = require(game.ReplicatedStorage.BeeStats);
local BeeTypes = require(game.ReplicatedStorage.BeeTypes);

local function addMod(p2, p3, p4) -- Line: 15
    local v5 = nil;

    for _, v in ipairs(p2) do
        if p3.Type == v.Type and p3.Op == v.Op then
            if p3.Params and v.Params then
                local v6 = v;
                local v7 = true;

                for i, v2 in pairs(p3.Params) do
                    if v6.Params[i] ~= v2 then
                        v7 = false;
                        break;
                    end;
                end;

                if v7 then
                    v5 = v6;
                end;
            elseif not (p3.Params or v.Params) then
                v5 = v;
            end;
        end;
    end;

    if v5 then
        if v5.Op == "Add" then
            v5.Value = v5.Value + p3.Value;

            return;
        end;

        if v5.Op == "Mul" then
            v5.Value = v5.Value + (p3.Value - 1);
        end;

        return;
    end;

    local v8 = {
        Transient = true,
        Src = p4
    };

    for i, v in pairs(p3) do
        v8[i] = v;
    end;

    table.insert(p2, v8);
end;

function u1.GetModifiers(p9, u10) -- Line: 79
    -- upvalues: BeeTypes (copy), addMod (copy), BeeStats (copy)
    local Honeycomb = p9.Honeycomb;

    if not Honeycomb then
        return {};
    end;

    local GiftedMap = require(game.ReplicatedStorage.HoneycombFileTools).GetGiftedMap(Honeycomb, u10);
    local u11 = {};

    for i, _ in pairs(GiftedMap) do
        local Stat = BeeTypes:GetStat(i, "GiftedPerk");

        if Stat then
            if not Stat.Type then
                print("bee " .. i .. " has a faulty gifted bonus");
            end;

            addMod(u11, Stat, "Bees");
        else
            local Stat2 = BeeTypes:GetStat(i, "GiftedPerks");

            if Stat2 then
                local v12 = i;

                for _, v in ipairs(Stat2) do
                    if not (v and v.Type) then
                        print("bee " .. v12 .. " has a faulty gifted bonus");
                    end;

                    addMod(u11, v, "Bees");
                end;
            end;
        end;
    end;

    local success, result = pcall(function() -- Line: 148
        -- upvalues: Honeycomb (copy), BeeTypes (ref), u10 (copy), BeeStats (ref), addMod (ref), u11 (copy)
        local v13 = {};

        for _, v in pairs(Honeycomb) do
            for _, v2 in pairs(v) do
                local Type = v2.Type;

                if Type and (BeeTypes:GetStat(Type, "PassivePerks") or BeeTypes:GetStat(Type, "GiftedPassivePerks")) then
                    local v14 = true;

                    if u10 then
                        local v15 = require(game.ServerStorage.BeeManager):BeeByFile(v2);

                        if not v15 or v15.DisableCounter > 0 then
                            v14 = false;
                        end;
                    end;

                    if v14 then
                        if BeeStats.HasTrait(v2, "Gifted") then
                            v13[Type] = true;
                        elseif v13[Type] == nil then
                            v13[Type] = false;
                        end;
                    end;
                end;
            end;
        end;

        for i, v in pairs(v13) do
            local v16 = v and BeeTypes:GetStat(i, "GiftedPassivePerks") or BeeTypes:GetStat(i, "PassivePerks");

            if v16 then
                for _, v2 in ipairs(v16) do
                    if v2 and v2.Type then
                        addMod(u11, v2, "Bees");
                    end;
                end;
            end;
        end;
    end);

    if not success then
        warn("BeeBoosts: the bees\' passive perks could not be read: " .. tostring(result));
    end;

    local GlitchedDriveEnhancementHiveBonus = require(game.ServerStorage.DigitalBeeUtils).GetGlitchedDriveEnhancementHiveBonus(p9);

    if GlitchedDriveEnhancementHiveBonus then
        addMod(u11, GlitchedDriveEnhancementHiveBonus, "Bees");
    end;

    return u11;
end;

function u1.Update(u17, p18) -- Line: 208
    -- upvalues: u1 (copy)
    local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(u17);

    if not Stats then
        return;
    end;

    local StatModManager = require(game.ServerStorage.StatModManager);
    StatModManager.FlagForRemovalBySource(u17, "Bees");
    StatModManager.UpdatePlayer(u17);
    local Modifiers = u1.GetModifiers(Stats, p18);

    for _, v in ipairs(Modifiers) do
        StatModManager.Apply(u17, v);
    end;

    local success, result = pcall(function() -- Line: 245
        -- upvalues: u17 (copy)
        require(game.ServerStorage.HiveComboManager).Update(u17);
    end);

    if not success then
        warn("Hive Combos could not update: " .. tostring(result));
    end;
end;

return u1;