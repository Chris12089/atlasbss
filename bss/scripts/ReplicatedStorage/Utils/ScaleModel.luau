-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2, Name: ScaleModel
    local PrimaryPart = p1.PrimaryPart;
    local CFrame = PrimaryPart.CFrame;

    for _, descendant in pairs(p1:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Size = descendant.Size * p2;

            if descendant ~= PrimaryPart then
                descendant.CFrame = CFrame + CFrame:inverse() * descendant.Position * p2;
            end;
        end;
    end;

    return p1;
end;