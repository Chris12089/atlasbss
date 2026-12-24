-- Decompiled with Potassium's decompiler.

return function() -- Line: 3, Name: run
    require(game.ReplicatedStorage.Gui.MinigameGui).StartGame("MemoryMatch", {
        GameType = script.Parent.GameType.Value
    });
end;