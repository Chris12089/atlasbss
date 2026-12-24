-- Decompiled with Potassium's decompiler.

return function() -- Line: 2, Name: getMsg
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v1 then
        return "";
    end;

    if not require(game.ReplicatedStorage.StickerStack).IsOffCooldown(v1) then
        return "Your Sticker Stack Boost is Activated!", nil, true, true;
    end;

    if require(game.ReplicatedStorage.StickerStack.StickerStackMachine).IsAnimating() then
        return "Your Stickers are charging up the Stack...", nil, true, true;
    end;

    return "Add a Sticker to the Sticker Stack", nil, false;
end;