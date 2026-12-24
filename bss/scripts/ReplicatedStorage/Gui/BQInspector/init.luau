-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local script_BeequipGeneralInfoBox = script.BeequipGeneralInfoBox;
local Size = script.BeequipGeneralInfoBoxSmall.Size;
local Size2 = script_BeequipGeneralInfoBox.Size;
local TextColor3 = script_BeequipGeneralInfoBox.BoxColor.TextLabel.TextColor3;
local _ = script.OnlyFor;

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

function u1.new(p2) -- Line: 50
    -- upvalues: script_BeequipGeneralInfoBox (copy), u1 (copy)
    local BeequipStatsBox = require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipStatsBox);
    local BeequipReqsBox = require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipReqsBox);
    local v3 = {
        BeequipFile = nil,
        GeneralInfoGuiBox = script_BeequipGeneralInfoBox:Clone(),
        StatsBox = BeequipStatsBox.new(nil, true),
        ReqsBox = BeequipReqsBox.new(nil, true)
    };
    setmetatable(v3, u1);

    if p2 then
        v3:SetBeequipFile(p2);
    end;

    return v3;
end;

function u1.SetBeequipFile(p4, p5) -- Line: 79
    -- upvalues: TextColor3 (copy), Size2 (copy), Size (copy)
    if p4.BeequipFile == p5 then
        return;
    end;

    p4.BeequipFile = p5;
    p4.StatsBox:SetBeequipFile(p5);
    p4.ReqsBox:SetBeequipFile(p5);
    local TypeDef = p5:GetTypeDef();
    local GeneralInfoGuiBox = p4.GeneralInfoGuiBox;
    GeneralInfoGuiBox.BoxIcon.Icon.Image = TypeDef.Icon;
    GeneralInfoGuiBox.BoxLevel.TextLabel.Text = TypeDef.Requirements.Lvl or 1;
    local EquipLimit = TypeDef.EquipLimit;

    if EquipLimit then
        GeneralInfoGuiBox.BoxLimit.TextLabel.Text = tostring(EquipLimit);
    else
        GeneralInfoGuiBox.BoxLimit.TextLabel.Text = "∞";
    end;

    local v6 = (p5:GetQuality() or 0.5) / 0.2 + 0.5;
    local math_floor_ret = math.floor(v6);
    local v7 = 5 - math_floor_ret;
    local v8 = "";

    while math_floor_ret > 0 do
        v8 = v8 .. "★";
        math_floor_ret = math_floor_ret - 1;
    end;

    while v7 > 0 do
        v8 = v8 .. "☆";
        v7 = v7 - 1;
    end;

    GeneralInfoGuiBox.BoxQuality.TextLabel.Text = v8;
    local BoxColor = GeneralInfoGuiBox.BoxColor;
    local Color = TypeDef.Requirements.Color;
    local v9 = not Color and "Any" or (Color == "None" and "Colorless" or Color);
    local v10 = 0;
    local v11, v12;

    if v9 == "Red" then
        v11 = Color3.fromRGB(252, 72, 47);
        v12 = Color3.new(1, 1, 1):lerp(v11, 0.25);
    elseif v9 == "Blue" then
        v11 = Color3.fromRGB(86, 165, 255);
        v12 = Color3.new(1, 1, 1):lerp(v11, 0.25);
    elseif v9 == "Colorless" then
        v11 = Color3.new(1, 1, 1);
        v12 = Color3.new(1, 1, 1);
    else
        v11 = Color3.fromRGB(133, 146, 154);
        v12 = Color3.new(1, 1, 1);
        v10 = 0.5;
    end;

    BoxColor.BackgroundColor3 = v11;
    BoxColor.BackgroundTransparency = v10;
    local TextLabel = BoxColor.TextLabel;
    TextLabel.Text = v9;
    TextLabel.TextColor3 = v12;

    if v9 == "Any" then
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

function u1.ConstructGui(p13) -- Line: 213
    local Frame = Instance.new("Frame");
    Frame.BackgroundTransparency = 0;
    local v14 = p13.GeneralInfoGuiBox:Clone();
    Frame.Size = v14.Size + UDim2.new(0, 8, 0, 0);
    local BeequipFile = p13.BeequipFile;
    local v15 = not BeequipFile and "Error" or BeequipFile:GetTypeDef().DisplayName;
    local u16 = 0;

    local function pushRow(p17) -- Line: 236
        -- upvalues: Frame (copy), u16 (ref)
        p17.Parent = Frame;
        local Size3 = p17.Size;
        p17.Position = UDim2.new(0, (Frame.Size.X.Offset - p17.Size.X.Offset) / 2, 0, u16);
        u16 = u16 + (Size3.Y.Offset + 4);
    end;

    v14.Parent = Frame;
    local Size3 = v14.Size;
    v14.Position = UDim2.new(0, (Frame.Size.X.Offset - v14.Size.X.Offset) / 2, 0, u16);
    u16 = u16 + (Size3.Y.Offset + 4);
    local v18 = p13.ReqsBox:FetchGui();

    if v18 then
        local v19 = v18:Clone();
        v19.Parent = Frame;
        local Size4 = v19.Size;
        v19.Position = UDim2.new(0, (Frame.Size.X.Offset - v19.Size.X.Offset) / 2, 0, u16);
        u16 = u16 + (Size4.Y.Offset + 4);
    end;

    local v20, _ = p13.StatsBox:FetchGui(p13);

    if v20 then
        local v21 = v20:Clone();
        v21.Parent = Frame;
        local Size4 = v21.Size;
        v21.Position = UDim2.new(0, (Frame.Size.X.Offset - v21.Size.X.Offset) / 2, 0, u16);
        u16 = u16 + (Size4.Y.Offset + 4);
    end;

    local WaxHistoryRow = p13:GetWaxHistoryRow();

    if WaxHistoryRow then
        local v22 = WaxHistoryRow:Clone();
        v22.Parent = Frame;
        local Size4 = v22.Size;
        v22.Position = UDim2.new(0, (Frame.Size.X.Offset - v22.Size.X.Offset) / 2, 0, u16);
        u16 = u16 + (Size4.Y.Offset + 4);
    end;

    Frame.Size = UDim2.new(0, Frame.Size.X.Offset, 0, u16);
    p13.Frame = Frame;

    return Frame, v15;
end;

function u1.GetWaxHistoryRow(p23) -- Line: 290
    local v24 = script.BeequipWaxRow:Clone();
    local BeequipFile = p23.BeequipFile;

    if not BeequipFile then
        return nil;
    end;

    local BeequipFile2 = require(game.ReplicatedStorage.Beequips.BeequipFile);
    local WaxHistory = BeequipFile:GetWaxHistory();

    if not WaxHistory or #WaxHistory <= 0 then
        v24.TitleBar.Text = "Waxes Used: 0";

        for i = 1, BeequipFile2.MAX_WAXES do
            local v25 = v24:FindFirstChild("WaxSlot" .. i);
            v25.FailMark.Visible = false;
            v25.SuccessMark.Visible = false;
            v25.WaxIcon.Visible = false;
            local _ = i;
        end;

        return v24;
    end;

    local v26 = #WaxHistory;
    v24.TitleBar.Text = "Waxes Used: " .. tostring(v26);
    local WaxTypes = require(game.ReplicatedStorage.WaxTypes);

    for i = 1, v26 do
        local v27 = WaxHistory[i];
        local v28 = WaxTypes.ByID(v27[1]);
        local v29 = v27[2];
        local v30 = v24:FindFirstChild("WaxSlot" .. i);
        v30.WaxIcon.Image = game.ReplicatedStorage.EggTypes[v28.Name .. "WaxIcon"].Texture;
        v30.WaxIcon.Visible = true;
        v30.FailMark.Visible = not v29;
        v30.SuccessMark.Visible = v29;
        local _ = i;
    end;

    if v26 < BeequipFile2.MAX_WAXES then
        for i = v26 + 1, BeequipFile2.MAX_WAXES do
            local v31 = v24:FindFirstChild("WaxSlot" .. i);
            v31.FailMark.Visible = false;
            v31.SuccessMark.Visible = false;
            v31.WaxIcon.Visible = false;
            local _ = i;
        end;
    end;

    return v24;
end;

return u1;