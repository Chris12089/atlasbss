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

local function pushChatMsg(p30, p31, p32) -- Line: 329
    local TextChatService = game:GetService("TextChatService");
    local v33 = "<font color=\"#" .. (not p31 and "eeeeee" or p31:ToHex()) .. "\">" .. ("[" .. p30 .. "]") .. "</font>";
    local v34 = not p32 and "3283ff" or p32:ToHex();
    TextChatService.TextChannels.RBXSystem:DisplaySystemMessage("<i><mark color=\"#" .. v34 .. "\" transparency=\"0.5\">" .. v33 .. "</mark></i>");
end;

function u1.Push(p35, p36, p37, p38, p39, p40) -- Line: 371
    -- upvalues: Translate (copy), makeAlertBox (copy), u7 (ref), u4 (copy), u3 (copy), pushChatMsg (copy), u5 (copy)
    local v41 = Translate(p36);
    local v42 = makeAlertBox(v41, p37, p38);
    local _ = false == nil;
    v42.AutoLocalize = false;
    table.insert(u7, v42);

    if not p39 then
        local v43, v44;

        if p38 then
            v43 = u4[p38];
            v44 = u3[p38];
        else
            v43 = nil;
            v44 = nil;
        end;

        pushChatMsg(v41, v43, v44);
    end;

    local v45 = u5[p38];

    if v45 then
        if type(v45) == "function" then
            v45();
        else
            v45:Play();
        end;
    end;

    return v42, v41;
end;

function u1.Init(p46) -- Line: 425
    -- upvalues: u2 (ref), Events (copy), u1 (copy)
    u2 = game:GetService("ReplicatedStorage"):FindFirstChild("AlertBox");
    Events.ClientListen("ReceiveAlert", function(p47, p48, p49, p50) -- Line: 432
        -- upvalues: u1 (ref)
        u1:Push(p47, nil, p48, p49, p50);
    end);
    local Alerts = require(game.ReplicatedStorage.ScreenInfo):GetScreenGui():WaitForChild("Alerts");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(Alerts);
    task.spawn(function() -- Line: 444
        -- upvalues: u1 (ref)
        while task.wait(0.03333333333333333) do
            u1.Update();
        end;
    end);
end;

local u51 = nil;
local u52 = 0;

local function getBufferedQuantity(p53, p54, p55) -- Line: 483
    -- upvalues: u51 (ref)
    local v56 = u51[p53];

    if not v56 then
        return nil;
    end;

    local v57 = v56[p54];

    if v57 then
        return v57[p55] or nil;
    end;

    return nil;
end;

local function setBufferedQuantity(p58, p59, p60, p61) -- Line: 496
    -- upvalues: u51 (ref)
    local v62 = u51[p58];

    if not v62 then
        v62 = {};
        u51[p58] = v62;
    end;

    local v63 = v62[p59];

    if not v63 then
        v63 = {};
        v62[p59] = v63;
    end;

    v63[p60] = p61;
end;

local u64 = {};

local function amountMsg(p65, p66, p67, p68, p69) -- Line: 522
    -- upvalues: NumberCommas (copy)
    if p66 >= 1000 then
        p66 = NumberCommas(p66);
    end;

    local v70 = (p69 or "+") .. p66;
    local v71;

    if p68 and p66 ~= 1 then
        v71 = v70 .. " " .. p68;
    else
        v71 = v70 .. " " .. p65;
    end;

    if p67 and p67 ~= "NIL" then
        if type(p67) ~= "string" then
            p67 = p67[1];
        end;

        v71 = v71 .. " (from " .. p67 .. ")";
    end;

    return v71;
end;

local function pushBufAlert(u72, p73) -- Line: 550
    -- upvalues: NumberCommas (copy), u64 (copy), amountMsg (copy), pushChatMsg (copy), Translate (copy), u1 (copy)
    local Amount = u72.Amount;

    if Amount >= 1000 then
        Amount = NumberCommas(Amount);
    end;

    local v74 = u72.Operator .. Amount .. " ";
    local v75;

    if u72.ItemPlural and Amount ~= 1 then
        v75 = v74 .. u72.ItemPlural;
    else
        v75 = v74 .. u72.Item;
    end;

    if u72.Source and u72.Source ~= "NIL" then
        local Source = u72.Source;

        if typeof(u72.Source) ~= "string" then
            Source = u72.Source[1];
        end;

        v75 = v75 .. " (from " .. Source .. ")";
        local v76 = u64[u72.Item];

        if v76 then
            v76 = v76[Source];
        end;

        if v76 then
            local v77 = (v76.Amount or 0) + p73;
            v76.Amount = v77;
            v76:Reset((amountMsg(u72.Item, v77, Source, u72.ItemPlural, u72.Operator)));

            return v76;
        end;
    elseif u72.Logged then
        pushChatMsg(Translate(v75));
    end;

    local u78, v79 = u1:Push(v75, nil, nil, true, false);
    u78.Amount = (u78.Amount or 0) + p73;

    if not u72.Source then
        if u72.Logged then
            game:GetService("TextChatService").TextChannels.RBXSystem:DisplaySystemMessage("<i><mark color=\"#" .. "3283ff" .. "\" transparency=\"0.5\">" .. ("<font color=\"#" .. "eeeeee" .. "\">" .. ("[" .. v79 .. "]") .. "</font>") .. "</mark></i>");
        end;

        return u78;
    end;

    local Source = u72.Source;

    if typeof(u72.Source) ~= "string" then
        Source = u72.Source[1];
    end;

    if not u64[u72.Item] then
        u64[u72.Item] = {};
    end;

    u64[u72.Item][Source] = u78;

    function u78.OnDestroy() -- Line: 629
        -- upvalues: u64 (ref), u72 (copy), Source (ref), u78 (copy), amountMsg (ref), pushChatMsg (ref), Translate (ref)
        local v80 = u64[u72.Item];

        if v80 then
            v80[Source] = nil;
        end;

        if u78.Amount then
            pushChatMsg(Translate((amountMsg(u72.Item, u78.Amount, Source, u72.ItemPlural, u72.Operator))));
        end;
    end;

    return u78;
end;

local function updateBufferedQuantities() -- Line: 660
    -- upvalues: u51 (ref), setBufferedQuantity (copy)
    local v81 = {};
    local v82 = u51;
    u51 = {};

    for _, v in pairs(v82) do
        for _, v2 in pairs(v) do
            for _, v3 in pairs(v2) do
                table.insert(v81, v3);
            end;
        end;
    end;

    table.sort(v81, function(p83, p84) -- Line: 674
        return p83.StartID < p84.StartID;
    end);

    for _, v in ipairs(v81) do
        local _ = v.LastTime;
        local _ = v.Amount;

        if tick() - v.LastTime < 0.1 then
            setBufferedQuantity(v.Item, v.Source, v.Logged, v);
        elseif v.Logged then
            local _ = v.Source == "NIL";
        end;
    end;
end;

function u1.PushBufferedQuantity(p85, p86, p87, p88, p89, p90, p91) -- Line: 711
    -- upvalues: u51 (ref), updateBufferedQuantities (copy), u52 (ref), setBufferedQuantity (copy), pushBufAlert (copy)
    local v92 = p89 == nil and true or p89;
    local v93 = p91 or "+";
    local v94 = p88 or "NIL";

    if not u51 then
        u51 = {};
        task.spawn(function() -- Line: 722
            -- upvalues: updateBufferedQuantities (ref)
            while true do
                task.wait(0.1);
                updateBufferedQuantities();
            end;
        end);
    end;

    local v95 = u51[p86];
    local v96;

    if v95 then
        local v97 = v95[v94];

        if v97 then
            v96 = v97[v92] or nil;
        else
            v96 = nil;
        end;
    else
        v96 = nil;
    end;

    if not v96 then
        v96 = {
            Amount = 0,
            Item = p86,
            ItemPlural = p90,
            Source = v94,
            Logged = v92,
            StartID = u52,
            Operator = v93
        };
        u52 = u52 + 1;
        setBufferedQuantity(p86, v94, v92, v96);
    end;

    v96.LastTime = tick();
    v96.Amount = v96.Amount + p87;
    pushBufAlert(v96, p87);
end;

return u1;