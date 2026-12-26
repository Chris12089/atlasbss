-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local success, result = pcall(function() -- Line: 6
    -- upvalues: ReplicatedStorage (copy)
    local CubSkinShowcase = ReplicatedStorage:WaitForChild("Gui"):WaitForChild("CubSkinShowcase", 30);

    if CubSkinShowcase then
        require(CubSkinShowcase).Init();
    end;
end);

if not success then
    warn("Cub Buddy showcase did not start: " .. tostring(result));
end;