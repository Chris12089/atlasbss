-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local success, result = pcall(function() -- Line: 6
    -- upvalues: ReplicatedStorage (copy)
    local CatalogBeeBear = ReplicatedStorage:WaitForChild("Gui"):WaitForChild("CatalogBeeBear", 30);

    if CatalogBeeBear then
        require(CatalogBeeBear).Init();
    end;
end);

if not success then
    warn("Bee Bear did not start flying in his catalog: " .. tostring(result));
end;