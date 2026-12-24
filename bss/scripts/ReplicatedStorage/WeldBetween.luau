-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 1, Name: weldBetween
    local Weld = Instance.new("Weld");
    Weld.Name = ("%s_Weld"):format(p2.Name);
    Weld.Part0 = p1;
    Weld.Part1 = p2;
    Weld.C0 = p1.CFrame:inverse();
    Weld.C1 = p2.CFrame:inverse();
    Weld.Parent = p1;

    return Weld;
end;