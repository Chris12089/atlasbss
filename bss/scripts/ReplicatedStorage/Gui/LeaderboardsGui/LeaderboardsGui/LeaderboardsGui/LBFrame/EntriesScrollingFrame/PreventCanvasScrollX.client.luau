-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
script_Parent.ScrollingDirection = Enum.ScrollingDirection.Y;
script_Parent.Changed:Connect(function(p1) -- Line: 5
    -- upvalues: script_Parent (copy)
    if p1 ~= "CanvasPosition" then
        return;
    end;

    script_Parent.CanvasPosition = Vector2.new(0, script_Parent.CanvasPosition.Y);
end);