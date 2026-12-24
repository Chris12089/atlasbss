-- Decompiled with Potassium's decompiler.

local u1 = {};
local XmasOrnamentTypes = require(game.ReplicatedStorage.XmasOrnamentTypes);
local XmasTreeTools = require(game.ReplicatedStorage.XmasTreeTools);
require(game.ReplicatedStorage.StatTools);
local Events = require(game.ReplicatedStorage.Events);
require(game.ReplicatedStorage.AlertBoxes);

function u1.Exists(p2) -- Line: 20
    -- upvalues: XmasOrnamentTypes (copy)
    local Type = p2.Type;

    if Type == nil then
        return false;
    end;

    return XmasOrnamentTypes.GetByName(Type) ~= nil;
end;

function u1.PlayerHas(p3, p4) -- Line: 27
    -- upvalues: u1 (copy), XmasTreeTools (copy)
    if not p4 then
        return false;
    end;

    if u1.Exists(p3) then
        return XmasTreeTools.StatsHasOrnament(p4, p3.Type);
    end;

    return false;
end;

function u1.Title(p5) -- Line: 36
    -- upvalues: u1 (copy)
    if u1.Exists(p5) then
        return p5.Type .. " Ornament";
    end;

    return nil;
end;

function u1.Description(p6) -- Line: 41
    -- upvalues: u1 (copy), XmasOrnamentTypes (copy)
    if u1.Exists(p6) then
        return XmasOrnamentTypes.GetByName(p6.Type).Desc;
    end;

    return nil;
end;

function u1.GetCost(p7, p8) -- Line: 46
    return nil;
end;

function u1.CanGive(p9, p10) -- Line: 52
    -- upvalues: u1 (copy)
    return u1.Exists(p9) and true or false;
end;

function u1.CanPurchase(p11) -- Line: 60
    return false;
end;

function u1.Give(p12, p13, p14) -- Line: 64
    -- upvalues: u1 (copy), XmasTreeTools (copy), XmasOrnamentTypes (copy), Events (copy)
    if not u1.Exists(p12) then
        return false;
    end;

    XmasTreeTools.GiveStatsOrnament(p13, p12.Type);

    if p14 then
        require(game.ServerStorage.XmasTreeManager).Update(p14);

        if p14.Character then
            local ByName = XmasOrnamentTypes.GetByName(p12.Type);
            require(game.ServerStorage.CharacterGui).DisplayPopUp(p14.Character, ByName.Icon, "LargeLongDisplay");
        end;

        Events.ServerCall("ServerItemPackEvent", p14, "Give", p12);
    else
        local v15 = "+1 " .. u1.Title(p12);
        local v16 = p12.VisibleSource or p12.Source;

        if v16 and not p12.SilenceSource then
            v15 = v15 .. " (from " .. v16 .. ")";
        end;

        local v17 = p12.Logged == nil and true or p12.Logged == true;
        require(game.ReplicatedStorage.AlertBoxes):Push(v15, nil, nil, not v17, false);
        XmasTreeTools.LocalQuestCompleteAnimation(p12.Type);
    end;

    return true;
end;

function u1.Take(p18, p19, p20) -- Line: 137
    -- upvalues: u1 (copy)
    if not u1.PlayerHas(p18, p19) then
        return false;
    end;

    print("ability to take away ornaments not implemented");

    return false;
end;

function u1.Equippable(p21) -- Line: 153
    return false;
end;

function u1.PlayerHasEquipped(p22, p23) -- Line: 157
    return false;
end;

function u1.PurchaseEffect(p24, p25, p26) -- Line: 164
    return false;
end;

function u1.Unequip(p27, p28, p29) -- Line: 169
    return false;
end;

function u1.Equip(p30, p31, p32) -- Line: 174
    return false;
end;

function u1.Icon(p33) -- Line: 182
    -- upvalues: u1 (copy), XmasOrnamentTypes (copy)
    if u1.Exists(p33) then
        return XmasOrnamentTypes.GetByName(p33.Type).Icon;
    end;

    return nil;
end;

return u1;