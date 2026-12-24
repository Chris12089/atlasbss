-- Decompiled with Potassium's decompiler.

local u1 = {};
local GlitchFX = require(game.ReplicatedStorage.GlitchFX);
local u2 = 0;
local u3 = {};

function u1.Init() -- Line: 21
    -- upvalues: u1 (copy)
    require(game.ReplicatedStorage.Events).ClientListen("FieldCorruptionSet", function(p4, p5) -- Line: 25
        -- upvalues: u1 (ref)
        u1.SetCorruption(p4, p5);
    end);
    task.spawn(function() -- Line: 30
        -- upvalues: u1 (ref)
        while true do
            task.wait(0.5);
            u1.Update();
        end;
    end);
end;

function u1.SetCorruption(p6, p7) -- Line: 39
    -- upvalues: u3 (ref), u2 (ref), GlitchFX (copy)
    local v8 = u3[p6];

    if not v8 then
        if p7 <= 0 then
            return;
        end;

        v8 = {
            Amount = 0,
            NextFXTime = time() + 1 + math.random() * 2
        };
        local Zone = require(game.ReplicatedStorage.LocalFlowerTools).GetZone(p6);

        if not Zone then
            return;
        end;

        local v9 = Zone.SourceRect:Clone();
        v9.Size = Vector3.new(v9.Size.X, 26, v9.Size.Z);
        v9.Position = Vector3.new(v9.Position.X, v9.Position.Y + 13, v9.Position.Z);
        v8.GlitchRect = v9;
        u3[p6] = v8;
        u2 = u2 + 1;
    end;

    if v8.Amount == p7 then
        return;
    end;

    if v8.Amount < p7 then
        GlitchFX.AuraAroundZonePart(v8.GlitchRect, 1, 2, nil, 10);
    end;

    v8.Amount = p7;

    if p7 <= 0 then
        u3[p6] = nil;
        u2 = u2 - 1;
    end;
end;

function u1.UpdateZone(p10, p11) -- Line: 109
    -- upvalues: GlitchFX (copy)
    if p11 < p10.NextFXTime then
        return;
    end;

    local math_clamp_ret = math.clamp(p10.Amount * 0.001, 0, 1);
    local math_floor_ret = math.floor(math_clamp_ret * 3 + 10 + 0.5);
    GlitchFX.AuraAroundZonePart(p10.GlitchRect, 1, 2, nil, math_floor_ret);
    p10.NextFXTime = p11 + (math_clamp_ret * -2.5 + 4 - 0.5 + math.random());
end;

function u1.Update() -- Line: 130
    -- upvalues: u2 (ref), u3 (ref), u1 (copy)
    if u2 <= 0 then
        return;
    end;

    local v12 = time();
    local v13 = {};

    for i, v in pairs(u3) do
        if v.Amount > 0 then
            u1.UpdateZone(v, v12);
            v13[i] = v;
        end;
    end;

    u3 = v13;
end;

return u1;