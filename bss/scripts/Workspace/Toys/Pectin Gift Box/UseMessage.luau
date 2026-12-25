-- Decompiled with Potassium's decompiler.

return function() -- Line: 2, Name: getMsg
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v2 = v1.Totals.ToyUses[script.Parent.Name];
    local v3;

    if script.Parent:FindFirstChild("DisplayName") then
        v3 = script.Parent.DisplayName.Value;
    else
        v3 = script.Parent.Name;
    end;

    if v2 and v2 > 0 then
        return "You Already Opened the " .. v3, "Red", true, true;
    end;

    local v4 = v1.Eggs.Xmas2026Tracker or 0;
    local Value = script.Parent.DecoCount.Value;
    local v5 = "Open the " .. v3;

    if Value <= v4 then
        return v5;
    end;

    local v6 = "Help " .. tostring(Value) .. " Character";

    if Value > 1 then
        v6 = v6 .. "s";
    end;

    return v6 .. " Prepare for Beesmas to " .. v5 .. " (" .. v4 .. "/" .. Value .. ")", "Red", true, true;
end;