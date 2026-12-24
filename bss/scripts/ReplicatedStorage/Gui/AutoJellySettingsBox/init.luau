-- Decompiled with Potassium's decompiler.

local u1 = {};
local AutoJellyTools = require(game.ReplicatedStorage.AutoJellyTools);
local AutoJellyStopsBox = require(game.ReplicatedStorage.Gui.AutoJellyStopsBox);
local Translate = require(game.ReplicatedStorage.Translate);
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 213, 9);
local u2 = { "RollToGifted", "RollToMutation" };
local u3 = { "RollToLegendary", "RollToMythic" };
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = {};
local u8 = {};
local u9 = {};
local u10 = {};
local u11 = nil;
local u12 = nil;
local u13 = nil;
local u14 = nil;
local u15 = 0;
local u16 = 0;
local u17 = nil;
local u18 = nil;
local u19 = nil;
local u20 = false;
local u21 = nil;
local u22 = nil;
local u23 = nil;

local function getSaved() -- Line: 123
    local v24 = require(game.ReplicatedStorage.ClientStatCache):Get();

    return v24 and v24.Settings or {};
end;

local function getSettings() -- Line: 130
    -- upvalues: AutoJellyTools (copy)
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);

    return AutoJellyTools.GetSettings(ClientStatCache:Get());
end;

local function setSetting(p25, p26) -- Line: 135
    require(game.ReplicatedStorage.ClientStatTools).SetSetting(p25, p26);
end;

local function saveRarities(p27) -- Line: 141
    -- upvalues: AutoJellyTools (copy), u3 (copy)
    local RARITY_SETTING = AutoJellyTools.RARITY_SETTING;
    require(game.ReplicatedStorage.ClientStatTools).SetSetting(RARITY_SETTING, p27);
    local v28 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v29 = v28 and v28.Settings or {};

    for _, v in ipairs(u3) do
        if v29[v] then
            require(game.ReplicatedStorage.ClientStatTools).SetSetting(v, false);
        end;
    end;
end;

local function startStopRarityAtDefault(p30) -- Line: 152
    -- upvalues: AutoJellyTools (copy)
    if not p30.HighestRarity then
        local v31 = require(game.ReplicatedStorage.ClientStatCache):Get();

        if (v31 and v31.Settings or {})[AutoJellyTools.STOP_RARITY_SETTING] then
            local STOP_RARITY_SETTING = AutoJellyTools.STOP_RARITY_SETTING;
            require(game.ReplicatedStorage.ClientStatTools).SetSetting(STOP_RARITY_SETTING, false);
        end;
    end;
end;

local function setCheck(p32, p33) -- Line: 164
    p32.CheckBox.CheckMark.Visible = p33;
end;

local function setRowFaded(p34, p35) -- Line: 168
    local v36 = p35 and 0.6 or 0;
    p34.BackgroundTransparency = v36;
    p34.AutoButtonColor = not p35;
    p34.Label.TextTransparency = v36;
    p34.CheckBox.BackgroundTransparency = v36;
    p34.CheckBox.CheckMark.TextTransparency = v36;
end;

local function setButtonFaded(p37, p38) -- Line: 177
    local v39 = p38 and 0.6 or 0;
    p37.BackgroundTransparency = v39;
    p37.TextTransparency = v39;
    p37.AutoButtonColor = not p38;
end;

local function closeLists(p40) -- Line: 184
    -- upvalues: u8 (copy)
    for _, v in ipairs(u8) do
        if v.List ~= p40 then
            v.List.Visible = false;
        end;
    end;
end;

local function startOutlinePulse() -- Line: 193
    -- upvalues: u14 (ref), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u7 (copy)
    if u14 then
        return;
    end;

    local os_clock_ret = os.clock();
    u14 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 203
        -- upvalues: os_clock_ret (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), u7 (ref)
        local v41 = (os.clock() - os_clock_ret) / 1.2 * 3.141592653589793 * 2;
        local v42 = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, (1 - math.cos(v41)) * 0.5 * 0.5);

        for _, v in pairs(u7) do
            v.Highlight.Color = v42;
        end;
    end);
end;

local function stopOutlinePulse() -- Line: 217
    -- upvalues: u14 (ref), u7 (copy), Color3_fromRGB_ret (copy)
    if u14 then
        u14:Disconnect();
        u14 = nil;
    end;

    for _, v in pairs(u7) do
        v.Highlight.Color = Color3_fromRGB_ret;
    end;
end;

local function whyNoStopForHigher(p43) -- Line: 230
    if not p43.HighestRarity then
        return "Only used when rolling for a bee type or rarity.";
    end;

    if #p43.HigherRarities <= 0 then
        return "No bee has a higher rarity than " .. tostring(p43.HighestRarity) .. ".";
    end;

    return nil;
end;

local function redrawRarityList(p44) -- Line: 241
    -- upvalues: u9 (copy), AutoJellyTools (copy), u5 (ref), u11 (ref)
    for i, v in pairs(u9) do
        local v45;

        if i == AutoJellyTools.ANY_RARITY then
            v45 = p44.AnyRarity;
        else
            v45 = not p44.AnyRarity and p44.RaritySet[i] == true;
        end;

        local v46;

        if v45 then
            v46 = u5.DoneButton.BackgroundColor3;
        else
            v46 = u11;
        end;

        v.BackgroundColor3 = v46;
        v.Check.Visible = v45;
    end;
end;

local function redrawMutationList(p47) -- Line: 255
    -- upvalues: u10 (copy), u5 (ref), u11 (ref)
    local v48 = #p47.MutationTypes <= 0;

    for i, v in pairs(u10) do
        local v49;

        if i == "Any" then
            v49 = v48;
        else
            v49 = p47.MutationTypeSet[i] == true;
        end;

        local v50;

        if v49 then
            v50 = u5.DoneButton.BackgroundColor3;
        else
            v50 = u11;
        end;

        v.BackgroundColor3 = v50;
        v.Check.Visible = v49;
    end;
end;

local function redrawPanel(p51) -- Line: 270
    -- upvalues: u6 (ref), AutoJellyTools (copy), AutoJellyStopsBox (copy), u13 (ref), Translate (copy), u15 (ref), u16 (ref)
    local List = u6.List;
    local StopSummary = AutoJellyTools.GetStopSummary(p51);
    local v52, v53 = AutoJellyStopsBox.FillList(List, u13, p51, StopSummary);

    if v52 <= 0 then
        u6.Title.Text = Translate("Auto-Jelly is OFF");
        List.Visible = false;

        return;
    end;

    u6.Title.Text = Translate("Stops for:");
    List.Visible = true;
    local UIPadding = List.UIPadding;
    local v54 = UIPadding.PaddingTop.Offset + UIPadding.PaddingBottom.Offset + v53 + List.UIListLayout.Padding.Offset * math.max(0, v52 - 1);
    local math_ceil_ret = math.ceil(v54);
    local math_min_ret = math.min(math_ceil_ret, u15);
    local v55 = math_min_ret < math_ceil_ret;
    List.Size = UDim2.new(1, 0, 0, math_min_ret);
    List.CanvasSize = UDim2.new(0, 0, 0, math_ceil_ret);
    List.ScrollingEnabled = v55;
    List.ScrollBarThickness = not v55 and 0 or u16;
    List.Selectable = v55;
end;

local function redraw() -- Line: 309
    -- upvalues: u4 (ref), AutoJellyTools (copy), u7 (copy), u5 (ref), Translate (copy), redrawRarityList (copy), redrawMutationList (copy), redrawPanel (copy)
    if not u4 then
        return;
    end;

    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    local Settings = AutoJellyTools.GetSettings(ClientStatCache:Get());

    for i, v in pairs(u7) do
        if Settings.BeeTypeSet[i] then
            v.Highlight.Transparency = 0;
        else
            v.Highlight.Transparency = 1;
        end;
    end;

    local v56 = #Settings.Rarities > 0;
    u5.RarityRow.CheckBox.CheckMark.Visible = v56;
    u5.GiftedRow.CheckBox.CheckMark.Visible = Settings.Gifted;
    u5.MutationRow.CheckBox.CheckMark.Visible = Settings.Mutation;
    local RarityButton = u5.RarityRow.RarityButton;

    if v56 then
        RarityButton.Text = Translate(AutoJellyTools.GetRaritiesText(Settings.Rarities, Settings.AnyRarity)) .. " ▼";
        RarityButton.Visible = true;
    else
        RarityButton.Visible = false;
        u5.RarityList.Visible = false;
    end;

    redrawRarityList(Settings);
    local MutationTypeButton = u5.MutationRow.MutationTypeButton;

    if Settings.Mutation then
        MutationTypeButton.Text = Translate(AutoJellyTools.GetMutationTypesText(Settings.MutationTypes)) .. " ▼";
        MutationTypeButton.Visible = true;
    else
        MutationTypeButton.Visible = false;
        u5.MutationTypeList.Visible = false;
    end;

    redrawMutationList(Settings);
    local StopHigherRow = u5.StopHigherRow;
    local v57;

    if Settings.HighestRarity then
        if #Settings.HigherRarities <= 0 then
            v57 = "No bee has a higher rarity than " .. tostring(Settings.HighestRarity) .. ".";
        else
            v57 = nil;
        end;
    else
        v57 = "Only used when rolling for a bee type or rarity.";
    end;

    local v58 = v57 == nil;
    StopHigherRow.CheckBox.CheckMark.Visible = Settings.StopForHigher;
    local v59 = not v58;
    local v60 = v59 and 0.6 or 0;
    StopHigherRow.BackgroundTransparency = v60;
    StopHigherRow.AutoButtonColor = not v59;
    StopHigherRow.Label.TextTransparency = v60;
    StopHigherRow.CheckBox.BackgroundTransparency = v60;
    StopHigherRow.CheckBox.CheckMark.TextTransparency = v60;
    local StopRarityButton = StopHigherRow.StopRarityButton;

    if v58 and Settings.StopForHigher then
        StopRarityButton.Text = Translate(AutoJellyTools.GetStopRarityText(Settings.StopRarity)) .. " ▼";
        StopRarityButton.Visible = true;
    else
        StopRarityButton.Visible = false;
        u5.StopRarityList.Visible = false;
    end;

    local OffButton = u5.OffButton;
    local v61 = not AutoJellyTools.HasChoices(Settings);
    local v62 = v61 and 0.6 or 0;
    OffButton.BackgroundTransparency = v62;
    OffButton.TextTransparency = v62;
    OffButton.AutoButtonColor = not v61;
    redrawPanel(Settings);
end;

local function changed(p63) -- Line: 378
    -- upvalues: u4 (ref), u8 (copy), redraw (copy), u17 (ref)
    if u4 then
        for _, v in ipairs(u8) do
            if v.List ~= p63 then
                v.List.Visible = false;
            end;
        end;
    end;

    redraw();

    if u17 then
        u17();
    end;
end;

function u1.ToggleBeeType(p64) -- Line: 393
    -- upvalues: AutoJellyTools (copy), u4 (ref), u8 (copy), redraw (copy), u17 (ref)
    if not AutoJellyTools.IsTargetableBeeType(p64) then
        return;
    end;

    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    local Settings = AutoJellyTools.GetSettings(ClientStatCache:Get());
    local v65 = {};
    local v66 = false;

    for _, v in ipairs(Settings.BeeTypes) do
        if v == p64 then
            v66 = true;
        else
            table.insert(v65, v);
        end;
    end;

    if not v66 then
        table.insert(v65, p64);

        if not Settings.HighestRarity then
            local v67 = require(game.ReplicatedStorage.ClientStatCache):Get();

            if (v67 and v67.Settings or {})[AutoJellyTools.STOP_RARITY_SETTING] then
                local STOP_RARITY_SETTING = AutoJellyTools.STOP_RARITY_SETTING;
                require(game.ReplicatedStorage.ClientStatTools).SetSetting(STOP_RARITY_SETTING, false);
            end;
        end;
    end;

    local v68 = AutoJellyTools.JoinBeeTypes(v65);

    if v68 then
        v68 = AutoJellyTools.JoinBeeTypes(AutoJellyTools.ParseBeeTypes(v68));
    end;

    local BEE_TYPE_SETTING = AutoJellyTools.BEE_TYPE_SETTING;
    require(game.ReplicatedStorage.ClientStatTools).SetSetting(BEE_TYPE_SETTING, v68);

    if u4 then
        for _, v in ipairs(u8) do
            if v.List ~= nil then
                v.List.Visible = false;
            end;
        end;
    end;

    redraw();

    if u17 then
        u17();
    end;
end;

function u1.SetOption(p69, p70) -- Line: 429
    -- upvalues: u2 (copy), u4 (ref), u8 (copy), redraw (copy), u17 (ref)
    if not table.find(u2, p69) then
        return;
    end;

    local v71 = p70 == true;
    local v72 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if (v72 and v72.Settings or {})[p69] == true == v71 then
        return;
    end;

    require(game.ReplicatedStorage.ClientStatTools).SetSetting(p69, v71);

    if u4 then
        for _, v in ipairs(u8) do
            if v.List ~= nil then
                v.List.Visible = false;
            end;
        end;
    end;

    redraw();

    if u17 then
        u17();
    end;
end;

function u1.SetUntilRarity(p73) -- Line: 445
    -- upvalues: AutoJellyTools (copy), saveRarities (copy), u4 (ref), u8 (copy), redraw (copy), u17 (ref)
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    local Settings = AutoJellyTools.GetSettings(ClientStatCache:Get());
    local v74 = p73 == true;

    if #Settings.Rarities > 0 == v74 then
        return;
    end;

    if v74 then
        if not Settings.HighestRarity then
            local v75 = require(game.ReplicatedStorage.ClientStatCache):Get();

            if (v75 and v75.Settings or {})[AutoJellyTools.STOP_RARITY_SETTING] then
                local STOP_RARITY_SETTING = AutoJellyTools.STOP_RARITY_SETTING;
                require(game.ReplicatedStorage.ClientStatTools).SetSetting(STOP_RARITY_SETTING, false);
            end;
        end;

        saveRarities(AutoJellyTools.ANY_RARITY);
    else
        saveRarities(false);
    end;

    if u4 then
        for _, v in ipairs(u8) do
            if v.List ~= nil then
                v.List.Visible = false;
            end;
        end;
    end;

    redraw();

    if u17 then
        u17();
    end;
end;

function u1.ToggleRarity(p76) -- Line: 466
    -- upvalues: AutoJellyTools (copy), saveRarities (copy), u5 (ref), u4 (ref), u8 (copy), redraw (copy), u17 (ref)
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    local Settings = AutoJellyTools.GetSettings(ClientStatCache:Get());

    if #Settings.Rarities <= 0 then
        return;
    end;

    local v77 = {};

    if p76 ~= AutoJellyTools.ANY_RARITY then
        if not AutoJellyTools.IsRollableRarity(p76) then
            return;
        end;

        local v78 = false;

        if not Settings.AnyRarity then
            for _, v in ipairs(Settings.Rarities) do
                if v == p76 then
                    v78 = true;
                else
                    table.insert(v77, v);
                end;
            end;
        end;

        if not v78 then
            table.insert(v77, p76);
            local RarityRank = AutoJellyTools.GetRarityRank(p76);

            for _, v in ipairs(AutoJellyTools.GetRollableRarities()) do
                if RarityRank < AutoJellyTools.GetRarityRank(v) and not table.find(v77, v) then
                    table.insert(v77, v);
                end;
            end;
        end;
    end;

    saveRarities(AutoJellyTools.JoinRarities((AutoJellyTools.ParseRarities(table.concat(v77, ",")))) or AutoJellyTools.ANY_RARITY);
    local RarityList = u5.RarityList;

    if u4 then
        for _, v in ipairs(u8) do
            if v.List ~= RarityList then
                v.List.Visible = false;
            end;
        end;
    end;

    redraw();

    if u17 then
        u17();
    end;
end;

function u1.SetStopForHigher(p79) -- Line: 521
    -- upvalues: AutoJellyTools (copy), u4 (ref), u8 (copy), redraw (copy), u17 (ref)
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    local Settings = AutoJellyTools.GetSettings(ClientStatCache:Get());
    local v80;

    if Settings.HighestRarity then
        if #Settings.HigherRarities <= 0 then
            v80 = "No bee has a higher rarity than " .. tostring(Settings.HighestRarity) .. ".";
        else
            v80 = nil;
        end;
    else
        v80 = "Only used when rolling for a bee type or rarity.";
    end;

    if v80 then
        return;
    end;

    if Settings.StopForHigher == p79 then
        return;
    end;

    local IGNORE_HIGHER_SETTING = AutoJellyTools.IGNORE_HIGHER_SETTING;
    require(game.ReplicatedStorage.ClientStatTools).SetSetting(IGNORE_HIGHER_SETTING, not p79);

    if u4 then
        for _, v in ipairs(u8) do
            if v.List ~= nil then
                v.List.Visible = false;
            end;
        end;
    end;

    redraw();

    if u17 then
        u17();
    end;
end;

function u1.SetStopRarity(p81) -- Line: 536
    -- upvalues: AutoJellyTools (copy), u4 (ref), u8 (copy), redraw (copy), u17 (ref)
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    local Settings = AutoJellyTools.GetSettings(ClientStatCache:Get());

    if not table.find(Settings.HigherRarities, p81) then
        return;
    end;

    if Settings.StopRarity ~= p81 then
        local STOP_RARITY_SETTING = AutoJellyTools.STOP_RARITY_SETTING;
        require(game.ReplicatedStorage.ClientStatTools).SetSetting(STOP_RARITY_SETTING, p81);
    end;

    if u4 then
        for _, v in ipairs(u8) do
            if v.List ~= nil then
                v.List.Visible = false;
            end;
        end;
    end;

    redraw();

    if u17 then
        u17();
    end;
end;

function u1.ToggleMutationType(p82) -- Line: 553
    -- upvalues: AutoJellyTools (copy), u5 (ref), u4 (ref), u8 (copy), redraw (copy), u17 (ref)
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    local Settings = AutoJellyTools.GetSettings(ClientStatCache:Get());

    if not Settings.Mutation then
        return;
    end;

    local v83 = {};

    if p82 ~= "Any" then
        if not AutoJellyTools.IsMutationGroup(p82) then
            return;
        end;

        local v84 = false;

        for _, v in ipairs(Settings.MutationTypes) do
            if v == p82 then
                v84 = true;
            else
                table.insert(v83, v);
            end;
        end;

        if not v84 then
            table.insert(v83, p82);
        end;
    end;

    local v85 = AutoJellyTools.JoinMutationTypes(AutoJellyTools.ParseMutationTypes(table.concat(v83, ",")));
    local MUTATION_TYPE_SETTING = AutoJellyTools.MUTATION_TYPE_SETTING;
    require(game.ReplicatedStorage.ClientStatTools).SetSetting(MUTATION_TYPE_SETTING, v85);
    local MutationTypeList = u5.MutationTypeList;

    if u4 then
        for _, v in ipairs(u8) do
            if v.List ~= MutationTypeList then
                v.List.Visible = false;
            end;
        end;
    end;

    redraw();

    if u17 then
        u17();
    end;
end;

function u1.TurnOff() -- Line: 594
    -- upvalues: u2 (copy), u3 (copy), AutoJellyTools (copy), u4 (ref), u8 (copy), redraw (copy), u17 (ref)
    local v86 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v87 = v86 and v86.Settings or {};

    for _, v in ipairs(u2) do
        if v87[v] then
            require(game.ReplicatedStorage.ClientStatTools).SetSetting(v, false);
        end;
    end;

    for _, v in ipairs(u3) do
        if v87[v] then
            require(game.ReplicatedStorage.ClientStatTools).SetSetting(v, false);
        end;
    end;

    if v87[AutoJellyTools.RARITY_SETTING] then
        local RARITY_SETTING = AutoJellyTools.RARITY_SETTING;
        require(game.ReplicatedStorage.ClientStatTools).SetSetting(RARITY_SETTING, false);
    end;

    if v87[AutoJellyTools.BEE_TYPE_SETTING] then
        local BEE_TYPE_SETTING = AutoJellyTools.BEE_TYPE_SETTING;
        require(game.ReplicatedStorage.ClientStatTools).SetSetting(BEE_TYPE_SETTING, false);
    end;

    if v87[AutoJellyTools.MUTATION_TYPE_SETTING] then
        local MUTATION_TYPE_SETTING = AutoJellyTools.MUTATION_TYPE_SETTING;
        require(game.ReplicatedStorage.ClientStatTools).SetSetting(MUTATION_TYPE_SETTING, false);
    end;

    if u4 then
        for _, v in ipairs(u8) do
            if v.List ~= nil then
                v.List.Visible = false;
            end;
        end;
    end;

    redraw();

    if u17 then
        u17();
    end;
end;

local function openList(p88, p89, p90, p91, u92) -- Line: 632
    -- upvalues: Translate (copy), u5 (ref)
    for _, child in ipairs(p88:GetChildren()) do
        if child:IsA("GuiButton") then
            child:Destroy();
        end;
    end;

    for i, v in ipairs(p90) do
        local v93 = p89:Clone();
        v93.Name = "Option" .. i;
        v93.Text = Translate(v.Text);
        v93.LayoutOrder = i;

        if v.Value == p91 then
            v93.BackgroundColor3 = u5.DoneButton.BackgroundColor3;
        end;

        v93.MouseButton1Click:Connect(function() -- Line: 655
            -- upvalues: u92 (copy), v (copy)
            u92(v.Value);
        end);
        v93.Parent = p88;
    end;

    p88.Visible = true;
end;

local function isInside(p94, p95) -- Line: 667
    local AbsolutePosition = p94.AbsolutePosition;
    local AbsoluteSize = p94.AbsoluteSize;
    local v96;

    if p95.X >= AbsolutePosition.X and (p95.X <= AbsolutePosition.X + AbsoluteSize.X and p95.Y >= AbsolutePosition.Y) then
        v96 = p95.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
    else
        v96 = false;
    end;

    return v96;
end;

local function onClickAnywhere(p97) -- Line: 674
    -- upvalues: u4 (ref), u8 (copy)
    if p97.UserInputType ~= Enum.UserInputType.MouseButton1 and p97.UserInputType ~= Enum.UserInputType.Touch then
        return;
    end;

    if not u4 then
        return;
    end;

    local Vector2_new_ret = Vector2.new(p97.Position.X, p97.Position.Y);
    local v98 = u4:FindFirstAncestorWhichIsA("ScreenGui");

    if v98 and v98.IgnoreGuiInset then
        Vector2_new_ret = Vector2_new_ret + game:GetService("GuiService"):GetGuiInset();
    end;

    for _, v in ipairs(u8) do
        if v.List.Visible then
            local List = v.List;
            local AbsolutePosition = List.AbsolutePosition;
            local AbsoluteSize = List.AbsoluteSize;
            local v99;

            if Vector2_new_ret.X >= AbsolutePosition.X and (Vector2_new_ret.X <= AbsolutePosition.X + AbsoluteSize.X and Vector2_new_ret.Y >= AbsolutePosition.Y) then
                v99 = Vector2_new_ret.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
            else
                v99 = false;
            end;

            if not v99 then
                local Button = v.Button;
                local AbsolutePosition2 = Button.AbsolutePosition;
                local AbsoluteSize2 = Button.AbsoluteSize;
                local v100;

                if Vector2_new_ret.X >= AbsolutePosition2.X and (Vector2_new_ret.X <= AbsolutePosition2.X + AbsoluteSize2.X and Vector2_new_ret.Y >= AbsolutePosition2.Y) then
                    v100 = Vector2_new_ret.Y <= AbsolutePosition2.Y + AbsoluteSize2.Y;
                else
                    v100 = false;
                end;

                if not v100 then
                    v.List.Visible = false;
                end;
            end;
        end;
    end;
end;

function u1.Init() -- Line: 700
    -- upvalues: u4 (ref), u5 (ref), u6 (ref), AutoJellyStopsBox (copy), AutoJellyTools (copy), Color3_fromRGB_ret (copy), u1 (copy), u7 (copy), u11 (ref), Translate (copy), u9 (copy), u8 (copy), redrawRarityList (copy), getSettings (copy), u10 (copy), redrawMutationList (copy), u12 (ref), openList (copy), u13 (ref), u16 (ref), u15 (ref)
    if u4 then
        return;
    end;

    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    u4 = script.SettingsBox;
    u5 = u4.Box;
    u6 = u4.StopsPanel;
    u4.Visible = true;
    ScreenInfo.ResizeGui(u4);
    u4.Visible = false;
    AutoJellyStopsBox.ResizeRest(u4);
    local BeeList = u5.BeeList;
    local RarityLabel = BeeList.RarityLabel;
    local RarityGrid = BeeList.RarityGrid;
    RarityLabel.Parent = nil;
    RarityGrid.Parent = nil;
    local BeeFaceGui = require(game.ReplicatedStorage.Gui.BeeFaceGui);
    local MouseoverBox = require(game.ReplicatedStorage.Gui.MouseoverBox);
    local v101 = {};
    local v102 = 0;

    for _, v in ipairs(AutoJellyTools.GetTargetableBeeTypes()) do
        local v103 = v101[v.Rarity];

        if not v103 then
            v102 = v102 + 1;
            local v104 = RarityLabel:Clone();
            v104.Name = v.Rarity .. "Label";
            v104.Text = v.Rarity;
            v104.LayoutOrder = v102 * 2 - 1;
            v104.Parent = BeeList;
            v103 = RarityGrid:Clone();
            v103.Name = v.Rarity .. "Grid";
            v103.LayoutOrder = v102 * 2;
            v103.Parent = BeeList;
            v101[v.Rarity] = v103;
        end;

        local Name = v.Name;
        local Face = BeeFaceGui.GetFace(Name, v103.UIGridLayout.CellSize.X.Offset, true);
        Face.Name = Name .. "Button";
        Face.LayoutOrder = #v103:GetChildren();
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Name = "Highlight";
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Color = Color3_fromRGB_ret;
        UIStroke.Thickness = 3;
        UIStroke.Transparency = 1;
        UIStroke.Parent = Face;
        Face.MouseButton1Click:Connect(function() -- Line: 772
            -- upvalues: u1 (ref), Name (copy)
            u1.ToggleBeeType(Name);
        end);
        MouseoverBox.Register(Face, " " .. Name .. " Bee ");
        Face.Parent = v103;
        u7[Name] = {
            Button = Face,
            Highlight = UIStroke
        };
    end;

    u5.RarityRow.MouseButton1Click:Connect(function() -- Line: 787
        -- upvalues: u1 (ref), AutoJellyTools (ref)
        local SetUntilRarity = u1.SetUntilRarity;
        local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
        SetUntilRarity(#AutoJellyTools.GetSettings(ClientStatCache:Get()).Rarities <= 0);
    end);
    u5.GiftedRow.MouseButton1Click:Connect(function() -- Line: 791
        -- upvalues: u1 (ref), AutoJellyTools (ref)
        local SetOption = u1.SetOption;
        local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
        SetOption("RollToGifted", not AutoJellyTools.GetSettings(ClientStatCache:Get()).Gifted);
    end);
    u5.MutationRow.MouseButton1Click:Connect(function() -- Line: 795
        -- upvalues: u1 (ref), AutoJellyTools (ref)
        local SetOption = u1.SetOption;
        local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
        SetOption("RollToMutation", not AutoJellyTools.GetSettings(ClientStatCache:Get()).Mutation);
    end);
    u5.StopHigherRow.MouseButton1Click:Connect(function() -- Line: 799
        -- upvalues: u1 (ref), AutoJellyTools (ref)
        local SetStopForHigher = u1.SetStopForHigher;
        local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
        SetStopForHigher(not AutoJellyTools.GetSettings(ClientStatCache:Get()).StopForHigher);
    end);
    MouseoverBox.Register(u5.StopHigherRow, function() -- Line: 804
        -- upvalues: AutoJellyTools (ref)
        local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
        local Settings = AutoJellyTools.GetSettings(ClientStatCache:Get());

        if not Settings.HighestRarity then
            return "Only used when rolling for a bee type or rarity.";
        end;

        if #Settings.HigherRarities <= 0 then
            return "No bee has a higher rarity than " .. tostring(Settings.HighestRarity) .. ".";
        end;

        return nil;
    end);
    u5.OffButton.MouseButton1Click:Connect(function() -- Line: 811
        -- upvalues: u1 (ref)
        u1.TurnOff();
    end);
    u5.DoneButton.MouseButton1Click:Connect(function() -- Line: 815
        -- upvalues: u1 (ref)
        u1.Close();
    end);
    u5.CloseButton.MouseButton1Click:Connect(function() -- Line: 819
        -- upvalues: u1 (ref)
        u1.Close();
    end);
    local RarityList = u5.RarityList;
    local Option = RarityList.Option;
    Option.Parent = nil;
    u11 = Option.BackgroundColor3;

    local function addRarityOption(u105, p106) -- Line: 834
        -- upvalues: Option (copy), Translate (ref), u1 (ref), RarityList (copy), u9 (ref)
        local v107 = Option:Clone();
        v107.Name = u105 .. "Option";
        v107.Text = Translate(u105);
        v107.LayoutOrder = p106;
        v107.MouseButton1Click:Connect(function() -- Line: 841
            -- upvalues: u1 (ref), u105 (copy)
            u1.ToggleRarity(u105);
        end);
        v107.Parent = RarityList;
        u9[u105] = v107;
    end;

    addRarityOption(AutoJellyTools.ANY_RARITY, 1);

    for i, v in ipairs(AutoJellyTools.GetRollableRarities()) do
        addRarityOption(v, i + 1);
    end;

    u5.RarityRow.RarityButton.MouseButton1Click:Connect(function() -- Line: 856
        -- upvalues: RarityList (copy), u8 (ref), redrawRarityList (ref), getSettings (ref)
        local Visible = RarityList.Visible;

        for _, v in ipairs(u8) do
            if v.List ~= nil then
                v.List.Visible = false;
            end;
        end;

        if not Visible then
            redrawRarityList(getSettings());
            RarityList.Visible = true;
        end;
    end);
    table.insert(u8, {
        List = RarityList,
        Button = u5.RarityRow.RarityButton
    });
    local MutationTypeList = u5.MutationTypeList;
    local Option2 = MutationTypeList.Option;
    Option2.Parent = nil;

    local function addMutationOption(u108, p109) -- Line: 880
        -- upvalues: Option2 (copy), Translate (ref), u1 (ref), MutationTypeList (copy), u10 (ref)
        local v110 = Option2:Clone();
        v110.Name = u108 .. "Option";
        v110.Text = Translate(u108);
        v110.LayoutOrder = p109;
        v110.MouseButton1Click:Connect(function() -- Line: 887
            -- upvalues: u1 (ref), u108 (copy)
            u1.ToggleMutationType(u108);
        end);
        v110.Parent = MutationTypeList;
        u10[u108] = v110;
    end;

    local v111 = Option2:Clone();
    v111.Name = "AnyOption";
    v111.Text = Translate("Any");
    v111.LayoutOrder = 1;
    local u112 = "Any";
    v111.MouseButton1Click:Connect(function() -- Line: 887
        -- upvalues: u1 (ref), u112 (copy)
        u1.ToggleMutationType(u112);
    end);
    v111.Parent = MutationTypeList;
    u10.Any = v111;

    for i, v in ipairs(AutoJellyTools.GetMutationGroups()) do
        addMutationOption(v.Name, i + 1);
    end;

    u5.MutationRow.MutationTypeButton.MouseButton1Click:Connect(function() -- Line: 902
        -- upvalues: MutationTypeList (copy), u8 (ref), redrawMutationList (ref), getSettings (ref)
        local Visible = MutationTypeList.Visible;

        for _, v in ipairs(u8) do
            if v.List ~= nil then
                v.List.Visible = false;
            end;
        end;

        if not Visible then
            redrawMutationList(getSettings());
            MutationTypeList.Visible = true;
        end;
    end);
    table.insert(u8, {
        List = MutationTypeList,
        Button = u5.MutationRow.MutationTypeButton
    });
    local StopRarityList = u5.StopRarityList;
    u12 = StopRarityList.Option;
    u12.Parent = nil;
    u5.StopHigherRow.StopRarityButton.MouseButton1Click:Connect(function() -- Line: 925
        -- upvalues: StopRarityList (copy), u8 (ref), AutoJellyTools (ref), openList (ref), u12 (ref), u1 (ref)
        local Visible = StopRarityList.Visible;

        for _, v in ipairs(u8) do
            if v.List ~= nil then
                v.List.Visible = false;
            end;
        end;

        if Visible then
            return;
        end;

        local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
        local Settings = AutoJellyTools.GetSettings(ClientStatCache:Get());
        local v113 = {};

        for _, v in ipairs(Settings.HigherRarities) do
            local v114 = {
                Value = v,
                Text = AutoJellyTools.GetStopRarityText(v)
            };
            table.insert(v113, v114);
        end;

        if #v113 <= 0 then
            return;
        end;

        openList(StopRarityList, u12, v113, Settings.StopRarity, u1.SetStopRarity);
    end);
    table.insert(u8, {
        List = StopRarityList,
        Button = u5.StopHigherRow.StopRarityButton
    });
    local List = u6.List;
    u13 = {
        Item = List.Item,
        Caption = List.Caption,
        BeeItem = List.BeeItem
    };

    for _, v in pairs(u13) do
        v.Parent = nil;
    end;

    u16 = List.ScrollBarThickness;
    local UIPadding = u6.UIPadding;
    u15 = u5.Size.Y.Offset - UIPadding.PaddingTop.Offset - UIPadding.PaddingBottom.Offset - u6.Title.Size.Y.Offset - u6.UIListLayout.Padding.Offset;
    local math_floor_ret = math.floor(u15);
    u15 = math.max(1, math_floor_ret);
end;

function u1.Refresh() -- Line: 970
    -- upvalues: redraw (copy)
    redraw();
end;

local function fitToScreen() -- Line: 976
    -- upvalues: u4 (ref), u5 (ref)
    local FitScale = u4:FindFirstChild("FitScale");

    if not FitScale then
        FitScale = Instance.new("UIScale");
        FitScale.Name = "FitScale";
        FitScale.Parent = u4;
    end;

    local v115 = 1;
    local v116 = 0;
    local Parent = u4.Parent;

    if Parent and Parent:IsA("GuiBase2d") then
        local AbsoluteSize = Parent.AbsoluteSize;
        local Offset = u4.Size.X.Offset;
        local Offset2 = u4.Size.Y.Offset;

        if AbsoluteSize.X > 0 and (AbsoluteSize.Y > 0 and (Offset > 0 and Offset2 > 0)) then
            local math_min_ret = math.min(1, (AbsoluteSize.X - 8) / Offset, (AbsoluteSize.Y - 8) / Offset2);
            v115 = math.max(math_min_ret, 0.5);
            local v117 = (Offset - u5.Size.X.Offset) * v115 / 2;
            local math_max_ret = math.max(0, AbsoluteSize.X / 2 - 4 - Offset * v115 / 2);
            v116 = math.min(v117, math_max_ret);
        end;
    end;

    FitScale.Scale = v115;
    u4.Position = UDim2.new(0.5, v116, 0.5, 0);
end;

function u1.IsOpen() -- Line: 1022
    -- upvalues: u4 (ref)
    local v118;

    if u4 == nil then
        v118 = false;
    else
        v118 = u4.Visible;
    end;

    return v118;
end;

function u1.Open(p119) -- Line: 1027
    -- upvalues: u1 (copy), u17 (ref), redraw (copy), u4 (ref), fitToScreen (ref), u18 (ref), u19 (ref), onClickAnywhere (copy), u14 (ref), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u7 (copy), u21 (ref), u22 (ref), u23 (ref), u20 (ref)
    u1.Init();
    u17 = p119;
    redraw();

    if u4.Visible then
        return;
    end;

    local MiscPopUpFrame = require(game.ReplicatedStorage.ScreenInfo).GetScreenGui():FindFirstChild("MiscPopUpFrame", true);
    u4.Parent = MiscPopUpFrame;
    u4.Visible = true;
    fitToScreen();
    u18 = MiscPopUpFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitToScreen);
    u19 = game:GetService("UserInputService").InputBegan:Connect(onClickAnywhere);

    if not u14 then
        local os_clock_ret = os.clock();
        u14 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 203
            -- upvalues: os_clock_ret (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), u7 (ref)
            local v120 = (os.clock() - os_clock_ret) / 1.2 * 3.141592653589793 * 2;
            local v121 = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, (1 - math.cos(v120)) * 0.5 * 0.5);

            for _, v in pairs(u7) do
                v.Highlight.Color = v121;
            end;
        end);
    end;

    if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
        local game_GamepadService = game.GamepadService;
        u21 = game_GamepadService.GamepadCursorEnabled;

        if u21 then
            game_GamepadService:DisableGamepadCursor();
        end;

        local GuiService = game:GetService("GuiService");
        u22 = GuiService.GuiNavigationEnabled;
        u23 = GuiService.SelectedObject;
        GuiService.GuiNavigationEnabled = true;
        GuiService:AddSelectionParent("AutoJellySettingsBox", u4);
        u4.SelectionGroup = true;
        GuiService:Select(u4);
        u20 = true;
    end;
end;

function u1.Close() -- Line: 1079
    -- upvalues: u4 (ref), u8 (copy), u14 (ref), u7 (copy), Color3_fromRGB_ret (copy), u18 (ref), u19 (ref), u20 (ref), u21 (ref), u22 (ref), u23 (ref)
    if not u4 then
        return;
    end;

    if not u4.Visible then
        return;
    end;

    u4.Visible = false;
    u4.Parent = script;

    for _, v in ipairs(u8) do
        if v.List ~= nil then
            v.List.Visible = false;
        end;
    end;

    if u14 then
        u14:Disconnect();
        u14 = nil;
    end;

    for _, v in pairs(u7) do
        v.Highlight.Color = Color3_fromRGB_ret;
    end;

    if u18 then
        u18:Disconnect();
        u18 = nil;
    end;

    if u19 then
        u19:Disconnect();
        u19 = nil;
    end;

    if u20 then
        u20 = false;

        if u21 then
            game.GamepadService:EnableGamepadCursor(nil);
        end;

        local GuiService = game:GetService("GuiService");
        GuiService:RemoveSelectionGroup("AutoJellySettingsBox");
        GuiService.GuiNavigationEnabled = u22;

        if u22 then
            GuiService.SelectedObject = u23;

            return;
        end;

        GuiService.SelectedObject = nil;
    end;
end;

return u1;