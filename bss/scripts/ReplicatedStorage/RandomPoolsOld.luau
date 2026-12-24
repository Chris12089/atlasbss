-- Decompiled with Potassium's decompiler.

return {
    SelectFromMap = function(p1, p2) -- Line: 4, Name: SelectFromMap
        local v3 = p2 or math.random;
        local v4 = 0;

        for _, v in pairs(p1) do
            v4 = v4 + v;
        end;

        local v5 = v3() * v4;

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

    SelectFromOrderedList = function(p12, p13) -- Line: 42, Name: SelectFromOrderedList
        local v14 = 0;

        for _, v in ipairs(p12) do
            v14 = v14 + v.Chance;
        end;

        local v15 = p13() * v14;

        for _, v in ipairs(p12) do
            v15 = v15 - v.Chance;

            if v15 <= 0 then
                return v.Value;
            end;
        end;

        return p12[1];
    end
};