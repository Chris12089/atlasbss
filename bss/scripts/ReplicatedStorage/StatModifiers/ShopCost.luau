-- Decompiled with Potassium's decompiler.

local function displayName(u1) -- Line: 45
    local u2 = u1;
    pcall(function() -- Line: 48
        -- upvalues: u1 (copy), u2 (ref)
        local EggTypes = require(game.ReplicatedStorage.EggTypes);

        if EggTypes.Exists(u1) then
            u2 = EggTypes.Get(u1).DisplayName or u1;
        end;
    end);

    return tostring(u2);
end;

local function currencyOf(p3) -- Line: 58
    return p3.Category == "Honey" and "Honey" or p3.Type;
end;

local function sameCosts(p4, p5) -- Line: 65
    if p4 == nil or p5 == nil then
        return p4 == p5;
    end;

    for i, v in pairs(p4) do
        local v6 = p5[i];

        if not v6 then
            return false;
        end;

        for i2, v2 in pairs(v) do
            local v7 = v6[i2];

            if not (v7 and (v7.Add == v2.Add and v7.Mul == v2.Mul)) then
                return false;
            end;
        end;
    end;

    for i, v in pairs(p5) do
        local v8 = p4[i];

        if not v8 then
            return false;
        end;

        for i2, _ in pairs(v) do
            if not v8[i2] then
                return false;
            end;
        end;
    end;

    return true;
end;

local v24 = {
    NegativeIsGood = true,

    Base = function(p9) -- Line: 89, Name: Base
        return 0;
    end,

    Description = function(p10, p11) -- Line: 93, Name: Description
        local Value = p10.Value;
        local v12 = "";

        if p10.Op == "Add" then
            local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

            if Value < 0 then
                v12 = v12 .. "-" .. NumberCommas((math.abs(Value)));
            else
                v12 = v12 .. "+" .. NumberCommas(Value);
            end;
        elseif p10.Op == "Mul" then
            v12 = v12 .. "x" .. Value;
        end;

        if p11 and p11.Item then
            local Item = p11.Item;
            local u13 = Item;
            pcall(function() -- Line: 48
                -- upvalues: Item (copy), u13 (ref)
                local EggTypes = require(game.ReplicatedStorage.EggTypes);

                if EggTypes.Exists(Item) then
                    u13 = EggTypes.Get(Item).DisplayName or Item;
                end;
            end);
            v12 = v12 .. " " .. tostring(u13);
        end;

        if p11 and p11.Currency then
            local Currency = p11.Currency;
            local u14 = Currency;
            pcall(function() -- Line: 48
                -- upvalues: Currency (copy), u14 (ref)
                local EggTypes = require(game.ReplicatedStorage.EggTypes);

                if EggTypes.Exists(Currency) then
                    u14 = EggTypes.Get(Currency).DisplayName or Currency;
                end;
            end);
            v12 = v12 .. " " .. tostring(u14);
        end;

        return v12 .. " Cost";
    end,

    Effect = function(p15, p16, p17, p18, p19) -- Line: 124, Name: Effect
        -- upvalues: sameCosts (copy)
        if not p18 then
            return;
        end;

        if not p18.Transient then
            p18.Transient = {};
        end;

        local StatModifiers = require(game.ReplicatedStorage.StatModifiers);
        local v20 = nil;
        local v21 = p18.Modifiers and p18.Modifiers.ShopCost;

        if v21 then
            for i, v in pairs(v21) do
                local Params = v.Params;

                if Params and (Params.Item and Params.Currency) then
                    local _, v22, v23 = StatModifiers.Resolve(p18, nil, "ShopCost", i);

                    if v22 ~= 0 or v23 ~= 1 then
                        v20 = v20 or {};

                        if not v20[Params.Item] then
                            v20[Params.Item] = {};
                        end;

                        v20[Params.Item][Params.Currency] = {
                            Add = v22,
                            Mul = v23
                        };
                    end;
                end;
            end;
        end;

        if sameCosts(v20, p18.Transient.ShopCost) then
            return;
        end;

        p18.Transient.ShopCost = v20;

        if p17 then
            require(game.ServerStorage.PlayerTools).CacheResetStat(p17, { "Transient", "ShopCost" });
        end;
    end
};
local Effect = v24.Effect;

function v24.Effect(...) -- Line: 176
    -- upvalues: Effect (copy)
    local success, result = pcall(Effect, ...);

    if not success then
        warn("StatModifiers.ShopCost: the shop costs could not be updated: " .. tostring(result));
    end;
end;

function v24.ApplyToCost(p25, p26, p27) -- Line: 184
    local v28 = p27 and p27.Transient and p27.Transient.ShopCost;

    if not v28 then
        return p25;
    end;

    local u29 = p26 and p26.Type and v28[p26.Type];

    if not u29 then
        return p25;
    end;

    local v30 = (tonumber(p26.Amount) or 1) + 0.5;
    local math_floor_ret = math.floor(v30);
    local u31 = math_floor_ret < 1 and 1 or math_floor_ret;

    local function apply(p32) -- Line: 202
        -- upvalues: u29 (copy), u31 (ref)
        local v33 = u29[p32.Category == "Honey" and "Honey" or p32.Type];

        if not v33 then
            return p32;
        end;

        local Amount = p32.Amount;

        if type(Amount) ~= "number" or (Amount ~= Amount or (Amount <= 0 or Amount == (1 / 0))) then
            return p32;
        end;

        local math_floor_ret2 = math.floor((Amount + v33.Add * u31) * v33.Mul + 0.5);
        local math_min_ret = math.min(Amount, u31 * 1);
        local math_max_ret = math.max(math_floor_ret2, math_min_ret);

        if math_max_ret == Amount then
            return p32;
        end;

        local v34 = {};

        for i, v in pairs(p32) do
            v34[i] = v;
        end;

        v34.Amount = math_max_ret;

        if math_max_ret < Amount then
            v34.Discount = 1 - math_max_ret / (Amount / (1 - (p32.Discount or 0)));
        end;

        return v34;
    end;

    if not p25[1] then
        return apply(p25);
    end;

    local v35 = {};
    local v36 = false;

    for i, v in ipairs(p25) do
        v35[i] = apply(v);

        if v35[i] ~= v then
            v36 = true;
        end;
    end;

    if not v36 then
        return p25;
    end;

    for i, v in pairs(p25) do
        if v35[i] == nil then
            v35[i] = v;
        end;
    end;

    return v35;
end;

return v24;