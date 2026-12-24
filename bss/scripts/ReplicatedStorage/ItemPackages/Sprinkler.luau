-- Decompiled with Potassium's decompiler.

local u1 = {};
local Sprinklers = require(game.ReplicatedStorage.Sprinklers);
local Events = require(game.ReplicatedStorage.Events);
local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);

function u1.Exists(p2) -- Line: 11
    -- upvalues: Sprinklers (copy)
    local Type = p2.Type;

    if Type == nil then
        return false;
    end;

    return Sprinklers.Exists(Type);
end;

function u1.PlayerHas(p3, p4) -- Line: 17
    -- upvalues: u1 (copy)
    if not p4 then
        return false;
    end;

    if not u1.Exists(p3) then
        return false;
    end;

    local Sprinklers2 = p4.Sprinklers;

    if Sprinklers2 == nil then
        return false;
    end;

    for _, v in ipairs(Sprinklers2) do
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
    -- upvalues: u1 (copy), Sprinklers (copy)
    if u1.Exists(p6) then
        return Sprinklers.GetStat(p6.Type, "Description");
    end;

    return nil;
end;

function u1.PurchaseRequirements(p7, p8) -- Line: 38
    -- upvalues: u1 (copy), Sprinklers (copy)
    if u1.Exists(p7) then
        return Sprinklers.Get(p7.Type).Requirements;
    end;

    return nil;
end;

function u1.GetCost(p9, p10) -- Line: 57
    -- upvalues: u1 (copy), Sprinklers (copy)
    if u1.Exists(p9) then
        return require(game.ReplicatedFirst.PlaceInfo).PlaceType ~= "Classic Minigame" and {
            Category = "Honey",
            Amount = Sprinklers.GetStat(p9.Type, "Cost")
        } or nil;
    end;

    return nil;
end;

function u1.CanGive(p11, p12) -- Line: 70
    -- upvalues: u1 (copy)
    if u1.Exists(p11) then
        return not u1.PlayerHas(p11, p12);
    end;

    return false;
end;

function u1.Give(p13, p14, p15) -- Line: 75
    -- upvalues: u1 (copy), Events (copy), AlertBoxes (copy)
    if not u1.Exists(p13) then
        return false;
    end;

    if u1.PlayerHas(p13, p14) then
        return false;
    end;

    table.insert(p14.Sprinklers, p13.Type);

    if not p13.Mute then
        if p15 then
            Events.ServerCall("ServerItemPackEvent", p15, "Give", p13);
        else
            AlertBoxes:Push("Received " .. p13.Type);
        end;
    end;

    return true;
end;

function u1.Take(p16, p17) -- Line: 98
    -- upvalues: u1 (copy)
    if not u1.PlayerHas(p16, p17) then
        return false;
    end;

    local Sprinklers2 = p17.Sprinklers;

    for i, v in ipairs(Sprinklers2) do
        if v == p16.Type then
            table.remove(Sprinklers2, i);

            return true;
        end;
    end;

    return false;
end;

function u1.Equippable(p18) -- Line: 111
    -- upvalues: u1 (copy)
    return u1.Exists(p18) and true or false;
end;

function u1.PlayerHasEquipped(p19, p20) -- Line: 116
    -- upvalues: u1 (copy)
    if u1.Exists(p19) then
        return p19.Type == p20.EquippedSprinkler;
    end;

    return false;
end;

function u1.PurchaseEffect(p21, p22, p23) -- Line: 128
    -- upvalues: u1 (copy)
    return u1.Equip(p21, p22, p23);
end;

function u1.Unequip(p24, p25, p26) -- Line: 134
    -- upvalues: u1 (copy)
    if not u1.Exists(p24) then
        return false;
    end;

    if p24.Type ~= p25.EquippedSprinkler then
        return false;
    end;

    p25.EquippedSprinkler = "None";

    if p26 then
        require(game.ServerStorage.SprinklerManager).DestroyForPlayer(p26);
    end;

    return true;
end;

function u1.Equip(p27, p28, p29) -- Line: 155
    -- upvalues: u1 (copy)
    if not u1.Exists(p27) then
        return false;
    end;

    if not u1.PlayerHas(p27, p28) then
        return false;
    end;

    local Type = p27.Type;
    local _ = p28.EquippedSprinkler;
    p28.EquippedSprinkler = Type;

    if p29 then
        require(game.ServerStorage.SprinklerManager).DestroyForPlayer(p29);
        local _ = Type == "None";

        if not p28.Eggs.SprinklerBuilder or p28.Eggs.SprinklerBuilder <= 0 then
            require(game.ReplicatedStorage.ItemPackages).Give({
                Category = "Eggs",
                Type = "SprinklerBuilder",
                Amount = 1
            }, p28, p29);
        end;
    end;

    return true;
end;

return u1;