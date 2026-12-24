-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.New(p2, p3) -- Line: 7
    -- upvalues: u1 (copy)
    local v4 = setmetatable({}, u1);
    v4.Model = p2;

    if p3 then
        v4.AnchorCFrame = p3;
    else
        v4.AnchorCFrame = u1._GetDefaultAnchor(v4);
    end;

    local v5, v6 = u1._CaptureState(v4);
    v4.PartCache = v5;
    v4.AttachmentCache = v6;

    return v4;
end;

function u1.Transform(p7, p8, p9) -- Line: 27
    if not p7.Model.Parent then
        return;
    end;

    local v10 = p9 or p7.AnchorCFrame;

    for i, v in pairs(p7.PartCache) do
        i.Size = v.OriginalSize * p8;
        local Rotation = v.RelativeCF.Rotation;
        i.CFrame = v10 * CFrame.new(v.RelativeCF.Position * p8) * Rotation;
    end;

    for i, v in pairs(p7.AttachmentCache) do
        i.Position = v.OriginalPosition * p8;
    end;
end;

function u1._CaptureState(p11) -- Line: 49
    local v12 = p11.AnchorCFrame:Inverse();
    local v13 = {};
    local v14 = {};

    for _, descendant in pairs(p11.Model:GetDescendants()) do
        if descendant:IsA("BasePart") then
            v13[descendant] = {
                OriginalSize = descendant.Size,
                RelativeCF = v12 * descendant.CFrame
            };
        elseif descendant:IsA("Attachment") then
            v14[descendant] = {
                OriginalPosition = descendant.Position
            };
        end;
    end;

    return v13, v14;
end;

function u1._GetDefaultAnchor(p15) -- Line: 72
    local PrimaryPart = p15.Model.PrimaryPart;

    if PrimaryPart then
        return PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y / 2, 0);
    end;

    return p15.Model:GetPivot();
end;

return u1;