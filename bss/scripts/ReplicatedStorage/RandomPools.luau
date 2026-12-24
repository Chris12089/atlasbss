-- Decompiled with Potassium's decompiler.

return {
    SelectFromMap = function(p1, p2, p3) -- Line: 4, Name: SelectFromMap
        local v4 = p2 or math.random;

        if not p3 then
            p3 = 0;

            for _, v in pairs(p1) do
                p3 = p3 + v;
            end;
        end;

        local v5 = v4() * p3;

        for i, v in pairs(p1) do
            v5 = v5 - v;

            if v5 <= 0 then
                return i;
            end;
        end;

        local v6, v7, v8;
        v6, v7, v8 = pairs(p1);
        local v9, v10, v11;

        if type(v6) == "function" then
            v9, v10 = v6(v7, v11);
        else
            v9, v10 = next(v6, v11);
        end;

        v11 = v9;

        return v9;
    end,

    SelectFromOrderedList = function(p12, p13, p14) -- Line: 44, Name: SelectFromOrderedList
        local v15 = p13 or math.random;

        if not p14 then
            p14 = 0;

            for _, v in ipairs(p12) do
                p14 = p14 + v[2];
            end;
        end;

        local v16 = v15() * p14;

        for _, v in ipairs(p12) do
            v16 = v16 - v[2];

            if v16 <= 0 then
                return v[1];
            end;
        end;

        return p12[1][1];
    end
};