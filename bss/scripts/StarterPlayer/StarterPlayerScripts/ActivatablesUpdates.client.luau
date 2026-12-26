-- Decompiled with Potassium's decompiler.

local Activatables = require(game.ReplicatedStorage.Activatables);

while true do
    Activatables.Update();
    task.wait(0.25);
end;