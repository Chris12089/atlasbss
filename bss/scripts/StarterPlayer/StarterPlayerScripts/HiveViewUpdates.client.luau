-- Decompiled with Potassium's decompiler.

local HiveView = require(game.ReplicatedStorage.HiveView);

while true do
    local success, result = pcall(HiveView.Update);

    if not success then
        warn("HiveView update errored: " .. tostring(result));
    end;

    task.wait(0.25);
end;