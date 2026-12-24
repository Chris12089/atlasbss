-- Decompiled with Potassium's decompiler.

local MemoryMatchGuiSlot = require(script.Parent.MemoryMatchGuiSlot);
require(script.Parent.MemoryMatchGuiTile);
local u1 = {};
u1.__index = u1;
local u2 = script.GuiGrid:Clone();

function u1.new(p3) -- Line: 21
    -- upvalues: u1 (copy), u2 (copy), MemoryMatchGuiSlot (copy)
    local v4 = p3 or {};
    local v5 = {};
    setmetatable(v5, u1);

    if v4.Stride then
        v4.StrideX = v4.StrideX or v4.Stride.X;
        v4.StrideY = v4.StrideY or v4.Stride.Y;
    end;

    v5.Alive = true;
    v5.NumCols = v4.NumCols or 1;
    v5.NumRows = v4.NumRows or 1;
    v5.StrideX = v4.StrideX or 1;
    v5.StrideY = v4.StrideY or 1;
    v5.InputActive = true;
    v5.PadX = v5.StrideX % 1 / 2;
    v5.PadY = v5.StrideY % 1 / 2;
    v5.TileSize = v4.TileSize or Vector2.new(32, 32);
    v5.Slots = nil;
    v5.SlotArray = {};
    v5.Obj = u2:Clone();
    v5.Obj.BackgroundTransparency = 1;
    v5.Obj.Size = UDim2.new(0, v5.TileSize.X * v5.StrideX * v5.NumCols, 0, v5.TileSize.Y * v5.StrideY * v5.NumRows);
    v5.SlotStage = u2:Clone();
    v5.SlotStage.BackgroundTransparency = 1;
    v5.SlotStage.Size = UDim2.new(0, v5.TileSize.X, 0, v5.TileSize.Y);
    v5.SlotStage.Parent = v5.Obj;
    v5.SlotStage.Position = UDim2.new(0, 0, 0, 0);
    v5.FloatStage = v5.SlotStage:Clone();
    v5.FloatStage.Parent = v5.Obj;
    v5.FloatStage.BackgroundTransparency = 1;
    v5.FloatStage.BackgroundColor3 = Color3.fromRGB(255, 0, 0);
    local v6 = {};

    for i = 1, v5.NumRows do
        local v7 = i;
        local v8 = {};

        for i2 = 1, v5.NumCols do
            local v9 = MemoryMatchGuiSlot.new({
                Y = v7,
                X = i2,
                Index = v5:SlotToIndex(i2, v7),
                Grid = v5
            });
            v9:SetPosition(v5:SlotToPos(i2, v7));
            v9:GetObj().Parent = v5.SlotStage;
            table.insert(v5.SlotArray, v9);
            v8[i2] = v9;
            local _ = i2;
        end;

        v6[v7] = v8;
    end;

    v5.Slots = v6;

    return v5;
end;

function u1.SetInputActive(p10, p11) -- Line: 119
    p10.InputActive = p11;
end;

function u1.GetObj(p12) -- Line: 123
    return p12.Obj;
end;

function u1.GetNumCols(p13) -- Line: 128
    return p13.NumCols;
end;

function u1.GetNumRows(p14) -- Line: 132
    return p14.NumRows;
end;

function u1.SlotToPos(p15, p16, p17) -- Line: 136
    return UDim2.new(p15.PadX + p15.StrideX * (p16 - 1), 0, p15.PadY + p15.StrideY * (p17 - 1), 0);
end;

function u1.SlotToIndex(p18, p19, p20) -- Line: 143
    return 1 + (p20 - 1) * p18.NumCols + (p19 - 1);
end;

function u1.IndexToSlot(p21, p22) -- Line: 154
    local v23 = math.floor((p22 - 1) / p21.NumCols) + 1;

    return 1 + (p22 - 1) % p21.NumCols, v23;
end;

function u1.CheckInputActive(p24) -- Line: 164
    return p24.InputActive;
end;

function u1.FirstEmptySlot(p25) -- Line: 168
    for _, v in ipairs(p25.SlotArray) do
        if not v:HasTile() then
            return v;
        end;
    end;

    return nil;
end;

function u1.GetSlot(p26, p27, p28) -- Line: 181
    return p26.Slots[p28][p27];
end;

function u1.GetTileAtIndex(p29, p30) -- Line: 186
    local v31, v32 = p29:IndexToSlot(p30);
    local Slot = p29:GetSlot(v31, v32);

    if Slot then
        return Slot:GetTile();
    end;

    return nil;
end;

function u1.AddTile(p33, p34, p35, p36) -- Line: 195
    local v37;

    if p35 then
        v37 = p33:GetSlot(p35, p36);
    else
        v37 = p33:FirstEmptySlot();
    end;

    if not v37 then
        return nil;
    end;

    v37:SetTile(p34);

    return v37;
end;

function u1.RemoveTileAt(p38, p39, p40) -- Line: 218
    local Slot = p38:GetSlot(p39, p40);

    if Slot then
        return Slot:RemoveTile();
    end;

    return nil;
end;

function u1.Destroy(p41) -- Line: 226
    if not p41.Alive then
        return;
    end;

    p41.Alive = false;

    for _, v in ipairs(p41.SlotArray) do
        v:Destroy();
    end;

    p41.Obj:Destroy();
end;

return u1;