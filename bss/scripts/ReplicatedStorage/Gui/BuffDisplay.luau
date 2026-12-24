-- Decompiled with Potassium's decompiler.

local u1 = {};
local Buffs = require(game.ReplicatedStorage.Buffs);
require(game.ReplicatedStorage.Accessories);
require(game.ReplicatedStorage.Amulets);
local Events = require(game.ReplicatedStorage.Events);
local MouseoverBox = require(game.ReplicatedStorage.Gui.MouseoverBox);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local OsTime = require(game.ReplicatedStorage.OsTime);
local TileScale = ScreenInfo.GetTileScale();
local u2 = 38 * TileScale;
local v3 = 4 * TileScale;
local u4 = 20 * TileScale;
local UDim2_new_ret = UDim2.new(0, u2, 0, u2);
local UDim2_new_ret2 = UDim2.new(0, u2 + v3, 0, 0);
local UDim2_new_ret3 = UDim2.new(0, u2 / 2, 0, u2 / 2);
local Frame = Instance.new("Frame");
Frame.Name = "BuffDisplay";
Frame.BackgroundTransparency = 1;
Frame.BorderSizePixel = 0;
Frame.Position = UDim2.new(0, v3, 1, -(u2 + v3));
local u5 = (function() -- Line: 68, Name: makeProtoIcon
    -- upvalues: UDim2_new_ret (copy), UDim2_new_ret3 (copy), u4 (copy)
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "BuffIcon";
    Frame2.BackgroundColor3 = Color3.fromRGB(35, 35, 35);
    Frame2.BackgroundTransparency = 0.5;
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Size = UDim2_new_ret;
    Frame2.Position = UDim2_new_ret3;
    Frame2.BorderSizePixel = 0;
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
    ImageButton.Size = UDim2.new(1, 0, 1, 0);
    ImageButton.ImageTransparency = 0.1;
    ImageButton.BorderSizePixel = 0;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Combo";
    TextLabel.Text = "";
    TextLabel.AnchorPoint = Vector2.new(1, 1);
    TextLabel.TextSize = u4;
    TextLabel.Size = UDim2.new(1, 0, 0.2, 0);
    TextLabel.Position = UDim2.new(0.96, 0, 1, 0);
    TextLabel.Parent = Frame2;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = "Highway";
    TextLabel.TextColor3 = Color3.new(0.95, 0.95, 0.95);
    TextLabel.TextStrokeTransparency = 0;

    return Frame2;
end)();
local u6 = {};

local function makeObj() -- Line: 133
    -- upvalues: u5 (copy)
    return u5:Clone();
end;

local function jiggleIcon(p7) -- Line: 138
    -- upvalues: u2 (copy), UDim2_new_ret (copy)
    p7.Obj.Size = UDim2.new(0, u2 * 0.25, 0, u2 * 0.25);
    p7.Obj:TweenSize(UDim2_new_ret, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true);
end;

local function makeIcon(u8, p9, p10, p11, u12) -- Line: 152
    -- upvalues: u5 (copy), Frame (copy), Buffs (copy), MouseoverBox (copy)
    if not u8 then
        return nil;
    end;

    local u13 = u5:Clone();
    u13.Parent = Frame;
    u13.Icon.Image = u8.Icon;

    if u8.IconColor then
        u13.Icon.ImageColor3 = u8.IconColor;
    end;

    if u8.BackgroundTransparency then
        u13.BackgroundTransparency = u8.BackgroundTransparency;
        u13.Bar.BackgroundTransparency = u8.BackgroundTransparency;
    end;

    local u14 = {
        Buff = u8.Name,
        Obj = u13,
        Dur = p10,
        Combo = p11 == nil and 1 or p11,
        ComboStartAt2 = u8.ComboStartAt2,
        Start = p9
    };
    u13.BackgroundColor3 = u8.Color:lerp(Color3.new(0, 0, 0), 0.5);
    u13.Bar.BackgroundColor3 = u8.Color;
    MouseoverBox.Register(u13, function() -- Line: 192
        -- upvalues: u13 (copy), Buffs (ref), u8 (copy), u14 (copy), u12 (copy)
        local Bar = u13:FindFirstChild("Bar");

        if not Bar then
            return nil;
        end;

        local Desc = Buffs.GetDesc(u8.Name, u14.Combo, nil, u12);

        if u8.Dur then
            local v15 = u14.Dur * Bar.Size.Y.Scale;
            Desc = Desc .. "\n" .. require(game.ReplicatedStorage.TimeString)(v15);
        end;

        return Desc;
    end);

    return u14;
end;

local function buffNameToIcons(p16) -- Line: 223
    -- upvalues: u6 (ref)
    local v17 = {};

    for _, v in ipairs(u6) do
        if v.Buff == p16 then
            table.insert(v17, v);
        end;
    end;

    if #v17 == 0 then
        v17 = nil;
    end;

    return v17;
end;

local function buffToIcons(p18) -- Line: 235
    -- upvalues: buffNameToIcons (copy)
    return buffNameToIcons(p18.Name);
end;

local function arrangeIcons() -- Line: 240
    -- upvalues: UDim2_new_ret3 (copy), u6 (ref), UDim2_new_ret2 (copy)
    local v19 = UDim2_new_ret3;

    for _, v in ipairs(u6) do
        v.Obj:TweenPosition(v19, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.4, true);
        v19 = v19 + UDim2_new_ret2;
    end;
end;

local function removeIcon(p20) -- Line: 262
    -- upvalues: u6 (ref), arrangeIcons (copy)
    local v21 = nil;

    for i, v in ipairs(u6) do
        if v == p20 then
            v21 = i;
            break;
        end;
    end;

    if v21 == nil then
        return;
    end;

    table.remove(u6, v21);

    if p20.Obj then
        p20.Obj:Destroy();
    end;

    arrangeIcons();
end;

local function removeAllIcons() -- Line: 284
    -- upvalues: u6 (ref)
    for _, v in ipairs(u6) do
        if v.Obj then
            v.Obj:Destroy();
        end;
    end;

    u6 = {};
end;

local function removeLostOnDeathIcons() -- Line: 294
    -- upvalues: u6 (ref), Buffs (copy), removeIcon (copy)
    local v22 = {};

    for _, v in ipairs(u6) do
        if Buffs.Get(v.Buff).LostOnDeath then
            table.insert(v22, v);
        end;
    end;

    for _, v in ipairs(v22) do
        removeIcon(v);
    end;
end;

local function addIcon(p23) -- Line: 313
    -- upvalues: u6 (ref), UDim2_new_ret3 (copy), UDim2_new_ret2 (copy), arrangeIcons (copy)
    local v24 = #u6;
    p23.Obj.Position = UDim2_new_ret3 + UDim2.new(0, UDim2_new_ret2.X.Offset * v24, 0, UDim2_new_ret2.Y.Offset * v24);
    table.insert(u6, p23);
    arrangeIcons();
end;

local function updateIcon(u25) -- Line: 326
    -- upvalues: u4 (copy), u2 (copy), UDim2_new_ret (copy), OsTime (copy), removeIcon (copy)
    if u25.Combo then
        local Combo = u25.Combo;

        if u25.ComboStartAt2 then
            Combo = Combo + 1;
        end;

        if Combo > 1 then
            u25.Obj.Combo.Text = "x" .. Combo;

            if Combo >= 100 then
                u25.Obj.Combo.TextSize = u4 * 0.75;
            else
                u25.Obj.Combo.TextSize = u4;
            end;
        else
            u25.Obj.Combo.Text = "";
            u25.Obj.Combo.TextSize = u4;
        end;
    else
        u25.Obj.Combo.Text = "";
    end;

    u25.Obj.Size = UDim2.new(0, u2 * 0.25, 0, u2 * 0.25);
    u25.Obj:TweenSize(UDim2_new_ret, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true);
    local Bar = u25.Obj:FindFirstChild("Bar");
    local Dur = u25.Dur;

    if Dur == nil then
        Bar:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, 0, true);

        return;
    end;

    local v26 = OsTime();
    local Start = u25.Start;

    if Start == nil then
        Start = v26;
    end;

    local v27 = Dur - (v26 - Start);
    Bar.Size = UDim2.new(1, 0, v27 / u25.Dur, 0);
    Bar:TweenSize(UDim2.new(1, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, v27, true, function(p28) -- Line: 397
        -- upvalues: removeIcon (ref), u25 (copy)
        if p28 ~= Enum.TweenStatus.Completed then
            return;
        end;

        removeIcon(u25);
    end);
end;

local function addNewIcon(p29, p30, p31, p32, p33) -- Line: 409
    -- upvalues: OsTime (copy), makeIcon (copy), u6 (ref), UDim2_new_ret3 (copy), UDim2_new_ret2 (copy), arrangeIcons (copy), updateIcon (copy)
    if p30 == nil then
        p30 = OsTime();
    end;

    local v34 = makeIcon(p29, p30, p31, p32, p33);
    local v35 = #u6;
    v34.Obj.Position = UDim2_new_ret3 + UDim2.new(0, UDim2_new_ret2.X.Offset * v35, 0, UDim2_new_ret2.Y.Offset * v35);
    table.insert(u6, v34);
    arrangeIcons();
    updateIcon(v34);
end;

local function initBuff(p36, p37, p38, p39, p40) -- Line: 418
    -- upvalues: Buffs (copy), OsTime (copy), makeIcon (copy), u6 (ref), UDim2_new_ret3 (copy), UDim2_new_ret2 (copy), arrangeIcons (copy), updateIcon (copy), u1 (copy), buffNameToIcons (copy)
    local v41 = Buffs.Clone(p36);

    if v41 == nil then
        return;
    end;

    local v42 = p38 or v41.Dur;

    if v41.Stack == "Parallel" then
        if p37 == nil then
            p37 = OsTime();
        end;

        local v43 = makeIcon(v41, p37, v42, p39, p40);
        local v44 = #u6;
        v43.Obj.Position = UDim2_new_ret3 + UDim2.new(0, UDim2_new_ret2.X.Offset * v44, 0, UDim2_new_ret2.Y.Offset * v44);
        table.insert(u6, v43);
        arrangeIcons();
        updateIcon(v43);

        return;
    end;

    local v45 = nil;

    if p40 then
        u1.RemoveByName(p36);
    else
        v45 = buffNameToIcons(v41.Name);
    end;

    if v45 ~= nil then
        for _, v in ipairs(v45) do
            if p37 then
                v.Start = p37;
            end;

            if v41.Stack == "Extend" then
                local v46 = v.Dur + v41.Dur;

                if v41.MaxDur then
                    v46 = math.min(v46, v41.MaxDur);
                end;

                v.Dur = v46;
            else
                v.Dur = v42;

                if v41.Stack == "Combo" then
                    if p39 == nil then
                        p39 = (v.Combo or 1) + 1;
                    end;

                    v.Combo = p39;

                    if v41.MaxCombo and v.Combo > v41.MaxCombo then
                        v.Combo = v41.MaxCombo;
                    end;
                end;
            end;

            updateIcon(v);
        end;

        return;
    end;

    if p37 == nil then
        p37 = OsTime();
    end;

    local v47 = makeIcon(v41, p37, v42, p39, p40);
    local v48 = #u6;
    v47.Obj.Position = UDim2_new_ret3 + UDim2.new(0, UDim2_new_ret2.X.Offset * v48, 0, UDim2_new_ret2.Y.Offset * v48);
    table.insert(u6, v47);
    arrangeIcons();
    updateIcon(v47);
end;

function u1.RemoveByName(p49) -- Line: 509
    -- upvalues: buffNameToIcons (copy), removeIcon (copy)
    local v50 = buffNameToIcons(p49);

    if v50 then
        for _, v in ipairs(v50) do
            removeIcon(v);
        end;
    end;
end;

function u1.ChangeCombo(p51, p52) -- Line: 518
    -- upvalues: buffNameToIcons (copy), updateIcon (copy)
    local v53 = buffNameToIcons(p51);

    if v53 then
        for _, v in ipairs(v53) do
            v.Combo = p52;
            updateIcon(v);
        end;
    end;
end;

function u1.ChangeStartTime(p54, p55) -- Line: 530
    -- upvalues: buffNameToIcons (copy), updateIcon (copy)
    print("BuffDisplay.ChangeStartTime 1 for buff " .. p54);
    local v56 = buffNameToIcons(p54);

    if v56 then
        for _, v in ipairs(v56) do
            print("changed icon start time to " .. p55);
            v.Start = p55;
            updateIcon(v);
        end;
    end;
end;

function u1.Init() -- Line: 552
    -- upvalues: Frame (copy), Events (copy), Buffs (copy), OsTime (copy), initBuff (copy), removeAllIcons (copy), removeLostOnDeathIcons (copy), u1 (copy)
    Frame.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui");
    Events.ClientListen("ServerBuffEvent", function(p57, p58, p59, p60, p61, p62) -- Line: 566
        -- upvalues: Buffs (ref), OsTime (ref), initBuff (ref), removeAllIcons (ref), removeLostOnDeathIcons (ref), u1 (ref)
        if p57 == "Apply" or p57 == "Continue" then
            local v63 = Buffs.Get(p58);

            if v63 == nil then
                return;
            end;

            if v63.Hidden then
                return;
            end;

            local v64 = p60 or v63.Dur;
            local v65 = OsTime();

            if v64 then
                v65 = v65 - p59 * v64;
            end;

            initBuff(p58, v65, v64, p61, p62);

            return;
        end;

        if p57 == "RemoveAll" then
            removeAllIcons();

            return;
        end;

        if p57 == "RemoveLostOnDeath" then
            removeLostOnDeathIcons();

            return;
        end;

        if p57 == "Remove" then
            u1.RemoveByName(p58);

            return;
        end;

        if p57 == "ChangeCombo" then
            u1.ChangeCombo(p58, p61);

            return;
        end;

        if p57 ~= "ChangeStartTime" then
            return;
        end;

        print("action is change start time");
        u1.ChangeStartTime(p58, p59);
    end);
end;

return u1;