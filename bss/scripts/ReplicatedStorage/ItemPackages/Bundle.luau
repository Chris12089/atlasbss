-- Decompiled with Potassium's decompiler.

local u1 = {};
local BundleTypes = require(game.ReplicatedStorage.BundleTypes);
local Events = require(game.ReplicatedStorage.Events);

function u1.Exists(p2) -- Line: 25
    -- upvalues: BundleTypes (copy)
    return not p2.Type and true or BundleTypes.Get(p2.Type) ~= nil;
end;

function u1.PlayerHas(p3, p4) -- Line: 31
    return false;
end;

function u1.Title(p5, p6, p7) -- Line: 39
    -- upvalues: BundleTypes (copy)
    local v8 = BundleTypes.Get(p5.Type);

    if not v8 then
        return nil;
    end;

    local DisplayName = v8.DisplayName;

    if type(DisplayName) == "function" then
        DisplayName = DisplayName(p6, p7);
    end;

    return DisplayName;
end;

function u1.Description(p9, p10, p11) -- Line: 54
    -- upvalues: BundleTypes (copy)
    local v12 = BundleTypes.Get(p9.Type);

    if v12 then
        return v12:GetDescription(p10, p11);
    end;

    return nil;
end;

function u1.GetCost(p13, p14, p15) -- Line: 61
    -- upvalues: BundleTypes (copy)
    local v16 = BundleTypes.Get(p13.Type);

    if not v16 then
        return nil;
    end;

    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        return nil;
    end;

    return v16:MakeCost(p14, false, p15, p13.Amount);
end;

function u1.CanGive(p17, p18, p19) -- Line: 113
    -- upvalues: u1 (copy), BundleTypes (copy)
    if not u1.Exists(p17, p18, p19) then
        return false;
    end;

    local v20 = BundleTypes.Get(p17.Type);

    if v20:PlayerStatsLimitExceeded(p18, p19) then
        return false;
    end;

    local v21 = require(game.ReplicatedStorage.OsTime)();
    local Expiration = v20:GetExpiration();

    if Expiration and (v21 == 0 or Expiration <= v21) then
        return false;
    end;

    local v22 = v20:MakePacks(p18, true, p19);

    if not v22 then
        print("cant give cause no packs");

        return false;
    end;

    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

    for _, v in ipairs(v22) do
        if not ItemPackages.CanGive(v, p18, p19) then
            return false;
        end;
    end;

    return true;
end;

function u1.CanPurchase(p23, p24, p25) -- Line: 160
    -- upvalues: u1 (copy), BundleTypes (copy)
    if not u1.Exists(p23, p24, p25) then
        return false;
    end;

    local v26 = BundleTypes.Get(p23.Type);

    if v26:PlayerStatsLimitExceeded(p24, p25) then
        return false;
    end;

    local v27 = require(game.ReplicatedStorage.OsTime)();
    local Expiration = v26:GetExpiration();

    if Expiration and (v27 == 0 or Expiration <= v27) then
        return false;
    end;

    if not u1.CheckRequirements(p23, p24, p25) then
        return false;
    end;

    local v28 = v26:MakePacks(p24, true, p25);

    if not v28 then
        return false;
    end;

    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

    if v26.ForwardCapacity then
        for _, v in ipairs(v28) do
            local v29, v30 = ItemPackages.CanPurchase(v, p24, p25);

            if not v29 then
                return v29, v30;
            end;
        end;
    end;

    for _, v in ipairs(v28) do
        local v31, v32 = ItemPackages.CanGive(v, p24, p25);

        if not v31 then
            return false, v32;
        end;
    end;

    return true;
end;

function u1.Give(p33, p34, p35) -- Line: 212
    -- upvalues: BundleTypes (copy), Events (copy)
    local v36 = BundleTypes.Get(p33.Type);

    if not v36 then
        return false;
    end;

    if p35 then
        local PlayerTools = require(game.ServerStorage.PlayerTools);

        if p35 and (v36.AlertOnPurchase and v36.DisplayName) then
            PlayerTools.Alert(p35, "Purchased " .. v36.DisplayName .. "!", "Gold");
        end;

        local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
        local v37 = v36:MakePacks(p34, false, p35);

        for _, v in ipairs(v37) do
            v.Mute = p33.Mute;
            ItemPackages.Give(v, p34, p35);
        end;

        if not p33.Mute then
            Events.ServerCall("ServerItemPackEvent", p35, "Give", p33);
        end;
    end;

    return true;
end;

function u1.Take(p38, p39, p40) -- Line: 263
    return false;
end;

function u1.Equippable(p41, p42, p43) -- Line: 272
    return false;
end;

function u1.PlayerHasEquipped(p44, p45) -- Line: 281
    return false;
end;

function u1.PurchaseEffect(p46, p47, p48) -- Line: 289
    -- upvalues: BundleTypes (copy)
    local v49 = BundleTypes.Get(p46.Type);

    if not v49 then
        return false;
    end;

    local v50 = v49:MakePacks(p47, false, p48);
    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

    for _, v in ipairs(v50) do
        v.Mute = p46.Mute;
        ItemPackages.PurchaseEffect(v, p47, p48);
    end;

    v49:PlayerStatsIncrement(p47, p48);

    if not p48 then
        return;
    end;

    require(game.ServerStorage.PlayerTools).CacheResetStat(p48, { "Totals", "Bundles" }, {
        UpdateQuestMenu = true,
        UpdateBeequipsMenu = true,
        UpdatesBeequips = true
    });
end;

function u1.Unequip(p51, p52, p53) -- Line: 339
    return false;
end;

function u1.Equip(p54, p55, p56) -- Line: 345
    return false;
end;

function u1.Icon(p57) -- Line: 353
    -- upvalues: BundleTypes (copy)
    local v58 = BundleTypes.Get(p57.Type);

    if v58 then
        return v58.Icon;
    end;

    return nil;
end;

function u1.PurchaseExpiration(p59, p60, p61) -- Line: 364
    -- upvalues: BundleTypes (copy)
    local v62 = BundleTypes.Get(p59.Type);

    if not v62 then
        return nil;
    end;

    if v62.Expiration then
        return v62.Expiration, "Offer ends in:";
    end;

    if not v62.Generator then
        return nil;
    end;

    local Expiration, v63 = v62:GetExpiration(p61);

    return Expiration, v63;
end;

function u1.CheckRequirements(p64, p65, p66) -- Line: 391
    -- upvalues: u1 (copy)
    local v67 = u1.PurchaseRequirements(p64, p65, p66);

    return not v67 and true or require(game.ReplicatedStorage.StatTools).CheckReqs(p65, v67);
end;

function u1.PurchaseRequirements(p68, p69, p70) -- Line: 405
    -- upvalues: BundleTypes (copy)
    local v71 = BundleTypes.Get(p68.Type);

    if v71 then
        return v71:GetPurchaseRequirements(p70);
    end;

    return nil;
end;

return u1;