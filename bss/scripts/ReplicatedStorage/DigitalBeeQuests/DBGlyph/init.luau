-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local script_DBQCharStamps = require(script.DBQCharStamps);
local u2 = { "?", "~", "{", "&", "*" };

function u1.New(p3) -- Line: 13
    -- upvalues: u2 (copy), u1 (copy)
    local v4 = {
        Char = " ",
        CharIndex = 0,
        Flowers = nil,
        ID = p3.ID or 1,
        X = p3.X or 0,
        Y = p3.Y or 0,
        CharCycle = p3.CharCycle or u2
    };
    local v5 = {};
    v4.Flowers = v5;
    local v6 = "FP" .. p3.FieldID .. "-";
    local Flowers = workspace:WaitForChild("Flowers");

    for i = 1, 8 do
        local v7 = {};
        v5[i] = v7;
        local v8 = v4.Y + (i - 1);
        local _ = i;

        for i2 = 1, 8 do
            local v9 = v6 .. v4.X + (i2 - 1) .. "-" .. v8;
            local v10 = Flowers:FindFirstChild(v9);

            if not v10 then
                print("could not find " .. v9 .. " zoneID:" .. p3.FieldID);
            end;

            v7[i2] = v10;
            local _ = i2;
        end;
    end;

    local Position = v5[1][1].Position;
    local Position2 = v5[8][8].Position;
    local X = Position2.X;
    local Z = Position2.Z;
    local Y = Position.Y;
    v4.BoundingMin = Vector3.new(Position.X, Y - 10, Position.Z);
    v4.BoundingMax = Vector3.new(X, Y + 20, Z);
    v4.FlowerPartColor = v5[1][1].Color;
    setmetatable(v4, u1);

    return v4;
end;

function u1.GetCharIndex(p11) -- Line: 86
    local Char = p11.Char;
    local v12 = nil;

    if Char == " " then
        v12 = 1;
    else
        for i, v in ipairs(p11.CharCycle) do
            if v == Char then
                v12 = i;
                break;
            end;
        end;

        if not v12 then
            v12 = 1;
        end;
    end;

    p11.CharIndex = v12;

    return v12;
end;

function u1.ClearCharStamp(p13, p14) -- Line: 106
    -- upvalues: script_DBQCharStamps (copy)
    local v15 = script_DBQCharStamps[p14 or p13.Char];
    local Flowers = p13.Flowers;
    local Color3_new_ret = Color3.new(1, 1, 1);

    for i, v in ipairs(v15) do
        local v16 = i;

        for i2, v2 in ipairs(v) do
            if v2 == "X" then
                local v17 = Flowers[v16][i2];
                v17.Color = p13.FlowerPartColor;
                v17.TopTexture.Color3 = Color3_new_ret;
            end;
        end;
    end;
end;

function u1.DrawCharStamp(p18, p19) -- Line: 134
    -- upvalues: script_DBQCharStamps (copy)
    local v20 = script_DBQCharStamps[p19 or p18.Char];
    local Flowers = p18.Flowers;
    local Color3_new_ret = Color3.new(0, 0.1, 0);

    for i, v in ipairs(v20) do
        local v21 = i;

        for i2, v2 in ipairs(v) do
            if v2 == "X" then
                local v22 = Flowers[v21][i2];
                v22.Color = Color3_new_ret;
                v22.TopTexture.Color3 = Color3.new(0, 0.2, 0);
            end;
        end;
    end;
end;

function u1.SetChar(p23, p24, p25) -- Line: 163
    if p23.Char == p24 then
        return;
    end;

    local Char = p23.Char;
    p23.Char = p24;

    if not p25 then
        p23:GetCharIndex();
    end;

    p23:ClearCharStamp(Char);
    p23:DrawCharStamp(p24);
end;

function u1.IncCharIndex(p26) -- Line: 182
    local v27 = p26.CharIndex % #p26.CharCycle + 1;
    local v28 = p26.CharCycle[v27];
    p26.CharIndex = v27;
    p26:SetChar(v28, true);
end;

function u1.ContainsPoint(p29, p30) -- Line: 194
    local BoundingMin = p29.BoundingMin;
    local BoundingMax = p29.BoundingMax;

    if p30.Y < BoundingMin.Y or p30.Y > BoundingMax.Y then
        return false;
    end;

    if p30.X < BoundingMin.X or p30.X > BoundingMax.X then
        return false;
    end;

    return p30.Z >= BoundingMin.Z and p30.Z <= BoundingMax.Z;
end;

return u1;