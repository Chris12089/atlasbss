-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.TimeString);

return {
    Validate = function(p1) -- Line: 7, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "No amount";
    end,

    UnitName = function(p2) -- Line: 13, Name: UnitName
        return "Stickers in Stack";
    end,

    Description = function(p3) -- Line: 19, Name: Description
        local _ = p3.Amount;

        return "Add " .. tostring(p3.Amount) .. " Stickers to the Sticker Stack.";
    end,

    GetStat = function(p4, p5, p6) -- Line: 25, Name: GetStat
        return p6 and 0 or #require(game.ReplicatedStorage.StickerStack).GetStackData(p5).IDs;
    end,

    Fulfill = function(p7, p8) -- Line: 40, Name: Fulfill
    end
};