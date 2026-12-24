-- Decompiled with Potassium's decompiler.

local u1 = {};
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local Events = require(game.ReplicatedStorage.Events);
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = {};
local u7 = false;
local u8 = {};
local u9 = {};

local function playerToRequestButtonName(p10) -- Line: 27
    local DisplayName = p10.DisplayName;
    local Name = p10.Name;

    if DisplayName ~= Name then
        DisplayName = DisplayName .. " (" .. Name .. ")";
    end;

    return DisplayName;
end;

local function globalTradeEnabled() -- Line: 37
    local GlobalSettings = game.Workspace:FindFirstChild("GlobalSettings");

    if not GlobalSettings then
        return false;
    end;

    local TradeEnabled = GlobalSettings:FindFirstChild("TradeEnabled");

    if TradeEnabled then
        return TradeEnabled.Value;
    end;

    return false;
end;

function u1.SentRequestTo(p11) -- Line: 47
    -- upvalues: u8 (copy)
    return u8[p11];
end;

function u1.PlayerIsTrading(p12) -- Line: 51
    local TradeConfig = p12:FindFirstChild("TradeConfig");

    if not TradeConfig then
        return false;
    end;

    local IsTrading = TradeConfig:FindFirstChild("IsTrading");

    if IsTrading then
        return IsTrading.Value;
    end;

    return false;
end;

function u1.PlayerCanTrade(p13) -- Line: 59
    local TradeConfig = p13:FindFirstChild("TradeConfig");

    if not TradeConfig then
        return false;
    end;

    local CanTrade = TradeConfig:FindFirstChild("CanTrade");

    if CanTrade then
        return CanTrade.Value;
    end;

    return false;
end;

function u1.PlayerEnabledRequests(p14) -- Line: 67
    local TradeConfig = p14:FindFirstChild("TradeConfig");

    if not TradeConfig then
        return true;
    end;

    local RequestsEnabled = TradeConfig:FindFirstChild("RequestsEnabled");

    return not RequestsEnabled and true or RequestsEnabled.Value;
end;

function u1.EnablePlayerRequestButton(p15) -- Line: 76
    -- upvalues: u8 (copy), u1 (copy)
    u8[p15] = nil;
    u1.UpdatePlayerButton(p15);
end;

function u1.UpdatePlayerButton(p16) -- Line: 82
    -- upvalues: u9 (ref), u8 (copy)
    local v17 = u9[p16];

    if not v17 then
        return;
    end;

    local Button = v17.Button;
    Button.TextLabel.TextScaled = false;

    if u8[p16] then
        Button.BackgroundTransparency = 0.75;
        Button.AutoButtonColor = false;
        local DisplayName = p16.DisplayName;
        local Name = p16.Name;

        if DisplayName ~= Name then
            DisplayName = DisplayName .. " (" .. Name .. ")";
        end;

        Button.TextLabel.Text = DisplayName .. " (Request Sent)";
    else
        Button.BackgroundTransparency = 0;
        Button.AutoButtonColor = true;
        local DisplayName = p16.DisplayName;
        local Name = p16.Name;

        if DisplayName ~= Name then
            DisplayName = DisplayName .. " (" .. Name .. ")";
        end;

        Button.TextLabel.Text = DisplayName;
    end;

    Button.TextLabel.TextScaled = not Button.TextLabel.TextFits;
end;

function u1.Init(p18) -- Line: 115
    -- upvalues: u2 (ref), Events (copy), u1 (copy), u7 (ref)
    u2 = p18:FindFirstChild("TradeLayer", true);
    Events.ClientListen("TradeInformOfRequest", function(p19, p20) -- Line: 120
        -- upvalues: u1 (ref)
        u1.ShowIncomingRequest(p19, p20);
    end);
    Events.ClientListen("TradePlayerDenyRequest", function(p21, p22, p23) -- Line: 126
        -- upvalues: u1 (ref)
        if p23 then
            require(game.ReplicatedStorage.AlertBoxes):Push(p23, nil, "Red", false, true);
        end;

        u1.EnablePlayerRequestButton(p22);
    end);
    Events.ClientListen("TradeRequestRescinded", function(p24, p25) -- Line: 148
        -- upvalues: u1 (ref)
        print("request rescinded by " .. p25.Name);
        u1.RemoveIncomingRequest(p25);
    end);
    Events.ClientListen("TradeServerHeardRequest", function(p26, p27) -- Line: 153
        -- upvalues: u7 (ref)
        u7 = false;
    end);
end;

local function assignButton(p28, u29) -- Line: 161
    local u30 = false;
    p28.MouseButton1Click:Connect(function() -- Line: 163
        -- upvalues: u30 (ref), u29 (copy)
        if u30 then
            return;
        end;

        u30 = true;
        u29();
        task.wait(0.1);
        u30 = false;
    end);
end;

function u1.ToggleOutgoingRequestList() -- Line: 173
    -- upvalues: u3 (ref), u1 (copy)
    local v31 = u3 ~= nil;
    print("toggling, wasvisible ", v31);

    if v31 then
        u1.HideOutgoingRequestList();

        return;
    end;

    u1.ShowOutgoingRequestList();
end;

function u1.ShowOutgoingRequestList() -- Line: 186
    -- upvalues: u3 (ref), ScreenInfo (copy), u1 (copy), u8 (copy), u2 (ref), u9 (ref), u4 (ref)
    local TradeGui = require(game.ReplicatedStorage.Gui.TradeGui);

    if TradeGui.IsVisible() then
        return;
    end;

    if u3 then
        return;
    end;

    u3 = script:FindFirstChild("TradeRequestList"):Clone();
    ScreenInfo.ResizeGui(u3);
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.DisablePlayerMovement();
    CameraTools.EnableBlur("TradeRequestGui", function() -- Line: 207
        -- upvalues: u1 (ref)
        u1.HideOutgoingRequestList();
    end);
    local GlobalSettings = game.Workspace:FindFirstChild("GlobalSettings");
    local v32;

    if GlobalSettings then
        local TradeEnabled = GlobalSettings:FindFirstChild("TradeEnabled");

        if TradeEnabled then
            v32 = TradeEnabled.Value;
        else
            v32 = false;
        end;
    else
        v32 = false;
    end;

    if not v32 then
        for i, _ in pairs(u8) do
            TradeGui.EnablePlayerRequestButton(i);
        end;
    end;

    local u33 = u3.ScrollingFrame.EntryFrame:Clone();
    u3.ScrollingFrame.EntryFrame:Destroy();
    u3.Parent = u2;
    local Players = game:GetService("Players");
    local LocalPlayer = Players.LocalPlayer;
    u9 = {};

    local function addPlayerButton(u34) -- Line: 232
        -- upvalues: LocalPlayer (copy), u9 (ref), u33 (copy), u1 (ref), u3 (ref)
        if u34 == LocalPlayer then
            return;
        end;

        if u9[u34] then
            return;
        end;

        local u35 = u33:Clone();
        u9[u34] = u35;

        local function u38() -- Line: 246
            -- upvalues: u35 (copy), u1 (ref), u34 (copy)
            if not u35:FindFirstChild("Button") then
                return;
            end;

            local v36, v37 = u1.SendTradeRequest(u34);

            if not v36 then
                require(game.ReplicatedStorage.AlertBoxes):Push(v37, nil, "Red", false, true);
            end;
        end;

        local u39 = false;
        u35.Button.MouseButton1Click:Connect(function() -- Line: 163
            -- upvalues: u39 (ref), u38 (copy)
            if u39 then
                return;
            end;

            u39 = true;
            u38();
            task.wait(0.1);
            u39 = false;
        end);
        u35.Parent = u3.ScrollingFrame;
        u1.UpdatePlayerButton(u34);
    end;

    local CloseBar = u3:FindFirstChild("CloseBar", true);

    local function u40() -- Line: 265
        -- upvalues: u1 (ref)
        u1.HideOutgoingRequestList();
    end;

    local u41 = false;
    CloseBar.MouseButton1Click:Connect(function() -- Line: 163
        -- upvalues: u41 (ref), u40 (copy)
        if u41 then
            return;
        end;

        u41 = true;
        u40();
        task.wait(0.1);
        u41 = false;
    end);
    local Players2 = Players:GetPlayers();

    for _, v in ipairs(Players2) do
        addPlayerButton(v);
    end;

    u4 = {};
    table.insert(u4, Players.PlayerAdded:Connect(function(p42) -- Line: 283
        -- upvalues: addPlayerButton (copy)
        addPlayerButton(p42);
    end));
    table.insert(u4, Players.PlayerRemoving:Connect(function(p43) -- Line: 287
        -- upvalues: u9 (ref)
        local v44 = u9[p43];

        if v44 then
            v44:Destroy();
        end;
    end));
    local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);

    if GamepadUtil.UseGamepadUI() then
        GamepadUtil.DisableYMenuSelect();
        GamepadUtil.EnableCursor(u3);
    end;

    if game:GetService("UserInputService").GamepadEnabled then
        game:GetService("ContextActionService"):BindAction("TradeRequestListGamepadClose", function(p45, p46, p47) -- Line: 309
            -- upvalues: u3 (ref), u1 (ref)
            if p46 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            if not u3 then
                return Enum.ContextActionResult.Pass;
            end;

            u1.HideOutgoingRequestList();
        end, false, Enum.KeyCode.ButtonB);
    end;
end;

function u1.CanSendTradeRequest(p48) -- Line: 320
    -- upvalues: u8 (copy), u1 (copy)
    if workspace:GetAttribute("IsShuttingDown") then
        return false, "Cannot trade while server is preparing to shut down.";
    end;

    local GlobalSettings = game.Workspace:FindFirstChild("GlobalSettings");
    local v49;

    if GlobalSettings then
        local TradeEnabled = GlobalSettings:FindFirstChild("TradeEnabled");

        if TradeEnabled then
            v49 = TradeEnabled.Value;
        else
            v49 = false;
        end;
    else
        v49 = false;
    end;

    if not v49 then
        return false, "Onett has disabled trading";
    end;

    if p48 == game:GetService("Players").LocalPlayer then
        return false, "Error";
    end;

    if u8[p48] then
        return false, "Request is pending";
    end;

    if u1.PlayerIsTrading(p48) then
        return false, p48.Name .. " is in a trade";
    end;

    if not u1.PlayerCanTrade(p48) then
        return false, p48.Name .. " has not unlocked trading (Requires Playtime Cadet, Ability Cadet, and Battle Hotshot Badges)";
    end;

    if u1.PlayerEnabledRequests(p48) then
        return true;
    end;

    return false, p48.Name .. " has disabled trade requests";
end;

function u1.SendTradeRequest(p50) -- Line: 357
    -- upvalues: u1 (copy), u8 (copy), Events (copy)
    local v51, v52 = u1.CanSendTradeRequest(p50);

    if not v51 then
        return false, v52;
    end;

    u8[p50] = true;
    u1.UpdatePlayerButton(p50);
    require(game.ReplicatedStorage.AlertBoxes):Push("Sent Trade Request to " .. p50.Name, nil, nil, false, true);
    Events.ClientCall("TradePlayerRequestStart", p50.UserId);

    return true;
end;

function u1.HideOutgoingRequestList() -- Line: 377
    -- upvalues: u3 (ref), u9 (ref), u4 (ref)
    if not u3 then
        return;
    end;

    u3:Destroy();
    u3 = nil;
    u9 = {};

    if u4 then
        for _, v in pairs(u4) do
            v:Disconnect();
        end;

        u4 = nil;
    end;

    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.EnablePlayerMovement();
    CameraTools.DisableBlur("TradeRequestGui");
    local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);

    if GamepadUtil.UseGamepadUI() then
        GamepadUtil.EnableYMenuSelect();
        GamepadUtil.DisableCursor();
    end;

    game:GetService("ContextActionService"):UnbindAction("TradeRequestListGamepadClose");
end;

function u1.ShowIncomingRequest(p53, u54) -- Line: 417
    -- upvalues: u6 (ref), u5 (ref), ScreenInfo (copy), u7 (ref), Events (copy), u1 (copy), u2 (ref)
    for _, v in ipairs(u6) do
        if v.Player == p53 then
            return false;
        end;
    end;

    table.insert(u6, {
        Player = p53,
        SessionID = u54
    });

    if not u5 then
        u5 = script.IncomingTradeRequestFrame:Clone();
        ScreenInfo.ResizeGui(u5);

        local function u56() -- Line: 433
            -- upvalues: u7 (ref), u6 (ref), Events (ref), u1 (ref)
            if u7 then
                return;
            end;

            if #u6 <= 0 then
                return;
            end;

            local v55 = u6[#u6];
            table.remove(u6, #u6);
            u7 = true;
            Events.ClientCall("TradePlayerConfirmStart", v55.SessionID);
            u1.HideIncomingRequests();
        end;

        local u57 = false;
        u5.ButtonAccept.MouseButton1Click:Connect(function() -- Line: 163
            -- upvalues: u57 (ref), u56 (copy)
            if u57 then
                return;
            end;

            u57 = true;
            u56();
            task.wait(0.1);
            u57 = false;
        end);

        local function u59() -- Line: 447
            -- upvalues: u6 (ref), Events (ref), u1 (ref)
            if #u6 <= 0 then
                return;
            end;

            local v58 = u6[#u6];
            table.remove(u6, #u6);
            Events.ClientCall("TradePlayerDenyRequest", v58.SessionID);
            u1.UpdateIncomingFrame();
        end;

        local u60 = false;
        u5.ButtonDeny.MouseButton1Click:Connect(function() -- Line: 163
            -- upvalues: u60 (ref), u59 (copy)
            if u60 then
                return;
            end;

            u60 = true;
            u59();
            task.wait(0.1);
            u60 = false;
        end);
    end;

    task.spawn(function() -- Line: 461
        -- upvalues: u6 (ref), u54 (copy), Events (ref), u1 (ref)
        task.wait(10);

        for i, v in ipairs(u6) do
            if v.SessionID == u54 then
                table.remove(u6, i);
                Events.ClientCall("TradePlayerDenyRequest", u54);
                u1.UpdateIncomingFrame();

                return;
            end;
        end;
    end);
    u1.UpdateIncomingFrame();
    u5.Parent = u2;
end;

function u1.RegisterServerResponse() -- Line: 481
    -- upvalues: u7 (ref)
    u7 = false;
end;

function u1.HideIncomingRequests() -- Line: 485
    -- upvalues: u5 (ref)
    if not u5 then
        return;
    end;

    u5:Destroy();
    u5 = nil;
end;

function u1.UpdateIncomingFrame() -- Line: 492
    -- upvalues: u5 (ref), u6 (ref), u1 (copy)
    if not u5 then
        return;
    end;

    if not u6 then
        return;
    end;

    if #u6 <= 0 then
        u1.HideIncomingRequests();

        return;
    end;

    u5.TextLabel.Text = u6[#u6].Player.Name .. " would like to Trade";
end;

function u1.RemoveIncomingRequest(p61) -- Line: 505
    -- upvalues: u6 (ref), u1 (copy)
    print("trying to remove incoming trade request from " .. p61.Name);

    if not u6 then
        return;
    end;

    local v62 = {};

    for _, v in ipairs(u6) do
        if v.Player ~= p61 then
            table.insert(v62, v);
        end;
    end;

    u6 = v62;
    u1.UpdateIncomingFrame();
end;

return u1;