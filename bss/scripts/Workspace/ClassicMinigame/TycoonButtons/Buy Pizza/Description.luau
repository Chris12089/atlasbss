-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1, Name: getDesc
    require(game.ReplicatedStorage.StatTools);
    local script_Parent = script.Parent;
    local LocalPlayer = game:GetService("Players").LocalPlayer;
    local Children = script_Parent.Buyers:GetChildren();
    local v2 = nil;

    for _, v in ipairs(Children) do
        if v.Value == LocalPlayer then
            v2 = true;
            break;
        end;
    end;

    if v2 then
        return script_Parent.Name .. " (Already Owned)";
    end;

    if script_Parent:FindFirstChild("OnePerServer") and script_Parent:FindFirstChild("BuyerName") then
        return script_Parent.Name .. " (Bought By " .. script_Parent.BuyerName.Value .. ")";
    end;

    local v3 = require(script_Parent.Cost)(p1);
    local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

    return script_Parent.Name .. " (" .. NumberCommas(v3.Amount) .. " Bricks 🧱)";
end;