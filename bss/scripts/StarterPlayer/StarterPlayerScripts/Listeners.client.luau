-- Decompiled with Potassium's decompiler.

local Listeners = game:GetService("ReplicatedStorage"):WaitForChild("ClientScripts"):WaitForChild("Listeners");
local v1 = {};

for _, child in ipairs(Listeners:GetChildren()) do
    v1[child.Name] = require(child);
end;