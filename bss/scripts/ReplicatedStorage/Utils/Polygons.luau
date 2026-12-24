-- Decompiled with Potassium's decompiler.

return {
    PointWithinArea = function(p1, p2) -- Line: 5, Name: PointWithinArea
        local v3 = nil;

        for i = 1, #p2 do
            local v4 = p2[i];
            local v5 = (p2[i == #p2 and 1 or i + 1] - v4):Cross(p1 - v4).Y > 0;

            if v3 ~= nil and v5 ~= v3 then
                return false;
            end;

            v3 = v5;
            local _ = i;
        end;

        return true;
    end,

    RectFromLine = function(p6, p7, p8) -- Line: 21, Name: RectFromLine
        local v9 = (p7 - p6).Unit:Cross(Vector3.new(0, 1, 0)) * p8 * 0.5;

        return {
            p6 - v9,
            p6 + v9,
            p7 + v9,
            p7 - v9
        };
    end
};