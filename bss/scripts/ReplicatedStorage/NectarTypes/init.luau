-- Decompiled with Potassium's decompiler.

local u1 = {
    Refreshing = {
        Icon = nil,
        Color = Color3.fromRGB(172, 255, 167),
        Mods = { {
                Type = "PollenValue",
                MinValue = 1.01,
                MaxValue = 1.05,
                ScalingPower = 0.7,
                Op = "Mul"
            }, {
                Type = "BaseProductionRate",
                MinValue = 1.2,
                MaxValue = 2,
                ScalingPower = 0.7,
                Op = "Mul",
                Params = {
                    Color = "Blue"
                }
            }, {
                Type = "PollenBonus",
                MinValue = 1.1,
                MaxValue = 1.5,
                ScalingPower = 0.7,
                Op = "Mul",
                Params = {
                    Color = "Red"
                }
            }, {
                Type = "PollenPreserved",
                MinValue = 0.95,
                MaxValue = 0.8,
                ScalingPower = 0.7,
                Op = "Mul"
            } },
        Fields = { "Blue Flower Field", "Strawberry Field", "Coconut Field" }
    },
    Invigorating = {
        Icon = nil,
        Color = Color3.fromRGB(255, 128, 116),
        Mods = { {
                Type = "PollenValue",
                MinValue = 1.01,
                MaxValue = 1.05,
                ScalingPower = 0.7,
                Op = "Mul"
            }, {
                Type = "BaseProductionRate",
                MinValue = 1.1,
                MaxValue = 1.5,
                ScalingPower = 0.7,
                Op = "Mul"
            }, {
                Type = "PollenBonus",
                MinValue = 1.1,
                MaxValue = 1.5,
                ScalingPower = 0.7,
                Op = "Mul",
                Params = {
                    Color = "Red"
                }
            }, {
                Type = "BeeAttackMultiplier",
                MinValue = 1.02,
                MaxValue = 1.1,
                ScalingPower = 0.7,
                Op = "Mul"
            } },
        Fields = { "Clover Field", "Cactus Field", "Mountain Top Field", "Pepper Patch", "Ant Field" }
    },
    Motivating = {
        Icon = nil,
        Color = Color3.fromRGB(210, 178, 255),
        Mods = { {
                Type = "PollenValue",
                MinValue = 1.01,
                MaxValue = 1.05,
                ScalingPower = 0.7,
                Op = "Mul"
            }, {
                Type = "BaseProductionRate",
                MinValue = 1.1,
                MaxValue = 1.5,
                ScalingPower = 0.7,
                Op = "Mul"
            }, {
                Type = "PollenBonus",
                MinValue = 1.1,
                MaxValue = 1.5,
                ScalingPower = 0.7,
                Op = "Mul",
                Params = {
                    Color = "Blue"
                }
            }, {
                Type = "BeeAbilityRate",
                MinValue = 0.01,
                MaxValue = 0.05,
                ScalingPower = 0.7,
                Op = "Add"
            } },
        Fields = { "Mushroom Field", "Spider Field", "Stump Field", "Rose Field" }
    },
    Satisfying = {
        Icon = nil,
        Color = Color3.fromRGB(255, 217, 238),
        Mods = { {
                Type = "PollenValue",
                MinValue = 1.01,
                MaxValue = 1.05,
                ScalingPower = 0.7,
                Op = "Mul"
            }, {
                Type = "BaseProductionRate",
                MinValue = 1.2,
                MaxValue = 2,
                ScalingPower = 0.7,
                Op = "Mul",
                Params = {
                    Color = "Red"
                }
            }, {
                Type = "PollenBonus",
                MinValue = 1.2,
                MaxValue = 2,
                ScalingPower = 0.7,
                Op = "Mul",
                Params = {
                    Color = "White"
                }
            }, {
                Type = "HoneyAtHive",
                MinValue = 1.05,
                MaxValue = 1.5,
                ScalingPower = 0.7,
                Op = "Mul"
            } },
        Fields = { "Sunflower Field", "Pineapple Patch", "Pumpkin Patch" }
    },
    Comforting = {
        Icon = nil,
        Color = Color3.fromRGB(180, 225, 255),
        Mods = { {
                Type = "PollenValue",
                MinValue = 1.01,
                MaxValue = 1.05,
                ScalingPower = 0.7,
                Op = "Mul"
            }, {
                Type = "BaseProductionRate",
                MinValue = 1.2,
                MaxValue = 2,
                ScalingPower = 0.7,
                Op = "Mul",
                Params = {
                    Color = "Colorless"
                }
            }, {
                Type = "PollenBonus",
                MinValue = 1.1,
                MaxValue = 1.5,
                ScalingPower = 0.7,
                Op = "Mul",
                Params = {
                    Color = "Blue"
                }
            }, {
                Type = "ConversionAtHive",
                MinValue = 1.1,
                MaxValue = 2,
                ScalingPower = 0.7,
                Op = "Mul"
            } },
        Fields = { "Dandelion Field", "Bamboo Field", "Pine Tree Forest", "Hub Field" }
    }
};
local u2 = {};
local u3 = {};
local v4 = {};

for i, v in pairs(u1) do
    v.Name = i;
    v.Icon = script:FindFirstChild(i).Texture;
    table.insert(u2, v);
    table.insert(u3, i);
end;

local u5 = {};

local function _initType(p6, p7) -- Line: 148
    -- upvalues: u5 (copy)
    p7.Name = p6;

    for _, v in ipairs(p7.Fields) do
        local v8 = u5[v];

        if not v8 then
            v8 = {};
            u5[v] = v8;
        end;

        table.insert(v8, p6);
    end;
end;

for i, v in pairs(u1) do
    _initType(i, v);
end;

function v4.GetTypes() -- Line: 174
    -- upvalues: u1 (copy)
    return u1;
end;

function v4.GetType(p9) -- Line: 178
    -- upvalues: u1 (copy)
    return u1[p9];
end;

function v4.GetRandomType() -- Line: 182
    -- upvalues: u2 (copy)
    return u2[math.random(#u2)];
end;

function v4.GetRandomTypeName() -- Line: 187
    -- upvalues: u3 (copy)
    return u3[math.random(#u3)];
end;

function v4.TypesForField(p10) -- Line: 192
    -- upvalues: u5 (copy)
    local v11 = u5[p10];

    if p10 then
        return v11;
    end;

    return nil;
end;

function v4.PickForField(p12) -- Line: 199
    -- upvalues: u5 (copy)
    local v13 = u5[p12];

    return not p12 and "Refreshing" or v13[math.random(#v13)];
end;

return v4;