-- Decompiled with Potassium's decompiler.

local Events = require(game.ReplicatedStorage.Events);
local u1 = {};
local u2 = {};
local u3 = {};

for _, child in ipairs(script:GetChildren()) do
    local v4 = require(child);
    u1[child.Name] = v4;

    if typeof(v4) == "function" then
        u2[child.Name] = v4;
    else
        if not v4.Run then
            error("no LocalFX run func assigned to " .. child.Name);
        end;

        u2[child.Name] = v4.Run;
    end;
end;

function u3.ServerRun(p5, p6, p7) -- Line: 31
    -- upvalues: u1 (copy), Events (copy)
    if not u1[p5] then
        return;
    end;

    if p7 then
        for _, v in ipairs(p7) do
            Events.ServerCall("LocalFX", v, p5, p6);
        end;

        return;
    end;

    Events.ServerCallToAll("LocalFX", p5, p6);
end;

function u3.ClientRun(p8, p9) -- Line: 49
    -- upvalues: u1 (copy), u2 (copy)
    if not u1[p8] then
        return;
    end;

    u2[p8](p9);
end;

function u3.ClientInit() -- Line: 60
    -- upvalues: Events (copy), u3 (copy)
    Events.ClientListen("LocalFX", u3.ClientRun);
end;

return u3;