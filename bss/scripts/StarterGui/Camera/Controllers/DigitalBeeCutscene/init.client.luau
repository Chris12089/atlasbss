-- Decompiled with Potassium's decompiler.

local u1 = {};
local CameraTools = require(game.ReplicatedStorage.CameraTools);
local TweenService = game:GetService("TweenService");
local XmasTreeTools = require(game.ReplicatedStorage.XmasTreeTools);
require(game.ReplicatedStorage.XmasOrnamentTypes);
local Init = script:WaitForChild("Init");
local Update = script:WaitForChild("Update");
local Close = script:WaitForChild("Close");
local LocalPlayer = game:GetService("Players").LocalPlayer;
LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui");
LocalPlayer:WaitForChild("PlayerScripts");
local u2 = nil;
local CFrameValue = Instance.new("CFrameValue");
TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
local u3 = nil;
XmasTreeTools.GetSlots();
local u4 = false;

function u1.Update(p5, p6) -- Line: 74
    -- upvalues: u4 (ref), CameraTools (copy), CFrameValue (copy)
    if u4 then
        u4 = false;

        return "Default";
    end;

    CameraTools.CFrame = CFrameValue.Value;
end;

function Init.OnInvoke(p7, p8) -- Line: 89
    -- upvalues: LocalPlayer (ref), u4 (ref), CameraTools (copy), u2 (ref), CFrameValue (copy), u3 (ref), TweenService (copy)
    LocalPlayer = p7;
    u4 = false;
    require(game.ReplicatedStorage.Gui.GuiTools).HideAll();
    CameraTools.CameraType = "Scriptable";
    u2 = p8;
    local DBCave = workspace.Map.Buildings.DBCave;
    local CFrame_new_ret = CFrame.new(DBCave.DBCamPos.Position, DBCave.DBCamTarget.Position);
    CFrameValue.Value = CameraTools.GetActiveCFrame();
    u3 = TweenService:Create(CFrameValue, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        Value = CFrame_new_ret
    });
    u3:Play();
    require(game.ReplicatedStorage.LocalCameraTools).DisablePlayerMovement();
    LocalPlayer:Move(Vector3.new(), true);
end;

function Update.OnInvoke(p9, p10) -- Line: 162
    -- upvalues: u2 (ref), u1 (copy)
    u2 = p10;

    return u1.Update(p9, p10);
end;

function Close.OnInvoke(p11, p12) -- Line: 173
    -- upvalues: u3 (ref)
    local Character = p11.Character;
    local v13 = Character ~= nil and Character:FindFirstChild("Humanoid");

    if v13 then
        v13:ChangeState(Enum.HumanoidStateType.PlatformStanding);
    end;

    require(game.ReplicatedStorage.LocalCameraTools).EnablePlayerMovement();

    if u3 ~= nil then
        u3:Cancel();
        u3 = nil;
    end;

    require(game.ReplicatedStorage.Gui.GuiTools).ShowAll();
end;