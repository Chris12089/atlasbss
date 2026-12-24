-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = nil;

function v1.RegisterRoot(p3) -- Line: 5
    -- upvalues: u2 (ref)
    u2 = p3;
end;

function v1.HideRoot() -- Line: 12
    -- upvalues: u2 (ref)
    u2:HideGuiObject();
end;

function v1.ShowRoot() -- Line: 19
    -- upvalues: u2 (ref)
    u2:ShowGuiObject();
end;

return v1;