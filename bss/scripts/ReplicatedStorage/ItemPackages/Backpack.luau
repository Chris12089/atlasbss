-- Decompiled with Potassium's decompiler.

local u1 = {};
local Backpacks = require(game.ReplicatedStorage.Backpacks);
local Events = require(game.ReplicatedStorage.Events);
local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);

function u1.Exists(p2) -- Line: 11
    -- upvalues: Backpacks (copy)
    local Type = p2.Type;

    if Type == nil then
        return false;
    end;

    return Backpacks.Exists(Type);
end;

function u1.PlayerHas(p3, p4) -- Line: 17
    -- upvalues: u1 (copy)
    if not p4 then
        return false;
    end;

    if not u1.Exists(p3) then
        return false;
    end;

    local Backpacks2 = p4.Backpacks;

    if Backpacks2 == nil then
        return false;
    end;

    for _, v in ipairs(Backpacks2) do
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
    -- upvalues: u1 (copy), Backpacks (copy)
    if u1.Exists(p6) then
        return Backpacks.GetStat(p6.Type, "Description");
    end;

    return nil;
end;

function u1.GetCost(p7, p8) -- Line: 38
    -- upvalues: u1 (copy), Backpacks (copy)
    return u1.Exists(p7) and {
        Category = "Honey",
        Amount = Backpacks.GetStat(p7.Type, "Cost")
    } or nil;
end;

function u1.CanGive(p9, p10) -- Line: 44
    -- upvalues: u1 (copy)
    if u1.Exists(p9) then
        return not u1.PlayerHas(p9, p10);
    end;

    return false;
end;

function u1.Give(p11, p12, p13) -- Line: 49
    -- upvalues: u1 (copy), Events (copy), AlertBoxes (copy)
    if not p12 then
        return false;
    end;

    if not u1.Exists(p11) then
        return false;
    end;

    if u1.PlayerHas(p11, p12) then
        return false;
    end;

    table.insert(p12.Backpacks, p11.Type);

    if not p11.Mute then
        if p13 then
            Events.ServerCall("ServerItemPackEvent", p13, "Give", p11);
        else
            AlertBoxes:Push("Received " .. p11.Type);
        end;
    end;

    return true;
end;

function u1.Take(p14, p15) -- Line: 74
    -- upvalues: u1 (copy)
    if not u1.PlayerHas(p14, p15) then
        return false;
    end;

    local Backpacks2 = p15.Backpacks;

    for i, v in ipairs(Backpacks2) do
        if v == p14.Type then
            table.remove(Backpacks2, i);

            return true;
        end;
    end;

    return false;
end;

local function unequipModel(p16, p17) -- Line: 87
    if p17 == nil then
        return true;
    end;

    local Character = p17.Character;

    if Character == nil then
        return true;
    end;

    local v18 = Character:FindFirstChild(p16);

    if v18 ~= nil then
        v18:Destroy();
    end;

    return true;
end;

local function equipModel(p19, p20) -- Line: 96
    -- upvalues: Backpacks (copy)
    if p20 ~= nil then
        local Character = p20.Character;

        if Character ~= nil then
            local v21 = Character:FindFirstChild(p19);

            if v21 ~= nil then
                v21:Destroy();
            end;
        end;
    end;

    if p20 == nil then
        return true;
    end;

    local Character = p20.Character;

    if Character == nil then
        return true;
    end;

    local v22 = Character:FindFirstChildOfClass("Humanoid");

    if v22 == nil then
        return true;
    end;

    v22:AddAccessory((Backpacks.Make(p19)));
end;

function u1.Equippable(p23) -- Line: 113
    -- upvalues: u1 (copy)
    return u1.Exists(p23) and true or false;
end;

function u1.PlayerHasEquipped(p24, p25) -- Line: 118
    -- upvalues: u1 (copy)
    if u1.Exists(p24) then
        return p24.Type == p25.EquippedBackpack;
    end;

    return false;
end;

function u1.PurchaseEffect(p26, p27, p28) -- Line: 130
    -- upvalues: u1 (copy)
    return u1.Equip(p26, p27, p28);
end;

function u1.Unequip(p29, p30, p31) -- Line: 137
    -- upvalues: u1 (copy)
    if not p30 then
        return false;
    end;

    if not u1.Exists(p29) then
        return false;
    end;

    local Type = p29.Type;

    if p30.EquippedBackpack ~= Type then
        return false;
    end;

    p30.EquippedBackpack = "None";

    if p31 ~= nil then
        local Character = p31.Character;

        if Character ~= nil then
            local v32 = Character:FindFirstChild(Type);

            if v32 ~= nil then
                v32:Destroy();
            end;
        end;
    end;

    return true;
end;

function u1.Equip(p33, p34, p35) -- Line: 152
    -- upvalues: u1 (copy), Backpacks (copy)
    if not p34 then
        return false;
    end;

    if not u1.Exists(p33) then
        return false;
    end;

    if not u1.PlayerHas(p33, p34) then
        return false;
    end;

    local Type = p33.Type;
    local EquippedBackpack = p34.EquippedBackpack;

    if p35 and EquippedBackpack == Type then
        if p35 ~= nil then
            local Character = p35.Character;

            if Character ~= nil then
                local v36 = Character:FindFirstChild(Type);

                if v36 ~= nil then
                    v36:Destroy();
                end;
            end;
        end;

        if p35 ~= nil then
            local Character = p35.Character;

            if Character ~= nil then
                local v37 = Character:FindFirstChildOfClass("Humanoid");

                if v37 ~= nil then
                    v37:AddAccessory((Backpacks.Make(Type)));
                end;
            end;
        end;

        return true;
    end;

    if p35 and EquippedBackpack ~= "None" then
        u1.Unequip({
            Type = EquippedBackpack
        }, p34, p35);
    end;

    p34.EquippedBackpack = Type;

    if p35 then
        local Pollen = p34.Pollen;
        local Capacity = require(game.ServerStorage.PollenTools).GetCapacity(p35);

        if Capacity < Pollen then
            p34.Pollen = Capacity;

            if p35 ~= nil then
                local _ = p35.leaderstats;
                local Pollen2 = p35.leaderstats:FindFirstChild("Pollen");

                if Pollen2 ~= nil then
                    Pollen2.Value = p34.Pollen;
                end;
            end;
        end;

        if p35 ~= nil then
            local Character = p35.Character;

            if Character ~= nil then
                local v38 = Character:FindFirstChild(Type);

                if v38 ~= nil then
                    v38:Destroy();
                end;
            end;
        end;

        if p35 ~= nil then
            local Character = p35.Character;

            if Character ~= nil then
                local v39 = Character:FindFirstChildOfClass("Humanoid");

                if v39 ~= nil then
                    v39:AddAccessory((Backpacks.Make(Type)));
                end;
            end;
        end;
    end;

    return true;
end;

return u1;