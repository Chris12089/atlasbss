-- Decompiled with Potassium's decompiler.

return {
    AddParts = function(p1) -- Line: 4, Name: AddParts
        local WeldBetween = require(game.ReplicatedStorage.WeldBetween);
        local CFrame = p1.CFrame;
        local script_Festive = script.Festive;
        local CFrame2 = script_Festive.CFrame;
        local BoolValue = Instance.new("BoolValue");
        BoolValue.Name = "BeequipPart";
        BoolValue.Value = true;
        local v2 = script_Festive.Wreath:Clone();
        v2.CFrame = CFrame:ToWorldSpace((CFrame2:ToObjectSpace(v2.CFrame)));
        v2.Parent = p1;
        v2.Anchored = false;
        v2.CanCollide = false;
        v2.Massless = true;
        BoolValue:Clone().Parent = v2;
        WeldBetween(v2, p1);
        v2.Massless = true;
    end
};