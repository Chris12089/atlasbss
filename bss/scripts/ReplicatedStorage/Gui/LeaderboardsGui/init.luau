-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;
local Events = require(game.ReplicatedStorage.Events);
local u3 = false;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = 0;
local u10 = nil;
local u11 = nil;

function u1.Init() -- Line: 59
    -- upvalues: u3 (ref), u2 (ref), u6 (ref), Events (copy), u9 (ref), u7 (ref), u8 (ref), u4 (ref), u1 (copy), u5 (ref)
    if u3 then
        return;
    end;

    u3 = true;
    u2 = require(game.ReplicatedStorage.Leaderboards);
    local BoardDefs = u2.BoardDefs;
    local GuiArrangement = u2.GuiArrangement;
    u6 = {};
    Events.ClientListen("FetchLeaderboardCache", function(p12, p13, p14) -- Line: 72
        -- upvalues: u9 (ref), u6 (ref), u7 (ref), u8 (ref), u4 (ref), u1 (ref)
        u9 = u9 + 1;

        if not p14 then
            return;
        end;

        u6[p13 .. p12] = p14;

        if p12 == u7 and p13 == u8 then
            if u4 then
                u1.UpdateToCache(p12, p13, p14);
            end;

            return;
        end;

        print("player already switched board");
    end);
    u5 = script.LeaderboardsGui;
    local LBButton = u5:FindFirstChild("LBButton", true);
    local Parent = LBButton.Parent;
    LBButton.Parent = script;

    for _, v in ipairs(GuiArrangement) do
        local v15 = v[1];
        local v16 = v[2];
        local v17 = BoardDefs[v15];

        if not v17 then
            print("NO leaderboard named ", v15);
        end;

        local v18 = v16 .. " " .. v17.Title;
        local v19 = LBButton:Clone();
        v19.Name = "Button" .. v16 .. v15;
        local LBButtonText = v19:FindFirstChild("LBButtonText");
        LBButtonText.TextScaled = false;
        LBButtonText.Text = v18;
        v19.Parent = Parent;
    end;

    local Entry4 = u5:FindFirstChild("Entry4", true);
    local Parent2 = Entry4.Parent;
    Entry4.PlayerScore.Text = "Loading...";
    Entry4.Parent = script;

    for i = 4, 100 do
        local v20 = Entry4:Clone();
        v20.Name = "Entry" .. i;
        v20.Parent = Parent2;
        local _ = i;
    end;
end;

local function assignButton(p21, u22) -- Line: 143
    local u23 = false;
    p21.MouseButton1Click:Connect(function() -- Line: 145
        -- upvalues: u23 (ref), u22 (copy)
        if u23 then
            return;
        end;

        u23 = true;
        u22();
        task.wait(0.1);
        u23 = false;
    end);
end;

function u1.Show() -- Line: 154
    -- upvalues: u4 (ref), u1 (copy), u5 (ref), u2 (ref)
    if u4 then
        return;
    end;

    u1.Init();
    require(game.ReplicatedStorage.ClientStatCache).GetIntervalBackups();
    u4 = u5:Clone();
    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    ScreenInfo.ResizeGui(u4);
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.DisablePlayerMovement();
    CameraTools.EnableBlur("LeaderboardsGui", function() -- Line: 171
        -- upvalues: u1 (ref)
        u1.Hide();
    end);
    u4.Parent = ScreenInfo.GetScreenGui():FindFirstChild("MiscPopUpFrame", true);
    local LBSelectScrollingFrame = u4:FindFirstChild("LBSelectScrollingFrame", true);
    local _ = u2.BoardDefs;

    for _, v in ipairs(u2.GuiArrangement) do
        local u24 = v[1];
        local u25 = v[2];
        local v26 = LBSelectScrollingFrame:FindFirstChild("Button" .. u25 .. u24);
        local LBButtonText = v26:FindFirstChild("LBButtonText");
        LBButtonText.TextScaled = not LBButtonText.TextFits;

        local function u27() -- Line: 201
            -- upvalues: u1 (ref), u24 (copy), u25 (copy)
            u1.SwitchToBoard(u24, u25);
        end;

        local u28 = false;
        v26.MouseButton1Click:Connect(function() -- Line: 145
            -- upvalues: u28 (ref), u27 (copy)
            if u28 then
                return;
            end;

            u28 = true;
            u27();
            task.wait(0.1);
            u28 = false;
        end);
    end;

    u1.SwitchToBoard("Honey", "All-Time");
    local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);

    if GamepadUtil.UseGamepadUI() then
        GamepadUtil.DisableYMenuSelect();
        GamepadUtil.EnableCursor(u4);
    end;

    if game:GetService("UserInputService").GamepadEnabled then
        game:GetService("ContextActionService"):BindAction("LeaderboardsGuiGamepadClose", function(p29, p30, p31) -- Line: 223
            -- upvalues: u4 (ref), u1 (ref)
            if p30 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            if not u4 then
                return Enum.ContextActionResult.Pass;
            end;

            u1.Hide();
        end, false, Enum.KeyCode.ButtonB);
    end;
end;

local u32 = 0;

function u1.SwitchToBoard(u33, u34) -- Line: 234
    -- upvalues: u7 (ref), u8 (ref), u32 (ref), u1 (copy)
    u7 = u33;
    u8 = u34;
    u32 = u32 + 1;
    local u35 = u32;
    u1.UpdateLocalInfo(u33, u34);

    local function updateLB() -- Line: 244
        -- upvalues: u1 (ref), u33 (copy), u34 (copy)
        local v36 = u1.FetchCacheUntilSuccess(u33, u34);

        if v36 then
            u1.UpdateToCache(u33, u34, v36);

            return;
        end;

        u1.ShowLoading(u33, u34);
    end;

    local v37 = u1.FetchCacheUntilSuccess(u33, u34);

    if v37 then
        u1.UpdateToCache(u33, u34, v37);
    else
        u1.ShowLoading(u33, u34);
    end;

    task.spawn(function() -- Line: 260
        -- upvalues: u35 (copy), u32 (ref), u1 (ref), u33 (copy), u34 (copy)
        while task.wait(4) do
            if u35 ~= u32 then
                return;
            end;

            local v38 = u1.FetchCacheUntilSuccess(u33, u34);

            if v38 then
                u1.UpdateToCache(u33, u34, v38);
            else
                u1.ShowLoading(u33, u34);
            end;
        end;
    end);
end;

function u1.Hide() -- Line: 273
    -- upvalues: u4 (ref), u11 (ref)
    if not u4 then
        return;
    end;

    u4:Destroy();
    u4 = nil;

    if u11 ~= nil then
        u11:Cancel();
        u11 = nil;
    end;

    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.EnablePlayerMovement();
    CameraTools.DisableBlur("LeaderboardsGui");
    local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);

    if GamepadUtil.UseGamepadUI() then
        GamepadUtil.EnableYMenuSelect();
        GamepadUtil.DisableCursor();
    end;

    game:GetService("ContextActionService"):UnbindAction("LeaderboardsGuiGamepadClose");
end;

function u1.Toggle() -- Line: 301
    -- upvalues: u4 (ref), u1 (copy)
    if u4 then
        u1.Toggle();

        return;
    end;

    u1.Show();
end;

function u1.FetchMasterCache() -- Line: 311
    -- upvalues: Events (copy)
    return Events.ClientCall("FetchLeaderboardCache");
end;

function u1.ShowLeaderboard(p39) -- Line: 316
end;

function u1.FetchCacheUntilSuccess(u40, u41) -- Line: 323
    -- upvalues: u9 (ref), Events (copy), u4 (ref), u1 (copy), u6 (ref)
    local u42 = u41 .. u40;
    task.spawn(function() -- Line: 331
        -- upvalues: u9 (ref), Events (ref), u42 (copy), u4 (ref), u1 (ref), u40 (copy), u41 (copy)
        task.wait();
        local v43 = u9;
        Events.ClientCall("FetchLeaderboardCache", u42);
        local v44 = 100;

        while u9 == v43 do
            task.wait();

            if u4 == nil then
                return;
            end;

            v44 = v44 - 1;

            if v44 <= 0 then
                break;
            end;
        end;

        if u9 == v43 then
            return u1.FetchCacheUntilSuccess(u40, u41);
        end;
    end);

    if u6[u42] then
        return u6[u42];
    end;

    return nil;
end;

function u1.UpdateLocalInfo(p45, p46) -- Line: 361
    -- upvalues: u4 (ref), u2 (ref), u11 (ref), u1 (copy)
    if not u4 then
        return;
    end;

    local v47 = u2.BoardDefs[p45];
    local v48 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
    u4:FindFirstChild("TextLblLBTitle", true).Text = p46 .. " " .. v47.Title;
    u4:FindFirstChild("EntriesScrollingFrame", true).CanvasPosition = Vector2.new(0, 0);
    local FramePrize = u4:FindFirstChild("FramePrize", true);
    local v49;

    if v47.Rewards and v47.Rewards[p46] then
        local v50 = v47.Rewards[p46];

        if v50.Ranks == 1 then
            FramePrize.TextTop100Prize.Text = "#1 Prize";
        else
            FramePrize.TextTop100Prize.Text = "Top " .. v50.Ranks .. " Prize";
        end;

        local v51 = v50.Top100Tickets or 0;

        if v51 <= 0 then
            if v50.Top100TicketVoucher then
                FramePrize.TextTicketPrize.Text = "<font size=\"18\">Top 100 Prize:</font>\n<b>Ticket Voucher</b>";
                FramePrize.TextTicketPrize.Visible = true;
            else
                FramePrize.TextTicketPrize.Visible = false;
            end;
        else
            FramePrize.TextTicketPrize.Text = "<font size=\"18\">Top 100 Prize:</font>\n<b>" .. tostring(v51) .. " Tickets</b>";
            FramePrize.TextTicketPrize.Visible = true;
        end;

        v49 = v50.Item;

        if v49.Category == "Sticker" and type(v49.Type) == "table" then
            local Stickers = require(game.ReplicatedStorage.Stickers);
            local v52 = nil;

            for _, v in ipairs(v49.Type) do
                if Stickers.GetPlayerStickerTypeSpread(v48, v) ~= 0 then
                    v52 = v;
                    break;
                end;
            end;

            if v52 == nil then
                v49 = nil;
            else
                v49 = {};

                for i, v in pairs(v49) do
                    v49[i] = v;
                end;

                v49.Type = v52;
            end;
        end;
    else
        v49 = nil;
    end;

    if v49 then
        local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
        local v53 = ItemPackages.Title(v49, true);
        FramePrize.ImagePrize.Image = ItemPackages.Icon(v49);
        FramePrize.TextPrizeName.Text = v53;
        FramePrize.Visible = true;

        if u11 == nil then
            local ImagePrize = FramePrize.ImagePrize;
            ImagePrize.Rotation = -7;
            u11 = game:GetService("TweenService"):Create(ImagePrize, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                Rotation = 4
            });
            u11:Play();
        end;
    else
        FramePrize.Visible = false;

        if u11 then
            u11:Cancel();
            u11 = nil;
        end;
    end;

    u4:FindFirstChild("TextYourScore", true).Text = "";
    u1.SetLastUpdatedTime(nil);
    u1.SetResetTimer(nil, p46);
end;

function u1.ShowLoading(p54, p55) -- Line: 503
    -- upvalues: u4 (ref), u2 (ref)
    if not u4 then
        return;
    end;

    local _ = u2.BoardDefs[p54];
    local EntriesScrollingFrame = u4:FindFirstChild("EntriesScrollingFrame", true);

    for i = 1, 100 do
        local v56 = EntriesScrollingFrame:FindFirstChild("Entry" .. i);
        v56.PlayerName.Text = i .. ": ";
        v56.PlayerScore.Text = "Loading...";
        local _ = i;
    end;
end;

local u57 = 0;

function u1.SetResetTimer(u58, p59) -- Line: 524
    -- upvalues: u10 (ref), u57 (ref), u4 (ref)
    if u10 == u58 then
        return;
    end;

    u10 = u58;
    u57 = u57 + 1;
    local u60 = u57;
    local TextResetsInPrefix = u4:FindFirstChild("TextResetsInPrefix", true);
    local TextResetsIn = u4:FindFirstChild("TextResetsIn", true);

    if p59 == "All-Time" then
        TextResetsInPrefix.Visible = false;
        TextResetsIn.Visible = false;

        return;
    end;

    TextResetsInPrefix.Visible = true;
    TextResetsIn.Visible = true;

    if u58 == nil then
        TextResetsIn.Text = "";

        return;
    end;

    local OsTime = require(game.ReplicatedStorage.OsTime);

    if u58 - OsTime() <= 0 then
        TextResetsIn.Text = "";

        return;
    end;

    local function updateTimeTxt() -- Line: 565
        -- upvalues: OsTime (copy), u58 (copy), TextResetsIn (copy)
        local v61 = u58 - OsTime();

        if v61 <= 0 then
            TextResetsIn.Text = "";

            return false;
        end;

        TextResetsIn.Text = require(game.ReplicatedStorage.TimeString)(v61, false);

        return true;
    end;

    local v62 = u58 - OsTime();

    if v62 <= 0 then
        TextResetsIn.Text = "";
    else
        TextResetsIn.Text = require(game.ReplicatedStorage.TimeString)(v62, false);
    end;

    task.spawn(function() -- Line: 583
        -- upvalues: u4 (ref), u60 (copy), u57 (ref), OsTime (copy), u58 (copy), TextResetsIn (copy)
        while task.wait(1) do
            if u4 == nil then
                return;
            end;

            if u60 ~= u57 then
                return;
            end;

            local v63 = u58 - OsTime();
            local v64;

            if v63 <= 0 then
                TextResetsIn.Text = "";
                v64 = false;
            else
                TextResetsIn.Text = require(game.ReplicatedStorage.TimeString)(v63, false);
                v64 = true;
            end;

            if not v64 then
                return;
            end;
        end;
    end);
end;

local u65 = 0;

function u1.SetLastUpdatedTime(u66) -- Line: 610
    -- upvalues: u65 (ref), u4 (ref)
    if u66 == u65 then
        return;
    end;

    u65 = u66;
    local TextLastUpdated = u4:FindFirstChild("TextLastUpdated", true);

    if u66 == nil then
        TextLastUpdated.Text = "";

        return;
    end;

    local OsTime = require(game.ReplicatedStorage.OsTime);

    local function _() -- Line: 629
        -- upvalues: u65 (ref), TextLastUpdated (copy), OsTime (copy)
        if u65 == nil then
            TextLastUpdated.Text = "";

            return false;
        end;

        local v67 = OsTime() - u65;

        if v67 <= 0 then
            TextLastUpdated.Text = "";

            return false;
        end;

        if v67 > 86400 then
            TextLastUpdated.Text = "";

            return true;
        end;

        TextLastUpdated.Text = require(game.ReplicatedStorage.TimeString)(v67, true) .. " Ago";

        return true;
    end;

    if u65 == nil then
        TextLastUpdated.Text = "";
    else
        local v68 = OsTime() - u65;

        if v68 <= 0 then
            TextLastUpdated.Text = "";
        elseif v68 > 86400 then
            TextLastUpdated.Text = "";
        else
            TextLastUpdated.Text = require(game.ReplicatedStorage.TimeString)(v68, true) .. " Ago";
        end;
    end;

    task.spawn(function() -- Line: 660
        -- upvalues: u4 (ref), u66 (copy), u66 (copy), u65 (ref), TextLastUpdated (copy), OsTime (copy)
        while task.wait(1) do
            if u4 == nil then
                return;
            end;

            if u66 ~= u66 then
                return;
            end;

            local v69;

            if u65 == nil then
                TextLastUpdated.Text = "";
                v69 = false;
            else
                local v70 = OsTime() - u65;

                if v70 <= 0 then
                    TextLastUpdated.Text = "";
                    v69 = false;
                elseif v70 > 86400 then
                    TextLastUpdated.Text = "";
                    v69 = true;
                else
                    TextLastUpdated.Text = require(game.ReplicatedStorage.TimeString)(v70, true) .. " Ago";
                    v69 = true;
                end;
            end;

            if not v69 then
                return;
            end;
        end;
    end);
end;

function u1.UpdateToCache(p71, p72, p73) -- Line: 686
    -- upvalues: u4 (ref), u1 (copy), u2 (ref)
    if not u4 then
        return;
    end;

    if p72 ~= "All-Time" then
        u1.SetResetTimer(p73.ResetTime, p72);
    end;

    u1.SetLastUpdatedTime(p73.Time);
    local EpochInterval = p73.EpochInterval;
    local v74 = u2.BoardDefs[p71];

    if not v74 then
        warn("NO leaderboard named", p71);
    end;

    local v75;

    if v74.ScoreToDisplayedValue then
        v75 = v74.ScoreToDisplayedValue;
    else
        v75 = require(game.ReplicatedStorage.NumberCommas);
    end;

    local v76 = p73.Leaders or {};
    local EntriesScrollingFrame = u4:FindFirstChild("EntriesScrollingFrame", true);

    for i, v in ipairs(v76) do
        local v77 = EntriesScrollingFrame:FindFirstChild("Entry" .. i);
        v77.PlayerName.Text = i .. ": " .. v.Name;
        v77.PlayerScore.Text = v75(v.Score);
    end;

    local v78 = #v76;

    while v78 < 100 do
        v78 = v78 + 1;
        local v79 = EntriesScrollingFrame:FindFirstChild("Entry" .. v78);
        v79.PlayerName.Text = v78 .. ": ";
        v79.PlayerScore.Text = "";
    end;

    local v80 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
    local v81 = u1.PlayerStatsToScore(v80, v74.Calculation, p72, EpochInterval) or 0;
    u4:FindFirstChild("TextYourScore", true).Text = v75(v81);
end;

local u82 = {
    ["All-Time"] = nil,
    Hourly = "Hour",
    Daily = "Day",
    Weekly = "Week",
    Monthly = "Month"
};

function u1.PlayerStatsToScore(p83, p84, p85, p86) -- Line: 791
    -- upvalues: u82 (copy)
    if not p83 then
        return nil;
    end;

    local v87, v88 = p84(p83, u82[p85], p86);

    if not v87 then
        return nil;
    end;

    if not v88 and p85 ~= "All-Time" then
        local v89 = u82[p85];
        local IntervalBackup, v90 = require(game.ReplicatedStorage.ClientStatCache).GetIntervalBackup(v89);

        if not IntervalBackup then
            return nil;
        end;

        if v90 ~= p86 then
            warn("Client backup epoch interval is misaligned from leaderboard");

            return nil;
        end;

        v87 = v87 - (p84(IntervalBackup) or 0);
    end;

    local math_floor_ret = math.floor(v87 + 0.5);

    if math_floor_ret < 1 then
        return nil;
    end;

    return math_floor_ret;
end;

return u1;