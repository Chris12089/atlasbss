-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;

return function(p1) -- Line: 6
    -- upvalues: script_Parent (copy)
    local Character = p1.Character;

    if not Character then
        return;
    end;

    Character:MoveTo(script_Parent.Destination.Value.Position);
end;