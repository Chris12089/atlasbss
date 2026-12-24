-- Decompiled with Potassium's decompiler.

return {
    GetDelayTime = function() -- Line: 3, Name: GetDelayTime
        return 0.1;
    end,

    GetLaunchTime = function(p1) -- Line: 8, Name: GetLaunchTime
        return math.pow(p1, 0.7) / 15 + 0.2;
    end
};