-- Decompiled with Potassium's decompiler.

local v1 = {};
local QuestMenuData = require(script.Parent:WaitForChild("QuestMenuData"));
local Color3_fromRGB_ret = Color3.fromRGB(190, 190, 190);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 255, 255);
local u2 = {};

local function makeImageIcon(p3) -- Line: 34
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.Image = p3.Texture;

    return ImageLabel;
end;

local function makeModelIcon(p4) -- Line: 47
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local Attribute = p4:GetAttribute("IconCamera");

    if typeof(Attribute) ~= "CFrame" then
        return nil;
    end;

    local ViewportFrame = Instance.new("ViewportFrame");
    ViewportFrame.BackgroundTransparency = 1;
    ViewportFrame.BorderSizePixel = 0;
    ViewportFrame.Ambient = Color3_fromRGB_ret;
    ViewportFrame.LightColor = Color3_fromRGB_ret2;
    ViewportFrame.LightDirection = Vector3.new(0.4, -1, 0.8);
    p4:Clone().Parent = ViewportFrame;
    local Camera = Instance.new("Camera");
    Camera.Name = "IconCamera";
    Camera.FieldOfView = p4:GetAttribute("IconFOV") or 30;
    Camera.CFrame = Attribute;
    Camera.Parent = ViewportFrame;
    ViewportFrame.CurrentCamera = Camera;

    return ViewportFrame;
end;

function v1.Has(p5) -- Line: 77
    -- upvalues: QuestMenuData (copy)
    local NpcKey = QuestMenuData.GetNpcKey(p5);
    local v6;

    if NpcKey == nil then
        v6 = false;
    else
        v6 = script:FindFirstChild(NpcKey) ~= nil;
    end;

    return v6;
end;

function v1.Make(p7) -- Line: 86
    -- upvalues: QuestMenuData (copy), u2 (copy), makeModelIcon (copy)
    local NpcKey = QuestMenuData.GetNpcKey(p7);

    if not NpcKey then
        return nil;
    end;

    local v8 = u2[NpcKey];

    if v8 == nil then
        local v9 = script:FindFirstChild(NpcKey);

        if v9 and v9:IsA("Decal") then
            v8 = Instance.new("ImageLabel");
            v8.BackgroundTransparency = 1;
            v8.BorderSizePixel = 0;
            v8.ScaleType = Enum.ScaleType.Fit;
            v8.Image = v9.Texture;
        elseif v9 and v9:IsA("Model") then
            v8 = makeModelIcon(v9);
        end;

        v8 = v8 or false;
        u2[NpcKey] = v8;
    end;

    if not v8 then
        return nil;
    end;

    local v10 = v8:Clone();
    v10.Name = "NpcIcon";

    if v10:IsA("ViewportFrame") then
        v10.CurrentCamera = v10:FindFirstChildOfClass("Camera");
    end;

    return v10;
end;

function v1.SetTransparency(p11, p12) -- Line: 125
    p11.ImageTransparency = p12;
end;

return v1;