-- Decompiled with Potassium's decompiler.

return {
    AddParts = function(p1) -- Line: 4, Name: AddParts
        local WeldBetween = require(game.ReplicatedStorage.WeldBetween);
        local CFrame = p1.CFrame;
        local v2 = script["Reindeer Puppy"];
        local CFrame2 = v2.CFrame;
        local BoolValue = Instance.new("BoolValue");
        BoolValue.Name = "BeequipPart";
        BoolValue.Value = true;

        for _, child in ipairs(v2:GetChildren()) do
            if child.Name == "AntlerPart" then
                local v3 = child:Clone();
                v3.CFrame = CFrame:ToWorldSpace((CFrame2:ToObjectSpace(child.CFrame)));
                v3.Parent = p1;
                v3.Anchored = false;
                v3.CanCollide = false;
                v3.Massless = true;
                BoolValue:Clone().Parent = v3;
                WeldBetween(v3, p1);
            end;
        end;
    end
};