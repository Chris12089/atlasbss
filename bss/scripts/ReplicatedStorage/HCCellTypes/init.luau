-- Decompiled with Potassium's decompiler.

local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
local RarityColors = BeeTypes.GetRarityColors();
local u1 = {
    Transparency = 0,
    BeeType = nil,
    Color = Color3.fromRGB(25, 25, 25)
};
local u2 = {};
local u3 = {};

local function addType(p4, p5) -- Line: 24
    -- upvalues: u3 (copy), u1 (copy), u2 (copy)
    local v6 = #u3 + 1;
    p5.ID = v6;
    p5.Name = p4;

    for i, v in pairs(u1) do
        if not p5[i] then
            p5[i] = v;
        end;
    end;

    u2[p4] = p5;
    u3[v6] = p5;
end;

local u7 = {};

local function addToRarityPool(p8, p9) -- Line: 46
    -- upvalues: u7 (copy)
    if u7[p8] == nil then
        u7[p8] = {};
    end;

    table.insert(u7[p8], p9);
end;

local v10 = {
    Transparency = 0,
    Color = Color3.fromRGB(135, 114, 28)
};
local v11 = #u3 + 1;
v10.ID = v11;
v10.Name = "Empty";
local v12 = {};

for i, v in pairs(u1) do
    if not v10[i] then
        v10[i] = v;
    end;
end;

u2.Empty = v10;
u3[v11] = v10;
local AllTypes = BeeTypes:GetAllTypes();

for i, v in pairs(AllTypes) do
    local v13 = i .. "Bee";
    local Rarity = v.Rarity;

    if not v.Hidden then
        if u7[Rarity] == nil then
            u7[Rarity] = {};
        end;

        table.insert(u7[Rarity], v13);
    end;

    local v14 = {
        Rarity = Rarity,
        Color = RarityColors[Rarity],
        BeeType = i
    };
    local v15 = BeeTypes:Get(i);

    if not v15 then
        print("there is no btdef for beetype " .. v);
    end;

    if v15.Unique then
        v14.Unique = true;
    end;

    local v16 = #u3 + 1;
    v14.ID = v16;
    v14.Name = v13;

    for i2, v2 in pairs(u1) do
        if not v14[i2] then
            v14[i2] = v2;
        end;
    end;

    u2[v13] = v14;
    u3[v16] = v14;
end;

function v12.GetRarityColors() -- Line: 105
    -- upvalues: RarityColors (copy)
    return RarityColors;
end;

function v12.GetType(p17, p18) -- Line: 108
    -- upvalues: u2 (copy)
    return u2[p18];
end;

function v12.GetByID(p19, p20) -- Line: 109
    -- upvalues: u3 (copy)
    return u3[p20];
end;

function v12.NameToID(p21, p22) -- Line: 111
    -- upvalues: u2 (copy)
    local v23 = u2[p22];

    if v23 == nil then
        return nil;
    end;

    return v23.ID;
end;

function v12.IDToName(p24, p25) -- Line: 117
    -- upvalues: u3 (copy)
    local v26 = u3[p25];

    if v26 == nil then
        return nil;
    end;

    return v26.Name;
end;

function v12.GetByBeeType(p27, p28) -- Line: 123
    return p28 .. "Bee";
end;

function v12.GetColor(p29, p30) -- Line: 129
    -- upvalues: u2 (copy)
    return u2[p30].Color;
end;

function v12.GetBeeType(p31, p32) -- Line: 130
    -- upvalues: u2 (copy)
    if not u2[p32] then
        print("NO CELL TYPE: " .. p32);
    end;

    return u2[p32].BeeType;
end;

function v12.GetTransparency(p33, p34) -- Line: 135
    -- upvalues: u2 (copy)
    return u2[p34].Transparency;
end;

function v12.GetRarityPool(p35, p36) -- Line: 137
    -- upvalues: u7 (copy)
    local v37 = u7[p36];

    return v37 == nil and {} or v37;
end;

return v12;