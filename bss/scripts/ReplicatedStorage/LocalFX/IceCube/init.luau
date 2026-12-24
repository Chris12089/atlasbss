-- Decompiled with Potassium's decompiler.

return {
    Run = function(p1) -- Line: 7, Name: Run
        local Part = p1.Part;

        if not (Part and Part.Parent) then
            return;
        end;

        local v2 = script.IcePart:Clone();
        v2.Position = Part.Position;
        local v3 = require(game.ReplicatedStorage.WeldBetween)(Part, v2);
        v3.Parent = v2;
        v2.Parent = Part;
        v2.Sound.PlaybackSpeed = 0.975 + math.random() * 0.05;
        v2.Sound:Play();
        game:GetService("Debris"):AddItem(v3, p1.Dur or 3);
    end
};