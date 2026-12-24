-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        return nil;
    end,

    Check = function(p2, p3) -- Line: 62, Name: Check
        if not (p3 and (p2 and p2.Items)) then
            return false;
        end;

        local Items = p2.Items;
        local v4 = not Items and p2.Item and { p2.Item } or Items;
        local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
        local v5 = true;

        for _, v in ipairs(v4) do
            if v5 then
                v5 = ItemPackages.PlayerHas(v, p3);
            end;

            if not v5 then
                break;
            end;
        end;

        return v5;
    end
};