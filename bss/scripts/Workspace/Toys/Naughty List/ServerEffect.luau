-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 3
    script.Parent.CameraTarget.SoundNaughty:Play();
    require(game.ServerStorage.GameEffectsServer).Run({
        Type = "NaughtyList",
        Player = p1
    });
end;