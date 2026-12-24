-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local Value = script_Parent:WaitForChild("Expiration").Value;
local Value2 = script_Parent:WaitForChild("Duration").Value;
local ServerTick = game.Workspace:WaitForChild("ServerTick");
local TimeString = require(game.ReplicatedStorage.TimeString);

while true do
    local v1 = math.floor(Value - ServerTick.Value) + 1;
    local math_clamp_ret = math.clamp(v1, 0, Value2);
    script_Parent.Description.Text = "Time: " .. TimeString(math_clamp_ret);
    local math_clamp_ret2 = math.clamp(math_clamp_ret / Value2, 0, 1);
    script_Parent.FillBar.Size = UDim2.new(math_clamp_ret2, 0, 1, 0);
    task.wait(1);
end;