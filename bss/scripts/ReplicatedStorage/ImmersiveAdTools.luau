-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;
local u3 = nil;

function u1.Init() -- Line: 8
end;

function u1.Update() -- Line: 21
    -- upvalues: u1 (copy), u3 (ref), u2 (ref)
    u1.Init();

    if not u3 then
        return;
    end;

    if not u2 then
        return;
    end;

    if require(game.ReplicatedStorage.ClientStatTools).GetSetting("HideAds", false) then
        u3.Parent = game.ReplicatedStorage;
        u2.Parent = game.ReplicatedStorage;

        return;
    end;

    u3.Parent = workspace;
    u2.Parent = workspace;
end;

return u1;