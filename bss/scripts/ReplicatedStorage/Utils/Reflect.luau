-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 3, Name: reflect
    local v3 = p1:IsA("BasePart") and p1.CFrame or p1.PrimaryPart.CFrame;
    local v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15 = p2.CFrame:toObjectSpace(v3):components();
    local v16 = p2.CFrame:toWorldSpace(CFrame.new(-v4, v5, v6, v7, -v8, -v9, -v10, v11, v12, -v13, v14, v15));

    if p1:IsA("BasePart") then
        p1.CFrame = v16;

        if p1:IsA("CornerWedgePart") then
            p1.Size = Vector3.new(p1.Size.z, p1.Size.y, p1.Size.x);
            p1.CFrame = p1.CFrame * CFrame.Angles(0, 1.5707963267948966, 0);
        end;
    elseif p1:IsA("Model") then
        p1:SetPrimaryPartCFrame(v16);
    end;
end;