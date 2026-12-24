-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {};
v1.Types = u2;
local u3 = {};
v1.TypeByID = u3;
u2.Soft = {
    ID = 1,
    Upgrades = 1,
    SuccessRate = 1
};
u2.Hard = {
    ID = 2,
    Upgrades = 2,
    SuccessRate = 0.6
};
u2.Caustic = {
    ID = 3,
    Upgrades = 4,
    SuccessRate = 0.25,
    DestroyOnFail = true
};
u2.Swirled = {
    ID = 4,
    Upgrade = 0,
    SuccessRate = 1,
    RerollStats = true
};
u2.Debug = {
    ID = 5,
    Upgrades = 4,
    SuccessRate = 1
};

for i, v in pairs(u2) do
    v.Name = i;
    u3[v.ID] = v;
    v.Icon = game.ReplicatedStorage.EggTypes:FindFirstChild(i .. "WaxIcon").Texture;
end;

function v1.Get(p4) -- Line: 65
    -- upvalues: u2 (copy)
    return u2[p4];
end;

function v1.GetType(p5) -- Line: 69
    -- upvalues: u2 (copy)
    return u2[p5];
end;

function v1.ByID(p6) -- Line: 73
    -- upvalues: u3 (copy)
    return u3[p6];
end;

return v1;