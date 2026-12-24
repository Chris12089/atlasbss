-- Decompiled with Potassium's decompiler.

return function() -- Line: 3, Name: getMsg
    local TagPotData = require(game.ReplicatedStorage.LocalNectarPots).GetTagPotData(script.Parent.NectarPotTag.Value);

    if TagPotData and TagPotData.Type then
        return "Claim " .. TagPotData.Type .. " Nectar from the Pot?", "Blue", false;
    end;

    return "Inspect the Nectar Pot", "Blue", false;
end;