-- Decompiled with Potassium's decompiler.

local u1 = {};
require(game.ReplicatedStorage.BeeStats);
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

function u1.GetModifiers(p9, p10) -- Line: 79
    -- upvalues: BeeTypes (copy), addMod (copy)
    local Honeycomb = p9.Honeycomb;

    if not Honeycomb then
        return {};
    end;

    local GiftedMap = require(game.ReplicatedStorage.HoneycombFileTools).GetGiftedMap(Honeycomb, p10);
    local v11 = {};

    for i, _ in pairs(GiftedMap) do
        local Stat = BeeTypes:GetStat(i, "GiftedPerk");

        if Stat then
            if not Stat.Type then
                print("bee " .. i .. " has a faulty gifted bonus");
            end;

            addMod(v11, Stat, "Bees");
        else
            local Stat2 = BeeTypes:GetStat(i, "GiftedPerks");

            if Stat2 then
                local v12 = i;

                for _, v in ipairs(Stat2) do
                    if not (v and v.Type) then
                        print("bee " .. v12 .. " has a faulty gifted bonus");
                    end;

                    addMod(v11, v, "Bees");
                end;
            end;
        end;
    end;

    local GlitchedDriveEnhancementHiveBonus = require(game.ServerStorage.DigitalBeeUtils).GetGlitchedDriveEnhancementHiveBonus(p9);

    if GlitchedDriveEnhancementHiveBonus then
        addMod(v11, GlitchedDriveEnhancementHiveBonus, "Bees");
    end;

    return v11;
end;

function u1.Update(u13, p14) -- Line: 152
    -- upvalues: u1 (copy)
    local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(u13);

    if not Stats then
        return;
    end;

    local StatModManager = require(game.ServerStorage.StatModManager);
    StatModManager.FlagForRemovalBySource(u13, "Bees");
    StatModManager.UpdatePlayer(u13);
    local Modifiers = u1.GetModifiers(Stats, p14);

    for _, v in ipairs(Modifiers) do
        StatModManager.Apply(u13, v);
    end;

    local success, result = pcall(function() -- Line: 189
        -- upvalues: u13 (copy)
        require(game.ServerStorage.HiveComboManager).Update(u13);
    end);

    if not success then
        warn("Hive Combos could not update: " .. tostring(result));
    end;
end;

return u1;