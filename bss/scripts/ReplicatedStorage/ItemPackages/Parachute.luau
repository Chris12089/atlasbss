-- Decompiled with Potassium's decompiler.

local u1 = {};
local Parachutes = require(game.ReplicatedStorage.Parachutes);
local Events = require(game.ReplicatedStorage.Events);
local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);

function u1.Exists(p2) -- Line: 11
    -- upvalues: Parachutes (copy)
    local Type = p2.Type;

    if Type == nil then
        return false;
    end;

    return Parachutes.Exists(Type);
end;

function u1.PlayerHas(p3, p4) -- Line: 17
    -- upvalues: u1 (copy)
    if not p4 then
        return false;
    end;

    if not u1.Exists(p3) then
        return false;
    end;

    local Parachutes2 = p4.Parachutes;

    if Parachutes2 == nil then
        return false;
    end;

    for _, v in ipairs(Parachutes2) do
        if v == p3.Type then
            return true;
        end;
    end;

    return false;
end;

function u1.Title(p5) -- Line: 28
    -- upvalues: u1 (copy)
    if u1.Exists(p5) then
        return p5.Type;
    end;

    return nil;
end;

function u1.Description(p6) -- Line: 33
    -- upvalues: u1 (copy), Parachutes (copy)
    if u1.Exists(p6) then
        return Parachutes.GetStat(p6.Type, "Description");
    end;

    return nil;
end;

function u1.GetCost(p7, p8) -- Line: 38
    -- upvalues: u1 (copy), Parachutes (copy)
    if u1.Exists(p7) then
        return require(game.ReplicatedFirst.PlaceInfo).PlaceType ~= "Classic Minigame" and {
            Category = "Honey",
            Amount = Parachutes.GetStat(p7.Type, "Cost")
        } or nil;
    end;

    return nil;
end;

function u1.CanGive(p9, p10) -- Line: 52
    -- upvalues: u1 (copy)
    if u1.Exists(p9) then
        return not u1.PlayerHas(p9, p10);
    end;

    return false;
end;

function u1.Give(p11, p12, p13) -- Line: 57
    -- upvalues: u1 (copy), Events (copy), AlertBoxes (copy)
    if not u1.Exists(p11) then
        return false;
    end;

    if u1.PlayerHas(p11, p12) then
        return false;
    end;

    table.insert(p12.Parachutes, p11.Type);

    if not p11.Mute then
        if p13 then
            Events.ServerCall("ServerItemPackEvent", p13, "Give", p11);
        else
            AlertBoxes:Push("Received " .. p11.Type);
        end;
    end;

    return true;
end;

function u1.Take(p14, p15) -- Line: 81
    -- upvalues: u1 (copy)
    if not u1.PlayerHas(p14, p15) then
        return false;
    end;

    local Parachutes2 = p15.Parachutes;

    for i, v in ipairs(Parachutes2) do
        if v == p14.Type then
            table.remove(Parachutes2, i);

            return true;
        end;
    end;

    return false;
end;

function u1.Equippable(p16) -- Line: 120
    -- upvalues: u1 (copy)
    return u1.Exists(p16) and true or false;
end;

function u1.PlayerHasEquipped(p17, p18) -- Line: 125
    -- upvalues: u1 (copy)
    if u1.Exists(p17) then
        return p17.Type == p18.EquippedParachute;
    end;

    return false;
end;

function u1.PurchaseEffect(p19, p20, p21) -- Line: 137
    -- upvalues: u1 (copy)
    return u1.Equip(p19, p20, p21);
end;

function u1.Unequip(p22, p23, p24) -- Line: 144
    -- upvalues: u1 (copy)
    if not u1.Exists(p22) then
        return false;
    end;

    if p22.Type ~= p23.EquippedParachute then
        return false;
    end;

    p23.EquippedParachute = "None";

    return true;
end;

function u1.Equip(p25, p26, p27) -- Line: 159
    -- upvalues: u1 (copy)
    if not u1.Exists(p25) then
        return false;
    end;

    if not u1.PlayerHas(p25, p26) then
        return false;
    end;

    local Type = p25.Type;
    local EquippedParachute = p26.EquippedParachute;

    if p27 and EquippedParachute ~= "None" then
        u1.Unequip({
            Type = EquippedParachute
        }, p26, p27);
    end;

    p26.EquippedParachute = Type;

    return true;
end;

return u1;