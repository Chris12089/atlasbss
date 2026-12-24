-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = false;

local function hideMeter(p3) -- Line: 27
    if p3:IsA("BillboardGui") then
        p3.Enabled = false;
    end;
end;

local function updateBall(p4) -- Line: 34
    -- upvalues: hideMeter (copy)
    local Attribute = p4:GetAttribute("GolfOwner");

    if not Attribute then
        return;
    end;

    if Attribute == game.Players.LocalPlayer.UserId then
        return;
    end;

    p4.LocalTransparencyModifier = 0.6;
    local Attachment = p4:FindFirstChild("Attachment");

    if Attachment and not Attachment:GetAttribute("GolfMeterHidden") then
        Attachment:SetAttribute("GolfMeterHidden", true);
        Attachment.ChildAdded:Connect(hideMeter);

        for _, child in ipairs(Attachment:GetChildren()) do
            if child:IsA("BillboardGui") then
                child.Enabled = false;
            end;
        end;
    end;
end;

local function initBall(u5) -- Line: 56
    -- upvalues: updateBall (copy)
    if not u5:IsA("BasePart") then
        return;
    end;

    u5:GetAttributeChangedSignal("GolfOwner"):Connect(function() -- Line: 61
        -- upvalues: updateBall (ref), u5 (copy)
        updateBall(u5);
    end);
    updateBall(u5);
end;

function v1.Init() -- Line: 70
    -- upvalues: u2 (ref), initBall (copy)
    if u2 then
        return;
    end;

    u2 = true;
    local BoostBalls = workspace:WaitForChild("BoostBalls", 60);

    if not BoostBalls then
        return;
    end;

    BoostBalls.ChildAdded:Connect(initBall);

    for _, child in ipairs(BoostBalls:GetChildren()) do
        initBall(child);
    end;
end;

return v1;