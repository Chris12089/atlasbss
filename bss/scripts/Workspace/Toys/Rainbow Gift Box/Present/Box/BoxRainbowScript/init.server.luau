-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local Parent = script_Parent.Parent;
local Config = require(script:WaitForChild("Config"));
local Color3_new_ret = Color3.new(1, 1, 1);
local u1 = {
    SATURATION = { 0, 1, 0.85 },
    BRIGHTNESS = { 0, 1, 1 },
    PULSE_SECONDS = { 0.2, 1000000, 1.5 },
    PULSE_CLIMB = { 0, 0.5, 0.3 },
    CHANGE_SHARE = { 0.05, 1, 0.4 },
    PULSE_STRENGTH = { 0, 1, 0.3 },
    GLOW_PULSE = { 0, 10, 0.6 },
    GLOW_WHITEN = { 0, 1, 0.35 },
    REDUCED_PULSE_PACE = { 0.01, 1, 0.2 },
    UPDATES_PER_SECOND = { 1, 60, 30 },
    SLEEP_DISTANCE = { 0, 1000000, 600 }
};
local u2 = { "RAINBOW_ENABLED", "PULSE_ENABLED" };
local u3 = { 0, 0.08, 0.16, 0.36, 0.58, 0.7, 0.8 };
local u4 = {};
local u5 = u3;
local u6 = nil;

local function readNumbers() -- Line: 73
    -- upvalues: u1 (copy), Config (copy), u4 (copy), u2 (copy), u5 (ref), u3 (copy), u6 (ref)
    for i, v in pairs(u1) do
        local Attribute = script:GetAttribute(i);

        if type(Attribute) ~= "number" or Attribute ~= Attribute then
            Attribute = Config[i];
        end;

        if type(Attribute) ~= "number" or Attribute ~= Attribute then
            Attribute = v[3];
        end;

        u4[i] = math.clamp(Attribute, v[1], v[2]);
    end;

    for _, v in ipairs(u2) do
        local Attribute = script:GetAttribute(v);

        if type(Attribute) ~= "boolean" then
            Attribute = Config[v];
        end;

        u4[v] = Attribute ~= false;
    end;

    u5 = u3;

    if type(Config.COLORS) == "table" and #Config.COLORS > 0 then
        local v7 = true;

        for _, v in ipairs(Config.COLORS) do
            if type(v) ~= "number" or v ~= v then
                v7 = false;
            end;
        end;

        if v7 then
            u5 = Config.COLORS;
        end;
    end;

    local Attribute = script:GetAttribute("ShownAsReduced");

    if type(Attribute) ~= "boolean" then
        Attribute = nil;
    end;

    u6 = Attribute;
end;

readNumbers();
local v8 = nil;

local function pieceAt(p9, p10) -- Line: 114
    -- upvalues: u4 (copy), u5 (ref), Color3_new_ret (copy)
    local v11 = p9 - p10 * u4.PULSE_CLIMB;
    local math_floor_ret = math.floor(v11);
    local math_clamp_ret = math.clamp((v11 - math_floor_ret) / u4.CHANGE_SHARE, 0, 1);
    local v12 = Color3.fromHSV(u5[(math_floor_ret - 1) % #u5 + 1] % 1, u4.SATURATION, u4.BRIGHTNESS):Lerp(Color3.fromHSV(u5[math_floor_ret % #u5 + 1] % 1, u4.SATURATION, u4.BRIGHTNESS), math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2));
    local math_sin_ret = math.sin(math_clamp_ret * 3.141592653589793);

    if u4.PULSE_ENABLED then
        v12 = v12:Lerp(Color3_new_ret, u4.PULSE_STRENGTH * math_sin_ret);
    else
        math_sin_ret = 0;
    end;

    return v12, math_sin_ret;
end;

local u13 = false;
local v14 = os.clock() + 15;

local function checkSetting() -- Line: 136
    -- upvalues: u13 (ref)
    local success, result = pcall(function() -- Line: 137
        return require(game.ReplicatedStorage.ClientStatTools).GetSetting("HideGlitchFX", false);
    end);

    if success then
        success = result == true;
    end;

    u13 = success;
end;

local u15 = 0.6;
local os_clock_ret = os.clock();
script.AttributeChanged:Connect(function(p16) -- Line: 146
    -- upvalues: u15 (ref), readNumbers (copy)
    if p16 == "Restart" then
        u15 = 0.6;

        return;
    end;

    readNumbers();
end);

while script.Parent == script_Parent and script_Parent.Parent do
    local os_clock_ret2 = os.clock();
    local math_min_ret = math.min(os_clock_ret2 - os_clock_ret, 0.25);
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if u4.RAINBOW_ENABLED then
        if workspace_CurrentCamera and (workspace_CurrentCamera.CFrame.Position - script_Parent.Position).Magnitude > u4.SLEEP_DISTANCE then
            task.wait(1);
        else
            if v14 <= os_clock_ret2 then
                v14 = os_clock_ret2 + 5;

                if game:IsLoaded() then
                    local success, result = pcall(function() -- Line: 137
                        return require(game.ReplicatedStorage.ClientStatTools).GetSetting("HideGlitchFX", false);
                    end);

                    if success then
                        success = result == true;
                    end;

                    u13 = success;
                end;
            end;

            local v17 = u13;

            if u6 ~= nil then
                v17 = u6;
            end;

            u15 = u15 + math_min_ret * (not v17 and 1 or u4.REDUCED_PULSE_PACE) / u4.PULSE_SECONDS;
            local v18 = pieceAt(u15, 0);

            for _, child in ipairs(script_Parent:GetChildren()) do
                if child:IsA("Decal") then
                    child.Color3 = v18;
                end;
            end;

            local Lid = Parent:FindFirstChild("Lid");

            if Lid then
                local Bow = Lid:FindFirstChild("Bow");

                if Bow then
                    Bow.Color = v18;
                end;

                local Lid2 = Lid:FindFirstChild("Lid");

                if Lid2 then
                    Lid2.Color = pieceAt(u15, 1);
                end;
            end;

            local v19, v20 = pieceAt(u15, 2);
            script_Parent.Color = v19;
            local CollisionBox = Parent:FindFirstChild("CollisionBox");

            if CollisionBox then
                CollisionBox = CollisionBox:FindFirstChildOfClass("PointLight");
            end;

            if CollisionBox then
                v8 = v8 or CollisionBox.Brightness;
                CollisionBox.Color = v19:Lerp(Color3_new_ret, u4.GLOW_WHITEN);
                CollisionBox.Brightness = v8 * (1 + u4.GLOW_PULSE * v20);
            end;

            task.wait(1 / u4.UPDATES_PER_SECOND);
        end;
    else
        task.wait(1);
    end;

    os_clock_ret = os_clock_ret2;
end;