-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new() -- Line: 12
    -- upvalues: u1 (copy)
    local v2 = {
        File = nil,
        IDs = nil,
        BX = nil,
        BY = nil
    };
    setmetatable(v2, u1);

    return v2;
end;

function u1.FromData(p3) -- Line: 30
    -- upvalues: u1 (copy)
    setmetatable(p3, u1);

    if p3.File then
        require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(p3.File);
    end;

    return p3;
end;

function u1.HasBeequip(p4) -- Line: 51
    return p4.IDs ~= nil;
end;

function u1.IsEquipped(p5) -- Line: 56
    if not p5:HasBeequip() then
        return false;
    end;

    local v6;

    if p5.BX == nil then
        v6 = false;
    else
        v6 = p5.BY ~= nil;
    end;

    return v6;
end;

function u1.BeequipEquals(p7, p8) -- Line: 65
    if p7:HasBeequip() then
        return p8:Equals(p7);
    end;

    return false;
end;

function u1.FetchBeeFile(p9, p10) -- Line: 75
    if not p9:HasBeequip() then
        return nil;
    end;

    if p9.File then
        return nil;
    end;

    local BX = p9.BX;

    if not BX then
        return nil;
    end;

    local BY = p9.BY;

    if BY then
        return require(game.ReplicatedStorage.HoneycombFileTools).GetBeeFile(p10.Honeycomb, BX, BY);
    end;

    return nil;
end;

function u1.FetchBeequip(p11, p12, p13) -- Line: 103
    if not p11:HasBeequip() then
        return nil;
    end;

    local File = p11.File;

    if File then
        return File, nil;
    end;

    local v14 = p11:FetchBeeFile(p12);

    if not v14 then
        return nil;
    end;

    local Equips = v14.Equips;

    if not Equips then
        return nil;
    end;

    local _ = p11.IDs;
    local BeequipFile = require(game.ReplicatedStorage.Beequips.BeequipFile);

    for i, v in ipairs(Equips) do
        local v15 = BeequipFile.FromData(v);

        if v15:Equals(p11) then
            if p13 then
                v15:Unequip(v14, false, i);
                p11.File = v15;
                p11.BX = nil;
                p11.BY = nil;
            end;

            return v15, v14;
        end;
    end;

    return nil;
end;

function u1.SetBeequip(p16, p17) -- Line: 161
    p16.File = p17;
    p16.BX = nil;
    p16.BY = nil;

    if p17 == nil then
        p16.IDs = nil;

        return;
    end;

    require(script.Parent.BeequipFile);
    p16.IDs = p17:CloneIDs();
end;

function u1.Equip(p18, p19, p20, p21) -- Line: 187
    if not p18:HasBeequip() then
        return false, "Case entry has no beequip";
    end;

    local v22 = p18:FetchBeequip(p19);
    local BeeFile = require(game.ReplicatedStorage.HoneycombFileTools).GetBeeFile(p19.Honeycomb, p20, p21);

    if not BeeFile then
        return false, "There is no bee at position " .. p20 .. "," .. p21;
    end;

    local TypeDef = v22:GetTypeDef();

    if not TypeDef then
        return false, "Error: Invalid Beequip Type";
    end;

    if TypeDef.EquipLimit and require(game.ReplicatedStorage.Beequips).CountEquippedByType(p19, TypeDef.Name) >= TypeDef.EquipLimit then
        return false, "Equip limit for " .. tostring(TypeDef.DisplayName) .. " exceeded (Max " .. tostring(TypeDef.EquipLimit) .. ")";
    end;

    local v23, v24 = v22:CanEquipToBee(BeeFile);

    if not v23 then
        return false, v24, BeeFile;
    end;

    p18:Unequip(p19);
    v22:Equip(BeeFile);
    p18.File = nil;
    p18.BX = p20;
    p18.BY = p21;

    return true, nil, BeeFile;
end;

function u1.Unequip(p25, p26) -- Line: 237
    local v27, v28 = p25:FetchBeequip(p26, true);

    if not v27 then
        return false, v28;
    end;

    p25.BX = nil;
    p25.BY = nil;
    p25.File = v27;

    return true, v28;
end;

function u1.Discard(p29, p30) -- Line: 256
    local v31, v32 = p29:FetchBeequip(p30, true);

    if not v31 then
        return false, nil, nil;
    end;

    if v31:GetTypeDef().Permanent then
        require(script.Parent).AddBeequipToPlayerStorage(p30, v31);
    end;

    local Case = p30.Beequips.Case;
    local v33 = nil;

    for i, v in ipairs(Case) do
        if v == p29 then
            v33 = i;
            break;
        end;
    end;

    if v33 then
        table.remove(Case, v33);
    else
        warn("COULD NOT FIND CASE ENTRY MATCH FOR DISCARDED CASE ENTRY");
    end;

    return true, v32, v31;
end;

return u1;