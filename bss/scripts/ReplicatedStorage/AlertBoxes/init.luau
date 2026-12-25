-- Decompiled with Potassium's decompiler.

local u1 = {};
game:GetService("TweenService");
local Events = require(game.ReplicatedStorage.Events);
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
local Translate = require(game.ReplicatedStorage.Translate);
local u2 = nil;

local function getFrame() -- Line: 17
    return require(game.ReplicatedStorage.ScreenInfo):GetScreenGui():WaitForChild("Alerts");
end;

local UDim2_new_ret = UDim2.new(1, 0, 0.1, 0);
local u3 = {
    Blue = Color3.fromRGB(50, 131, 255),
    ChaChing = Color3.fromRGB(50, 131, 255),
    Green = Color3.fromRGB(27, 119, 43),
    Red = Color3.fromRGB(201, 39, 28),
    GlassBreak = Color3.fromRGB(201, 39, 28),
    White = Color3.fromRGB(140, 140, 140),
    Yellow = Color3.fromRGB(218, 216, 31),
    Gold = Color3.fromRGB(254, 200, 9),
    Pink = Color3.fromRGB(242, 129, 255),
    Teal = Color3.fromRGB(33, 255, 171),
    ComboCoco = Color3.fromRGB(227, 227, 227),
    Purple = Color3.fromRGB(125, 97, 232),
    TaDah = Color3.fromRGB(254, 200, 9),
    Festive = Color3.fromRGB(197, 0, 15),
    Festive2 = Color3.fromRGB(197, 0, 15),
    Badge = Color3.fromRGB(254, 200, 9),
    Robo = Color3.fromRGB(34, 255, 64),
    EggHunt = Color3.fromRGB(236, 227, 158),
    Rainbow = Color3.fromRGB(50, 131, 255),
    RainbowWithSound = Color3.fromRGB(50, 131, 255),
    Vicious = Color3.fromRGB(0, 1, 5),
    Brown = Color3.fromRGB(82, 51, 43),
    Glitched = Color3.fromRGB(0, 0, 0)
};
local u4 = {
    Rainbow = Color3.fromRGB(10, 10, 10),
    RainbowWithSound = Color3.fromRGB(10, 10, 10),
    Gold = Color3.fromRGB(10, 10, 10),
    Teal = Color3.fromRGB(10, 10, 10),
    Pink = Color3.fromRGB(10, 10, 10),
    EggHunt = Color3.fromRGB(10, 10, 10),
    Robo = Color3.fromRGB(10, 10, 10),
    ComboCoco = Color3.fromRGB(77, 53, 30),
    TaDah = Color3.fromRGB(10, 10, 10),
    Festive = Color3.fromRGB(245, 245, 245),
    Festive2 = Color3.fromRGB(245, 245, 245),
    Purple = Color3.fromRGB(245, 245, 245),
    Badge = Color3.fromRGB(10, 10, 10),
    Vicious = Color3.fromRGB(255, 20, 20),
    Brown = Color3.fromRGB(245, 245, 245),
    Glitched = Color3.fromRGB(255, 0, 255)
};
local u5 = {
    Festive = script.DeckTheHalls1,
    Festive2 = script.DeckTheHalls2,
    RainbowWithSound = script.RainbowSound,
    TaDah = script.TaDah,
    GlassBreak = script.GlassBreak,
    ChaChing = script.ChaChing,

    Badge = function() -- Line: 139, Name: Badge
        script.TaDah:Play();
        task.spawn(function() -- Line: 141
            task.wait(0.2);
            script.Cheer:Play();
        end);
    end
};
local u6 = 0;

local function incBoxCount() -- Line: 154
    -- upvalues: u6 (ref)
    u6 = u6 + 1;

    return u6;
end;

local u7 = {};
local u8 = false;
local u16 = {
    PopSize = function(p9) -- Line: 169
        -- upvalues: UDim2_new_ret (copy)
        p9.Obj.Size = UDim2.new(0, 0, UDim2_new_ret.Y.Scale, 0);
        p9.Obj:TweenSize(UDim2_new_ret, "Out", "Elastic", 0.5, true);
    end,

    SetText = function(p10, p11) -- Line: 174
        -- upvalues: Translate (copy)
        p10.Obj.Text = Translate(p11);
    end,

    Destroy = function(p12, p13) -- Line: 179
        -- upvalues: u8 (ref)
        if not p12.Active then
            return;
        end;

        p12.Active = false;

        if p12.OnDestroy then
            p12.OnDestroy();
        end;

        p12.Obj:Destroy();
        u8 = true;
    end,

    Reset = function(p14, p15) -- Line: 191
        -- upvalues: u6 (ref), u8 (ref)
        if p15 then
            p14:SetText(p15);
        end;

        u6 = u6 + 1;
        p14.Index = u6;
        p14.StartTime = tick();
        u8 = true;
    end
};

local function makeAlertBox(p17, p18, p19) -- Line: 201
    -- upvalues: u2 (ref), UDim2_new_ret (copy), u3 (copy), u4 (copy), u6 (ref), u16 (copy), u8 (ref)
    local v20 = u2:Clone();
    v20.Parent = require(game.ReplicatedStorage.ScreenInfo):GetScreenGui():WaitForChild("Alerts");
    v20.Text = p17;
    v20.Size = UDim2.new(0, 0, UDim2_new_ret.Y.Scale, 0);
    v20.Position = UDim2.new(0, 0, 1 - UDim2_new_ret.Y.Scale, 0);
    v20.BackgroundTransparency = 0.25;

    if p19 == "Glitched" then
        v20.Font = "Arial";
    end;

    v20.AutoLocalize = false;

    if p19 ~= nil then
        local v21 = u3[p19];

        if v21 ~= nil then
            v20.BackgroundColor3 = v21;
        end;

        local v22 = u4[p19];

        if v22 then
            v20.TextColor3 = v22;
        end;
    end;

    if p19 == "Rainbow" or p19 == "RainbowWithSound" then
        local v23 = script.RainbowScript:Clone();
        v23.Parent = v20;
        v23.Enabled = true;
    end;

    local v24 = {
        Active = true,
        StartTime = tick(),
        Obj = v20
    };
    u6 = u6 + 1;
    v24.Index = u6;

    for i, v in pairs(u16) do
        v24[i] = v;
    end;

    v24:PopSize();
    u8 = true;

    return v24;
end;

function u1.Update() -- Line: 266
    -- upvalues: u7 (ref), u8 (ref)
    local v25 = {};

    for _, v in ipairs(u7) do
        if v.Active then
            local v26 = tick() - v.StartTime;

            if v26 > 8 then
                v:Destroy();
            else
                local math_pow_ret = math.pow(v26 / 8, 2.5);
                v.Obj.Transparency = math_pow_ret;
                table.insert(v25, v);
            end;
        end;
    end;

    if not u8 then
        return;
    end;

    u8 = false;
    table.sort(v25, function(p27, p28) -- Line: 304
        return p27.Index > p28.Index;
    end);
    local v29 = #v25;

    for i, v in ipairs(v25) do
        local UDim2_new_ret2 = UDim2.new(0, 0, 1 - i * 0.15000000000000002, 0);
        v.Obj:TweenPosition(UDim2_new_ret2, "Out", "Elastic", 0.5 + i / v29 * 0.5, true);
    end;

    u7 = v25;
end;

local Color3_fromRGB_ret = Color3.fromRGB(238, 238, 238);
local Color3_fromRGB_ret2 = Color3.fromRGB(10, 10, 10);
local Color3_fromRGB_ret3 = Color3.fromRGB(50, 131, 255);

local function chatBrightness(p30) -- Line: 351
    return p30.R * 0.299 + p30.G * 0.587 + p30.B * 0.114;
end;

local function chatLogColors(p31, p32) -- Line: 357
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy)
    local v33 = p32 or Color3_fromRGB_ret3;

    if v33.R * 0.299 + v33.G * 0.587 + v33.B * 0.114 < 0.6 then
        if not p31 or p31.R * 0.299 + p31.G * 0.587 + p31.B * 0.114 < 0.3 then
            p31 = Color3_fromRGB_ret;
        end;

        return p31, v33;
    end;

    local v34 = Color3_fromRGB_ret2;

    if p31 then
        if p31.R * 0.299 + p31.G * 0.587 + p31.B * 0.114 >= 0.3 then
            p31 = v34;
        end;
    else
        p31 = v34;
    end;

    return v33, p31;
end;

local function pushChatMsg(p35, p36, p37) -- Line: 386
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy)
    local TextChatService = game:GetService("TextChatService");
    local v38 = p37 or Color3_fromRGB_ret3;

    if v38.R * 0.299 + v38.G * 0.587 + v38.B * 0.114 >= 0.6 then
        local v39 = Color3_fromRGB_ret2;

        if p36 then
            if p36.R * 0.299 + p36.G * 0.587 + p36.B * 0.114 >= 0.3 then
                p36 = v39;
            end;
        else
            p36 = v39;
        end;

        local v40 = v38;
        v38 = p36;
        p36 = v40;
    elseif not p36 or p36.R * 0.299 + p36.G * 0.587 + p36.B * 0.114 < 0.3 then
        p36 = Color3_fromRGB_ret;
    end;

    local v41 = "<font color=\"#" .. p36:ToHex() .. "\">" .. ("[" .. p35 .. "]") .. "</font>";
    local v42 = "<i><mark color=\"#" .. v38:ToHex() .. "\" transparency=\"" .. 0.3 .. "\">" .. v41 .. "</mark></i>";
    TextChatService.TextChannels.RBXSystem:DisplaySystemMessage(v42);
end;

function u1.Push(p43, p44, p45, p46, p47, p48) -- Line: 416
    -- upvalues: Translate (copy), makeAlertBox (copy), u7 (ref), u4 (copy), u3 (copy), pushChatMsg (copy), u5 (copy)
    local v49 = Translate(p44);
    local v50 = makeAlertBox(v49, p45, p46);
    local _ = false == nil;
    v50.AutoLocalize = false;
    table.insert(u7, v50);

    if not p47 then
        local v51, v52;

        if p46 then
            v51 = u4[p46];
            v52 = u3[p46];
        else
            v51 = nil;
            v52 = nil;
        end;

        pushChatMsg(v49, v51, v52);
    end;

    local v53 = u5[p46];

    if v53 then
        if type(v53) == "function" then
            v53();
        else
            v53:Play();
        end;
    end;

    return v50, v49;
end;

function u1.Init(p54) -- Line: 470
    -- upvalues: u2 (ref), Events (copy), u1 (copy)
    u2 = game:GetService("ReplicatedStorage"):FindFirstChild("AlertBox");
    Events.ClientListen("ReceiveAlert", function(p55, p56, p57, p58) -- Line: 477
        -- upvalues: u1 (ref)
        u1:Push(p55, nil, p56, p57, p58);
    end);
    local Alerts = require(game.ReplicatedStorage.ScreenInfo):GetScreenGui():WaitForChild("Alerts");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(Alerts);
    task.spawn(function() -- Line: 489
        -- upvalues: u1 (ref)
        while task.wait(0.03333333333333333) do
            u1.Update();
        end;
    end);
end;

local u59 = nil;
local u60 = 0;

local function getBufferedQuantity(p61, p62, p63) -- Line: 528
    -- upvalues: u59 (ref)
    local v64 = u59[p61];

    if not v64 then
        return nil;
    end;

    local v65 = v64[p62];

    if v65 then
        return v65[p63] or nil;
    end;

    return nil;
end;

local function setBufferedQuantity(p66, p67, p68, p69) -- Line: 541
    -- upvalues: u59 (ref)
    local v70 = u59[p66];

    if not v70 then
        v70 = {};
        u59[p66] = v70;
    end;

    local v71 = v70[p67];

    if not v71 then
        v71 = {};
        v70[p67] = v71;
    end;

    v71[p68] = p69;
end;

local u72 = {};

local function amountMsg(p73, p74, p75, p76, p77) -- Line: 567
    -- upvalues: NumberCommas (copy)
    if p74 >= 1000 then
        p74 = NumberCommas(p74);
    end;

    local v78 = (p77 or "+") .. p74;
    local v79;

    if p76 and p74 ~= 1 then
        v79 = v78 .. " " .. p76;
    else
        v79 = v78 .. " " .. p73;
    end;

    if p75 and p75 ~= "NIL" then
        if type(p75) ~= "string" then
            p75 = p75[1];
        end;

        v79 = v79 .. " (from " .. p75 .. ")";
    end;

    return v79;
end;

local function pushBufAlert(u80, p81) -- Line: 595
    -- upvalues: NumberCommas (copy), u72 (copy), amountMsg (copy), pushChatMsg (copy), Translate (copy), u1 (copy)
    local Amount = u80.Amount;

    if Amount >= 1000 then
        Amount = NumberCommas(Amount);
    end;

    local v82 = u80.Operator .. Amount .. " ";
    local v83;

    if u80.ItemPlural and Amount ~= 1 then
        v83 = v82 .. u80.ItemPlural;
    else
        v83 = v82 .. u80.Item;
    end;

    if u80.Source and u80.Source ~= "NIL" then
        local Source = u80.Source;

        if typeof(u80.Source) ~= "string" then
            Source = u80.Source[1];
        end;

        v83 = v83 .. " (from " .. Source .. ")";
        local v84 = u72[u80.Item];

        if v84 then
            v84 = v84[Source];
        end;

        if v84 then
            local v85 = (v84.Amount or 0) + p81;
            v84.Amount = v85;
            v84:Reset((amountMsg(u80.Item, v85, Source, u80.ItemPlural, u80.Operator)));

            return v84;
        end;
    elseif u80.Logged then
        pushChatMsg(Translate(v83));
    end;

    local u86, v87 = u1:Push(v83, nil, nil, true, false);
    u86.Amount = (u86.Amount or 0) + p81;

    if not u80.Source then
        if u80.Logged then
            pushChatMsg(v87);
        end;

        return u86;
    end;

    local Source = u80.Source;

    if typeof(u80.Source) ~= "string" then
        Source = u80.Source[1];
    end;

    if not u72[u80.Item] then
        u72[u80.Item] = {};
    end;

    u72[u80.Item][Source] = u86;

    function u86.OnDestroy() -- Line: 674
        -- upvalues: u72 (ref), u80 (copy), Source (ref), u86 (copy), amountMsg (ref), pushChatMsg (ref), Translate (ref)
        local v88 = u72[u80.Item];

        if v88 then
            v88[Source] = nil;
        end;

        if u86.Amount then
            pushChatMsg(Translate((amountMsg(u80.Item, u86.Amount, Source, u80.ItemPlural, u80.Operator))));
        end;
    end;

    return u86;
end;

local function updateBufferedQuantities() -- Line: 705
    -- upvalues: u59 (ref), setBufferedQuantity (copy)
    local v89 = {};
    local v90 = u59;
    u59 = {};

    for _, v in pairs(v90) do
        for _, v2 in pairs(v) do
            for _, v3 in pairs(v2) do
                table.insert(v89, v3);
            end;
        end;
    end;

    table.sort(v89, function(p91, p92) -- Line: 719
        return p91.StartID < p92.StartID;
    end);

    for _, v in ipairs(v89) do
        local _ = v.LastTime;
        local _ = v.Amount;

        if tick() - v.LastTime < 0.1 then
            setBufferedQuantity(v.Item, v.Source, v.Logged, v);
        elseif v.Logged then
            local _ = v.Source == "NIL";
        end;
    end;
end;

function u1.PushBufferedQuantity(p93, p94, p95, p96, p97, p98, p99) -- Line: 756
    -- upvalues: u59 (ref), updateBufferedQuantities (copy), u60 (ref), setBufferedQuantity (copy), pushBufAlert (copy)
    local v100 = p97 == nil and true or p97;
    local v101 = p99 or "+";
    local v102 = p96 or "NIL";

    if not u59 then
        u59 = {};
        task.spawn(function() -- Line: 767
            -- upvalues: updateBufferedQuantities (ref)
            while true do
                task.wait(0.1);
                updateBufferedQuantities();
            end;
        end);
    end;

    local v103 = u59[p94];
    local v104;

    if v103 then
        local v105 = v103[v102];

        if v105 then
            v104 = v105[v100] or nil;
        else
            v104 = nil;
        end;
    else
        v104 = nil;
    end;

    if not v104 then
        v104 = {
            Amount = 0,
            Item = p94,
            ItemPlural = p98,
            Source = v102,
            Logged = v100,
            StartID = u60,
            Operator = v101
        };
        u60 = u60 + 1;
        setBufferedQuantity(p94, v102, v100, v104);
    end;

    v104.LastTime = tick();
    v104.Amount = v104.Amount + p95;
    pushBufAlert(v104, p95);
end;

return u1;