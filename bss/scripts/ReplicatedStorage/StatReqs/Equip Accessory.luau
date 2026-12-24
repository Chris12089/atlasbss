-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        return nil;
    end,

    Check = function(p2, p3) -- Line: 13, Name: Check
        if not (p3 and p2) then
            return false;
        end;

        local v4 = p2.Accessories or {};

        if p2.Accessory then
            v4 = require(game.ReplicatedStorage.DeepCopy)(v4);
            table.insert(v4, p2.Accessory);
        end;

        local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
        local v5 = false;

        for _, v in ipairs(v4) do
            if ItemPackages.PlayerHasEquipped({
                Category = "Accessory",
                Type = v
            }, p3) then
                v5 = true;
            elseif not p2.AnyAccessory then
                return false;
            end;
        end;

        return v5;
    end
};