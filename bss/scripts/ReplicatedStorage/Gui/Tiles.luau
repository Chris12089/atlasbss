-- Decompiled with Potassium's decompiler.

local u1 = {};
local MouseoverBox = require(game.ReplicatedStorage.Gui.MouseoverBox);
local TileScale = require(game.ReplicatedStorage.ScreenInfo).GetTileScale();
local u2 = (function() -- Line: 17, Name: makeProtoTile
    local Frame = Instance.new("Frame");
    Frame.Name = "IconTile";
    Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35);
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.new(1, 0, 1, 0);
    Frame.BorderSizePixel = 0;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "BG";
    Frame2.BackgroundColor3 = Color3.fromRGB(35, 35, 35);
    Frame2.BackgroundTransparency = 0.5;
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.new(0.5, 0, 0.5, 0);
    Frame2.Size = UDim2.new(1, 0, 1, 0);
    Frame2.Parent = Frame;
    Frame2.BorderSizePixel = 0;
    Frame2.ClipsDescendants = true;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Bar";
    Frame3.BackgroundColor3 = Color3.fromRGB(0, 255, 0);
    Frame3.BackgroundTransparency = 0;
    Frame3.AnchorPoint = Vector2.new(0.5, 1);
    Frame3.Position = UDim2.new(0.5, 0, 1, 0);
    Frame3.Parent = Frame2;
    Frame3.Size = UDim2.new(1, 0, 1, 0);
    Frame3.BorderSizePixel = 0;
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "Icon";
    ImageButton.Parent = Frame2;
    ImageButton.BackgroundTransparency = 1;
    ImageButton.ImageTransparency = 0;
    ImageButton.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageButton.Position = UDim2.new(0.5, 0, 0.5, 0);
    ImageButton.Size = UDim2.new(1, 0, 1, 0);
    ImageButton.ImageTransparency = 0.1;
    ImageButton.BorderSizePixel = 0;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Text";
    TextLabel.Text = "";
    TextLabel.AnchorPoint = Vector2.new(1, 1);
    TextLabel.TextSize = 10;
    TextLabel.Size = UDim2.new(1, 0, 0.1, 0);
    TextLabel.Position = UDim2.new(0.96, 0, 1, 0);
    TextLabel.Parent = Frame2;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = "Highway";
    TextLabel.TextColor3 = Color3.new(0.95, 0.95, 0.95);
    TextLabel.TextStrokeTransparency = 0.25;

    return Frame;
end)();
local u51 = {
    GetTileAt = function(p3, p4, p5) -- Line: 123
        local v6 = p3.Tiles[p5];

        if v6 then
            return v6[p4];
        end;

        return nil;
    end,

    SetTileAt = function(p7, p8, p9, p10) -- Line: 131
        local v11 = p7.Tiles[p9];

        if not v11 then
            v11 = {};
            p7.Tiles[p9] = v11;
        end;

        v11[p8] = p10;

        if p10 then
            p10.SlotX = p8;
            p10.SlotY = p9;
            p10.SlotId = p7:SlotXYToId(p8, p9);
        end;
    end,

    GetTile = function(p12, p13) -- Line: 161
        local v14, v15 = p12:SlotIdToXY(p13);

        return p12:GetTileAt(v14, v15);
    end,

    SetTile = function(p16, p17, p18) -- Line: 171
        local v19, v20 = p16:SlotIdToXY(p17);

        return p16:SetTileAt(v19, v20, p18);
    end,

    GetTileByTag = function(p21, p22) -- Line: 180
        return p21.TilesByTag[p22];
    end,

    GetLastId = function(p23) -- Line: 188
        local v24 = 0;

        for _, v in ipairs(p23.TileList) do
            if v24 < v.SlotId then
                v24 = v.SlotId;
            end;
        end;

        return v24;
    end,

    SlotPos = function(p25, p26, p27) -- Line: 203
        return UDim2.new(p25.TileStrideX * (p26 - 1) + p25.TileOffsetX, 0, p25.TileStrideY * (p27 - 1) + p25.TileOffsetY, 0);
    end,

    SlotXYToId = function(p28, p29, p30) -- Line: 212
        local v31;

        if p28.ReverseY then
            v31 = p28.SizeY * p28.SizeX - p30 * p28.SizeX;
        else
            v31 = (p30 - 1) * p28.SizeX;
        end;

        if p28.ReverseX then
            return v31 + p28.SizeX - (p29 - 1) % p28.SizeX;
        end;

        return v31 + 1 + (p29 - 1) % p28.SizeX;
    end,

    SlotIdToY = function(p32, p33) -- Line: 242
        if p32.ReverseY then
            return p32.SizeY - math.floor((p33 - 1) / p32.SizeX);
        end;

        return math.floor((p33 - 1) / p32.SizeX) + 1;
    end,

    SlotIdToX = function(p34, p35) -- Line: 252
        if p34.ReverseX then
            return p34.SizeX - (p35 - 1) % p34.SizeX;
        end;

        return 1 + (p35 - 1) % p34.SizeX;
    end,

    SlotIdToXY = function(p36, p37) -- Line: 263
        return p36:SlotIdToX(p37), p36:SlotIdToY(p37);
    end,

    SlotPosById = function(p38, p39) -- Line: 269
        local v40, v41 = p38:SlotIdToXY(p39);

        return p38:SlotPos(v40, v41);
    end,

    AddTile = function(p42, p43, p44, p45) -- Line: 277
        p43.Grid = p42;
        p43.Obj.Size = p42.TileSizeUDim2;
        p43.Obj.BG.Text.TextSize = p42.TextSize;
        p43:CalibrateTextSize();
        p43.Obj.Parent = p42.Obj;

        if p43.Tag then
            p42.TilesByTag[p43.Tag] = p43;
        end;

        if p44 then
            if p45 then
                p42:SlotXYToId(p44, p45);
            else
                p44, p45 = p42:SlotIdToXY(p44);
            end;
        else
            p44, p45 = p42:SlotIdToXY(p42:GetLastId() + 1);
        end;

        p42:SetTileAt(p44, p45, p43);
        p43:TeleportToSlot(true);
        p43:Pop();
        table.insert(p42.TileList, p43);
    end,

    RemoveTile = function(p46, p47) -- Line: 332
        if not p47.SlotId then
            return;
        end;

        p46:SetTileAt(p47.SlotX, p47.SlotY, nil);

        if p47.Tag then
            p46.TilesByTag[p47.Tag] = nil;
        end;

        for i, v in ipairs(p46.TileList) do
            if v == p47 then
                table.remove(p46.TileList, i);
                break;
            end;
        end;

        p47.SlotX = nil;
        p47.SlotY = nil;
        p47.SlotId = nil;
        p47.Obj.Parent = nil;
        p47.Grid = nil;
    end,

    ArrangeGuiObjects = function(p48) -- Line: 363
        local Obj = p48.Obj;
        local v49 = #p48.TileList;

        while v49 > 0 do
            local v50 = p48.TileList[v49];
            v50.Obj.Parent = nil;
            v50.Obj.Parent = Obj;
            v49 = v49 - 1;
        end;
    end
};

local function tileSortById(p52, p53) -- Line: 379
    return p52.SlotId < p53.SlotId;
end;

function u51.PackDown(p54) -- Line: 385
    -- upvalues: tileSortById (copy)
    table.sort(p54.TileList, tileSortById);

    for i, v in ipairs(p54.TileList) do
        v.SlotId = i;
        v.SlotX = p54:SlotIdToX(i);
        v.SlotY = p54:SlotIdToY(i);
    end;

    p54:ArrangeGuiObjects();

    for _, v in ipairs(p54.TileList) do
        v:SnapToSlot();
    end;
end;

function u1.NewGrid(p55, p56, p57, p58) -- Line: 410
    -- upvalues: TileScale (copy), u51 (copy)
    local v59 = p58 or 4;
    local v60 = p55 * TileScale;
    local v61 = v59 * TileScale;
    local v62 = v60 + v61;
    local v63 = v61 + p56 * v62;
    local v64 = v61 + p57 * v62;
    local v65 = v60 / v63;
    local v66 = v60 / v64;
    local Frame = Instance.new("Frame");
    Frame.Name = "TileGrid";
    Frame.BackgroundTransparency = 0.5;
    Frame.AnchorPoint = Vector2.new(0, 0);
    Frame.Size = UDim2.new(0, v63, 0, v64);
    Frame.BorderSizePixel = 0;
    local v67 = {
        ReverseX = false,
        ReverseY = true,
        SizeX = p56,
        SizeY = p57,
        TileSize = p55,
        PadSize = v59,
        TileScaleX = v65,
        TileScaleY = v66,
        TileSizeUDim2 = UDim2.new(v65, 0, v66, 0),
        TileStrideX = v62 / v63,
        TileStrideY = v62 / v64,
        TileOffsetX = (v61 + v60 / 2) / v63,
        TileOffsetY = (v61 + v60 / 2) / v64,
        TextSize = TileScale * p55 * 0.5,
        Obj = Frame,
        Tiles = {},
        TileList = {},
        TilesByTag = {}
    };

    for i, v in pairs(u51) do
        v67[i] = v;
    end;

    return v67;
end;

local u70 = {
    GetSlotPos = function(p68) -- Line: 525
        return p68.Grid:SlotPos(p68.SlotX, p68.SlotY);
    end,

    Destroy = function(p69) -- Line: 530
        local Grid = p69.Grid;

        if Grid then
            Grid:RemoveTile(p69);
        end;

        p69.Obj:Destroy();
        p69.Obj = nil;
        p69.Alive = false;
    end
};
local UDim2_new_ret = UDim2.new(0.25, 0, 0.25, 0);

function u70.Pop(p71, p72) -- Line: 551
    -- upvalues: UDim2_new_ret (copy)
    local BG = p71.Obj.BG;
    BG.Size = p72 or UDim2_new_ret;
    BG:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true);
end;

function u70.PopUp(p73, u74) -- Line: 568
    local BG = p73.Obj.BG;
    BG:TweenSizeAndPosition(UDim2.new(1.25, 0, 1.25, 0), UDim2.new(0.5, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2, true, function(p75) -- Line: 579
        -- upvalues: u74 (ref), BG (copy)
        if p75 ~= Enum.TweenStatus.Completed then
            return;
        end;

        if u74 then
            local u76 = u74;

            u74 = function(p77) -- Line: 585
                -- upvalues: u76 (copy)
                if p77 ~= Enum.TweenStatus.Completed then
                    return;
                end;

                u76();
            end;
        end;

        if not BG.Parent then
            return;
        end;

        BG:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0.5, 0, 0.5, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.3, true, u74);
    end);
end;

function u70.TeleportToSlot(p78) -- Line: 611
    p78.Obj.Position = p78:GetSlotPos();
end;

function u70.SnapToSlot(p79) -- Line: 618
    local SlotPos = p79:GetSlotPos();
    p79.Obj:TweenPosition(SlotPos, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true);
end;

function u70.SetIconImage(p80, p81) -- Line: 640
    p80.Obj.BG.Icon.Image = p81;
end;

function u70.SetBackgroundColor(p82, p83) -- Line: 646
    if not p83 then
        return;
    end;

    p82.Obj.BG.BackgroundColor3 = p83:lerp(Color3.new(0, 0, 0), 0.5);
    p82.Obj.BG.Bar.BackgroundColor3 = p83;
end;

function u70.SetBackgroundTransparency(p84, p85) -- Line: 653
    p84.Obj.BG.BackgroundTransparency = p85;
    p84.Obj.BG.Bar.BackgroundTransparency = p85;
end;

function u70.SetIconColor(p86, p87) -- Line: 658
    if not p87 then
        return;
    end;

    p86.Obj.BG.Icon.ImageColor3 = p87;
end;

function u70.SetIconTransparency(p88, p89) -- Line: 663
    p88.Obj.BG.Icon.ImageTransparency = p89;
end;

function u70.CalibrateTextSize(p90) -- Line: 667
    local Text = p90.Obj.BG.Text;
    local string_len_ret = string.len(Text.Text);

    if string_len_ret > 3 then
        Text.TextSize = p90.Grid.TextSize / (math.pow(string_len_ret - 3, 0.8) / 4 + 1);

        return;
    end;

    Text.TextSize = p90.Grid.TextSize;
end;

function u70.SetText(p91, p92) -- Line: 686
    p91.Obj.BG.Text.Text = p92;

    if p91.Grid then
        p91:CalibrateTextSize();
    end;
end;

function u70.SetTextTransparency(p93, p94) -- Line: 716
    p93.Obj.BG.Text.TextTransparency = p94;
end;

function u70.SetTextColor(p95, p96) -- Line: 722
    p95.Obj.BG.Text.TextColor3 = p96;
end;

function u70.SetMouseoverDesc(p97, p98) -- Line: 730
    -- upvalues: MouseoverBox (copy)
    if p97.MouseoverConnections then
        for _, v in ipairs(p97.MouseoverConnections) do
            v:Disconnect();
        end;
    end;

    p97.MouseoverConnections = MouseoverBox.Register(p97.Obj.BG, p98);
end;

function u70.SetBarPercent(p99, p100) -- Line: 748
    p99.Obj.BG.Bar.Size = UDim2.new(1, 0, p100, 0);
end;

function u70.SetTimer(u101, p102, p103) -- Line: 757
    u101.TimerStart = p102;
    u101.TimerDur = p103;

    if not (p102 and p103) then
        return;
    end;

    local Bar = u101.Obj.BG.Bar;
    local v104 = p103 - (require(game.ReplicatedStorage.OsTime)() - p102);
    Bar.Size = UDim2.new(1, 0, v104 / p103, 0);
    Bar:TweenSize(UDim2.new(1, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, v104, true, function(p105) -- Line: 785
        -- upvalues: u101 (copy)
        if p105 ~= Enum.TweenStatus.Completed then
            return;
        end;

        local Grid = u101.Grid;
        u101:Destroy();

        if Grid then
            Grid:PackDown();
        end;
    end);
end;

function u70.SetCooldown(p106, p107, p108) -- Line: 799
end;

function u1.NewTile() -- Line: 810
    -- upvalues: u2 (copy), u70 (copy)
    local v109 = {
        Alive = true,
        Type = nil,
        Tag = nil,
        Grid = nil,
        SlotX = nil,
        SlotY = nil,
        SlotId = nil,
        TimerStart = nil,
        TimerDur = nil,
        Obj = u2:Clone()
    };

    if not v109.Obj:FindFirstChild("BG") then
        error("no background after making new tile??");
    end;

    for i, v in pairs(u70) do
        v109[i] = v;
    end;

    return v109;
end;

function u1.Test() -- Line: 859
    -- upvalues: u1 (copy)
    local ScreenGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui");
    local u110 = u1.NewGrid(50, 4, 4);
    u110.Obj.Parent = ScreenGui;
    u110.Obj.Position = UDim2.new(0.5, 0, 0.5, 0);
    local u111 = {};

    for i = 1, 10 do
        local v112 = u1.NewTile();
        v112:SetBackgroundColor(Color3.fromRGB(math.random(255), math.random(255), math.random(255)));
        u110:AddTile(v112);
        u111[i] = v112;
        local v113 = "h";

        for i2 = 1, i do
            v113 = v113 .. "h";
            local _ = i2;
        end;

        v112:SetText(v113);
        u111[i]:SetMouseoverDesc("whatta");
    end;

    task.spawn(function() -- Line: 921
        -- upvalues: u110 (copy), u111 (copy)
        task.wait(2);
        u110:RemoveTile(u111[4]);
        task.wait(1);
        u110:PackDown();
        task.wait(1);

        for i = 1, 10 do
            local v114;

            if i == 4 then
                v114 = i;
            else
                u111[i]:PopUp();
                u111[i]:SetMouseoverDesc(function() -- Line: 934
                    -- upvalues: i (copy)
                    return "I\'m boc number " .. i;
                end);
                task.wait(0.15);
                v114 = i;
            end;
        end;
    end);
end;

return u1;