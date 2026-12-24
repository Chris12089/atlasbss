-- Decompiled with Potassium's decompiler.

local u1 = {};

local function cellName(p2, p3) -- Line: 3
    return "C" .. p2 .. "," .. p3;
end;

function u1.PartToHCCell(p4, p5, p6) -- Line: 7
    if p6 == nil then
        return nil;
    end;

    local Parent = p6.Parent;

    if Parent == nil then
        return nil;
    end;

    local Parent2 = Parent.Parent;

    if Parent2 == nil then
        return nil;
    end;

    if Parent2 == p5.Cells then
        return Parent;
    end;

    return nil;
end;

function u1.Neighbors(p7, p8) -- Line: 25
    local Parent = p8.Parent;
    local Value = p8.CellX.Value;
    local Value2 = p8.CellY.Value;
    local u9 = {};

    function pushNeighbor(p10, p11)
        -- upvalues: Value (copy), Value2 (copy), Parent (copy), u9 (copy)
        local v12 = Parent:FindFirstChild("C" .. p10 + Value .. "," .. p11 + Value2);

        if v12 ~= nil then
            table.insert(u9, v12);
        end;
    end;

    pushNeighbor(0, 1);
    pushNeighbor(0, -1);
    pushNeighbor(-1, 0);
    pushNeighbor(1, 0);
    local v13 = Value % 2 == 1 and 1 or -1;
    pushNeighbor(-1, v13);
    pushNeighbor(1, v13);

    return u9;
end;

function u1.HasActiveNeighbor(p14, p15) -- Line: 52
    -- upvalues: u1 (copy)
    local v16 = u1:Neighbors(p15);

    for _, v in ipairs(v16) do
        if v.CellType.Value ~= "Empty" then
            return true;
        end;
    end;

    return false;
end;

return u1;