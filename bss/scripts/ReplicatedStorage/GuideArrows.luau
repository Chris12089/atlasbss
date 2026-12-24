-- Decompiled with Potassium's decompiler.

local v1 = {};
local IsHiveHub = require(game.ReplicatedFirst.PlaceInfo).IsHiveHub;
local u2 = false;
local u3 = false;
game.Workspace:WaitForChild("Honeycombs"):GetChildren();

local function makeHiveGuidesInvisible() -- Line: 12
    -- upvalues: u3 (ref)
    if not u3 then
        return;
    end;

    local Children = game.Workspace:WaitForChild("Honeycombs"):GetChildren();

    for _, v in ipairs(Children) do
        local localpatharrow = v:FindFirstChild("localpatharrow");

        if localpatharrow then
            localpatharrow:Destroy();
        end;
    end;

    u3 = false;
end;

local function updateHiveGuides(p4) -- Line: 29
    -- upvalues: IsHiveHub (copy), u3 (ref)
    if IsHiveHub then
        return;
    end;

    local Character = p4.Character;

    if not Character then
        return;
    end;

    local Children = game.Workspace:WaitForChild("Honeycombs"):GetChildren();
    local LowerTorso = Character:FindFirstChild("LowerTorso");

    if not LowerTorso then
        return;
    end;

    local WaistFrontAttachment = LowerTorso:FindFirstChild("WaistFrontAttachment");

    if not WaistFrontAttachment then
        return;
    end;

    for _, v in ipairs(Children) do
        local localpatharrow = v:FindFirstChild("localpatharrow");

        if v.Owner.Value == nil then
            local patharrow = v:WaitForChild("patharrow");

            if not localpatharrow then
                localpatharrow = patharrow:Clone();
                localpatharrow.Name = "localpatharrow";
                localpatharrow.Parent = v;
            end;

            local PrimaryPartCFrame = patharrow:GetPrimaryPartCFrame();
            local PrimaryPartCFrame2 = Character:GetPrimaryPartCFrame();
            local v5;

            if (PrimaryPartCFrame.p - PrimaryPartCFrame2.p).Magnitude > 10 then
                local unit = (PrimaryPartCFrame.p - PrimaryPartCFrame2.p).unit;
                local Vector3_new_ret = Vector3.new(unit.X, 0, unit.Z);
                localpatharrow:SetPrimaryPartCFrame(CFrame.new(PrimaryPartCFrame.p - Vector3_new_ret * 5, PrimaryPartCFrame.p + Vector3_new_ret) * CFrame.fromOrientation(-1.5707963267948966, 0, 0));
                localpatharrow.Beam.Attachment1 = WaistFrontAttachment;
                v5 = 0;
            else
                localpatharrow.Beam.Attachment1 = nil;
                v5 = 1;
            end;

            localpatharrow.Point1.Transparency = v5;
            localpatharrow.Point2.Transparency = v5;
            localpatharrow.Base.Transparency = v5;
        elseif localpatharrow then
            localpatharrow:Destroy();
        end;
    end;

    u3 = true;
end;

function v1.Update() -- Line: 117
    -- upvalues: u2 (ref), makeHiveGuidesInvisible (copy), updateHiveGuides (copy)
    if u2 then
        return;
    end;

    local LocalPlayer = game:GetService("Players").LocalPlayer;

    if not LocalPlayer then
        return;
    end;

    local Honeycomb = LocalPlayer:FindFirstChild("Honeycomb");

    if not Honeycomb or Honeycomb.Value == nil then
        updateHiveGuides(LocalPlayer);

        return;
    end;

    makeHiveGuidesInvisible();
    u2 = true;
end;

return v1;