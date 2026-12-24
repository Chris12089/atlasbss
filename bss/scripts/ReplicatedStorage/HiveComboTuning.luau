-- Decompiled with Potassium's decompiler.

local u1 = {};
local RunService = game:GetService("RunService");
u1.STANDARD = {
    BorderWidth = 0.26,
    BorderStandOut = 0.35,
    BorderGlow = 1.25,
    RainbowAmount = 0.13,
    RainbowSpeed = 0.07,
    PulseStrength = 0.2,
    PulseSpeed = 0.5,
    LockedSeeThrough = 0.5,
    SignGaps = true,
    BoxSize = 0.6,
    BoxGrowTime = 0.12,
    PopUpTime = 6,
    PopUpOpenTime = 0.35,
    WarningEnabled = true,
    SwapTime = require(game.ReplicatedStorage.SlotSwapper).AnimationTime
};
u1.LIMITS = {
    SignGaps = "boolean",
    WarningEnabled = "boolean",
    BorderWidth = { 0.05, 0.8 },
    BorderStandOut = { 0, 1.5 },
    BorderGlow = { 1, 2.5 },
    RainbowAmount = { 0, 1 },
    RainbowSpeed = { 0, 1 },
    PulseStrength = { 0, 1 },
    PulseSpeed = { 0, 3 },
    LockedSeeThrough = { 0, 0.95 },
    BoxSize = { 0.3, 1.5 },
    BoxGrowTime = { 0, 1 },
    PopUpTime = { 1, 15 },
    PopUpOpenTime = { 0.05, 1.5 },
    SwapTime = { 0.1, 2 }
};
local u2 = nil;
local BindableEvent = Instance.new("BindableEvent");
u1.Changed = BindableEvent.Event;

local function fireChanged() -- Line: 99
    -- upvalues: BindableEvent (copy)
    BindableEvent:Fire();
end;

function u1.IsValid(p3, p4) -- Line: 104
    -- upvalues: u1 (copy)
    local v5 = u1.LIMITS[p3];

    if v5 == nil then
        return false;
    end;

    if v5 == "boolean" then
        return type(p4) == "boolean";
    end;

    local v6;

    if type(p4) == "number" and (p4 == p4 and v5[1] <= p4) then
        v6 = p4 <= v5[2];
    else
        v6 = false;
    end;

    return v6;
end;

function u1.GetSaved(p7) -- Line: 120
    -- upvalues: u1 (copy)
    local HiveComboSettings = game.ReplicatedStorage:FindFirstChild("HiveComboSettings");

    if HiveComboSettings then
        HiveComboSettings = HiveComboSettings:FindFirstChild(p7);
    end;

    if HiveComboSettings and (HiveComboSettings:IsA("NumberValue") or HiveComboSettings:IsA("BoolValue")) and u1.IsValid(p7, HiveComboSettings.Value) then
        return HiveComboSettings.Value;
    end;

    return nil;
end;

function u1.Get(p8) -- Line: 138
    -- upvalues: u2 (ref), u1 (copy)
    if u2 and u1.IsValid(p8, u2[p8]) then
        return u2[p8];
    end;

    local Saved = u1.GetSaved(p8);

    if Saved == nil then
        return u1.STANDARD[p8];
    end;

    return Saved;
end;

function u1.SetPreview(p9) -- Line: 154
    -- upvalues: RunService (copy), u2 (ref), BindableEvent (copy)
    if not RunService:IsClient() then
        return;
    end;

    if type(p9) == "table" then
        u2 = table.clone(p9);
    else
        u2 = nil;
    end;

    BindableEvent:Fire();
end;

local function watchFolder(p10) -- Line: 173
    -- upvalues: fireChanged (copy), BindableEvent (copy)
    local function watchValue(p11) -- Line: 175
        -- upvalues: fireChanged (ref)
        if p11:IsA("ValueBase") then
            p11.Changed:Connect(fireChanged);
        end;
    end;

    for _, child in ipairs(p10:GetChildren()) do
        if child:IsA("ValueBase") then
            child.Changed:Connect(fireChanged);
        end;
    end;

    p10.ChildAdded:Connect(function(p12) -- Line: 185
        -- upvalues: fireChanged (ref), BindableEvent (ref)
        if p12:IsA("ValueBase") then
            p12.Changed:Connect(fireChanged);
        end;

        BindableEvent:Fire();
    end);
    p10.ChildRemoved:Connect(fireChanged);
end;

local HiveComboSettings = game.ReplicatedStorage:FindFirstChild("HiveComboSettings");

if HiveComboSettings then
    watchFolder(HiveComboSettings);
else
    local u13 = nil;
    u13 = game.ReplicatedStorage.ChildAdded:Connect(function(p14) -- Line: 198
        -- upvalues: u13 (ref), watchFolder (copy), BindableEvent (copy)
        if p14.Name == "HiveComboSettings" then
            u13:Disconnect();
            watchFolder(p14);
            BindableEvent:Fire();
        end;
    end);
end;

return u1;