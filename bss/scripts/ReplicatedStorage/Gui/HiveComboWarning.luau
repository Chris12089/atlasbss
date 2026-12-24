-- Decompiled with Potassium's decompiler.

local u1 = {};
local HiveCombos = require(game.ReplicatedStorage.HiveCombos);
local HiveComboTuning = require(game.ReplicatedStorage.HiveComboTuning);

local function getComboNames(p2) -- Line: 30
    -- upvalues: HiveCombos (copy)
    local v3 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if v3 then
        v3 = v3.HiveCombos;
    end;

    if v3 then
        v3 = v3.Active;
    end;

    local v4 = HiveCombos.FromSaved(v3);
    local v5 = {};
    local v6 = {};

    for _, v in ipairs(p2) do
        local v7 = HiveCombos.FindAt(v4, v[1], v[2]);

        if v7 then
            v7 = HiveCombos.Get(v7.Name);
        end;

        if v7 and not v5[v7.Name] then
            v5[v7.Name] = true;
            table.insert(v6, v7.DisplayName or v7.Name);
        end;
    end;

    return v6;
end;

function u1.Confirm(p8, p9, p10, p11) -- Line: 62
    -- upvalues: HiveCombos (copy), HiveComboTuning (copy), getComboNames (copy), u1 (copy)
    if not HiveCombos.Enabled then
        return true;
    end;

    if not HiveComboTuning.Get("WarningEnabled") then
        return true;
    end;

    local v12 = {
        { p8, p9 }
    };

    if p10 and p11 then
        table.insert(v12, { p10, p11 });
    end;

    local success, result = pcall(getComboNames, v12);

    if success then
        return u1.AskAbout(result);
    end;

    warn("HiveComboWarning: " .. tostring(result));

    return true;
end;

function u1.AskAbout(u13) -- Line: 91
    if #u13 <= 0 then
        return true;
    end;

    local u14 = #u13 > 1 and "⚠️ This may break your Hive Combos: %s. Continue? ⚠️" or "⚠️ This may break your Hive Combo: %s. Continue? ⚠️";
    local success, result = pcall(function() -- Line: 104
        -- upvalues: u14 (ref), u13 (copy)
        return require(game.ReplicatedStorage.Gui.QuestionBox).Ask(string.format(u14, table.concat(u13, ", ")), true);
    end);

    if success then
        return result and true or false;
    end;

    warn("HiveComboWarning: " .. tostring(result));

    return true;
end;

return u1;