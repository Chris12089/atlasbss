-- Decompiled with Potassium's decompiler.

local u1 = {};
local Translate = require(game.ReplicatedStorage.Translate);
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = 1;
local u6 = 0;

function u1.ResizeRest(p7) -- Line: 49
    local TileScale = require(game.ReplicatedStorage.ScreenInfo).GetTileScale();

    if TileScale > 0.99 and TileScale < 1.01 then
        return;
    end;

    for _, descendant in ipairs(p7:GetDescendants()) do
        if descendant:IsA("UIPadding") then
            descendant.PaddingLeft = UDim.new(descendant.PaddingLeft.Scale, descendant.PaddingLeft.Offset * TileScale);
            descendant.PaddingRight = UDim.new(descendant.PaddingRight.Scale, descendant.PaddingRight.Offset * TileScale);
            descendant.PaddingTop = UDim.new(descendant.PaddingTop.Scale, descendant.PaddingTop.Offset * TileScale);
            descendant.PaddingBottom = UDim.new(descendant.PaddingBottom.Scale, descendant.PaddingBottom.Offset * TileScale);
        elseif descendant:IsA("UITextSizeConstraint") then
            local math_floor_ret = math.floor(descendant.MaxTextSize * TileScale + 0.5);
            descendant.MaxTextSize = math.max(1, math_floor_ret);
        end;
    end;
end;

function u1.FillList(u8, u9, u10, p11) -- Line: 73
    -- upvalues: Translate (copy)
    for _, child in ipairs(u8:GetChildren()) do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;

    local u12 = 0;
    local u13 = 0;

    local function addLine(p14) -- Line: 97
        -- upvalues: u12 (ref), u8 (copy), u13 (ref)
        u12 = u12 + 1;
        p14.Name = "Line" .. u12;
        p14.LayoutOrder = u12;
        p14.Parent = u8;
        u13 = u13 + p14.Size.Y.Offset;
    end;

    local function addText(p15, p16) -- Line: 105
        -- upvalues: Translate (ref), u12 (ref), u8 (copy), u13 (ref)
        local v17 = p15:Clone();
        v17.Text = Translate(p16);
        u12 = u12 + 1;
        v17.Name = "Line" .. u12;
        v17.LayoutOrder = u12;
        v17.Parent = u8;
        u13 = u13 + v17.Size.Y.Offset;
    end;

    local function addBee(p18, p19) -- Line: 111
        -- upvalues: u9 (copy), Translate (ref), u10 (copy), u12 (ref), u8 (copy), u13 (ref)
        local v20 = u9.BeeItem:Clone();
        v20.Label.Text = Translate(p18);
        local FaceSpot = v20.FaceSpot;
        local Face = require(game.ReplicatedStorage.Gui.BeeFaceGui).GetFace(p19, FaceSpot.Size.X.Offset, false);
        Face.Name = "Face";
        Face.AnchorPoint = FaceSpot.AnchorPoint;
        Face.Position = FaceSpot.Position;
        local Star = v20.Star;

        if u10.Gifted then
            local v21 = require(game.ReplicatedStorage.BeeTypes):Get(p19);

            if v21 and (v21.GiftedFaceColor and v21.GiftedBodyColor) then
                Face.ImageColor3 = v21.GiftedFaceColor;
                Face.BackgroundColor3 = v21.GiftedBodyColor;
            end;

            Star.ZIndex = Face.ZIndex + 1;
            Star.Visible = true;
        else
            Star.Visible = false;
        end;

        Face.Parent = v20;
        FaceSpot:Destroy();
        u12 = u12 + 1;
        v20.Name = "Line" .. u12;
        v20.LayoutOrder = u12;
        v20.Parent = u8;
        u13 = u13 + v20.Size.Y.Offset;
    end;

    for _, v in ipairs(p11.List) do
        if v.BeeType then
            addBee(v.Text, v.BeeType);
        else
            local Text = v.Text;
            local v22 = u9.Item:Clone();
            v22.Text = Translate(Text);
            u12 = u12 + 1;
            v22.Name = "Line" .. u12;
            v22.LayoutOrder = u12;
            v22.Parent = u8;
            u13 = u13 + v22.Size.Y.Offset;
        end;
    end;

    if #p11.Only > 0 then
        local v23 = u9.Caption:Clone();
        v23.Text = Translate("Only if:");
        u12 = u12 + 1;
        v23.Name = "Line" .. u12;
        v23.LayoutOrder = u12;
        v23.Parent = u8;
        u13 = u13 + v23.Size.Y.Offset;

        for _, v in ipairs(p11.Only) do
            local v24 = u9.Item:Clone();
            v24.Text = Translate(v);
            u12 = u12 + 1;
            v24.Name = "Line" .. u12;
            v24.LayoutOrder = u12;
            v24.Parent = u8;
            u13 = u13 + v24.Size.Y.Offset;
        end;
    end;

    if #p11.Also > 0 then
        local v25 = u9.Caption:Clone();
        v25.Text = Translate("Also stops for:");
        u12 = u12 + 1;
        v25.Name = "Line" .. u12;
        v25.LayoutOrder = u12;
        v25.Parent = u8;
        u13 = u13 + v25.Size.Y.Offset;

        for _, v in ipairs(p11.Also) do
            local v26 = u9.Item:Clone();
            v26.Text = Translate(v);
            u12 = u12 + 1;
            v26.Name = "Line" .. u12;
            v26.LayoutOrder = u12;
            v26.Parent = u8;
            u13 = u13 + v26.Size.Y.Offset;
        end;
    end;

    return u12, u13;
end;

local function heightOf(p27, p28, p29) -- Line: 179
    local UIPadding = p27.UIPadding;
    local v30 = UIPadding.PaddingTop.Offset + UIPadding.PaddingBottom.Offset + p29 + p27.UIListLayout.Padding.Offset * math.max(0, p28 - 1);

    return math.ceil(v30);
end;

local function init() -- Line: 186
    -- upvalues: u2 (ref), u1 (copy), u5 (ref), u3 (ref), u6 (ref), u4 (ref)
    if u2 then
        return;
    end;

    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    u2 = script.StopsBox;
    u2.Visible = true;
    ScreenInfo.ResizeGui(u2);
    u2.Visible = false;
    u1.ResizeRest(u2);
    u5 = ScreenInfo.GetTileScale();
    local List = u2.List;
    u3 = {
        Item = List.Item,
        Caption = List.Caption,
        BeeItem = List.BeeItem
    };

    for _, v in pairs(u3) do
        v.Parent = nil;
    end;

    u6 = List.ScrollBarThickness;
    local Odds = u2.Odds;
    u4 = {
        Caption = Odds.Caption,
        OddsItem = Odds.OddsItem,
        Item = Odds.Item
    };

    for _, v in pairs(u4) do
        v.Parent = nil;
    end;
end;

local function fill(p31, p32) -- Line: 218
    -- upvalues: u2 (ref), Translate (copy), u1 (copy), u3 (ref), u4 (ref), u5 (ref), u6 (ref)
    local List = u2.List;
    local Odds = u2.Odds;
    u2.Title.Text = Translate("Stops for:");
    local v33, v34 = u1.FillList(List, u3, p31.Settings, p31.Summary);
    local UIPadding = List.UIPadding;
    local v35 = UIPadding.PaddingTop.Offset + UIPadding.PaddingBottom.Offset + v34 + List.UIListLayout.Padding.Offset * math.max(0, v33 - 1);
    local math_ceil_ret = math.ceil(v35);

    for _, child in ipairs(Odds:GetChildren()) do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;

    local Odds2 = p31.Odds;
    local v36 = 0;

    if Odds2 then
        local u37 = 0;
        local u38 = 0;

        local function _(p39) -- Line: 246
            -- upvalues: u37 (ref), Odds (copy), u38 (ref)
            u37 = u37 + 1;
            p39.Name = "Line" .. u37;
            p39.LayoutOrder = u37;
            p39.Parent = Odds;
            u38 = u38 + p39.Size.Y.Offset;
        end;

        local v40 = u4.Caption:Clone();
        v40.Text = Translate(Odds2.Caption);
        u37 = u37 + 1;
        v40.Name = "Line" .. u37;
        v40.LayoutOrder = u37;
        v40.Parent = Odds;
        u38 = u38 + v40.Size.Y.Offset;
        local UIPadding2 = u2.UIPadding;
        local UIPadding3 = Odds.UIPadding;
        local v41 = u2.Size.X.Offset - UIPadding2.PaddingLeft.Offset - UIPadding2.PaddingRight.Offset - UIPadding3.PaddingLeft.Offset - UIPadding3.PaddingRight.Offset;
        local TextService = game:GetService("TextService");

        for _, v in ipairs(Odds2.Lines) do
            local v42 = u4.OddsItem:Clone();
            local Label = v42.Label;
            local Value = v42.Value;
            Label.Text = Translate(v.Text);
            Value.Text = v.Value;
            local X = TextService:GetTextSize(Value.Text, Value.TextSize, Value.Font, Vector2.new(10000, 1000)).X;
            local v43 = math.ceil(X) + 2;
            local math_floor_ret = math.floor(v41 * 0.6);
            local math_min_ret = math.min(v43, math_floor_ret);
            Value.Size = UDim2.new(0, math_min_ret, 1, 0);
            Label.Size = UDim2.new(1, -(Label.Position.X.Offset + math_min_ret + u5 * 6), 1, 0);
            u37 = u37 + 1;
            v42.Name = "Line" .. u37;
            v42.LayoutOrder = u37;
            v42.Parent = Odds;
            u38 = u38 + v42.Size.Y.Offset;
        end;

        local v44 = u4.Item:Clone();
        v44.Text = Translate(Odds2.Average);
        u37 = u37 + 1;
        v44.Name = "Line" .. u37;
        v44.LayoutOrder = u37;
        v44.Parent = Odds;
        u38 = u38 + v44.Size.Y.Offset;
        local UIPadding4 = Odds.UIPadding;
        local v45 = UIPadding4.PaddingTop.Offset + UIPadding4.PaddingBottom.Offset + u38 + Odds.UIListLayout.Padding.Offset * math.max(0, u37 - 1);
        v36 = math.ceil(v45);
        Odds.Size = UDim2.new(1, 0, 0, v36);
        Odds.Visible = true;
    else
        Odds.Visible = false;
    end;

    local UIPadding2 = u2.UIPadding;
    local Offset = u2.UIListLayout.Padding.Offset;
    local v46 = UIPadding2.PaddingTop.Offset + UIPadding2.PaddingBottom.Offset + u2.Title.Size.Y.Offset + Offset;

    if Odds2 then
        v46 = v46 + v36 + Offset;
    end;

    local math_max_ret = math.max(u5 * 46, p32 - v46);
    local math_min_ret = math.min(math_ceil_ret, math_max_ret);
    local math_floor_ret = math.floor(math_min_ret);
    local math_max_ret2 = math.max(1, math_floor_ret);
    local v47 = math_max_ret2 < math_ceil_ret;
    List.Size = UDim2.new(1, 0, 0, math_max_ret2);
    List.CanvasSize = UDim2.new(0, 0, 0, math_ceil_ret);
    List.CanvasPosition = Vector2.new(0, 0);
    List.ScrollingEnabled = v47;
    List.ScrollBarThickness = not v47 and 0 or u6;
    u2.Size = UDim2.new(0, u2.Size.X.Offset, 0, (math.ceil(v46 + math_max_ret2)));
end;

local function hide() -- Line: 325
    -- upvalues: u2 (ref)
    if not u2 then
        return;
    end;

    u2.Visible = false;
    u2.Parent = script;
end;

local function show(p48) -- Line: 331
    -- upvalues: init (copy), u5 (ref), u2 (ref), fill (copy)
    init();
    local ScreenGui = require(game.ReplicatedStorage.ScreenInfo).GetScreenGui();
    local v49;

    if ScreenGui then
        v49 = ScreenGui:FindFirstChild("QuestionBox");
    else
        v49 = ScreenGui;
    end;

    local v50;

    if v49 then
        v50 = v49:FindFirstChild("Box");
    else
        v50 = v49;
    end;

    if not v50 then
        return;
    end;

    local AbsoluteSize = ScreenGui.AbsoluteSize;
    local Position = v49.Position;
    local Size = v49.Size;
    local Vector2_new_ret = Vector2.new(Position.X.Scale * AbsoluteSize.X + Position.X.Offset + (Size.X.Scale * AbsoluteSize.X + Size.X.Offset) / 2, Position.Y.Scale * AbsoluteSize.Y + Position.Y.Offset + (Size.Y.Scale * AbsoluteSize.Y + Size.Y.Offset) / 2);
    local Offset = v50.Size.X.Offset;
    local Offset2 = v50.Size.Y.Offset;
    local v51 = u5 * 8;
    local v52 = u5 * 380;
    local v53;

    if Vector2_new_ret.X + Offset / 2 + v51 + u2.Size.X.Offset + 4 <= AbsoluteSize.X then
        u2.AnchorPoint = Vector2.new(0, 0);
        u2.Position = UDim2.new(0.5, Offset / 2 + v51, 0.5, -Offset2 / 2);
        v53 = math.min(v52, AbsoluteSize.Y - 4 - (Vector2_new_ret.Y - Offset2 / 2));
    else
        u2.AnchorPoint = Vector2.new(0.5, 0);
        u2.Position = UDim2.new(0.5, 0, 0.5, Offset2 / 2 + v51);
        v53 = math.min(v52, AbsoluteSize.Y - 4 - (Vector2_new_ret.Y + Offset2 / 2 + v51));
    end;

    u2.Parent = v49;
    fill(p48, v53);
    u2.Visible = true;
end;

function u1.Ask(p54, p55, p56) -- Line: 389
    -- upvalues: show (copy), hide (copy)
    local QuestionBox = require(game.ReplicatedStorage.Gui.QuestionBox);
    local success, result = pcall(show, p56);

    if not success then
        warn("Auto-Jelly stops box: " .. tostring(result));
        pcall(hide);
    end;

    local success2, result2 = pcall(QuestionBox.Ask, p54, p55);
    pcall(hide);

    if not success2 then
        error(result2, 0);
    end;

    return result2;
end;

return u1;