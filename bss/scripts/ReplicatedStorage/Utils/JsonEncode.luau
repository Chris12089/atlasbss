-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");

return function(p1) -- Line: 3, Name: func
    -- upvalues: HttpService (copy)
    return HttpService:JSONEncode(p1);
end;