-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {
    None = {
        Description = "No container.",
        Cost = 0,
        Capacity = 0
    },
    Pouch = {
        Description = "A small bag. Holds up to 200 pollen.",
        Cost = 0,
        Capacity = 200
    },
    Jar = {
        Description = "A durable plastic jar. Holds up to 750 pollen.",
        Cost = 650,
        Capacity = 750
    },
    Backpack = {
        Description = "A heavy-duty backpack. Holds up to 3,500 pollen.",
        Cost = 5500,
        Capacity = 3500
    },
    Canister = {
        Description = "A high-tech container. Holds up to 10,000 pollen.",
        Cost = 22000,
        Capacity = 10000
    },
    ["Mega-Jug"] = {
        Description = "A humongous jug! Holds up to 24,000 pollen.",
        Cost = 50000,
        Capacity = 24000
    },
    Compressor = {
        Description = "A machine which packs pollen down to increase storage capacity to 50,000.",
        Cost = 160000,
        Capacity = 50000
    },
    ["Elite Barrel"] = {
        Description = "The worlds most advanced barrel. Holds up to 100,000 pollen.",
        Cost = 650000,
        Capacity = 100000
    },
    ["Port-O-Hive"] = {
        Description = "A miniature hive you can wear on your back! Can store up to 150,000 pollen.",
        Cost = 1250000,
        Capacity = 150000
    },
    ["Porcelain Port-O-Hive"] = {
        Description = "The rarest and most precious Port-O-Hive in the world. Can store up to 500,000 pollen.",
        Cost = 250000000,
        Capacity = 500000
    },
    ["Debug-Bag"] = {
        Description = "A miniature hive you can wear on your back! Can store up to 150,000 pollen.",
        Cost = (1 / 0),
        Capacity = 500000
    }
};
(function() -- Line: 75, Name: init
    -- upvalues: u2 (copy)
    local BackpackModels = game:GetService("ReplicatedStorage"):WaitForChild("BackpackModels");
    local UpdateMeter = script:WaitForChild("UpdateMeter");

    for i, v in pairs(u2) do
        local v3 = BackpackModels:FindFirstChild(i);
        UpdateMeter:Clone().Parent = v3;
        local BoolValue = Instance.new("BoolValue");
        BoolValue.Name = "NoMorph";
        BoolValue.Value = true;
        BoolValue.Parent = v3;
        v.Model = v3;
    end;
end)();

function u1.GetStat(p4, p5) -- Line: 109
    -- upvalues: u2 (copy)
    local v6 = u2[p4];

    if v6 then
        return v6[p5];
    end;

    return nil;
end;

function u1.Exists(p7) -- Line: 115
    -- upvalues: u2 (copy)
    return u2[p7] ~= nil;
end;

function u1.Make(p8) -- Line: 121
    -- upvalues: u1 (copy)
    local Stat = u1.GetStat(p8, "Model");

    if Stat then
        return Stat:Clone();
    end;

    return nil;
end;

function u1.SyncStats(p9) -- Line: 128
    -- upvalues: u1 (copy)
    local Backpacks = p9.Backpacks;
    local v10;

    if Backpacks then
        v10 = {};

        for _, v in ipairs(Backpacks) do
            if u1.Exists(v) then
                table.insert(v10, v);
            end;
        end;
    else
        v10 = { "Pouch" };
    end;

    p9.Backpacks = v10;

    if p9.EquippedBackpack == nil or not u1.Exists(p9.EquippedBackpack) then
        p9.EquippedBackpack = "Pouch";
    end;
end;

return u1;