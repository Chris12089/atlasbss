-- Decompiled with Potassium's decompiler.

local u1 = {};
local CubSkins = require(game.ReplicatedStorage.Cubs.CubSkins);
local StatTools = require(game.ReplicatedStorage.StatTools);
local Events = require(game.ReplicatedStorage.Events);
local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);

function u1.Exists(p2) -- Line: 15
    -- upvalues: CubSkins (copy)
    local Type = p2.Type;

    if Type == nil then
        return false;
    end;

    return CubSkins.GetType(Type) ~= nil;
end;

function u1.PlayerHas(p3, p4) -- Line: 21
    -- upvalues: u1 (copy), StatTools (copy)
    if not p4 then
        return false;
    end;

    if u1.Exists(p3) then
        return StatTools.HasCubSkin(p4, p3.Type);
    end;

    print("does not exist", p3);

    return false;
end;

function u1.Title(p5) -- Line: 35
    -- upvalues: u1 (copy)
    if u1.Exists(p5) then
        return p5.Type == "Black" and "Cub Buddy" or p5.Type .. " Cub Skin";
    end;

    return nil;
end;

function u1.Description(p6) -- Line: 46
    -- upvalues: u1 (copy)
    return u1.Exists(p6) and "A baby bear who follows you around, collecting Tokens and occasionally granting gifts!" or nil;
end;

function u1.GetCost(p7, p8) -- Line: 51
    return p7.Type == "Black" and {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 2000
    } or nil;
end;

function u1.CanGive(p9, p10) -- Line: 63
    -- upvalues: u1 (copy)
    if u1.Exists(p9) then
        return not u1.PlayerHas(p9, p10);
    end;

    return false;
end;

function u1.CanPurchase(p11, p12) -- Line: 69
    -- upvalues: u1 (copy)
    if p11.Type == "Black" then
        return not u1.PlayerHas(p11, p12);
    end;

    return false;
end;

function u1.Give(p13, p14, p15) -- Line: 77
    -- upvalues: u1 (copy), AlertBoxes (copy), Events (copy)
    if not u1.Exists(p13) then
        return false;
    end;

    local v16 = not p15 and (p13.Type == "Black" and "+1 Cub Buddy" or nil);

    if v16 then
        local v17 = p13.VisibleSource or p13.Source;

        if v17 and not p13.SilenceSource then
            v16 = v16 .. " (from " .. v17 .. ")";
        end;

        AlertBoxes:Push(v16, nil, nil, p13.Logged ~= nil and p13.Logged ~= true, false);
    end;

    if u1.PlayerHas(p13, p14) then
        print("player already has ", p13);

        return false;
    end;

    if p15 then
        local CubManager = require(game.ServerStorage.CubManager);

        if CubManager.GetEquippedCubFile(p15) then
            CubManager.GiveSkin(p15, p13.Type);
        elseif p13.Type == "Black" then
            CubManager.GiveNewCub(p15, "Basic", p13.Type, false);
            local TypesInBookMap, _, v18 = require(game.ReplicatedStorage.Stickers).GetTypesInBookMap(p14);

            if v18["Cub Skin"] and v18["Cub Skin"] > 0 then
                local CubSkins2 = require(game.ReplicatedStorage.Cubs.CubSkins);

                for i, _ in pairs(CubSkins2.GetTypes()) do
                    if i ~= "Black" then
                        local v19 = i .. " Cub Skin";

                        if TypesInBookMap[v19] and TypesInBookMap[v19] > 0 then
                            print("gave skin for CUB ", i);
                            CubManager.GiveSkin(p15, i);
                        end;
                    end;
                end;
            end;
        else
            CubManager.GiveSkin(p15, p13.Type);
        end;

        if not p13.Mute then
            Events.ServerCall("ServerItemPackEvent", p15, "Give", p13);
        end;
    end;

    return true;
end;

function u1.Take(p20, p21, p22) -- Line: 177
    -- upvalues: u1 (copy), StatTools (copy)
    if not u1.PlayerHas(p20, p21) then
        return false;
    end;

    if u1.PlayerHasEquipped(p20, p21, p22) then
        u1.Unequip(p20, p21, p22);
    end;

    StatTools.RemoveCubSkin(p21, p20.Type);

    return false;
end;

function u1.Equippable(p23) -- Line: 196
    -- upvalues: u1 (copy)
    return u1.Exists(p23) and true or false;
end;

function u1.PlayerHasEquipped(p24, p25) -- Line: 201
    -- upvalues: u1 (copy), StatTools (copy)
    if not u1.Exists(p24) then
        return false;
    end;

    local EquippedCubFile = StatTools.GetEquippedCubFile(p25);

    if EquippedCubFile then
        return EquippedCubFile.Skin == p24.Type;
    end;

    return false;
end;

function u1.PurchaseEffect(p26, p27, p28) -- Line: 216
    -- upvalues: u1 (copy)
    if p28 and p26.Type == "Black" then
        require(game.ServerStorage.PlayerTools).SetFlag(p28, "CubFromTickets");
    end;

    return u1.Equip(p26, p27, p28);
end;

function u1.Unequip(p29, p30, p31) -- Line: 231
    -- upvalues: u1 (copy)
    if not u1.Exists(p29) then
        return false;
    end;

    local _ = p29.Type;

    if p31 then
        require(game.ServerStorage.CubManager).EquipSkin(p31, "Black", true);
    end;

    return true;
end;

function u1.Equip(p32, p33, p34) -- Line: 249
    -- upvalues: u1 (copy)
    print("equipping cub ", p32);

    if not u1.Exists(p32) then
        return false;
    end;

    if p32.Type ~= "Black" and not u1.PlayerHas({
        Category = "CubBuddy",
        Type = "Black"
    }, p33) then
        print("player doesnt have black cub?");

        return false;
    end;

    if u1.PlayerHas(p32, p33) then
        if p34 then
            print("equipping cub 2 ", p32);
            require(game.ServerStorage.CubManager).EquipSkin(p34, p32.Type, true);
        end;

        return true;
    end;

    print("player doesnt have cub", p32);

    return false;
end;

return u1;