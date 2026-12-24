-- Decompiled with Potassium's decompiler.

local u1 = {};
require(game.ReplicatedStorage.Backpacks);
require(game.ReplicatedStorage.Events);
require(game.ReplicatedStorage.AlertBoxes);
require(game.ReplicatedStorage.ParticleTools);
local Buffs = require(game.ReplicatedStorage.Buffs);

function u1.Exists(p2) -- Line: 13
    -- upvalues: Buffs (copy)
    if p2.Type then
        return Buffs.Exists(p2.Type);
    end;

    return false;
end;

function u1.PlayerHas(p3, p4) -- Line: 19
    return require(game.ReplicatedStorage.StatReqs).Check(p4, {
        Type = "Has Buff",
        Buff = p3.Type,
        Stacks = p3.Amount or p3.Stacks
    });
end;

function u1.CanGive(p5, p6) -- Line: 38
    return true;
end;

function u1.GetCost(p7, p8) -- Line: 42
    return {
        Category = "Honey",
        Amount = 100
    };
end;

function u1.CanPurchase(p9) -- Line: 47
    return false;
end;

function u1.Title(p10) -- Line: 52
    -- upvalues: u1 (copy)
    if u1.Exists(p10) then
        return p10.Type;
    end;

    return nil;
end;

function u1.Description(p11) -- Line: 57
    return "A purchaseable buff.";
end;

function u1.Give(p12, p13, p14) -- Line: 62
    -- upvalues: u1 (copy), Buffs (copy)
    if p14 == nil or p13 == nil then
        return false;
    end;

    if not u1.Exists(p12) then
        return false;
    end;

    local v15 = p12.Amount or 1;
    local v16 = 0;
    local v17 = true;

    while v16 < v15 do
        if v17 then
            v17 = Buffs.Apply(p12.Type, p14);
        end;

        v16 = v16 + 1;
    end;

    if v17 and not p12.Mute then
        local v18 = Buffs.Get(p12.Type);

        if not v18.Mute then
            local v19;

            if v18.Stack == "Extend" then
                local v20 = v18.Dur * v15;
                v19 = "Activated \"" .. p12.Type .. "\" (Duration: " .. require(game.ReplicatedStorage.TimeString)(v20) .. ")";
            else
                v19 = "Activated \"" .. p12.Type .. "\"";

                if v15 > 1 then
                    v19 = v19 .. " x " .. v15;
                end;
            end;

            local v21 = p12.Logged == nil and true or p12.Logged;
            require(game.ReplicatedStorage.Events).ServerCall("ReceiveAlert", p14, v19, nil, not v21);
        end;
    end;

    return v17;
end;

function u1.Icon(p22, p23, p24) -- Line: 126
    -- upvalues: u1 (copy), Buffs (copy)
    if u1.Exists(p22) then
        return Buffs.Get(p22.Type).Icon;
    end;

    return nil;
end;

function u1.Take(p25, p26, p27) -- Line: 136
    -- upvalues: u1 (copy), Buffs (copy)
    if p27 == nil or p26 == nil then
        return false;
    end;

    if u1.Exists(p25) then
        return Buffs.RemoveByName(p25.Type, p27, p25.Amount, p25.Immediate);
    end;

    return false;
end;

return u1;