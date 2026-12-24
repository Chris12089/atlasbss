-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.Events);
local _ = game:GetService("Players").LocalPlayer == nil;
local Children = script:GetChildren();
local v1 = { "Exists", "PlayerHas", "GetCost", "CanGive", "Give", "Take", "PurchaseRequirements", "PurchaseEffect", "Equippable", "PlayerHasEquipped", "Equip", "Unequip", "Title", "Description", "Icon", "CanPurchase", "PurchaseExpiration", "NumericDescription", "CountAmountPlayerHas" };
local v2 = {
    CanPurchase = function() -- Line: 75, Name: CanPurchase
        return true;
    end,

    PurchaseRequirements = function() -- Line: 76, Name: PurchaseRequirements
        return nil;
    end,

    PurchaseExpiration = function() -- Line: 77, Name: PurchaseExpiration
        return nil;
    end
};

local function nilCall() -- Line: 80
    return nil;
end;

local u3 = {};
local u4 = {};

for _, v in ipairs(Children) do
    local v5 = require(v);
    v5.Name = v.Name;

    for _, v3 in ipairs(v1) do
        if v5[v3] == nil then
            v5[v3] = v2[v3] or nilCall;
        end;
    end;

    u3[v.Name] = v5;
end;

local function packCat(p6) -- Line: 101
    -- upvalues: u3 (copy)
    local Category = p6.Category;

    if Category == nil then
        return nil;
    end;

    return u3[Category];
end;

for _, v in ipairs(v1) do
    u4[v] = function(p7, p8, p9) -- Line: 108
        -- upvalues: u3 (copy), v (copy)
        local Category = p7.Category;
        local v10;

        if Category == nil then
            v10 = nil;
        else
            v10 = u3[Category];
        end;

        if v10 == nil then
            return nil;
        end;

        return v10[v](p7, p8, p9);
    end;
end;

local Give = u4.Give;

function u4.Give(p11, p12, p13) -- Line: 147
    -- upvalues: Give (copy)
    local GiveMsg = p11.GiveMsg;
    p11.GiveMsg = nil;
    local v14 = { Give(p11, p12, p13) };

    if GiveMsg then
        require(game.ServerStorage.PlayerTools).Alert(p13, GiveMsg);
    end;

    return unpack(v14);
end;

function u4.FastGive(p15, p16, p17) -- Line: 171
    -- upvalues: u3 (copy)
    local Category = p15.Category;
    local v18;

    if Category == nil then
        v18 = nil;
    else
        v18 = u3[Category];
    end;

    return v18.Give(p15, p16, p17);
end;

local GetCost = u4.GetCost;

function u4.GetCost(u19, u20, p21) -- Line: 198
    -- upvalues: GetCost (copy)
    local u22 = GetCost(u19, u20, p21);

    if type(u22) == "table" and (u20 and (u20.Transient and u20.Transient.ShopCost)) then
        local success, result = pcall(function() -- Line: 205
            -- upvalues: u22 (ref), u19 (copy), u20 (copy)
            return require(game.ReplicatedStorage.StatModifiers.ShopCost).ApplyToCost(u22, u19, u20);
        end);

        if success and result then
            u22 = result;
        elseif not success then
            warn("ItemPackages.GetCost: a shop discount could not be applied: " .. tostring(result));
        end;
    end;

    return u22;
end;

function u4.Run(p23, p24, p25, p26) -- Line: 225
    -- upvalues: u3 (copy), u4 (copy)
    local Category = p24.Category;
    local v27;

    if Category == nil then
        v27 = nil;
    else
        v27 = u3[Category];
    end;

    if v27 == nil then
        return nil;
    end;

    local v28 = v27[p23];

    if v28 ~= nil then
        return v28(p24, p25, p26);
    end;

    if p23 == "Purchase" then
        return u4.Purchase(p24, p25, p26);
    end;

    return nil;
end;

function u4.Purchase(p29, p30, p31) -- Line: 244
    -- upvalues: u4 (copy)
    if p29.Amount and p29.Amount ~= p29.Amount then
        return false;
    end;

    if not u4.CanPurchase(p29, p30, p31) then
        print("Player can\'t purchase");

        return false;
    end;

    local Cost = u4.GetCost(p29, p30, p31);

    if not Cost then
        return false;
    end;

    local v32 = not Cost[1] and { Cost } or Cost;

    for _, v in ipairs(v32) do
        if not u4.PlayerHas(v, p30, p31) then
            return false;
        end;
    end;

    if not u4.CanGive(p29, p30, p31) then
        return false;
    end;

    for _, v in ipairs(v32) do
        if v.Category == "Honey" then
            v.Alert = false;
            v.Logged = false;
        end;

        u4.Take(v, p30, p31);
    end;

    u4.Give(p29, p30, p31);
    u4.PurchaseEffect(p29, p30, p31);

    return true;
end;

function u4.Clone(p33) -- Line: 316
    local v34 = {};

    for i, v in pairs(p33) do
        v34[i] = v;
    end;

    return v34;
end;

function u4.GiveArray(p35, p36, p37, p38) -- Line: 326
    -- upvalues: u4 (copy)
    for _, v in ipairs(p35) do
        local v39 = u4.Clone(v);

        if p38 then
            v39.Alert = true;
        end;

        u4.Give(v39, p36, p37);
    end;
end;

return u4;