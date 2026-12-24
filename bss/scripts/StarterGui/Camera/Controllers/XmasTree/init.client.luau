-- Decompiled with Potassium's decompiler.

local u1 = {};
local CameraTools = require(game.ReplicatedStorage.CameraTools);
local TweenService = game:GetService("TweenService");
local XmasTreeTools = require(game.ReplicatedStorage.XmasTreeTools);
local XmasOrnamentTypes = require(game.ReplicatedStorage.XmasOrnamentTypes);
local Init = script:WaitForChild("Init");
local Update = script:WaitForChild("Update");
local Close = script:WaitForChild("Close");
local LocalPlayer = game:GetService("Players").LocalPlayer;
local ScreenGui = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui");
LocalPlayer:WaitForChild("PlayerScripts");
local XmasTree = ScreenGui:WaitForChild("XmasTree");
require(game.ReplicatedStorage.ScreenInfo).ResizeGui(XmasTree);
local Scroller = XmasTree:WaitForChild("Scroller");
local LeftButton = Scroller:WaitForChild("LeftButton");
local RightButton = Scroller:WaitForChild("RightButton");
local IndexLabel = Scroller:WaitForChild("IndexLabel");
local OrnamentInfo = XmasTree:WaitForChild("OrnamentInfo");
local SourceLabel = OrnamentInfo:WaitForChild("SourceLabel");
local DescLabel = OrnamentInfo:WaitForChild("DescLabel");
local NameLabel = OrnamentInfo:WaitForChild("NameLabel");
local u2 = nil;
local CFrameValue = Instance.new("CFrameValue");
local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
local u3 = nil;
local Slots = XmasTreeTools.GetSlots();
local u4 = -1;
local u5 = {};

local function shiftSlot(p6) -- Line: 68
    -- upvalues: u4 (ref), Slots (copy), u1 (copy)
    local v7 = u4 + p6;

    if v7 < 0 then
        v7 = v7 + #Slots;
    end;

    local v8 = math.floor((v7 - 1) % #Slots) + 1;
    u1.ViewSlot(v8);
end;

LeftButton.MouseButton1Click:Connect(function(p9) -- Line: 82
    -- upvalues: u4 (ref), Slots (copy), u1 (copy)
    local v10 = u4 + -1;

    if v10 < 0 then
        v10 = v10 + #Slots;
    end;

    local v11 = math.floor((v10 - 1) % #Slots) + 1;
    u1.ViewSlot(v11);
end);
RightButton.MouseButton1Click:Connect(function(p12) -- Line: 86
    -- upvalues: u4 (ref), Slots (copy), u1 (copy)
    local v13 = u4 + 1;

    if v13 < 0 then
        v13 = v13 + #Slots;
    end;

    local v14 = math.floor((v13 - 1) % #Slots) + 1;
    u1.ViewSlot(v14);
end);

function u1.ViewSlot(p15, p16) -- Line: 107
    -- upvalues: u4 (ref), IndexLabel (copy), Slots (copy), XmasOrnamentTypes (copy), XmasTreeTools (copy), SourceLabel (copy), DescLabel (copy), NameLabel (copy), u3 (ref), TweenService (copy), CFrameValue (copy), TweenInfo_new_ret (copy), CameraTools (copy)
    if p15 == u4 then
        return;
    end;

    u4 = p15;
    IndexLabel.Text = tostring(p15) .. " / " .. tostring(#Slots);
    local BySlotIndex = XmasOrnamentTypes.GetBySlotIndex(p15);
    local v17 = XmasTreeTools.LocalPlayerHasOrnament(BySlotIndex.Name);
    local v18 = require(game.ReplicatedStorage.NPCs).Get(BySlotIndex.Source);
    local v19;

    if v17 or not BySlotIndex.SourceHidden then
        if v18 then
            if v18.DisplayName then
                v19 = v18.DisplayName;
            else
                v19 = v18.Name;
            end;
        else
            v19 = BySlotIndex.Source;
        end;
    else
        v19 = "???";
    end;

    SourceLabel.Text = "From: " .. v19;
    DescLabel.TextScaled = false;

    if v17 then
        NameLabel.Text = BySlotIndex.Name;
        local v20 = BySlotIndex.Desc .. "\n\n- Boosts -";
        local StatModifiers = require(game.ReplicatedStorage.StatModifiers);

        for _, v in ipairs(BySlotIndex.Buffs) do
            v20 = v20 .. "\n" .. StatModifiers.Description(v);
        end;

        DescLabel.Text = v20 .. "\n";
        DescLabel.TextScaled = not DescLabel.TextFits;
    else
        NameLabel.Text = "???";

        if v19 == "???" then
            DescLabel.Text = "???";
        else
            DescLabel.Text = "Talk to " .. v19 .. " to learn more.";
        end;
    end;

    local CamCFrame = Slots[p15].CamCFrame;

    if p16 then
        CFrameValue.Value = CamCFrame;
        CameraTools.CFrame = CamCFrame;

        return;
    end;

    u3 = TweenService:Create(CFrameValue, TweenInfo_new_ret, {
        Value = CamCFrame
    });
    u3:Play();
end;

function u1.Update(p21, p22) -- Line: 225
    -- upvalues: CameraTools (copy), CFrameValue (copy)
    CameraTools.CFrame = CFrameValue.Value;
end;

function Init.OnInvoke(p23, p24) -- Line: 277
    -- upvalues: LocalPlayer (ref), XmasTree (copy), Slots (copy), XmasOrnamentTypes (copy), XmasTreeTools (copy), u5 (ref), CameraTools (copy), u2 (ref), u4 (ref), u1 (copy)
    LocalPlayer = p23;
    XmasTree.Visible = true;
    require(game.ReplicatedStorage.MenuTools).HideRoot();
    local Active = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();

    if Active then
        Active:Hide();
    end;

    for i = 1, #Slots do
        local BySlotIndex = XmasOrnamentTypes.GetBySlotIndex(i);
        local v25;

        if XmasTreeTools.LocalPlayerHasOrnament(BySlotIndex.Name) then
            v25 = i;
        else
            local v26 = game.ReplicatedStorage.XmasTreeTools.BlankOrnament:Clone();
            XmasTreeTools.PlaceModelAtSlot(v26, i);
            table.insert(u5, v26);
            v25 = i;
        end;
    end;

    CameraTools.CameraType = "Scriptable";
    u2 = p24;
    u4 = -1;
    u1.ViewSlot(1, true);
    require(game.ReplicatedStorage.LocalCameraTools).DisablePlayerMovement();
    LocalPlayer:Move(Vector3.new(), true);
end;

function Update.OnInvoke(p27, p28) -- Line: 338
    -- upvalues: u2 (ref), u1 (copy)
    u2 = p28;

    return u1.Update(p27, p28);
end;

function Close.OnInvoke(p29, p30) -- Line: 352
    -- upvalues: u3 (ref), u5 (ref), XmasTree (copy)
    local Character = p29.Character;
    local v31 = Character ~= nil and Character:FindFirstChild("Humanoid");

    if v31 then
        v31:ChangeState(Enum.HumanoidStateType.PlatformStanding);
    end;

    require(game.ReplicatedStorage.LocalCameraTools).EnablePlayerMovement();

    if u3 ~= nil then
        u3:Cancel();
        u3 = nil;
    end;

    for _, v in ipairs(u5) do
        v:Destroy();
    end;

    u5 = {};
    local Active = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();

    if Active then
        Active:Reveal();
    end;

    require(game.ReplicatedStorage.MenuTools).ShowRoot();
    XmasTree.Visible = false;
end;