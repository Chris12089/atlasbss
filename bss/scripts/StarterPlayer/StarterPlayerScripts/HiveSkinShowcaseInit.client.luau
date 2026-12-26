-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local success, result = pcall(function() -- Line: 6
    -- upvalues: ReplicatedStorage (copy)
    local HiveSkinShowcase = ReplicatedStorage:WaitForChild("Gui"):WaitForChild("HiveSkinShowcase", 30);

    if HiveSkinShowcase then
        require(HiveSkinShowcase).Init();
    end;
end);

if not success then
    warn("Hive Skin showcase did not start: " .. tostring(result));
end;