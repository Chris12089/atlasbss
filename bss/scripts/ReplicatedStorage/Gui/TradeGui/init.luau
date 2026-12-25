-- Decompiled with Potassium's decompiler.

local u1 = {};
require(game.ReplicatedStorage.Gui.GuiGrid);
require(game.ReplicatedStorage.Gui.GuiSlot);
require(game.ReplicatedStorage.Gui.GuiTile);
require(game.ReplicatedStorage.Gui.DragManager);
local Tradable = require(game.ReplicatedStorage.Trading.Tradable);
local script_TradableGrid = require(script.TradableGrid);
local script_TradeItemInspector = require(script.TradeItemInspector);
local Trading = require(game.ReplicatedStorage.Trading);
local Events = require(game.ReplicatedStorage.Events);

function getLocalUserIdString()
    local UserId = game:GetService("Players").LocalPlayer.UserId;

    return tostring(UserId);
end;

local function assignButton(p2, u3) -- Line: 21
    local u4 = false;
    p2.MouseButton1Click:Connect(function() -- Line: 23
        -- upvalues: u4 (ref), u3 (copy)
        if u4 then
            return;
        end;

        u4 = true;
        u3();
        task.wait(0.1);
        u4 = false;
    end);
end;

local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = nil;
local u10 = nil;
local u11 = nil;
local u12 = nil;
local u13 = nil;
local u14 = nil;
local u15 = nil;
local u16 = nil;

function u1.GetLastCompletedTradeTime() -- Line: 60
    -- upvalues: u16 (ref)
    return u16;
end;

local u17 = nil;
local u18 = false;
local u19 = false;

function u1.IsVisible() -- Line: 96
    -- upvalues: u5 (ref)
    return u5 ~= nil;
end;

function u1.Init(p20) -- Line: 102
    -- upvalues: u6 (ref), u1 (copy)
    u6 = p20:FindFirstChild("TradeLayer", true);
    u1.InitListeners();
    require(game.ReplicatedStorage.Gui.TradeRequestGui).Init(p20);
end;

function u1.InitListeners() -- Line: 118
    -- upvalues: Events (copy), u1 (copy), u19 (ref)
    Events.ClientListen("TradeUpdateInfo", function(p21) -- Line: 119
        -- upvalues: u1 (ref)
        u1.ProcessEventInfo(p21);
    end);
    Events.ClientListen("TradeServerDeniedCall", function(p22) -- Line: 123
        -- upvalues: u19 (ref)
        if p22 and p22.Type == "RequestStart" then
            require(game.ReplicatedStorage.Gui.TradeRequestGui).EnablePlayerRequestButton(p22.P2);
        end;

        u19 = false;
    end);
end;

function u1.WaitingForServerResponse() -- Line: 139
    -- upvalues: u19 (ref)
    return u19;
end;

function u1.AddToMyOffer(p23, p24) -- Line: 145
    -- upvalues: u1 (copy)
    return u1.SessionActionCall("TradePlayerAddItem", p23.Pack);
end;

function u1.RemoveFromMyOffer(p25, p26) -- Line: 213
    -- upvalues: u1 (copy)
    return u1.SessionActionCall("TradePlayerRemoveItem", p25.Pack);
end;

local u27 = false;

function u1.UpdateAddToOfferButtons() -- Line: 242
    -- upvalues: u1 (copy), u18 (ref), Trading (copy)
    local MyOffer = u1.GetMyOffer();
    local v28 = not u18;

    if v28 then
        if MyOffer == nil then
            v28 = false;
        else
            v28 = #MyOffer < Trading.MAX_OFFER_SIZE;
        end;
    end;

    if v28 then
        u1.ShowAddToOfferButtons();

        return;
    end;

    u1.HideAddToOfferButtons();
end;

function u1.HideAddToOfferButtons() -- Line: 256
    -- upvalues: u27 (ref), u13 (ref)
    if u27 then
        return;
    end;

    if not u13 then
        return;
    end;

    u27 = true;
    u13:ForEachTile(function(p29) -- Line: 261
        p29.AddButton.TextLabel.Visible = false;
        p29.AddButton.ImageTransparency = 1;
    end);
end;

function u1.ShowAddToOfferButtons() -- Line: 268
    -- upvalues: u27 (ref), u13 (ref)
    if not u27 then
        return;
    end;

    if not u13 then
        return;
    end;

    u27 = false;
    u13:ForEachTile(function(p30) -- Line: 272
        p30.AddButton.TextLabel.Visible = true;
        p30.AddButton.ImageTransparency = 0;
    end);
end;

function u1.UpdateRemoveFromOfferButtons() -- Line: 280
    -- upvalues: u18 (ref), u17 (ref), u14 (ref)
    local u31 = not u18 and u17 and u17.State == "Ongoing";

    if not u14 then
        return;
    end;

    u14:ForEachTile(function(p32) -- Line: 286
        -- upvalues: u31 (copy)
        p32.SubButton.TextLabel.Visible = u31;
        p32.SubButton.ImageTransparency = u31 and 0 or 1;
    end);
end;

function u1.StartConfirmationTimer() -- Line: 299
end;

local u33 = 0;

function u1.StartAcceptTimer() -- Line: 314
    -- upvalues: u8 (ref), u33 (ref)
    if not u8 then
        return;
    end;

    local v34 = u33 > 0;
    u33 = 5;

    if v34 then
        return;
    end;

    u8.ButtonTop.Visible = false;
    local CountdownLabel = u8.CountdownLabel;
    CountdownLabel.Text = tostring(u33);
    CountdownLabel.Visible = true;
    task.spawn(function() -- Line: 333
        -- upvalues: u8 (ref), u33 (ref), CountdownLabel (copy)
        while task.wait(1) and u8 do
            u33 = u33 - 1;

            if u33 <= 0 then
                break;
            end;

            CountdownLabel.Text = tostring(u33);
        end;

        if u8 and u8:FindFirstChild("ButtonTop") then
            u8.ButtonTop.Visible = true;
        end;

        CountdownLabel.Visible = false;
    end);
end;

function u1.UpdateToAcceptedStatus(p35, p36) -- Line: 363
    -- upvalues: u5 (ref), u1 (copy), u18 (ref)
    local v37 = u5.TradeFrame:FindFirstChild("TradeOfferBox" .. tostring(p35));
    v37.ImageAccept.ImageTransparency = p36 and 0.4 or 1;
    v37.ImageAccept.BackgroundTransparency = 1;

    if p35 == 1 then
        print("UpdateToAcceptedStatus ", p36);
        local ButtonAccept = u5.TradeFrame.ButtonAccept;

        if u1.OffersAreEmpty() then
            ButtonAccept.ButtonTop.AutoButtonColor = false;
            ButtonAccept.BackgroundTransparency = 0.5;
            ButtonAccept.ButtonTop.TextLabel.TextTransparency = 0.5;
            u18 = false;
        else
            ButtonAccept.ButtonTop.AutoButtonColor = true;
            ButtonAccept.BackgroundTransparency = 0;
            ButtonAccept.ButtonTop.TextLabel.TextTransparency = 0;
            u18 = p36;
        end;

        if u18 then
            ButtonAccept.ButtonTop.TextLabel.Text = "Unaccept";
            ButtonAccept.BackgroundColor3 = Color3.fromRGB(175, 118, 26);
            ButtonAccept.ButtonTop.BackgroundColor3 = Color3.fromRGB(255, 175, 38);
        else
            ButtonAccept.ButtonTop.TextLabel.Text = "Accept";
            ButtonAccept.BackgroundColor3 = Color3.fromRGB(88, 175, 47);
            ButtonAccept.ButtonTop.BackgroundColor3 = Color3.fromRGB(109, 222, 60);
        end;

        print("tradeAccepted ", u18);
    end;
end;

function u1.SetInventoryCategory(p38) -- Line: 432
    -- upvalues: u13 (ref), u1 (copy)
    if not u13 then
        return false;
    end;

    if u13.TradableCategory == p38 then
        return false;
    end;

    u13.TradableCategory = p38;
    u1.UpdateTradableInventory(p38);

    return true;
end;

function u1.UpdateTradableInventory(p39) -- Line: 450
    -- upvalues: u13 (ref), u1 (copy), u14 (ref)
    if not u13 then
        return;
    end;

    if p39 ~= u13.TradableCategory then
        return;
    end;

    u13:UpdateTradables((u1.AssembleInventoryTradables(p39)));
    u14:AssignInventoryTiles(u13.TradableToTile);
end;

function u1.UpdateOfferGrid(p40, p41, p42) -- Line: 468
    -- upvalues: u14 (ref), u1 (copy)
    local v43 = p40 == u14;
    local u44 = {};
    p40:ForEachTile(function(p45) -- Line: 478
        -- upvalues: u44 (copy)
        if p45.Tradable then
            u44[p45.Tradable.IDString] = p45;
        end;
    end);
    local v46 = {};
    local v47 = {};

    for _, v in ipairs(p41) do
        v46[v.IDString] = true;

        if not u44[v.IDString] then
            table.insert(v47, v);
        end;
    end;

    for _, v in pairs(u44) do
        if not v46[v.Tradable.IDString] then
            if v43 and v.InventoryTile then
                v.InventoryTile:SetImageTransparency(0);
                v.InventoryTile.AddButton.Visible = true;
            end;

            v:Destroy();
        end;
    end;

    local v48 = p40:PackEmptySlots();
    local v49 = #v47 - v48;

    if v43 then
        print("numEmptySlots " .. v48 .. " slotsNeeded " .. v49 .. " offerSize " .. tostring(#p41) .. " numSlots " .. p40.NumSlots);
    end;

    if v49 ~= 0 then
        p40:ResizeToSlotCount(p40.NumSlots + v49);
    end;

    for _, v in ipairs(v47) do
        local v50 = p40:AddTradable(v);
        v50:Pop();

        if v43 then
            local v51 = p42[v.IDString];
            v50.InventoryTile = v51;
            v51:SetImageTransparency(0.5);
            v51.AddButton.Visible = false;
        end;
    end;

    if v43 then
        u1.UpdateAddToOfferButtons();
    end;
end;

function u1.SessionActionCall(p52, ...) -- Line: 554
    -- upvalues: u19 (ref), u17 (ref), Events (copy)
    if u19 then
        return false;
    end;

    if not (u17 and u17.SessionID) then
        return false;
    end;

    if u17.State == "Canceled" or u17.State == "Completed" then
        return false;
    end;

    u19 = true;
    Events.ClientCall(p52, u17.SessionID, ...);

    return true;
end;

function u1.UpdateTheirOfferGrid(p53) -- Line: 578
end;

function u1.AssignTileToInspector(p54) -- Line: 584
    if p54.Tradable then
    end;
end;

function u1.AssembleInventoryTradables(p55) -- Line: 594
    -- upvalues: Tradable (copy)
    local v56 = Tradable.Categories[p55];

    if not v56 then
        return nil;
    end;

    local v57 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if v57 then
        return v56.AssembleTradableInventory(getLocalUserIdString(), v57, true);
    end;

    return nil;
end;

function u1.GetOffers() -- Line: 614
    -- upvalues: u17 (ref)
    if not u17 then
        return nil, nil;
    end;

    local v58 = getLocalUserIdString();
    local v59 = nil;
    local v60 = nil;

    for i, v in pairs(u17.Offers) do
        if i == v58 then
            v59 = v;
        else
            v60 = v;
        end;
    end;

    return v59, v60;
end;

function u1.GetMyOffer() -- Line: 634
    -- upvalues: u1 (copy)
    local Offers, _ = u1.GetOffers();

    return Offers;
end;

function u1.GetTheirOffer() -- Line: 639
    -- upvalues: u1 (copy)
    local _, v61 = u1.GetOffers();

    return v61;
end;

function u1.OffersAreEmpty() -- Line: 645
    -- upvalues: u1 (copy)
    local Offers, v62 = u1.GetOffers();
    local v63;

    if #Offers <= 0 then
        v63 = #v62 <= 0;
    else
        v63 = false;
    end;

    return v63;
end;

function u1.AttemptCancel() -- Line: 653
    -- upvalues: u17 (ref), Events (copy)
    if not (u17 and u17.SessionID) then
        return false;
    end;

    Events.ClientCall("TradePlayerCancel", u17.SessionID);

    return true;
end;

function u1.Show(u64, p65) -- Line: 674
    -- upvalues: u5 (ref), u7 (ref), script_TradeItemInspector (copy), u8 (ref), u1 (copy), u13 (ref), script_TradableGrid (copy), u14 (ref), u15 (ref), u18 (ref), u19 (ref), u17 (ref), Events (copy), u9 (ref), u6 (ref)
    if u5 then
        return;
    end;

    if not p65 then
        local CameraTools = require(game.ReplicatedStorage.CameraTools);
        CameraTools.DisablePlayerMovement();
        CameraTools.EnableBlur("TradeGui");
    end;

    require(game.ReplicatedStorage.Gui.TradeRequestGui).HideOutgoingRequestList();
    u5 = script.TradeAnchorFrame:Clone();
    u7 = script_TradeItemInspector.new(u5.ItemInspector);
    u8 = u5.TradeFrame.ButtonAccept;
    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);

    if ScreenInfo.IsMobile() then
        local ScreenScaler = u5.ScreenScaler;
        ScreenScaler.Scale = ScreenScaler.Scale * 0.9;
    end;

    ScreenInfo.ResizeGui(u5);
    u5.TradeFrame.TextProcessing.Visible = false;
    u5.TradeFrame.ButtonCancel.Visible = true;
    u5.TradeFrame.ButtonAccept.Visible = true;
    local v66 = (u64.Name or "Tester2353463463456345634534534534") .. "\'s Offer";
    local v67 = { u5:FindFirstChild("TheirOfferLabel", true), u5:FindFirstChild("TheirOfferShadowLabel", true) };

    for _, v in ipairs(v67) do
        v.Text = v66;
    end;

    local v68 = u1.AssembleInventoryTradables("Sticker");
    u13 = script_TradableGrid.new(v68, 6, 24, true, false, nil, 55);
    u13.TradableCategory = "Sticker";
    u13:SetScrollingFrameWrapper(u5.TradeInventory.InventoryFrame.ScrollingFrame);
    local Offers, v69 = u1.GetOffers();
    u14 = script_TradableGrid.new(Offers or {}, 4, 16, false, true, nil, 60);
    u14:SetScrollingFrameWrapper(u5.TradeFrame.TradeOfferBox1.ScrollingFrame);
    u15 = script_TradableGrid.new(v69 or {}, 4, 9, false, false, nil, 60);
    u15:SetScrollingFrameWrapper(u5.TradeFrame.TradeOfferBox2.ScrollingFrame);
    u1.UpdateToAcceptedStatus(1, false);
    u1.UpdateToAcceptedStatus(2, false);
    u18 = false;

    local function u71() -- Line: 802
        -- upvalues: u19 (ref), u17 (ref), u18 (ref), u1 (ref), Events (ref)
        print("click accept/unaccept 1");

        if u19 then
            return;
        end;

        if not (u17 and u17.SessionID) then
            return;
        end;

        local v70 = not u18;

        if v70 and u1.OffersAreEmpty() then
            return;
        end;

        u1.UpdateToAcceptedStatus(1, v70);
        u19 = true;

        if not v70 then
            print("click unaccept");
            Events.ClientCall("TradePlayerUnaccept", u17.SessionID);

            return;
        end;

        print("click accept");
        local Offers2 = u17.Offers;
        print("AcceptedOffers");
        print(Offers2);
        Events.ClientCall("TradePlayerAccept", u17.SessionID, Offers2);
    end;

    local u72 = false;
    u5.TradeFrame.ButtonAccept.ButtonTop.MouseButton1Click:Connect(function() -- Line: 23
        -- upvalues: u72 (ref), u71 (copy)
        if u72 then
            return;
        end;

        u72 = true;
        u71();
        task.wait(0.1);
        u72 = false;
    end);
    u9 = u5.TradeFrame.ButtonCancel;

    local function u73() -- Line: 843
        -- upvalues: u1 (ref)
        u1.AttemptCancel();
    end;

    local u74 = false;
    u9.ButtonTop.MouseButton1Click:Connect(function() -- Line: 23
        -- upvalues: u74 (ref), u73 (copy)
        if u74 then
            return;
        end;

        u74 = true;
        u73();
        task.wait(0.1);
        u74 = false;
    end);

    for _, v in ipairs({ "Sticker", "Beequip" }) do
        local ButtonTop = u5.TradeInventory.ButtonsBar:FindFirstChild("Button" .. v .. "s").ButtonTop;

        local function u75() -- Line: 857
            -- upvalues: u1 (ref), v (copy)
            u1.SetInventoryCategory(v);
        end;

        local u76 = false;
        ButtonTop.MouseButton1Click:Connect(function() -- Line: 23
            -- upvalues: u76 (ref), u75 (copy)
            if u76 then
                return;
            end;

            u76 = true;
            u75();
            task.wait(0.1);
            u76 = false;
        end);
    end;

    u5.Parent = u6;
    pcall(function() -- Line: 870
        -- upvalues: u5 (ref), u64 (copy)
        require(game.ReplicatedStorage.Gui.TradeListsGui).AttachToTradeMenu(u5, u64);
    end);

    for _, v in ipairs(v67) do
        v.TextScaled = not v.TextFits;
    end;

    print("shown gui");
    local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);

    if GamepadUtil.UseGamepadUI() then
        GamepadUtil.DisableYMenuSelect();
        GamepadUtil.EnableCursor(u5);
    end;

    if game:GetService("UserInputService").GamepadEnabled then
        game:GetService("ContextActionService"):BindAction("TradeGamepadClose", function(p77, p78, p79) -- Line: 892
            -- upvalues: u5 (ref), u1 (ref)
            if p78 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            if not u5 then
                return Enum.ContextActionResult.Pass;
            end;

            if require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Cancel trade?") then
                return;
            end;

            u1.AttemptCancel();
        end, false, Enum.KeyCode.ButtonB);
    end;
end;

function u1.Hide(p80) -- Line: 911
    -- upvalues: u5 (ref), u7 (ref), u8 (ref), u9 (ref), u10 (ref), u11 (ref), u12 (ref), u13 (ref), u14 (ref), u15 (ref), u17 (ref)
    if not u5 then
        return;
    end;

    u5:Destroy();
    u5 = nil;
    u7 = nil;
    u8 = nil;
    u9 = nil;
    u10 = nil;
    u11 = nil;
    u12 = nil;
    u13 = nil;
    u14 = nil;
    u15 = nil;
    u17 = nil;
    local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);

    if GamepadUtil.UseGamepadUI() then
        GamepadUtil.EnableYMenuSelect();
        GamepadUtil.DisableCursor();
    end;

    game:GetService("ContextActionService"):UnbindAction("TradeGamepadClose");
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.EnablePlayerMovement();
    CameraTools.DisableBlur("TradeGui");
end;

function u1.GetItemInspector() -- Line: 958
    -- upvalues: u7 (ref)
    return u7;
end;

function u1.InitTrade(p81) -- Line: 962
    -- upvalues: u17 (ref), u1 (copy), u19 (ref)
    local v82;

    if u17 == nil then
        v82 = false;
    else
        v82 = true;
        u1.Hide(v82);
    end;

    local Players = game:GetService("Players");
    local v83 = getLocalUserIdString();
    local v84;

    if v83 == p81.Host then
        v84 = p81.Player2;
    else
        v84 = p81.Host;
    end;

    local PlayerByUserId = Players:GetPlayerByUserId((tonumber(v84)));

    if not PlayerByUserId then
        u19 = false;

        return false;
    end;

    u17 = {
        State = "Ongoing",
        SessionID = p81.SessionID,
        Host = p81.Host,
        Player2 = p81.Player2,
        MyUserId = getLocalUserIdString,
        OtherUserId = v84,
        TraderPermissions = p81.TraderPermissions,
        Offers = {
            [p81.Host] = {},
            [p81.Player2] = {}
        },
        Accepts = {
            [p81.Host] = false,
            [p81.Player2] = false
        }
    };
    print("my userID ", v83);
    print("their userID ", u17.OtherUserId);
    u1.Show(PlayerByUserId or {}, v82);
    u1.ProcessEventInfo(p81);

    if PlayerByUserId then
        require(game.ReplicatedStorage.Gui.TradeRequestGui).RemoveIncomingRequest(PlayerByUserId);
    end;

    return true;
end;

function u1.CanAddCubBuddyToOffer() -- Line: 1034
    -- upvalues: u17 (ref)
    if not u17 then
        return false;
    end;

    local v85 = u17.TraderPermissions[u17.OtherUserId];

    if v85 then
        return v85.HasCubBuddy;
    end;

    return false;
end;

function u1.CanAddBeequipsToOffer() -- Line: 1047
    -- upvalues: u17 (ref)
    if not u17 then
        return false;
    end;

    local v86 = u17.TraderPermissions[u17.OtherUserId];

    if v86 then
        return v86.HasBeequipCase;
    end;

    return false;
end;

function u1.OtherPlayerCanReceiveTradable(p87) -- Line: 1061
    -- upvalues: u17 (ref), u1 (copy)
    if not u17 then
        return false, "Error: No trade session";
    end;

    if p87:IsCubSkin() then
        return u1.CanAddCubBuddyToOffer(), "The other player does not have a Cub Buddy, so they can\'t receive Cub Skins.";
    end;

    if p87:IsBeequip() and not game.Workspace.GlobalSettings.BeequipTradingEnabled.Value then
        return false, "Beequip Trading has been disabled as I respond to error reports.";
    end;

    return true;
end;

function u1.UpdateResolveTimer(p88) -- Line: 1084
    -- upvalues: u5 (ref), u17 (ref)
    print("endOsTime ", p88);

    if not u5 then
        return;
    end;

    if not u17 then
        return;
    end;

    local ResolveCountdown = u5.TradeFrame.ResolveCountdown;

    if not p88 then
        u17.ResolveTimer = nil;
        ResolveCountdown.Visible = false;

        return;
    end;

    local ResolveTimer = u17.ResolveTimer;
    u17.ResolveTimer = p88;

    if ResolveTimer ~= nil then
        return;
    end;

    ResolveCountdown.Visible = false;
    task.spawn(function() -- Line: 1109
        -- upvalues: u5 (ref), u17 (ref), ResolveCountdown (copy)
        task.wait();
        print("client start resolve timer");

        while true do
            if u5 == nil or u17 == nil then
                return;
            end;

            if not u17.ResolveTimer then
                break;
            end;

            local v89 = require(game.ReplicatedStorage.OsTime)();
            local math_floor_ret = math.floor(u17.ResolveTimer - v89);
            print("client time until resolve ", math_floor_ret);

            if math_floor_ret <= 0 then
                break;
            end;

            ResolveCountdown.Text = tostring(math_floor_ret);
            ResolveCountdown.Visible = true;
            task.wait(1);
        end;

        u17.ResolveTimer = nil;
        ResolveCountdown.Visible = false;
    end);
end;

function u1.ProcessEventInfo(p90) -- Line: 1146
    -- upvalues: u19 (ref), u17 (ref), u1 (copy), Tradable (copy), u14 (ref), u13 (ref), u15 (ref), u18 (ref)
    print("ProcessEventInfo ", p90);
    u19 = false;

    if not u17 or u17.SessionID ~= p90.SessionID then
        if u17 and u17.SessionID ~= p90.SessionID then
            warn("TradeGui trying to process eventInfo for different session", debug.traceback());
        end;

        u1.InitTrade(p90);

        return;
    end;

    local v91 = getLocalUserIdString();
    local OtherUserId = u17.OtherUserId;
    print("myID " .. v91 .. " theirUserID " .. OtherUserId);

    for i, v in pairs(p90.Offers) do
        local v92 = i;
        local v93 = {};

        for _, v2 in ipairs(v) do
            local v94 = Tradable.new(v92, v2, true, true);
            table.insert(v93, v94);
        end;

        p90.Offers[v92] = v93;
    end;

    u1.UpdateResolveTimer(p90.ResolveTimer);

    if p90.TraderPermissions then
        u17.TraderPermissions = p90.TraderPermissions;
    end;

    local State = u17.State;
    local State2 = p90.State;
    print("trade EVENT STATE: ", State2);

    if State2 ~= State then
        u17.State = State2;

        if State2 ~= "Resolving" then
            local v95 = tonumber(OtherUserId);
            local PlayerByUserId = game:GetService("Players"):GetPlayerByUserId(v95);

            if PlayerByUserId then
                require(game.ReplicatedStorage.Gui.TradeRequestGui).EnablePlayerRequestButton(PlayerByUserId);
            end;
        end;

        if State2 == "Canceled" then
            u1.ProcessCanceled();

            return;
        end;

        if State2 == "Completed" then
            u1.ProcessCompleted();

            return;
        end;

        if State2 == "Resolving" then
            u1.ProcessResolving();
        end;
    end;

    u14:UpdateTradables(p90.Offers[v91], u13.TradableToTile, true);

    if u15:UpdateTradables(p90.Offers[OtherUserId]) then
        u1.StartAcceptTimer();
    end;

    u17.Offers = p90.Offers;

    if not u17.Accepts then
        u17.Accepts = {};
    end;

    for i, v in pairs(p90.Accepts) do
        local v96 = u17.Accepts[i];

        if v96 == nil or v96 ~= v then
            u17.Accepts[i] = v;
            local v97 = i == v91 and 1 or 2;

            if v97 == 1 then
                print("server tells me I accepted: ", v);
            end;

            u1.UpdateToAcceptedStatus(v97, v);
        end;
    end;

    u1.UpdateAddToOfferButtons();
    u1.UpdateRemoveFromOfferButtons();
    u1.UpdateToAcceptedStatus(1, u17.Accepts[v91] or u18);
end;

function u1.ProcessCanceled() -- Line: 1323
    -- upvalues: u1 (copy), u17 (ref)
    u1.Hide();
    u17 = nil;
    require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("The trade was canceled");
end;

function u1.ProcessCompleted() -- Line: 1336
    -- upvalues: u1 (copy), u17 (ref), u16 (ref)
    u1.Hide();
    u17 = nil;
    require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("Trade completed!");
    u16 = os.time();
end;

function u1.ProcessResolving() -- Line: 1350
    -- upvalues: u19 (ref), u5 (ref)
    u19 = true;
    u5.TradeFrame.TextProcessing.Visible = true;
    u5.TradeFrame.ButtonAccept.Visible = false;
end;

return u1;