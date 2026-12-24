-- Decompiled with Potassium's decompiler.

local u1 = {
    NEIGHBOR_COORDS = { { 0, -1 }, { -1, 0 }, { 1, 0 }, { 1, -1 }, { -1, -1 }, { 0, 1 } }
};
require(game.ReplicatedStorage.HCCellTypes);

function u1.Count(p2, p3) -- Line: 18
    if not p2 then
        return 0;
    end;

    local v4 = p3 or {};
    local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
    local BeeType = v4.BeeType;
    local Color = v4.Color;
    local Level = v4.Level;
    local Rarity = v4.Rarity;
    local u5 = v4.Gifted == true;
    local BeeStats = require(game.ReplicatedStorage.BeeStats);

    local function v7(p6) -- Line: 37
        -- upvalues: BeeType (copy), Color (copy), BeeTypes (copy), Level (copy), Rarity (copy), u5 (copy), BeeStats (copy)
        return p6.Type == nil and 0 or (BeeType and p6.Type ~= BeeType and 0 or (Color and BeeTypes:GetStat(p6.Type, "ColorType") ~= Color and 0 or (Level and p6.Lvl < Level and 0 or (Rarity and BeeTypes:GetStat(p6.Type, "Rarity") ~= Rarity and 0 or (u5 and not BeeStats.HasTrait(p6, "Gifted") and 0 or 1)))));
    end;

    local v8 = 0;

    for _, v in pairs(p2) do
        for _, v2 in pairs(v) do
            v8 = v8 + v7(v2);
        end;
    end;

    return v8;
end;

function u1.CountActiveTypesOfColor(p9, u10, u11) -- Line: 61
    -- upvalues: u1 (copy)
    if not p9 then
        return 0;
    end;

    local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
    local u12 = {};
    local u13;

    if u11 then
        u13 = u1.GetGiftedMap(p9);
    else
        u13 = nil;
    end;

    local function v15(p14) -- Line: 78
        -- upvalues: u11 (copy), u13 (ref), u10 (copy), BeeTypes (copy), u12 (copy)
        if p14.Type == nil then
            return 0;
        end;

        if u11 and not u13[p14.Type] then
            return 0;
        end;

        if u10 then
            if u10 == "Colorless" then
                if BeeTypes:GetStat(p14.Type, "ColorType") ~= "None" then
                    return 0;
                end;
            elseif BeeTypes:GetStat(p14.Type, "ColorType") ~= u10 then
                return 0;
            end;
        end;

        if u12[p14.Type] then
            return 0;
        end;

        u12[p14.Type] = true;

        return 1;
    end;

    local v16 = 0;

    for _, v in pairs(p9) do
        for _, v2 in pairs(v) do
            v16 = v16 + v15(v2);
        end;
    end;

    return v16;
end;

function u1.CountType(p17, p18) -- Line: 122
    -- upvalues: u1 (copy)
    return u1.Count(p17, {
        BeeType = p18
    });
end;

function u1.GetAverageBeeLevel(p19) -- Line: 128
    local v20 = 0;
    local v21 = 0;

    for _, v in pairs(p19) do
        for _, v2 in pairs(v) do
            v20 = v20 + 1;
            v21 = v21 + v2.Lvl;
        end;
    end;

    return v21 / v20, v20;
end;

function u1.GetBeeFile(p22, p23, p24) -- Line: 148
    if not (p23 and p24) then
        return nil;
    end;

    if not p22 then
        return nil;
    end;

    local v25 = p22["x" .. p23];

    if v25 then
        return v25["y" .. p24];
    end;

    return nil;
end;

function u1.GetBeeFileOfType(p26, p27) -- Line: 159
    require(game.ReplicatedStorage.BeeStats);
    local v28 = nil;

    for _, v in pairs(p26) do
        for _, v2 in pairs(v) do
            if v2.Type == p27 then
                v28 = v2;
                break;
            end;
        end;
    end;

    return v28;
end;

function u1.GetGiftedMap(p29, p30) -- Line: 180
    if not p29 then
        return nil;
    end;

    local HoneycombTools = require(game.ReplicatedStorage.HoneycombTools);
    HoneycombTools.GetSizeX();
    HoneycombTools.GetSizeY();
    local BeeStats = require(game.ReplicatedStorage.BeeStats);
    local v31 = {};

    for _, v in pairs(p29) do
        for _, v2 in pairs(v) do
            if not v31[v2.Type] and BeeStats.HasTrait(v2, "Gifted") then
                local v32 = true;

                if p30 then
                    local v33 = require(game.ServerStorage.BeeManager):BeeByFile(v2);

                    if not v33 or v33.DisableCounter > 0 then
                        v32 = nil;
                    end;
                end;

                v31[v2.Type] = v32;
            end;
        end;
    end;

    return v31;
end;

function u1.CountUniqueGifteds(p34) -- Line: 232
    -- upvalues: u1 (copy)
    local GiftedMap = u1.GetGiftedMap(p34);

    if not GiftedMap then
        return 0;
    end;

    local v35 = 0;

    for _, _ in pairs(GiftedMap) do
        v35 = v35 + 1;
    end;

    return v35;
end;

function u1.HasGiftedType(p36, p37) -- Line: 252
    if not p36 then
        return false;
    end;

    local BeeStats = require(game.ReplicatedStorage.BeeStats);

    for _, v in pairs(p36) do
        for _, v2 in pairs(v) do
            if v2.Type == p37 and BeeStats.HasTrait(v2, "Gifted") then
                return true;
            end;
        end;
    end;

    return false;
end;

function u1.ForEachBee(p38, p39) -- Line: 273
    if not p38 then
        return false;
    end;

    require(game.ReplicatedStorage.BeeStats);

    for _, v in pairs(p38) do
        for _, v2 in pairs(v) do
            if v2 then
                p39(v2);
            end;
        end;
    end;

    return false;
end;

return u1;