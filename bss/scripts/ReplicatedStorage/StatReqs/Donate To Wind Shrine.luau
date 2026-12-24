-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 8, Name: Description
        return nil;
    end,

    Check = function(p2, p3) -- Line: 13, Name: Check
        local v4 = require(game.ServerStorage.WindShrine).MakePlayerInfoReader(nil, p3);

        if not v4 then
            return false;
        end;

        for i, v in pairs(p2.Items) do
            if v4:GetDonationCount(i) < v then
                return false;
            end;
        end;

        return true;
    end
};