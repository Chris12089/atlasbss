-- Decompiled with Potassium's decompiler.

local u1 = {};
local Amulets = require(game.ReplicatedStorage.Amulets);

function u1.Exists(p2) -- Line: 14
    -- upvalues: Amulets (copy)
    if not p2.Type then
        return nil;
    end;

    local v3;

    if p2.Mods == nil then
        v3 = false;
    else
        v3 = Amulets.Exists(p2.Type);
    end;

    return v3;
end;

function u1.CanPurchase(p4, p5) -- Line: 20
    return false;
end;

function u1.PlayerHas(p6, p7) -- Line: 24
    -- upvalues: u1 (copy), Amulets (copy)
    if not u1.Exists(p6) then
        return false;
    end;

    local Amulets2 = p7.Amulets;

    if not Amulets2 then
        Amulets2 = {};
        p7.Amulets = Amulets2;
    end;

    local Type = p6.Type;
    local v8 = Amulets2[Amulets.GetGroup(Type)];

    if v8 then
        return Type == v8.Type;
    end;

    return false;
end;

function u1.Title(p9) -- Line: 43
    -- upvalues: u1 (copy)
    if u1.Exists(p9) then
        return p9.Type;
    end;

    return nil;
end;

function u1.Description(p10) -- Line: 48
    -- upvalues: u1 (copy), Amulets (copy)
    if u1.Exists(p10) then
        return Amulets.ModsDescription(p10);
    end;

    return nil;
end;

function u1.CanGive(p11, p12) -- Line: 59
    -- upvalues: u1 (copy)
    local v13;

    if p12 == nil then
        v13 = false;
    else
        v13 = u1.Exists(p11);
    end;

    return v13;
end;

function u1.GetCost(p14, p15) -- Line: 63
    return nil;
end;

function u1.Give(p16, p17, p18) -- Line: 67
    if p18 then
        require(game.ServerStorage.AmuletManager).GiveAmulet(p18, p16);
    end;

    return true;
end;

function u1.Take(p19, p20, p21) -- Line: 87
    -- upvalues: u1 (copy)
    if not u1.PlayerHas(p19, p20) then
        return false;
    end;

    if p21 then
        require(game.ServerStorage.AmuletManager).TakeAmulet(p21, p19);
    end;
end;

function u1.Icon(p22) -- Line: 101
    -- upvalues: Amulets (copy)
    if not p22.Type then
        return nil;
    end;

    local TypeDef = Amulets.GetTypeDef(p22.Type);

    if TypeDef then
        return TypeDef.Icon;
    end;

    return nil;
end;

function u1.Equippable(p23) -- Line: 108
    return false;
end;

function u1.PlayerHasEquipped(p24, p25) -- Line: 112
    return false;
end;

function u1.PurchaseEffect(p26, p27, p28) -- Line: 116
    return false;
end;

function u1.Unequip(p29, p30, p31) -- Line: 120
    return false;
end;

return u1;