-- Decompiled with Potassium's decompiler.

local GuiTile = require(script.Parent.GuiTile);
local u1 = {};
u1.__index = u1;
setmetatable(u1, GuiTile);

function u1.new(p2) -- Line: 13
    -- upvalues: GuiTile (copy), u1 (copy)
    local v3 = p2 or {};
    local v4 = GuiTile.new(v3);
    setmetatable(v4, u1);
    v4.X = v3.X or 1;
    v4.Y = v3.Y or 1;
    v4.Index = v3.Index or 1;
    v4.Grid = v3.Grid;
    v4.Tile = nil;
    v4.Obj.Name = "GuiSlot";

    if not v4.Simple then
        v4.Card.ImageTransparency = 1;
        v4.Border.ImageTransparency = 1;
        v4.Content.ImageTransparency = 1;
        v4.Content.ObjImage.ImageTransparency = 1;
    end;

    return v4;
end;

function u1.HasTile(p5) -- Line: 46
    return p5.Tile ~= nil;
end;

function u1.GetIndex(p6) -- Line: 50
    return p6.Index;
end;

function u1.DestroyTile(p7) -- Line: 54
    if p7.Tile then
        local Tile = p7.Tile;
        Tile:Destroy(true);
        p7.Tile = nil;

        return Tile;
    end;
end;

function u1.RemoveTile(p8, p9) -- Line: 64
    if p8.Tile then
        local Tile = p8.Tile;
        Tile:SetSlot(nil);

        if not p9 then
            print("destroying tile");
            Tile:GetObj().Parent = nil;
        end;

        p8.Tile = nil;

        return Tile;
    end;
end;

function u1.CheckInputActive(p10) -- Line: 80
    -- upvalues: GuiTile (copy)
    if p10.Grid and not p10.Grid:CheckInputActive() then
        return false;
    end;

    return GuiTile.CheckInputActive(p10);
end;

function u1.Destroy(p11, p12) -- Line: 86
    -- upvalues: GuiTile (copy)
    p11:DestroyTile();
    GuiTile.Destroy(p11);
end;

function u1.GetTile(p13) -- Line: 91
    return p13.Tile;
end;

function u1.GrabTile(p14) -- Line: 96
    if not p14.Tile then
        return;
    end;

    p14:AddContent(p14.Tile.Obj);
    p14.Tile.Position = UDim2.new(0, 0, 0, 0);
end;

function u1.SetTile(p15, p16, p17) -- Line: 102
    if p15:HasTile() then
        p15:DestroyTile();
    end;

    p15.Tile = p16;
    p16:SetSlot(p15);

    if not p17 then
        p15:AddContent(p16.Obj);
    end;
end;

return u1;