-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {
    Parachute = {
        Speed = 30,
        Float = -14,
        Description = "A parachute you can use to glide down the mountain and reach new places! Press jump while in the air to open.",
        Cost = 500000
    },
    Glider = {
        Speed = 70,
        Float = -24,
        Description = "Floats much faster than the Parachute, allowing you to fly through the sky!  Press jump while in the air to open.",
        Cost = 5000000
    },
    DebugGlider = {
        Speed = 70,
        Float = 30,
        Description = "Flies upward.",
        Cost = 999999999999999
    }
};
(function() -- Line: 42, Name: init
    -- upvalues: u2 (copy)
    local ParachuteModels = game:GetService("ReplicatedStorage"):WaitForChild("ParachuteModels");

    for i, v in pairs(u2) do
        v.Model = ParachuteModels[i]:Clone();
    end;
end)();

function u1.Get(p3) -- Line: 57
    -- upvalues: u2 (copy)
    return u2[p3];
end;

function u1.GetStat(p4, p5) -- Line: 61
    -- upvalues: u2 (copy)
    local v6 = u2[p4];

    if v6 then
        return v6[p5];
    end;

    return nil;
end;

function u1.Exists(p7) -- Line: 67
    -- upvalues: u2 (copy)
    return u2[p7] ~= nil;
end;

function u1.Make(p8) -- Line: 73
    -- upvalues: u1 (copy)
    local Stat = u1.GetStat(p8, "Model");

    if Stat then
        return Stat:Clone();
    end;

    return nil;
end;

function u1.SyncStats(p9) -- Line: 80
    -- upvalues: u1 (copy)
    local Parachutes = p9.Parachutes;
    local v10;

    if Parachutes then
        v10 = {};

        for _, v in ipairs(Parachutes) do
            if u1.Exists(v) then
                table.insert(v10, v);
            end;
        end;
    else
        v10 = {};
    end;

    p9.Parachutes = v10;
    local EquippedParachute = p9.EquippedParachute;

    if EquippedParachute == nil or not u1.Exists(EquippedParachute) then
        p9.EquippedParachute = "None";
    end;
end;

function u1.SpawnLocalController() -- Line: 105
end;

return u1;