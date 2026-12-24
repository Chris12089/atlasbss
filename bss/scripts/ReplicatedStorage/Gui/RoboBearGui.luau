-- Decompiled with Potassium's decompiler.

local u1 = {};
local RoboBearChallengeConstants = require(game.ReplicatedStorage.RoboBearChallengeConstants);
local u2 = nil;
local u3 = nil;
local u4 = nil;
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
local u17 = nil;
local u18 = nil;
local u19 = false;
local u20 = nil;
local u21 = false;
local u22 = 0;
local u23 = false;
local u24 = false;
local u25 = nil;
local u26 = nil;
local u27 = 0;
local u28 = 0;
local u29 = 0;
local u30 = nil;
local u31 = nil;

local function setGamepadHighlightContext(p32, p33) -- Line: 71
    -- upvalues: u31 (ref)
    local game_GuiService = game.GuiService;

    if u31 then
        game_GuiService:RemoveSelectionGroup(u31);
        u31 = nil;
    end;

    if not (p32 and p33) then
        game_GuiService.GuiNavigationEnabled = false;
        game_GuiService.SelectedObject = nil;

        return;
    end;

    u31 = p32;
    require(game.ReplicatedStorage.Gui.GamepadUtil).DisableCursor();
    game_GuiService.GuiNavigationEnabled = true;
    game_GuiService:AddSelectionTuple(p32, unpack(p33));
    game_GuiService:Select(p33[1].Parent);
end;

local ROUND_DURATION = RoboBearChallengeConstants.ROUND_DURATION;

function u1.GetActiveChallengeData() -- Line: 112
    local v34 = require(game.ReplicatedStorage.ClientStatCache).Get();

    if not v34 then
        return nil;
    end;

    if v34.RoboChallenges then
        return v34.RoboChallenges.ActiveChallenge, v34;
    end;

    return nil;
end;

function u1.Init(p35) -- Line: 122
    -- upvalues: u21 (ref), u1 (copy), u22 (ref), u23 (ref), u2 (ref), u3 (ref), u5 (ref), u4 (ref), u9 (ref), u10 (ref), u17 (ref), u18 (ref), u26 (ref), u27 (ref), u6 (ref), u7 (ref), u8 (ref), u28 (ref), u11 (ref), u12 (ref), RoboBearChallengeConstants (copy), u29 (ref), u14 (ref), u24 (ref), u15 (ref), u16 (ref), u19 (ref), u13 (ref), u30 (ref)
    local MusicPlayer = require(game.ReplicatedStorage.MusicPlayer);
    local Events = require(game.ReplicatedStorage.Events);
    Events.ClientListen("RoboBearBeeSelect", function(p36, p37, p38) -- Line: 130
        -- upvalues: MusicPlayer (copy), u21 (ref), u1 (ref)
        MusicPlayer.SetClientOverrideSong("RBCLoading");
        u21 = true;
        u1.OpenPromptBox();
        u1.ShowBeeOptions(p36, p37, p38);
    end);
    Events.ClientListen("RoboBearUpgradeSelect", function(p39, p40) -- Line: 139
        -- upvalues: MusicPlayer (copy), u22 (ref), u1 (ref)
        MusicPlayer.SetClientOverrideSong("RBCLoading");
        u22 = u22 + 1;
        u1.OpenPromptBox();
        u1.ShowUpgradeOptions(p39);
    end);
    Events.ClientListen("RoboBearQuestSelect", function(p41, p42) -- Line: 147
        -- upvalues: MusicPlayer (copy), u23 (ref), u1 (ref)
        MusicPlayer.SetClientOverrideSong("RBCLoading");
        u23 = true;
        u1.OpenPromptBox();
        u1.ShowQuestOptions(p41, p42);
    end);
    Events.ClientListen("RoboBearRoundStart", function(p43, p44) -- Line: 157
        -- upvalues: u1 (ref), MusicPlayer (copy)
        local v45 = require(game.ReplicatedStorage.ClientStatCache).Get();

        if not v45 then
            return;
        end;

        v45.RoboChallenges = p43;
        u1.InitInfoBox(p44);
        u1.ClosePromptBox();
        MusicPlayer.SetClientOverrideSong("Digitize");
    end);
    Events.ClientListen("RoboBearRoundEnd", function(p46, p47) -- Line: 174
        -- upvalues: u1 (ref), MusicPlayer (copy)
        local v48 = require(game.ReplicatedStorage.ClientStatCache).Get();

        if not v48 then
            return;
        end;

        v48.RoboChallenges = p46;
        u1.ClosePromptBox();
        u1.CloseInfoBox();
        local ActiveChallenge = p46.ActiveChallenge;

        if not ActiveChallenge then
            return;
        end;

        if p47 then
            require(game.ReplicatedStorage.Gui.RewardsSidePopUp).Push(p47, "Round " .. tostring(ActiveChallenge.Round) .. " Rewards!");
        end;

        MusicPlayer.SetClientOverrideSong(nil);
    end);
    Events.ClientListen("RoboBearChallengeEnd", function(p49, p50) -- Line: 199
        -- upvalues: u1 (ref), MusicPlayer (copy)
        local v51 = require(game.ReplicatedStorage.ClientStatCache).Get();

        if not v51 then
            return;
        end;

        v51.RoboChallenges = p49;
        u1.CloseInfoBox();
        u1.OpenPromptBox();
        u1.ShowEndScreen(p50);
        MusicPlayer.SetClientOverrideSong("RBCLoading");
    end);
    u2 = p35:WaitForChild("RoboBearPrompt");
    u2.Visible = false;
    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    local MainFrame = u2:FindFirstChild("MainFrame", true);
    ScreenInfo.ResizeGui(MainFrame, nil, 0.5);
    u3 = MainFrame:FindFirstChild("BeeSelectScreen", true);
    u5 = u2:FindFirstChild("BeeLog", true);
    u4 = table.create(4);
    u9 = u2:FindFirstChild("UpgradeLog", true);
    u10 = u9:FindFirstChild("UGEntry");
    u10.Parent = nil;
    u17 = p35:WaitForChild("ChallengeInfo"):FindFirstChild("RBChallengeInfo");
    u18 = u17.Position;
    local u52 = {};

    for i = 1, 4 do
        local u53 = u3:FindFirstChild("Button" .. i, true);
        u4[i] = u53;
        u53.MouseButton1Click:Connect(function() -- Line: 257
            -- upvalues: u21 (ref), u52 (copy), u53 (copy), u26 (ref), i (copy), u27 (ref), Events (copy)
            if not u21 then
                return;
            end;

            local v54 = u52[u53] or 0;
            local os_clock_ret = os.clock();

            if os_clock_ret - v54 < 0.25 then
                return;
            end;

            u52[u53] = os_clock_ret;

            if not u26 then
                return;
            end;

            if not u26[i] then
                return;
            end;

            if time() - u27 < 0.3 then
                return;
            end;

            Events.ClientCall("RoboBearBeeSelect", i);
            u21 = false;
        end);
        local _ = i;
    end;

    u6 = MainFrame:FindFirstChild("UpgradeSelectScreen", true);
    u7 = table.create(4);
    u8 = table.create(4);

    for i = 1, 4 do
        local u55 = u6:FindFirstChild("ButtonFrame"):FindFirstChild("Button" .. i);
        u7[i] = u55;
        u55.MouseButton1Click:Connect(function() -- Line: 307
            -- upvalues: u52 (copy), u55 (copy), u28 (ref), u1 (ref), i (copy), Events (copy)
            local v56 = u52[u55] or 0;
            local os_clock_ret = os.clock();

            if os_clock_ret - v56 < 0.25 then
                return;
            end;

            u52[u55] = os_clock_ret;

            if time() - u28 < 0.3 then
                return;
            end;

            local ActiveChallengeData, _ = u1.GetActiveChallengeData();

            if not ActiveChallengeData then
                return;
            end;

            local ActiveUpgradeOptions = ActiveChallengeData.ActiveUpgradeOptions;

            if not ActiveUpgradeOptions then
                return;
            end;

            if not ActiveUpgradeOptions[i] then
                return;
            end;

            Events.ClientCall("RoboBearUpgradeSelect", i);
        end);
        local u57 = u6:FindFirstChild("LockFrame"):FindFirstChild("Button" .. i);
        u8[i] = u57;
        u57.MouseButton1Click:Connect(function() -- Line: 356
            -- upvalues: u52 (copy), u55 (copy), i (copy), u57 (copy), Events (copy)
            local v58 = u52[u55] or 0;

            if os.clock() - v58 < 0.25 then
                return;
            end;

            local v59 = require(game.ReplicatedStorage.ClientStatCache).Get();

            if not v59 then
                return;
            end;

            local ActiveChallenge = v59.RoboChallenges.ActiveChallenge;

            if not ActiveChallenge then
                return;
            end;

            local ActiveUpgradeOptions = ActiveChallenge.ActiveUpgradeOptions;

            if not ActiveUpgradeOptions then
                return;
            end;

            local v60 = ActiveUpgradeOptions[i];

            if not v60 then
                return;
            end;

            local v61 = not v60[3];
            v60[3] = v61;
            u57.ImageTransparency = v61 and 0 or 0.85;
            Events.ClientCall("RoboBearUpgradeLock", i, v61);
        end);
        local _ = i;
    end;

    u11 = MainFrame:FindFirstChild("QuestSelectScreen", true);
    u12 = table.create(RoboBearChallengeConstants.NUM_QUEST_OPTIONS);

    for i = 1, RoboBearChallengeConstants.NUM_QUEST_OPTIONS do
        local u62 = u11:FindFirstChild("Button" .. i, true);
        u12[i] = u62;
        u62.MouseButton1Click:Connect(function() -- Line: 400
            -- upvalues: u23 (ref), u52 (copy), u62 (copy), u29 (ref), Events (copy), i (copy)
            if not u23 then
                return;
            end;

            local v63 = u52[u62] or 0;
            local os_clock_ret = os.clock();

            if os_clock_ret - v63 < 0.25 then
                return;
            end;

            u52[u62] = os_clock_ret;

            if time() - u29 < 0.3 then
                return;
            end;

            Events.ClientCall("RoboBearQuestSelect", i);
            u23 = false;
        end);
        local _ = i;
    end;

    u14 = u2:FindFirstChild("StartRoundButton", true);
    u14.MouseButton1Click:Connect(function() -- Line: 433
        -- upvalues: u52 (copy), u14 (ref), u24 (ref), Events (copy), u1 (ref), MusicPlayer (copy)
        local v64 = u52[u14] or 0;
        local os_clock_ret = os.clock();

        if os_clock_ret - v64 < 0.25 then
            return;
        end;

        u52[u14] = os_clock_ret;

        if not u24 then
            Events.ClientCall("RoboBearRoundStart");

            return;
        end;

        u24 = false;
        Events.ClientCall("RoboBearClaimRewards");
        u1.ClosePromptBox();
        MusicPlayer.SetClientOverrideSong(nil);
    end);
    u15 = u2:FindFirstChild("RerollButton", true);
    u15.MouseButton1Click:Connect(function() -- Line: 456
        -- upvalues: u52 (copy), u15 (ref), Events (copy)
        local v65 = u52[u15] or 0;
        local os_clock_ret = os.clock();

        if os_clock_ret - v65 < 0.25 then
            return;
        end;

        u52[u15] = os_clock_ret;
        Events.ClientCall("RoboBearReroll");
    end);
    u16 = u17.MainFrame.EndRoundButton;
    u16.MouseButton1Click:Connect(function() -- Line: 475
        -- upvalues: u52 (copy), u14 (ref), u19 (ref), Events (copy)
        local v66 = u52[u14] or 0;
        local os_clock_ret = os.clock();

        if os_clock_ret - v66 < 0.25 then
            return;
        end;

        u52[u14] = os_clock_ret;

        if require(game.ReplicatedStorage.Gui.QuestionBox).Ask("End the Robo Bear Challenge?") then
            Events.ClientCall("RoboBearRoundEnd", not u19);
        end;
    end);
    u13 = MainFrame:FindFirstChild("EndScreen", true);
    u30 = true;
end;

function u1.OpenPromptBox() -- Line: 501
    -- upvalues: u30 (ref), u2 (ref), u25 (ref)
    if not u30 then
        return;
    end;

    if u2.Visible then
        return;
    end;

    u2.Visible = true;
    local LocalCameraTools = require(game.ReplicatedStorage.LocalCameraTools);
    LocalCameraTools.DisablePlayerMovement();
    LocalCameraTools.EnableBlur("RBC");
    require(game.ReplicatedStorage.Gui.GamepadUtil).DisableYMenuSelect();

    if not u25 then
        local RunService = game:GetService("RunService");
        local CogLeft = u2:FindFirstChild("CogLeft", true);
        local CogRight = u2:FindFirstChild("CogRight", true);
        u25 = RunService.RenderStepped:Connect(function(p67) -- Line: 524
            -- upvalues: CogLeft (copy), CogRight (copy)
            local v68 = p67 * 20;
            local v69 = CogLeft;
            v69.Rotation = v69.Rotation + v68;
            local v70 = CogRight;
            v70.Rotation = v70.Rotation - v68;
        end);
    end;
end;

function u1.ClosePromptBox() -- Line: 534
    -- upvalues: u30 (ref), u2 (ref), u31 (ref), u25 (ref)
    if not u30 then
        return;
    end;

    if not u2.Visible then
        return;
    end;

    u2.Visible = false;
    pcall(function() -- Line: 538
        require(game.ReplicatedStorage.Gui.RoboBearHiveCombos).Hide();
    end);
    require(game.ReplicatedStorage.Gui.GamepadUtil).EnableYMenuSelect();
    local game_GuiService = game.GuiService;

    if u31 then
        game_GuiService:RemoveSelectionGroup(u31);
        u31 = nil;
    end;

    game_GuiService.GuiNavigationEnabled = false;
    game_GuiService.SelectedObject = nil;

    if u25 then
        u25:Disconnect();
        u25 = nil;
    end;

    local LocalCameraTools = require(game.ReplicatedStorage.LocalCameraTools);
    LocalCameraTools.EnablePlayerMovement();
    LocalCameraTools.DisableBlur("RBC");
end;

function u1.ShowBeeOptions(u71) -- Line: 555
    -- upvalues: u30 (ref), u26 (ref), u27 (ref), u4 (ref), RoboBearChallengeConstants (copy), u15 (ref), u2 (ref), u3 (ref), u6 (ref), u11 (ref), u13 (ref), u14 (ref), u24 (ref), u1 (copy), setGamepadHighlightContext (copy)
    if not u30 then
        return;
    end;

    local u72 = require(game.ReplicatedStorage.ClientStatCache).Get();

    if not u72 then
        return;
    end;

    u26 = u71;
    u27 = time();
    local StatTools = require(game.ReplicatedStorage.StatTools);
    local BeeStats = require(game.ReplicatedStorage.BeeStats);
    local v73 = #u71;

    for i = 1, v73 do
        local v74 = u71[i];
        local BeeFile = StatTools.GetBeeFile(u72, v74[1], v74[2]);
        local v75;

        if BeeFile then
            local v76 = u4[i];
            local v77 = BeeFile.Type .. " Bee (Lvl " .. tostring(BeeFile.Lvl) .. ")";
            local v78 = BeeStats.HasTrait(BeeFile, "Gifted");

            if v78 then
                v77 = "★ " .. v77;
            end;

            v76.Text1.Text = v77;
            local v79 = require(game.ReplicatedStorage.BeeTypes):Get(BeeFile.Type);
            v76.ImageLabel.Image = v79.FaceOutline;
            local v80;

            if v78 then
                v80 = v79.GiftedFaceColor;
            else
                v80 = v79.FaceColor;
            end;

            v76.ImageLabel.ImageColor3 = v80;
            local v81;

            if v78 then
                v81 = v79.GiftedBodyColor;
            else
                v81 = v79.BodyColor;
            end;

            v76.ImageLabel.BackgroundColor3 = v81;
            v76.BackgroundColor3 = v79.RarityColor3;
            local v82 = "Beequip: ";
            local Beequip = BeeStats.GetBeequip(BeeFile);
            local v83;

            if Beequip then
                v83 = v82 .. require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(Beequip):GetDisplayName() .. ", ";
            else
                v83 = v82 .. "None, ";
            end;

            local v84 = nil;
            local Mutations = BeeStats.GetMutations(BeeFile);

            if Mutations then
                for i2, v in pairs(Mutations) do
                    v84 = require(game.ReplicatedStorage.BeeStats.BeeMutations).Description(i2, v);
                    break;
                end;
            end;

            v76.Text2.TextScaled = false;
            v76.Text2.Text = v83 .. "Mutation: " .. (v84 or "None");
            v76.Visible = true;
            v76.Text2.TextScaled = not v76.Text2.TextFits;
            v75 = i;
        else
            v75 = i;
        end;
    end;

    if v73 < 4 then
        for i = v73 + 1, 4 do
            u4[i].Visible = false;
            local _ = i;
        end;
    end;

    pcall(function() -- Line: 668
        -- upvalues: u4 (ref), u71 (copy), u72 (copy)
        require(game.ReplicatedStorage.Gui.RoboBearHiveCombos).UpdateBeeOptions(u4, u71, u72);
    end);
    local ActiveChallenge = u72.RoboChallenges.ActiveChallenge;
    local BeeRerollCost = RoboBearChallengeConstants.GetBeeRerollCost(ActiveChallenge.RoundBeeRerolls, ActiveChallenge.Round);
    u15.Text1.Text = "Reroll (Cost: " .. BeeRerollCost .. " Cogs)";
    local v85 = u72.Eggs.Cog or 0;
    u2.MainFrame.CogsTxt.Text = "Cogs: " .. tostring(v85);
    local v86 = BeeRerollCost <= v85;
    local v87 = v86 and 0 or 0.75;
    u15.BackgroundTransparency = v87;
    u15.UIStroke.Transparency = v87;
    u15.AutoButtonColor = BeeRerollCost <= v85;
    u15.Visible = true;
    u3.Visible = true;
    u6.Visible = false;
    u11.Visible = false;
    u13.Visible = false;
    u14.Visible = false;
    u24 = false;
    u1.UpdateActiveBeeIcons();

    if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
        local v88 = {};

        for i = 1, v73 do
            local v89 = u4[i];
            local v90;

            if v89.Visible then
                table.insert(v88, v89);
                v90 = i;
            else
                v90 = i;
            end;
        end;

        if v86 then
            table.insert(v88, u15);
        end;

        setGamepadHighlightContext("RBCBeeSelectGroup", v88);
    end;
end;

function u1.UpdateActiveBeeIcons(p91) -- Line: 741
    -- upvalues: u1 (copy), u30 (ref), u5 (ref), u2 (ref)
    u1.UpdateActiveUpgradeIcons();

    if not u30 then
        return;
    end;

    local u92 = require(game.ReplicatedStorage.ClientStatCache).Get();

    if not u92 then
        return;
    end;

    local u93 = p91 or u92.RoboChallenges.ActiveChallenge;

    if not u93 then
        return;
    end;

    local StatTools = require(game.ReplicatedStorage.StatTools);
    local BeeStats = require(game.ReplicatedStorage.BeeStats);

    for _, child in ipairs(u5:GetChildren()) do
        if child.Name == "BIcon" then
            child:Destroy();
        end;
    end;

    pcall(function() -- Line: 770
        -- upvalues: u5 (ref), u93 (ref), u92 (copy)
        require(game.ReplicatedStorage.Gui.RoboBearHiveCombos).UpdateActivePanel(u5, u93, u92);
    end);
    local ActiveBees = u93.ActiveBees;

    if not ActiveBees then
        return;
    end;

    local v94 = 0;

    for i, v in pairs(ActiveBees) do
        local v95 = i;

        for i2, _ in pairs(v) do
            local BeeFile = StatTools.GetBeeFile(u92, v95, i2);
            local v96 = require(game.ReplicatedStorage.BeeTypes):Get(BeeFile.Type);
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "BIcon";
            local v97 = BeeStats.HasTrait(BeeFile, "Gifted");
            ImageLabel.Image = v96.FaceOutline;
            local v98;

            if v97 then
                v98 = v96.GiftedFaceColor;
            else
                v98 = v96.FaceColor;
            end;

            ImageLabel.ImageColor3 = v98;
            local v99;

            if v97 then
                v99 = v96.GiftedBodyColor;
            else
                v99 = v96.BodyColor;
            end;

            ImageLabel.BackgroundColor3 = v99;
            ImageLabel.Parent = u5;
            v94 = v94 + 1;
        end;
    end;

    u2:FindFirstChild("ActiveBeesTxt", true).Text = "Active Bees (" .. tostring(v94) .. ")";
end;

function u1.ShowUpgradeOptions(p100) -- Line: 814
    -- upvalues: u30 (ref), u28 (ref), u1 (copy), u2 (ref), u6 (ref), u7 (ref), u8 (ref), RoboBearChallengeConstants (copy), u15 (ref), u3 (ref), u11 (ref), u13 (ref), u14 (ref), u24 (ref), setGamepadHighlightContext (copy)
    if not u30 then
        return;
    end;

    local v101 = require(game.ReplicatedStorage.ClientStatCache).Get();

    if not v101 then
        return;
    end;

    local ActiveChallenge = v101.RoboChallenges.ActiveChallenge;

    if not ActiveChallenge then
        return;
    end;

    u28 = time();
    ActiveChallenge.ActiveUpgradeOptions = p100;
    u1.UpdateActiveUpgradeLockIcons();
    u1.UpdateActiveBeeIcons();
    require(game.ReplicatedStorage.StatTools);
    local RBCUpgrades = require(game.ReplicatedStorage.RBCUpgrades);
    require(game.ReplicatedStorage.BeeStats);
    local Buffs = require(game.ReplicatedStorage.Buffs);
    local v102 = #p100;
    local Upgrades = RBCUpgrades.GetUpgrades();
    local v103 = {};

    for _, v in ipairs(ActiveChallenge.ActiveUpgrades) do
        v103[v[1]] = v[2];
    end;

    local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
    local v104 = v101.Eggs.Cog or 0;
    u2.MainFrame.CogsTxt.Text = "Cogs: " .. tostring(v104);
    u6.Visible = true;

    for i = 1, v102 do
        local v105 = p100[i];
        local v106 = u7[i];
        local v107;

        if v105 == "None" then
            v106.Visible = true;
            v106.BackgroundTransparency = 1;
            v107 = i;

            for _, child in ipairs(v106:GetChildren()) do
                if child:IsA("GuiObject") then
                    child.Visible = false;
                end;
            end;

            u8[v107].Visible = false;
        else
            v106.BackgroundTransparency = 0;
            v107 = i;

            for _, child in ipairs(v106:GetChildren()) do
                if child:IsA("GuiObject") then
                    child.Visible = true;
                end;
            end;

            local v108 = v105[1];
            local v109 = v105[2];
            local v110 = Upgrades[v108];
            local math_min_ret = math.min(v110.MaxStacks, (v103[v108] or 0) + 1);
            v106.BackgroundColor3 = BeeTypes.RarityColor(v110.Rarity);
            v106.TextTitle.Text = "<b>[" .. v108 .. "]</b> <font size=\"15\">LVL " .. tostring(math_min_ret) .. " (Max " .. tostring(v110.MaxStacks) .. ")</font>";
            local ModDescArray = Buffs.GetModDescArray(v108, math_min_ret);
            local v111 = "";

            for i2, v in ipairs(ModDescArray) do
                if i2 > 1 then
                    v111 = v111 .. ", ";
                end;

                local v112 = v[1] or "error";

                if not v110.ForcedDesc then
                    v112 = string.gsub(v112, " ", "⠀");
                end;

                v111 = v111 .. "<font color=" .. (v[2] and "\"#ff6040\"" or "\"#5aff5a\"") .. "> " .. v112 .. "</font>";
            end;

            v106.TextBuffs.Text = v111;
            v106.TextCost.Text = "Cost: " .. tostring(v109) .. " Cogs";
            v106.TextCost.TextColor3 = Color3.fromRGB(30, 30, 30);
            v106.TextCost.TextStrokeTransparency = 1;
            v106.FadeOut.Visible = v104 < v109;
            v106.AutoButtonColor = v109 <= v104;
            v106.Visible = true;
            v106.TextBuffs.TextScaled = false;
            v106.TextBuffs.TextScaled = not v106.TextBuffs.TextFits;
            u8[v107].Visible = true;
        end;
    end;

    if v102 < 4 then
        for i = v102 + 1, 4 do
            u7[i].Visible = false;
            u8[i].Visible = false;
            local _ = i;
        end;
    end;

    local UpgradeRerollCost = RoboBearChallengeConstants.GetUpgradeRerollCost(ActiveChallenge.RoundUpgradeRerolls, ActiveChallenge.Round);
    u15.Text1.Text = "Reroll (Cost: " .. UpgradeRerollCost .. " Cogs)";
    local v113 = v104 < UpgradeRerollCost and 0.75 or 0;
    u15.BackgroundTransparency = v113;
    u15.UIStroke.Transparency = v113;
    u15.AutoButtonColor = UpgradeRerollCost <= v104;
    u3.Visible = false;
    u11.Visible = false;
    u13.Visible = false;
    u14.Text1.Text = "START ROUND";
    u14.Visible = true;
    u24 = false;

    if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
        local v114 = {};

        for _, v in ipairs(u7) do
            if v.Visible and v.BackgroundTransparency < 1 then
                table.insert(v114, v);
            end;
        end;

        for _, v in ipairs(u8) do
            if v.Visible then
                table.insert(v114, v);
            end;
        end;

        if u15.Visible and u15.AutoButtonColor then
            table.insert(v114, u15);
        end;

        table.insert(v114, u14);
        setGamepadHighlightContext("RBCUpgradeSelectGroup", v114);
    end;
end;

function u1.UpdateActiveUpgradeLockIcons() -- Line: 1023
    -- upvalues: u30 (ref), RoboBearChallengeConstants (copy), u8 (ref)
    if not u30 then
        return;
    end;

    local v115 = require(game.ReplicatedStorage.ClientStatCache).Get();

    if not v115 then
        return;
    end;

    local ActiveChallenge = v115.RoboChallenges.ActiveChallenge;

    if not ActiveChallenge then
        return;
    end;

    local v116 = ActiveChallenge.ActiveUpgradeOptions or {};

    for i = 1, RoboBearChallengeConstants.MAX_UPGRADE_OPTIONS do
        local v117 = v116[i];
        local v118 = u8[i];
        local v119;

        if v117 then
            v118.ImageTransparency = v117[3] and 0 or 0.85;
            v118.Visible = true;
            v119 = i;
        else
            v118.Visible = false;
            v119 = i;
        end;
    end;
end;

function u1.UpdateActiveUpgradeIcons(p120) -- Line: 1058
    -- upvalues: u30 (ref), u9 (ref), u10 (ref)
    if not u30 then
        return;
    end;

    local v121 = require(game.ReplicatedStorage.ClientStatCache).Get();

    if not v121 then
        return;
    end;

    local v122 = p120 or v121.RoboChallenges.ActiveChallenge;

    if not v122 then
        return;
    end;

    for _, child in ipairs(u9:GetChildren()) do
        if child:IsA("ImageLabel") then
            child:Destroy();
        end;
    end;

    local Buffs = require(game.ReplicatedStorage.Buffs);
    local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
    local Upgrades = require(game.ReplicatedStorage.RBCUpgrades).GetUpgrades();
    local ActiveUpgrades = v122.ActiveUpgrades;
    local v123 = #ActiveUpgrades;

    while v123 > 0 do
        local v124 = ActiveUpgrades[v123];
        local v125 = v124[1];
        local v126 = v124[2];
        local v127 = u10:Clone();
        v127.TitleLbl.Text = v125 .. " (LVL " .. v126 .. ")";
        v127.Parent = u9;
        local v128 = Upgrades[v125];

        if v128 then
            v127.BackgroundColor3 = BeeTypes.RarityColor(v128.Rarity);
        end;

        local ModDescArray = Buffs.GetModDescArray(v125, v126);
        local v129 = "";

        for i, v in ipairs(ModDescArray) do
            if i > 1 then
                v129 = v129 .. "\n";
            end;

            v129 = v129 .. "<font color=" .. (v[2] and "\"#ff6040\"" or "\"#5aff5a\"") .. "> " .. v[1] .. "</font>";
        end;

        v127.DescLbl.Text = v129;
        v127.DescLbl.TextScaled = false;
        v127.DescLbl.TextScaled = not v127.DescLbl.TextFits;
        v123 = v123 - 1;
    end;
end;

function u1.ShowQuestOptions(p130, p131) -- Line: 1131
    -- upvalues: u30 (ref), u29 (ref), u2 (ref), u15 (ref), u1 (copy), RoboBearChallengeConstants (copy), u12 (ref), u11 (ref), u6 (ref), u3 (ref), u14 (ref), u13 (ref), u24 (ref), setGamepadHighlightContext (copy)
    if not u30 then
        return;
    end;

    local v132 = require(game.ReplicatedStorage.ClientStatCache).Get();

    if not v132 then
        return;
    end;

    local ActiveChallenge = v132.RoboChallenges.ActiveChallenge;

    if not ActiveChallenge then
        return;
    end;

    u29 = time();
    u2:FindFirstChild("TitleBar", true):FindFirstChild("Title").Text = "Robo Bear Challenge: Round " .. tostring(ActiveChallenge.Round);

    if ActiveChallenge.QuestRerolls < p131 then
        local math_floor_ret = math.floor(p131 - ActiveChallenge.QuestRerolls + 0.25);
        u15.Text1.Text = "Reroll (" .. math_floor_ret .. " Remaining)";
        u15.Visible = true;
        u15.BackgroundTransparency = 0;
        u15.UIStroke.Transparency = 0;
        u15.AutoButtonColor = true;
    else
        u15.Visible = false;
    end;

    u1.UpdateActiveBeeIcons();
    u1.UpdateActiveUpgradeIcons();
    local Quests = require(game.ReplicatedStorage.Quests);

    for i = 1, RoboBearChallengeConstants.NUM_QUEST_OPTIONS do
        local v133 = p130[i];
        local v134 = u12[i];
        local _ = i;

        for i2, v in ipairs(v133.Tasks) do
            local TaskDescription = Quests.GetTaskDescription(v132, v);
            local v135 = v134:FindFirstChild("TaskLbl" .. i2);

            if not v135 then
                print("no tasklbl " .. i2);
            end;

            v135.Text = "• " .. TaskDescription;
            v135.TextScaled = false;
            v135.Visible = true;
            v135.TextScaled = not v135.TextFits;
        end;

        local v136 = #v133.Tasks;

        while v136 < RoboBearChallengeConstants.MAX_QUEST_TASKS do
            v136 = v136 + 1;
            v134:FindFirstChild("TaskLbl" .. v136).Visible = false;
        end;

        v134.RewardLbl.Text = "Reward: " .. tostring(v133.Reward) .. " Cogs";
    end;

    u2.MainFrame.CogsTxt.Text = "Cogs: " .. tostring(v132.Eggs.Cog or 0);
    u11.Visible = true;
    u6.Visible = false;
    u3.Visible = false;
    u14.Visible = false;
    u13.Visible = false;
    u24 = false;

    if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
        setGamepadHighlightContext("RBCQuestSelectGroup", {
            u12[1],
            u12[2],
            u15,
            u14
        });
    end;
end;

function u1.ShowEndScreen(p137) -- Line: 1232
    -- upvalues: u30 (ref), u1 (copy), RoboBearChallengeConstants (copy), u13 (ref), u2 (ref), u14 (ref), u24 (ref), u11 (ref), u6 (ref), u3 (ref), u15 (ref), setGamepadHighlightContext (copy)
    if not u30 then
        return;
    end;

    if not require(game.ReplicatedStorage.ClientStatCache).Get() then
        return;
    end;

    local RoundsCompleted = p137.RoundsCompleted;
    local TotalCogs = p137.ChallengeData.TotalCogs;
    local Score = p137.Score;

    if p137.CachedChallenge then
        u1.UpdateActiveBeeIcons();
        u1.UpdateActiveUpgradeIcons();
    end;

    local v138 = RoboBearChallengeConstants.MAX_ROUND <= RoundsCompleted and "Victory!" or "Time\'s up! Game Over";
    u13:FindFirstChild("PromptDescription").Text = v138;
    u2:FindFirstChild("TitleBar", true):FindFirstChild("Title").Text = "Robo Bear Challenge";
    local v139 = "Rounds Completed: " .. RoundsCompleted;

    if p137.HighRound then
        v139 = v139 .. " (New Record!)";
    end;

    local v140 = v139 .. "\nTotal Cogs: " .. TotalCogs;

    if p137.HighCogs then
        v140 = v140 .. " (New Record!)";
    end;

    local v141 = v140 .. "\nFinal Score: " .. require(game.ReplicatedStorage.NumberCommas)(Score);

    if p137.HighScore then
        v141 = v141 .. " (New Record!)";
    end;

    local InfoLbl = u13:FindFirstChild("InfoLbl");
    InfoLbl.TextScaled = false;
    InfoLbl.Text = v141;
    InfoLbl.TextScaled = not InfoLbl.TextFits;
    u14.Text1.Text = "CLAIM REWARDS!";
    local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
    local RewardFrame = u13:FindFirstChild("RewardFrame");
    local RewardSlot1 = RewardFrame:FindFirstChild("RewardSlot1");
    local Rewards = p137.Rewards;
    local v142 = Rewards[#Rewards];
    table.remove(Rewards, #Rewards);
    local Amount = v142.Amount;
    u13:FindFirstChild("HoneyLbl").Text = "x" .. NumberCommas(Amount);
    local v143 = #Rewards < 6 and 80 or 70;
    RewardFrame:FindFirstChild("UIGridLayout").CellSize = UDim2.new(0, v143, 0, v143);
    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

    for i = 1, 7 do
        local v144 = Rewards[i];
        local v145 = "RewardSlot" .. i;
        local u146 = RewardFrame:FindFirstChild(v145);

        if v144 then
            if not u146 then
                u146 = RewardSlot1:Clone();
                u146.Name = v145;
                u146.Parent = RewardFrame;
                u146.Visible = true;
            end;

            local v147 = v144.Amount or 1;

            if v147 == 1 then
                u146.CountLbl.Visible = false;
            else
                u146.CountLbl.Text = "x" .. NumberCommas(v147);
                u146.CountLbl.Visible = true;
            end;

            local v148 = ItemPackages.Icon(v144);

            if not v148 then
                warn("no item icon img for reward: ", v144);
            end;

            u146.Image = v148;
            u146.UIScale.Scale = 0.01;
            u146.CountLbl.UIScale.Scale = 0.01;
            task.spawn(function() -- Line: 1354
                -- upvalues: i (copy), u13 (ref), u146 (ref)
                task.wait((i - 1) * 0.15);

                if u13.Visible and (u146 and u146.Visible) then
                    require(game.ReplicatedStorage.NumberTween).new({
                        Start = 0.1,
                        Goal = 1,
                        Dur = 1,
                        EasingStyle = Enum.EasingStyle.Elastic,
                        EasingDir = Enum.EasingDirection.Out,

                        OnUpdate = function(p149) -- Line: 1364, Name: OnUpdate
                            -- upvalues: u13 (ref), u146 (ref)
                            if u13.Visible and (u146 and u146.Visible) then
                                u146.UIScale.Scale = p149;
                                u146.CountLbl.UIScale.Scale = p149;
                            end;
                        end
                    }):Play();
                end;
            end);
        elseif i > 1 then
            if u146 then
                u146:Destroy();
            end;
        else
            u146.Visible = false;
        end;

        local _ = i;
    end;

    u24 = true;
    u14.Visible = true;
    u11.Visible = false;
    u6.Visible = false;
    u3.Visible = false;
    u15.Visible = false;
    u13.Visible = true;

    if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
        setGamepadHighlightContext("RBCEndScreenGroup", { u14 });
    end;
end;

function u1.InitInfoBox(p150) -- Line: 1416
    -- upvalues: u30 (ref), u19 (ref), u17 (ref), ROUND_DURATION (copy), u18 (ref), u20 (ref), u1 (copy)
    if not u30 then
        return;
    end;

    local v151 = p150 - game.Workspace.ServerTime.Value;
    local v152 = time();
    local v153 = require(game.ReplicatedStorage.ClientStatCache).Get();

    if not v153 then
        return;
    end;

    local ActiveChallenge = v153.RoboChallenges.ActiveChallenge;

    if not ActiveChallenge then
        return;
    end;

    if not (ActiveChallenge.ActiveQuest and ActiveChallenge.ActiveQuest.Tasks) then
        return;
    end;

    u19 = false;
    local MainFrame = u17.MainFrame;
    local TimeString = require(game.ReplicatedStorage.TimeString);
    MainFrame.TimeLabel.Text = "TIME:" .. TimeString(ROUND_DURATION);
    MainFrame.RoundLabel.Text = "ROUND:" .. tostring(ActiveChallenge.Round);
    MainFrame.CogsLabel.Text = "COGS:" .. tostring(v153.Eggs.Cog or 0);
    local Quests = require(game.ReplicatedStorage.Quests);
    local Tasks = ActiveChallenge.ActiveQuest.Tasks;
    Quests:GetProgression(Tasks, v153);

    for i, v in ipairs(Tasks) do
        local v154 = MainFrame.TaskFrame:FindFirstChild("ProgressBar" .. i);
        v154.TextLabel.Text = Quests.GetTaskDescription(v153, v);
        v154.TextLabel.TextScaled = false;
        v154.FillBar.Size = UDim2.new(0, 0, 1, 0);
        v154.Visible = true;
    end;

    local v155 = #Tasks;

    while v155 < 3 do
        v155 = v155 + 1;
        MainFrame.TaskFrame:FindFirstChild("ProgressBar" .. v155).Visible = false;
    end;

    local Color3_fromRGB_ret = Color3.fromRGB(184, 45, 35);
    local Color3_fromRGB_ret2 = Color3.fromRGB(230, 66, 44);
    MainFrame.EndRoundButton.BackgroundColor3 = Color3_fromRGB_ret2;
    MainFrame.EndRoundButton.UIStroke.Color = Color3_fromRGB_ret;
    MainFrame.EndRoundButton.Text1.Text = "QUIT";
    u17.Visible = true;
    local UDim2_new_ret = UDim2.new(0, 0, u18.Y.Scale, 0);

    if not require(game.ReplicatedStorage.Gui.PopupStack).ShowBox(u17, {
        Leftmost = true
    }) then
        u17:TweenPosition(UDim2_new_ret, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true);
    end;

    local u156 = v152 + ROUND_DURATION - v151;
    local u157 = 0;
    u20 = game:GetService("RunService").RenderStepped:Connect(function(p158) -- Line: 1501
        -- upvalues: u17 (ref), u157 (ref), u1 (ref), u156 (copy), MainFrame (copy), TimeString (copy)
        local Cog = u17.Cog;
        Cog.Rotation = Cog.Rotation + 20 * p158;
        u157 = u157 + p158;

        if u157 < 1 then
            return;
        end;

        u1.ClosePromptBox();
        local v159 = u156 - time();
        local math_ceil_ret = math.ceil(v159);
        local math_max_ret = math.max(0, math_ceil_ret);
        MainFrame.TimeLabel.Text = "TIME:" .. TimeString(math_max_ret);
    end);
end;

function u1.UpdateInfoBox() -- Line: 1526
    -- upvalues: u30 (ref), u17 (ref), u19 (ref)
    if not u30 then
        return;
    end;

    local v160 = require(game.ReplicatedStorage.ClientStatCache).Get();

    if not v160 then
        return;
    end;

    if not v160.RoboChallenges then
        return;
    end;

    local ActiveChallenge = v160.RoboChallenges.ActiveChallenge;

    if not ActiveChallenge then
        return;
    end;

    if not u17.Visible then
        return;
    end;

    local MainFrame = u17.MainFrame;
    local Quests = require(game.ReplicatedStorage.Quests);

    if not (ActiveChallenge.ActiveQuest and ActiveChallenge.ActiveQuest.Tasks) then
        return;
    end;

    local Tasks = ActiveChallenge.ActiveQuest.Tasks;
    local Progression = Quests:GetProgression(Tasks, v160);
    local v161 = true;

    for i, _ in ipairs(Tasks) do
        local v162 = MainFrame.TaskFrame:FindFirstChild("ProgressBar" .. i);
        local v163 = Progression[i];

        if v162.FillBar.Size.X.Scale < 1 then
            v162.FillBar.Size = UDim2.new(v163[1], 0, 1, 0);

            if v163[1] >= 1 then
                v162.TextLabel.TextScaled = false;
                v162.TextLabel.Text = v162.TextLabel.Text .. "\nComplete!";
                v162.TextLabel.TextScaled = not v162.TextLabel.TextFits;
            else
                v161 = false;
            end;
        end;
    end;

    if v161 then
        u19 = true;
        local Color3_fromRGB_ret = Color3.fromRGB(119, 225, 62);
        local Color3_fromRGB_ret2 = Color3.fromRGB(98, 175, 62);
        MainFrame.EndRoundButton.BackgroundColor3 = Color3_fromRGB_ret;
        MainFrame.EndRoundButton.UIStroke.Color = Color3_fromRGB_ret2;
        MainFrame.EndRoundButton.Text1.Text = "FINISH";
    end;
end;

function u1.CloseInfoBox() -- Line: 1606
    -- upvalues: u30 (ref), u20 (ref), u17 (ref), u18 (ref)
    if not u30 then
        return;
    end;

    if u20 then
        u20:Disconnect();
        u20 = nil;
    end;

    if require(game.ReplicatedStorage.Gui.PopupStack).HideBox(u17) then
        return;
    end;

    u17:TweenPosition(u18, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function() -- Line: 1616
        -- upvalues: u17 (ref)
        u17.Visible = false;
    end);
end;

return u1;