-- Decompiled with Potassium's decompiler.

local MemoryMatchGuiTile = require(script.Parent.MemoryMatchGuiTile);
local u1 = {};
u1.__index = u1;
setmetatable(u1, MemoryMatchGuiTile);

function u1.new(p2) -- Line: 13
    -- upvalues: MemoryMatchGuiTile (copy), u1 (copy)
    local v3 = p2 or {};
    local v4 = MemoryMatchGuiTile.new(v3);
    setmetatable(v4, u1);
    v4.X = v3.X or 1;
    v4.Y = v3.Y or 1;
    v4.Index = v3.Index or 1;
    v4.Grid = v3.Grid;
    v4.Tile = nil;
    v4.Obj.Name = "MemoryMatchGuiSlot";
    v4.Card.ImageTransparency = 1;
    v4.Border.ImageTransparency = 1;
    v4.Content.ImageTransparency = 1;
    v4.Content.ObjImage.ImageTransparency = 1;

    return v4;
end;

function u1.HasTile(p5) -- Line: 44
    return p5.Tile ~= nil;
end;

function u1.GetIndex(p6) -- Line: 48
    return p6.Index;
end;

function u1.DestroyTile(p7) -- Line: 52
    if p7.Tile then
        local Tile = p7.Tile;
        Tile:Destroy();
        p7.Tile = nil;

        return Tile;
    end;
end;

function u1.RemoveTile(p8) -- Line: 61
    if p8.Tile then
        local Tile = p8.Tile;
        Tile:SetSlot(nil);
        Tile:GetObj().Parent = nil;
        p8.Tile = nil;

        return Tile;
    end;
end;

function u1.CheckInputActive(p9) -- Line: 73
    -- upvalues: MemoryMatchGuiTile (copy)
    if p9.Grid and not p9.Grid:CheckInputActive() then
        return false;
    end;

    return MemoryMatchGuiTile.CheckInputActive(p9);
end;

function u1.Destroy(p10, p11) -- Line: 79
    -- upvalues: MemoryMatchGuiTile (copy)
    p10:DestroyTile();
    MemoryMatchGuiTile.Destroy(p10);
end;

function u1.GetTile(p12) -- Line: 84
    return p12.Tile;
end;

function u1.SetTile(p13, p14) -- Line: 88
    if p13:HasTile() then
        p13:DestroyTile();
    end;

    p13.Tile = p14;
    p14:SetSlot(p13);
    p13:AddContent(p14.Obj);
end;

return u1;