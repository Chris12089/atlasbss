-- Decompiled with Potassium's decompiler.

local u1 = {};
local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
local HCCellTypes = require(game.ReplicatedStorage.HCCellTypes);
local EggTypes = require(game.ReplicatedStorage.EggTypes);
local HoneycombFileTools = require(game.ReplicatedStorage.HoneycombFileTools);
local EggOddsText = require(game.ReplicatedStorage.EggOddsText);
local u2 = {
    Common = 1,
    Rare = 1,
    Epic = 1,
    Legendary = 1,
    Mythic = 0.00001
};

local function isUnownedGiftedEligible(p3) -- Line: 21
    local v4;

    if p3.Rarity == "Event" then
        v4 = false;
    else
        v4 = not p3.Hidden;
    end;

    return v4;
end;

function u1.GetUnownedGiftedPool(p5) -- Line: 26
    -- upvalues: BeeTypes (copy), u2 (copy)
    local Types = BeeTypes:GetTypes();
    local v6 = {};
    local v7 = 0;
    local v8 = 0;
    local v9 = {};
    local v10 = 0;

    for i, v in pairs(Types) do
        local v11;

        if v.Rarity == "Event" then
            v11 = false;
        else
            v11 = not v.Hidden;
        end;

        if v11 then
            local v12 = u2[v.Rarity] or 1;
            v9[i] = v12;
            v10 = v10 + v12;

            if not p5[i] then
                v6[i] = v12;
                v7 = v7 + v12;
                v8 = v8 + 1;
            end;
        end;
    end;

    if v8 > 0 then
        v10 = v7;
        v9 = v6;
    end;

    return v9, v10;
end;

function u1.GetChances(p13, p14) -- Line: 63
    -- upvalues: EggTypes (copy), HoneycombFileTools (copy), u1 (copy), BeeTypes (copy), HCCellTypes (copy)
    local v15 = EggTypes.Get(p13);

    if not v15 then
        return {};
    end;

    local v16 = {};

    if not v15.UnownedGifted then
        for _, v in ipairs(BeeTypes:GetSorted()) do
            local v17 = BeeTypes:Get(v);
            local v18 = v15.RarityRates[v17.Rarity] or 0;

            if v18 > 0 and not v17.Hidden then
                local v19 = {
                    BeeType = v,
                    Rarity = v17.Rarity,
                    Chance = v18 / #HCCellTypes:GetRarityPool(v17.Rarity)
                };
                table.insert(v16, v19);
            end;
        end;

        return v16;
    end;

    local v20 = HoneycombFileTools.GetGiftedMap(p14) or {};
    local UnownedGiftedPool, v21 = u1.GetUnownedGiftedPool(v20);

    for _, v in ipairs(BeeTypes:GetSorted()) do
        local v22 = BeeTypes:Get(v);
        local v23;

        if v22.Rarity == "Event" then
            v23 = false;
        else
            v23 = not v22.Hidden;
        end;

        if v23 then
            table.insert(v16, {
                BeeType = v,
                Rarity = v22.Rarity,
                Chance = (UnownedGiftedPool[v] or 0) / v21
            });
        end;
    end;

    return v16;
end;

function u1.FormatPercent(p24) -- Line: 110
    if p24 >= 1 then
        return "100%";
    end;

    if p24 <= 0 then
        return "0%";
    end;

    local v25 = p24 * 100;
    local v26 = -math.log10(v25);
    local v27 = math.ceil(v26) + 2;
    local math_max_ret = math.max(4, v27);
    local string_format_ret = string.format("%." .. math_max_ret .. "f", v25);
    local string_gsub_ret = string.gsub(string_format_ret, "0+$", "");

    return string.gsub(string_gsub_ret, "%.$", "") .. "%";
end;

function u1.GetNotes(p28) -- Line: 129
    -- upvalues: EggTypes (copy), EggOddsText (copy), u1 (copy)
    local v29 = EggTypes.Get(p28);

    if not v29 then
        return {};
    end;

    local v30 = {};

    if v29.UnownedGifted then
        local string_gsub_ret = string.gsub(string.reverse((tostring(100000))), "(%d%d%d)", "%1,");
        local string_gsub_ret2 = string.gsub(string.reverse(string_gsub_ret), "^,", "");
        table.insert(v30, EggOddsText.Get("NoteStarHive"));
        table.insert(v30, EggOddsText.Get("NoteStarPool"));
        table.insert(v30, EggOddsText.Get("NoteStarZero"));
        table.insert(v30, EggOddsText.Get("NoteStarWeights", string_gsub_ret2));
        table.insert(v30, EggOddsText.Get("NoteStarAllOwned"));
    else
        if v29.Transform then
            table.insert(v30, EggOddsText.Get("NoteJellyReroll", EggOddsText.GetEggSubject(p28, v29.DisplayName)));
        else
            table.insert(v30, EggOddsText.Get("NoteEggReroll"));
        end;

        local v31 = v29.TraitRates and v29.TraitRates.Gifted;

        if v31 and v31 > 0 then
            table.insert(v30, EggOddsText.Get("NoteGifted", u1.FormatPercent(v31)));
        end;

        if v29.PersistentMutationRate and v29.MutationRate then
            local Get = EggOddsText.Get;
            local v32 = u1.FormatPercent(v29.PersistentMutationRate);
            table.insert(v30, Get("NoteMutation", v32, u1.FormatPercent(v29.MutationRate)));
        end;
    end;

    table.insert(v30, EggOddsText.Get("NoteRounded"));

    return v30;
end;

return u1;