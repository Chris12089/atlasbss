-- Decompiled with Potassium's decompiler.

local u1 = {};
local RetroChallengeUtils = require(game.ReplicatedStorage.RetroChallengeUtils);
local Events = require(game.ReplicatedStorage.Events);
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = 0;
local u7 = nil;

function u1.Init() -- Line: 20
    -- upvalues: Events (copy), u1 (copy)
    Events.ClientListen("RetroChallengeBeeSelect", u1.ShowBeeSelectScreen);
    Events.ClientListen("RetroChallengeUpdateButtons", u1.UpdateTycoonButtons);
    Events.ClientListen("RetroChallengeRoundStart", u1.SendRoundStartMessages);
    Events.ClientListen("RetroChallengeGameOver", u1.ShowEndScreen);
    task.spawn(function() -- Line: 27
        -- upvalues: u1 (ref)
        task.wait();

        while true do
            u1.UpdateTycoonButtons();
            task.wait(3);
        end;
    end);
    u1.ShowChallengeGui();
    task.spawn(function() -- Line: 38
        -- upvalues: u1 (ref)
        task.wait(3);
        u1.ShowStartMessages();
    end);
    local ClassicPlayerBarrier = workspace.ClassicMinigame:WaitForChild("ClassicPlayerBarrier");
    ClassicPlayerBarrier.CanCollide = true;
    task.spawn(function() -- Line: 47
        -- upvalues: ClassicPlayerBarrier (copy)
        local ClientStatTools = require(game.ReplicatedStorage.ClientStatTools);

        while task.wait(0.2) do
            local Cache = ClientStatTools.GetCache();

            if Cache and (Cache.Transient and Cache.Transient.ClaimedHive) then
                ClassicPlayerBarrier:Destroy();

                return;
            end;
        end;
    end);
end;

function u1.ShowChallengeGui() -- Line: 67
    -- upvalues: u4 (ref), u6 (ref), u7 (ref), u5 (ref), RetroChallengeUtils (copy), u1 (copy)
    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    local ScreenGui = ScreenInfo.GetScreenGui();
    local RetroChallengeInfo = ScreenGui:WaitForChild("ChallengeInfo"):WaitForChild("RetroChallengeInfo");
    ScreenInfo.ResizeGui(RetroChallengeInfo);
    u4 = script.RetroGuiTopMenu:Clone();
    local GameStats = workspace.ClassicMinigame:WaitForChild("GameStats");
    local Round = GameStats:FindFirstChild("Round", true);
    local WaveLabel = RetroChallengeInfo:FindFirstChild("WaveLabel", true);

    local function updateTextRound() -- Line: 94
        -- upvalues: Round (copy), WaveLabel (copy), u4 (ref), u6 (ref), u7 (ref)
        local v8 = tostring(Round.Value);
        WaveLabel.Text = "ROUND: " .. v8;
        u4.TopMenuFrame2:FindFirstChild("RoundLabel").Text = "ROUND " .. v8;
        u6 = Round.Value;

        if u6 > 0 and u7 then
            u7:Destroy();
        end;
    end;

    Round.Changed:Connect(function(p9) -- Line: 106
        -- upvalues: Round (copy), WaveLabel (copy), u4 (ref), u6 (ref), u7 (ref)
        local v10 = tostring(Round.Value);
        WaveLabel.Text = "ROUND: " .. v10;
        u4.TopMenuFrame2:FindFirstChild("RoundLabel").Text = "ROUND " .. v10;
        u6 = Round.Value;

        if u6 > 0 and u7 then
            u7:Destroy();
        end;
    end);
    local v11 = tostring(Round.Value);
    WaveLabel.Text = "ROUND: " .. v11;
    u4.TopMenuFrame2:FindFirstChild("RoundLabel").Text = "ROUND " .. v11;
    u6 = Round.Value;

    if u6 > 0 and u7 then
        u7:Destroy();
    end;

    local HiveHealth = GameStats:FindFirstChild("HiveHealth", true);
    local HiveHealth2 = RetroChallengeInfo:FindFirstChild("HiveHealth", true);
    local HeartFrame = u4:FindFirstChild("HeartFrame", true);
    local u12 = 10;

    local function updateHPText() -- Line: 119
        -- upvalues: HiveHealth (copy), HiveHealth2 (copy), u12 (ref), HeartFrame (copy)
        local Value = HiveHealth.Value;
        HiveHealth2.Text = "Hive HP: " .. tostring(Value);

        while Value < u12 do
            local v13 = HeartFrame:FindFirstChild("Heart" .. tostring(u12));

            if v13 then
                v13:Destroy();
            end;

            u12 = u12 - 1;
        end;
    end;

    HiveHealth.Changed:Connect(function(p14) -- Line: 132
        -- upvalues: updateHPText (copy)
        updateHPText();
    end);
    updateHPText();
    local TimeString = require(game.ReplicatedStorage.TimeString);
    local SecondsUntilNextWave = GameStats:FindFirstChild("SecondsUntilNextWave", true);
    local WaveTimerLabel = RetroChallengeInfo:FindFirstChild("WaveTimerLabel", true);

    local function updateTimerText() -- Line: 145
        -- upvalues: TimeString (copy), SecondsUntilNextWave (copy), WaveTimerLabel (copy), u4 (ref)
        local v15 = TimeString(SecondsUntilNextWave.Value);
        WaveTimerLabel.Text = "Next Round Spawns In: " .. v15;
        u4.TopMenuFrame2:FindFirstChild("ClockLabel").Text = v15;
    end;

    SecondsUntilNextWave.Changed:Connect(function(p16) -- Line: 150
        -- upvalues: TimeString (copy), SecondsUntilNextWave (copy), WaveTimerLabel (copy), u4 (ref)
        local v17 = TimeString(SecondsUntilNextWave.Value);
        WaveTimerLabel.Text = "Next Round Spawns In: " .. v17;
        u4.TopMenuFrame2:FindFirstChild("ClockLabel").Text = v17;
    end);
    local v18 = TimeString(SecondsUntilNextWave.Value);
    WaveTimerLabel.Text = "Next Round Spawns In: " .. v18;
    u4.TopMenuFrame2:FindFirstChild("ClockLabel").Text = v18;
    u5 = u4.TopMenuFrame2:FindFirstChild("BrickLabel");
    local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
    local MoneyLib = require(game.ReplicatedStorage.Utils.MoneyLib);

    for i = 1, RetroChallengeUtils.MAX_PLAYERS do
        local v19 = GameStats.Players:FindFirstChild("Player" .. i);
        local v20;

        if v19 then
            local u21 = RetroChallengeInfo:FindFirstChild("PlayerInfo" .. i, true);

            if u21 then
                local TotalHoney = v19.TotalHoney;
                TotalHoney.Changed:Connect(function() -- Line: 177, Name: updateHoneyTxt
                    -- upvalues: u21 (copy), MoneyLib (copy), TotalHoney (copy)
                    u21.PlayerHoney.Text = MoneyLib.NumToString(TotalHoney.Value);
                end);
                local TotalDamage = v19.TotalDamage;
                TotalDamage.Changed:Connect(function() -- Line: 183, Name: updateDamageTxt
                    -- upvalues: u21 (copy), MoneyLib (copy), TotalDamage (copy)
                    u21.PlayerDamage.Text = MoneyLib.NumToString(TotalDamage.Value);
                end);
                local PlayerName = v19.PlayerName;
                PlayerName.Changed:Connect(function() -- Line: 190, Name: updateNameTxt
                    -- upvalues: u21 (copy), PlayerName (copy)
                    u21.PlayerName.Text = PlayerName.Value;
                end);
                local Bricks = v19.Bricks;
                Bricks.Changed:Connect(function() -- Line: 196, Name: updateBricksTxt
                    -- upvalues: NumberCommas (copy), Bricks (copy), u21 (copy)
                    local v22 = NumberCommas(Bricks.Value);
                    u21.PlayerBricks.Text = v22;
                end);
                u21.PlayerHoney.Text = MoneyLib.NumToString(TotalHoney.Value);
                u21.PlayerDamage.Text = MoneyLib.NumToString(TotalDamage.Value);
                u21.PlayerName.Text = PlayerName.Value;
                local v23 = NumberCommas(Bricks.Value);
                u21.PlayerBricks.Text = v23;
                v20 = i;
            else
                v20 = i;
            end;
        else
            v20 = i;
        end;
    end;

    u1.UpdateBrickDisplay();
    u4.Parent = ScreenGui:FindFirstChild("UnderPopUpFrame", true);
    RetroChallengeInfo.Visible = true;
    pcall(function() -- Line: 220
        -- upvalues: RetroChallengeInfo (copy)
        require(game.ReplicatedStorage.Gui.PopupStack).ShowBox(RetroChallengeInfo);
    end);
    task.spawn(function() -- Line: 222
        -- upvalues: u1 (ref)
        task.wait(1);
        u1.UpdateBrickDisplay();
    end);
end;

function u1.Refresh() -- Line: 231
    -- upvalues: u1 (copy)
    u1.UpdateBrickDisplay();
end;

function u1.UpdateBrickDisplay(p24) -- Line: 235
    -- upvalues: u5 (ref)
    if not u5 then
        return;
    end;

    if not p24 then
        local Cache = require(game.ReplicatedStorage.ClientStatTools).GetCache();

        if Cache then
            p24 = Cache.Eggs.Brick;
        end;
    end;

    u5.Text = require(game.ReplicatedStorage.NumberCommas)(p24 or 0);
end;

function u1.ShowMessage() -- Line: 253
end;

function u1.ShowBeeSelectScreen(p25) -- Line: 270
    -- upvalues: u2 (ref), Events (copy), u3 (ref)
    if u2 then
        return;
    end;

    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    local u26 = script.BeeSelectScreen:Clone();
    ScreenInfo.ResizeGui(u26);
    require(game.ReplicatedStorage.Gui.BeeFaceGui);
    local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
    local BeeStats = require(game.ReplicatedStorage.BeeStats);
    local u27 = time();

    for i, v in ipairs(p25) do
        local v28 = u26.Frame:FindFirstChild("Choice" .. i);
        local v29 = BeeTypes:Get(v.Type);
        local v30 = BeeStats.HasTrait(v, "Gifted");
        local v31 = v.Type .. " Bee";

        if v30 then
            v31 = "★ " .. v31;
        end;

        if v.Rental then
            v31 = v31 .. "\n(Rental)";
        end;

        v28.BeeName.Text = v31;
        local BeeFace = v28.BeeFace;
        BeeFace.Image = v29.FaceOutline;
        local v32;

        if v30 then
            v32 = v29.GiftedFaceColor;
        else
            v32 = v29.FaceColor;
        end;

        BeeFace.ImageColor3 = v32;
        local v33;

        if v30 then
            v33 = v29.GiftedBodyColor;
        else
            v33 = v29.BodyColor;
        end;

        BeeFace.BackgroundColor3 = v33;
        v28.BeeLvl.Text = "Level: " .. tostring(v.Lvl);
        local v34 = "Beequip: ";
        local Beequip = BeeStats.GetBeequip(v);
        local v35;

        if Beequip then
            v35 = v34 .. require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(Beequip):GetDisplayName();
        else
            v35 = v34 .. "None";
        end;

        v28.Beequip.Text = v35;
        local v36 = nil;
        local Mutations = BeeStats.GetMutations(v);

        if Mutations then
            for i2, v2 in pairs(Mutations) do
                v36 = "Mutation: " .. require(game.ReplicatedStorage.BeeStats.BeeMutations).Description(i2, v2);
                break;
            end;
        end;

        v28.BeeMutation.Text = v36 or "Mutation: None";
        v28.Button.MouseButton1Click:Connect(function() -- Line: 349
            -- upvalues: u27 (copy), Events (ref), i (copy), u3 (ref), u26 (copy)
            if time() - u27 < 1 then
                return;
            end;

            Events.ClientCall("RetroChallengeBeeSelect", i);
            game.ReplicatedStorage.Gui.RetroChallengeGui.SelectSound:Play();
            u3 = nil;
            u26:Destroy();
        end);
    end;

    u26.Parent = ScreenInfo.GetScreenGui():FindFirstChild("MiscPopUpFrame", true);
    u26.Visible = true;
    u3 = u26;
end;

function u1.PlaySong(p37) -- Line: 381
    local v38 = script.Songs:FindFirstChild(p37);

    if not v38 then
        return;
    end;

    v38:Play();
end;

local Color3_fromRGB_ret = Color3.fromRGB(0, 255, 0);
local Color3_fromRGB_ret2 = Color3.fromRGB(199, 39, 28);

function u1.UpdateTycoonButtonAppearance(p39) -- Line: 393
    -- upvalues: u2 (ref), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    if u2 then
        return;
    end;

    local ClientStatTools = require(game.ReplicatedStorage.ClientStatTools);
    local Cache = ClientStatTools.GetCache();

    if not (Cache and (Cache.Transient and Cache.Transient.RetroChallengeData)) then
        return;
    end;

    local v40 = true;

    if p39:FindFirstChild("ButtonEnabled") then
        if v40 then
            v40 = p39.ButtonEnabled.Value;
        end;
    end;

    if v40 and p39:FindFirstChild("Requirements") then
        local Requirements = require(p39.Requirements);

        if Requirements then
            v40 = ClientStatTools.CheckReqs(Requirements);
        end;
    end;

    if v40 and p39:FindFirstChild("UseOnce") then
        local LocalPlayer = game:GetService("Players").LocalPlayer;

        if p39.Buyers:FindFirstChild(LocalPlayer.Name) then
            v40 = false;
        end;
    end;

    local StatTools = require(game.ReplicatedStorage.StatTools);
    local v41, _ = require(p39:FindFirstChild("Cost"))(Cache);

    if v40 then
        if v41 then
            if not StatTools.HasItem(Cache, v41) then
                v40 = false;
            end;
        else
            v40 = false;
        end;
    end;

    local v42;

    if v40 then
        v42 = Color3_fromRGB_ret;
    else
        v42 = Color3_fromRGB_ret2;
    end;

    p39.Button.Color = v42;
    local v43 = require(p39:FindFirstChild("Description"))(Cache);
    p39.Button.BillboardGui.Text.Text = v43;
end;

function u1.UpdateTycoonButtons() -- Line: 450
    -- upvalues: u1 (copy)
    local Children = game.Workspace.ClassicMinigame.TycoonButtons:GetChildren();

    for _, v in ipairs(Children) do
        u1.UpdateTycoonButtonAppearance(v);
    end;
end;

function u1.SendRoundStartMessages(p44) -- Line: 461
end;

function u1.ShowStartMessages() -- Line: 466
    -- upvalues: u7 (ref), u6 (ref)
    if u7 then
        return;
    end;

    if u6 > 0 then
        return;
    end;

    local Message = Instance.new("Message");
    u7 = Message;
    Message.Parent = workspace;

    for _, v in ipairs({ "Claim a hive! the monsters will spawn soon....", "if 10 of them reach the hives, you all LOSE!!!", "dont worry if your bees don\'t leave the hive. Theyre LOCKED at first", "Use your Bricks to unlock Bees. also maybe a Sword (it\'s pretty good but not OP)", "Get more Bricks from beating monsters and buy them with honey, and from Brick Blooms (w/e you will figure it out xD)", "iuf you got no bees (cause ur a noob), you can unlock rental bees...", "(Lvl up rental bees with bricks so they are better and hit higher lvl monsters)", "The more rounds u survive, the better ur rewards.... good luckkkkk!!!!!!" }) do
        Message.Text = v;
        task.wait(5);

        if Message.Parent == nil then
            return;
        end;
    end;

    Message:Destroy();
    u7 = nil;
end;

function u1.ShowEndScreen(p45) -- Line: 499
    -- upvalues: u2 (ref), u3 (ref), u4 (ref), Events (copy), Color3_fromRGB_ret2 (copy)
    if u2 then
        return;
    end;

    u2 = true;

    if u3 then
        u3:Destroy();
        u3 = nil;
    end;

    local v46 = script.RetroChallengeEndScreen:Clone();
    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    ScreenInfo.ResizeGui(v46);
    local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

    for i, v in pairs({
        BricksCollected = {
            Prefix = "Bricks Collected",
            ServerPercent = true
        },
        DamageDealt = {
            Prefix = "Damage Dealt",
            ServerPercent = true
        },
        FinalScore = {
            Prefix = "Final SCore"
        },
        RoundsCompleted = {
            Prefix = "Rounds Completed"
        }
    }) do
        local v47 = v46:FindFirstChild(i);
        local v48 = p45[i] or 0;
        local v49 = (v.Prefix .. ": ") .. NumberCommas(v48);

        if v.ServerPercent then
            local v50 = p45["Server" .. i];

            if v50 and v50 > 0 then
                local v51 = v48 / math.max(v50, 1);
                local v52 = math.clamp(v51, 0, 1) * 100 + 0.5;
                v49 = v49 .. " (" .. math.floor(v52) .. "% of server)";
            end;
        end;

        v47.Text = v49;
    end;

    local Rewards = p45.Rewards;

    if Rewards and #Rewards > 0 then
        local RewardsFrame = v46:FindFirstChild("RewardsFrame", true);

        for _, v in ipairs(Rewards) do
            local v53 = script.RewardSlot:Clone();
            local v54 = v.Amount or 1;

            if v54 == 1 then
                v53.CountLbl.Visible = false;
            else
                v53.CountLbl.Text = "x" .. NumberCommas(v54);
                v53.CountLbl.Visible = true;
            end;

            local v55 = require(game.ReplicatedStorage.ItemPackages).Icon(v);

            if not v55 then
                warn("no item icon img for reward: ", v);
            end;

            v53.Image = v55;
            v53.Parent = RewardsFrame;
        end;
    end;

    if u4 then
        u4:Destroy();
        u4 = nil;
    end;

    local LobbyButton = v46:FindFirstChild("LobbyButton");
    local u56 = false;
    LobbyButton.MouseButton1Click:Connect(function() -- Line: 621
        -- upvalues: u56 (ref), Events (ref)
        if u56 then
            return;
        end;

        u56 = true;
        Events.ClientCall("RetroChallengeReturnToLobby");
    end);

    if p45.RoundsCompleted >= 30 then
        v46:FindFirstChild("TitleBar").Text = "YOU BEAT ALL THE MONSTERS!!!! for now...";
    end;

    v46.Parent = ScreenInfo.GetScreenGui():FindFirstChild("MiscPopUpFrame", true);
    v46.Visible = true;
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.DisablePlayerMovement();
    CameraTools.EnableBlur("RetroGameOver", function() -- Line: 644
    end);
    local Children = game.Workspace.ClassicMinigame.TycoonButtons:GetChildren();

    for _, v in ipairs(Children) do
        v.Button.Color = Color3_fromRGB_ret2;
    end;
end;

return u1;