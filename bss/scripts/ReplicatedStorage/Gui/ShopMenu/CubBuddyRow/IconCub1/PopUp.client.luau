-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;

if not script_Parent.Visible then
    return;
end;

local Size = script_Parent.Size;
local u1 = Size:Lerp(UDim2.new(Size.X.Scale, Size.X.Offset, 0, 0), 0.25);

local function u3() -- Line: 12
    -- upvalues: script_Parent (copy), u1 (ref), Size (copy), u3 (ref)
    if not (script_Parent and script_Parent.Parent) then
        return;
    end;

    task.wait(0 + math.random() * 1.5);

    if not (script_Parent and script_Parent.Parent) then
        return;
    end;

    u1 = Size:Lerp(UDim2.new(Size.X.Scale, Size.X.Offset, 0, 0), 0.1 + math.random() * 0.1);
    script_Parent.Size = u1;
    local v2 = 1 + math.random();
    script_Parent:TweenSize(Size, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, v2, true, u3);
end;

u3();