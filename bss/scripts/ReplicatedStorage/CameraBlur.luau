-- Decompiled with Potassium's decompiler.

local u1 = {};
local Lighting = game:FindFirstChild("Lighting");
local u2 = {};
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = 0;

local function assignButton(p8, p9) -- Line: 19
    -- upvalues: u6 (ref)
    if u6 then
    end;
end;

function u1.BlurCounter() -- Line: 25
end;

function u1.Enable(p10, p11) -- Line: 30
    -- upvalues: u2 (copy), u3 (ref), u7 (ref), u4 (ref), u6 (ref), Lighting (copy)
    if p10 and u2[p10] then
        return;
    end;

    u2[p10] = {
        BlurShadePressCallback = p11
    };

    if u3 then
        return;
    end;

    u3 = true;
    u7 = u7 + 1;
    local v12;

    if u4 then
        v12 = nil;
    else
        u4 = Instance.new("BlurEffect");
        v12 = true;
    end;

    local BlurShade = require(game.ReplicatedStorage.ScreenInfo).GetScreenGui():FindFirstChild("BlurShade", true);
    BlurShade.Visible = true;

    if not u6 then
        local u13 = false;
        u6 = BlurShade.MouseButton1Click:Connect(function() -- Line: 81
            -- upvalues: u13 (ref), u2 (ref)
            if u13 then
                return;
            end;

            u13 = true;

            for _, v in pairs(u2) do
                if v.BlurShadePressCallback then
                    v.BlurShadePressCallback();
                end;
            end;

            task.wait(0.1);
            u13 = false;
        end);
    end;

    u4.Size = 0;
    u4.Enabled = true;
    local v15 = require(game.ReplicatedStorage.NumberTween).new({
        Start = 0,
        Goal = 1,
        Dur = 0.08,
        EasingStyle = Enum.EasingStyle.Quad,
        EasingDir = Enum.EasingDirection.Out,

        OnUpdate = function(p14) -- Line: 106, Name: OnUpdate
            -- upvalues: u3 (ref), u4 (ref), BlurShade (copy)
            if not u3 then
                return;
            end;

            u4.Size = p14 * 24;
            BlurShade.BackgroundTransparency = 1 - p14 * 0.5;
        end
    });

    if v12 then
        u4.Parent = Lighting;
    end;

    v15:Play();
end;

function u1.RemoveCloseCallback(p16) -- Line: 122
    -- upvalues: u5 (ref)
    if not u5 then
        return;
    end;

    u5[p16] = nil;
    local v17 = false;

    for _, _ in pairs(u5) do
        v17 = true;
        break;
    end;

    if not v17 then
        u5 = false;
    end;
end;

function u1.Disable(p18) -- Line: 136
    -- upvalues: u2 (copy), u3 (ref), u1 (copy)
    if p18 then
        local v19 = u2[p18];

        if not v19 then
            return false;
        end;

        if v19.BlurShadePressCallback then
            v19.BlurShadePressCallback();
        end;

        u2[p18] = nil;
    end;

    if not u3 then
        return false;
    end;

    local v20, v21, v22;
    v20, v21, v22 = pairs(u2);
    local v23, v24, v25;

    if type(v20) == "function" then
        v23, v24 = v20(v21, v25);
    else
        v23, v24 = next(v20, v25);
    end;

    v25 = v23;
    print("still has tag ", v23);

    return false;
end;

function u1.DisableAll() -- Line: 166
    -- upvalues: u2 (copy), u3 (ref), u6 (ref), u4 (ref)
    for i, v in pairs(u2) do
        if v.BlurShadePressCallback then
            v.BlurShadePressCallback();
        end;

        u2[i] = nil;
    end;

    if not u3 then
        return;
    end;

    u3 = false;

    if u6 then
        u6:Disconnect();
        u6 = nil;
    end;

    if not u4 then
        print("no blur effect");

        return;
    end;

    local BlurShade = require(game.ReplicatedStorage.ScreenInfo).GetScreenGui():FindFirstChild("BlurShade", true);
    local Size = u4.Size;
    require(game.ReplicatedStorage.NumberTween).new({
        Start = 0,
        Goal = 1,
        Dur = 0.08,
        EasingStyle = Enum.EasingStyle.Quad,
        EasingDir = Enum.EasingDirection.Out,

        OnUpdate = function(p26) -- Line: 213, Name: OnUpdate
            -- upvalues: u3 (ref), u4 (ref), Size (copy), BlurShade (copy)
            if u3 then
                return;
            end;

            u4.Size = Size - p26 * Size;
            BlurShade.BackgroundTransparency = 0.5 + p26 * 0.5;
        end,

        OnComplete = function() -- Line: 218, Name: OnComplete
            -- upvalues: u3 (ref), u4 (ref), BlurShade (copy)
            if u3 then
                return;
            end;

            u4.Enabled = false;
            BlurShade.Visible = false;
        end
    }):Play();
end;

return u1;