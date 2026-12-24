-- Decompiled with Potassium's decompiler.

local u1 = {};
local Events = require(game.ReplicatedStorage.Events);
local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
require(game.ReplicatedStorage.ParticleTools);

function u1.Exists(p2) -- Line: 11
    return math.floor(p2.Amount + 0.5) >= 0;
end;

function u1.PlayerHas(p3, p4) -- Line: 19
    -- upvalues: u1 (copy)
    if u1.Exists(p3) then
        return p4.UnlockedCells >= p3.Amount;
    end;

    return false;
end;

function u1.CanGive(p5, p6) -- Line: 27
    -- upvalues: u1 (copy)
    if not p6 then
        return false;
    end;

    if u1.Exists(p5) then
        return p6.UnlockedCells + p5.Amount <= 50;
    end;

    return false;
end;

local function hiveSlotCost(p7, p8) -- Line: 39
    local function price(p9) -- Line: 43
        local v10 = 0;
        local v11 = 3000000;

        while v10 < p9 - 1 do
            if p9 <= 15 then
                v11 = v11 + v11 * 0.25 + v11 / (v10 + 1) + 1000000;
            else
                v11 = v11 + v11 * (0.24 + 0.35 * math.pow((p9 - 15) / 10, 1.2)) + v11 / (v10 + 1) + 1000000;
            end;

            v10 = v10 + 1;
        end;

        return v11;
    end;

    local v12 = 0;

    for i = p7, p7 + (p8 == nil and 1 or p8) - 1 do
        v12 = v12 + price(i);
        local _ = i;
    end;

    return {
        Category = "Honey",
        Amount = math.floor(v12 + 0.5)
    };
end;

function u1.GetCost(p13, p14) -- Line: 106
    -- upvalues: hiveSlotCost (copy)
    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        return nil;
    end;

    local math_floor_ret = math.floor(p13.Amount + 0.5);
    local v15 = math_floor_ret < 1 and 1 or math_floor_ret;

    return v15 > 1000 and (1 / 0) or hiveSlotCost(1 + (p14.Totals.Purchases.HiveSlots or 0), v15);
end;

function u1.Title(p16) -- Line: 148
    -- upvalues: u1 (copy)
    if u1.Exists(p16) then
        return p16.Amount <= 1 and "Hive Slot" or p16.Amount .. " Hive Slots";
    end;

    return nil;
end;

function u1.Description(p17) -- Line: 160
    -- upvalues: u1 (copy)
    return u1.Exists(p17) and "Increases the capacity of your hive, allowing you to hatch an additional bee!" or nil;
end;

function u1.PurchaseEffect(p18, p19, p20) -- Line: 168
    -- upvalues: u1 (copy)
    if not (p19 and u1.Exists(p18)) then
        return false;
    end;

    local HiveSlots = p19.Totals.Purchases.HiveSlots;
    p19.Totals.Purchases.HiveSlots = (HiveSlots == nil and 0 or HiveSlots) + math.floor(p18.Amount + 0.5);

    return true;
end;

function u1.Give(p21, p22, p23) -- Line: 184
    -- upvalues: u1 (copy), Events (copy), AlertBoxes (copy)
    if not p22 then
        return false;
    end;

    if not u1.Exists(p21) then
        return false;
    end;

    local math_floor_ret = math.floor(p21.Amount + 0.5);

    if math_floor_ret <= 0 then
        return false;
    end;

    p22.UnlockedCells = p22.UnlockedCells + math_floor_ret;

    if p23 then
        require(game.ServerStorage.HoneycombManager):UpdateLockedCells(p23);
    end;

    if not p21.Mute then
        if p23 then
            Events.ServerCall("ServerItemPackEvent", p23, "Give", p21);
        elseif math_floor_ret > 0 then
            AlertBoxes:Push("+" .. math_floor_ret .. " Hive Slot");
        end;
    end;

    return true;
end;

function u1.Icon(p24) -- Line: 239
    return nil;
end;

function u1.Take(p25, p26, p27) -- Line: 245
    -- upvalues: u1 (copy), Events (copy)
    if not p26 then
        return false;
    end;

    if not u1.PlayerHas(p25, p26) then
        return false;
    end;

    p26.UnlockedCells = p26.UnlockedCells - p25.Amount;

    if not p25.Mute and p27 then
        require(game.ServerStorage.HoneycombManager):UpdateLockedCells(p27);
        Events.ServerCall("ServerItemPackEvent", p27, "Take", p25);
    end;

    return true;
end;

return u1;