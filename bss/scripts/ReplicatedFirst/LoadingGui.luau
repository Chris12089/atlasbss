-- Decompiled with Potassium's decompiler.

local u1 = {};
local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local TextService = game:GetService("TextService");
local TweenService = game:GetService("TweenService");
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = 0;
local u6 = 0;
local u7 = nil;
local u8 = 0;
local u9 = nil;
local u10 = nil;
local u11 = nil;
local u12 = nil;
local u13 = 0;
local u14 = 0;
local u15 = false;
local u16 = {
    ["&"] = "&amp;",
    ["<"] = "&lt;",
    [">"] = "&gt;",
    ["\""] = "&quot;",
    ["\'"] = "&apos;"
};

local function escapeRichText(p17) -- Line: 88
    -- upvalues: u16 (copy)
    return string.gsub(p17, "[&<>\"\']", u16);
end;

local function hideRichText(p18) -- Line: 93
    -- upvalues: u16 (copy)
    return p18 == "" and "" or "<font transparency=\"1\">" .. string.gsub(p18, "[&<>\"\']", u16) .. "</font>";
end;

local function buildGlyphs(u19) -- Line: 99
    -- upvalues: u8 (ref), u9 (ref), u6 (ref), u5 (ref), TextService (copy), u7 (ref), u16 (copy)
    local Text = u19.Text;
    u8 = u19.TextSize;
    u9 = u19.Position;
    local v20 = {};

    for i, v in utf8.graphemes(Text) do
        local v21 = {
            First = i,
            Last = v,
            Char = string.sub(Text, i, v)
        };
        table.insert(v20, v21);
    end;

    local v22 = 0;

    while v22 < #v20 and v20[#v20 - v22].Char == "." do
        v22 = v22 + 1;
    end;

    local v23 = #v20 - v22;
    u6 = v23 * 0.075;
    u5 = math.max(0, u6 - 0.12);

    local function widthOf(u24) -- Line: 123
        -- upvalues: TextService (ref), u8 (ref), u19 (copy)
        local success, result = pcall(function() -- Line: 125
            -- upvalues: TextService (ref), u24 (copy), u8 (ref), u19 (ref)
            return TextService:GetTextSize(u24, u8, u19.Font, Vector2.new(10000, 10000));
        end);

        if success then
            return result.X;
        end;

        return #u24 * u8 * 0.45;
    end;

    local success, result = pcall(function() -- Line: 125
        -- upvalues: TextService (ref), Text (copy), u8 (ref), u19 (copy)
        return TextService:GetTextSize(Text, u8, u19.Font, Vector2.new(10000, 10000));
    end);
    local v25;

    if success then
        v25 = result.X;
    else
        v25 = #Text * u8 * 0.45;
    end;

    local v26 = 0;
    u7 = {};

    for i, v in ipairs(v20) do
        local string_sub_ret = string.sub(Text, 1, v.Last);
        local success2, result2 = pcall(function() -- Line: 125
            -- upvalues: TextService (ref), string_sub_ret (copy), u8 (ref), u19 (copy)
            return TextService:GetTextSize(string_sub_ret, u8, u19.Font, Vector2.new(10000, 10000));
        end);
        local v27;

        if success2 then
            v27 = result2.X;
        else
            v27 = #string_sub_ret * u8 * 0.45;
        end;

        if string.find(v.Char, "%S") then
            local v28 = u19:Clone();
            v28.Name = "Glyph";
            v28.RichText = true;
            local string_sub_ret2 = string.sub(Text, 1, v.First - 1);
            local v29 = string_sub_ret2 == "" and "" or "<font transparency=\"1\">" .. string.gsub(string_sub_ret2, "[&<>\"\']", u16) .. "</font>";
            local string_gsub_ret = string.gsub(v.Char, "[&<>\"\']", u16);
            local string_sub_ret3 = string.sub(Text, v.Last + 1);
            v28.Text = v29 .. string_gsub_ret .. (string_sub_ret3 == "" and "" or "<font transparency=\"1\">" .. string.gsub(string_sub_ret3, "[&<>\"\']", u16) .. "</font>");
            v28.Parent = u19.Parent;
            local v30 = {
                Dim = 0,
                Label = v28,
                Pivot = (v26 + v27) / 2 - v25 / 2
            };

            if v23 < i then
                local v31 = i - v23;
                v30.Delay = v23 * 0.075 + (v31 - 1) * 0.045;
                v30.Lift = u8 * 0.2 * (v31 / v22) ^ 1.2;
                v30.CalmDelay = (v31 - 1) * 0.22;
            else
                v30.Delay = (i - 1) * 0.075;
                v30.Phase = i * 2.4;
            end;

            table.insert(u7, v30);
        end;

        v26 = v27;
    end;

    u19:Destroy();
end;

local function placeGlyph(p32, p33, p34, p35) -- Line: 173
    -- upvalues: u9 (ref)
    if p35 ~= 0 then
        local math_rad_ret = math.rad(p35);
        p33 = p33 + p32.Pivot * (1 - math.cos(math_rad_ret));
        p34 = p34 - p32.Pivot * math.sin(math_rad_ret);
    end;

    p32.Label.Rotation = p35;
    p32.Label.Position = u9 + UDim2.fromOffset(math.round(p33), (math.round(p34)));
end;

local function pose(p36, p37, p38) -- Line: 190
    -- upvalues: u7 (ref), u8 (ref), placeGlyph (copy), u4 (ref)
    local v39 = 6.283185307179586 * p37;

    for _, v in ipairs(u7) do
        local v40 = 0;
        local v41 = 0;
        local v42 = 0;
        local v43 = 0;

        if p38 then
            if v.Lift then
                local v44 = (p36 - v.CalmDelay) / 0.7;

                if v44 > 0 and v44 < 1 then
                    v43 = math.sin(3.141592653589793 * v44) ^ 2 * 0.7;
                end;
            end;
        elseif v.Lift then
            local v45 = p36 - v.Delay;

            if v45 > 0 and v45 < 0.8 then
                v41 = -v.Lift * math.exp(-10 * v45) * math.sin(18.84955592153876 * v45) / 0.49729943443737096;
            end;
        else
            local v46 = (p36 - v.Delay) / 0.42;

            if v46 > 0 and v46 < 1 then
                local v47 = math.sin(3.141592653589793 * v46 ^ 0.6) ^ 2;
                v42 = v47 * 4.5 * math.sin(v39 + v.Phase);
                v40 = u8 * 0.02 * v47 * math.sin(v39 * 1.37 + v.Phase * 1.7);
                v41 = -u8 * v47 * (math.cos(v39 * 0.83 + v.Phase * 0.6) * 0.012 + 0.05);
            end;
        end;

        placeGlyph(v, v40, v41, v42);
        v.Dim = v43;
    end;

    u4.Scale = 1;
end;

local function applyFade() -- Line: 250
    -- upvalues: u10 (ref), u2 (ref), u3 (ref), u7 (ref)
    local Value = u10.Value;
    u2.BackgroundTransparency = Value;
    u3.BackgroundTransparency = Value;

    for _, v in ipairs(u7) do
        v.Label.TextTransparency = Value + (1 - Value) * v.Dim;
    end;
end;

local function stopAnimation() -- Line: 264
    -- upvalues: u12 (ref)
    if u12 then
        u12:Disconnect();
        u12 = nil;
    end;
end;

local function startAnimation() -- Line: 274
    -- upvalues: u12 (ref), u13 (ref), pose (copy), u14 (ref), RunService (copy), GuiService (copy), applyFade (copy)
    if u12 then
        return;
    end;

    u13 = 0;
    pose(-1, u14);
    u12 = RunService.RenderStepped:Connect(function(p48) -- Line: 281
        -- upvalues: u13 (ref), u14 (ref), pose (ref), GuiService (ref), applyFade (ref)
        u13 = u13 + math.min(p48, 0.1);
        u14 = u14 + math.min(p48 * 21, 0.35);
        local v49 = u13 - 0.35;

        if v49 >= 0 then
            v49 = v49 % 1.8;
        end;

        pose(v49, u14, GuiService.ReducedMotionEnabled);
        applyFade();
    end);
end;

local function fadeTo(p50, p51) -- Line: 297
    -- upvalues: u11 (ref), u10 (ref), TweenService (copy)
    if u11 then
        u11:Cancel();
        u11 = nil;
    end;

    if p51 then
        u10.Value = p50;

        return;
    end;

    u11 = TweenService:Create(u10, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Value = p50
    });
    u11:Play();
end;

function u1.GetGui() -- Line: 316
    -- upvalues: u2 (ref), u3 (ref), u4 (ref), buildGlyphs (copy), u10 (ref), applyFade (copy), u1 (copy), u12 (ref)
    if not u2 then
        local v52 = game.ReplicatedFirst.LoadingScreenGui:Clone();
        v52.IgnoreGuiInset = true;
        u2 = v52:FindFirstChild("LoadingMessage", true);
        u2.Visible = false;
        local Frame = u2.Frame;
        u3 = Frame.Bubble;
        u4 = Instance.new("UIScale");
        u4.Parent = u3;
        buildGlyphs(Frame.LoadingMessage);
        u10 = Instance.new("NumberValue");
        u10.Value = 1;
        u10:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 333
            -- upvalues: applyFade (ref), u10 (ref), u1 (ref), u2 (ref), u12 (ref)
            applyFade();

            if u10.Value >= 1 and not u1.VISIBLE then
                u2.Visible = false;

                if u12 then
                    u12:Disconnect();
                    u12 = nil;
                end;
            end;
        end);
        applyFade();
        v52.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui");
    end;

    return u2;
end;

function u1.Show(p53) -- Line: 355
    -- upvalues: u1 (copy), u12 (ref), u13 (ref), pose (copy), u14 (ref), RunService (copy), GuiService (copy), applyFade (copy), fadeTo (copy)
    u1.GetGui().Visible = true;
    u1.VISIBLE = true;
    task.spawn(function() -- Line: 364
        task.wait();
        local v54 = false;

        while not v54 do
            local success, _ = pcall(function() -- Line: 370
                local StarterGui = game:GetService("StarterGui");
                StarterGui.ResetPlayerGuiOnSpawn = false;
                StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false);
                StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false);
                StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false);
                StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu, false);
            end);

            if success then
                v54 = true;
            else
                task.wait(0.1);
            end;
        end;
    end);

    if not u12 then
        u13 = 0;
        pose(-1, u14);
        u12 = RunService.RenderStepped:Connect(function(p55) -- Line: 281
            -- upvalues: u13 (ref), u14 (ref), pose (ref), GuiService (ref), applyFade (ref)
            u13 = u13 + math.min(p55, 0.1);
            u14 = u14 + math.min(p55 * 21, 0.35);
            local v56 = u13 - 0.35;

            if v56 >= 0 then
                v56 = v56 % 1.8;
            end;

            pose(v56, u14, GuiService.ReducedMotionEnabled);
            applyFade();
        end);
    end;

    fadeTo(0, not p53);
end;

function u1.Hide() -- Line: 403
    -- upvalues: u1 (copy), fadeTo (copy), u15 (ref)
    u1.VISIBLE = nil;
    u1.GetGui();
    fadeTo(1);

    if not u15 then
        u15 = true;
        require(game.ReplicatedStorage.Events).ClientListen("TeleportingToPlace", function(p57, p58) -- Line: 419
            -- upvalues: u1 (ref)
            u1.Show();
        end);
    end;
end;

return u1;