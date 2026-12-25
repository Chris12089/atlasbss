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
    pcall(function() -- Line: 219
        -- upvalues: RetroChallengeInfo (copy)
        require(game.ReplicatedStorage.Gui.RetroHiveCombos).UpdateBox(RetroChallengeInfo);
    end);
    RetroChallengeInfo.Visible = true;
    pcall(function() -- Line: 221
        -- upvalues: RetroChallengeInfo (copy)
        require(game.ReplicatedStorage.Gui.PopupStack).ShowBox(RetroChallengeInfo);
    end);
    task.spawn(function() -- Line: 223
        -- upvalues: u1 (ref)
        task.wait(1);
        u1.UpdateBrickDisplay();
    end);
end;

function u1.Refresh() -- Line: 232
    -- upvalues: u1 (copy)
    u1.UpdateBrickDisplay();
end;

function u1.UpdateBrickDisplay(p24) -- Line: 236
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

function u1.ShowMessage() -- Line: 254
end;

function u1.ShowBeeSelectScreen(p25, u26) -- Line: 271
    -- upvalues: u2 (ref), Events (copy), u3 (ref)
    if u2 then
        return;
    end;

    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    local u27 = script.BeeSelectScreen:Clone();
    ScreenInfo.ResizeGui(u27);
    require(game.ReplicatedStorage.Gui.BeeFaceGui);
    local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
    local BeeStats = require(game.ReplicatedStorage.BeeStats);
    local u28 = time();

    for i, v in ipairs(p25) do
        local v29 = u27.Frame:FindFirstChild("Choice" .. i);
        local v30 = BeeTypes:Get(v.Type);
        local v31 = BeeStats.HasTrait(v, "Gifted");
        local v32 = v.Type .. " Bee";

        if v31 then
            v32 = "★ " .. v32;
        end;

        if v.Rental then
            v32 = v32 .. "\n(Rental)";
        end;

        v29.BeeName.Text = v32;
        local BeeFace = v29.BeeFace;
        BeeFace.Image = v30.FaceOutline;
        local v33;

        if v31 then
            v33 = v30.GiftedFaceColor;
        else
            v33 = v30.FaceColor;
        end;

        BeeFace.ImageColor3 = v33;
        local v34;

        if v31 then
            v34 = v30.GiftedBodyColor;
        else
            v34 = v30.BodyColor;
        end;

        BeeFace.BackgroundColor3 = v34;
        v29.BeeLvl.Text = "Level: " .. tostring(v.Lvl);
        local v35 = "Beequip: ";
        local Beequip = BeeStats.GetBeequip(v);
        local v36;

        if Beequip then
            v36 = v35 .. require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(Beequip):GetDisplayName();
        else
            v36 = v35 .. "None";
        end;

        v29.Beequip.Text = v36;
        local v37 = nil;
        local Mutations = BeeStats.GetMutations(v);

        if Mutations then
            for i2, v2 in pairs(Mutations) do
                v37 = "Mutation: " .. require(game.ReplicatedStorage.BeeStats.BeeMutations).Description(i2, v2);
                break;
            end;
        end;

        v29.BeeMutation.Text = v37 or "Mutation: None";
        v29.Button.MouseButton1Click:Connect(function() -- Line: 350
            -- upvalues: u28 (copy), Events (ref), i (copy), u3 (ref), u27 (copy)
            if time() - u28 < 1 then
                return;
            end;

            Events.ClientCall("RetroChallengeBeeSelect", i);
            game.ReplicatedStorage.Gui.RetroChallengeGui.SelectSound:Play();
            u3 = nil;
            u27:Destroy();
        end);
    end;

    pcall(function() -- Line: 370
        -- upvalues: u27 (copy), u26 (copy)
        require(game.ReplicatedStorage.Gui.RetroHiveCombos).UpdateBeeSelect(u27, u26);
    end);
    u27.Parent = ScreenInfo.GetScreenGui():FindFirstChild("MiscPopUpFrame", true);
    u27.Visible = true;
    u3 = u27;
end;

function u1.PlaySong(p38) -- Line: 384
    local v39 = script.Songs:FindFirstChild(p38);

    if not v39 then
        return;
    end;

    v39:Play();
end;

local Color3_fromRGB_ret = Color3.fromRGB(0, 255, 0);
local Color3_fromRGB_ret2 = Color3.fromRGB(199, 39, 28);

function u1.UpdateTycoonButtonAppearance(p40) -- Line: 396
    -- upvalues: u2 (ref), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    if u2 then
        return;
    end;

    local ClientStatTools = require(game.ReplicatedStorage.ClientStatTools);
    local Cache = ClientStatTools.GetCache();

    if not (Cache and (Cache.Transient and Cache.Transient.RetroChallengeData)) then
        return;
    end;

    local v41 = true;

    if p40:FindFirstChild("ButtonEnabled") then
        if v41 then
            v41 = p40.ButtonEnabled.Value;
        end;
    end;

    if v41 and p40:FindFirstChild("Requirements") then
        local Requirements = require(p40.Requirements);

        if Requirements then
            v41 = ClientStatTools.CheckReqs(Requirements);
        end;
    end;

    if v41 and p40:FindFirstChild("UseOnce") then
        local LocalPlayer = game:GetService("Players").LocalPlayer;

        if p40.Buyers:FindFirstChild(LocalPlayer.Name) then
            v41 = false;
        end;
    end;

    local StatTools = require(game.ReplicatedStorage.StatTools);
    local v42, _ = require(p40:FindFirstChild("Cost"))(Cache);

    if v41 then
        if v42 then
            if not StatTools.HasItem(Cache, v42) then
                v41 = false;
            end;
        else
            v41 = false;
        end;
    end;

    local v43;

    if v41 then
        v43 = Color3_fromRGB_ret;
    else
        v43 = Color3_fromRGB_ret2;
    end;

    p40.Button.Color = v43;
    local v44 = require(p40:FindFirstChild("Description"))(Cache);
    p40.Button.BillboardGui.Text.Text = v44;
end;

function u1.UpdateTycoonButtons() -- Line: 453
    -- upvalues: u1 (copy)
    local Children = game.Workspace.ClassicMinigame.TycoonButtons:GetChildren();

    for _, v in ipairs(Children) do
        u1.UpdateTycoonButtonAppearance(v);
    end;
end;

function u1.SendRoundStartMessages(p45) -- Line: 464
end;

function u1.ShowStartMessages() -- Line: 469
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

function u1.ShowEndScreen(p46) -- Line: 502
    -- upvalues: u2 (ref), u3 (ref), u4 (ref), Events (copy), Color3_fromRGB_ret2 (copy)
    if u2 then
        return;
    end;

    u2 = true;

    if u3 then
        u3:Destroy();
        u3 = nil;
    end;

    local v47 = script.RetroChallengeEndScreen:Clone();
    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    ScreenInfo.ResizeGui(v47);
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
        local v48 = v47:FindFirstChild(i);
        local v49 = p46[i] or 0;
        local v50 = (v.Prefix .. ": ") .. NumberCommas(v49);

        if v.ServerPercent then
            local v51 = p46["Server" .. i];

            if v51 and v51 > 0 then
                local v52 = v49 / math.max(v51, 1);
                local v53 = math.clamp(v52, 0, 1) * 100 + 0.5;
                v50 = v50 .. " (" .. math.floor(v53) .. "% of server)";
            end;
        end;

        v48.Text = v50;
    end;

    local Rewards = p46.Rewards;

    if Rewards and #Rewards > 0 then
        local RewardsFrame = v47:FindFirstChild("RewardsFrame", true);

        for _, v in ipairs(Rewards) do
            local v54 = script.RewardSlot:Clone();
            local v55 = v.Amount or 1;

            if v55 == 1 then
                v54.CountLbl.Visible = false;
            else
                v54.CountLbl.Text = "x" .. NumberCommas(v55);
                v54.CountLbl.Visible = true;
            end;

            local v56 = require(game.ReplicatedStorage.ItemPackages).Icon(v);

            if not v56 then
                warn("no item icon img for reward: ", v);
            end;

            v54.Image = v56;
            v54.Parent = RewardsFrame;
        end;
    end;

    if u4 then
        u4:Destroy();
        u4 = nil;
    end;

    local LobbyButton = v47:FindFirstChild("LobbyButton");
    local u57 = false;
    LobbyButton.MouseButton1Click:Connect(function() -- Line: 624
        -- upvalues: u57 (ref), Events (ref)
        if u57 then
            return;
        end;

        u57 = true;
        Events.ClientCall("RetroChallengeReturnToLobby");
    end);

    if p46.RoundsCompleted >= 30 then
        v47:FindFirstChild("TitleBar").Text = "YOU BEAT ALL THE MONSTERS!!!! for now...";
    end;

    v47.Parent = ScreenInfo.GetScreenGui():FindFirstChild("MiscPopUpFrame", true);
    v47.Visible = true;
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.DisablePlayerMovement();
    CameraTools.EnableBlur("RetroGameOver", function() -- Line: 647
    end);
    local Children = game.Workspace.ClassicMinigame.TycoonButtons:GetChildren();

    for _, v in ipairs(Children) do
        v.Button.Color = Color3_fromRGB_ret2;
    end;
end;

return u1;