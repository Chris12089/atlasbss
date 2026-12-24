-- Decompiled with Potassium's decompiler.

local u1 = {};
local AutoJellyTools = require(game.ReplicatedStorage.AutoJellyTools);
local u2 = nil;
local u3 = {};
local u4 = nil;
local u5 = false;
local u6 = nil;
local u7 = nil;
local u8 = nil;

local function getSettings() -- Line: 39
    -- upvalues: AutoJellyTools (copy)
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);

    return AutoJellyTools.GetSettings(ClientStatCache:Get());
end;

local function setSetting(p9, p10) -- Line: 44
    require(game.ReplicatedStorage.ClientStatTools).SetSetting(p9, p10);
end;

local function stopRarityText(p11) -- Line: 54
    -- upvalues: AutoJellyTools (copy)
    local RollableRarities = AutoJellyTools.GetRollableRarities();

    if p11 == RollableRarities[#RollableRarities] then
        return p11;
    end;

    return p11 .. "+";
end;

local function redraw() -- Line: 63
    -- upvalues: u2 (ref), AutoJellyTools (copy), u3 (copy)
    if not u2 then
        return;
    end;

    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    local Settings = AutoJellyTools.GetSettings(ClientStatCache:Get());

    for i, v in pairs(u3) do
        if i == Settings.BeeType then
            v.Highlight.Transparency = 0;
        else
            v.Highlight.Transparency = 1;
        end;
    end;

    u2.StopHigherRow.CheckBox.CheckMark.Visible = Settings.StopForHigher;
    local StopRarityButton = u2.StopHigherRow.StopRarityButton;

    if Settings.StopForHigher and Settings.StopRarity then
        local StopRarity = Settings.StopRarity;
        local RollableRarities = AutoJellyTools.GetRollableRarities();

        if StopRarity ~= RollableRarities[#RollableRarities] then
            StopRarity = StopRarity .. "+";
        end;

        StopRarityButton.Text = StopRarity .. " ▼";
        StopRarityButton.Visible = true;
    else
        StopRarityButton.Visible = false;
        u2.StopRarityList.Visible = false;
    end;

    if Settings.BeeType then
        u2.SelectedLabel.Text = "Rolling until: " .. Settings.BeeType .. " Bee";
        u2.OffButton.BackgroundTransparency = 0;
        u2.OffButton.TextTransparency = 0;
        u2.OffButton.AutoButtonColor = true;

        return;
    end;

    u2.SelectedLabel.Text = "Off. Choose a bee to roll for.";
    u2.OffButton.BackgroundTransparency = 0.6;
    u2.OffButton.TextTransparency = 0.6;
    u2.OffButton.AutoButtonColor = false;
end;

local function changed() -- Line: 105
    -- upvalues: u2 (ref), redraw (copy), u4 (ref)
    if u2 then
        u2.StopRarityList.Visible = false;
    end;

    redraw();

    if u4 then
        u4();
    end;
end;

function u1.SelectBeeType(p12) -- Line: 119
    -- upvalues: AutoJellyTools (copy), u2 (ref), redraw (copy), u4 (ref)
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    local Settings = AutoJellyTools.GetSettings(ClientStatCache:Get());

    if p12 then
        if not AutoJellyTools.IsTargetableBeeType(p12) then
            return;
        end;

        if p12 == Settings.BeeType then
            return;
        end;

        local BEE_TYPE_SETTING = AutoJellyTools.BEE_TYPE_SETTING;
        require(game.ReplicatedStorage.ClientStatTools).SetSetting(BEE_TYPE_SETTING, p12);
        local v13 = require(game.ReplicatedStorage.ClientStatCache):Get();

        if v13 and (v13.Settings and v13.Settings[AutoJellyTools.STOP_RARITY_SETTING]) then
            local STOP_RARITY_SETTING = AutoJellyTools.STOP_RARITY_SETTING;
            require(game.ReplicatedStorage.ClientStatTools).SetSetting(STOP_RARITY_SETTING, false);
        end;

        if Settings.Legendary then
            require(game.ReplicatedStorage.ClientStatTools).SetSetting("RollToLegendary", false);
        end;

        if Settings.Mythic then
            require(game.ReplicatedStorage.ClientStatTools).SetSetting("RollToMythic", false);
        end;
    else
        if not Settings.BeeType then
            return;
        end;

        local BEE_TYPE_SETTING = AutoJellyTools.BEE_TYPE_SETTING;
        require(game.ReplicatedStorage.ClientStatTools).SetSetting(BEE_TYPE_SETTING, false);
    end;

    if u2 then
        u2.StopRarityList.Visible = false;
    end;

    redraw();

    if u4 then
        u4();
    end;
end;

function u1.SetStopForHigher(p14) -- Line: 155
    -- upvalues: AutoJellyTools (copy), u2 (ref), redraw (copy), u4 (ref)
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);

    if AutoJellyTools.GetSettings(ClientStatCache:Get()).StopForHigher == p14 then
        return;
    end;

    local IGNORE_HIGHER_SETTING = AutoJellyTools.IGNORE_HIGHER_SETTING;
    require(game.ReplicatedStorage.ClientStatTools).SetSetting(IGNORE_HIGHER_SETTING, not p14);

    if u2 then
        u2.StopRarityList.Visible = false;
    end;

    redraw();

    if u4 then
        u4();
    end;
end;

function u1.SetStopRarity(p15) -- Line: 169
    -- upvalues: AutoJellyTools (copy), u2 (ref), redraw (copy), u4 (ref)
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    local Settings = AutoJellyTools.GetSettings(ClientStatCache:Get());

    if not Settings.BeeType then
        return;
    end;

    if not table.find(AutoJellyTools.GetHigherRarities(Settings.BeeType), p15) then
        return;
    end;

    if Settings.StopRarity ~= p15 then
        local STOP_RARITY_SETTING = AutoJellyTools.STOP_RARITY_SETTING;
        require(game.ReplicatedStorage.ClientStatTools).SetSetting(STOP_RARITY_SETTING, p15);
    end;

    if u2 then
        u2.StopRarityList.Visible = false;
    end;

    redraw();

    if u4 then
        u4();
    end;
end;

function u1.Init() -- Line: 190
    -- upvalues: u2 (ref), AutoJellyTools (copy), u1 (copy), u3 (copy)
    if u2 then
        return;
    end;

    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    u2 = script.PickerBox;
    u2.Visible = true;
    ScreenInfo.ResizeGui(u2);
    u2.Visible = false;
    local BeeList = u2.BeeList;
    local RarityLabel = BeeList.RarityLabel;
    local RarityGrid = BeeList.RarityGrid;
    RarityLabel.Parent = nil;
    RarityGrid.Parent = nil;
    local BeeFaceGui = require(game.ReplicatedStorage.Gui.BeeFaceGui);
    require(game.ReplicatedStorage.BeeTypes);
    local MouseoverBox = require(game.ReplicatedStorage.Gui.MouseoverBox);
    local v16 = {};
    local v17 = 0;

    for _, v in ipairs(AutoJellyTools.GetTargetableBeeTypes()) do
        local v18 = v16[v.Rarity];

        if not v18 then
            v17 = v17 + 1;
            local v19 = RarityLabel:Clone();
            v19.Name = v.Rarity .. "Label";
            v19.Text = v.Rarity;
            v19.LayoutOrder = v17 * 2 - 1;
            v19.Parent = BeeList;
            v18 = RarityGrid:Clone();
            v18.Name = v.Rarity .. "Grid";
            v18.LayoutOrder = v17 * 2;
            v18.Parent = BeeList;
            v16[v.Rarity] = v18;
        end;

        local Name = v.Name;
        local Face = BeeFaceGui.GetFace(Name, v18.UIGridLayout.CellSize.X.Offset, true);
        Face.Name = Name .. "Button";
        Face.LayoutOrder = #v18:GetChildren();
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Name = "Highlight";
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Color = Color3.new(1, 1, 1);
        UIStroke.Thickness = 3;
        UIStroke.Transparency = 1;
        UIStroke.Parent = Face;
        Face.MouseButton1Click:Connect(function() -- Line: 256
            -- upvalues: u1 (ref), Name (copy)
            u1.SelectBeeType(Name);
        end);
        MouseoverBox.Register(Face, " " .. Name .. " Bee ");
        Face.Parent = v18;
        u3[Name] = {
            Button = Face,
            Highlight = UIStroke
        };
    end;

    u2.StopHigherRow.MouseButton1Click:Connect(function() -- Line: 271
        -- upvalues: u1 (ref), AutoJellyTools (ref)
        local SetStopForHigher = u1.SetStopForHigher;
        local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
        SetStopForHigher(not AutoJellyTools.GetSettings(ClientStatCache:Get()).StopForHigher);
    end);
    u2.OffButton.MouseButton1Click:Connect(function() -- Line: 275
        -- upvalues: u1 (ref)
        u1.SelectBeeType(nil);
    end);
    u2.DoneButton.MouseButton1Click:Connect(function() -- Line: 279
        -- upvalues: u1 (ref)
        u1.Close();
    end);
    u2.CloseButton.MouseButton1Click:Connect(function() -- Line: 283
        -- upvalues: u1 (ref)
        u1.Close();
    end);
    local StopRarityList = u2.StopRarityList;
    local Option = StopRarityList.Option;
    Option.Parent = nil;
    u2.StopHigherRow.StopRarityButton.MouseButton1Click:Connect(function() -- Line: 295
        -- upvalues: StopRarityList (copy), AutoJellyTools (ref), Option (copy), u2 (ref), u1 (ref)
        if StopRarityList.Visible then
            StopRarityList.Visible = false;

            return;
        end;

        for _, child in ipairs(StopRarityList:GetChildren()) do
            if child:IsA("GuiButton") then
                child:Destroy();
            end;
        end;

        local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
        local Settings = AutoJellyTools.GetSettings(ClientStatCache:Get());

        if not Settings.BeeType then
            return;
        end;

        for i, v in ipairs(AutoJellyTools.GetHigherRarities(Settings.BeeType)) do
            local v20 = Option:Clone();
            v20.Name = v .. "Option";
            local RollableRarities = AutoJellyTools.GetRollableRarities();
            local v21;

            if v == RollableRarities[#RollableRarities] then
                v21 = v;
            else
                v21 = v .. "+";
            end;

            v20.Text = v21;
            v20.LayoutOrder = i;

            if v == Settings.StopRarity then
                v20.BackgroundColor3 = u2.DoneButton.BackgroundColor3;
            end;

            v20.MouseButton1Click:Connect(function() -- Line: 324
                -- upvalues: u1 (ref), v (copy)
                u1.SetStopRarity(v);
            end);
            v20.Parent = StopRarityList;
        end;

        StopRarityList.Visible = true;
    end);
end;

function u1.Refresh() -- Line: 339
    -- upvalues: redraw (copy)
    redraw();
end;

local function fitToScreen() -- Line: 347
    -- upvalues: u2 (ref)
    local FitScale = u2:FindFirstChild("FitScale");

    if not FitScale then
        FitScale = Instance.new("UIScale");
        FitScale.Name = "FitScale";
        FitScale.Parent = u2;
    end;

    local v22 = 1;
    local Parent = u2.Parent;

    if Parent and Parent:IsA("GuiBase2d") then
        local AbsoluteSize = Parent.AbsoluteSize;
        local v23 = u2.Size.X.Scale * AbsoluteSize.X + u2.Size.X.Offset;
        local v24 = u2.Size.Y.Scale * AbsoluteSize.Y + u2.Size.Y.Offset;

        if AbsoluteSize.X > 0 and (AbsoluteSize.Y > 0 and (v23 > 0 and v24 > 0)) then
            local math_min_ret = math.min(1, (AbsoluteSize.X - 8) / v23, (AbsoluteSize.Y - 8) / v24);
            v22 = math.max(math_min_ret, 0.5);
        end;
    end;

    FitScale.Scale = v22;
end;

function u1.IsOpen() -- Line: 383
    -- upvalues: u2 (ref)
    local v25;

    if u2 == nil then
        v25 = false;
    else
        v25 = u2.Visible;
    end;

    return v25;
end;

function u1.Open(p26) -- Line: 388
    -- upvalues: u1 (copy), u4 (ref), redraw (copy), u2 (ref), fitToScreen (ref), u6 (ref), u7 (ref), u8 (ref), u5 (ref)
    u1.Init();
    u4 = p26;
    redraw();

    if u2.Visible then
        return;
    end;

    u2.Parent = require(game.ReplicatedStorage.ScreenInfo).GetScreenGui():FindFirstChild("MiscPopUpFrame", true);
    u2.Visible = true;
    fitToScreen();

    if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
        local game_GamepadService = game.GamepadService;
        u6 = game_GamepadService.GamepadCursorEnabled;

        if u6 then
            game_GamepadService:DisableGamepadCursor();
        end;

        local GuiService = game:GetService("GuiService");
        u7 = GuiService.GuiNavigationEnabled;
        u8 = GuiService.SelectedObject;
        GuiService.GuiNavigationEnabled = true;
        GuiService:AddSelectionParent("AutoJellyBeePicker", u2);
        u2.SelectionGroup = true;
        GuiService:Select(u2);
        u5 = true;
    end;
end;

function u1.Close() -- Line: 431
    -- upvalues: u2 (ref), u5 (ref), u6 (ref), u7 (ref), u8 (ref)
    if not u2 then
        return;
    end;

    if not u2.Visible then
        return;
    end;

    u2.Visible = false;
    u2.Parent = script;
    u2.StopRarityList.Visible = false;

    if u5 then
        u5 = false;

        if u6 then
            game.GamepadService:EnableGamepadCursor(nil);
        end;

        local GuiService = game:GetService("GuiService");
        GuiService:RemoveSelectionGroup("AutoJellyBeePicker");
        GuiService.GuiNavigationEnabled = u7;

        if u7 then
            GuiService.SelectedObject = u8;

            return;
        end;

        GuiService.SelectedObject = nil;
    end;
end;

return u1;