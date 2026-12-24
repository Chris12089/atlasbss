-- Decompiled with Potassium's decompiler.

local u1 = {};
local BeeStats = require(game.ReplicatedStorage.BeeStats);
local TweenService = game:GetService("TweenService");
local MouseoverBox = require(game.ReplicatedStorage.Gui.MouseoverBox);
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
local u2 = {};
local u3 = "";

local function callExtra(p4, u5, ...) -- Line: 29
    -- upvalues: u2 (copy)
    local u6 = game.ReplicatedStorage.Gui:FindFirstChild(p4);

    if not u6 then
        return;
    end;

    local table_pack_ret = table.pack(...);
    local success, result = pcall(function() -- Line: 36
        -- upvalues: u6 (copy), u5 (copy), table_pack_ret (copy)
        local v7 = require(u6);

        if v7[u5] then
            v7[u5](table.unpack(table_pack_ret, 1, table_pack_ret.n));
        end;
    end);

    if not success then
        local v8 = "BeeInspector: " .. p4 .. "." .. u5 .. " failed: " .. tostring(result);

        if not u2[v8] then
            u2[v8] = true;
            warn(v8);
        end;
    end;
end;

local u9 = nil;
local u10 = nil;
local u11 = false;
local u12 = nil;
local u13 = 0;
local u14 = nil;
local u15 = nil;
local u16 = -1000;
local u17 = 1;
local u18 = false;
local u19 = nil;

local function getActiveBeeStats() -- Line: 74
    -- upvalues: u14 (ref), u15 (ref), u1 (copy)
    if u14 and u15 then
        return u1.GetBeeStats(u14, u15, false);
    end;

    return nil;
end;

local function getActiveBeequip() -- Line: 83
    -- upvalues: u14 (ref), u15 (ref), u1 (copy), BeeStats (copy)
    local v20;

    if u14 and u15 then
        v20 = u1.GetBeeStats(u14, u15, false);
    else
        v20 = nil;
    end;

    if v20 then
        return BeeStats.GetBeequip(v20);
    end;

    return nil;
end;

function u1.GetTargetCellModel() -- Line: 93
    local Mouse = game:GetService("Players").LocalPlayer:GetMouse();

    if Mouse ~= nil then
        Mouse.TargetFilter = game.Workspace:WaitForChild("Bees");
        local Target = Mouse.Target;

        return require(game.ReplicatedStorage.HoneycombTools).PartToCellModel(Target) or nil;
    end;
end;

function u1.GetBeeStats(p21, p22, p23) -- Line: 120
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    local v24 = { "Honeycomb", "x" .. p21, "y" .. p22 };

    if p23 then
        return ClientStatCache:Update(v24);
    end;

    return ClientStatCache:Get(v24);
end;

function u1.CellModelToStats(p25, p26) -- Line: 138
    -- upvalues: u1 (copy)
    if p25.CellType.Value == "Empty" then
        return nil;
    end;

    return u1.GetBeeStats(p25.CellX.Value, p25.CellY.Value, p26);
end;

local u27 = {};
local u28 = false;

local function cancelMutationAnimation() -- Line: 159
    -- upvalues: u27 (ref)
    if u27 then
        for _, v in ipairs(u27) do
            v:Cancel();
            v:Destroy();
        end;

        u27 = {};
    end;
end;

local function animateMutation(p29) -- Line: 171
    -- upvalues: u28 (ref), u27 (ref)
    if u28 then
        return;
    end;

    u28 = true;
    local TweenService2 = game:GetService("TweenService");
    local v30 = {};
    local UDim2_new_ret = UDim2.new(0.25, 0, 0.354, 0);
    local UDim2_new_ret2 = UDim2.new(-0.203, 0, 0.354, 0);
    p29.Position = UDim2_new_ret;
    local v31 = TweenService2:Create(p29, TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false), {
        Position = UDim2_new_ret2
    });
    table.insert(v30, v31);
    p29.Rotation = -5;
    local v32 = TweenService2:Create(p29, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Rotation = 5
    });
    table.insert(v30, v32);

    for _, v in ipairs(v30) do
        v:Play();
        table.insert(u27, v);
    end;
end;

local u33 = {};
local u34 = false;

local function cancelBeequipAnimation() -- Line: 222
    -- upvalues: u33 (ref)
    if u33 then
        for _, v in ipairs(u33) do
            v:Cancel();
            v:Destroy();
        end;

        u33 = {};
    end;
end;

local function animateBeequip(p35) -- Line: 234
    -- upvalues: u34 (ref), cancelBeequipAnimation (copy), u33 (ref)
    if u34 then
        return;
    end;

    u34 = true;
    cancelBeequipAnimation();
    u33 = {};
    local TweenService2 = game:GetService("TweenService");
    local UDim2_new_ret = UDim2.new(-0.15, 0, 0.559, 0);
    local UDim2_new_ret2 = UDim2.new(-0.45, 0, 0.559, 0);
    p35.Position = UDim2_new_ret;
    local v36 = TweenService2:Create(p35, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {
        Position = UDim2_new_ret2
    });
    v36:Play();
    table.insert(u33, v36);
    local UDim2_new_ret3 = UDim2.new(0.578, 0, 0.621, 0);
    local v37 = UDim2_new_ret3:Lerp(UDim2.new(0, 0, 0, 0), 0.05);
    p35.BeequipIcon.Size = UDim2_new_ret3;
    local TweenInfo_new_ret = TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true);
    local v38 = TweenService2:Create(p35.BeequipIcon, TweenInfo_new_ret, {
        Size = v37
    });
    v38:Play();
    table.insert(u33, v38);
end;

function u1.UpdateStatBox(p39) -- Line: 309
    -- upvalues: u9 (ref), u1 (copy), callExtra (copy), u14 (ref), u15 (ref), animateMutation (copy), cancelMutationAnimation (copy), u28 (ref), BeeStats (copy), NumberCommas (copy), u3 (ref), u34 (ref), u19 (ref), cancelBeequipAnimation (copy), MouseoverBox (copy), animateBeequip (copy)
    if not u9 then
        return;
    end;

    if not p39 then
        u1.Close();

        return;
    end;

    callExtra("BeeInspectorItems", "Update", p39, u14, u15);

    if p39.Mutas then
        local BeeMutations = require(game.ReplicatedStorage.BeeStats.BeeMutations);

        for i, v in pairs(p39.Mutas) do
            local v40 = BeeMutations.Description(i, v);
            u9.MutationFrame.MutationLabel.Text = v40;
            u9.MutationFrame.Visible = true;
            animateMutation(u9.MutationFrame);
            break;
        end;
    else
        cancelMutationAnimation();
        u9.MutationFrame.Visible = false;
        u28 = false;
    end;

    u9.Action.Text = p39.Type .. " Bee (Lvl " .. p39.Lvl .. ")";
    local DescBackground = u9.DescBackground;
    local v41 = require(game.ReplicatedStorage.BeeTypes):Get(p39.Type);

    if BeeStats.HasTrait(p39, "Gifted") then
        u9.Thumbnail.Image = v41.GiftedThumbnail;
    else
        u9.Thumbnail.Image = v41.Thumbnail;
    end;

    local ColorAndRarity = DescBackground:FindFirstChild("ColorAndRarity");
    ColorAndRarity.BackgroundColor3 = v41.ColorType3;
    ColorAndRarity.BorderColor3 = v41.ColorType3:lerp(Color3.new(), 0.5);
    ColorAndRarity.TextColor3 = v41.RarityColor3;
    local Rarity = v41.Rarity;

    if v41.ColorType == "None" then
        ColorAndRarity.BackgroundColor3 = v41.ColorType3:lerp(Color3.new(), 0.2);
    else
        Rarity = v41.ColorType .. " " .. Rarity;
    end;

    ColorAndRarity.Text = Rarity;
    callExtra("BeeInspectorRarity", "Update", ColorAndRarity, v41.Rarity, p39.Type);
    local LevelBondReqs = BeeStats.LevelBondReqs;
    local v42 = #LevelBondReqs;
    local v43 = tonumber(p39.Lvl) or 1;
    local math_floor_ret = math.floor(v43);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, v42);
    local v44 = tonumber(p39.Bond) or 0;
    local math_max_ret = math.max(0, v44);

    local function bondNumber(p45) -- Line: 460
        -- upvalues: NumberCommas (ref)
        if p45 >= 1000000 then
            return require(game.ReplicatedStorage.Utils.MoneyLib).ToString(p45);
        end;

        return NumberCommas(p45);
    end;

    local BondBar = DescBackground.BondBar;
    local v46;

    if math_clamp_ret < v42 then
        local v47 = LevelBondReqs[math_clamp_ret];
        local v48 = math_max_ret < v47 and 0 or v47;
        local v49 = math_max_ret - v48;
        local v50 = LevelBondReqs[math_clamp_ret + 1] - v48;
        BondBar.FillBar.Size = UDim2.new(math.clamp(v49 / v50, 0, 1), 0, 1, 0);
        local v51;

        if v49 >= 1000000 then
            v51 = require(game.ReplicatedStorage.Utils.MoneyLib).ToString(v49);
        else
            v51 = NumberCommas(v49);
        end;

        local v52;

        if v50 >= 1000000 then
            v52 = require(game.ReplicatedStorage.Utils.MoneyLib).ToString(v50);
        else
            v52 = NumberCommas(v50);
        end;

        v46 = v51 .. " / " .. v52;
        u3 = NumberCommas(v49) .. " / " .. NumberCommas(v50);
    else
        BondBar.FillBar.Size = UDim2.new(1, 0, 1, 0);
        local v53;

        if math_max_ret >= 1000000 then
            v53 = require(game.ReplicatedStorage.Utils.MoneyLib).ToString(math_max_ret);
        else
            v53 = NumberCommas(math_max_ret);
        end;

        v46 = "Total: " .. v53 .. " (Max Lvl)";
        u3 = "Total: " .. NumberCommas(math_max_ret) .. " (Max Lvl)";
    end;

    BondBar.TextLabel.Text = v46;

    if u3 == v46 then
        u3 = "";
    end;

    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    ClientStatCache:Update("Modifiers");
    local v54 = ClientStatCache:Get();
    local Movespeed = BeeStats.GetMovespeed(p39, v54);
    local GatherAmounts, v55 = BeeStats.GetGatherAmounts(p39, v54, nil, true);
    local ConversionRate = BeeStats.GetConversionRate(p39, v54);
    local ConversionSpeed = BeeStats.GetConversionSpeed(p39, v54);
    DescBackground.MovespeedLabel.Text = math.floor(Movespeed * 100 + 0.5) / 100;
    DescBackground.GatherLabel.Text = NumberCommas((math.floor(GatherAmounts.White * v55.White + 0.5))) .. " in " .. v41.GatherTime .. " Seconds";
    DescBackground.ConvertLabel.Text = NumberCommas(ConversionRate) .. " in " .. ConversionSpeed .. " Seconds";
    local MaxEnergy = BeeStats.GetMaxEnergy(p39, v54);
    local Energy = p39.Energy;
    local v56 = MaxEnergy > 100000 and 1 or math.clamp(Energy / MaxEnergy, 0, 1);
    local EnergyBar = DescBackground.EnergyBar;
    EnergyBar.FillBar.Size = UDim2.new(v56, 0, 1, 0);

    if MaxEnergy > 100000 then
        EnergyBar.TextLabel.Text = "Unlimited";
    else
        EnergyBar.TextLabel.Text = Energy .. " / " .. MaxEnergy;
    end;

    local Attack = BeeStats.GetAttack(p39, v54);
    local DecimalShorten = require(game.ReplicatedStorage.Utils.DecimalShorten);
    DescBackground.AttackLabel.Text = DecimalShorten(Attack);
    local BeequipsFrame = u9.BeequipsFrame;
    local Beequip = BeeStats.GetBeequip(p39);

    if Beequip then
        local TypeDef = Beequip:GetTypeDef();
        BeequipsFrame.BeequipIcon.Image = TypeDef.Icon;
        BeequipsFrame.Visible = true;

        if not u34 then
            u19 = MouseoverBox.Register(BeequipsFrame.BeequipIcon, function() -- Line: 602
                -- upvalues: u14 (ref), u15 (ref), u1 (ref), BeeStats (ref)
                local v57;

                if u14 and u15 then
                    v57 = u1.GetBeeStats(u14, u15, false);
                else
                    v57 = nil;
                end;

                local v58;

                if v57 then
                    v58 = BeeStats.GetBeequip(v57);
                else
                    v58 = nil;
                end;

                if v58 then
                    return "  " .. v58:GetDisplayName();
                end;

                return nil;
            end);
        end;

        animateBeequip(BeequipsFrame);
    else
        BeequipsFrame.Visible = false;

        if u34 then
            u34 = false;

            if u19 then
                for _, v in ipairs(u19) do
                    v:Disconnect();
                end;

                u19 = nil;
            end;

            cancelBeequipAnimation();
        end;
    end;

    if p39.Type ~= "Digital" then
        u9.DriveFrame.Visible = false;

        return;
    end;

    local v59 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v60 = nil;
    local v61 = nil;
    local DigitalBeeConstants = require(game.ReplicatedStorage.DigitalBeeConstants);

    if v59 then
        local DBDrives = v59.MiscInfo.DBDrives;

        if DBDrives then
            v60 = DBDrives.Recent;
            v61 = {
                RedDrive = DBDrives.Counts[DigitalBeeConstants.DRIVE_COUNT_INDICES.RedDrive],
                BlueDrive = DBDrives.Counts[DigitalBeeConstants.DRIVE_COUNT_INDICES.BlueDrive],
                WhiteDrive = DBDrives.Counts[DigitalBeeConstants.DRIVE_COUNT_INDICES.WhiteDrive],
                GlitchedDrive = DBDrives.Counts[DigitalBeeConstants.DRIVE_COUNT_INDICES.GlitchedDrive]
            };
        end;
    end;

    local DriveFrame = u9.DriveFrame;

    for i, v in pairs(v61 or {
        RedDrive = 0,
        BlueDrive = 0,
        WhiteDrive = 0,
        GlitchedDrive = 0
    }) do
        local v62 = DriveFrame:FindFirstChild(i);
        v62.CountLbl.Text = "x" .. math.min(v, 500);
        v62.BackgroundTransparency = i == v60 and 0 or 1;
    end;

    u9.DriveFrame.Visible = true;
end;

function u1.GetActiveSlot() -- Line: 663
    -- upvalues: u14 (ref), u15 (ref)
    return u14, u15;
end;

function u1.UpdateStatBoxToActiveSlot() -- Line: 673
    -- upvalues: u14 (ref), u15 (ref), u1 (copy)
    if not (u14 and u15) then
        return;
    end;

    local BeeStats2 = u1.GetBeeStats(u14, u15, true);

    if BeeStats2 then
        u1.UpdateStatBox(BeeStats2);
    end;
end;

function u1.MonitorBeeInSlot(p63, p64) -- Line: 688
    -- upvalues: u14 (ref), u15 (ref), u13 (ref), u18 (ref), u16 (ref), u17 (ref), u1 (copy)
    if u14 == p63 and u15 == p64 then
        return;
    end;

    local u65 = u13 + 1;
    u13 = u65;
    u14 = p63;
    u15 = p64;

    local function infoupdate() -- Line: 702
        -- upvalues: u18 (ref), u16 (ref), u17 (ref), u1 (ref), u14 (ref), u15 (ref)
        if not u18 and tick() - u16 > 20 then
            u18 = true;
            task.spawn(function() -- Line: 706
                -- upvalues: u17 (ref), u16 (ref), u18 (ref)
                task.wait();
                u17 = require(game.ReplicatedStorage.Events).ClientCall("RetrieveCachedPlayerStat", "MaxBeeEnergy");
                u16 = tick();

                if not u17 then
                    u17 = 1;
                end;

                u18 = false;
            end);
        end;

        local BeeStats2 = u1.GetBeeStats(u14, u15, true);
        u1.UpdateStatBox(BeeStats2);
    end;

    infoupdate();
    task.spawn(function() -- Line: 726
        -- upvalues: u65 (copy), u13 (ref), infoupdate (copy)
        task.wait();

        while u65 == u13 do
            infoupdate();
            task.wait(0.25);
        end;
    end);
end;

function u1.Open() -- Line: 738
    -- upvalues: u11 (ref), u9 (ref), callExtra (copy), u12 (ref), TweenService (copy), u10 (ref), u1 (copy)
    if u11 then
        return;
    end;

    u11 = true;
    u9.Visible = true;
    callExtra("BeeInspectorItems", "BoxOpened");
    callExtra("BeeInspectorRarity", "BoxOpened");

    if u12 then
        u12:Pause();
        u12:Destroy();
    end;

    u12 = TweenService:Create(u9, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = u10
    });
    u12:Play();

    if game:GetService("UserInputService").GamepadEnabled then
        game:GetService("ContextActionService"):BindAction("BeeStatsBoxGamepadButtonClose", function(p66, p67, p68) -- Line: 764
            -- upvalues: u11 (ref), u1 (ref)
            if p67 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            if not u11 then
                return Enum.ContextActionResult.Pass;
            end;

            u1.Close();
        end, false, Enum.KeyCode.ButtonB);
    end;
end;

function u1.Close() -- Line: 774
    -- upvalues: u13 (ref), u15 (ref), u14 (ref), u9 (ref), cancelMutationAnimation (copy), u28 (ref), cancelBeequipAnimation (copy), u34 (ref), callExtra (copy), u11 (ref), u12 (ref), TweenService (copy)
    u13 = u13 + 1;
    u15 = nil;
    u14 = nil;
    u9.MutationFrame.Visible = false;
    cancelMutationAnimation();
    u28 = false;
    u9.BeequipsFrame.Visible = false;
    cancelBeequipAnimation();
    u34 = false;
    u9.DriveFrame.Visible = false;
    callExtra("BeeInspectorItems", "BoxClosed");
    callExtra("BeeInspectorRarity", "BoxClosed");
    u11 = false;

    if u12 then
        u12:Pause();
        u12:Destroy();
    end;

    u12 = TweenService:Create(u9, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 0, 0, 0)
    });
    u12.Completed:Connect(function(p69) -- Line: 819
        -- upvalues: u9 (ref)
        u9.Visible = false;
    end);
    u12:Play();

    if game:GetService("UserInputService").GamepadEnabled then
        game:GetService("ContextActionService"):UnbindAction("BeeStatsBoxGamepadButtonClose");
    end;
end;

function u1.Init(p70) -- Line: 858
    -- upvalues: u9 (ref), u10 (ref), callExtra (copy), MouseoverBox (copy), u3 (ref), u14 (ref), u15 (ref), u1 (copy), BeeStats (copy)
    u9 = p70:WaitForChild("BeeStats");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(u9);
    u10 = u9.Size;
    u9:TweenSize(UDim2.new(0, 0, 0, 0), "Out", "Quint", 0, true, function(p71) -- Line: 868
    end);
    u9.DriveFrame.Visible = false;
    callExtra("BeeInspectorItems", "Init", u9, u10);
    callExtra("BeeHoverBox", "Init");
    callExtra("BeeInspectorRarity", "Init", u9);
    MouseoverBox.Register(u9.DescBackground.BondBar, function() -- Line: 881
        -- upvalues: u3 (ref)
        return u3;
    end);
    u9.BeequipsFrame.BeequipIcon.MouseButton1Click:Connect(function() -- Line: 886
        -- upvalues: u14 (ref), u15 (ref), u1 (ref), BeeStats (ref)
        if not (u14 and u15) then
            return;
        end;

        local BeeStats2 = u1.GetBeeStats(u14, u15, false);

        if not BeeStats2 then
            return;
        end;

        local Beequip = BeeStats.GetBeequip(BeeStats2);

        if not Beequip then
            return;
        end;

        local v72 = require(game.ReplicatedStorage.ClientStatCache):Get();

        if not v72 then
            return;
        end;

        require(game.ReplicatedStorage.Beequips).SearchForCaseEntry(v72, Beequip);
        local ByName = require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager).GetByName("Beequip Case");

        if not ByName then
            warn(" there is no Beequip Menu Manager ");
        end;

        local Menu = ByName.Menu;

        if not Menu then
            warn(" there is no bqMenu ");
        end;

        local BeequipInspector = ByName.BeequipInspector;

        if not BeequipInspector then
            warn(" there is no bqInspector ");
        end;

        BeequipInspector:SetBeequipFile(Beequip);
        local Singleton = require(game.ReplicatedStorage.Gui.EggMenu).GetSingleton();

        if Singleton then
            Singleton.Open();
        end;

        Menu.Open();
        BeequipInspector:Toggle();
    end);
    u1.Close();
    u9.CloseOverlay.MouseButton1Click:connect(function() -- Line: 960
        -- upvalues: u1 (ref)
        u1.Close();
    end);
    u9.CloseButton.MouseButton1Click:connect(function() -- Line: 968
        -- upvalues: u1 (ref)
        u1.Close();
    end);
    local Mouse = game.Players.LocalPlayer:GetMouse();
    local u73 = false;
    Mouse.Button1Down:connect(function() -- Line: 981
        -- upvalues: u73 (ref), u1 (ref)
        local success, result = pcall(function() -- Line: 985
            return require(game.ReplicatedStorage.Gui.SlotSwapperGui).IsSelecting();
        end);

        if success and result then
            return;
        end;

        if u73 then
            return;
        end;

        u73 = true;
        local TargetCellModel = u1.GetTargetCellModel();

        if TargetCellModel then
            local Value = TargetCellModel.CellX.Value;
            local Value2 = TargetCellModel.CellY.Value;

            if u1.GetBeeStats(Value, Value2, true) then
                u1.Open();
                u1.MonitorBeeInSlot(Value, Value2);
            end;
        end;

        task.wait(0.1);
        u73 = false;
    end);
end;

return u1;