-- Decompiled with Potassium's decompiler.

local u1 = {};
local Players = game:GetService("Players");
local Events = require(game.ReplicatedStorage.Events);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local Translate = require(game.ReplicatedStorage.Translate);
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = {};
local u6 = {};
local u7 = {};
local u8 = nil;
local u9 = 0;
local u10 = false;

local function playerLabel(p11) -- Line: 70
    local DisplayName = p11.DisplayName;

    if DisplayName ~= p11.Name then
        DisplayName = DisplayName .. " (" .. p11.Name .. ")";
    end;

    return DisplayName;
end;

local function updateEntry(p12) -- Line: 79
    -- upvalues: u6 (ref), u7 (ref), Translate (copy)
    local v13 = u6[p12];

    if not v13 then
        return;
    end;

    local Button = v13.Button;
    local TextLabel = Button.TextLabel;
    local v14 = u7[p12.UserId];
    TextLabel.AutoLocalize = false;
    TextLabel.TextScaled = false;

    if v14 == true then
        Button.BackgroundTransparency = 0;
        Button.AutoButtonColor = true;
        local DisplayName = p12.DisplayName;

        if DisplayName ~= p12.Name then
            DisplayName = DisplayName .. " (" .. p12.Name .. ")";
        end;

        TextLabel.Text = DisplayName;
    else
        Button.BackgroundTransparency = 0.75;
        Button.AutoButtonColor = false;

        if type(v14) == "string" then
            local v15 = "\n(" .. Translate(v14) .. ")";
            local DisplayName = p12.DisplayName;

            if DisplayName ~= p12.Name then
                DisplayName = DisplayName .. " (" .. p12.Name .. ")";
            end;

            TextLabel.Text = DisplayName .. v15;

            if not TextLabel.TextFits and p12.DisplayName ~= p12.Name then
                TextLabel.Text = p12.DisplayName .. v15;
            end;
        else
            local DisplayName = p12.DisplayName;

            if DisplayName ~= p12.Name then
                DisplayName = DisplayName .. " (" .. p12.Name .. ")";
            end;

            TextLabel.Text = DisplayName;
        end;
    end;

    TextLabel.TextScaled = not TextLabel.TextFits;
end;

local function updateEmptyNote() -- Line: 119
    -- upvalues: u2 (ref), u6 (ref), u4 (ref), u3 (ref), Translate (copy)
    if not u2 then
        return;
    end;

    local v16 = next(u6) ~= nil;

    if not (v16 and u4) then
        if not (v16 or u4) then
            u4 = u3:Clone();
            u4.Name = "EmptyNote";
            local Button = u4.Button;
            Button.BackgroundTransparency = 1;
            Button.AutoButtonColor = false;
            Button.Active = false;
            local TextLabel = Button.TextLabel;
            TextLabel.AutoLocalize = false;
            TextLabel.TextWrapped = true;
            TextLabel.Text = "(" .. Translate("No other players in this server") .. ")";
            u4.Parent = u2.ScrollingFrame;
            TextLabel.TextScaled = not TextLabel.TextFits;
        end;

        return;
    end;

    u4:Destroy();
    u4 = nil;
end;

local function ask() -- Line: 146
    -- upvalues: u9 (ref), u8 (ref), Events (copy), u6 (ref), u7 (ref), updateEmptyNote (copy), u1 (copy), updateEntry (copy)
    local u17 = u8;
    local success, result = pcall(function() -- Line: 154
        -- upvalues: Events (ref), u17 (copy)
        return Events.ClientCall("GiftPurchaseRecipients", u17.Name);
    end);

    if u9 ~= u9 then
        return true;
    end;

    if not success or type(result) ~= "table" then
        return false;
    end;

    if result.Ok then
        u7 = {};

        for _, v in ipairs(result.Players or {}) do
            u7[v.UserId] = v.Reason or true;
        end;

        for i, _ in pairs(u6) do
            updateEntry(i);
        end;

        return true;
    end;

    if next(u6) == nil then
        u7 = {};
        updateEmptyNote();

        return true;
    end;

    u1.Hide();
    require(game.ReplicatedStorage.AlertBoxes):Push(result.Msg or "This can\'t be gifted.", nil, "Red", false, true);

    return true;
end;

local function pressName(p18) -- Line: 196
    -- upvalues: u10 (ref), u2 (ref), u7 (ref), u8 (ref), u1 (copy), Events (copy)
    if u10 then
        return;
    end;

    if not u2 then
        return;
    end;

    if u7[p18.UserId] ~= true then
        return;
    end;

    u10 = true;
    local Name = u8.Name;
    u1.Hide();
    Events.ClientCall("PlayerGiftPurchase", Name, p18.UserId);
    task.wait(0.25);
    u10 = false;
end;

local function addPlayer(u19) -- Line: 218
    -- upvalues: Players (copy), u6 (ref), u3 (ref), u10 (ref), u2 (ref), u7 (ref), u8 (ref), u1 (copy), Events (copy), updateEntry (copy), updateEmptyNote (copy)
    if u19 == Players.LocalPlayer then
        return;
    end;

    if u6[u19] then
        return;
    end;

    local v20 = u3:Clone();
    u6[u19] = v20;
    v20.Button.MouseButton1Click:Connect(function() -- Line: 226
        -- upvalues: u19 (copy), u10 (ref), u2 (ref), u7 (ref), u8 (ref), u1 (ref), Events (ref)
        local v21 = u19;

        if u10 then
            return;
        end;

        if not u2 then
            return;
        end;

        if u7[v21.UserId] ~= true then
            return;
        end;

        u10 = true;
        local Name = u8.Name;
        u1.Hide();
        Events.ClientCall("PlayerGiftPurchase", Name, v21.UserId);
        task.wait(0.25);
        u10 = false;
    end);
    v20.Parent = u2.ScrollingFrame;
    updateEntry(u19);
    updateEmptyNote();
end;

function u1.IsOpen() -- Line: 237
    -- upvalues: u2 (ref)
    return u2 ~= nil;
end;

function u1.Show(p22, p23) -- Line: 241
    -- upvalues: ScreenInfo (copy), u1 (copy), u9 (ref), u8 (ref), u7 (ref), u6 (ref), u2 (ref), Translate (copy), u3 (ref), Players (copy), addPlayer (copy), updateEmptyNote (copy), u5 (ref), ask (copy)
    local Events2 = game.ReplicatedStorage.Events;

    if not (Events2:FindFirstChild("GiftPurchaseRecipients") and Events2:FindFirstChild("PlayerGiftPurchase")) then
        return;
    end;

    local TradeRequestList = game.ReplicatedStorage.Gui.TradeRequestGui:FindFirstChild("TradeRequestList");
    local ScreenGui = ScreenInfo.GetScreenGui();

    if ScreenGui then
        ScreenGui = ScreenGui:FindFirstChild("TradeLayer", true);
    end;

    if not (TradeRequestList and ScreenGui) then
        return;
    end;

    if require(game.ReplicatedStorage.Gui.TradeGui).IsVisible() then
        return;
    end;

    u1.Hide();
    u9 = u9 + 1;
    u8 = p22;
    u7 = {};
    u6 = {};
    u2 = TradeRequestList:Clone();
    u2.Name = "RobuxGiftList";
    ScreenInfo.ResizeGui(u2);
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.DisablePlayerMovement();
    CameraTools.EnableBlur("RobuxGiftMenu", function() -- Line: 273
        -- upvalues: u1 (ref)
        u1.Hide();
    end);
    local TextLabel = u2.TitleBar.TextLabel;
    TextLabel.AutoLocalize = false;
    TextLabel.Position = UDim2.new(0, TextLabel.Position.X.Offset, 0, 4);
    TextLabel.Size = UDim2.new(0, TextLabel.Size.X.Offset, 0, 30);
    TextLabel.Text = Translate("Purchase") .. " " .. Translate(p23) .. " " .. Translate("for:");
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = 20;
    UITextSizeConstraint.Parent = TextLabel;
    local ScrollingFrame = u2.ScrollingFrame;
    u3 = ScrollingFrame.EntryFrame:Clone();
    ScrollingFrame.EntryFrame:Destroy();
    u2.Parent = ScreenGui;
    u2:FindFirstChild("CloseBar", true).MouseButton1Click:Connect(function() -- Line: 293
        -- upvalues: u1 (ref)
        u1.Hide();
    end);

    for _, v in ipairs(Players:GetPlayers()) do
        addPlayer(v);
    end;

    updateEmptyNote();
    u5 = {};
    table.insert(u5, Players.PlayerAdded:Connect(function(p24) -- Line: 304
        -- upvalues: u2 (ref), addPlayer (ref)
        if u2 then
            addPlayer(p24);
        end;
    end));
    table.insert(u5, Players.PlayerRemoving:Connect(function(p25) -- Line: 310
        -- upvalues: u6 (ref), u7 (ref), updateEmptyNote (ref)
        local v26 = u6[p25];

        if v26 then
            v26:Destroy();
            u6[p25] = nil;
            u7[p25.UserId] = nil;
            updateEmptyNote();
        end;
    end));
    local u27 = u9;
    task.spawn(function() -- Line: 322
        -- upvalues: u27 (copy), u9 (ref), ask (ref)
        while u27 == u9 do
            local v28 = ask();
            task.wait(v28 and 5 or 1);
        end;
    end);
    local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);

    if GamepadUtil.UseGamepadUI() then
        GamepadUtil.DisableYMenuSelect();
        GamepadUtil.EnableCursor(u2);
    end;

    if game:GetService("UserInputService").GamepadEnabled then
        game:GetService("ContextActionService"):BindAction("RobuxGiftMenuGamepadClose", function(p29, p30, p31) -- Line: 341
            -- upvalues: u2 (ref), u1 (ref)
            if p30 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            if not u2 then
                return Enum.ContextActionResult.Pass;
            end;

            u1.Hide();
        end, false, Enum.KeyCode.ButtonB);
    end;
end;

function u1.Hide() -- Line: 350
    -- upvalues: u2 (ref), u9 (ref), u4 (ref), u6 (ref), u7 (ref), u8 (ref), u5 (ref)
    if not u2 then
        return;
    end;

    u9 = u9 + 1;
    u2:Destroy();
    u2 = nil;
    u4 = nil;
    u6 = {};
    u7 = {};
    u8 = nil;

    for _, v in pairs(u5) do
        v:Disconnect();
    end;

    u5 = {};
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.EnablePlayerMovement();
    CameraTools.DisableBlur("RobuxGiftMenu");
    local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);

    if GamepadUtil.UseGamepadUI() then
        GamepadUtil.EnableYMenuSelect();
        GamepadUtil.DisableCursor();
    end;

    game:GetService("ContextActionService"):UnbindAction("RobuxGiftMenuGamepadClose");
end;

return u1;