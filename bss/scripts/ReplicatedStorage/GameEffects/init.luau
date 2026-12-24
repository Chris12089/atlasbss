-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {};

for _, child in ipairs(script:GetChildren()) do
    require(child).Name = child.Name;
    v1[child.Name] = v1;
end;

function u2.Run(p3) -- Line: 53
    return require(game.ServerStorage.GameEffectsServer).Run(p3);
end;

function u2.PlayerRun(p4, p5) -- Line: 75
    -- upvalues: u2 (copy)
    local v6 = {};

    for i, v in pairs(p5) do
        v6[i] = v;
    end;

    v6.Player = p4;
    u2.Run(v6);
end;

return u2;