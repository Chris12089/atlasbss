-- Decompiled with Potassium's decompiler.

local GuiSlot = require(script.Parent.GuiSlot);
require(script.Parent.GuiTile);
local u1 = {};
u1.__index = u1;
local u2 = script.GuiGrid:Clone();

function u1.new(p3) -- Line: 21
    -- upvalues: u1 (copy), u2 (copy), GuiSlot (copy)
    local v4 = p3 or {};
    local v5 = {};
    setmetatable(v5, u1);

    if v4.Stride then
        if type(v4.Stride) == "number" then
            v4.StrideX = v4.StrideX or v4.Stride;
            v4.StrideY = v4.StrideY or v4.Stride;
        else
            v4.StrideX = v4.StrideX or v4.Stride.X;
            v4.StrideY = v4.StrideY or v4.Stride.Y;
        end;
    end;

    v5.Alive = true;
    v5.NumCols = v4.NumCols or 1;
    v5.NumRows = v4.NumRows or 1;
    v5.NumSlots = v5.NumCols * v5.NumRows;
    v5.SlotSizeX = v4.NumCols;
    v5.SlotSizeY = v4.NumRows;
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
    local v6 = v5.Obj:Clone();
    v6.Parent = v5.Obj;
    v6.Name = "GridBackStage";
    v5.BackStage = v6;
    v5.SlotStage = u2:Clone();
    v5.SlotStage.Name = "GridSlotStage";
    v5.SlotStage.BackgroundTransparency = 1;
    v5.SlotStage.Size = UDim2.new(v5.TileSize.X / v5.Obj.Size.X.Offset, 0, v5.TileSize.Y / v5.Obj.Size.Y.Offset, 0);
    v5.SlotStage.Parent = v5.Obj;
    v5.SlotStage.Position = UDim2.new(0, 0, 0, 0);
    v5.FloatStage = v5.SlotStage:Clone();
    v5.FloatStage.Name = "GridFloatStage";
    v5.FloatStage.Parent = v5.Obj;
    v5.FloatStage.BackgroundTransparency = 1;
    v5.FloatStage.BackgroundColor3 = Color3.fromRGB(255, 0, 0);
    local v7 = {};

    for i = 1, v5.NumRows do
        local v8 = i;
        local v9 = {};

        for i2 = 1, v5.NumCols do
            local v10 = GuiSlot.new({
                Y = v8,
                X = i2,
                Index = v5:SlotToIndex(i2, v8),
                Grid = v5,
                Simple = v4.SimpleSlots
            });
            v10:SetPosition(v5:SlotToPos(i2, v8));
            v10:GetObj().Parent = v5.SlotStage;
            table.insert(v5.SlotArray, v10);
            v9[i2] = v10;
            local _ = i2;
        end;

        v7[v8] = v9;
    end;

    v5.Slots = v7;

    return v5;
end;

function u1.SetInputActive(p11, p12) -- Line: 144
    p11.InputActive = p12;
end;

function u1.GetObj(p13) -- Line: 148
    return p13.Obj;
end;

function u1.GetNumCols(p14) -- Line: 153
    return p14.NumCols;
end;

function u1.GetNumRows(p15) -- Line: 157
    return p15.NumRows;
end;

function u1.SlotToPos(p16, p17, p18) -- Line: 161
    return UDim2.new(p16.PadX + p16.StrideX * (p17 - 1), 0, p16.PadY + p16.StrideY * (p18 - 1), 0);
end;

function u1.SlotToOffsetPos(p19, p20, p21) -- Line: 186
    local v22 = p19.TileSize.X * p19.StrideX;
    local v23 = p19.TileSize.Y * p19.StrideY;

    return UDim2.new(0, (p20 - 1) * v22 + (v22 - p19.TileSize.X) * 0.5, 0, (p21 - 1) * v23 + (v23 - p19.TileSize.Y) * 0.5);
end;

function u1.SlotToIndex(p24, p25, p26) -- Line: 204
    return 1 + (p26 - 1) * p24.NumCols + (p25 - 1);
end;

function u1.IndexToSlot(p27, p28) -- Line: 211
    local v29 = math.floor((p28 - 1) / p27.NumCols) + 1;

    return 1 + (p28 - 1) % p27.NumCols, v29;
end;

function u1.CheckInputActive(p30) -- Line: 219
    return p30.InputActive;
end;

function u1.FirstEmptySlot(p31) -- Line: 223
    for _, v in ipairs(p31.SlotArray) do
        if not v:HasTile() then
            return v;
        end;
    end;

    return nil;
end;

function u1.GetSlot(p32, p33, p34) -- Line: 236
    if not p34 then
        return p32.SlotArray[p33];
    end;

    if p32.Slots[p34] then
        return p32.Slots[p34][p33];
    end;

    return nil;
end;

function u1.GetTileAtIndex(p35, p36) -- Line: 250
    local v37, v38 = p35:IndexToSlot(p36);
    local Slot = p35:GetSlot(v37, v38);

    if Slot then
        return Slot:GetTile();
    end;

    return nil;
end;

function u1.AddTile(p39, p40, p41, p42) -- Line: 259
    local v43;

    if p41 then
        v43 = p39:GetSlot(p41, p42);
    else
        v43 = p39:FirstEmptySlot();
    end;

    if not v43 then
        return nil;
    end;

    v43:SetTile(p40);

    return v43;
end;

function u1.GetTile(p44, p45, p46) -- Line: 279
    return p44:GetSlot(p45, p46).Tile;
end;

function u1.AddTileAtIndex(p47, p48, p49) -- Line: 285
    local v50 = p47.SlotArray[p49];

    if not p49 then
        return nil;
    end;

    v50:SetTile(p48);

    return v50;
end;

function u1.ForEachTile(p51, p52) -- Line: 298
    for _, v in ipairs(p51.SlotArray) do
        if v.Tile then
            p52(v.Tile);
        end;
    end;
end;

function u1.ForEachSlot(p53, p54) -- Line: 307
    for _, v in ipairs(p53.SlotArray) do
        p54(v);
    end;
end;

function u1.RemoveTileAt(p55, p56, p57) -- Line: 315
    local Slot = p55:GetSlot(p56, p57);

    if Slot then
        return Slot:RemoveTile();
    end;

    return nil;
end;

function u1.Destroy(p58) -- Line: 323
    if not p58.Alive then
        return;
    end;

    p58.Alive = false;

    if p58.OnDestroys then
        for _, v in pairs(p58.OnDestroys) do
            v();
        end;
    end;

    for _, v in ipairs(p58.SlotArray) do
        v:Destroy();
    end;

    p58.Obj:Destroy();
end;

function u1.DrawGridLines(p59, p60, p61) -- Line: 343
    local v62 = p59.BackStage:Clone();

    for _, child in ipairs(v62:GetChildren()) do
        child:Destroy();
    end;

    local v63 = script.GridRoundedBG:Clone();
    v63.ImageTransparency = 1;
    v63.BackgroundTransparency = p61 and 0 or 1;
    v63.BackgroundColor3 = p61 or Color3.fromRGB(255, 249, 64);
    v63.Size = v62.Size;
    v63.Parent = p59.BackStage;
    local X = p59.TileSize.X;
    v63.UICorner.CornerRadius = UDim.new(0, X / 8);
    local v64 = v62:Clone();
    v64.Parent = p59.BackStage;
    local v65 = X / 12;
    local v66 = v65 / 2;
    local v67 = p60 or Color3.fromRGB(15, 15, 15);

    for i = 1, p59.NumRows - 1 do
        local _ = i * p59.TileSize.Y * p59.StrideY - v66;
        local Frame = Instance.new("Frame");
        Frame.BackgroundColor3 = v67;
        Frame.BackgroundTransparency = 0;
        Frame.BorderSizePixel = 0;
        Frame.Size = UDim2.new(1, 0, 0, v65);
        Frame.Position = UDim2.new(0, 0, i / p59.NumRows, -v66);
        Frame.Parent = v64;
        local _ = i;
    end;

    for i = 1, p59.NumCols - 1 do
        local _ = i * p59.TileSize.X * p59.StrideX - v66;
        local Frame = Instance.new("Frame");
        Frame.BackgroundColor3 = v67;
        Frame.BackgroundTransparency = 0;
        Frame.BorderSizePixel = 0;
        Frame.Size = UDim2.new(0, v65, 1, 0);
        Frame.Position = UDim2.new(i / p59.NumCols, -v66, 0, 0);
        Frame.Parent = v64;
        local _ = i;
    end;
end;

function u1.DoOnDestroy(p68, p69) -- Line: 399
    if p68.OnDestroys then
        table.insert(p68.OnDestroys, p69);

        return;
    end;

    p68.OnDestroys = { p69 };
end;

function u1.ShiftTilesPastIndex(p70, p71) -- Line: 408
    local NumSlots = p70.NumSlots;

    if p71 < 1 then
        p71 = 1;
    elseif NumSlots < p71 then
        return;
    end;

    local v72 = p70.SlotArray[NumSlots];

    if v72.Tile then
        v72.Tile:Destroy();
    end;

    local v73 = NumSlots - 1;

    while p71 <= v73 do
        local v74 = p70.SlotArray[v73];
        local Tile = v74.Tile;

        if Tile then
            v74:RemoveTile(Tile, true);
            p70.SlotArray[v73 + 1]:SetTile(Tile);
        end;

        v73 = v73 - 1;
    end;
end;

function u1.SetScrollingFrameWrapper(p75, u76) -- Line: 441
    p75.ScrollingFrame = u76;
    p75.Obj.Parent = u76;
    u76.CanvasSize = p75.Obj.Size;
    u76.Changed:Connect(function(p77) -- Line: 447
        -- upvalues: u76 (copy)
        if p77 ~= "CanvasPosition" then
            return;
        end;

        u76.CanvasPosition = Vector2.new(0, u76.CanvasPosition.Y);
    end);
end;

function u1.CountOccupiedSlots(p78) -- Line: 456
    local v79 = 0;

    for _, v in ipairs(p78.SlotArray) do
        if v.Tile then
            v79 = v79 + 1;
        end;
    end;

    return v79;
end;

function u1.CountEmptySlots(p80) -- Line: 468
    return p80.NumSlots - p80:CountOccupiedSlots();
end;

function u1.ResizeToSlotCount(p81, p82) -- Line: 473
    -- upvalues: GuiSlot (copy)
    local v83 = math.max(p81.MinNumSlots or 1, p82) / p81.NumCols;
    local math_ceil_ret = math.ceil(v83);
    local NumRows = p81.NumRows;
    local math_clamp_ret = math.clamp(math_ceil_ret, p81.MinNumRows or 1, p81.MaxNumRows or 1000000);

    if math_clamp_ret == NumRows then
        return false;
    end;

    local v84 = p81.NumCols * math_clamp_ret;

    if NumRows < math_clamp_ret then
        for i = 1, math_clamp_ret - NumRows do
            local v85 = NumRows + i;
            local _ = i;
            local v86 = {};

            for i2 = 1, p81.NumCols do
                local v87 = GuiSlot.new({
                    Y = v85,
                    X = i2,
                    Index = p81:SlotToIndex(i2, v85),
                    Grid = p81
                });
                v87:SetPosition(p81:SlotToPos(i2, v85));
                v87:GetObj().Parent = p81.SlotStage;
                table.insert(p81.SlotArray, v87);
                v86[i2] = v87;
                local _ = i2;
            end;

            p81.Slots[v85] = v86;
        end;
    else
        for i = math_clamp_ret + 1, NumRows do
            for _, v in ipairs(p81.Slots[i]) do
                v:Destroy();
            end;

            p81.Slots[i] = nil;
        end;

        local v88 = {};
        table.move(p81.SlotArray, 1, v84, 1, v88);
        p81.SlotArray = v88;
    end;

    p81.NumRows = math_clamp_ret;
    p81.NumSlots = v84;
    print("resized grid to numSlots ", v84);
    local UDim2_new_ret = UDim2.new(0, p81.TileSize.X * p81.StrideX * p81.NumCols, 0, p81.TileSize.Y * p81.StrideY * p81.NumRows);
    p81.Obj.Size = UDim2_new_ret;
    p81.BackStage.Size = UDim2_new_ret;
    p81.FloatStage.Size = UDim2_new_ret;
    p81.SlotStage.Size = UDim2.new(p81.TileSize.X / p81.Obj.Size.X.Offset, 0, p81.TileSize.Y / p81.Obj.Size.Y.Offset, 0);

    if p81.ScrollingFrame then
        p81.ScrollingFrame.CanvasSize = UDim2_new_ret;
    end;
end;

function u1.PackEmptySlots(p89) -- Line: 574
    local v90 = {};
    local v91 = 0;

    for _, v in ipairs(p89.SlotArray) do
        local Tile = v.Tile;

        if Tile then
            local v92 = v90[1];

            if v92 then
                v:RemoveTile(true);
                v92:SetTile(Tile);
                v92:GrabTile();
                table.remove(v90, 1);
            end;
        else
            v91 = v91 + 1;
        end;

        if not v.Tile then
            table.insert(v90, v);
        end;
    end;

    return v91;
end;

function u1.ResizeToTiles(p93) -- Line: 605
    p93:ResizeToSlotCount((p93:CountOccupiedSlots()));
end;

return u1;