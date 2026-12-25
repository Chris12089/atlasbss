-- Decompiled with Potassium's decompiler.

local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local v1 = {};

local function px(p2) -- Line: 59
    -- upvalues: ScreenInfo (copy)
    local v3 = p2 * ScreenInfo.GetTileScale() + 0.5;

    return math.floor(v3);
end;

local function findQuestionBox() -- Line: 67
    -- upvalues: ScreenInfo (copy)
    local ScreenGui = ScreenInfo.GetScreenGui();

    if ScreenGui then
        ScreenGui = ScreenGui:FindFirstChild("QuestionBox");
    end;

    return ScreenGui;
end;

local function yOf(p4, p5) -- Line: 77
    return p4.Position.Y.Scale * p5 + p4.Position.Y.Offset;
end;

local function addPictures(u6, p7) -- Line: 83
    -- upvalues: ScreenInfo (copy)
    local TextBox = u6.TextBox;
    local YesButton = u6.YesButton;
    local NoButton = u6.NoButton;
    local u8 = {
        BoxSize = u6.Size,
        TextPosition = TextBox.Position,
        YesPosition = YesButton.Position,
        NoPosition = NoButton.Position
    };
    local Offset = u6.Size.Y.Offset;
    local v9 = TextBox.Position.Y.Scale * Offset + TextBox.Position.Y.Offset;
    local Offset2 = TextBox.Size.Y.Offset;
    local Offset3 = YesButton.Size.Y.Offset;
    local v10 = Offset - (YesButton.Position.Y.Scale * Offset + YesButton.Position.Y.Offset) - Offset3;
    local v11 = #p7;
    local Offset4 = u6.Size.X.Offset;
    local v12 = 20 * ScreenInfo.GetTileScale() + 0.5;
    local v13 = Offset4 - math.floor(v12) * 2;
    local v14 = 10 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret = math.floor(v14);
    local v15 = 64 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret2 = math.floor(v15);
    local math_floor_ret3 = math.floor((v13 - math_floor_ret * (v11 - 1)) / v11);
    local math_min_ret = math.min(math_floor_ret2, math_floor_ret3);
    local v16 = 10 * ScreenInfo.GetTileScale() + 0.5;
    local v17 = v9 + Offset2 + math.floor(v16);
    local v18 = 10 * ScreenInfo.GetTileScale() + 0.5;
    local v19 = v17 + math_min_ret + math.floor(v18);
    local Frame = Instance.new("Frame");
    Frame.Name = "StickerRow";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0.5, 0);
    Frame.Position = UDim2.new(0.5, 0, 0, v17);
    Frame.Size = UDim2.new(0, v13, 0, math_min_ret);
    Frame.ZIndex = TextBox.ZIndex;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, math_floor_ret);
    UIListLayout.Parent = Frame;

    for i, v in ipairs(p7) do
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Sticker" .. i;
        Frame2.LayoutOrder = i;
        Frame2.Size = UDim2.new(0, math_min_ret, 0, math_min_ret);
        Frame2.BackgroundColor3 = TextBox.BackgroundColor3;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = TextBox.ZIndex;
        local UICorner = Instance.new("UICorner");
        local UDim_new = UDim.new;
        local v20 = 8 * ScreenInfo.GetTileScale() + 0.5;
        UICorner.CornerRadius = UDim_new(0, (math.floor(v20)));
        UICorner.Parent = Frame2;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Picture";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0);
        ImageLabel.Size = UDim2.new(0.86, 0, 0.86, 0);
        ImageLabel.ScaleType = Enum.ScaleType.Fit;
        ImageLabel.Image = v.Image or "";
        ImageLabel.ZIndex = TextBox.ZIndex + 1;
        ImageLabel.Parent = Frame2;

        if v.Amount > 1 then
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Count";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.AnchorPoint = Vector2.new(1, 1);
            local UDim2_new = UDim2.new;
            local v21 = 4 * ScreenInfo.GetTileScale() + 0.5;
            local v22 = -math.floor(v21);
            local v23 = 1 * ScreenInfo.GetTileScale() + 0.5;
            TextLabel.Position = UDim2_new(1, v22, 1, -math.floor(v23));
            local UDim2_new2 = UDim2.new;
            local v24 = 8 * ScreenInfo.GetTileScale() + 0.5;
            TextLabel.Size = UDim2_new2(1, -math.floor(v24), 0.5, 0);
            TextLabel.Font = TextBox.Font;
            local v25 = 24 * ScreenInfo.GetTileScale() + 0.5;
            local math_floor_ret4 = math.floor(v25);
            TextLabel.TextSize = math.max(math_floor_ret4, 14);
            TextLabel.TextColor3 = TextBox.TextColor3;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
            TextLabel.Text = "x" .. tostring(v.Amount);
            TextLabel.ZIndex = TextBox.ZIndex + 2;
            local UIStroke = Instance.new("UIStroke");
            local v26 = 2 * ScreenInfo.GetTileScale() + 0.5;
            local math_floor_ret5 = math.floor(v26);
            UIStroke.Thickness = math.max(math_floor_ret5, 1);
            UIStroke.Color = Color3.new(0, 0, 0);
            UIStroke.Transparency = 0.25;
            UIStroke.Parent = TextLabel;
            TextLabel.Parent = Frame2;
        end;

        Frame2.Parent = Frame;
    end;

    u6.Size = UDim2.new(u8.BoxSize.X, UDim.new(0, v19 + Offset3 + v10));
    TextBox.Position = UDim2.new(u8.TextPosition.X, UDim.new(0, v9));
    YesButton.Position = UDim2.new(u8.YesPosition.X, UDim.new(0, v19));
    NoButton.Position = UDim2.new(u8.NoPosition.X, UDim.new(0, v19));
    Frame.Parent = u6;

    return function() -- Line: 190
        -- upvalues: Frame (copy), u6 (copy), u8 (copy), TextBox (copy), YesButton (copy), NoButton (copy)
        Frame:Destroy();
        u6.Size = u8.BoxSize;
        TextBox.Position = u8.TextPosition;
        YesButton.Position = u8.YesPosition;
        NoButton.Position = u8.NoPosition;
    end;
end;

function v1.StickersTaken(p27, p28) -- Line: 202
    if type(p27) ~= "table" or type(p28) ~= "table" then
        return nil;
    end;

    local Quests = require(game.ReplicatedStorage.Quests);
    local CompleteQuest = p27.CompleteQuest;

    if CompleteQuest == nil and p27.CompleteQuestFromPool then
        CompleteQuest = Quests:GetActiveRepeatable(p27.CompleteQuestFromPool, p28);

        if CompleteQuest then
            CompleteQuest = CompleteQuest.Name;
        end;
    end;

    if type(CompleteQuest) == "table" then
        CompleteQuest = CompleteQuest.Name;
    end;

    if type(CompleteQuest) ~= "string" then
        return nil;
    end;

    local v29 = Quests:Get(CompleteQuest);

    if not v29 then
        return nil;
    end;

    local v30 = Quests:GetTaskTypes()["Obtain To Give"];

    if not (v30 and v30.GetGivePack) then
        return nil;
    end;

    local v31 = Quests.ResolveTasks(v29, p28);

    if type(v31) ~= "table" then
        return nil;
    end;

    local StickerTypes = require(game.ReplicatedStorage.Stickers.StickerTypes);
    local v32 = {};
    local v33 = {};

    for _, v in ipairs(v31) do
        if v.Type == "Obtain To Give" then
            local success, result = pcall(v30.GetGivePack, v, p28);

            if success and (type(result) == "table" and (result.Category == "Sticker" and result.Type)) then
                local v34 = tonumber(result.Amount) or 1;
                local v35 = v32[result.Type];

                if v35 then
                    v35.Amount = v35.Amount + v34;
                else
                    local success2, result2 = pcall(StickerTypes.Get, result.Type);
                    local v36 = {
                        Type = result.Type,
                        Amount = v34,
                        Image = success2 and (result2 and result2.Image) or nil
                    };
                    v32[result.Type] = v36;
                    table.insert(v33, v36);
                end;
            end;
        end;
    end;

    if #v33 == 0 then
        return nil;
    end;

    return v33;
end;

function v1.Ask(p37, p38) -- Line: 260
    -- upvalues: ScreenInfo (copy), addPictures (copy)
    local QuestionBox = require(game.ReplicatedStorage.Gui.QuestionBox);
    local ScreenGui = ScreenInfo.GetScreenGui();

    if ScreenGui then
        ScreenGui = ScreenGui:FindFirstChild("QuestionBox");
    end;

    if ScreenGui and ScreenGui.Visible then
        return nil;
    end;

    local v39 = nil;

    if ScreenGui and (ScreenGui:FindFirstChild("Box") and (type(p38) == "table" and #p38 > 0)) then
        local success, result = pcall(addPictures, ScreenGui.Box, p38);

        if success then
            v39 = result;
        else
            warn("StickerGiveWarning could not draw the pictures:", result);
            local StickerRow = ScreenGui.Box:FindFirstChild("StickerRow");

            if StickerRow then
                StickerRow:Destroy();
            end;
        end;
    end;

    local v40 = QuestionBox.Ask(string.format("%s will take these stickers to complete the quest. Continue?", (tostring(p37))));

    if v39 then
        pcall(v39);
    end;

    return v40;
end;

return v1;