-- Decompiled with Potassium's decompiler.

local v1 = {};
local script_RewardsPopUp = script.RewardsPopUp;
local u2 = script_RewardsPopUp.ItemRewardZone.ItemBox:Clone();
script_RewardsPopUp.ItemRewardZone.ItemBox:Destroy();
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
ScreenInfo.ResizeGui(script_RewardsPopUp);
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
local PopupStack = require(game.ReplicatedStorage.Gui.PopupStack);
local Color3_fromRGB_ret = Color3.fromRGB(115, 173, 209);
local Color3_fromRGB_ret2 = Color3.fromRGB(124, 189, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(70, 108, 140);
local u3 = {
    Eggs = true,
    Buff = true,
    Beequip = true,
    Sticker = true
};
local TileScale = ScreenInfo.GetTileScale();

local function px(p4) -- Line: 87
    -- upvalues: TileScale (copy)
    return math.floor(p4 * TileScale + 0.5);
end;

local function makePiece(p5, p6, p7, p8, p9, p10, p11) -- Line: 93
    local Frame = Instance.new("Frame");
    Frame.Name = p6;
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = p7;
    Frame.Position = p8;
    Frame.Size = p9;
    Frame.ZIndex = p11 or 1;

    if p10 then
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, p10);
        UICorner.Parent = Frame;
    end;

    Frame.Parent = p5;

    return Frame;
end;

local function makeShape(u12) -- Line: 112
    -- upvalues: TileScale (copy), makePiece (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local math_floor_ret = math.floor(10 * TileScale + 0.5);
    local math_floor_ret2 = math.floor(60 * TileScale + 0.5);
    local math_floor_ret3 = math.floor(42 * TileScale + 0.5);

    local function makeBody(p13, p14, p15, p16, p17, p18) -- Line: 121
        -- upvalues: makePiece (ref), u12 (copy)
        local v19 = makePiece(u12, p13, p14, p15, p16, p17, p18);
        makePiece(v19, "SquareTop", p14, UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 0.5, 0));

        return v19;
    end;

    makeBody("ShapeBorder", Color3_fromRGB_ret3, UDim2.new(0, -2, 0, -2), UDim2.new(1, 2 + math_floor_ret2, 1, 4), math_floor_ret + 2, 1);
    makeBody("ShapeFill", Color3_fromRGB_ret, UDim2.new(0, 0, 0, 0), UDim2.new(1, math_floor_ret2, 1, 0), math_floor_ret, 2);
    local UDim2_new_ret = UDim2.new(0, 0, 0, 0);
    local UDim2_new_ret2 = UDim2.new(1, math_floor_ret2, 0, math_floor_ret3);
    local Frame = Instance.new("Frame");
    Frame.Name = "Banner";
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame.Position = UDim2_new_ret;
    Frame.Size = UDim2_new_ret2;
    Frame.ZIndex = 3;
    Frame.Parent = u12;
    local UDim2_new_ret3 = UDim2.new(0, 0, 0, math_floor_ret3);
    local UDim2_new_ret4 = UDim2.new(1, math_floor_ret2, 0, 2);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "BannerLine";
    Frame2.BorderSizePixel = 0;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame2.Position = UDim2_new_ret3;
    Frame2.Size = UDim2_new_ret4;
    Frame2.ZIndex = 3;
    Frame2.Parent = u12;
end;

local function limitTextSize(p20, p21) -- Line: 151
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = math.max(1, p21);
    UITextSizeConstraint.Parent = p20;
end;

local function sortRewards(p22) -- Line: 159
    -- upvalues: u3 (copy)
    local EggTypes = require(game.ReplicatedStorage.EggTypes);
    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
    local v23 = {};
    local v24 = 0;

    for _, v in ipairs(p22) do
        if v.Category == "Honey" then
            v24 = v24 + (tonumber(v.Amount) or 0);
        elseif v.Category ~= "Eggs" or not (EggTypes.Exists(v.Type) and EggTypes.Get(v.Type).Hidden) then
            local v25 = nil;
            local v26;

            if u3[v.Category] then
                local v27;
                v27, v26 = pcall(ItemPackages.Icon, v);

                if v27 and type(v26) == "string" then
                    if v26 == "" then
                        v26 = v25;
                    end;
                else
                    v26 = v25;
                end;
            else
                v26 = v25;
            end;

            if not v26 and type(v.PopUpIcon) == "string" then
                v26 = v.PopUpIcon;
            end;

            if v26 then
                local v28 = {
                    Image = v26,
                    Amount = tonumber(v.Amount) or 1,
                    Msg = v.RewardMsg,
                    Item = v
                };
                table.insert(v23, v28);
            end;
        end;
    end;

    return v24, v23;
end;

local function pickNote(p29, u30, p31) -- Line: 210
    -- upvalues: TileScale (copy)
    if type(p29) == "string" then
        return p29;
    end;

    if type(p29) ~= "table" then
        return nil;
    end;

    local TextService = game:GetService("TextService");
    local v32 = nil;

    for _, v in ipairs(p29) do
        if type(v) == "string" then
            local success, result = pcall(function() -- Line: 220
                -- upvalues: TextService (copy), v (copy), TileScale (ref), u30 (copy)
                local math_floor_ret = math.floor(14 * TileScale + 0.5);

                return TextService:GetTextSize(v, math.max(11, math_floor_ret), u30, Vector2.new(100000, 1000));
            end);

            if success and result.X + 2 <= p31 then
                v32 = v;
                break;
            end;

            v32 = v;
        end;
    end;

    return v32;
end;

local function pushModern(p33, p34, p35) -- Line: 239
    -- upvalues: sortRewards (copy), TileScale (copy), makeShape (copy), script_RewardsPopUp (copy), pickNote (copy), NumberCommas (copy), u2 (copy), PopupStack (copy)
    local v36, v37 = sortRewards(p33);
    local math_floor_ret = math.floor(220 * TileScale + 0.5);
    local math_floor_ret2 = math.floor(7 * TileScale + 0.5);
    local math_floor_ret3 = math.floor(42 * TileScale + 0.5);
    local v38 = math_floor_ret - math_floor_ret2 * 2;
    local Frame = Instance.new("Frame");
    Frame.Name = "RewardsPopUp";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    makeShape(Frame);
    local v39 = script_RewardsPopUp.TitleBar.TextLabel:Clone();
    v39.Name = "Title";
    v39.Text = p34 or "Quest Rewards!";
    v39.Position = UDim2.new(0, math_floor_ret2, 0, (math.floor(math_floor_ret3 * 0.17)));
    v39.Size = UDim2.new(0, v38, 0, (math.floor(math_floor_ret3 * 0.68)));
    local math_floor_ret4 = math.floor(30 * TileScale + 0.5);
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = math.max(1, math_floor_ret4);
    UITextSizeConstraint.Parent = v39;
    v39.ZIndex = 4;
    v39.Parent = Frame;
    local v40 = math_floor_ret3 + 2 + math_floor_ret2;
    local v41 = math_floor_ret3 + 2;
    local TextLabel = script_RewardsPopUp.HoneyReward.TextLabel;
    local v42 = pickNote(p35, TextLabel.Font, v38);

    if v42 then
        local v43 = TextLabel:Clone();
        v43.Name = "Note";
        v43.AutoLocalize = false;
        v43.Text = v42;
        v43.TextXAlignment = Enum.TextXAlignment.Left;
        v43.Position = UDim2.new(0, math_floor_ret2, 0, v40);
        v43.Size = UDim2.new(0, v38, 0, (math.floor(26 * TileScale + 0.5)));
        local math_floor_ret5 = math.floor(22 * TileScale + 0.5);
        local UITextSizeConstraint2 = Instance.new("UITextSizeConstraint");
        UITextSizeConstraint2.MaxTextSize = math.max(1, math_floor_ret5);
        UITextSizeConstraint2.Parent = v43;
        v43.ZIndex = 4;
        v43.Parent = Frame;
        v41 = v40 + math.floor(26 * TileScale + 0.5);
        v40 = v41 + math.floor(2 * TileScale + 0.5);
    end;

    if v36 > 0 then
        local math_floor_ret5 = math.floor(50 * TileScale + 0.5);
        local math_floor_ret6 = math.floor(math_floor_ret5 * 3.6666666666666665 + 0.5);
        local v44 = script_RewardsPopUp.HoneyReward:Clone();
        v44.Visible = true;
        v44.ZIndex = 4;
        v44.TextLabel.ZIndex = 2;
        v44.Position = UDim2.new(0, 0, 0, v40);
        v44.Size = UDim2.new(0, math_floor_ret6, 0, math_floor_ret5);
        local TextLabel2 = v44.TextLabel;
        TextLabel2.Text = "x" .. NumberCommas(v36);
        local math_floor_ret7 = math.floor(TextLabel2.Position.X.Scale * math_floor_ret6);
        TextLabel2.Size = UDim2.new(0, math_floor_ret - math_floor_ret2 - math_floor_ret7, TextLabel2.Size.Y.Scale, 0);
        v44.Parent = Frame;
        v41 = v40 + math_floor_ret5;
        v40 = v41 + math.floor(4 * TileScale + 0.5);
    end;

    if #v37 > 0 then
        local v45 = 3;
        local v46, v47, v48;

        while true do
            v46 = v38 / v45;
            v47 = v46 * 0.94;
            v48 = math.ceil(#v37 / v45);

            if v48 * v47 <= math.floor(170 * TileScale + 0.5) then
                break;
            end;

            v45 = v45 + 1;
        end;

        local math_floor_ret5 = math.floor(v46 * 0.84);

        for _, v in ipairs(v37) do
            if v.Msg then
                v47 = v47 + math_floor_ret5 * 0.6;
                break;
            end;
        end;

        for i, v in ipairs(v37) do
            local math_floor_ret6 = math.floor((i - 1) / v45);
            local v49 = u2:Clone();
            v49.Name = "Item";
            v49.ZIndex = 4;
            v49.TextLabel.ZIndex = 2;
            v49.MsgLbl.ZIndex = 2;
            v49.Image = v.Image;
            require(game.ReplicatedStorage.Gui.EggBeeFace).AttachForItem(v49, v.Item, 1);
            v49.Size = UDim2.new(0, math_floor_ret5, 0, math_floor_ret5);
            v49.Position = UDim2.new(0, math_floor_ret2 + math.floor((i - 1) % v45 * v46), 0, v40 + math.floor(math_floor_ret6 * v47));
            local TextLabel2 = v49.TextLabel;
            TextLabel2.Text = "x" .. NumberCommas(v.Amount);
            local math_floor_ret7 = math.floor(TextLabel2.Position.X.Scale * math_floor_ret5);
            local math_floor_ret8 = math.floor(TextLabel2.Size.X.Scale * math_floor_ret5);
            local v50 = math.floor(v46) - 1 - math_floor_ret7;
            local math_min_ret = math.min(math_floor_ret8, v50);
            TextLabel2.Size = UDim2.new(0, math_min_ret, TextLabel2.Size.Y.Scale, 0);

            if v.Msg then
                v49.MsgLbl.Text = v.Msg;
                v49.MsgLbl.Visible = true;
            else
                v49.MsgLbl.Visible = false;
            end;

            v49.Parent = Frame;
        end;

        v41 = v40 + math.ceil(v48 * v47);
    end;

    Frame.Size = UDim2.new(0, math_floor_ret, 0, v41 + math_floor_ret2);
    PopupStack.Push(Frame, 3, false, true);
end;

local function pushOld(p51, p52) -- Line: 390
    -- upvalues: script_RewardsPopUp (copy), NumberCommas (copy), u2 (copy), PopupStack (copy)
    local v53 = script_RewardsPopUp:Clone();
    local EggTypes = require(game.ReplicatedStorage.EggTypes);
    local v54 = {};
    local v55 = {};
    local v56 = 0;

    for _, v in ipairs(p51) do
        local v57 = true;

        if v.Category == "Eggs" then
            local v58 = EggTypes.Get(v.Type);

            if not v58 then
                warn("no reward type " .. tostring(v.Type));
            end;

            if v58.Hidden then
                v57 = false;
            end;
        end;

        if v57 then
            table.insert(v54, v);
        end;
    end;

    for _, v in ipairs(v54) do
        if v.Category == "Honey" then
            v56 = v56 + v.Amount;
        elseif v.Category == "Eggs" or (v.Category == "Buff" or (v.Category == "Beequip" or v.Category == "Sticker")) then
            table.insert(v55, v);
        end;
    end;

    if v56 > 0 then
        v53.HoneyReward.Visible = true;
        v53.HoneyReward.TextLabel.Text = "x" .. NumberCommas(v56);
    else
        v53.HoneyReward.Visible = false;
    end;

    if p52 then
        v53.TitleBar.TextLabel.Text = p52;
    else
        v53.TitleBar.TextLabel.Text = "Quest Rewards!";
    end;

    local v59 = #v55;

    if v59 > 0 then
        local v60 = 3;
        local v61 = 2;
        local v62 = v60 * v61;

        while v62 < v59 do
            v60 = v60 + 1;
            v61 = v61 + 1;
            v62 = v60 * v61;
        end;

        local v63 = Vector2.new(220, 170.6).X / v60;
        local v64 = v63 * 0.8;
        local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
        local v65 = {};

        for _, v in ipairs(v55) do
            local v66 = u2:Clone();
            v66.Size = UDim2.new(0, v64, 0, v64);
            v66.Image = ItemPackages.Icon(v);
            require(game.ReplicatedStorage.Gui.EggBeeFace).AttachForItem(v66, v, 0);
            v66.TextLabel.Text = "x" .. NumberCommas(v.Amount or 1);

            if v.RewardMsg then
                v66.MsgLbl.Text = v.RewardMsg;
                v66.MsgLbl.Visible = true;
            else
                v66.MsgLbl.Visible = false;
            end;

            table.insert(v65, v66);
        end;

        for i, v in ipairs(v65) do
            local v67 = i - 1;
            local v68 = math.floor(v67 / v60) * v63;
            v.Parent = v53.ItemRewardZone;
            v.Position = UDim2.new(0.03, v67 % v60 * v63, 0.055, v68);
        end;
    end;

    PopupStack.Push(v53, 3);
end;

function v1.Push(p69, p70, p71) -- Line: 539
    -- upvalues: pushModern (copy)
    pushModern(p69, p70, p71);
end;

return v1;