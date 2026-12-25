-- Decompiled with Potassium's decompiler.

local u1 = {};
local Accessories = require(game.ReplicatedStorage.Accessories);
local Events = require(game.ReplicatedStorage.Events);
local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);

local function getSlots(p2) -- Line: 18
    local EquippedAccessories = p2.EquippedAccessories;

    if not EquippedAccessories then
        EquippedAccessories = {};
        p2.EquippedAccessories = EquippedAccessories;
    end;

    return EquippedAccessories;
end;

local function getOwned(p3) -- Line: 27
    local Accessories2 = p3.Accessories;

    if not Accessories2 then
        Accessories2 = {};
        p3.Accessories = Accessories2;
    end;

    return Accessories2;
end;

function u1.Exists(p4) -- Line: 37
    -- upvalues: Accessories (copy)
    local Type = p4.Type;

    if Type == nil then
        return false;
    end;

    return Accessories.Exists(Type);
end;

function u1.CanPurchase(p5) -- Line: 44
    -- upvalues: u1 (copy), Accessories (copy)
    if u1.Exists(p5) then
        return not Accessories.Get(p5.Type).Restricted;
    end;

    return false;
end;

function u1.PlayerHas(p6, p7) -- Line: 50
    -- upvalues: u1 (copy)
    if not p7 then
        return false;
    end;

    if not u1.Exists(p6) then
        return false;
    end;

    local Accessories2 = p7.Accessories;

    if not Accessories2 then
        Accessories2 = {};
        p7.Accessories = Accessories2;
    end;

    if Accessories2 == nil then
        return false;
    end;

    for _, v in ipairs(Accessories2) do
        if v == p6.Type then
            return true;
        end;
    end;

    return false;
end;

function u1.Title(p8) -- Line: 66
    -- upvalues: u1 (copy)
    if u1.Exists(p8) then
        return p8.Type;
    end;

    return nil;
end;

function u1.Description(p9) -- Line: 71
    -- upvalues: u1 (copy), Accessories (copy)
    if u1.Exists(p9) then
        return Accessories.GetStat(p9.Type, "Description");
    end;

    return nil;
end;

function u1.CanGive(p10, p11) -- Line: 76
    -- upvalues: u1 (copy)
    if u1.Exists(p10) then
        return not u1.PlayerHas(p10, p11);
    end;

    return false;
end;

function u1.GetCost(p12, p13) -- Line: 81
    -- upvalues: u1 (copy), Accessories (copy)
    if not u1.Exists(p12) then
        return nil;
    end;

    local Accessories2 = p13.Accessories;

    if not Accessories2 then
        Accessories2 = {};
        p13.Accessories = Accessories2;
    end;

    local _ = Accessories2[p12.Type] or false;

    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        return nil;
    end;

    local Stat = Accessories.GetStat(p12.Type, "Cost");
    local Stat2 = Accessories.GetStat(p12.Type, "Ingredients");
    local v14 = {
        Category = "Honey",
        Amount = Stat
    };

    if not Stat2 then
        return v14;
    end;

    local v15 = { v14 };

    for _, v in ipairs(Stat2) do
        table.insert(v15, {
            Category = "Eggs",
            Type = v[1],
            Amount = v[2]
        });
    end;

    return v15;
end;

function u1.Give(p16, p17, p18) -- Line: 134
    -- upvalues: u1 (copy), Events (copy), AlertBoxes (copy)
    if not p17 then
        return false;
    end;

    if not u1.Exists(p16) then
        return false;
    end;

    if u1.PlayerHas(p16, p17) then
        return false;
    end;

    local Accessories2 = p17.Accessories;

    if not Accessories2 then
        Accessories2 = {};
        p17.Accessories = Accessories2;
    end;

    table.insert(Accessories2, p16.Type);

    if not p16.Mute then
        if p18 then
            Events.ServerCall("ServerItemPackEvent", p18, "Give", p16);
        else
            AlertBoxes:Push("Received " .. p16.Type);
        end;
    end;

    return true;
end;

function u1.Take(p19, p20) -- Line: 154
    -- upvalues: u1 (copy)
    if not p20 then
        return false;
    end;

    if not u1.PlayerHas(p19, p20) then
        return false;
    end;

    local Accessories2 = p20.Accessories;

    if not Accessories2 then
        Accessories2 = {};
        p20.Accessories = Accessories2;
    end;

    for i, v in ipairs(Accessories2) do
        if v == p19.Type then
            table.remove(Accessories2, i);

            return true;
        end;
    end;

    return false;
end;

local function unequipModel(p21, p22) -- Line: 169
    -- upvalues: Accessories (copy)
    if p22 == nil then
        return true;
    end;

    local Character = p22.Character;

    if Character == nil then
        return true;
    end;

    local v23 = Accessories.Get(p21);

    if v23.Models then
        for _, v in ipairs(v23.Models) do
            local v24 = Character:FindFirstChild(v.Name);

            if v24 ~= nil then
                v24:Destroy();
            end;
        end;

        return true;
    end;

    local v25 = Character:FindFirstChild(p21);

    if v25 ~= nil then
        v25:Destroy();
    end;

    return true;
end;

local function equipModel(p26, p27) -- Line: 193
    -- upvalues: unequipModel (copy), Accessories (copy)
    unequipModel(p26, p27);

    if p27 == nil then
        return true;
    end;

    local Character = p27.Character;

    if Character == nil then
        return true;
    end;

    local v28 = Character:FindFirstChildOfClass("Humanoid");

    if v28 == nil then
        return true;
    end;

    local v29, v30 = Accessories.Make(p26);

    if v30 then
        for _, v in ipairs(v29) do
            v28:AddAccessory(v);
        end;

        return;
    end;

    v28:AddAccessory(v29);
end;

function u1.Equippable(p31) -- Line: 222
    -- upvalues: u1 (copy)
    return u1.Exists(p31) and true or false;
end;

function u1.PlayerHasEquipped(p32, p33) -- Line: 228
    -- upvalues: u1 (copy), Accessories (copy)
    if not (p33 and u1.Exists(p32)) then
        return false;
    end;

    local _ = p32.Type;
    local EquippedAccessories = p33.EquippedAccessories;

    if not EquippedAccessories then
        EquippedAccessories = {};
        p33.EquippedAccessories = EquippedAccessories;
    end;

    return EquippedAccessories[Accessories.Get(p32.Type).Slot] == p32.Type;
end;

function u1.PurchaseEffect(p34, p35, p36) -- Line: 251
    -- upvalues: u1 (copy), Accessories (copy)
    if not u1.Exists(p34) then
        return nil;
    end;

    local v37 = Accessories.Get(p34.Type);

    if v37.PurchaseEffect then
        v37.PurchaseEffect(p34, p35, p36);
    end;

    return u1.Equip(p34, p35, p36);
end;

function u1.Unequip(p38, p39, p40) -- Line: 264
    -- upvalues: u1 (copy), Accessories (copy), unequipModel (copy)
    if not p39 then
        return false;
    end;

    if not u1.Exists(p38) then
        return false;
    end;

    local Type = p38.Type;
    local EquippedAccessories = p39.EquippedAccessories;

    if not EquippedAccessories then
        EquippedAccessories = {};
        p39.EquippedAccessories = EquippedAccessories;
    end;

    local v41 = Accessories.Get(Type);

    if EquippedAccessories[v41.Slot] ~= Type then
        return false;
    end;

    EquippedAccessories[v41.Slot] = nil;
    p39.SessionAccessories[v41.Slot] = nil;

    if p40 then
        require(game.ServerStorage.AccessoryTools).RemoveBuffs(p40, Type);
        unequipModel(Type, p40);
    else
        require(game.ReplicatedStorage.GateManager).UpdateGateColors();
    end;

    return true;
end;

function u1.Equip(p42, p43, p44) -- Line: 308
    -- upvalues: u1 (copy), Accessories (copy), equipModel (copy), Events (copy)
    if not p43 then
        return false;
    end;

    if not u1.Exists(p42) then
        return false;
    end;

    if not u1.PlayerHas(p42, p43) then
        return false;
    end;

    local Type = p42.Type;
    local EquippedAccessories = p43.EquippedAccessories;

    if not EquippedAccessories then
        EquippedAccessories = {};
        p43.EquippedAccessories = EquippedAccessories;
    end;

    local v45 = Accessories.Get(Type);
    local v46 = EquippedAccessories[v45.Slot];

    if p44 then
        if v46 ~= Type and (v46 ~= nil and not u1.Unequip({
            Type = v46
        }, p43, p44)) then
            return false;
        end;

        EquippedAccessories[v45.Slot] = Type;

        if p43.SessionAccessories[v45.Slot] ~= Type then
            p43.SessionAccessories[v45.Slot] = Type;
            require(game.ServerStorage.AccessoryTools).AddBuffs(p44, Type);
        end;

        equipModel(Type, p44);
        require(game.ServerStorage.StickerUtils.WalkingStickerManager).InitPrizeDefs(p44);

        if v46 ~= Type then
            Events.ServerCall("ServerItemPackEvent", p44, "Equip", {
                Category = "Accessory",
                Type = Type
            });
        end;
    else
        EquippedAccessories[v45.Slot] = Type;
        require(game.ReplicatedStorage.GateManager).UpdateGateColors();
    end;

    return true;
end;

return u1;