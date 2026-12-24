-- Decompiled with Potassium's decompiler.

return {
    LocalPointToWorldCFrame = function(p1, p2, p3, p4) -- Line: 6, Name: LocalPointToWorldCFrame
        local Size = p1.Size;
        local CFrame2 = p1.CFrame;
        local v5 = nil;
        local v6 = nil;
        local v7 = nil;

        if p2 == "Top" then
            v5 = CFrame.new(0, Size.Y / 2, 0);
            v6 = -CFrame2.lookVector;
            v7 = CFrame2.rightVector;
        elseif p2 == "Bottom" then
            v5 = CFrame.new(0, -Size.Y / 2, 0);
            v6 = CFrame2.lookVector;
            v7 = CFrame2.rightVector;
        elseif p2 == "Front" then
            v5 = CFrame.new(0, 0, -Size.Z / 2);
            v6 = CFrame2.upVector;
            v7 = -CFrame2.rightVector;
        elseif p2 == "Back" then
            v5 = CFrame.new(0, 0, Size.Z / 2);
            v6 = CFrame2.upVector;
            v7 = CFrame2.rightVector;
        elseif p2 == "Right" then
            v5 = CFrame.new(Size.X / 2, 0, 0);
            v6 = CFrame2.upVector;
            v7 = CFrame2.lookVector;
        elseif p2 == "Left" then
            v5 = CFrame.new(-Size.X / 2, 0, 0);
            v6 = CFrame2.upVector;
            v7 = -CFrame2.lookVector;
        else
            error("Invalid surface name", p2);
        end;

        local v8 = CFrame2:PointToWorldSpace(v5.Position + (v7 * ((p3 - 0.5) * Size.X) + v6 * ((p4 - 0.5) * Size.Y)));

        return CFrame.fromMatrix(v8, v7, v6);
    end
};