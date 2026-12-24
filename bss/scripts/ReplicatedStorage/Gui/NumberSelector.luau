-- Decompiled with Potassium's decompiler.

local v1 = {};
local UserInputService = game:GetService("UserInputService");
local RunService = game:GetService("RunService");
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

local function resolveBound(p2, p3) -- Line: 56
    if type(p2) == "function" then
        p2 = p2();
    end;

    if type(p2) ~= "number" or p2 ~= p2 then
        return nil;
    end;

    if p3 then
        return math.ceil(p2);
    end;

    return math.floor(p2);
end;

local function plainNumber(p4) -- Line: 68
    return string.format("%.0f", p4);
end;

local function roundStep(p5) -- Line: 73
    if p5 < 2 then
        return 1;
    end;

    local math_log10_ret = math.log10(p5);
    local math_floor_ret = math.floor(math_log10_ret);
    local math_pow_ret = math.pow(10, math_floor_ret);
    local v6 = p5 / math_pow_ret;

    if v6 >= 5 then
        return math_pow_ret * 5;
    end;

    if v6 >= 2 then
        return math_pow_ret * 2;
    end;

    return math_pow_ret;
end;

local function isShown(p7) -- Line: 86
    while p7 do
        if p7:IsA("GuiObject") then
            if not p7.Visible then
                return false;
            end;
        elseif p7:IsA("LayerCollector") then
            return p7.Enabled;
        end;

        p7 = p7.Parent;
    end;

    return false;
end;

local function isPointerPress(p8) -- Line: 100
    local UserInputType = p8.UserInputType;

    return UserInputType == Enum.UserInputType.MouseButton1 and true or UserInputType == Enum.UserInputType.Touch;
end;

local function isSelectPress(p9) -- Line: 105
    return p9.KeyCode == Enum.KeyCode.ButtonA;
end;

local function isSameInput(p10, p11) -- Line: 110
    if p10 == p11 then
        return true;
    end;

    if p10.UserInputType ~= p11.UserInputType then
        return false;
    end;

    if p10.UserInputType == Enum.UserInputType.Touch then
        return false;
    end;

    return p10.KeyCode == p11.KeyCode;
end;

local function captureLook(p12) -- Line: 117
    local u13 = {
        Button = p12,
        Background = p12.BackgroundTransparency,
        Texts = {},
        Images = {}
    };

    local function capture(p14) -- Line: 125
        -- upvalues: u13 (copy)
        if p14:IsA("TextLabel") or p14:IsA("TextButton") then
            u13.Texts[p14] = p14.TextTransparency;

            return;
        end;

        if p14:IsA("ImageLabel") or p14:IsA("ImageButton") then
            u13.Images[p14] = p14.ImageTransparency;
        end;
    end;

    capture(p12);

    for _, descendant in ipairs(p12:GetDescendants()) do
        capture(descendant);
    end;

    return u13;
end;

local function applyLook(p15, u16) -- Line: 139
    local function fade(p17) -- Line: 140
        -- upvalues: u16 (copy)
        if u16 then
            return p17 + (1 - p17) * 0.5;
        end;

        return p17;
    end;

    local Background = p15.Background;

    if u16 then
        Background = Background + (1 - Background) * 0.5;
    end;

    p15.Button.BackgroundTransparency = Background;

    for i, v in pairs(p15.Texts) do
        local v18;

        if u16 then
            v18 = v + (1 - v) * 0.5;
        else
            v18 = v;
        end;

        i.TextTransparency = v18;
    end;

    for i, v in pairs(p15.Images) do
        local v19;

        if u16 then
            v19 = v + (1 - v) * 0.5;
        else
            v19 = v;
        end;

        i.ImageTransparency = v19;
    end;
end;

local function setDisplayText(p20, p21) -- Line: 157
    if p20.Display.Text == p21 then
        return;
    end;

    p20.SettingText = true;
    p20.Display.Text = p21;
    p20.SettingText = false;
end;

local function redraw(p22, p23, p24) -- Line: 164
    -- upvalues: applyLook (copy)
    if not p22.Typing then
        local v25 = p22.Format(p22.Value);

        if p22.Display.Text ~= v25 then
            p22.SettingText = true;
            p22.Display.Text = v25;
            p22.SettingText = false;
        end;
    end;

    if p22.Looks then
        local v26;

        if p24 == nil then
            v26 = false;
        else
            v26 = p24 <= p22.Value;
        end;

        local v27;

        if p23 == nil then
            v27 = false;
        else
            v27 = p22.Value <= p23;
        end;

        if v26 ~= p22.DimInc then
            p22.DimInc = v26;
            applyLook(p22.Looks.Inc, v26);
        end;

        if v27 ~= p22.DimDec then
            p22.DimDec = v27;
            applyLook(p22.Looks.Dec, v27);
        end;
    end;
end;

local function applyValue(p28, p29) -- Line: 186
    -- upvalues: redraw (copy)
    local v30 = (type(p29) ~= "number" or p29 ~= p29) and (p28.Value or 0) or p29;
    local math_floor_ret = math.floor(v30 + 0.5);
    local Max = p28.Max;

    if type(Max) == "function" then
        Max = Max();
    end;

    local v31;

    if type(Max) == "number" and Max == Max then
        v31 = math.floor(Max);
    else
        v31 = nil;
    end;

    local Min = p28.Min;

    if type(Min) == "function" then
        Min = Min();
    end;

    local v32;

    if type(Min) == "number" and Min == Min then
        v32 = math.ceil(Min);
    else
        v32 = nil;
    end;

    if v32 and v31 then
        if v31 < v32 then
            v32 = v31;
        end;
    end;

    if v31 and v31 < math_floor_ret then
        math_floor_ret = v31;
    elseif v32 then
        if math_floor_ret < v32 then
            math_floor_ret = v32;
        end;
    end;

    local v33 = math_floor_ret ~= p28.Value;
    p28.Value = math_floor_ret;
    redraw(p28, v32, v31);

    if v33 and p28.ChangeCallback then
        p28.ChangeCallback(math_floor_ret);
    end;

    return v33;
end;

local function endTyping(p34) -- Line: 222
    -- upvalues: applyValue (copy)
    if not p34.Typing then
        return;
    end;

    p34.Typing = false;
    local string_gsub_ret = string.gsub(p34.Display.Text, "%D", "");
    applyValue(p34, tonumber(string_gsub_ret) or p34.Value);

    if p34.UpdateHighlight then
        p34.UpdateHighlight();
    end;
end;

local u44 = {
    SetValue = function(p35, p36) -- Line: 242
        -- upvalues: applyValue (copy)
        applyValue(p35, p36);

        return true;
    end,

    GetValue = function(p37) -- Line: 247
        return p37.Value;
    end,

    SetBounds = function(p38, p39, p40) -- Line: 251
        -- upvalues: applyValue (copy)
        if p40 ~= nil then
            p38.Max = p40;
        end;

        if p39 ~= nil then
            p38.Min = p39;
        end;

        applyValue(p38, p38.Value);
    end,

    Refresh = function(p41) -- Line: 258
        -- upvalues: applyValue (copy)
        applyValue(p41, p41.Value);
    end,

    StopHold = function(p42) -- Line: 262
        -- upvalues: applyValue (copy)
        p42.HoldID = p42.HoldID + 1;

        if p42.Typing then
            if p42.Typing then
                p42.Typing = false;
                local string_gsub_ret = string.gsub(p42.Display.Text, "%D", "");
                applyValue(p42, tonumber(string_gsub_ret) or p42.Value);

                if p42.UpdateHighlight then
                    p42.UpdateHighlight();
                end;
            end;

            p42.Display:ReleaseFocus();
        end;
    end,

    Destroy = function(p43) -- Line: 270
        p43.Destroyed = true;
        p43:StopHold();

        for _, v in ipairs(p43.Connections) do
            v:Disconnect();
        end;

        table.clear(p43.Connections);

        if p43.Highlight then
            p43.Highlight:Destroy();
            p43.Highlight = nil;
        end;
    end
};

local function beginHold(u45, u46, u47, u48) -- Line: 287
    -- upvalues: applyValue (copy), UserInputService (copy), RunService (copy), isShown (copy)
    if u45.Destroyed then
        return;
    end;

    if u45.Typing then
        if u45.Typing then
            u45.Typing = false;
            local string_gsub_ret = string.gsub(u45.Display.Text, "%D", "");
            applyValue(u45, tonumber(string_gsub_ret) or u45.Value);

            if u45.UpdateHighlight then
                u45.UpdateHighlight();
            end;
        end;

        u45.Display:ReleaseFocus();
    end;

    u45.HoldID = u45.HoldID + 1;
    local HoldID = u45.HoldID;
    applyValue(u45, u45.Value + u47);
    local u49 = false;
    local u53 = UserInputService.InputEnded:Connect(function(p50) -- Line: 304
        -- upvalues: u48 (copy), u49 (ref)
        local v51 = u48;
        local v52;

        if p50 == v51 then
            v52 = true;
        elseif p50.UserInputType == v51.UserInputType and p50.UserInputType ~= Enum.UserInputType.Touch then
            v52 = p50.KeyCode == v51.KeyCode;
        else
            v52 = false;
        end;

        if v52 then
            u49 = true;
        end;
    end);
    local u54 = UserInputService.WindowFocusReleased:Connect(function() -- Line: 310
        -- upvalues: u49 (ref)
        u49 = true;
    end);
    task.spawn(function() -- Line: 314
        -- upvalues: RunService (ref), u49 (ref), u45 (copy), HoldID (copy), u48 (copy), isShown (ref), u46 (copy), u47 (copy), applyValue (ref), u53 (copy), u54 (copy)
        local v55 = os.clock() + 0.28;
        local v56 = v55;

        while true do
            RunService.Heartbeat:Wait();

            if u49 or u45.HoldID ~= HoldID then
                break;
            end;

            local UserInputState = u48.UserInputState;

            if UserInputState == Enum.UserInputState.End or (UserInputState == Enum.UserInputState.Cancel or not isShown(u46)) then
                break;
            end;

            local os_clock_ret = os.clock();

            if v55 <= os_clock_ret then
                local math_min_ret = math.min((os_clock_ret - v56) / 0.5, 60);
                local v57 = math.pow(2, math_min_ret) * 9;
                local v58 = 1 / v57;
                local v59;

                if v57 > 30 then
                    local v60 = v57 / 30;

                    if v60 < 2 then
                        v59 = 1;
                    else
                        local math_log10_ret = math.log10(v60);
                        local math_floor_ret = math.floor(math_log10_ret);
                        v59 = math.pow(10, math_floor_ret);
                        local v61 = v60 / v59;

                        if v61 >= 5 then
                            v59 = v59 * 5;
                        elseif v61 >= 2 then
                            v59 = v59 * 2;
                        end;
                    end;

                    v58 = 0.03333333333333333;
                else
                    v59 = 1;
                end;

                local v62;

                if v59 <= 1 then
                    v62 = u45.Value + u47;
                elseif u47 > 0 then
                    v62 = math.floor(u45.Value / v59) * v59 + v59;
                else
                    v62 = math.ceil(u45.Value / v59) * v59 - v59;
                end;

                if not applyValue(u45, v62) then
                    break;
                end;

                local v63 = v55 + v58;

                if v63 >= os_clock_ret then
                    os_clock_ret = v63;
                end;
            else
                os_clock_ret = v55;
            end;

            v55 = os_clock_ret;
        end;

        u53:Disconnect();
        u54:Disconnect();
    end);
end;

local function prepareButton(u64, u65, u66) -- Line: 377
    -- upvalues: beginHold (copy), applyValue (copy)
    table.insert(u64.Connections, u65.InputBegan:Connect(function(p67) -- Line: 379
        -- upvalues: u64 (copy), beginHold (ref), u65 (copy), u66 (copy)
        if p67.UserInputState ~= Enum.UserInputState.Begin then
            return;
        end;

        local UserInputType = p67.UserInputType;

        if UserInputType == Enum.UserInputType.MouseButton1 or UserInputType == Enum.UserInputType.Touch or p67.KeyCode == Enum.KeyCode.ButtonA then
            u64.LastPressType = p67.UserInputType;
            u64.LastPressKey = p67.KeyCode;
            beginHold(u64, u65, u66, p67);
        end;
    end));

    if u65:IsA("GuiButton") then
        table.insert(u64.Connections, u65.Activated:Connect(function(p68) -- Line: 393
            -- upvalues: u64 (copy), applyValue (ref), u66 (copy)
            if p68 then
                local UserInputType = p68.UserInputType;

                if UserInputType ~= Enum.UserInputType.MouseButton1 and UserInputType ~= Enum.UserInputType.Touch then
                    if p68.UserInputType == u64.LastPressType and p68.KeyCode == u64.LastPressKey then
                        return;
                    end;

                    if u64.Typing then
                        local v69 = u64;

                        if v69.Typing then
                            v69.Typing = false;
                            local string_gsub_ret = string.gsub(v69.Display.Text, "%D", "");
                            applyValue(v69, tonumber(string_gsub_ret) or v69.Value);

                            if v69.UpdateHighlight then
                                v69.UpdateHighlight();
                            end;
                        end;

                        u64.Display:ReleaseFocus();
                    end;

                    u64.HoldID = u64.HoldID + 1;
                    applyValue(u64, u64.Value + u66);
                end;
            end;
        end));
    end;
end;

local function prepareTyping(u70) -- Line: 411
    -- upvalues: applyValue (copy)
    local Display = u70.Display;
    Display.ClearTextOnFocus = false;
    Display.MultiLine = false;
    Display.TextEditable = true;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Name = "EditHighlight";
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Color = Color3.new(1, 1, 1);
    UIStroke.Thickness = 2;
    UIStroke.Transparency = 1;
    UIStroke.Parent = Display;
    u70.Highlight = UIStroke;
    local u71 = false;

    function u70.UpdateHighlight() -- Line: 431
        -- upvalues: u70 (copy), UIStroke (copy), u71 (ref)
        if u70.Typing then
            UIStroke.Transparency = 0;

            return;
        end;

        if u71 then
            UIStroke.Transparency = 0.55;

            return;
        end;

        UIStroke.Transparency = 1;
    end;

    table.insert(u70.Connections, Display.MouseEnter:Connect(function() -- Line: 442
        -- upvalues: u71 (ref), u70 (copy), UIStroke (copy)
        u71 = true;

        if u70.Typing then
            UIStroke.Transparency = 0;

            return;
        end;

        if u71 then
            UIStroke.Transparency = 0.55;

            return;
        end;

        UIStroke.Transparency = 1;
    end));
    table.insert(u70.Connections, Display.MouseLeave:Connect(function() -- Line: 447
        -- upvalues: u71 (ref), u70 (copy), UIStroke (copy)
        u71 = false;

        if u70.Typing then
            UIStroke.Transparency = 0;

            return;
        end;

        if u71 then
            UIStroke.Transparency = 0.55;

            return;
        end;

        UIStroke.Transparency = 1;
    end));
    table.insert(u70.Connections, Display.Focused:Connect(function() -- Line: 452
        -- upvalues: u70 (copy), UIStroke (copy), u71 (ref), Display (copy)
        u70.HoldID = u70.HoldID + 1;
        u70.Typing = true;
        local v72 = u70;
        local string_format_ret = string.format("%.0f", u70.Value);

        if v72.Display.Text ~= string_format_ret then
            v72.SettingText = true;
            v72.Display.Text = string_format_ret;
            v72.SettingText = false;
        end;

        if u70.Typing then
            UIStroke.Transparency = 0;
        elseif u71 then
            UIStroke.Transparency = 0.55;
        else
            UIStroke.Transparency = 1;
        end;

        task.defer(function() -- Line: 461
            -- upvalues: u70 (ref), Display (ref)
            if u70.Typing and Display:IsFocused() then
                Display.CursorPosition = #Display.Text + 1;
                Display.SelectionStart = 1;
            end;
        end);
    end));
    local Connections = u70.Connections;
    local PropertyChangedSignal = Display:GetPropertyChangedSignal("Text");
    table.insert(Connections, PropertyChangedSignal:Connect(function() -- Line: 470
        -- upvalues: u70 (copy), Display (copy), applyValue (ref)
        if u70.SettingText or not u70.Typing then
            return;
        end;

        local Text = Display.Text;
        local string_gsub_ret = string.gsub(Text, "%D", "");
        local string_sub_ret = string.sub(string_gsub_ret, 1, 15);
        local v73 = tonumber(string_sub_ret);
        local v74;

        if v73 then
            local Max = u70.Max;

            if type(Max) == "function" then
                Max = Max();
            end;

            if type(Max) == "number" and Max == Max then
                v74 = math.floor(Max);
            else
                v74 = nil;
            end;

            if v74 and v74 < v73 then
                local math_max_ret = math.max(v74, 0);
                string_sub_ret = string.format("%.0f", math_max_ret);
            else
                v74 = v73;
            end;
        else
            v74 = v73;
        end;

        if string_sub_ret ~= Text then
            local v75 = u70;

            if v75.Display.Text ~= string_sub_ret then
                v75.SettingText = true;
                v75.Display.Text = string_sub_ret;
                v75.SettingText = false;
            end;

            Display.CursorPosition = #string_sub_ret + 1;
        end;

        if v74 then
            applyValue(u70, v74);
        end;
    end));
    table.insert(u70.Connections, Display.FocusLost:Connect(function() -- Line: 501
        -- upvalues: u70 (copy), applyValue (ref)
        local v76 = u70;

        if not v76.Typing then
            return;
        end;

        v76.Typing = false;
        local string_gsub_ret = string.gsub(v76.Display.Text, "%D", "");
        applyValue(v76, tonumber(string_gsub_ret) or v76.Value);

        if v76.UpdateHighlight then
            v76.UpdateHighlight();
        end;
    end));
end;

function v1.Make(p77, p78, p79, p80, p81, p82, p83, p84) -- Line: 511
    -- upvalues: NumberCommas (copy), u44 (copy), captureLook (copy), prepareButton (copy), prepareTyping (copy)
    local v85 = p84 or {};
    local v86 = {
        HoldID = 0,
        Typing = false,
        SettingText = false,
        ButtonInc = p78,
        ButtonDec = p79,
        Min = p81,
        Max = p82,
        ChangeCallback = p83,
        Display = p77,
        Format = v85.Format or NumberCommas,
        Connections = {}
    };

    for i, v in pairs(u44) do
        v86[i] = v;
    end;

    if v85.DimAtBounds ~= false and (p78 and p79) then
        v86.Looks = {
            Inc = captureLook(p78),
            Dec = captureLook(p79)
        };
        v86.DimInc = false;
        v86.DimDec = false;
    end;

    v86:SetValue(p80 or 0);

    if p78 then
        prepareButton(v86, p78, 1);
    end;

    if p79 then
        prepareButton(v86, p79, -1);
    end;

    if p77:IsA("TextBox") then
        prepareTyping(v86);
    end;

    return v86;
end;

return v1;