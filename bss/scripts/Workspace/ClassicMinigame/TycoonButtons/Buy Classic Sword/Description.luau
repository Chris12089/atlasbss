-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1, Name: getDesc
    local StatTools = require(game.ReplicatedStorage.StatTools);
    local script_Parent = script.Parent;

    if not StatTools.CheckReqs(p1, require(script.Parent.Requirements)) then
        return script_Parent.Name .. " (Already Owned)";
    end;

    if script_Parent:FindFirstChild("BuyerName") then
        return script_Parent.Name .. " (Bought By " .. script_Parent.BuyerName.Value .. ")";
    end;

    local v2 = require(script_Parent.Cost)(p1);
    local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

    return script_Parent.Name .. " (" .. NumberCommas(v2.Amount) .. " Bricks 🧱)";
end;