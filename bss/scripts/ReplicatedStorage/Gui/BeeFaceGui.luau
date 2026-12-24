-- Decompiled with Potassium's decompiler.

return {
    GetFace = function(p1, p2, p3) -- Line: 4, Name: GetFace
        local v4 = p2 or 32;
        local Type = require(game.ReplicatedStorage.BeeTypes):GetType(p1);

        if not Type then
            error("no bee type " .. tostring(p1));
        end;

        local v5;

        if p3 then
            v5 = Instance.new("ImageButton");
        else
            v5 = Instance.new("ImageLabel");
        end;

        v5.Size = UDim2.new(0, v4, 0, v4);
        v5.BorderSizePixel = 0;
        v5.Image = Type.FaceOutline;
        v5.ImageColor3 = Type.FaceColor;
        v5.BackgroundColor3 = Type.BodyColor;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, v4 * 0.1);
        UICorner.Parent = v5;

        return v5;
    end
};