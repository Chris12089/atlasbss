-- Decompiled with Potassium's decompiler.

local u1 = {};
local Collectors = require(game.ReplicatedStorage.Collectors);
local Events = require(game.ReplicatedStorage.Events);
local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);

function u1.Exists(p2) -- Line: 10
    -- upvalues: Collectors (copy)
    local Type = p2.Type;

    if Type == nil then
        return false;
    end;

    return Collectors.Exists(Type);
end;

function u1.PlayerHas(p3, p4) -- Line: 16
    -- upvalues: u1 (copy)
    if not p4 then
        return false;
    end;

    if not u1.Exists(p3) then
        return false;
    end;

    local Collectors2 = p4.Collectors;

    if Collectors2 == nil then
        return false;
    end;

    for _, v in ipairs(Collectors2) do
        if v == p3.Type then
            return true;
        end;
    end;

    return false;
end;

function u1.Title(p5) -- Line: 27
    -- upvalues: u1 (copy)
    if u1.Exists(p5) then
        return p5.Type;
    end;

    return nil;
end;

function u1.Description(p6) -- Line: 32
    -- upvalues: u1 (copy), Collectors (copy)
    if u1.Exists(p6) then
        return Collectors.GetStat(p6.Type, "Description");
    end;

    return nil;
end;

function u1.CanGive(p7, p8) -- Line: 37
    -- upvalues: u1 (copy)
    if u1.Exists(p7) then
        return not u1.PlayerHas(p7, p8);
    end;

    return false;
end;

function u1.CheckRequirements(p9, p10) -- Line: 43
    -- upvalues: Collectors (copy)
    local v11 = Collectors.Get(p9.Type);

    if v11.Restricted then
        return false;
    end;

    return (not v11.Requirements or require(game.ReplicatedStorage.StatTools).CheckReqs(p10, v11.Requirements)) and true or false;
end;

function u1.GetCost(p12, p13) -- Line: 71
    -- upvalues: u1 (copy), Collectors (copy)
    if not u1.Exists(p12) then
        return nil;
    end;

    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        return nil;
    end;

    local v14 = {
        Category = "Honey",
        Amount = Collectors.GetStat(p12.Type, "Cost")
    };

    if not Collectors.Get(p12.Type).Ingredients then
        return v14;
    end;

    local v15 = { v14 };
    local v16 = Collectors.Get(p12.Type);

    for _, v in ipairs(v16.Ingredients) do
        table.insert(v15, {
            Category = "Eggs",
            Type = v[1],
            Amount = v[2]
        });
    end;

    return v15;
end;

function u1.Give(p17, p18, p19) -- Line: 150
    -- upvalues: u1 (copy), Events (copy), AlertBoxes (copy)
    if not p18 then
        return false;
    end;

    if not u1.Exists(p17) then
        return false;
    end;

    if u1.PlayerHas(p17, p18) then
        return false;
    end;

    table.insert(p18.Collectors, p17.Type);

    if not p17.Mute then
        if p19 then
            Events.ServerCall("ServerItemPackEvent", p19, "Give", p17);
        else
            AlertBoxes:Push("Received " .. p17.Type);
        end;
    end;

    return true;
end;

function u1.CanPurchase(p20, p21, p22) -- Line: 174
    -- upvalues: u1 (copy)
    if u1.Exists(p20) then
        return u1.CheckRequirements(p20, p21, p22) and true or false;
    end;

    return false;
end;

function u1.Take(p23, p24) -- Line: 188
    -- upvalues: u1 (copy)
    if not u1.PlayerHas(p23, p24) then
        return false;
    end;

    local Collectors2 = p24.Collectors;

    for i, v in ipairs(Collectors2) do
        if v == p23.Type then
            table.remove(Collectors2, i);

            return true;
        end;
    end;

    return false;
end;

local function unequipModel(p25, p26) -- Line: 202
    if p26 == nil then
        return true;
    end;

    local Character = p26.Character;

    if Character == nil then
        return true;
    end;

    local v27 = Character:FindFirstChild(p25, true);

    if v27 then
        v27:Destroy();
    end;

    return true;
end;

local function equipModel(p28, p29) -- Line: 233
    -- upvalues: Collectors (copy)
    if p29 ~= nil then
        local Character = p29.Character;
        local v30 = Character ~= nil and Character:FindFirstChild(p28, true);

        if v30 then
            v30:Destroy();
        end;
    end;

    if p29 == nil then
        return true;
    end;

    local Character = p29.Character;

    if Character == nil then
        return true;
    end;

    if Character:FindFirstChildOfClass("Humanoid") == nil then
        return true;
    end;

    Collectors.Make(p28).Parent = Character;

    return true;
end;

function u1.Equippable(p31) -- Line: 255
    -- upvalues: u1 (copy)
    return u1.Exists(p31) and true or false;
end;

function u1.PlayerHasEquipped(p32, p33) -- Line: 262
    -- upvalues: u1 (copy)
    if u1.Exists(p32) then
        return p32.Type == p33.EquippedCollector;
    end;

    return false;
end;

function u1.PurchaseEffect(p34, p35, p36) -- Line: 276
    -- upvalues: u1 (copy)
    return u1.Equip(p34, p35, p36);
end;

function u1.Unequip(p37, p38, p39, p40, p41) -- Line: 291
    -- upvalues: u1 (copy), Collectors (copy)
    if not p38 then
        return false;
    end;

    if not u1.Exists(p37) then
        return false;
    end;

    local Type = p37.Type;

    if p38.EquippedCollector ~= Type then
        return false;
    end;

    p38.EquippedCollector = "None";
    local v42 = Collectors.Get(p37.Type);

    if p39 then
        if not p41 and v42.BuffsToRemoveOnUnequip then
            local PlayerTools = require(game.ServerStorage.PlayerTools);

            for _, v in ipairs(v42.BuffsToRemoveOnUnequip) do
                PlayerTools.RemoveBuff(p39, v);
            end;
        end;
    else
        if v42.OnClientUnequip then
            v42.OnClientUnequip();
        end;

        require(game.ReplicatedStorage.Collectors.LocalCollect).StopAnim();
    end;

    if p39 ~= nil then
        local Character = p39.Character;
        local v43 = Character ~= nil and Character:FindFirstChild(Type, true);

        if v43 then
            v43:Destroy();
        end;
    end;

    return true;
end;

function u1.Equip(p44, p45, p46) -- Line: 336
    -- upvalues: u1 (copy), Collectors (copy), Events (copy)
    if not p45 then
        return false;
    end;

    if not u1.Exists(p44) then
        return false;
    end;

    if not u1.PlayerHas(p44, p45) then
        return false;
    end;

    if not u1.CheckRequirements(p44, p45) then
        return false;
    end;

    local Type = p44.Type;
    local EquippedCollector = p45.EquippedCollector;

    if EquippedCollector ~= Type and EquippedCollector ~= "None" then
        u1.Unequip({
            Type = EquippedCollector
        }, p45, p46, Type);
    end;

    if p46 then
        if EquippedCollector == Type then
            if p46 ~= nil then
                local Character = p46.Character;
                local v47 = Character ~= nil and Character:FindFirstChild(Type, true);

                if v47 then
                    v47:Destroy();
                end;
            end;

            if p46 ~= nil then
                local Character = p46.Character;

                if Character ~= nil and Character:FindFirstChildOfClass("Humanoid") ~= nil then
                    Collectors.Make(Type).Parent = Character;
                end;
            end;

            return true;
        end;

        local v48 = Collectors.Get(p44.Type);

        if v48.BuffsToRemoveOnEquip then
            local PlayerTools = require(game.ServerStorage.PlayerTools);

            for _, v in ipairs(v48.BuffsToRemoveOnEquip) do
                PlayerTools.RemoveBuff(p46, v);
            end;
        end;

        p45.EquippedCollector = Type;

        if p46 ~= nil then
            local Character = p46.Character;
            local v49 = Character ~= nil and Character:FindFirstChild(Type, true);

            if v49 then
                v49:Destroy();
            end;
        end;

        if p46 ~= nil then
            local Character = p46.Character;

            if Character ~= nil and Character:FindFirstChildOfClass("Humanoid") ~= nil then
                Collectors.Make(Type).Parent = Character;
            end;
        end;

        Events.ServerCall("ServerItemPackEvent", p46, "Equip", p44);
    else
        p45.EquippedCollector = Type;
        local v50 = Collectors.Get(Type);

        if v50.OnClientEquip then
            v50.OnClientEquip();
        end;

        require(game.ReplicatedStorage.Collectors.LocalCollect).PlayIdleAnim();
    end;

    return true;
end;

function u1.PurchaseRequirements(p51, p52) -- Line: 401
    -- upvalues: u1 (copy), Collectors (copy)
    if u1.Exists(p51) then
        return Collectors.Get(p51.Type).Requirements;
    end;

    return nil;
end;

return u1;