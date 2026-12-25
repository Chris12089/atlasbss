-- Decompiled with Potassium's decompiler.

local u1 = 0;
local ParticleEmitter = script.Parent["Snow Machine Model"].EmitterPart.ParticleEmitter;
local SnowEmitter = script.Parent["Snow Machine Model"].EmitterPart.SnowEmitter;

return function(p2) -- Line: 6
    -- upvalues: ParticleEmitter (copy), SnowEmitter (copy), u1 (ref)
    local Name = p2.Name;
    require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(30, nil, "❄️ " .. Name .. " activated the Snow Machine! ❄️");
    ParticleEmitter.Enabled = true;
    SnowEmitter.Enabled = true;
    u1 = tick() + 28;
    task.spawn(function() -- Line: 18
        -- upvalues: ParticleEmitter (ref), SnowEmitter (ref)
        task.wait(28);

        if tick() >= 27 then
            ParticleEmitter.Enabled = false;
            SnowEmitter.Enabled = false;
        end;
    end);
end;