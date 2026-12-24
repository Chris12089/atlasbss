-- Decompiled with Potassium's decompiler.

return function() -- Line: 2
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v1 then
        return;
    end;

    if require(game.ReplicatedStorage.StickerStack.StickerStackMachine).IsAnimating() then
        return;
    end;

    if not require(game.ReplicatedStorage.StickerStack).IsOffCooldown(v1) then
        return;
    end;

    require(game.ReplicatedStorage.StickerStack.StickerStackMachine).ToggleGui();
end;