-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = { "Humanoid", "VehicleSeat", "SkateboardPlatform" };
local success, result = pcall(function() -- Line: 19
    return UserSettings():IsUserFeatureEnabled("UserPortraitPopperFix");
end);
local u3 = success and result;
local Players = game:GetService("Players");
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = {};
local u8 = {};
local u9 = 0;
local u10 = 0;
local u11 = false;
local CFrame_new = CFrame.new;
local math_abs = math.abs;

local function OnCameraSubjectChanged() -- Line: 50
    -- upvalues: u8 (ref), u4 (ref), u11 (ref), u2 (copy), u3 (copy), u6 (ref)
    u8 = {};
    local CameraSubject = u4.CameraSubject;

    if CameraSubject then
        u11 = false;

        for _, v in pairs(u2) do
            if CameraSubject:IsA(v) then
                u11 = true;
                break;
            end;
        end;

        if CameraSubject:IsA("VehicleSeat") then
            u8 = CameraSubject:GetConnectedParts(true);
        end;

        if u3 then
            if CameraSubject:IsA("BasePart") then
                u6 = CameraSubject;

                return;
            end;

            if CameraSubject:IsA("Model") then
                u6 = CameraSubject.PrimaryPart;

                return;
            end;

            if CameraSubject:IsA("Humanoid") then
                u6 = CameraSubject.Torso;
            end;
        end;
    end;
end;

local function OnCharacterAdded(p12, p13) -- Line: 81
    -- upvalues: u7 (copy)
    u7[p12] = p13;
end;

local function OnPlayersChildAdded(u14) -- Line: 85
    -- upvalues: u7 (copy)
    if u14:IsA("Player") then
        u14.CharacterAdded:connect(function(p15) -- Line: 87
            -- upvalues: u14 (copy), u7 (ref)
            u7[u14] = p15;
        end);

        if u14.Character then
            u7[u14] = u14.Character;
        end;
    end;
end;

local function OnPlayersChildRemoved(p16) -- Line: 96
    -- upvalues: u7 (copy)
    if p16:IsA("Player") then
        u7[p16] = nil;
    end;
end;

local function OnWorkspaceChanged(p17) -- Line: 102
    -- upvalues: u4 (ref), u5 (ref), OnCameraSubjectChanged (copy)
    local v18 = p17 == "CurrentCamera" and workspace.CurrentCamera;

    if v18 then
        u4 = v18;

        if u5 then
            u5:disconnect();
        end;

        u5 = u4:GetPropertyChangedSignal("CameraSubject"):connect(OnCameraSubjectChanged);
        OnCameraSubjectChanged();
    end;
end;

function v1.Update(p19, p20) -- Line: 122
    -- upvalues: u11 (ref), u4 (ref), u3 (copy), u6 (ref), u7 (copy), u8 (ref), u10 (ref), math_abs (copy), u9 (ref), CFrame_new (copy)
    if u11 then
        local CFrame2 = u4.CFrame;
        local p = u4.Focus.p;

        if u3 and u6 then
            p = u6.CFrame.p;
        end;

        local Tagged = game:GetService("CollectionService"):GetTagged("CamIgnore");

        for _, v in pairs(u7) do
            Tagged[#Tagged + 1] = v;
        end;

        for i = 1, #u8 do
            Tagged[#Tagged + 1] = u8[i];
            local _ = i;
        end;

        local LargestCutoffDistance = u4:GetLargestCutoffDistance(Tagged);
        local Magnitude = (CFrame2.p - p).Magnitude;

        if math_abs(Magnitude - u10) > 0.001 then
            u9 = 0;
        end;

        if LargestCutoffDistance < u9 then
            LargestCutoffDistance = u9;
        end;

        if LargestCutoffDistance > 0 then
            u4.CFrame = CFrame2 + CFrame2.lookVector * LargestCutoffDistance;
            u9 = LargestCutoffDistance - 0.3;

            if u9 < 0 then
                u9 = 0;
            end;
        end;

        u10 = Magnitude;
        local v21 = p20 and p20:GetShiftLock() and (not p20:IsInFirstPerson() and (p20:GetCameraActualZoom() < 1 and p20.lastSubjectPosition));

        if v21 then
            u4.Focus = CFrame_new(v21);
            u4.CFrame = CFrame_new(v21 - 0.5 * p20:GetCameraLook(), v21);
        end;
    end;
end;

workspace.Changed:connect(OnWorkspaceChanged);
local workspace_CurrentCamera = workspace.CurrentCamera;

if workspace_CurrentCamera then
    u4 = workspace_CurrentCamera;

    if u5 then
        u5:disconnect();
    end;

    u5 = u4:GetPropertyChangedSignal("CameraSubject"):connect(OnCameraSubjectChanged);
    OnCameraSubjectChanged();
end;

Players.ChildRemoved:connect(OnPlayersChildRemoved);
Players.ChildAdded:connect(OnPlayersChildAdded);

for _, v in pairs(Players:GetPlayers()) do
    OnPlayersChildAdded(v);
end;

return v1;