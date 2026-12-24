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
local ScreenGui = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui");
LocalPlayer:WaitForChild("PlayerScripts");
local XmasTree = ScreenGui:WaitForChild("XmasTree");
require(game.ReplicatedStorage.ScreenInfo).ResizeGui(XmasTree);
local Scroller = XmasTree:WaitForChild("Scroller");
Scroller:WaitForChild("LeftButton");
Scroller:WaitForChild("RightButton");
Scroller:WaitForChild("IndexLabel");
local OrnamentInfo = XmasTree:WaitForChild("OrnamentInfo");
OrnamentInfo:WaitForChild("SourceLabel");
OrnamentInfo:WaitForChild("DescLabel");
OrnamentInfo:WaitForChild("NameLabel");
local u2 = nil;
local CFrameValue = Instance.new("CFrameValue");
TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
local u3 = nil;
local Slots = XmasTreeTools.GetSlots();
local u4 = false;

function u1.Update(p5, p6) -- Line: 91
    -- upvalues: u4 (ref), CameraTools (copy), CFrameValue (copy)
    if u4 then
        u4 = false;

        return "Default";
    end;

    CameraTools.CFrame = CFrameValue.Value;
end;

function Init.OnInvoke(p7, p8) -- Line: 109
    -- upvalues: LocalPlayer (ref), u4 (ref), CameraTools (copy), u2 (ref), XmasTreeTools (copy), CFrameValue (copy), Slots (copy), u3 (ref), TweenService (copy)
    LocalPlayer = p7;
    u4 = false;
    require(game.ReplicatedStorage.MenuTools).HideRoot();
    local Active = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();

    if Active then
        Active:Hide();
    end;

    require(game.ReplicatedStorage.Gui.TileDisplay).Hide();
    require(game.ReplicatedStorage.Activatables).HideButton();
    CameraTools.CameraType = "Scriptable";
    u2 = p8;
    local Tree = XmasTreeTools.GetTree();
    CFrameValue.Value = CFrame.new(Tree.AttachFarView.WorldPosition, Tree.AttachCenter.WorldPosition);
    local Value = script.ActiveSlot.Value;
    local u9 = Slots[Value];
    local CamCFrame = Slots[Value].CamCFrame;
    task.spawn(function() -- Line: 165
        -- upvalues: u9 (copy), u3 (ref), TweenService (ref), CFrameValue (ref), CamCFrame (copy), XmasTreeTools (ref), u4 (ref)
        task.wait();
        script.Sleighbells:Play();
        local v10 = script.SlotSparkles:Clone();
        v10.CFrame = u9.SlotCFrame;
        v10.Parent = workspace.Particles;
        u3 = TweenService:Create(CFrameValue, TweenInfo.new(1.75, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Value = CamCFrame
        });
        u3:Play();
        task.wait(1.5);
        v10.Sparkles.Rate = 30;
        task.wait(0.4);
        script.XmasBell:Play();
        require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
            Radius = 8,
            Dur = 0.9,
            Pos = u9.SlotCFrame.Position,
            Color = Color3.fromRGB(239, 241, 150)
        });
        task.wait(0.1);
        XmasTreeTools.LocalCreateActiveOrnamentModels();
        task.wait(1.7);
        v10:Destroy();
        u4 = true;
    end);
    require(game.ReplicatedStorage.LocalCameraTools).DisablePlayerMovement();
    LocalPlayer:Move(Vector3.new(), true);
end;

function Update.OnInvoke(p11, p12) -- Line: 231
    -- upvalues: u2 (ref), u1 (copy)
    u2 = p12;

    return u1.Update(p11, p12);
end;

function Close.OnInvoke(p13, p14) -- Line: 245
    -- upvalues: u3 (ref)
    local Character = p13.Character;
    local v15 = Character ~= nil and Character:FindFirstChild("Humanoid");

    if v15 then
        v15:ChangeState(Enum.HumanoidStateType.PlatformStanding);
    end;

    require(game.ReplicatedStorage.LocalCameraTools).EnablePlayerMovement();

    if u3 ~= nil then
        u3:Cancel();
        u3 = nil;
    end;

    local Active = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();

    if Active then
        Active:Reveal();
    end;

    require(game.ReplicatedStorage.MenuTools).ShowRoot();
    require(game.ReplicatedStorage.Gui.TileDisplay).Show();
    require(game.ReplicatedStorage.Activatables).ShowButton();
end;