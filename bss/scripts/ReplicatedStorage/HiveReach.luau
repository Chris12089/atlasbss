-- Decompiled with Potassium's decompiler.

local u1 = {
    Enabled = true
};
local RunService = game:GetService("RunService");
local Players = game:GetService("Players");

local function getOwnHive(p2) -- Line: 51
    local Honeycomb = p2:FindFirstChild("Honeycomb");

    if Honeycomb then
        Honeycomb = Honeycomb.Value;
    end;

    if not (Honeycomb and Honeycomb.Parent) then
        return nil;
    end;

    local Owner = Honeycomb:FindFirstChild("Owner");

    if Owner and Owner.Value == p2 then
        return Honeycomb;
    end;

    return nil;
end;

local function hiveMiddle(p3) -- Line: 61
    local Platform = p3:FindFirstChild("Platform");

    if Platform then
        Platform = Platform.Value;
    end;

    if Platform then
        Platform = Platform:FindFirstChild("Platform");
    end;

    if Platform and Platform:IsA("BasePart") then
        return Platform.Position;
    end;

    local SpawnPos = p3:FindFirstChild("SpawnPos");

    if SpawnPos and SpawnPos:IsA("CFrameValue") then
        return SpawnPos.Value.Position;
    end;

    return p3:GetPivot().Position;
end;

local function switchedOn() -- Line: 77
    -- upvalues: u1 (copy), RunService (copy)
    if u1.Enabled then
        return (not RunService:IsStudio() or script:GetAttribute("TestPlayerCheckOff") ~= true) and true or false;
    end;

    return false;
end;

function u1.Message(p4) -- Line: 86
    return string.format("Cannot %s away from your hive", p4 or "do that");
end;

function u1.IsNear(p5, p6) -- Line: 92
    -- upvalues: hiveMiddle (copy)
    local Honeycomb = p5:FindFirstChild("Honeycomb");

    if Honeycomb then
        Honeycomb = Honeycomb.Value;
    end;

    if Honeycomb and Honeycomb.Parent then
        local Owner = Honeycomb:FindFirstChild("Owner");

        if not Owner or Owner.Value ~= p5 then
            Honeycomb = nil;
        end;
    else
        Honeycomb = nil;
    end;

    if not Honeycomb then
        return false;
    end;

    local Character = p5.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    if not Character then
        return false;
    end;

    local v7 = hiveMiddle(Honeycomb);
    local Position = Character.Position;

    if (p6 or 45) < Vector2.new(Position.X - v7.X, Position.Z - v7.Z).Magnitude then
        return false;
    end;

    local v8 = Position.Y - v7.Y;
    local v9;

    if v8 >= -15 then
        v9 = v8 <= 60;
    else
        v9 = false;
    end;

    return v9;
end;

function u1.ClientCheck(u10) -- Line: 114
    -- upvalues: u1 (copy), RunService (copy), Players (copy)
    local success, result = pcall(function() -- Line: 118
        -- upvalues: u1 (ref), RunService (ref), Players (ref), u10 (copy)
        local v11;

        if u1.Enabled then
            v11 = (not RunService:IsStudio() or script:GetAttribute("TestPlayerCheckOff") ~= true) and true or false;
        else
            v11 = false;
        end;

        if not v11 then
            return true;
        end;

        if u1.IsNear(Players.LocalPlayer, 45) then
            return true;
        end;

        require(game.ReplicatedStorage.AlertBoxes):Push(u1.Message(u10), nil, "Red");

        return false;
    end);

    if success then
        return result;
    end;

    warn("Hive Reach: " .. tostring(result));

    return true;
end;

return u1;