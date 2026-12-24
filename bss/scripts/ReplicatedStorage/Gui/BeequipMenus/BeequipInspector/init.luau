-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local script_BeequipGeneralInfoBox = script.BeequipGeneralInfoBox;
ScreenInfo.ResizeGui(script_BeequipGeneralInfoBox);
ScreenInfo.ResizeGui(script.BeequipGeneralInfoBoxSmall);
local Size = script.BeequipGeneralInfoBoxSmall.Size;
local Size2 = script_BeequipGeneralInfoBox.Size;
local TextColor3 = script_BeequipGeneralInfoBox.BoxColor.TextLabel.TextColor3;
local TileSize, u2 = ScreenInfo.GetTileSize();
ScreenInfo.ResizeGui(script.OnlyFor);
ScreenInfo.ResizeGui(script.BeequipOptionsRowCase);
ScreenInfo.ResizeGui(script.BeequipOptionsRowInbox);
ScreenInfo.ResizeGui(script.BeequipOptionsRowPermanents);
ScreenInfo.ResizeGui(script.BeequipOptionsRowStorage);
ScreenInfo.ResizeGui(script.BeequipHelpTextBox);
ScreenInfo.ResizeGui(script.BeequipWaxRow);
local u3 = { "PlayerActivesGui" };

for _, v in ipairs({
    script_BeequipGeneralInfoBox.BoxColor,
    script_BeequipGeneralInfoBox.BoxLevel,
    script_BeequipGeneralInfoBox.BoxLimit,
    script_BeequipGeneralInfoBox.BoxQuality,
    script_BeequipGeneralInfoBox.TagsFrame.ProtoTagBeesmas
}) do
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "ButtonOverlay";
    TextButton.Size = UDim2.new(1, 0, 1, 0);
    TextButton.Text = "";
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.AutoButtonColor = 0;
    TextButton.Parent = v;
end;

function u1.new(p4) -- Line: 133
    -- upvalues: script_BeequipGeneralInfoBox (copy), u1 (copy)
    local BeequipStatsBox = require(script.Parent.BeequipStatsBox);
    local BeequipReqsBox = require(script.Parent.BeequipReqsBox);
    local v5 = {
        BeequipFile = nil,
        Menu = nil,
        HelpMenu = nil,
        HelpTitle = nil,
        HelpText = nil,
        MenuType = p4,
        GeneralInfoGuiBox = script_BeequipGeneralInfoBox:Clone(),
        StatsBox = BeequipStatsBox.new(),
        ReqsBox = BeequipReqsBox.new(),
        HighlightedCells = {}
    };
    setmetatable(v5, u1);
    v5:CreateOptionsRow();
    v5:CreateMenu();

    return v5;
end;

function u1.SetBeequipFile(p6, p7) -- Line: 177
    -- upvalues: TextColor3 (copy), Size2 (copy), Size (copy)
    if p6.BeequipFile == p7 then
        return;
    end;

    p6.BeequipFile = p7;
    p6.StatsBox:SetBeequipFile(p7);
    p6.ReqsBox:SetBeequipFile(p7);
    local TypeDef = p7:GetTypeDef();
    local GeneralInfoGuiBox = p6.GeneralInfoGuiBox;
    GeneralInfoGuiBox.BoxIcon.Icon.Image = TypeDef.Icon;
    GeneralInfoGuiBox.BoxLevel.TextLabel.Text = TypeDef.Requirements.Lvl or 1;
    local EquipLimit = TypeDef.EquipLimit;

    if EquipLimit then
        GeneralInfoGuiBox.BoxLimit.TextLabel.Text = tostring(EquipLimit);
    else
        GeneralInfoGuiBox.BoxLimit.TextLabel.Text = "∞";
    end;

    local v8 = (p7:GetQuality() or 0.5) / 0.2 + 0.5;
    local math_floor_ret = math.floor(v8);
    local v9 = 5 - math_floor_ret;
    local v10 = "";

    while math_floor_ret > 0 do
        v10 = v10 .. "★";
        math_floor_ret = math_floor_ret - 1;
    end;

    while v9 > 0 do
        v10 = v10 .. "☆";
        v9 = v9 - 1;
    end;

    GeneralInfoGuiBox.BoxQuality.TextLabel.Text = v10;
    local BoxColor = GeneralInfoGuiBox.BoxColor;
    local Color = TypeDef.Requirements.Color;
    local v11 = not Color and "Any" or (Color == "None" and "Colorless" or Color);
    local v12 = 0;
    local v13, v14;

    if v11 == "Red" then
        v13 = Color3.fromRGB(252, 72, 47);
        v14 = Color3.new(1, 1, 1):lerp(v13, 0.25);
    elseif v11 == "Blue" then
        v13 = Color3.fromRGB(86, 165, 255);
        v14 = Color3.new(1, 1, 1):lerp(v13, 0.25);
    elseif v11 == "Colorless" then
        v13 = Color3.new(1, 1, 1);
        v14 = Color3.new(1, 1, 1);
    else
        v13 = Color3.fromRGB(133, 146, 154);
        v14 = Color3.new(1, 1, 1);
        v12 = 0.5;
    end;

    BoxColor.BackgroundColor3 = v13;
    BoxColor.BackgroundTransparency = v12;
    local TextLabel = BoxColor.TextLabel;
    TextLabel.Text = v11;
    TextLabel.TextColor3 = v14;

    if v11 == "Any" then
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextColor3 = TextColor3;
    else
        TextLabel.TextTransparency = 0;
        TextLabel.TextStrokeTransparency = 0;
        TextLabel.TextStrokeColor3 = TextColor3;
    end;

    GeneralInfoGuiBox.TagsFrame.ProtoTagBeesmas.Visible = TypeDef.Beesmas == true;

    if TypeDef.Beesmas == true then
        GeneralInfoGuiBox.Size = Size2;

        return;
    end;

    GeneralInfoGuiBox.Size = Size;
end;

function u1.GetCaseEntry(p15) -- Line: 309
    local v16 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v16 then
        return nil;
    end;

    local BeequipFile = p15.BeequipFile;

    if BeequipFile then
        return BeequipFile:ToCaseEntry(v16), v16;
    end;

    return nil, v16;
end;

function u1.CreateOptionsRow(u17, u18) -- Line: 323
    local v19 = script["BeequipOptionsRow" .. u17.MenuType]:Clone();

    local function assignButton(u20, u21) -- Line: 330
        local u22 = false;
        u20.MouseButton1Click:Connect(function() -- Line: 332
            -- upvalues: u22 (ref), u20 (copy), u21 (copy)
            if u22 then
                return;
            end;

            u22 = true;

            if u20.AutoButtonColor then
                u21();
            end;

            task.wait(0.1);
            u22 = false;
        end);
    end;

    local BeequipFile = require(game.ReplicatedStorage.Beequips.BeequipFile);
    local QuestionBox = require(game.ReplicatedStorage.Gui.QuestionBox);
    local ButtonPutInCase = v19:FindFirstChild("ButtonPutInCase");

    if ButtonPutInCase then
        local function u25() -- Line: 351
            -- upvalues: u17 (copy), BeequipFile (copy), QuestionBox (copy), u18 (copy)
            local BeequipFile2 = u17.BeequipFile;

            if not BeequipFile2 then
                return;
            end;

            local v23 = "Move " .. BeequipFile.FromData(BeequipFile2):GetDisplayName() .. " to Case?";

            if not QuestionBox.Ask(v23, false) then
                return;
            end;

            local v24 = {
                BeequipIDs = u17.BeequipFile.IDs
            };
            require(game.ReplicatedStorage.Events).ClientCall("BeequipEvent", "MoveToCase", v24);
            u18.Close();
        end;

        local u26 = false;
        ButtonPutInCase.MouseButton1Click:Connect(function() -- Line: 332
            -- upvalues: u26 (ref), ButtonPutInCase (copy), u25 (copy)
            if u26 then
                return;
            end;

            u26 = true;

            if ButtonPutInCase.AutoButtonColor then
                u25();
            end;

            task.wait(0.1);
            u26 = false;
        end);
    end;

    local ButtonDiscard = v19:FindFirstChild("ButtonDiscard");

    if ButtonDiscard then
        local function u32() -- Line: 380
            -- upvalues: u17 (copy), BeequipFile (copy), u18 (copy)
            if not u17.BeequipFile then
                return;
            end;

            local CaseEntry, v27 = u17:GetCaseEntry();
            local v28, v29;

            if CaseEntry then
                v28 = CaseEntry:FetchBeequip(v27, false);
                v29 = CaseEntry.IDs;
            else
                v28 = u17.BeequipFile;
                v29 = u17.BeequipFile.IDs;
            end;

            local v30 = BeequipFile.FromData(v28);
            local TypeDef = v30:GetTypeDef();
            local v31;

            if TypeDef.Permanent then
                v31 = "Move " .. v30:GetDisplayName() .. " to Storage?";
            else
                v31 = "Discard " .. v30:GetDisplayName() .. "?";
            end;

            local QuestionBox2 = require(game.ReplicatedStorage.Gui.QuestionBox);

            if not QuestionBox2.Ask(v31, false) then
                return;
            end;

            if not (TypeDef.Permanent or (u17.MenuType == "Inbox" or QuestionBox2.Ask("This item will be permanently deleted. Proceed?", true))) then
                return;
            end;

            require(game.ReplicatedStorage.Events).ClientCall("BeequipEvent", "Discard", {
                BeequipIDs = v29
            });
            u18.Close();
        end;

        local u33 = false;
        ButtonDiscard.MouseButton1Click:Connect(function() -- Line: 332
            -- upvalues: u33 (ref), ButtonDiscard (copy), u32 (copy)
            if u33 then
                return;
            end;

            u33 = true;

            if ButtonDiscard.AutoButtonColor then
                u32();
            end;

            task.wait(0.1);
            u33 = false;
        end);
    end;

    local ButtonKeep = v19:FindFirstChild("ButtonKeep");

    if ButtonKeep then
        local function u36() -- Line: 436
            -- upvalues: u17 (copy), BeequipFile (copy), QuestionBox (copy), u18 (copy)
            local BeequipFile2 = u17.BeequipFile;

            if not BeequipFile2 then
                return;
            end;

            local v34 = "Claim " .. BeequipFile.FromData(BeequipFile2):GetDisplayName() .. " from Inbox?";

            if not QuestionBox.Ask(v34, false) then
                return;
            end;

            local v35 = {
                BeequipIDs = u17.BeequipFile.IDs
            };
            require(game.ReplicatedStorage.Events).ClientCall("BeequipEvent", "Keep", v35);
            u18.Close();
        end;

        local u37 = false;
        ButtonKeep.MouseButton1Click:Connect(function() -- Line: 332
            -- upvalues: u37 (ref), ButtonKeep (copy), u36 (copy)
            if u37 then
                return;
            end;

            u37 = true;

            if ButtonKeep.AutoButtonColor then
                u36();
            end;

            task.wait(0.1);
            u37 = false;
        end);
    end;

    local ButtonStorage = v19:FindFirstChild("ButtonStorage");

    if ButtonStorage then
        local function u42() -- Line: 465
            -- upvalues: u17 (copy), BeequipFile (copy), QuestionBox (copy), u18 (copy)
            local CaseEntry, v38 = u17:GetCaseEntry();

            if not CaseEntry then
                return;
            end;

            local v39 = CaseEntry:FetchBeequip(v38, false);

            if not v39 then
                return;
            end;

            local v40 = "Move " .. BeequipFile.FromData(v39):GetDisplayName() .. " to Storage?";

            if not QuestionBox.Ask(v40, false) then
                return;
            end;

            local v41 = {
                BeequipIDs = u17.BeequipFile.IDs
            };
            require(game.ReplicatedStorage.Events).ClientCall("BeequipEvent", "Store", v41);
            u18.Close();
        end;

        local u43 = false;
        ButtonStorage.MouseButton1Click:Connect(function() -- Line: 332
            -- upvalues: u43 (ref), ButtonStorage (copy), u42 (copy)
            if u43 then
                return;
            end;

            u43 = true;

            if ButtonStorage.AutoButtonColor then
                u42();
            end;

            task.wait(0.1);
            u43 = false;
        end);
    end;

    local ButtonUnequip = v19:FindFirstChild("ButtonUnequip");

    if ButtonUnequip then
        local function u47() -- Line: 495
            -- upvalues: u17 (copy), u18 (copy)
            local CaseEntry, v44 = u17:GetCaseEntry();

            if not CaseEntry then
                return;
            end;

            local v45 = CaseEntry:FetchBeeFile(v44);

            if not v45 then
                return;
            end;

            if not require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Unequip from " .. v45.Type .. " Bee?", false) then
                return;
            end;

            local v46 = {
                BeequipIDs = CaseEntry.IDs
            };
            require(game.ReplicatedStorage.Events).ClientCall("BeequipEvent", "Unequip", v46);
            u18.Close();
        end;

        local u48 = false;
        ButtonUnequip.MouseButton1Click:Connect(function() -- Line: 332
            -- upvalues: u48 (ref), ButtonUnequip (copy), u47 (copy)
            if u48 then
                return;
            end;

            u48 = true;

            if ButtonUnequip.AutoButtonColor then
                u47();
            end;

            task.wait(0.1);
            u48 = false;
        end);
    end;

    if u17.MenuType == "Case" and (ButtonUnequip and ButtonDiscard) then
        local u49 = ButtonUnequip:Clone();
        u49.Name = "ButtonUseWax";
        u49.Text = "Use Wax";
        local Y = ButtonDiscard.Position.Y;
        u49.Position = UDim2.new(ButtonUnequip.Position.X, Y);

        if ButtonStorage then
            ButtonDiscard.Position = UDim2.new(ButtonStorage.Position.X, Y);
        end;

        u49.Parent = v19;

        local function u50() -- Line: 547
            -- upvalues: u17 (copy)
            u17:ToggleWaxWindow();
        end;

        local u51 = false;
        u49.MouseButton1Click:Connect(function() -- Line: 332
            -- upvalues: u51 (ref), u49 (copy), u50 (copy)
            if u51 then
                return;
            end;

            u51 = true;

            if u49.AutoButtonColor then
                u50();
            end;

            task.wait(0.1);
            u51 = false;
        end);
    end;

    u17.OptionsRow = v19;
    u17:UpdateOptionsRow();

    return v19;
end;

function u1.PushHighlightedCell(p52, p53, p54) -- Line: 562
    table.insert(p52.HighlightedCells, { p53, p54 });
end;

function u1.CreateHelpMenu(u55) -- Line: 570
    -- upvalues: TileSize (copy)
    local Menus = require(game.ReplicatedStorage.Menus);
    local Value = script.MenuColor.Value;
    local v56 = Menus.Make("BeequipInspectorHelp", Value);
    u55.HelpMenu = v56;
    v56.RowPadY = TileSize * 0.2;
    v56.RowsUnsized = true;
    v56.BlockMouse = true;
    v56.AddRow(function() -- Line: 585
        -- upvalues: u55 (copy), Value (copy)
        local BeequipFile = u55.BeequipFile;

        if BeequipFile then
            local _ = BeequipFile:GetTypeDef().DisplayName;
        end;

        return {
            TitleBar = {
                Name = u55.HelpTitle or "Error",
                Color = Value
            }
        };
    end);
    v56.AddRow(function() -- Line: 605
        -- upvalues: u55 (copy)
        local v57 = script.BeequipHelpTextBox:Clone();
        v57.TextBox.Text = u55.HelpText or "";

        return v57;
    end);

    return v56;
end;

function u1.CreateMenu(u58) -- Line: 624
    -- upvalues: TileSize (copy), ScreenInfo (copy)
    local Menus = require(game.ReplicatedStorage.Menus);
    local Value = script.MenuColor.Value;
    local u59 = Menus.Make("BeequipInspector", Value);
    u58.Menu = u59;
    u59.RowPadY = TileSize * 0.2;
    u59.RowsUnsized = true;
    u59.ForceVerticalScrollBarVisible = true;
    u59.BlockMouse = true;
    u58.HelpMenu = u58:CreateHelpMenu();
    u59.AddChild(u58.HelpMenu);
    table.insert(u59.OnClose, function() -- Line: 648
        -- upvalues: u58 (copy)
        u58:CloseWaxWindow();
    end);
    table.insert(u58.HelpMenu.OnOpen, function() -- Line: 651
        -- upvalues: u58 (copy)
        u58:CloseWaxWindow();
    end);
    table.insert(u59.OnClose, function() -- Line: 656
        -- upvalues: u58 (copy)
        local BeequipHiveView = require(game.ReplicatedStorage.Beequips.BeequipHiveView);

        for _, v in ipairs(u58.HighlightedCells) do
            if v[1] and v[2] then
                BeequipHiveView.UnhighlightCell(v[1], v[2]);
            end;
        end;

        u58.HighlightedCells = {};
    end);
    u59.AddRow(function() -- Line: 671
        -- upvalues: u58 (copy), Value (copy)
        local BeequipFile = u58.BeequipFile;

        return {
            TitleBar = {
                Name = not BeequipFile and "Error" or BeequipFile:GetTypeDef().DisplayName,
                Color = Value
            }
        };
    end);
    u59.AddRow(function() -- Line: 691
        -- upvalues: u58 (copy)
        local v60 = u58.GeneralInfoGuiBox:Clone();
        v60.BoxColor.ButtonOverlay.MouseButton1Click:Connect(function() -- Line: 700
            -- upvalues: u58 (ref)
            u58.HelpTitle = "📖 Beequip Color";
            u58.HelpText = "If a Beequip\'s color is Red, Blue, or Colorless, it may only be equipped to bees of matching color.";
            u58.HelpMenu.Open();
        end);
        v60.BoxLimit.ButtonOverlay.MouseButton1Click:Connect(function() -- Line: 706
            -- upvalues: u58 (ref)
            u58.HelpTitle = "📖 Beequip Type Limit";
            u58.HelpText = "Some types of Beequips only allow you to equip a certain number of Beequips of that type at a time.\n\nFor example, if the Limit is 1, only 1 bee in your hive may equip Beequips of that type at a time.\n\nIf the limit is inifinite (∞), there is no limit.";
            u58.HelpMenu.Open();
        end);
        v60.BoxLevel.ButtonOverlay.MouseButton1Click:Connect(function() -- Line: 712
            -- upvalues: u58 (ref)
            u58.HelpTitle = "📖 Beequip Level";
            u58.HelpText = "In order to equip a Beequip, a Bee\'s level must be greater than or equal to the Beequip\'s level.";
            u58.HelpMenu.Open();
        end);
        v60.BoxQuality.ButtonOverlay.MouseButton1Click:Connect(function() -- Line: 718
            -- upvalues: u58 (ref)
            u58.HelpTitle = "📖 Beequip Potential";
            u58.HelpText = "Each Beequip has an innate potential value that may influence the Beequip\'s stats. In general, higher potential makes better stats more likely, but that isn\'t always the case.\n\nThe potential may be random, or influenced by how the Beequip was obtained. For example, Beequips rewarded through challenges may have higher potential depending on how well you performed in the challenge.\n\nWhen applying Waxes to Beequips, the potential also influences the benefits gained through the Wax.";
            u58.HelpMenu.Open();
        end);
        v60.TagsFrame.ProtoTagBeesmas.ButtonOverlay.MouseButton1Click:Connect(function() -- Line: 724
            -- upvalues: u58 (ref)
            u58.HelpTitle = "📖 Limited: Beesmas";
            u58.HelpText = "This special seasonal Beequip can only be obtained during Beesmas events.";
            u58.HelpMenu.Open();
        end);

        return v60;
    end);
    u59.AddRow(function() -- Line: 742
        -- upvalues: u58 (copy), ScreenInfo (ref)
        local v61 = u58.ReqsBox:FetchGui();

        if not v61 then
            return nil;
        end;

        local v62 = v61:Clone();
        ScreenInfo.ResizeGui(v62);

        return v62;
    end);
    u59.AddRow(function() -- Line: 753
        -- upvalues: u58 (copy), ScreenInfo (ref)
        local v63, v64 = u58.StatsBox:FetchGui(u58);

        if not v63 then
            return nil;
        end;

        local v65 = v63:Clone();

        if v64 then
            for i, v in pairs(v64) do
                v65:FindFirstChild(v.Name).ButtonOverlay.MouseButton1Click:Connect(function() -- Line: 767
                    -- upvalues: u58 (ref), i (copy)
                    u58.HelpTitle = "📖 Ability: " .. i;
                    u58.HelpText = require(game.ReplicatedStorage.BeeAbilityDefs)()[i].Description;
                    u58.HelpMenu.Open();
                end);
            end;
        end;

        ScreenInfo.ResizeGui(v65);

        return v65;
    end);
    u59.AddRow(function() -- Line: 791
        -- upvalues: u58 (copy)
        local v66 = script.BeequipWaxRow:Clone();
        local BeequipFile = u58.BeequipFile;

        if not BeequipFile then
            return nil;
        end;

        local BeequipFile2 = require(game.ReplicatedStorage.Beequips.BeequipFile);
        local WaxHistory = BeequipFile:GetWaxHistory();

        if not WaxHistory or #WaxHistory <= 0 then
            v66.TitleBar.Text = "Waxes Used: 0";

            for i = 1, BeequipFile2.MAX_WAXES do
                local v67 = v66:FindFirstChild("WaxSlot" .. i);
                v67.FailMark.Visible = false;
                v67.SuccessMark.Visible = false;
                v67.WaxIcon.Visible = false;
                local _ = i;
            end;

            return v66;
        end;

        local v68 = #WaxHistory;
        v66.TitleBar.Text = "Waxes Used: " .. tostring(v68);
        local WaxTypes = require(game.ReplicatedStorage.WaxTypes);

        for i = 1, v68 do
            local v69 = WaxHistory[i];
            local v70 = WaxTypes.ByID(v69[1]);
            local v71 = v69[2];
            local v72 = v66:FindFirstChild("WaxSlot" .. i);
            v72.WaxIcon.Image = game.ReplicatedStorage.EggTypes[v70.Name .. "WaxIcon"].Texture;
            v72.WaxIcon.Visible = true;
            v72.FailMark.Visible = not v71;
            v72.SuccessMark.Visible = v71;
            local _ = i;
        end;

        if v68 < BeequipFile2.MAX_WAXES then
            for i = v68 + 1, BeequipFile2.MAX_WAXES do
                local v73 = v66:FindFirstChild("WaxSlot" .. i);
                v73.FailMark.Visible = false;
                v73.SuccessMark.Visible = false;
                v73.WaxIcon.Visible = false;
                local _ = i;
            end;
        end;

        return v66;
    end);
    u59.AddRow(function() -- Line: 877
        -- upvalues: u58 (copy), u59 (copy)
        return u58:CreateOptionsRow(u59);
    end);

    return u59;
end;

function u1.Toggle(p74) -- Line: 891
    return p74.Menu.Toggle();
end;

function u1.Open(p75) -- Line: 899
    return p75.Menu.Open();
end;

function u1.Close(p76) -- Line: 908
    return p76.Menu.Close();
end;

local BackgroundColor3 = script.BeequipOptionsRowCase.ButtonUnequip.BackgroundColor3;
local BorderColor3 = script.BeequipOptionsRowCase.ButtonUnequip.BorderColor3;
local u77 = 0;

local function waxPx(p78) -- Line: 934
    -- upvalues: u2 (copy)
    return math.floor(p78 * u2 + 0.5);
end;

local function waxCorner(p79, p80) -- Line: 940
    -- upvalues: u2 (copy)
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, (math.floor(p80 * u2 + 0.5)));
    UICorner.Parent = p79;

    return UICorner;
end;

local u81 = nil;

local function getWaxItemNames() -- Line: 950
    -- upvalues: u81 (ref)
    if u81 then
        return u81;
    end;

    local EggTypes = require(game.ReplicatedStorage.EggTypes);
    local v82 = {};

    for _, v in ipairs(EggTypes:GetOrderedNames()) do
        local v83 = EggTypes.Get(v);

        if v83 and v83.WaxEffect then
            table.insert(v82, v);
        end;
    end;

    u81 = v82;

    return v82;
end;

function u1.GetWaxTarget(p84) -- Line: 974
    if p84.MenuType ~= "Case" then
        return nil;
    end;

    if not p84.BeequipFile then
        return nil;
    end;

    local CaseEntry, v85 = p84:GetCaseEntry();

    if not CaseEntry then
        return nil;
    end;

    if not CaseEntry:IsEquipped() then
        return nil;
    end;

    local v86, v87 = CaseEntry:FetchBeequip(v85);

    if not (v86 and v87) then
        return nil;
    end;

    local Beequip = require(game.ReplicatedStorage.BeeStats).GetBeequip(v87);

    return Beequip and Beequip:Equals(v86) and {
        Beequip = v86,
        Bee = v87,
        X = CaseEntry.BX,
        Y = CaseEntry.BY,
        Stats = v85
    } or nil;
end;

local function getWaxesUsed(p88) -- Line: 1008
    local WaxHistory = p88:GetWaxHistory();

    return WaxHistory and #WaxHistory or 0;
end;

local function getUseWaxButtonState(p89) -- Line: 1015
    if not p89 then
        return false, "Equip To Wax";
    end;

    local BeequipFile = require(game.ReplicatedStorage.Beequips.BeequipFile);
    local WaxHistory = p89.Beequip:GetWaxHistory();

    if (WaxHistory and #WaxHistory or 0) < BeequipFile.MAX_WAXES then
        return true, "Use Wax";
    end;

    if (p89.Stats.Eggs and p89.Stats.Eggs.Turpentine or 0) > 0 then
        return true, "Use Wax";
    end;

    return false, "No Wax Slots";
end;

local function getWaxBlock(p90, p91) -- Line: 1042
    local BeequipFile = require(game.ReplicatedStorage.Beequips.BeequipFile);
    local WaxHistory = p91.Beequip:GetWaxHistory();
    local v92 = WaxHistory and #WaxHistory or 0;

    if p90 == "Turpentine" then
        return v92 <= 0 and "This Beequip has no Waxes to remove" or nil;
    end;

    if BeequipFile.MAX_WAXES <= v92 then
        return "This Beequip already has " .. BeequipFile.MAX_WAXES .. " Waxes";
    end;

    local v93 = require(game.ReplicatedStorage.WaxTypes).Get((string.gsub(p90, "Wax$", "")));
    local TypeDef = p91.Beequip:GetTypeDef();

    return v93 and (v93.DestroyOnFail and (TypeDef and TypeDef.Permanent)) and "Cannot use this wax on a Permanent Beequip" or nil;
end;

local function waxCountText(p94) -- Line: 1077
    if p94 < 10000 then
        return "x" .. tostring(p94);
    end;

    for _, v in ipairs({ { 1000000000000, "T" }, { 1000000000, "B" }, { 1000000, "M" }, { 1000, "k" } }) do
        if v[1] <= p94 then
            local v95 = p94 / v[1];

            if v95 < 10 then
                return "x" .. string.format("%.1f", math.floor(v95 * 10) / 10) .. v[2];
            end;

            local math_floor_ret = math.floor(v95);

            return "x" .. tostring(math_floor_ret) .. v[2];
        end;
    end;

    return "x" .. tostring(p94);
end;

local function buildWaxButton(p96, u97, p98, u99) -- Line: 1103
    -- upvalues: u2 (copy), BackgroundColor3 (copy), BorderColor3 (copy), TextColor3 (copy), waxCountText (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Name = p96;
    TextButton.Text = "";
    TextButton.Size = UDim2.new(0, math.floor(46 * u2 + 0.5), 0, (math.floor(49 * u2 + 0.5)));
    TextButton.BackgroundColor3 = BackgroundColor3;
    TextButton.BorderSizePixel = 0;
    TextButton.AutoButtonColor = true;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, (math.floor(8 * u2 + 0.5)));
    UICorner.Parent = TextButton;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Name = "Border";
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Color = BorderColor3;
    local math_floor_ret = math.floor(2 * u2 + 0.5);
    UIStroke.Thickness = math.max(1, math_floor_ret);
    UIStroke.Parent = TextButton;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Icon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0);
    ImageLabel.Size = UDim2.new(0.9, 0, 0.9, 0);
    local v100 = game.ReplicatedStorage.EggTypes:FindFirstChild(p96 .. "Icon");

    if v100 then
        ImageLabel.Image = v100.Texture;
    end;

    ImageLabel.Parent = TextButton;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Count";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AnchorPoint = Vector2.new(1, 1);
    TextLabel.Position = UDim2.new(1, -math.floor(3 * u2 + 0.5), 1, -math.floor(1 * u2 + 0.5));
    TextLabel.Size = UDim2.new(1, -math.floor(5 * u2 + 0.5), 0, (math.floor(16 * u2 + 0.5)));
    TextLabel.Font = Enum.Font.SourceSansBold;
    TextLabel.TextSize = math.floor(16 * u2 + 0.5);
    TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel.TextColor3 = Color3.fromRGB(243, 243, 251);
    TextLabel.TextStrokeColor3 = TextColor3;
    TextLabel.TextStrokeTransparency = 0;
    TextLabel.Text = waxCountText(p98);
    TextLabel.Parent = TextButton;

    if u99 then
        TextButton.AutoButtonColor = false;
        TextButton.BackgroundTransparency = 0.75;
        UIStroke.Transparency = 0.6;
        ImageLabel.ImageTransparency = 0.6;
        TextLabel.TextTransparency = 0.5;
        TextLabel.TextStrokeTransparency = 0.75;
    end;

    require(game.ReplicatedStorage.Gui.MouseoverBox).Register(TextButton, function() -- Line: 1164
        -- upvalues: u99 (copy), u97 (copy)
        local v101 = u99 or u97.Description;

        if v101 then
            return u97.DisplayName .. "\n" .. v101;
        end;

        return u97.DisplayName;
    end);

    return TextButton;
end;

local function buildWaxWindow(u102, p103) -- Line: 1177
    -- upvalues: u2 (copy), TextColor3 (copy)
    local Color3_new_ret = Color3.new(0, 0, 0);
    local Value = script.MenuColor.Value;
    local Content = p103:FindFirstChild("Content");
    local v104 = Content and Content.BackgroundColor3 or Value:lerp(Color3_new_ret, 0.2);
    local v105 = Content and Content.BorderColor3 or v104:lerp(Color3_new_ret, 0.2);
    local math_floor_ret = math.floor(2 * u2 + 0.5);
    local math_max_ret = math.max(1, math_floor_ret);
    local math_floor_ret2 = math.floor(36 * u2 + 0.5);
    local Frame = Instance.new("Frame");
    Frame.Name = "WaxWindow";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.AnchorPoint = Vector2.new(0, 1);
    Frame.Active = true;
    Frame.ZIndex = 10;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Border";
    Frame2.BackgroundColor3 = v105;
    Frame2.BorderSizePixel = 0;
    Frame2.Position = UDim2.new(0, -math_max_ret, 0, -math_max_ret);
    Frame2.Size = UDim2.new(1, math_max_ret * 2, 1, math_max_ret * 2);
    Frame2.ZIndex = 1;
    Frame2.Parent = Frame;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, (math.floor(12 * u2 + 0.5)));
    UICorner.Parent = Frame2;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "BorderTop";
    Frame3.BackgroundColor3 = v105;
    Frame3.BorderSizePixel = 0;
    Frame3.Position = UDim2.new(0, -math_max_ret, 0, -math_max_ret);
    Frame3.Size = UDim2.new(1, math_max_ret * 2, 0, math_floor_ret2 + math_max_ret);
    Frame3.ZIndex = 1;
    Frame3.Parent = Frame;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Body";
    Frame4.BackgroundColor3 = v104;
    Frame4.BorderSizePixel = 0;
    Frame4.Position = UDim2.new(0, 0, 0, math_floor_ret2);
    Frame4.Size = UDim2.new(1, 0, 1, -math_floor_ret2);
    Frame4.ZIndex = 2;
    Frame4.Parent = Frame;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, (math.floor(10 * u2 + 0.5)));
    UICorner2.Parent = Frame4;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "BodyTop";
    Frame5.BackgroundColor3 = v104;
    Frame5.BorderSizePixel = 0;
    Frame5.Position = UDim2.new(0, 0, 0, math_floor_ret2);
    Frame5.Size = UDim2.new(1, 0, 0, (math.floor(10 * u2 + 0.5)));
    Frame5.ZIndex = 2;
    Frame5.Parent = Frame;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundColor3 = Value;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Size = UDim2.new(1, 0, 0, math_floor_ret2);
    TextLabel.Font = Enum.Font.Highway;
    TextLabel.TextSize = math.floor(24 * u2 + 0.5);
    TextLabel.TextColor3 = TextColor3;
    TextLabel.Text = "Use Wax";
    TextLabel.ZIndex = 3;
    TextLabel.Parent = Frame;
    local TitleBar = game.ReplicatedStorage.Menus:FindFirstChild("TitleBar");
    local v106;

    if TitleBar then
        v106 = TitleBar:FindFirstChild("XBoxShade");
    else
        v106 = TitleBar;
    end;

    if TitleBar then
        TitleBar = TitleBar:FindFirstChild("XBox");
    end;

    if v106 and TitleBar then
        local math_floor_ret3 = math.floor(26 * u2 + 0.5);
        local math_floor_ret4 = math.floor(23 * u2 + 0.5);
        local v107 = math_floor_ret4 + math.floor(4 * u2 + 0.5);
        local math_floor_ret5 = math.floor((math_floor_ret2 - v107) / 2);
        local math_floor_ret6 = math.floor(7 * u2 + 0.5);

        local function placeXPiece(p108, p109, p110) -- Line: 1267
            -- upvalues: math_floor_ret6 (copy), math_floor_ret5 (copy), math_floor_ret3 (copy), u2 (ref), Frame (copy)
            p108.AnchorPoint = Vector2.new(1, 0);
            p108.Position = UDim2.new(1, -math_floor_ret6, 0, math_floor_ret5);
            p108.Size = UDim2.new(0, math_floor_ret3, 0, p109);
            p108.ZIndex = p110;
            local v111 = p108:FindFirstChildWhichIsA("UICorner");

            if v111 then
                v111.CornerRadius = UDim.new(0, (math.floor(6 * u2 + 0.5)));
            end;

            p108.Parent = Frame;
        end;

        placeXPiece(v106:Clone(), v107, 4);
        placeXPiece(TitleBar:Clone(), math_floor_ret4, 5);
    end;

    local TextButton = Instance.new("TextButton");
    TextButton.Name = "CloseButton";
    TextButton.BackgroundTransparency = 1;
    TextButton.Text = "";
    TextButton.AnchorPoint = Vector2.new(1, 0);
    TextButton.Position = UDim2.new(1, 0, 0, 0);
    TextButton.Size = UDim2.new(0, math.floor(44 * u2 + 0.5), 0, math_floor_ret2);
    TextButton.ZIndex = 6;
    TextButton.Parent = Frame;
    TextButton.MouseButton1Click:Connect(function() -- Line: 1295
        -- upvalues: u102 (copy)
        u102:CloseWaxWindow();
    end);
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Buttons";
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.Position = UDim2.new(0, 0, 0, math_floor_ret2);
    Frame6.Size = UDim2.new(1, 0, 1, -math_floor_ret2);
    Frame6.ZIndex = 3;
    Frame6.Parent = Frame;

    return Frame;
end;

function u1.WaxWindowIsOpen(p112) -- Line: 1314
    local v113;

    if p112.WaxWindow == nil then
        v113 = false;
    else
        v113 = p112.WaxWindow.Parent ~= nil;
    end;

    return v113;
end;

function u1.CloseWaxWindow(p114) -- Line: 1319
    local WaxWindow = p114.WaxWindow;
    p114.WaxWindow = nil;
    p114.WaxWindowShown = nil;

    if WaxWindow then
        WaxWindow:Destroy();
    end;
end;

function u1.OpenWaxWindow(p115) -- Line: 1333
    -- upvalues: buildWaxWindow (copy)
    p115:CloseWaxWindow();

    if not p115:GetWaxTarget() then
        return;
    end;

    local v116 = p115.Menu and p115.Menu.Frame;

    if not v116 then
        return;
    end;

    local v117 = buildWaxWindow(p115, v116);
    v117.Parent = v116;
    p115.WaxWindow = v117;
    p115:UpdateWaxWindow();
end;

function u1.PlaceWaxWindow(p118) -- Line: 1355
    -- upvalues: u2 (copy), u3 (copy)
    local WaxWindow = p118.WaxWindow;
    local v119 = p118.Menu and p118.Menu.Frame;

    if not (WaxWindow and v119) then
        return;
    end;

    local math_floor_ret = math.floor(10 * u2 + 0.5);
    local math_floor_ret2 = math.floor(4 * u2 + 0.5);
    local v120 = v119:FindFirstAncestorWhichIsA("LayerCollector");
    local Parent = v119.Parent;

    if v120 and (Parent and Parent:IsA("GuiObject")) then
        local AbsolutePosition = v120.AbsolutePosition;
        local Offset = WaxWindow.Size.X.Offset;
        local Offset2 = WaxWindow.Size.Y.Offset;
        local v121 = Parent.AbsolutePosition.X - AbsolutePosition.X + v119.AbsoluteSize.X;
        local v122 = v120.AbsoluteSize.X - v121 - Offset - math.floor(4 * u2 + 0.5);
        math_floor_ret = math.min(math_floor_ret, v122);
        local v123 = v121 + math_floor_ret;
        local v124 = v123 + Offset;
        local v125 = v119.AbsolutePosition.Y - AbsolutePosition.Y + v119.AbsoluteSize.Y;

        for _, v in ipairs(u3) do
            local v126 = v120:FindFirstChild(v);

            if v126 and (v126:IsA("GuiObject") and v126.Visible) then
                for _, child in ipairs(v126:GetChildren()) do
                    if child:IsA("GuiObject") and child.Visible then
                        local v127 = child.AbsolutePosition.X - AbsolutePosition.X;
                        local v128 = child.AbsolutePosition.Y - AbsolutePosition.Y;

                        if v127 < v124 and v123 < v127 + child.AbsoluteSize.X then
                            local v129 = v125 - v128 + math.floor(8 * u2 + 0.5);
                            math_floor_ret2 = math.max(math_floor_ret2, v129);
                        end;
                    end;
                end;
            end;
        end;

        local v130 = v119.AbsoluteSize.Y - Offset2 - math.floor(4 * u2 + 0.5);
        local math_floor_ret3 = math.floor(4 * u2 + 0.5);
        local math_min_ret = math.min(math_floor_ret2, v130);
        math_floor_ret2 = math.max(math_floor_ret3, math_min_ret);
    end;

    WaxWindow.Position = UDim2.new(1, math_floor_ret, 1, -math_floor_ret2);
end;

function u1.ToggleWaxWindow(p131) -- Line: 1412
    if p131:WaxWindowIsOpen() then
        p131:CloseWaxWindow();

        return;
    end;

    p131:OpenWaxWindow();
end;

function u1.UpdateWaxWindow(u132) -- Line: 1423
    -- upvalues: getWaxItemNames (copy), getWaxBlock (copy), u2 (copy), TextColor3 (copy), buildWaxButton (copy)
    local WaxWindow = u132.WaxWindow;

    if not WaxWindow then
        return;
    end;

    if not WaxWindow.Parent then
        u132:CloseWaxWindow();

        return;
    end;

    local WaxTarget = u132:GetWaxTarget();

    if not WaxTarget then
        u132:CloseWaxWindow();

        return;
    end;

    local EggTypes = require(game.ReplicatedStorage.EggTypes);
    local v133 = WaxTarget.Stats.Eggs or {};
    local v134 = {};
    local v135 = {};

    for _, v in ipairs((getWaxItemNames())) do
        local v136 = v133[v];

        if v136 and v136 > 0 then
            local v137 = {
                Name = v,
                Def = EggTypes.Get(v),
                Count = v136,
                BlockedReason = getWaxBlock(v, WaxTarget)
            };
            table.insert(v134, v137);
            local v138 = v .. ":" .. tostring(v136) .. ":" .. tostring(v137.BlockedReason);
            table.insert(v135, v138);
        end;
    end;

    local table_concat_ret = table.concat(v135, "|");

    if u132.WaxWindowShown == table_concat_ret then
        return;
    end;

    u132.WaxWindowShown = table_concat_ret;
    local Buttons = WaxWindow.Buttons;
    Buttons:ClearAllChildren();
    local v139 = #v134;
    local math_ceil_ret = math.ceil(v139 / 5);
    local math_max_ret = math.max(1, math_ceil_ret);
    local math_floor_ret = math.floor(290 * u2 + 0.5);
    local math_floor_ret2 = math.floor(14 * u2 + 0.5);
    local math_floor_ret3 = math.floor(46 * u2 + 0.5);
    local math_floor_ret4 = math.floor(49 * u2 + 0.5);
    local math_floor_ret5 = math.floor(8 * u2 + 0.5);
    WaxWindow.Size = UDim2.new(0, math_floor_ret, 0, math.floor(36 * u2 + 0.5) + (math_floor_ret2 * 2 + math_max_ret * math_floor_ret4 + (math_max_ret - 1) * math_floor_ret5));
    u132:PlaceWaxWindow();

    if v139 ~= 0 then
        local v140 = 1;

        for i = 1, math_max_ret do
            local math_ceil_ret2 = math.ceil((v139 - (v140 - 1)) / (math_max_ret - i + 1));
            local math_floor_ret6 = math.floor((math_floor_ret - (math_ceil_ret2 * math_floor_ret3 + (math_ceil_ret2 - 1) * math_floor_ret5)) / 2);
            local v141 = math_floor_ret2 + (i - 1) * (math_floor_ret4 + math_floor_ret5);
            local _ = i;

            for i2 = 1, math_ceil_ret2 do
                local u142 = v134[v140];
                v140 = v140 + 1;
                local u143 = buildWaxButton(u142.Name, u142.Def, u142.Count, u142.BlockedReason);
                u143.Position = UDim2.new(0, math_floor_ret6 + (i2 - 1) * (math_floor_ret3 + math_floor_ret5), 0, v141);
                u143.Parent = Buttons;
                u143.MouseButton1Click:Connect(function() -- Line: 1525
                    -- upvalues: u143 (copy), u132 (copy), u142 (copy)
                    if not u143.AutoButtonColor then
                        return;
                    end;

                    u132:UseWax(u142.Name);
                end);
                local _ = i2;
            end;
        end;

        return;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "NoWaxes";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Position = UDim2.new(0, math_floor_ret2, 0, 0);
    TextLabel.Size = UDim2.new(1, -math_floor_ret2 * 2, 1, 0);
    TextLabel.Font = Enum.Font.Highway;
    TextLabel.TextSize = math.floor(18 * u2 + 0.5);
    TextLabel.TextColor3 = TextColor3;
    TextLabel.TextWrapped = true;
    TextLabel.Text = "You don\'t have any Waxes";
    TextLabel.Parent = Buttons;
end;

function u1.RefreshAfterWax(p144) -- Line: 1537
    local WaxTarget = p144:GetWaxTarget();

    if WaxTarget then
        p144:SetBeequipFile(WaxTarget.Beequip);
        local Menu = p144.Menu;

        if Menu and (Menu.IsOpen and Menu.Frame) then
            local Content = Menu.Frame:FindFirstChild("Content");
            local v145;

            if Content then
                v145 = Content.CanvasPosition;
            else
                v145 = Content;
            end;

            Menu.ConstructContent();

            if Content and (Content.Parent and v145) then
                Content.CanvasPosition = v145;
            end;
        end;

        p144:UpdateWaxWindow();

        return;
    end;

    p144:CloseWaxWindow();
    local CaseEntry, v146 = p144:GetCaseEntry();
    local v147;

    if CaseEntry == nil then
        v147 = false;
    else
        v147 = CaseEntry:FetchBeequip(v146) ~= nil;
    end;

    if not v147 and (p144.Menu and p144.Menu.IsOpen) then
        p144.Menu.Close();
    end;
end;

local function useWaxNow(p148, p149) -- Line: 1576
    -- upvalues: getWaxBlock (copy), u77 (ref)
    local v150 = require(game.ReplicatedStorage.EggTypes).Get(p149);

    if not (v150 and v150.WaxEffect) then
        return;
    end;

    local WaxTarget = p148:GetWaxTarget();

    if not WaxTarget then
        return;
    end;

    local v151 = WaxTarget.Stats.Eggs and WaxTarget.Stats.Eggs[p149];

    if not v151 or v151 <= 0 then
        return;
    end;

    if getWaxBlock(p149, WaxTarget) then
        return;
    end;

    local TypeDef = WaxTarget.Beequip:GetTypeDef();

    if not TypeDef then
        return;
    end;

    if not require(game.ReplicatedStorage.HiveReach).ClientCheck("use " .. (v150.DisplayName or p149)) then
        return;
    end;

    local QuestionBox = require(game.ReplicatedStorage.Gui.QuestionBox);
    local v152 = "Use the " .. v150.DisplayName .. " on " .. tostring(WaxTarget.Bee.Type) .. " Bee\'s " .. tostring(TypeDef.DisplayName) .. "?";

    if not QuestionBox.Ask(v152) then
        return;
    end;

    local v153 = u77 + 0.6 - os.clock();

    if v153 > 0 then
        task.wait(v153);
    end;

    local WaxTarget2 = p148:GetWaxTarget();

    if not WaxTarget2 then
        return;
    end;

    if WaxTarget2.X ~= WaxTarget.X or WaxTarget2.Y ~= WaxTarget.Y then
        return;
    end;

    if not WaxTarget2.Beequip:Equals(WaxTarget.Beequip) then
        return;
    end;

    local Events = require(game.ReplicatedStorage.Events);
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    u77 = os.clock();
    local v154, v155, v156, v157, v158 = Events.ClientCall("ConstructHiveCellFromEgg", WaxTarget.X, WaxTarget.Y, p149, 1, false, nil);

    if v155 then
        ClientStatCache:Set({ "Eggs", p149 }, v154);
        ClientStatCache:Set("DiscoveredBees", v157);
        ClientStatCache:Set("Honeycomb", v156);
        ClientStatCache:Set({ "Totals", "EggUses" }, v158);
        require(game.ReplicatedStorage.GateManager).UpdateGateColors();
    end;

    p148:RefreshAfterWax();
end;

function u1.UseWax(p159, p160) -- Line: 1640
    -- upvalues: useWaxNow (copy)
    if p159.WaxBusy then
        return;
    end;

    p159.WaxBusy = true;
    local success, result = pcall(useWaxNow, p159, p160);
    p159.WaxBusy = false;

    if not success then
        warn("BeequipInspector, Use Wax: " .. tostring(result));
    end;
end;

function u1.UpdateOptionsRow(p161) -- Line: 1658
    local OptionsRow = p161.OptionsRow;

    if not OptionsRow then
        return;
    end;

    if not p161.BeequipFile then
        return;
    end;

    local v162 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v162 then
        return;
    end;

    local function fadeButton(p163) -- Line: 1670
        p163.BackgroundTransparency = 0.75;
        p163.TextTransparency = 0.5;
        p163.AutoButtonColor = false;
    end;

    local function unfadeButton(p164) -- Line: 1676
        p164.BackgroundTransparency = 0;
        p164.TextTransparency = 0;
        p164.AutoButtonColor = true;
    end;

    local ButtonUseWax = OptionsRow:FindFirstChild("ButtonUseWax");

    if ButtonUseWax then
        local WaxTarget = p161:GetWaxTarget();
        local v165, v166;

        if WaxTarget then
            local BeequipFile = require(game.ReplicatedStorage.Beequips.BeequipFile);
            local WaxHistory = WaxTarget.Beequip:GetWaxHistory();

            if (WaxHistory and #WaxHistory or 0) >= BeequipFile.MAX_WAXES then
                if (WaxTarget.Stats.Eggs and WaxTarget.Stats.Eggs.Turpentine or 0) > 0 then
                    v165 = true;
                    v166 = "Use Wax";
                else
                    v165 = false;
                    v166 = "No Wax Slots";
                end;
            else
                v165 = true;
                v166 = "Use Wax";
            end;
        else
            v165 = false;
            v166 = "Equip To Wax";
        end;

        if v165 then
            ButtonUseWax.BackgroundTransparency = 0;
            ButtonUseWax.TextTransparency = 0;
            ButtonUseWax.AutoButtonColor = true;
        else
            ButtonUseWax.BackgroundTransparency = 0.75;
            ButtonUseWax.TextTransparency = 0.5;
            ButtonUseWax.AutoButtonColor = false;
            p161:CloseWaxWindow();
        end;

        ButtonUseWax.Text = v166;
    end;

    local v167;

    if p161.MenuType == "Case" then
        local CaseEntry, v168 = p161:GetCaseEntry();

        if not CaseEntry then
            return;
        end;

        v167 = CaseEntry:FetchBeequip(v168);
    else
        local BeequipFile = p161.BeequipFile;
        v167 = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(BeequipFile);
    end;

    local v169 = require(game.ReplicatedStorage.Beequips).PlayerStatsToEmptyCaseEntry(v162) ~= nil;
    local v170 = #v162.Beequips.Storage < v162.Beequips.StorageSize;
    local ButtonPutInCase = OptionsRow:FindFirstChild("ButtonPutInCase");

    if ButtonPutInCase then
        if v169 then
            ButtonPutInCase.BackgroundTransparency = 0;
            ButtonPutInCase.TextTransparency = 0;
            ButtonPutInCase.AutoButtonColor = true;
            ButtonPutInCase.Text = "Add To Case";
        else
            ButtonPutInCase.BackgroundTransparency = 0.75;
            ButtonPutInCase.TextTransparency = 0.5;
            ButtonPutInCase.AutoButtonColor = false;

            if v162.Beequips.CaseSize == 0 then
                ButtonPutInCase.Text = "No Beequip Case";
            else
                ButtonPutInCase.Text = "Case Is Full";
            end;
        end;
    end;

    local ButtonKeep = OptionsRow:FindFirstChild("ButtonKeep");

    if ButtonKeep then
        if v169 or v170 then
            ButtonKeep.BackgroundTransparency = 0;
            ButtonKeep.TextTransparency = 0;
            ButtonKeep.AutoButtonColor = true;
            ButtonKeep.Text = "Keep";
        else
            ButtonKeep.BackgroundTransparency = 0.75;
            ButtonKeep.TextTransparency = 0.5;
            ButtonKeep.AutoButtonColor = false;
            ButtonKeep.Text = "Storage Full";
        end;
    end;

    local ButtonUnequip = OptionsRow:FindFirstChild("ButtonUnequip");

    if ButtonUnequip then
        local CaseEntry = p161:GetCaseEntry();

        if CaseEntry then
            CaseEntry = CaseEntry:IsEquipped();
        end;

        if CaseEntry then
            ButtonUnequip.BackgroundTransparency = 0;
            ButtonUnequip.TextTransparency = 0;
            ButtonUnequip.AutoButtonColor = true;
            ButtonUnequip.Text = "Unequip";
        else
            ButtonUnequip.BackgroundTransparency = 0.75;
            ButtonUnequip.TextTransparency = 0.5;
            ButtonUnequip.AutoButtonColor = false;
            ButtonUnequip.Text = "Not Equipped";
        end;
    end;

    local ButtonStorage = OptionsRow:FindFirstChild("ButtonStorage");

    if ButtonStorage then
        local v171;

        if p161.MenuType == "Case" then
            local CaseEntry, v172 = p161:GetCaseEntry();

            if not CaseEntry then
                return;
            end;

            v171 = CaseEntry:FetchBeequip(v172);
        else
            local BeequipFile = p161.BeequipFile;
            v171 = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(BeequipFile);
        end;

        if v170 or v171:GetTypeDef().Permanent then
            ButtonStorage.BackgroundTransparency = 0;
            ButtonStorage.TextTransparency = 0;
            ButtonStorage.AutoButtonColor = true;
            ButtonStorage.Text = "Put In Storage";
        else
            ButtonStorage.BackgroundTransparency = 0.75;
            ButtonStorage.TextTransparency = 0.5;
            ButtonStorage.AutoButtonColor = false;
            ButtonStorage.Text = "Storage Full";
        end;
    end;

    local ButtonDiscard = OptionsRow:FindFirstChild("ButtonDiscard");

    if ButtonDiscard then
        if v167 and v167:GetTypeDef().Permanent then
            ButtonDiscard.BackgroundTransparency = 0.75;
            ButtonDiscard.TextTransparency = 0.5;
            ButtonDiscard.AutoButtonColor = false;
            ButtonDiscard.Text = "Permanent";

            return;
        end;

        ButtonDiscard.BackgroundTransparency = 0;
        ButtonDiscard.TextTransparency = 0;
        ButtonDiscard.AutoButtonColor = true;
        ButtonDiscard.Text = "Discard";
    end;
end;

function u1.Update(p173) -- Line: 1811
    p173:UpdateOptionsRow();
    p173:UpdateWaxWindow();
end;

return u1;