-- Decompiled with Potassium's decompiler.

local u1 = {
    ["Basic Sprinkler"] = {
        Cost = 1111111,
        Count = 1,
        Radius = 7,
        ActivationDelay = 6,
        Rate = 5,
        Power = 7,
        Description = "When planted in the ground, causes nearby flowers to regrow faster!",
        Requirements = { {
                Type = "Earn Badges",
                Amount = 10,
                Tier = 1
            } }
    },
    ["Silver Soakers"] = {
        Cost = 22222222,
        Count = 2,
        Radius = 7,
        ActivationDelay = 5,
        Rate = 4.5,
        Power = 7,
        Description = "Two sprinklers which fire faster!",
        Requirements = { {
                Type = "Earn Badges",
                Amount = 10,
                Tier = 2
            } }
    },
    ["Golden Gushers"] = {
        Cost = 333333333,
        Count = 3,
        Radius = 8,
        ActivationDelay = 5,
        Rate = 4.5,
        Power = 8,
        Description = "Three gorgeous sprinklers with enormous range.",
        Requirements = { {
                Type = "Earn Badges",
                Amount = 10,
                Tier = 3
            } }
    },
    ["Diamond Drenchers"] = {
        Cost = 4444444444,
        Count = 4,
        ActivationDelay = 4,
        Radius = 8,
        Rate = 4,
        Power = 9,
        Description = "Four enhanced sprinklers made of durable artificial diamond!",
        Requirements = { {
                Type = "Earn Badges",
                Amount = 10,
                Tier = 4
            } }
    },
    ["The Supreme Saturator"] = {
        Cost = 55555555555,
        Count = 1,
        ActivationDelay = 3,
        Radius = 16,
        Rate = 1,
        Power = 10,
        Description = "The ultimate sprinkler. Nobody knows how it works or where it came from.",
        Requirements = { {
                Type = "Earn Badges",
                Amount = 10,
                Tier = 5
            } }
    }
};
local v2 = {};

for i, v in pairs(u1) do
    v.Name = i;
    v.Model = script.Models:FindFirstChild(i);

    if not v.Model then
        v.Model = script.Models["Basic Sprinkler"];
    end;

    local v3 = "Count: " .. v.Count .. "\nRadius: " .. v.Radius .. "\nPower: " .. v.Power .. "\nRate: " .. v.Rate .. " Seconds\nSetup: " .. v.ActivationDelay .. " Seconds";

    if v.Description then
        v3 = v.Description .. "\n\n" .. v3;
    end;

    v.Description = v3;
end;

function v2.Exists(p4) -- Line: 86
    -- upvalues: u1 (copy)
    return u1[p4] ~= nil;
end;

function v2.Get(p5) -- Line: 90
    -- upvalues: u1 (copy)
    return u1[p5];
end;

function v2.GetStat(p6, p7) -- Line: 94
    -- upvalues: u1 (copy)
    local v8 = u1[p6];

    if v8 then
        return v8[p7];
    end;

    return nil;
end;

return v2;